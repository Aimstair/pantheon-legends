# Combat Engine Spec (C2) — Pantheon Legends: Idle RPG

**Status:** **Approved v1.1** (handoff dry-run fixes (2026-12-13); v1.1 keeps every v1.0 decision) · 2026-12-13
**Implements:** `design/combat-balance.md` v1.3 (the rules), GDD §4 (combat, ultimate presentation, Pantheon Chain)
**Package:** `packages/pl_sim` (pure Dart, no Flutter or Flame). Reads content from `pl_content` (C3).

The combat spec says **what** happens. This doc says **how the simulation runs** so results are deterministic, testable and identical with or without rendering.

---

## 1. Requirements

1. **Deterministic:** the same seed, squad snapshot, stage and input log give the same result, bit for bit, on Android, iOS and web.
2. **Headless:** runs without rendering, at full speed, for tests, the balance tool and offline progress.
3. **Render-independent:** battle speed (1x/2x/3x), hit-stops, frame rate and the battery saver never change outcomes.
4. **Fast:** ≤ 1 ms per tick on a mid-range phone; a 15-wave act headless in ≤ 50 ms on a laptop.
5. **Observable:** emits an ordered event stream that the view, audio, analytics and tests consume.

---

## 2. Time model

- **Fixed tick:** `TICK = 50 ms` of simulation time (20 ticks per second). All timers are integer **ticks** internally. Durations from data (seconds) convert with `round(s × 20)`.
- **Attack intervals** are kept in **milliticks** (1/1000 tick, integers) so `1.6 s × 100 / SPD` doesn't drift: 1.6 s = 32 ticks = 32,000 mt, so `intervalMt = round(32000 × 100 / SPD)`. A SPD 110 unit attacks every 29,091 mt (≈ 1.45 s).
- **The clock:** `BattleSim.advance(ms)` runs as many whole ticks as fit and carries the remainder. The view calls it with `frameDt × battleSpeed`, after subtracting active hit-stop time.
- **Hit-stop** (combat §3.5) is **presentation time**: the view stops calling `advance` for `hitStop / battleSpeed` real seconds. The simulation never sees it, so results can't change. Raid and Infinite timers are simulation time, so they stop too.
- **Manual ultimate taps** enter as input events stamped with the **tick** they are applied on (the next tick boundary after the tap). The input log `[(tick, unitSlot)]` plus the seed reproduces the battle.

## 3. Numbers and rounding

- **Stats** are `double` during pre-battle calculation (C3 §5), then frozen per unit at battle start: HP, ATK and DEF rounded down to integers; SPD, CRIT, CRIT DMG and Energy gain kept as integers in basis points (1 = 0.01%).
- **Damage, healing and shields** use integer maths: `floor()` at the end of each formula (combat §1), minimum 1 for damage. Intermediate products use `double`, but every factor is a value read from data or a frozen stat, and the same operations happen in the same order on every platform, so IEEE-754 results match. **No `pow` inside the tick loop:** `growth ^ D` is precomputed when a wave spawns.
- **Energy** is an integer 0–100 scaled ×100 (0–10,000) so gains like `20 × 1.15` stay exact.

## 4. Formation and slots

Two rows on each side. Each enemy row has **3 lanes** (pos 1 top, 2 middle, 3 bottom); the player side has 2 lanes per row.

```
 Player side (left)                         Enemy side (right)
 back row   front row                       front row       back row
  BL ●        FL ●     ← top lane →          E1 ● (pos 1)    E4 ● (pos 1)
                                             E2 ● (pos 2)    E5 ● (pos 2)
     BR ●        FR ●  ← bottom lane →       E3 ● (pos 3)    E6 ● (pos 3)
 H (helper) behind the back row; P (pet) below it; minion in front of FL/FR
```

### 4.1 Positions (world pixels on the 640 × 360 canvas; anchor = the sprite's feet centre)

| Slot | x | y | Notes |
|---|---|---|---|
| BL (back, top lane) | 80 | 258 | |
| BR (back, bottom lane) | 131 | 282 | |
| FL (front, top lane) | 175 | 258 | |
| FR (front, bottom lane) | 225 | 282 | |
| H helper | 34 | 270 | Drawn at 90% size, behind BL/BR |
| P pet | 104 | 304 | 64 px sprite, untargetable, drawn in front of BR |
| Minion (Chaos Spawn) | 272 | 270 | Counts as front row for enemy targeting |
| E1 / E2 / E3 (enemy front) | 410 / 422 / 434 | 246 / 266 / 286 | |
| E4 / E5 / E6 (enemy back) | 520 / 532 / 544 | 246 / 266 / 286 | |
| Boss (front pos 2) | 440 | 290 | 192 px (Story) or 256 px (Raid) sprite; other enemies keep their slots |
| Elite | its slot | its slot | Drawn at 1.5× size |

- Wider canvases (up to 800 × 360): add `(width − 640) / 2` to every x so the formation stays centred.
- Draw order: by y (higher y in front), then by x.
- Wave data (C3 §4.2) gives each enemy `row` and `pos` on this grid; the data validator rejects anything off it.
- The approved Home mockup shows 3 enemies only for layout; these coordinates are the reference for the engine.

### 4.2 Rules
- Up to 6 enemies (Infinite reaches 6 from wave 100). Bosses and act-boss Elites take front pos 2.
- "Front enemy" = the living enemy in the front row with the lowest pos, else the back row's lowest pos.
- **Distance** (for "nearest" in chain targeting, combat §4.3): Euclidean distance between feet anchors; ties go to the lower slot number (E1 before E2).
- Adjacency: same-row neighbours (pos ± 1) plus the slot with the same pos in the other row.
- Minions (Chaos Spawn) take the minion position and are targetable as front row.

## 5. Battle structure

```
Run (Story act / Legend Stage / Infinite run / Raid)
 └─ Wave 1..N
     ├─ spawn: create enemies, apply wave-start triggers, roll first-attack jitter (0–0.4 s, seeded)
     ├─ fight: tick loop until all enemies dead (win) or all 4 squad units dead (wipe)
     └─ transition: 1 s (20 ticks): living units heal 10% max HP; statuses that last "until wave end" clear
```

- Energy and HP carry between waves (combat §3.6). Units start a run at 0 Energy plus `run_start` effects.
- **Raids:** one wave, 90 s timer (1,800 ticks); the result is total damage. No revives.
- **Infinite:** waves generated from `stages.infinite` rules with the run seed (§8); the run ends on a wipe (one revive offer, GDD §9.1).
- **Revive:** all squad units back at 50% HP and 50 Energy, the same wave continues; the sim pauses at `WipeEvent` until the controller calls `revive()` or `endRun()`.

## 6. The tick loop

Each tick runs these phases **in this exact order**. Within a phase, actors act in **slot order**: player FL, FR, BL, BR, H, minions, then enemies E1–E6, then the pet.

1. **Inputs:** apply manual-ultimate taps stamped for this tick (in tap order).
2. **Auto-ultimates:** for units on auto with 100 Energy whose auto rule allows (combat §3.5: healers wait for an ally < 60% HP or 5 s; taunters wait for a living attacking enemy).
3. **Timers:** decrement status durations, cooldown passives (`every_s`), boss and Elite mechanic timers (charge rate × Kronos modifier; paused by silence or control), pet skill timer. Fire any that reach zero (phase 5 order).
4. **Damage over time:** burn and poison ticks fire once per second (every 20th tick from application).
5. **Actions:** each actor whose attack timer reaches zero and isn't controlled performs its basic attack: pick target (§6.2), resolve effects (§6.3), add Energy, reset the timer to its current interval (SPD buffs apply to the next interval).
6. **Deaths and triggers:** remove units at 0 HP, fire `kill`, `ally_death`, `self_death`, revives (Valkyrie, Rebirth, Valhalla-Bound, Foresight before death), spawns.
7. **Wave check:** win, wipe, Raid timer end.

### 6.1 Randomness
- **Generator:** xoshiro128\*\* (32-bit state words), implemented in `pl_sim` and in the server's TypeScript (for replays), never `dart:math Random` (its sequence isn't guaranteed across platforms or versions).
- **Battle seed:** `seed64 = first 8 bytes (big-endian) of SHA-256(UTF-8 "playerId|mode|stageId|runIndex")`, for example `"Xy12…|story|story_1_5|7"`. `mode` is `story`, `legend`, `infinite`, `raid` or `tutorial`; Infinite uses `stageId = infinite_<chapter>`. `runIndex` is the per-player counter stored by the server (C4).
- **Seeding:** expand `seed64` with SplitMix64 into the four 32-bit state words (take the high and low halves of two SplitMix64 outputs). An all-zero state is replaced by the SplitMix64 of `seed64 + 1`.
- **Rolls:** `nextDouble() = (next() >>> 8) × 2⁻²⁴`; `nextInt(n)` uses rejection sampling on `next()`. The parity test (C7) checks the first 1,000 outputs for 3 fixed seeds in Dart and TypeScript.
- **Every roll uses the battle RNG, in phase order:** first-attack jitter, crit rolls (one per hit), dodge, proc chances, random targets, Elite placement in Infinite. Never roll in the view.

### 6.2 Targeting
Implements combat §4. Ties (equal HP %, equal ATK) break by slot order. Taunt overrides single-target enemy attacks; the latest taunt wins. Dodge (combat §3.2) only against single-target hits.

### 6.3 Resolving an effect list
- Effects in a skill resolve **in list order**. `same` targets the previous effect's targets.
- Each effect type has one resolver in `effects/<type>.dart` (C3 §6.2). `scripted` dispatches to the 3 named handlers.
- **Damage pipeline:** `raw → mitigation → crit → element → damageBonus → damageTaken (cap 0.75) → floor → shields (oldest first) → HP`. Mark adds +0.15 to `damageTaken` as a negative reduction (combat §6).
- **Skill levels** scale `pct` of ultimates and passives (+10% per level above 1) and Ascension passive multipliers (C3 §9 item 1); durations and counts never scale.
- **Attunement** multiplies a Blessing's `pct` values, never durations or `energy_start` (combat §8.2).

### 6.4 Energy
`+20` on landing a basic attack, `+10` when hit, `+10` per kill, each × Energy gain (combat §3.4). Silence blocks gain. Kronos's `enemy_charge_rate` slows enemy mechanic charge (C3 §6.4). At 100 the ultimate is ready; casting sets it to 0.

### 6.5 Pantheon Chain
The controller tracks `lastManualUltTick`. A manual ultimate within 40 ticks (2.0 s) of the previous manual ultimate is link n+1; links ≥ 2 get `+10% × n` damage and healing for that ultimate's effects. Auto-casts never start or extend a chain. The chain resets on lapse or wave end. Emits `ChainEvent(n)`.

## 7. Event stream (sim → view, audio, analytics, tests)

Each `advance()` returns a list of events, each stamped with its tick:

| Event | Fields | Consumers |
|---|---|---|
| `WaveStart` | wave, enemies (slot, id, elite, hp) | view (spawn), audio (music layer) |
| `Attack` | actor, target(s), skillId, kind (basic/ult/pet/proc) | view (lunge, projectile vfx), audio |
| `Hit` | target, amount, crit, element matchup, shieldAbsorbed, dodged | damage numbers, hit vfx, audio |
| `Heal`, `ShieldGained` | target, amount | numbers, vfx |
| `StatusApplied`, `StatusExpired` | target, status, duration | status overlays |
| `EnergyChanged` | unit, value | portrait rings (UI spec energy band) |
| `UltReady` | unit | TAP! tab, haptic |
| `UltCast` | unit, manual, chainLink | ultimate overlay, hit-stop (view-only), frieze banner |
| `MechanicWarn` | boss, mechanicId, warnKey, inTicks | warning banner (strings §9.6) |
| `MechanicFire` | boss, mechanicId | vfx |
| `Death`, `Revive`, `Spawn` | unit | view, audio |
| `ChainEvent` | n | chain counter |
| `WaveEnd`, `RunEnd` | result (win/wipe/timeout), stats | results screen, rewards (C4), analytics |

The view may skip, merge or speed up the drawing of events (battery saver, 3x); it never changes them. Tests assert on events.

## 8. Snapshots and inputs

- **SquadSnapshot:** frozen final stats, skills (with levels and Ascension), Blessing, gear bonuses, element, roles, pantheon for each of the 4 units, plus helper and pet. Built by `pl_econ.statPipeline` (combat §2.3) before the battle. The server stores helper snapshots in the same format (GDD §9.6).
- **StageSpec:** stage id, D per wave, wave slots, twist rules (Legend), boss specs, seed.
- **Replay:** `(SquadSnapshot, StageSpec, seed, inputLog)` → identical `RunEnd`. Used by tests and by the server's spot checks of suspicious syncs (C4 §6).

## 9. Fast-forward (offline progress and Auto-Repeat estimates)

- **Offline rewards don't simulate every wave.** Per GDD and economy §11.6, they're a rate: N waves' worth per hour of the best Infinite wave, capped. `pl_econ.offline` computes them from the best-wave D and the time away (C4 §7).
- **Headless simulation** is used for: the balance tool (thousands of seeds per stage), Recommended Power fitting, Raid tier thresholds (combat §11.5), and tests. Target: one 15-wave act in ≤ 50 ms on desktop.
- **While the app is open,** idle farming really runs the battle at the chosen speed.

## 10. Implementation layout (`packages/pl_sim`)

```
lib/
  pl_sim.dart                  # public API: BattleSim, SquadSnapshot, StageSpec, events
  src/
    sim.dart                   # tick loop, phases (§6)
    rng.dart                   # xoshiro128**
    clock.dart                 # ticks, milliticks, conversions
    actors/ unit.dart enemy.dart boss.dart minion.dart pet.dart
    targeting.dart             # §6.2
    effects/ damage.dart heal.dart shield.dart status.dart energy.dart revive.dart ... scripted/*.dart
    statuses.dart              # stacking rules from combat.json statuses
    mechanics.dart             # boss and Elite timed mechanics
    chain.dart                 # §6.5
    events.dart                # §7
test/                          # C7: one test file per effect type and per boss mechanic
```

## 11. Public API (sketch)

```dart
final sim = BattleSim(content: content, squad: snapshot, stage: stageSpec, seed: seed);
final events = sim.advance(const Duration(milliseconds: 16) * speed); // returns List<SimEvent>
sim.tapUltimate(Slot.fl);          // queued for the next tick
sim.setAuto(true);                 // auto-ultimate on/off
if (sim.state == SimState.wiped) sim.revive(); // or sim.endRun();
final result = sim.result;         // RunResult: win/wipe/timeout, waves cleared, damage, kills by type
```

## 12. Definition of done

- Every effect type, status, target, synergy, Blessing, gear set, pet and boss mechanic in C3 has a unit test (C7 §3).
- The balance targets in combat §13 run as simulation tests and pass (or the failure has a decision-log entry).
- Determinism test: 1,000 random seeds give identical results on the Android emulator and on the web build in CI.

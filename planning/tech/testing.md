# Testing Strategy (C7) — Pantheon Legends: Idle RPG

**Status:** **Approved v1.0** · 2026-12-13
**Implements:** combat §13 (balance targets), economy §13–§14 (model and knobs), C2 §12, C4 §5, C5 §7
**Rule:** a feature isn't done until its tests are written and green in CI (C8 §5).

---

## 1. Test pyramid

| Level | Tool | Where | Runs |
|---|---|---|---|
| Data | Python validator → ported to Dart `test/data_test.dart` | `tools/`, `packages/pl_content` | Every commit |
| Unit (pure Dart) | `package:test` | `pl_sim`, `pl_econ`, `pl_content` | Every commit |
| Simulation and balance | `package:test` with tags `sim`, `balance` | `pl_sim/test/balance/` | Every commit (fast set), nightly (full set) |
| Server | Jest + Firebase emulators | `functions/test/` | Every commit |
| Parity (Dart ↔ TS) | Shared JSON fixtures | `tools/parity/` | Every commit |
| Widget and golden | `flutter_test`, golden files at 960×540 and 1920×1080 | `app/test/` | Every commit |
| Integration | `integration_test` on an emulator | `app/integration_test/` | Nightly and before release |
| Manual | Checklists (§7) | — | Each release candidate |

---

## 2. Data tests (`T-DATA-*`)

| Id | Checks |
|---|---|
| `T-DATA-1` | Every `data/*.json` matches its schema |
| `T-DATA-2` | Every reference resolves (units, enemies, bosses, lines, raids, sprites, vfx, string keys) |
| `T-DATA-3` | Rates, odds and weights sum to 1 |
| `T-DATA-4` | Counts: 24 summonable, 8 Gods, 4 Primordials, 40 acts × 15 waves |
| `T-DATA-5` | Currency firewall in products and paid pass tiers (C5 `T-WALL-2`) |
| `T-DATA-6` | Every string key used by data exists in `app_en.arb`; no ARB string exceeds its length limit (strings §1.4) |

## 3. Unit tests (combat engine and economy)

- **One test file per effect type** (C3 §6.2): damage pipeline order, floors and minimum 1, crit, element ×1.25/×0.85 and +10% CRIT, mitigation floor 0.20, dodge only on single-target, shields oldest first, Mark +15%.
- **Statuses:** each stacking rule in `combat.json statuses` (replace-if-longer, strongest, per-caster burn max 3, poison ramp +10%/s, taunt latest wins, bosses ×0.5 control).
- **Energy:** +20/+10/+10 × gain, silence, carry-over between waves, start-of-run effects, auto-ult rules (healer waits for < 60% or 5 s).
- **Chain:** links within 2.0 s, +10% × n from link 2, auto never links, resets on wave end.
- **Synergies:** each pantheon at 2/3/4, Tablet by role, Balanced Court with hybrids counting as primary; helper and pet never count.
- **Stat pipeline:** a worked example per tier matches combat §2 (e.g. Legendary ATK% arm +10 5★ = +54%).
- **Every unit kit:** one test per unit asserting its basic, passive and ultimate behave as combat §9 says (39 units).
- **Every boss mechanic:** timing, warning 2 s before, HP triggers, Sobek break at 8% max HP, Humbaba layers and regrowth.
- **Economy:** W(D), XP/Gold/Ore curves, caps by chapters cleared, offline formula (C4 §7), evolution and skill costs, gear enhance costs, pet Beast Spirit totals (17,700 to L60).
- **Determinism:** same inputs → same `RunResult`; 1,000 seeds on VM and web (dart2js) identical.

## 4. Balance and simulation tests (combat §13)

Run with reference squads built by `tools/sim/reference_squads.dart` at Power = RP(D):

| Id | Target |
|---|---|
| `T-BAL-1` | Regular wave clear 8–14 s at 1x at RP |
| `T-BAL-2` | Story act 3–4 min at RP |
| `T-BAL-3` | Act 5 boss 25–45 s, Act 10 boss 40–70 s |
| `T-BAL-4` | A squad at RP clears ≥ 90% of seeds with auto-ult and no revive (fits `per_chapter_base`) |
| `T-BAL-5` | Mortal/Hero/Demigod squad (cap, 3★, average gear) clears Story to the end of Chapter 3 |
| `T-BAL-6` | God Power ≈ 2× Hero at the same level |
| `T-BAL-7` | Mythic Blessing ≤ +45% unit Power |
| `T-BAL-8` | Shiny ≈ +20–25% unit Power |
| `T-BAL-9` | No unit > 50% of squad damage (Strikers ≤ 60%) |
| `T-BAL-10` | Medusa: 2 Strikers in front and no Guardian lose ≥ 70%; Guardians in front win ≥ 90% |
| `T-BAL-11` | Humbaba: no area damage ≥ 30% slower |
| `T-BAL-12` | Raid tiers: reference squad at RP(D_t) reaches tier t on ≥ 90% of seeds |
| `T-BAL-13` | Chaining all ultimates is 10–20% faster than auto, never > 25% |
| `T-BAL-14` | Perseus between Heracles and Sigurd in single-target damage; Völva's squad gain just below Odysseus |

**The fitting tool** (`tools/sim/fit_rp.dart`) adjusts `stages.recommended_power.per_chapter_base`, chapter tweaks and Raid tier thresholds, writes them to `data_src`, and sets `fitted: true`. A failing balance target needs a fix or a decision-log entry.

## 5. Economy simulation (`T-ECON-*`)

`tools/sim/economy_sim.dart` plays casual, engaged and heavy reference players (economy §2.1) for 30 days with the measured clear times:

| Id | Target (economy §13) |
|---|---|
| `T-ECON-1` | Summons per day near the model: engaged ~3,000 at day 7 and ~6,200 at day 30 (±20%) |
| `T-ECON-2` | Heavy players hit the cap; engaged reach ~60% of it; casual ~20% |
| `T-ECON-3` | Level targets: squad level ~30 / 45 / 60 / 75 at chapter starts |
| `T-ECON-4` | First T4 evolution day 7–12 for engaged |
| `T-ECON-5` | Pass players ≤ 1.4× free players' summons at equal play time |
| `T-LEVEL-1` | Summoner level: XP to next = 18 × L below 50 (total to 50 = 22,050) and 2,000 + 53 × (L − 49)² from 50 (level 99 → 100 = 134,500; total to 100 = 2,397,075); a regular kill gives 1, an Elite 5, a boss 25; level 100 is the cap; a casual model player reaches level 50 by day 7; a 3 h-a-day model player reaches level 100 in 150–210 days |
| `T-LEVEL-2` | Every `data/unlocks.json` entry with `level` locks its system below that level and unlocks it exactly on the level-up; two unlocks due together are introduced one after another |
| `T-STAT-1` | Zeus L80 3★, no gear: 8,506 HP / 1,515 ATK / 482 DEF (combat §2.4) |

## 6. Server, save and sync tests

- **Emulator suite:** every callable with valid input, missing App Check, wrong uid, rate limit, idempotent replay.
- **Sync (`T-SYNC-*`):** honest offline day at 3x accepted in full; speedhack (sim time > 3× wall time) rejected; device clock moved forward discarded; caps applied by server day; spends out of order rejected; 500-entry pages.
- **Gacha:** C5 `T-GACHA-1…8`, `T-BLESS-1`, `T-WALL-1`, `T-ODDS-1`.
- **Purchases:** webhook idempotency, refund revokes entitlements, unknown product ignored and alerted.
- **Parity:** `T-PARITY-1` (C5).

## 7. Widget, golden and integration tests

- **Goldens** for every mockup screen (01–40) at 960×540 virtual size, compared against the approved PNGs within a small pixel tolerance: layout, centring and padding regressions show up here (the owner's centring rule).
- **Integration (`T-E2E-*`):** fresh install → tutorial → guaranteed x10 → Act 1 clear; summon x10 with and without Summon Skip; buy the Newcomer's Offer with a Play test card; ad reward with a test ad; offline 2 h then claim; link Google; account deletion request.
- **Performance:** 60 fps battle with an ultimate on a mid-range emulator profile; cold start ≤ 4 s (C1 §10).

## 8. Acceptance criteria per milestone

Each milestone in E1 (`tech/implementation-plan.md`) lists the test ids that must pass. A release candidate needs: all unit, data, server and parity tests green; balance fast set green; goldens approved; the manual checklist below signed off.

**Manual release checklist:** first-time flow on a real low-end phone · battle speed 1x/2x/3x · offline and back online · summon odds screen · purchase and restore · rewarded ad no-fill · chat report and block · age screen under-13 path (chat off, no personalised ads) · account deletion · notifications quiet hours · reduce-flashing and text-size settings.

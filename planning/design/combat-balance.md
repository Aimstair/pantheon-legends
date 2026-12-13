# Combat and Balance Spec — Pantheon Legends: Idle RPG

**Status:** **Approved v1.4** (handoff dry-run fixes (2026-12-13); v1.4 keeps every v1.3 decision) · 2026-12-13 (v1.1: Pantheon Chain and the hit-stop rule, §3.5. v1.2: event unit Perseus, §9.5. v1.3: Season 1 unit the Völva, §9.6, and the Mark status, owner-approved)
**Implements:** `GDD.md` v2.5, §4 (combat), §5 (roster, evolution, shiny, pets), §7 (progression, gear, Ascension, Blessings)
**Feeds:** `tech/combat-engine.md` (C2, how the simulation runs), `data/*.json` (C3, these numbers as data), `design/economy.md` (A4, Offerings and XP pacing)

All numbers are **starting values**. The combat simulator and balance tests (§13) tune them. Every number here lives in a JSON data file, never in code.

---

## 1. Conventions

- **Time** is in seconds of simulation time. Battle speed (1x, 2x, 3x) only changes how fast simulation time plays on screen, never the results.
- **"All stats"** always means **HP, ATK and DEF**. It never includes SPD, CRIT or Energy.
- **Percent bonuses** are written as +X%. "+10% ATK" means the ATK bonus pool gets 0.10 (§2.3).
- **Damage, healing and shields** are rounded **down** to whole numbers on every hit. The minimum hit is 1.
- **Randomness** (crits, dodge, random targets, Blessing rolls, summon rolls) only ever comes from the seeded RNG (C2). The same seed, squad and stage always give the same result.
- **Roles:** ⚔️ Striker, 🔮 Mystic, 🛡️ Guardian, ✚ Support. **Tags** for Blessings also include 💨 Tempo.
- **Tiers:** T1 Mortal, T2 Hero, T3 Demigod, T4 God, T5 Primordial.

---

## 2. Stat model

### 2.1 Role templates (Level 1, tier multiplier 1.0)

| Role | HP | ATK | DEF | SPD | CRIT% | CRIT DMG | Energy gain |
|---|---|---|---|---|---|---|---|
| 🛡️ Guardian | 1,200 | 60 | 80 | 90 | 5% | 150% | 100% |
| ⚔️ Striker | 700 | 120 | 40 | 110 | 15% | 160% | 100% |
| 🔮 Mystic | 650 | 100 | 35 | 95 | 8% | 150% | 115% |
| ✚ Support | 800 | 70 | 50 | 100 | 5% | 150% | 110% |

- **Hybrid units** use a blend: 60% of the primary role's template plus 40% of the secondary's, for every stat.
- **Unit tweaks:** each unit can adjust its template by up to ±15% per stat (the "Tweak" column in §9). This gives units their personality without new templates.

### 2.2 Growth

**Base stat** (HP, ATK, DEF):

```
base = template × (1 + tweak) × tierMult × levelFactor
levelFactor = 1 + 0.06 × (level − 1)
```

| Tier | tierMult | Level cap | levelFactor at cap |
|---|---|---|---|
| T1 Mortal | 0.8 | 30 | 2.74 |
| T2 Hero | 1.0 | 40 | 3.34 |
| T3 Demigod | 1.4 | 60 | 4.54 |
| T4 God | 2.0 | 80 | 5.74 |
| T5 Primordial | 2.6 | 100 | 6.94 |

SPD, CRIT%, CRIT DMG and Energy gain come from the template and tweak only. Level and tier don't change them.

**Evolution:** the evolved form uses its own tier multiplier and its own tweak. It keeps the unit's level, so after evolving, base stats jump by the new tierMult ÷ old tierMult. A Mortal at 30 becoming a Hero goes from 0.8 to 1.0, a 25% jump.

### 2.3 The stat pipeline (order of application)

Final stats are computed in this exact order, before battle:

1. **Base:** §2.2.
2. **Core multipliers** (multiply base, in this order):
   - Ascension: 0★ +0%, 1★ +5%, 2★ +10%, 3★ +20%, 4★ +35%, 5★ +50% (all stats).
   - Shiny: +20% (all stats).
3. **Bonus pool** (one pool per stat; everything here is **added together**, then applied once):
   - Gear main stats and substats that are percentages.
   - Gear set 2-piece bonuses.
   - Blessing bonuses (after Attunement, §8.2).
   - Pantheon bonus and Balanced Court (§5).
   - Pet passive (§10).
   - Mesopotamian Tablet of Destinies (§5).

   `final = core × (1 + bonusPool)`
4. **Flat additions:** gear flat stats (CRIT% main stat, SPD substat), then Blessing flat stats (CRIT%), then pet flat stats.
5. **Caps:** CRIT% max 100%. Dodge max 40%. Damage reduction from all sources combined max 75%.

**Why a pool:** adding the bonuses before multiplying stops stacking from growing out of control. Ten +10% bonuses give +100%, not +159%.

**Battle-time effects** (buffs and debuffs during a fight) multiply the final stat while they last (§6).

---

### 2.4 Worked example (test fixture `T-STAT-1`)

Zeus (Mystic, tweak ATK +10%, HP −5%), level 80, 3★, no gear, no Blessing, not shiny:

| Stat | Base (template × tweak × 2.0 × 5.74) | × Ascension 1.20 | Battle value (rounded down) | Shiny (× 1.20 more) |
|---|---|---|---|---|
| HP | 650 × 0.95 × 2.0 × 5.74 = 7,088.9 | 8,506.68 | **8,506** | 10,208 |
| ATK | 100 × 1.10 × 2.0 × 5.74 = 1,262.8 | 1,515.36 | **1,515** | 1,818 |
| DEF | 35 × 1.00 × 2.0 × 5.74 = 401.8 | 482.16 | **482** | 578 |
| SPD, CRIT, CRIT DMG, Energy gain | 95 · 8% · 150% · 115% | unchanged | 95 · 8% · 150% · 115% | unchanged |

## 3. Combat formulas

### 3.1 Attack timing

```
attackInterval = 1.6 s × 100 / SPD
```

- A SPD 100 unit attacks every 1.6 s. A SPD 110 Striker attacks every ~1.45 s.
- The first attack of each wave happens after a random delay of 0–0.4 s (seeded) to break up synchronised attacks.
- SPD buffs and debuffs change the interval of the **next** attack.

### 3.2 Damage

```
raw          = attacker ATK × skill multiplier
mitigation   = 1 / (1 + targetDEF / (2.5 × attacker ATK))      (minimum 0.20)
critMult     = CRIT DMG if crit, else 1.0
elementMult  = 1.25 advantage · 0.85 disadvantage · 1.0 neutral
damageBonus  = 1 + sum of "damage dealt" bonuses (ultimate damage, boss damage, Blessings, buffs)
damageTaken  = 1 − sum of "damage taken" reductions (capped at 0.75)

damage = floor(raw × mitigation × critMult × elementMult × damageBonus × damageTaken)   (minimum 1)
```

- **Mitigation is a ratio.** It compares the target's DEF with the attacker's ATK, so it works at any level. When DEF equals ATK, the target takes 71%. A Guardian with twice the enemy's ATK in DEF takes 56%.
- **Element advantage** also gives +10% CRIT chance for that hit (GDD §4.6).
- **Crit roll:** one seeded roll per hit against CRIT% (plus element bonus). Damage-over-time and healing never crit.
- **Dodge** avoids **single-target** hits completely (basic attacks and single-target skills). It never avoids area hits, ultimates or damage-over-time.

### 3.3 Healing, shields and lifesteal

```
heal   = floor(healer ATK × heal multiplier × (1 + healing bonus))      or a stated % of the target's max HP
shield = floor(caster stat × shield multiplier × (1 + shield bonus))    absorbs damage first, lasts 6 s unless stated
lifesteal heal = floor(damage dealt × lifesteal %)
```

- Healing can't exceed max HP. Overheal is lost.
- Shields from different sources stack. Hits drain the oldest shield first.
- "Healing bonus" also boosts lifesteal. "Shield bonus" applies to shields the unit **gives**. Warden's "shields received" applies to shields the unit **gets**.

### 3.4 Energy

| Event | Energy |
|---|---|
| Landing a basic attack | +20 |
| Being hit (any damage) | +10 |
| Killing an enemy | +10 |

- Every gain is multiplied by the unit's **Energy gain** stat.
- At **100 Energy** the ultimate is ready. Energy stops at 100. Casting resets it to 0.
- Energy carries over between waves within a run.
- Units start each **run** (a Story act, a Legend Stage, an Infinite run or a Raid) at 0 Energy, unless an effect says otherwise.
- **Silence** (from some enemies) blocks Energy gain while it lasts.

### 3.5 Casting ultimates

- **Manual:** the player taps a portrait at 100 Energy. The ultimate fires on the next simulation tick (C2 defines tick length).
- **Auto-ultimate** (GDD §4.3): casts as soon as Energy is 100, with two smart rules:
  - **Support healers** wait until an ally is below 60% HP or 5 s have passed, whichever is first.
  - **Taunt ultimates** wait until at least one enemy is alive and attacking.
- Ultimates are instant in simulation time. Their presentation (GDD §4.8) plays on top.
- **Hit-stop:** a manual ultimate pauses the simulation clock for a short beat: Demigod 0.15 s, God 0.3 s, Primordial 0.5 s, a chained ultimate 0.1 s; Mortal, Hero and every auto-cast ultimate 0 s. Divided by the battle speed (2x halves it). **The clock stops, so results are identical** with or without hit-stops; Raid and Infinite timers stop with it.
- **Pantheon Chain:** a manual ultimate tapped within **2.0 s of simulation time** after the previous manual ultimate extends the chain. The n-th ultimate in a chain deals **+10% × n damage and healing** for n ≥ 2 (x2 +20%, x3 +30%, x4 +40%, the most with 4 units). The window restarts on each link; the chain ends when it lapses or the wave ends. **Auto-cast ultimates never start or extend a chain**, the helper's included.
- The chain bonus is a manual-play reward like Infinite's +10% Offerings. **Recommended Power assumes auto-ultimate and no chains**, so auto players are never short of the power a stage asks for.

### 3.6 Runs, waves and HP

- **HP and Energy carry over** between waves within a run. Dead units stay down until the run ends or a revive brings them back.
- **Between waves:** every living unit heals **10% of max HP** during the 1 s wave transition.
- **Wipe:** when all 4 squad units are down, the run is lost. The helper and pet don't keep a run alive.
- **Revive** (the ad revive or the free fallback, GDD §9.1): every unit returns at **50% HP and 50 Energy** and the current wave continues.

---

## 4. Targeting

### 4.1 Formation

- **Player side:** Front Left, Front Right, Back Left, Back Right, plus the **helper** in a centre-back "Ally" slot. The pet floats behind and can't be targeted.
- **Enemy side:** 3–6 enemies per wave, in a front row and a back row. The wave data places them.

### 4.2 Enemy targeting (who enemies hit)

| Enemy type | Basic attack target |
|---|---|
| Grunt, Brute | A random living **front-row** unit. Back row and helper only when the front row is down |
| Ranged | Any living unit, random |
| Skirmisher | The living unit with the **lowest current HP %**, any row |
| Boss | Per its kit (§11) |

- **Taunt:** all enemy single-target attacks hit the taunting unit while taunt lasts, whatever their normal rule. With two taunters, the most recent taunt wins.

### 4.3 Player targeting (who our units hit)

- **Default basic attack:** the frontmost living enemy (front row first, then left to right).
- **Skills** state their target: lowest HP, highest HP, highest ATK, random N, all, front row, back row or chain.
- **Chain:** hits the first target, then jumps to the nearest enemy not yet hit.

---

## 5. Synergies

### 5.1 Pantheon bonus (GDD §4.5)

Counts the 4 squad units only. The helper and pet don't count.

| Pantheon | Signature bonus at 2 / 3 / 4 units | 3-unit passive | 4-unit passive (upgraded) |
|---|---|---|---|
| **Greek** | ATK +8% / +15% / +25% | **Glory:** each unit's first ultimate in every wave deals +15% damage | Glory +30% |
| **Norse** | HP +8% / +15% / +25% | **Berserk:** units below 50% HP get +15% ATK | Berserk +25% ATK, plus 5% lifesteal while active |
| **Egyptian** | Lifesteal 3% / 5% / 8% | **Rebirth:** the first squad unit to die each run revives at 20% HP | Rebirth at 40% HP |
| **Mesopotamian** | **Tablet of Destinies** (role-adaptive): 8% / 15% / 25% | **Decree:** each ultimate gives +10 Energy to the ally with the least | Decree +20 Energy |

**Tablet of Destinies** gives each unit the bonus for its **primary** role:
- ⚔️ Strikers and 🔮 Mystics: ATK.
- 🛡️ Guardians: HP and DEF (each at the full %).
- ✚ Supports: healing and shields given.

### 5.2 Balanced Court

One unit of each role (⚔️, 🔮, 🛡️, ✚) gives **+10% all stats** to the squad.
- **A hybrid unit counts as its primary role** for Balanced Court.

---

## 6. Status effects

| Effect | What it does | Stacking |
|---|---|---|
| **Stun** | Can't attack or cast. Attack timer and Energy pause | Doesn't stack; a new stun replaces the old one if it's longer |
| **Freeze** | Same as stun (the ice look) | As stun |
| **Petrify** (Medusa) | Same as stun, but the unit takes 50% less damage | As stun |
| **Slow** | −X% SPD | The strongest applies |
| **Silence** | No Energy gain | Refreshes the duration |
| **Mark** | Takes +15% damage from every source until the wave ends or it dies | One Mark per enemy; a new Mark moves it |
| **Burn** | X% of the caster's ATK as damage each second | Up to 3 stacks from different casters |
| **Poison** | X% of the caster's ATK each second; ramps +10% each second it stays | One stack per caster; refreshes the duration |
| **DEF down / ATK down** | −X% of the stat | The strongest of each applies |
| **ATK up / SPD up** | +X% of the stat | The strongest of each applies |
| **Taunt** | Forces enemy single-target attacks onto this unit | The latest wins |
| **Shield** | Absorbs damage | Stacks (§3.3) |
| **Cleanse** | Removes the newest debuff (stun, freeze, petrify, slow, silence, burn, poison, stat down) | — |
| **Revive** | Returns a fallen unit at a stated % HP | Each revive effect works once per run unless stated |

**Bosses** have **50% shorter** stun, freeze, petrify and slow durations. Story bosses and Raid bosses can't be killed instantly by execute effects.

---

## 7. Gear numbers (GDD §7.1)

### 7.1 Main stat

| Slot | Main stat options |
|---|---|
| Head | HP% or CRIT% (flat) |
| Body | DEF% or HP% |
| Arm | ATK% or SPD% |

**Value at +0** by rarity:

| Rarity | HP% / ATK% / DEF% | SPD% | CRIT% (flat) |
|---|---|---|---|
| Common | 8% | 4% | 4% |
| Rare | 12% | 6% | 6% |
| Epic | 16% | 8% | 8% |
| Legendary | 20% | 10% | 10% |

- **Enhancement** (+0 to +10): each level adds **10% of the +0 value**. At +10 the main stat is double its +0 value.
- **Gear Ascension** multiplies the main stat: 1★ ×1.06, 2★ ×1.12, 3★ ×1.18, 4★ ×1.26, 5★ ×1.35.
- **Example:** a Legendary ATK% Arm at +10 and 5★ gives 20% × 2 × 1.35 = **+54% ATK** to the bonus pool.

### 7.2 Substats

- **Count:** Common 1, Rare 2, Epic 3, Legendary 3. **3★ Ascension adds 1 slot** (max 4).
- **No duplicate substats** on one piece, and a substat can't repeat the main stat.
- Each substat rolls a value in its range (seeded), and **Reforge** rerolls them.

| Substat | Common | Rare | Epic | Legendary |
|---|---|---|---|---|
| HP% / ATK% / DEF% | 2–3% | 3–4% | 4–5% | 5–6% |
| SPD% | 1–2% | 2–3% | 3% | 3–4% |
| CRIT% (flat) | 1–2% | 2–3% | 3% | 3–4% |
| CRIT DMG | 3–4% | 4–6% | 6–7% | 7–8% |
| Energy gain | 2–3% | 3–4% | 4–5% | 5–6% |

### 7.3 Set bonuses (launch sets)

| Set | 2-piece (bonus pool) | 3-piece skill |
|---|---|---|
| **Titanbane** | +12% ATK | Ultimates deal +25% damage to bosses |
| **Lion-Gate** | +8% all stats | Basic attacks have a 15% chance to give +20 extra Energy |

**5★ pieces:** each 5★ piece in a set adds 10% to that set's 2-piece number for its wearer (GDD §7.1). Example: 2 Titanbane pieces at 5★ give +12% × 1.2 = +14.4% ATK.

---

## 8. Blessings (GDD §7.4)

### 8.1 The 15 launch Blessings

The numbers in GDD §7.4 are the base values. Added clarifications:
- "+X% healing" boosts heals and lifesteal the unit gives. "Shields" means shields the unit gives (Warden also boosts shields it receives).
- "Ultimate +X% damage" goes in the damage bonus (§3.2), for ultimates only.
- **Voice of the Gods:** the squad's +10% all stats is a **battle-time buff**, removed when the holder falls and restored on revive.
- **Battle-Priest:** the 2% heal triggers on every basic attack that hits, on the lowest-HP % ally.
- **Oracle's Sight:** the unit starts each **run** with 50 Energy.
- **Aegis-Born:** "taunts and shields +15%" means taunt duration +15% and shields given +15%.

### 8.2 Attunement

- A Blessing tag matching **one** of the unit's roles: every number on the Blessing **×1.2**.
- A **hybrid Blessing** on a **hybrid unit** with **both** roles matching: **×1.3**.
- Durations, the 50 starting Energy and the once-per-8 s cleanse timer are not scaled. Only percentages are.

### 8.3 Roll odds

- **Normal roll:** rarity first (Common 50%, Rare 30%, Epic 15%, Legendary 4.5%, Mythic 0.5%), then an equal share among that rarity's Blessings.
- **Focused roll:** only Blessings carrying the chosen tag can land. The rarity odds are reweighted over the rarities that hold such a Blessing.

| Focused tag | Possible results | Rarity odds after reweighting |
|---|---|---|
| ⚔️ Striker | Fierce, Hawk-Eyed, Bloodthirsty or Battle-Priest (Epic, split equally), Chosen of the Fates | Common 52.36% · Rare 31.41% · Epic 15.71% · Mythic 0.52% |
| 🔮 Mystic | Arcane, Storm-Sage, Oracle's Sight | Common 71.94% · Epic 21.58% · Legendary 6.47% |
| 🛡️ Guardian | Sturdy, Battle-Hardened or Warden (Rare, split equally), Aegis-Born | Common 59.17% · Rare 35.50% · Legendary 5.33% |
| ✚ Support | Gentle, Warden, Battle-Priest, Voice of the Gods | Common 52.36% · Rare 31.41% · Epic 15.71% · Mythic 0.52% |
| 💨 Tempo | Zealous, Storm-Sage | Rare 66.67% · Epic 33.33% |

**Rule:** keep the base rarity odds, drop the rarities with no Blessing carrying the tag, and divide by what's left. Within a rarity, matching Blessings share equally. The code computes these from `blessings.json` (C5), the odds screen shows the computed values, and a test checks them against this table (§13).

---

## 9. Unit kits

**How to read:**
- Multipliers are % of the unit's ATK unless stated.
- "Tweak" adjusts the role template (§2.1).
- Every unit has **1 basic attack, 1 passive and 1 ultimate**. Evolved forms upgrade the ultimate and **add a second passive**.
- **Skill enhancement** (levels 1–5, Myth Relics): each level above 1 adds **+10%** to the ultimate's multipliers and the passive's percentages (level 5 = +40%). Durations and counts don't scale.
- **Hybrid units** (confirmed here, GDD §7.4): **Heracles ⚔️🛡️, Valkyrie ✚⚔️, Enkidu 🛡️⚔️, Marduk 🛡️✚**.

### 9.1 Greek

| Unit | Tier · Role · Element | Tweak | Basic | Passive | Ultimate |
|---|---|---|---|---|---|
| **Spartan Hoplite** | T1 · 🛡️ · 🔥 | DEF +10% | 90% to front enemy | **Phalanx:** +10% DEF for each other Greek or Guardian unit in the front row (max +20%) | **Shield Wall:** taunt 4 s; front row gets a shield of 15% of the Hoplite's max HP |
| **Odysseus** | T2 · ✚ · 🌊 | SPD +10% | 80% to the enemy with the highest ATK | **Cunning:** all allies start each run with +20 Energy | **Gambit of the Horse:** all allies +30 Energy and +15% ATK for 5 s |
| **Heracles** | T3 · ⚔️🛡️ · 🔥 | HP +10% | 120% to front enemy | **Twelve Labors:** each kill gives +2% ATK for the run (max 12 stacks, +24%) | **Club of Nemea:** 380% to front enemy; then taunt 2 s and a shield of 10% max HP |
| **Athena** | T4 · 🛡️ · ☀️ | ATK +10% | 100% to front enemy | **Aegis:** back-row allies take 10% less damage | **Gorgoneion:** taunt 4 s; all allies get a shield of 20% of Athena's max HP; front-row enemies stunned 1 s |
| **Zeus** | T4 · 🔮 · ⚡ | ATK +10%, HP −5% | 110% to a random enemy | **Thunderer:** basic attacks have a 20% chance to chain to 1 more enemy for 50% | **Aegis Storm:** chain lightning hits 4 enemies for 260% each; the first is stunned 1 s |
| **Kronos** | T5 · 🔮 · 🌑 | HP +10% | 120% to the back-most enemy | **Devourer of Time:** enemies gain 20% less Energy (bosses 10%); allies +10% SPD | **Scythe of Ages:** 300% to all enemies and slow 30% for 4 s; the ally with the least Energy is set to 50 |

**Evolved forms:**

| Form | Tier | Ultimate upgrade | New passive |
|---|---|---|---|
| Spartan Champion | T2 | Shield 20%, taunt 5 s | **Hold the Line:** once per run, below 30% HP, gain a shield of 25% max HP |
| Bronze Colossus of Sparta | T3 | Also stuns the front enemy 1.5 s | **Bronze Body:** takes 10% less damage from bosses |
| Heracles, Ascended | T4 | 450%, plus 50% splash to adjacent enemies | **Apotheosis:** immune to stun; +10% HP |

### 9.2 Norse

| Unit | Tier · Role · Element | Tweak | Basic | Passive | Ultimate |
|---|---|---|---|---|---|
| **Shieldmaiden** | T1 · 🛡️ · 🌊 | HP +5% | 90% to front enemy | **Linden Shield:** every 4th hit taken is reduced by 40% | **Shield Charge:** 200% to front enemy, stun 1 s, self-shield 15% max HP |
| **Sigurd** | T2 · ⚔️ · ⚡ | ATK +5% | 115% to front enemy | **Dragon's Blood:** +15% damage to Elites and bosses | **Gram:** 350% to the highest-HP enemy, ignoring 30% of its DEF |
| **Valkyrie** | T3 · ✚⚔️ · ☀️ | SPD +10% | 100% to front enemy | **Chooser of the Slain:** the first ally to fall each run revives at 30% HP | **Ride of the Valkyries:** 180% to 3 random enemies; all allies heal 8% of max HP |
| **Thor** | T4 · ⚔️ · ⚡ | ATK +10% | 125% to front enemy | **Mjölnir's Return:** every 3rd basic attack hits twice | **Thunderstrike:** 450% to front enemy and 120% to all others; front enemy stunned 1.5 s |
| **Loki** | T4 · 🔮 · 🔥 | SPD +10% | 100% to a random enemy, −5% ATK for 6 s (max 3 stacks) | **Shapeshifter:** 15% dodge | **Mischief:** 200% to all enemies; −25% ATK and −20% DEF for 5 s |
| **Ymir** | T5 · 🛡️ · 🌊 | HP +15% | 110% to the whole front row | **Primordial Frost:** enemies that hit Ymir lose 5% SPD for 4 s (max 4 stacks) | **Rime-Giant's Wrath:** taunt 5 s, self-shield 30% max HP; 200% to all enemies and freeze 1.5 s |

**Evolved forms:**

| Form | Tier | Ultimate upgrade | New passive |
|---|---|---|---|
| Shield-Jarl | T2 | Stun 1.5 s, shield 20% | **Shield Brothers:** allies next to it get +10% DEF |
| Einherjar Warlord | T3 | Hits the whole front row | **Valhalla-Bound:** revives once per run at 40% HP |
| Valkyrie Queen | T4 | Heal 12%, plus +10% ATK to all allies for 5 s | **Einherjar's Call:** revived allies get +20% ATK for 6 s; the passive revive is at 50% HP |

### 9.3 Egyptian

| Unit | Tier · Role · Element | Tweak | Basic | Passive | Ultimate |
|---|---|---|---|---|---|
| **Medjay Archer** | T1 · ⚔️ · 🔥 | CRIT% +5 points | 110% to the lowest-HP enemy | **Desert Hunter:** +10% CRIT% | **Volley:** 5 arrows of 90% at random enemies |
| **Setne Khamwas** | T2 · 🔮 · 🌑 | Energy gain +10% | 100% to front enemy | **Book of Thoth:** enemies below 30% HP take +15% damage from him | **Spell of the Book:** 220% to all enemies; silence 3 s (bosses 1 s) |
| **Sphinx** | T3 · 🛡️ · ⚡ | DEF +10% | 100% to front enemy | **Riddle:** enemies that hit the Sphinx have a 15% chance to be stunned 1 s (once per 3 s per enemy) | **Riddle of Ages:** taunt 4 s, self-shield 25% max HP; stun the 2 highest-ATK enemies 2 s |
| **Anubis** | T4 · ✚ · 🌑 | ATK +10% | 100% to the lowest-HP enemy | **Weigher of Hearts:** all allies get 6% lifesteal | **Judgment:** 250% to the lowest-HP enemy, executing a non-boss below 20% HP; allies split a heal equal to 30% of the damage dealt |
| **Ra** | T4 · 🔮 · ☀️ | ATK +5%, CRIT% +5 points | 110% to front enemy plus burn 5% for 3 s | **Sun Barque:** every 10 s all allies heal 3% of max HP | **Solar Flare:** 320% to all enemies plus burn 10% for 4 s |
| **Apep** | T5 · ⚔️ · 🌊 | ATK +15%, DEF −10% | 130% to front enemy plus poison 4% for 4 s | **Coils:** repeated hits on the same target deal +6% each (max 5 stacks; resets on a new target) | **Swallow the Light:** 600% to the highest-ATK enemy, removing its buffs; Apep heals 20% of max HP |

**Evolved forms:**

| Form | Tier | Ultimate upgrade | New passive |
|---|---|---|---|
| Medjay Captain | T2 | 7 arrows | **Patrol Command:** allied Strikers get +8% CRIT% |
| Sun-Blessed Medjay | T3 | Arrows apply burn 5% for 4 s | **Blessed Aim:** crits give +3 Energy |
| Great Sphinx of Giza | T4 | Stuns the 3 highest-ATK enemies | **Guardian of the Plateau:** back-row allies get +15% DEF |

### 9.4 Mesopotamian

| Unit | Tier · Role · Element | Tweak | Basic | Passive | Ultimate |
|---|---|---|---|---|---|
| **Priestess of Uruk** | T1 · ✚ · 🌊 | HP +5% | 70% to front enemy | **Temple Rites:** every 8 s heals the lowest-HP ally for 120% ATK | **Hymn of Inanna:** heals all allies for 180% ATK |
| **Enkidu** | T2 · 🛡️⚔️ · 🔥 | ATK +10% | 110% to front enemy | **Wild Strength:** +15% ATK above 50% HP; +15% DEF below 50% HP | **Bull-Wrestler:** 260% to front enemy; taunt 3 s |
| **Gilgamesh** | T3 · ⚔️ · 🌊 | CRIT DMG +15 points | 120% to front enemy | **Two-Thirds Divine:** +10% ATK for each other Mesopotamian ally (max +20%) | **Fall of Humbaba:** 420% to front enemy, ignoring shields |
| **Ishtar** | T4 · 🔮 · ☀️ | CRIT% +5 points | 105% to a random enemy | **Morning Star:** all allies get +10% CRIT% | **Descent and Return:** 280% to all enemies; all allies +20% ATK for 5 s |
| **Marduk** | T4 · 🛡️✚ · ⚡ | DEF +10% | 100% to front enemy | **Fifty Names:** shields on allies are 20% stronger | **Four Winds:** taunt 3 s; all allies get a shield of 18% of Marduk's max HP; all enemies stunned 1.5 s |
| **Tiamat** | T5 · 🔮 · 🌑 | HP +10%, ATK +5% | 120% to 2 random enemies | **Mother of Monsters:** every 15 s spawns a Chaos Spawn ally (20% of Tiamat's HP and ATK, lasts 10 s, max 1) | **Primordial Flood:** 350% to all enemies; −30% DEF for 5 s |

**Evolved forms:**

| Form | Tier | Ultimate upgrade | New passive |
|---|---|---|---|
| High Priestess of Inanna | T2 | Also cleanses 1 debuff from every ally | **Sacred Grove:** +15% healing |
| Oracle of the Ziggurat | T3 | Also shields all allies for 10% of her max HP | **Foresight:** the first lethal hit on any ally each run leaves them at 1 HP |
| Gilgamesh, King of Uruk | T4 | 500% to front enemy, then 150% to all | **Walls of Uruk:** all allies +8% DEF |

**Chaos Spawn** (Tiamat's minion): a melee Grunt-type ally. It can be targeted like a front-row unit, attacks every 1.6 s for 80% of its ATK and doesn't count toward wipes.

### 9.5 Event units (limited, earned only; GDD §9.5)

| Unit | Tier · Role · Element | Tweak | Basic | Passive | Ultimate |
|---|---|---|---|---|---|
| **Perseus** (Greek; first event "Trials of Olympus") | T3 · ⚔️ · ☀️ | SPD +10% | 115% to the lowest-HP enemy | **Mirrored Shield:** the first stun, freeze or petrify on Perseus each wave is blocked | **Wings of Hermes:** 360% to the lowest-HP enemy; if it falls, 50% of the damage dealt carries to the next lowest-HP enemy |

**Evolved form** (Event Relics, see below):

| Form | Tier | Ultimate upgrade | New passive |
|---|---|---|---|
| Perseus, Gorgon-Slayer | T4 | **Head of Medusa:** 300% to all enemies and petrifies the front row 2 s (bosses 1 s, §6) | **Stone Stare:** stunned or petrified enemies take +20% damage from Perseus |

- **Element:** Divine, so he has the advantage on Medusa (Abyss) and the rest of Othrys' Abyss bosses.
- **Mirrored Shield** answers Medusa's Stone Gaze for him only; the formation lesson still applies to the rest of the squad.
- **Evolution cost:** the T3 → T4 step of `design/economy.md` §6.1, with **Event Relics in place of Legend Crests** (30) and **Greek Sigils** as his myth material. Event Relics come only from the event and its Echo (GDD §9.5).
- **Shiny, Ascension, Blessings, skill enhancement:** as any other unit.
- **Balance check (§13):** at equal investment Perseus's single-target damage sits between Heracles and Sigurd; he is a strong event reward, not a must-have.


---

### 9.6 Season units (Pilgrimage Pass, GDD §9.9)

One per 6-week season, earned free at pass tier 50 (its shiny on the paid track at tier 50). Not in the summon pool, not craftable.

| Unit | Tier · Role · Element | Tweak | Basic | Passive | Ultimate |
|---|---|---|---|---|---|
| **The Völva, Seeress of Hel** (Norse; Season 1) | T3 · ✚ · 🌑 | Energy gain +10% | 90% to the front enemy | **Seiðr Sight:** at the start of each wave the enemy with the highest ATK is Marked (§7, +15% damage taken) | **Prophecy of Ragnarök:** all allies +25 Energy; all enemies −20% DEF for 5 s; Marked enemies are also silenced 2 s |

- **Role:** Support that boosts and weakens, unlike the Valkyrie (revive), Priestess (heal) and Anubis (lifesteal). Abyss, so she has the advantage on Divine enemies.
- **No evolution at launch.** A T4 form can come with the Season 1 rerun (Pilgrimage Rerun), with Norse Sigils and Season Relics.
- **Shiny, Ascension, Blessings, skill enhancement:** as any other unit. Copies for Ascension come from the Season 1 rerun only.
- **Balance check (§13):** at equal investment her squad damage gain sits just below Odysseus with Gambit of the Horse; she is a good pass reward, not a must-have.

## 10. Pets (GDD §5.7)

- **Pet level** (1–60) scales the passive and skill linearly from the **L1** value to **double** at L60.
- **Pet Ascension** multiplies both: 1★ ×1.05, 2★ ×1.10, 3★ ×1.20, 4★ ×1.35, 5★ ×1.50. **Shiny** ×1.20.
- **Active skill:** first cast 6 s into each wave's fight, then every **12 s**. Damage skills use the **squad's average ATK**. Pet damage can't crit and has the pet's element.
- **Passive:** goes into the squad's bonus pool (§2.3).

| Pet (Amduat Egg) | Tier | Passive at L1 | Active skill at L1 |
|---|---|---|---|
| Sacred Scarab | T2 | +5% DEF | Shield the front row for 10% of their max HP |
| Odin's Ravens | T2 | +8% Energy gain | +25 Energy to the ally with the least |
| Pegasus Foal | T3 | +5% HP | Heal the lowest-HP ally for 15% of max HP |
| Cerberus Pup | T3 | +5% ATK | 3 bites of 80% to 3 random enemies |
| Sleipnir Foal | T3 | +5% SPD | +30% SPD to all allies for 4 s |
| Bennu Chick | T4 | +5% healing | Heal all allies 6% of max HP and cleanse 1 debuff |

**Hatch weights** (Amduat Egg): **T2 70% (35% each), T3 27% (9% each), T4 3%** (Bennu Chick). Shiny 1% per hatch.

Parked (Egg II): Lamassu Cub (T4), Mušḫuššu Hatchling (T3), values in GDD §5.7.

---

## 11. Enemies and bosses

### 11.1 Stage difficulty (D)

Every stage has a difficulty number **D**. Enemy stats, Recommended Power and (in the economy doc) Offerings payouts all scale with it.

| Mode | D |
|---|---|
| Story, chapter c, act a, wave w | `40 × (c − 1) + 4 × (a − 1) + 0.2 × (w − 1)` |
| Infinite for chapter c, wave n | `40 × c + 0.5 × (n − 1)` |
| Legend Stage, stage s (1–5) of a trial in chapter c | `40 × (c − 1) + 24 + 4 × s` |
| Raid | Fixed per Raid boss (§11.5) |

```
enemy stat (HP, ATK, DEF) = archetype template × chapter tweak × 1.024 ^ D
```

- A chapter covers 40 D. That's ×2.6 in enemy stats per chapter, and ×43 from the first wave of Othrys to the last wave of Apsû.
- **Infinite** starts where the chapter ends and climbs half a D per wave. Wave 200 of Othrys Infinite is D 139.5, as hard as mid Apsû.

### 11.2 Archetype templates (at D 0)

| Archetype | HP | ATK | DEF | SPD | Targeting | Notes |
|---|---|---|---|---|---|---|
| Grunt | 400 | 35 | 30 | 90 | Front row | — |
| Ranged | 280 | 40 | 20 | 100 | Any, random | Back row of the enemy formation |
| Skirmisher | 300 | 30 | 20 | 120 | Lowest HP % | 10% dodge |
| Brute | 900 | 50 | 50 | 70 | Front row | Every 4th attack hits the whole front row for 70% |
| **Elite** | ×3 HP, ×1.5 ATK | | | | As its archetype | One extra skill (§11.4); 1.5x sprite scale, palette shift, aura |

### 11.3 Chapter enemies

| Chapter | Grunt | Ranged | Skirmisher | Brute | Element lean |
|---|---|---|---|---|---|
| Othrys | Minotaur ⚡ | Satyr Piper 🔥 | Harpy ⚡ | Cyclops 🔥 | ⚡ 🔥 ☀️ (some Divine-touched variants) |
| Ginnungagap | Draugr 🌊 | Frost Giant Hurler 🌊 | Frost Wolf ⚡ | Troll ⚡ | 🌊 ⚡ |
| Amduat | Mummy 🌑 | Serpent Priest 🌑 (poison 3% for 4 s) | Scarab Swarm 🔥 | Jackal Guard 🔥 | 🌑 🔥 |
| Apsû | Galla Demon 🌑 | Scorpion-Man Archer ☀️ | Anzu Bird 🌊 | Mušḫuššu 🌊 | 🌊 🌑 ☀️ |

**Wave composition:**
- Waves 1–4: 3 enemies. Waves 5–9: 4. Waves 10–14: 5 (one may be an Elite from wave 10). Wave 15: the act boss plus 2 regulars.
- A chapter's acts mix its 4 archetypes. Each act leans on 2 of them, so element advantage changes from act to act. The wave tables in `data/waves.json` (C3) are generated from these rules and then hand-checked.

### 11.4 Elite skills (one per Elite, from this list)

| Skill | Effect |
|---|---|
| Enrage | Below 50% HP: +30% ATK |
| Guard | Shields itself for 20% of max HP every 10 s |
| Rally | Allies get +15% ATK while it lives |
| Venom | Basic attacks poison 3% for 4 s |

### 11.5 Bosses

**Story bosses** use a boss template: HP = 25 × Grunt HP, ATK = 3 × Grunt ATK, DEF = 2 × Grunt DEF, SPD 80, all × 1.024^D. Act 10 bosses get ×1.5 HP. Bosses don't count as "regular" for execute effects and have halved control durations (§6).

| Boss | Where | Element | Mechanic |
|---|---|---|---|
| **Medusa** | Othrys Act 5 | 🌑 | **Stone Gaze** every 12 s (2 s warning glow): petrifies the **front row** for 3 s. The fight teaches formation: put sturdy units in front and damage in back. |
| **Kronos** | Othrys Act 10 | 🌑 | **Devour Time** every 15 s: all allies lose 30 Energy. At 50% HP summons 2 Titan Elites (Brute, Enrage) |
| **Fenrir** | Ginnungagap Act 5 | ⚡ | Bites the lowest-HP % unit. Below 50% HP: +40% SPD, +20% ATK |
| **Ymir** | Ginnungagap Act 10 | 🌊 | **Endless Winter** every 10 s: all allies −10% SPD (stacks to 3, can be cleansed). At 50% HP: freezes the back row 2 s |
| **Sobek** | Amduat Act 5 | 🌊 | **Death Roll** every 14 s: grabs a random unit, stuns it 3 s and deals 40% ATK per second. Dealing 8% of Sobek's max HP during the roll frees the unit |
| **Apep** | Amduat Act 10 | 🌑 | **Eclipse** every 20 s: 6 s of darkness, healing −50%. Below 50% HP: Eclipse every 14 s |
| **Humbaba** | Apsû Act 5 | 🔥 | **Seven Radiances:** starts with 7 shield layers, each 4% of max HP. Each layer left reduces damage taken by 8%. Layers regrow one every 15 s |
| **Tiamat** | Apsû Act 10 | 🌑 | Spawns 2 Chaos Monsters (Grunts) every 20 s. At 50% HP: **Primordial Flood**, 150% ATK to all allies, then every 25 s |

**Raid bosses** (90 s, can't be beaten, damage decides the tier):

| Raid boss | Element | Fixed D | HP | Mechanic |
|---|---|---|---|---|
| **Typhon** (Raid I · Etna, Typhon's Prison) | ⚡ | 80 | Effectively infinite (999× boss HP) | **Storm Front** every 15 s: 100% ATK to all allies and stuns a random unit 1 s |
| **Bull of Heaven** (Raid II · Uruk, the Bull's Rampage) | ☀️ | 160 | As above | **Charge** every 12 s: front row stunned 2 s and the back row becomes targetable as front row for 4 s |

**Raid damage tiers:** a tier's threshold is the damage a **reference squad** with Power = RP(D_t) deals to the boss in 90 s, simulated (§12).

| Tier | Raid I D_t | Raid II D_t | Gear rarity |
|---|---|---|---|
| Bronze | 60 | 140 | Common |
| Silver | 80 | 160 | Rare |
| Gold | 100 | 180 | Epic |
| Divine | 130 | 210 | Legendary |

---

## 12. Power score and Recommended Power

### 12.1 Unit Power

```
unitPower = (HP / 8 + ATK × 2 + DEF × 1.5)
            × (1 + CRIT% × (CRIT DMG − 1))
            × (SPD / 100)
            × sqrt(Energy gain)
            × (1 + 0.05 × skill levels above 1, summed over ultimate and passive)
```

Uses the final stats from §2.3 (gear, Blessing, Ascension, shiny included; synergies not, since they depend on the team).

### 12.2 Squad Power

```
squadPower = (sum of the 4 units' Power) × (1 + synergy bonus) × (1 + petFactor)
synergy bonus = the active pantheon and Balanced Court percentages averaged over HP, ATK and DEF
petFactor = 0.03 at pet L1, rising linearly to 0.08 at L60, × pet Ascension and shiny multipliers
```

The helper isn't included. Elements aren't included (the squad screen shows matchups separately).

### 12.3 Recommended Power

```
RP(D) = 1,500 × 1.024 ^ D
```

- **Meaning:** a squad at RP(D) clears the stage on **at least 90% of seeds** with auto-ultimate, without a revive.
- The formula is the starting point. The balance tooling (§13) fits the constant per chapter by simulating reference squads, and writes the fitted values into `data/stages.json`.
- **UI colours:** green at ≥ 100% of RP, yellow at 80–99%, red below 80% (GDD §9.9).

---

## 13. Balance targets and tests

These targets become automated tests in the combat simulator (C7). A change that breaks one needs a decision-log entry.

**Pacing:**

| Target | Value |
|---|---|
| Regular wave clear at RP | 8–14 s at 1x |
| Story act at RP | 3–4 min at 1x |
| Act 5 / Act 10 boss at RP | 25–45 s / 40–70 s |
| Raid | Always 90 s |

**Power curve:**

| Check | Target |
|---|---|
| Squad level at the start of each chapter (economy doc confirms XP pacing) | Ch 1: 1 · Ch 2: ~30 · Ch 3: ~45 · Ch 4: ~60 · end of Ch 4: ~75 |
| Mortal, Hero and Demigod squad (no Gods), at cap, 3★, average gear | Clears Story to the end of Chapter 3 at RP |
| Same tier and level, God vs Hero | God Power ≈ 2× Hero |
| Mythic Blessing vs no Blessing on the same unit | ≤ +45% unit Power |
| Shiny vs normal | +20% stats → about +20–25% unit Power |
| Single unit's share of squad damage in reference fights | ≤ 50% (Strikers excepted up to 60%) |

**Fights that must teach something:**
- **Medusa:** a squad with 2 Strikers in the front row and no Guardian loses on ≥ 70% of seeds at RP. The same squad with Guardians in front wins on ≥ 90%.
- **Humbaba:** a squad with no area damage takes at least 30% longer than one with an area ultimate.
- **Raid tiers:** a reference squad at RP(D_t) reaches tier t on ≥ 90% of seeds.

**Manual play:**
- A reference squad chaining all 4 ultimates whenever possible clears Story waves **10–20% faster** than the same squad on auto-ultimate, never more than 25%.
- Every RP check above passes on auto-ultimate alone.

**Determinism:**
- The same seed, squad and stage always give the same result on Android and web builds.
- Offline rewards are a rate from the best Infinite wave (C2 §9, C4 §7), not a simulation; they stay within the offline cap rules and below what live play at 1x would earn.

---

## 14. Open items for other documents

- **Economy (A4):** Offerings payout per D (Infinite per wave, Story, Legend and Raid per finish), XP and Gold curves that hit the level targets in §13, Fate Thread and Myth Relic amounts.
- **Combat engine (C2):** tick length, event stream for rendering, how manual ultimate taps enter the simulation.
- **Data (C3):** every table here becomes JSON: `units.json`, `evolutions.json`, `pets.json`, `enemies.json`, `bosses.json`, `waves.json`, `stages.json`, `gear.json`, `blessings.json`, `synergies.json`.

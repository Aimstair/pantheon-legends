# Economy Model — Pantheon Legends: Idle RPG

**Status:** **Approved v1.3** (handoff dry-run fixes (2026-12-13); v1.3 keeps every v1.2 decision) · 2026-12-13. v1.2 (owner decisions): Offerings packs sold for cash (§11.10), Legend Stages 10 waves (24 × W), 0★ Ascension start (5 copies), shiny evolved forms on the Marketplace. v1.1: 3x battle speed is paid (season pass); per-wave Offerings, XP and Gold raised by a third so free players at 2x keep the approved pace.
**Implements:** `GDD.md` v2.2 (§5.5–5.7, §6, §7, §8, §9, §10) and `design/combat-balance.md` v1.0 (difficulty D, §11.1)
**Feeds:** `data/economy.json`, `data/gacha.json`, `data/rewards.json` (C3), `tech/gacha-currency.md` (C5), Remote Config keys (C6), economy simulation tests (C7)

Every number here is a **starting value** stored in data, never in code. The economy simulator (C7) and soft-launch data tune them. Changing one needs a decision-log entry.

---

## 1. Design rules

1. **Currency walls** (GDD §8). Nothing bought with money turns into unit copies, Essence, materials, gear, eggs, Raid Tickets or Fate Threads. **Offerings are the exception: they're sold in packs** (§11.10, owner decision 2026-12-13). Paid power the owner accepted: the season-pass shiny, 3x speed, the Newcomer's Offer God and Offerings packs.
2. **Rewards scale with difficulty D** (combat spec §11.1). Every farmable reward uses `base × growth^D`, so harder stages always pay more.
3. **Offerings are paid per Infinite wave and per finished run**, never per kill (GDD §6.4).
4. **Daily caps turn "up to" into a hard number.** Repeatable farming stops paying a capped reward once the day's cap is reached, and the UI says so ("Offerings today: 482K / 500K"). One-time rewards (first clears, milestones, quests, login, achievements, collection, invites) never count toward caps.
5. **Gates are deliberate.** Each system has one main bottleneck, named in §12, so players always know what to chase.

---

## 2. Reference players and throughput

### 2.1 Reference players (used by every table and test)

| Player | Active play per day | Ad boosts used | Notes |
|---|---|---|---|
| **Casual** | 30 min | 1 of 3 | Mostly offline rewards and daily quests |
| **Engaged** | 1.5 h | 3 of 3 | The player we balance for |
| **Heavy** | 4 h | 3 of 3 | Hits every daily cap |

### 2.2 Throughput

| Activity | Rate | Basis |
|---|---|---|
| Story act, first clear | ~3–4 min at 1x | Combat spec §13 |
| Story act, replay (Auto-Repeat) | ~40 acts per hour at 2x (free); ~48 at 3x (season pass) | Squad above Recommended Power |
| Infinite waves (farming) | **~900 waves per hour at 2x (free)**; ~1,200 at 3x (season pass) | ~6 s fights at 1x plus ~1 s transitions; slower near the frontier. **All rates in this doc are tuned for a free player at 2x** |
| Raid run | 90 s + menus | Limited by Raid Tickets |
| Legend Stage | ~4 min (10 waves) | 5 attempts per line per day + 1 ad attempt |

The model in §13 uses these rates. The combat simulator replaces them with measured values.

---

## 3. Offerings (summon currency)

### 3.1 Payouts

`W(D) = 53 × 1.007^D` Offerings: the **base value of one Infinite wave** at difficulty D.

| Mode | Payout | Example |
|---|---|---|
| **Infinite** | `W(D)` per wave cleared; **×5 on every 10th (boss) wave** | Ginnungagap Infinite wave 100 (D 129.5): 131 per wave, 654 on the boss wave |
| **Story replay** | `9 × W(D of the act's last wave)` on finishing an act | Othrys Act 5 (D 18.8): 544 |
| **Story first clear** (one-time) | `1,000 × chapter × (1 + 0.1 × (act − 1))`; **×2 for Acts 5 and 10** | Othrys Act 10 first clear: 3,800 |
| **Legend Stage** | `24 × W(D)` on finishing a stage (10 waves; doubled from 12 when stages went from 5 to 10 waves) | Nemea stage 5 (D 44): 1,728 |
| **Raid** | Per run by damage tier, at the Raid's fixed D: Bronze `50 × W`, Silver `80 × W`, Gold `120 × W`, Divine `200 × W` | Raid I, Gold (D 80): 120 × 93 ≈ 11,100 |

- **Infinite is the best farm**, as the GDD asks: one hour of Infinite pays ~1.5–2× one hour of Story replays at the same D.
- **Wipes:** Infinite keeps what cleared waves paid. Story, Legend and Raid pay only on finishing (GDD §6.4).

### 3.2 Daily cap on farmed Offerings

| Highest chapter cleared | Daily cap | Summons per day at the cap |
|---|---|---|
| None yet (playing Othrys) | **100,000** | **1,000** (new player) |
| Othrys | 250,000 | 2,500 |
| Ginnungagap | **500,000** | **5,000** (mid) |
| Amduat | 750,000 | 7,500 |
| Apsû | **1,000,000** | **10,000** (late) |

- **Counts toward the cap:** Infinite waves, Story replays, Legend Stages, Raids and offline Offerings.
- **Doesn't count:** first clears, milestones, quests, login, achievements, collection milestones and invites.
- **Future chapters** raise the cap only by a decision-log entry, never automatically.
- At the cap, farming continues to pay every other reward. Offerings show "Daily cap reached, resets in 6h 12m".

### 3.3 Fixed and one-time Offerings

The GDD's fixed amounts were sized for 100 Offerings being worth something. At thousands of summons a day they're invisible, so this doc **scales them up**:

| Source | GDD value | **Economy value** |
|---|---|---|
| Tutorial guaranteed x10 | 1,000 | 1,000 (unchanged) |
| Login Day 3 | 50 | **5,000** |
| Login Day 7 | 300 | **30,000** |
| Invite a friend (both players) | 300 | **30,000** |
| Daily quests, all 5 done | — | 5,000 |
| Weekly quests, all 5 done | — | 50,000 |
| Collection milestones | — | §11.4 |
| Story first clears (all 40 acts) | — | ~178,000 in total (§3.1 formula) |
| Infinite first-time milestones (every 10 waves) | — | `50 × W(D)` each |

### 3.4 Boosts and offline

- **2x Offerings for 30 minutes** (rewarded ad, 3 a day): doubles Offerings from farming while active. Boosted Offerings still count toward the cap.
- **Offline Offerings:** `15 × W(D_best)` per hour, where D_best is the D of the best wave in the player's best unlocked Infinite. Capped by the offline cap (8 h, +1 h per chapter cleared, 12 h max). The "2x offline" ad doubles it. Before Chapter 1 is cleared, offline pays no Offerings.

---

## 4. Gacha math

### 4.1 Rates and pity (GDD §5.1, §6.1)

| Tier | Base rate | Essence per pull |
|---|---|---|
| T1 Mortal | 75.000% | 1 |
| T2 Hero | 23.899% | 2 |
| T3 Demigod | 1.000% | 20 |
| T4 God | 0.100% | 200 |
| T5 Primordial | 0.001% | 2,000 |

- **Roll order:** tier first, then unit within the tier (equal share; on the Featured Shrine, 50% featured God and the rest split equally, GDD §6.2), then the separate 0.01% shiny roll.
- **God pity:** the 1,000th summon since the last God is a guaranteed God. If the tier roll on that summon is already God or Primordial, it stands; otherwise it becomes God. Any God resets the counter. A Primordial doesn't.
- **Primordials in the pool:** a Primordial's share is only in the pool once its Story boss is beaten. Before any are beaten, the 0.001% goes to Gods (rate shown as God 0.101%). With some beaten, the 0.001% is split equally among the beaten ones.

### 4.2 What the numbers mean

| Measure | Value |
|---|---|
| Expected summons per God, with pity | **632** (effective rate 0.158%) |
| Chance a God cycle reaches pity | 36.8% |
| Essence per summon (no releases) | 1.65 |
| Essence per summon with auto-release of Mortal and Hero copies | 2.88 |
| Summons per crafted God (5,000 Essence) | ~1,740 |
| Summons per crafted Primordial (150,000 Essence) | ~52,000 |
| Summons per natural Primordial | 100,000 |

- The **odds screen** shows the base rates **and** the "consolidated God rate including pity: 0.158%", which is what regulators in Korea and China expect and costs nothing here.
- Auto-release (GDD §6.4) defaults to **off**. Players switch it on per tier (Mortal, Hero, Demigod, God; shinies only with Include shinies on). Releasing Demigod and God copies adds Essence on top of the 2.88 per summon above: +0.20 (Demigods, 1 % × 20) and +0.32 (Gods, 0.158 % × 200), so up to **~3.40 Essence per summon** for a late-game player who releases every duplicate. That shortens a crafted God from ~1,740 to ~1,470 summons and a crafted Primordial from ~52,000 to ~44,000 (owner accepted, 2026-12-13; it only applies once a player owns those units, so early pace is unchanged). Recheck in the combat/economy simulator before launch.

### 4.3 Collection pace (engaged player, from §13)

| By day | Summons (cumulative) | Gods pulled | Primordials pulled |
|---|---|---|---|
| 7 | ~14,700 | ~23 | ~0.1 |
| 14 | ~38,000 | ~60 | ~0.4 |
| 30 | ~118,000 | ~187 | ~1.2 (plus ~2 crafted) |

**Watch item:** with 8 Gods and 5 copies to 5★ (0★ start, 1 copy per star), an engaged player can max every God in about **3.5 weeks** (heavy: under 2 weeks). After that the chase is **Primordials** (about 2–3 months to max one specific Primordial), gear, Blessings, pets, events and the next chapter update. If soft-launch data shows players running out of goals, the first lever is the Ascension copy count (Remote Config), then the God rate.

---

## 5. Leveling: XP and Gold

### 5.1 Curves

| Item | Formula |
|---|---|
| XP to go from level L to L+1 | `40 × L²` |
| Gold to level up | 1 Gold per XP point |
| XP Scrolls | 1 XP Scroll = 100 XP. Drops below a whole Scroll accumulate and pay out at the end of the run |
| XP per wave (Story and Infinite) | `800 × 1.004^D` XP |
| Gold per wave | `1,200 × 1.004^D` Gold |
| Story act finish | + 15 waves' worth of XP and Gold again (first clear ×3) |

| Level | Total XP from level 1 |
|---|---|
| 30 (Mortal cap) | 342,000 |
| 40 (Hero cap) | 822,000 |
| 60 (Demigod cap) | 2.8 M |
| 80 (God cap) | 6.7 M |
| 100 (Primordial cap) | 13.1 M |

### 5.2 Check against the combat spec's level targets

| Chapter | Engaged player earns | 4 squad units need | Ratio |
|---|---|---|---|
| Othrys (to L30) | 2.3 M XP | 1.4 M | 1.7× |
| Ginnungagap (to L45) | 4.1 M | 3.3 M | 1.2× |
| Amduat (to L60) | 9.7 M | 6.5 M | 1.5× |
| Apsû (to L75) | 20.8 M | 10.8 M | 1.9× |

The spare 20–90% levels the bench and new pulls. **Level is never the main gate**: tier level caps are (a Mortal stops at 30 until it evolves).

---

### 5.3 Summoner level (account level, owner decision 2026-12-13)
- **XP:**
  - 1 per regular enemy killed in a live battle, 5 per Elite, 25 per boss or Raid boss.
  - Offline: 50 waves' worth per hour, at the enemy count of the best Infinite wave (about 200 XP an hour), inside the offline cap.
  - The tutorial cold open gives none.
- **Curve, two phases** (owner 2026-12-13): fast to 50 so every player sees progress in the first week, then steep to 100 for players who have already invested.
  - Levels 1–49 → next: **18 × L** XP.
  - Levels 50–99 → next: **2,000 + 53 × (L − 49)²** XP.

| Level | Total XP | XP to next | Level | Total XP | XP to next |
|---|---|---|---|---|---|
| 5 | 180 | 90 | 50 | 22,050 | 2,053 |
| 10 | 810 | 180 | 55 | 34,965 | 3,908 |
| 12 | 1,188 | 216 | 60 | 62,455 | 8,413 |
| 20 | 3,420 | 360 | 75 | 364,875 | 37,828 |
| 30 | 7,830 | 540 | 90 | 1,275,470 | 91,093 |
| 40 | 14,040 | 720 | 100 | 2,397,075 | — |

- **Earning rates:** an Othrys act gives about 70 XP, so levels 3–10 land on about the same acts as the old act-based unlocks. Farming Infinite at 2x gives about 3,600 XP an hour, at about 4 enemies a wave.

| Player | XP per day (live + offline) | Level 30 | Level 50 | Level 60 | Level 100 |
|---|---|---|---|---|---|
| Casual (30 min) | ~3,400 | day 2–3 | **day 7** | ~day 18 | ~2 years |
| Engaged (1.5 h) | ~7,400 | day 1 | day 3 | ~day 8 | ~11 months |
| 3 h a day | ~13,000 | day 1 | day 2 | ~day 5 | **~6 months** |
| Heavy (4 h) | ~17,000 | day 1 | day 1–2 | ~day 4 | ~4.7 months |

- **Rewards:** 1,000 Gold per level (≈ 99,000 Gold in total, small next to farming) and profile frames at 25, 50, 75 and 100. No Offerings, so the level can't be farmed for summons.
- **Trade-off:** fast levels to 50 also bring the system unlocks forward. An engaged player gets Blessings on day 1 (was about day 4) and events on day 2 (was about day 6); the one-system-at-a-time rule still spaces them out.
- **Watch:** casual players' median day for level 50 (target ≤ 7) and how many players keep levelling after 50 (`summoner_level_up` events). Tune the two phases in `data/economy.json → summoner_level`.

## 6. Evolution materials

### 6.1 Costs (GDD §5.5, unchanged)

| Step | Myth Sigils | Legend Crests | Eternal Dust | Divine Cores | Gold |
|---|---|---|---|---|---|
| T1 → T2 | 20 | 5 | 30 | — | 10,000 |
| T2 → T3 | 40 | 15 | 80 | — | 40,000 |
| T3 → T4 | 80 | 30 | 150 | 5 | 100,000 |

### 6.2 Sources

| Material | Source | Amount | Daily cap (farmed) |
|---|---|---|---|
| **Myth Sigils** | Story act first clear | 10 | — |
| | Story replay | 2 (4 on the 3 boosted replays a day) | **100 per myth** |
| | Infinite of that myth: each wave | 2% chance of 1 | (same cap) |
| | Infinite boss wave (every 10th) | 2 | (same cap) |
| | Infinite first-time milestone | 10 | — |
| **Legend Crests** | Legend Stage first clear, stages 1–5 | 2 / 2 / 3 / 3 / 5 (15 per line) | — |
| | Legend Stage replay, stages 1–5 | 1 / 1 / 1 / 2 / 2 | Limited by attempts (5 + 1 ad per line) |
| **Eternal Dust** | Infinite boss wave, first time | 10 | — |
| | Infinite boss wave, repeat | 1 | **40** |
| | Offline | 1 per hour | (inside offline cap) |
| | Login Day 5 | 20 | — |
| **Divine Cores** | Raid: Gold tier / Divine tier | 1 / 2 | Limited by Raid Tickets |
| | Weekly quests (all done) | 1 | — |
| | Events | 3–5 per event | — |
| **Event Relics** | Limited events | Event-specific (designed per event) | — |

### 6.3 What gates each step (engaged player)

| Step | Main gate | Typical time after it unlocks |
|---|---|---|
| First T1 → T2 | Reaching Mortal level 30 and 3★ | Day 2–3 (right after clearing Othrys) |
| T2 → T3 (Mortal lines) | Hero level 40 + 15 Crests | ~1–2 days later |
| First T3 → T4 (Heracles, Ascended) | **Divine Cores** (Raid Gold tier) + 30 Crests + Demigod level 60 | ~3–5 days after Raid I opens (around day 7–9) |

---

## 7. Skill enhancement and Shiny Transfer

| Skill level | Myth Relics | Gold |
|---|---|---|
| 1 → 2 | 5 | 10,000 |
| 2 → 3 | 10 | 30,000 |
| 3 → 4 | 20 | 80,000 |
| 4 → 5 | 40 | 200,000 |

- Each unit has 2 skills (ultimate and passive), so maxing a unit costs **150 Relics and 640,000 Gold**.
- **Shiny Transfer:** 50,000 Gold + 20 Myth Relics of the unit's myth (GDD §5.6, unchanged).

**Myth Relic sources:**

| Source | Amount | Daily cap |
|---|---|---|
| Infinite first-time milestone (every 10 waves) | 5 of that myth | — |
| Infinite repeat milestone | 1 of that myth | **30 per myth** |
| Raid run (Bronze / Silver / Gold / Divine) | 2 / 4 / 6 / 10, of either myth the Raid covers (player picks on the result screen) | Limited by Raid Tickets |
| Events | 10–20 per event | — |

Maxing the skills of a 4-unit single-myth squad takes ~600 Relics: about **2–3 weeks** for an engaged player.

---

## 8. Gear

### 8.1 Raid drops (GDD §7.1)

| Damage tier | Gear dropped per run |
|---|---|
| Bronze | 1 Common |
| Silver | 1 Rare + 1 Common |
| Gold | 1 Epic + 1 Rare |
| Divine | 1 Legendary + 1 Epic |

- Each piece rolls its **slot** (Head, Body, Arm, equal chance), its **main stat** (equal chance between the slot's two options) and its substats (combat spec §7.2).
- **Legendary gear skill:** 25% of Legendary pieces also roll one gear skill (list in `data/gear.json`, C3).

### 8.2 Costs

| Action | Cost |
|---|---|
| **Enhance** +1 … +10 (Ore, Common base) | 10, 15, 20, 30, 40, 55, 70, 90, 110, 140 (580 total) |
| Rarity multiplier on Ore | Common ×1 · Rare ×1.5 · Epic ×2.5 · Legendary ×4 (Legendary +0 → +10: 2,320 Ore) |
| Gold per enhance | 200 Gold per Ore spent |
| Sigils for +6 … +10 (gear set's myth) | 2, 3, 4, 6, 8 |
| **Reforge** | 40 Ore × rarity multiplier; +100% with a locked substat |
| **Salvage** (gear into Ore) | Common 10 · Rare 25 · Epic 60 · Legendary 150, plus 50% of the Ore spent enhancing it |
| **Gear Ascension** | 1 copy of the same set, slot and rarity per star; 50% of the copy's enhancement Ore refunded |

### 8.3 Ore sources

| Source | Amount |
|---|---|
| Each wave | `0.5 × 1.006^D` (fractions accumulate) |
| Boss waves and Act bosses | ×10 of a wave |
| Raid (Bronze / Silver / Gold / Divine) | 50 / 100 / 200 / 400 |
| Offline | 150 waves' worth per hour |

### 8.4 Pace

- A **5★ Legendary piece** needs the piece plus 5 copies of the same set, slot and rarity (main stat doesn't need to match). Each Divine run gives 1 Legendary with a 1-in-3 chance of the right slot, so one 5★ piece takes ~18 Divine runs: **3–5 days of Raid Tickets**.
- A full 4-unit squad in 5★ Legendary gear (12 pieces) is a **1–2 month** chase. That's the deliberate long tail of gear.

---

## 9. Raid Tickets and Friendship Points (GDD §9.4, §9.6, unchanged)

| Source | Amount |
|---|---|
| Kills (from reaching Chapter 2) | Regular 0.5% · Elite 3% · Boss 10% |
| Daily cap from kills | 6 |
| Login Day 6 | 1 |
| Friendship shop | 1 per week |
| **Hold cap** | 10 |

Expected Raids per day: **~2 (casual) to 6 (heavy)**.

**Friendship shop prices:** 1 Raid Ticket = 300 FP (once a week) · 10 XP Scrolls = 50 FP · 20 Ore = 50 FP · 20,000 Gold = 50 FP.

---

## 10. Blessings: Fate Threads (GDD §7.4)

### 10.1 Sources (the approved list only)

| Source | Fate Threads |
|---|---|
| Story act first clear | 1 (3 for Acts 5 and 10) → 14 per chapter, 56 at launch |
| Legend Stage first clear | 2 each → 80 at launch |
| Infinite first-time milestones (every 10 waves) | 1 each |
| Raid run (Silver / Gold / Divine) | 1 / 1 / 2 |
| Daily login (from Summoner level 30) | 1 per day |
| Daily quests, all done | 2 |
| Weekly quests, all done | 10 |
| Achievements | 5–10 per achievement tier |
| Collection milestones | §11.4 |
| Free pass track | 10 at tiers 10, 20, 30 and 40 (40 per season) |
| Limited events | 30 per event |
| **Unlock gift** (Summoner level 30) | 20 |

Never from replays, repeat Infinite waves, offline rewards, the paid pass track or any purchase.

### 10.2 Pace (engaged, after the one-time rewards run out)

About **10 Fate Threads a day**:

| Target | Normal rolls (1 Thread) | Focused rolls (3 Threads) |
|---|---|---|
| A Legendary | ~22 rolls → **~2 days** | Mystic: ~15 rolls (45 Threads) → ~4–5 days |
| A specific Mythic | Chosen of the Fates: ~400 rolls → **~6 weeks** | Striker focus: ~190 rolls (570 Threads) → ~8 weeks |

Normal rolls are cheaper per Mythic, and Focused rolls are better at landing **the right role**. That's the intended trade-off.

---

## 11. Smaller sources and sinks

### 11.1 Pets (GDD §5.7)

| Item | Value |
|---|---|
| Egg drops | Unchanged: 0.2% / 2% / 25%, 5 a day from kills |
| Amduat Infinite milestones | 1 egg per 50 waves first time; 1 per 50 waves on repeat, max 3 a day |
| Raid eggs | Gold tier 30% chance, Divine tier 1 egg |
| Hatch weights | T2 70% (35% each) · T3 27% (9% each) · T4 3% · shiny 1% |
| **Beast Spirit to level a pet** | `10 × L` per level → 17,700 from 1 to 60 |
| Beast Spirit sources | Salvage (T2 50 · T3 150 · T4 500, × (1 + level / 20)); Infinite boss waves 1 each (max 50 a day) |
| Sell for Gold | T2 2,000 · T3 6,000 · T4 20,000 |

Engaged players hatch ~8 eggs a day. A Bennu Chick (T4) comes about every 4 days, so a 5★ Bennu (5 copies) is about three weeks' chase; a shiny Bennu (1% of hatches that are already 3% Bennu) is a rare long-term trophy.

### 11.2 Daily login (7-day loop, GDD §9.8)

Day 1: 50,000 Gold · Day 2: 20 XP Scrolls · **Day 3: 5,000 Offerings** · Day 4: 100 Ore · Day 5: 20 Eternal Dust · Day 6: 1 Raid Ticket · **Day 7: 30,000 Offerings**. Plus 1 Fate Thread every day once Blessings unlock.

### 11.3 Quests and the Pilgrimage pass

| Item | Value |
|---|---|
| Daily quests (5) | 10 pass XP each; all done: 5,000 Offerings, 2 Fate Threads, 50 pass XP |
| Weekly quests (5) | 100 pass XP each; all done: 50,000 Offerings, 10 Fate Threads, 1 Divine Core, 300 pass XP |
| Pass XP from play | 1 per 10 waves, max 200 a day |
| Pass tiers | 50 tiers × **300 pass XP** = 15,000 per season |
| Pace | Engaged reaches tier 50 in **~5 weeks** of the 6. Casual reaches ~tier 30 |
| Free track | Offerings (5,000–50,000 per tier), materials, Fate Threads (§10.1), **season unit at tier 50** |
| Paid track ($4.99) | **3x battle speed** while active, skin, frame, effects, 600 Ichor across tiers, **shiny season unit at tier 50** |

Quest examples (none needs an ad or payment): clear 3 Story acts, reach a wave in any Infinite, do 1 Raid, summon 100 times, level a unit.

### 11.4 Collection milestones (GDD §9.9)

| Unique units owned | Reward |
|---|---|
| 5 | 10,000 Offerings, 500 Essence |
| 10 | 20,000 Offerings, 1,000 Essence, 10 Fate Threads |
| 15 | 30,000 Offerings, 1,500 Essence, frame |
| 20 | 50,000 Offerings, 2,500 Essence, 10 Fate Threads |
| 25 | 75,000 Offerings, 3,500 Essence, title |
| 30 | 100,000 Offerings, 5,000 Essence, 20 Fate Threads |
| All units of one myth | 50,000 Offerings, 20 Fate Threads, title |
| All units | 200,000 Offerings, 10,000 Essence, frame |

### 11.5 Invite a friend (GDD §9.9)

Both players get **30,000 Offerings** when the new player clears Othrys. Inviter milestones: 1 invite: 20,000 Offerings · 3: 50,000 · 5: frame · 10: 100,000 + title.

### 11.6 Offline rewards (GDD §9.9)

Per hour away, based on the best wave of the player's best unlocked Infinite:
- Gold, XP and Ore: 150 waves' worth.
- Offerings: 15 waves' worth (§3.4).
- Eternal Dust: 1.
- Cap: 8 h, +1 h per chapter cleared, 12 h max. Never eggs, Raid Tickets, Fate Threads or Relics.

### 11.7 Rewarded ads (about 15 a day, GDD §10)

| Placement | Per day | Reward | Ad-Free pass |
|---|---|---|---|
| 2x Offerings for 30 min | 3 | Doubles farmed Offerings | **Still needs an ad** (GDD §8) |
| 2x offline rewards | 1 | Doubles the offline chest | Auto-claimed |
| Extra chest | 3 | 30 min of best-wave Gold, XP and Ore | Auto-claimed |
| Revive | 1 per act or run | GDD §9.1 | Instant |
| Legend Stage bonus attempt | 1 per line | 1 attempt | Auto-claimed |
| 2x Ore for 30 min | 2 | Doubles Ore | Auto-claimed |

### 11.8 Ichor (premium, cosmetic only)

| Pack | Ichor |
|---|---|
| $0.99 | 60 |
| $4.99 | 330 |
| $9.99 | 700 |
| $19.99 | 1,500 |

Skins cost 400–1,000 Ichor (or $1.99–$4.99 directly). Achievements give 5–20 Ichor each, about 300 over the first month.

---

### 11.9 Marketplace (v1.2, GDD §9.11)
| Setting | Starting value | Notes |
|---|---|---|
| Currency | Offerings | Never Ichor. Offerings are also sold in the shop (§11.10) |
| Listing fee | 5% of the asking price, not refunded; **3% with the Pilgrimage Pass** | Discourages spam listings |
| Sales tax | 30%, taken from the seller; **20% with the Pilgrimage Pass** | The main Offering sink of the market; watch daily burn vs supply, including the share of sales made at the pass rate |
| Pricing (owner 2026-12-13) | **Open pricing for each item's first 7 days on the market**, then **±20% of its 7-day average sale price** once it has 20 sales | Average = trimmed mean (top and bottom 10% dropped), recalculated daily; band tunable 10–20% |
| Open-pricing limits | Floor 1,000 · ceiling 1,000,000,000 Offerings per listing | Stops 1-Offering gifts to alt accounts and absurd transfers while prices are free |
| Listing length | 48 h | Unsold items return by mail |
| Caps | **1 active listing (10 with the Pilgrimage Pass)**, 20 purchases a day | Per account; listings already up when the pass ends run until they sell or expire |
| Relist hold | 7 days after purchase | Stops flipping chains |
| Gates | Google Play Games linked, account 7+ days old, Chapter 2 cleared | Plus the region switch for paid-track items (BE, NL, BR under-18) |
| Unit reset on listing | Level 1, 0★, **form kept** (an evolved form stays evolved and lists as its own item), skills 1, Blessings cleared, gear returned | Nothing else refunded (owner decision) |

### 11.10 Offerings packs (owner decision 2026-12-13)

| Pack | Offerings | Summons | Bonus vs $0.99 rate |
|---|---|---|---|
| $0.99 | 20,000 | 200 | — |
| $4.99 | 110,000 | 1,100 | +10% |
| $9.99 | 240,000 | 2,400 | +20% |
| $19.99 | 500,000 | 5,000 | +25% |

- **No purchase limit.** Bought Offerings **don't count toward the daily farming cap** (§3.2), so they add on top of a capped day.
- **Scale check:** $19.99 buys about 5,000 summons, roughly one engaged player's day of farming at day 30 (§13). Pity is unchanged (God within 1,000 summons), so one $19.99 pack guarantees 5 Gods at most.
- **Region switch:** hidden in the Netherlands and for under-18s in Brazil (the game isn't released in Belgium) (`ff_offering_packs_<CC>`, C6).
- **What to watch:** pack conversion and repeat buys, summons per day of buyers vs non-buyers, Gods and Primordials maxed per buyer (goal exhaustion), and refunds.

**What to watch (Marketplace):** Offerings sold vs taxed per day, each item's average price at the end of open pricing and how far listings sit from it, share of paid-origin sales, and buyers who only buy from one seller (possible real-money trading).

## 12. Daily caps and gates at a glance

| Resource | Daily cap on farming | Main gate for… |
|---|---|---|
| Offerings | 100K → 1M by chapter (§3.2) | Summons |
| Myth Sigils | 100 per myth | Evolution bulk |
| Legend Crests | Attempts (5 + 1 per line) | **Which line you evolve** |
| Eternal Dust | 40 from repeat milestones | — (rarely a gate) |
| Divine Cores | Raid Tickets | **God-tier evolution** |
| Myth Relics | 30 per myth from repeat milestones | **Skill levels** |
| Gear | Raid Tickets | **Gear and Gear Ascension** |
| Fate Threads | One-time and daily sources only | **Blessings** |
| Pet Eggs | 5 from kills + 3 from milestones | **Pets** |
| Raid Tickets | 6 from kills | Raids |
| Pass XP from play | 200 | Season unit |

---

## 13. Model results

From the expected-value model (planning model, run on 2026-12-12 with the formulas above, for **free players at 2x**; the C7 simulator replaces it with full simulations). Chapter-clear days are assumptions to be confirmed by the combat simulator: Heavy clears Othrys on day 1, Ginnungagap day 3, Amduat day 6, Apsû day 12; Engaged on days 2, 5, 11 and 22; Casual on days 3, 9, 20 and 40.

| Day | Casual summons/day | Engaged summons/day | Heavy summons/day |
|---|---|---|---|
| 1 | ~360 | ~790 | ~1,280 (at cap) |
| 3 | ~360 | ~2,370 | ~2,600 (at cap) |
| 7 | ~910 | ~3,000 | ~6,800 |
| 14 | ~1,150 | ~3,800 | ~10,100 (at cap) |
| 30 | ~1,450 | ~6,200 | ~10,100 (at cap) |

| By day 30 | Casual | Engaged | Heavy |
|---|---|---|---|
| Total summons | ~34,000 | ~118,000 | ~244,000 |
| Gods pulled | ~53 | ~187 | ~387 |
| Share of daily Offerings cap reached | 18% | 61% | 100% |

**Season pass players (3x speed, everything faster):** by day 30, casual ~44,000 summons (24% of cap), engaged ~154,000 (81%), heavy ~249,000 (capped). So the paid speed is worth about **+30% summons** for casual and engaged players and nothing extra for heavy players, who already hit the cap. XP runs 1.6–2.6× ahead of level targets instead of 1.2–1.9×.

**Reading it:** the caps match the targets (new 1,000, mid 5,000, late 10,000 summons a day). Engaged players live at roughly 60% of the cap, casual at 20%. Day 1 is generous for everyone (hundreds of summons, 1–2 Gods), as the GDD's first-week rule asks.

---

## 14. Tuning knobs and what to watch

**Remote Config knobs** (C6 lists the keys): every formula constant above, all daily caps, the Ascension copy count, God rate and pity, Fate Thread amounts, and ad placement counts.

**Watch in soft launch** (D2 analytics):
- Share of players hitting the Offerings cap (target: <10% of DAU; heavy players only).
- Free versus season pass progress gap (target: pass owners no more than ~1.4× free players' summons at the same play time; Offerings-pack buyers are tracked separately, §11.10).
- Day each God is maxed (early warning for running out of goals, §4.3).
- Time to first T4 evolution (target day 7–12 for engaged).
- Fate Thread balance over time (rising balances mean Blessing rolls feel bad or unclear).
- Ore and Gold balances (a growing balance means a sink is missing).
- Raid Ticket waste (tickets lost at the hold cap of 10).

---

## 15. Changes to GDD values

These replace GDD starting values, as the GDD allowed ("tuned in `design/economy.md`"). The GDD's tables get a pointer here when this doc is approved.

| Item | GDD | Economy doc |
|---|---|---|
| Login Day 3 / Day 7 Offerings | 50 / 300 | 5,000 / 30,000 |
| Invite a friend Offerings | 300 each | 30,000 each |
| Daily farmed-Offerings cap | "up to" targets | Hard caps by chapter (§3.2) |
| Fate Threads from login | Listed as a source | 1 per day from Summoner level 30 |
| Per-wave rates (v1.1) | — | `W(D)` 40 → **53**, XP per wave 600 → **800**, Gold per wave 900 → **1,200**, because free players now farm at 2x and 3x is paid (GDD v2.2) |

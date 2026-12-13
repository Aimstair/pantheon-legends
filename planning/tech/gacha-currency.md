# Gacha and Currency Implementation (C5) — Pantheon Legends: Idle RPG

**Status:** **Approved v1.0** · 2026-12-13
**Implements:** GDD v3.0 §6 (gacha), §7.4 (Blessings), §5.7 (eggs), §8 (two walled-off economies), §9.11 (Marketplace), economy §4 and §11.9
**Server code:** `functions/src/summon.ts`, `blessing.ts`, `hatch.ts`, `wallet.ts`, `purchases.ts`, `market.ts` (v1.2). **Client:** `features/summon`, `pl_econ.gacha` (odds display only).

---

## 1. Principles

1. **Every random result is rolled on the server**, never on the phone: summons, shiny rolls, Blessing rolls, egg hatches and Raid gear rolls. (Altar crafting isn't random.)
2. **One call, one write** per summon action (x1, x10, x100, or an auto-summon page of up to 1,000), GDD §13.1.
3. **The wall is enforced in code and in tests:** nothing bought with money becomes an earned-only item (§2). Offerings are the one currency sold directly (Offerings packs, owner decision 2026-12-13).
4. **Odds shown = odds used.** The odds screen reads the same `gacha.json` the server rolls with, and a test checks them against each other (§7).

---

## 2. The currency wall

| Wall | Items | Can come from a purchase? |
|---|---|---|
| **Earned or bought** | Offerings | Yes: Offerings packs (4 cash products, no limit, outside the daily farming cap); never through Ichor |
| **Earned** | Gold, Ore, XP Scrolls, Essence, Sigils, Relics, Crests, Dust, Cores, Event Relics, Fate Threads, Beast Spirit, Raid Tickets, Event Points, Friendship Points, eggs, pass XP | **Never**, except the explicit, approved exceptions below |
| **Premium** | Ichor | Yes (Ichor packs, achievements, pass) |
| **Cosmetic and perks** | Skins, frames, titles, effects, Ad-Free, pass perks (3x speed, Summon Skip, Marketplace perks) | Yes |

**Approved paid grants (GDD §10, owner decisions):** Offerings from the four `pl_offerings_*` packs (granted with `countsTowardCap: false`), and the Newcomer's Offer (a chosen God marked `origin: paid`, 500 XP Scrolls, 300,000 Gold, 3,000 Ore). No other product may grant an earned item.

**Enforcement:**
- `wallet.grant(uid, items, source)` is the **only** function that adds items. `source` is an enum: `play`, `quest`, `mail`, `event`, `achievement`, `collection`, `invite`, `pass_free`, `pass_paid`, `purchase`, `admin`, `market` (v1.2).
- When `source ∈ {purchase, pass_paid}`, `grant` **refuses** any earned-wall item except `offerings` from a `pl_offerings_*` product and the Newcomer's Offer allow-list (`xp_scroll`, `gold`, `ore`, one `unit_choice` God). The refusal throws and alerts (Crashlytics + log-based alert).
- The data validator (C3 §2) refuses a store product or paid pass tier that lists a banned item, so a mistake fails CI before it ships.
- **Marketplace (v1.2):** paid-track items can be sold for Offerings (GDD §8, §9.11). Offerings move only between players (minus fee and tax), never created by a sale.

---

## 3. The summon call

```ts
summon({ banner: "standard" | "featured", count: 1 | 10 | 100 | n≤1000 (auto), stop?: StopCondition, clientSeq })
→ { results: Result[], pity: {god}, wallet: {offerings, essence}, ringHead }
```

**Steps (one Firestore transaction on `state/econ`, `state/roster`, `summons/ring`):**
1. Check: online, App Check token, rate limit (≤ 1 call per second per player, GDD §13.1), banner unlocked (`unlocks.json`), Offerings ≥ `count × 100`, `clientSeq` not already processed (idempotency).
2. Charge `count × 100` Offerings up front for fixed counts. For auto-summon, roll one at a time and stop at the stop condition or when Offerings run out; charge only for rolls made.
3. For each roll, **in order**:
   1. `pity.god += 1`.
   2. **Tier roll:** uniform `u ∈ [0,1)` against cumulative `tier_rates` (§4).
   3. **Pity:** if `pity.god == 1000` and the tier is below God, set tier = God. If the tier is God or Primordial on that roll, it stands.
   4. **Unit roll:** pick a unit within the tier (§4).
   5. **Shiny roll:** separate `u < 0.0001`.
   6. If tier == God (from luck or pity): `pity.god = 0`. A Primordial doesn't reset it.
   7. Add the unit instance (`origin: summon`), add Essence for the tier (`gacha.essence`).
   8. **Auto-release** (if the player switched it on for that tier, GDD §6.4): if the unit is already at 5★, release it for Essence; else if it can feed a copy below 5★, feed it to Ascension (summon results show "Fed to Ascension" / "Released"). Never: Primordials, first copies, locked units, `origin: paid` copies, shinies unless Include shinies is on.
4. Append results to the ring buffer (last 200) and write all 3 documents once.
5. Return results; the client plays the reveal (one-by-one or Summon Skip, GDD §6.1).

**Server RNG:** `crypto.randomInt` / `randomBytes`, not a seeded generator. Each call logs `{uid, banner, count, firstPity, results tiers, shinies}` to an audit collection kept 13 months (§6).

---

## 4. Rates and pools

- **Tier rates** (`gacha.tier_rates`): Mortal 75.000%, Hero 23.899%, Demigod 1.000%, God 0.100%, Primordial 0.001%.
- **Primordial pool rule:** a Primordial is in the pool only after its Story boss is beaten (`progress.bossesBeaten`). If none are beaten, the 0.001% goes to Gods (God shown as 0.101%). Otherwise the 0.001% is split equally among the beaten ones.
- **Unit within tier:** equal share among the tier's `summonable` units in the player's pool. Mesopotamian units are in the pool from launch (they're in the summon pool even before Chapter 4; only Tiamat waits for her boss).
- **Featured Shrine:** when the tier is God, 50% the featured God, 50% split equally among the other 7 Gods. No featured guarantee. Shared pity with the Standard Temple.
- **Shiny:** 0.01% per summon, independent; no shiny pity; season and event units can't appear.

---

## 5. Altar, Blessings, eggs

**Altar of Creation** (`craftUnit({unitId})`): costs `gacha.altar.god` (5,000) or `primordial` (150,000) Essence. The unit must be a God or Primordial the player has met in battle or seen in the pool. Never shiny, `origin: altar`. Not random.

**Blessing roll** (`rollBlessing({unitIid, mode: "normal"|"focused", tag?})`):
- Normal: 1 Fate Thread. Roll rarity from `blessings.rules.rarity_odds`, then an equal share among that rarity's Blessings.
- Focused: 3 Fate Threads. Keep only Blessings carrying `tag` (hybrids included); drop rarities with none; renormalise the remaining rarity odds; equal share within rarity (combat §8.3).
- Refused if the unit's Blessing is locked. The result replaces the current one. No pity.

**Egg hatch** (`hatch({egg, count})`): weighted pick from `pets.eggs.<egg>.pets`, then 1% shiny. Pet storage 100: a full storage refuses the hatch with a message (never auto-sells).

**Raid gear rolls** happen in the server's sync replay of a Raid result (C4 §5.3): slot (equal), main stat (equal between the slot's two), substats (no duplicates, not the main stat, range from `gear.substats`), Legendary skill 25%.

---

## 6. Audit and disclosure

- **Odds screen** lists, from `gacha.json`, per tier and per unit to 4 significant figures, the shiny rate, the consolidated God rate including pity (0.158%), the pity counter, and on the Featured Shrine the featured God's rate and each other God's (GDD §6.2). Blessing odds screen per tag (combat §8.3). Egg odds on the egg screen.
- **Purchase and summon history** in Settings: summon history from the ring buffer (last 200); purchases from RevenueCat.
- **Audit log** (`audit/summons/{yyyy-mm}/…`): one record per call, used for support, fraud checks and, if a regulator asks, proof of rates.

---

## 7. Tests (C7 references these ids)

| Id | Test |
|---|---|
| `T-GACHA-1` | 10 million simulated summons: each tier's observed rate within 3 standard deviations of `tier_rates` |
| `T-GACHA-2` | Pity: no run of 1,000 summons without a God; the 1,000th converts a non-God; a God before 1,000 resets; a Primordial doesn't |
| `T-GACHA-3` | Expected summons per God with pity ≈ 632 (economy §4.2) ± 1% |
| `T-GACHA-4` | Primordial pool rule with 0, 1 and 4 bosses beaten |
| `T-GACHA-5` | Featured Shrine: featured share of Gods = 50% ± 0.5% |
| `T-GACHA-6` | Shiny rate 0.01% ± 3σ; season/event units never appear |
| `T-GACHA-7` | Auto-release never touches Primordials, first copies, locked, paid-origin, or shinies (unless enabled) |
| `T-GACHA-8` | Idempotency: replaying the same `clientSeq` returns the stored result and charges nothing |
| `T-BLESS-1` | Focused-roll odds computed from data match combat §8.3's table |
| `T-WALL-1` | `grant` with `source=purchase` refuses every earned-wall item except Offerings from `pl_offerings_*` and the Newcomer allow-list; bought Offerings never add to the daily cap counter |
| `T-WALL-2` | Data validator: no product or paid pass tier lists a banned item |
| `T-ODDS-1` | The odds screen's numbers equal the server's rolling table (same file, same rounding) |
| `T-PARITY-1` | Dart `pl_econ` and TypeScript server give identical results for every economy formula on 10,000 random inputs |

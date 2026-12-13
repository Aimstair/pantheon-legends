# Data Schemas and Content Files (C3) — Pantheon Legends: Idle RPG

**Status:** **Approved v1.0** · 2026-12-13
**Implements:** `design/combat-balance.md` v1.3, `design/economy.md` v1.1, `GDD.md` v3.0, `design/strings.md`
**Feeds:** C2 (combat engine reads it), C4 (save stores ids from it), C5 (gacha and currency rules), C6 (Remote Config overrides it), C7 (data tests)

Every number the game uses lives in `data/*.json`, never in Dart code. Code holds the **formula shapes** (§5); data holds every constant.

---

## 1. Files

| File | What it holds | Built from |
|---|---|---|
| `data/combat.json` | Role templates, tier multipliers, level factor, Ascension and shiny multipliers, caps, attack timing, mitigation, elements, energy, hit-stop, chain, revive, power formula constants, status-effect rules | combat §1–§6, §12 |
| `data/units.json` | 39 units (24 summonable, Perseus, the Völva, 13 evolved forms) with roles, element, tweak, skills (effect language, §6), art paths, portrait face point, cutscene data, tradability; Tiamat's Chaos Spawn minion | combat §9, GDD §5.3, strings §6 |
| `data/evolutions.json` | 13 evolution steps: from, to, tier, cost (Sigils of the myth, the line's Crests or Event Relics, Dust, Cores, Gold), requirements, effect id | GDD §5.5, combat §9, economy §6.1 |
| `data/synergies.json` | Pantheon bonuses (2/3/4) and passives, Tablet of Destinies by role, Balanced Court | combat §5 |
| `data/blessings.json` | 15 Blessings (rarity, tags, effects), rarity odds, roll costs, Attunement | GDD §7.4, combat §8 |
| `data/gear.json` | Slots and main stats, values by rarity, enhancement (Ore, Gold, Sigils), Gear Ascension, substats and ranges, reforge, salvage, Legendary gear skills, the 2 launch sets | combat §7, GDD §7.1, economy §8 |
| `data/pets.json` | 6 Amduat Egg pets (passive, active skill, element, effect), level and Ascension scaling, timing, egg weights | combat §10, GDD §5.7 |
| `data/enemies.json` | 4 archetype templates, Elite rules, 4 Elite skills, 16 chapter enemies, 2 spawned enemies, chapter tweaks | combat §11.2–§11.4 |
| `data/bosses.json` | Boss template, 8 Story bosses and 2 Raid bosses with timed mechanics (warning key, effect, interval, HP triggers) | combat §11.5, strings §9.6 |
| `data/stages.json` | Difficulty formulas, 4 chapters (myth, backgrounds, music, bosses, egg, Legend lines, element lean), 2 Raids with tiers, 40 Legend Stages (5 per line, twists), Infinite generation rules, Recommended Power constants | combat §11–§12, GDD §5.4, §9 |
| `data/waves.json` | 40 Story acts × 15 waves: every slot (enemy, row, position, Elite and skill, boss) and its D | combat §11.3 (generated, then hand-checked) |
| `data/economy.json` | Offerings payouts and daily caps, XP and Gold curves, Ore, Sigils, Crests, Dust, Cores, Relics, skill costs, Shiny Transfer, Raid drops and Tickets, Friendship shop, Fate Threads, eggs, Beast Spirit, offline, pass XP | economy §3, §5–§11 |
| `data/gacha.json` | Price, tier and shiny rates, Essence, God pity, Primordial pool rule, banners, Featured Shrine, Altar, auto-summon and auto-release rules, Ascension copy counts, cutscene rules | economy §4, GDD §6 |
| `data/rewards.json` | 7-day login, daily and weekly quest pools, achievements, collection milestones, invites, pass tiers and seasons | economy §10–§11, GDD §9.8–§9.9 |
| `data/items.json` | Every currency and material: kind, which wall it sits behind (earned or premium), tradability, per-myth or per-line | strings §5, GDD §8 |
| `data/unlocks.json` | Every system and what unlocks it: `"tutorial"`, `{"level": n}` (Summoner level, for systems) or a Story condition `{"chapter_cleared"}` / `{"chapter_reached"}` / `{"chapter", "act"}` (for each realm's content); conditions in one object must all hold | GDD §7.2, `design/ftue.md` §4 |
| `data/shop.json` | Store products (ids, type, USD price, grants), skins, rewarded-ad placements | GDD §10, economy §11.7–§11.8 |
| `data/market.json` | Marketplace (v1.2): fees and taxes with and without the pass, listing caps, price band, seeded references, gates, unit reset | GDD §9.11, economy §11.9 |
| `data/schemas/*.schema.json` | JSON Schema (draft 2020-12) for each file above | this doc |

Audio ids and triggers are in `assets/audio/sfx/sfx_manifest.json` and `art/audio.md`. Effect animation packs are in `assets/vfx/<id>/pack/manifest.json`. Neither is repeated here; data files refer to them by id.

---

## 2. How the files are made and checked

- **Source of truth:** `tech/tools/data_src/combat.py`, `world.py` and `economy.py`, one Python table per design-doc table, with the doc section beside each value. **Edit there, never in `data/*.json` by hand.**
- **Build:** `python3 tech/tools/build_data.py` writes every file. Evolved forms are expanded from their base form plus the upgrade in combat §9, so the game never has to merge forms at runtime.
- **Validate:** `python3 tech/tools/validate_data.py --schemas` rewrites the schemas and checks:
  - every file against its schema;
  - the effect language (types, targets, stats, triggers, §6);
  - every reference: unit, enemy and boss ids, evolution lines, raid bosses, spawned enemies;
  - every art file (sprites, showcases, backgrounds) and effect folder exists in `assets/`;
  - every unit, enemy and boss has a text row in `design/strings.md`, and every boss warning key exists;
  - sums: tier rates, Blessing rarity odds and egg weights each sum to 1;
  - counts: 24 summonable units, 8 summonable Gods, 4 Primordials;
  - **the currency firewall:** no store product or paid pass tier grants Fate Threads, Essence, eggs, Raid Tickets or any evolution material (GDD §8). Offerings are allowed only in the `pl_offerings_*` packs (owner decision 2026-12-13).
- **Status on 2026-12-13:** all 18 files pass (39 units, 18 enemies, 10 bosses).
- **On the dev machine:** the data files are copied to `assets/data/` in the Flutter project. The same checks are ported to a Dart test (C7, `T-DATA-*`) so CI fails on a broken file.

---

## 3. Shared conventions

- **Ids:** lowercase snake_case, stable forever (saves store them, C4). Units match the art (`unit_<id>.png`) and strings (`unit.<id>.*`). Skills are `<unit>.<skill>` (e.g. `zeus.ult`).
- **Text:** data never contains display text. Every name is a key into `design/strings.md` (`name_key`), and skill descriptions are built from the effect list with the templates in strings §6.7.
- **Percent values:** in skills, Blessings, gear and synergies, `pct` is in **percent points** (`260` means 260% ATK, `15` means +15%). In `combat.json`, `economy.json` and `gacha.json`, rates are **fractions** (`0.001` = 0.1%). Each field's unit is fixed by its file; the schema and §4 say which.
- **Seconds** are simulation seconds (`s`). Battle speed never changes them.
- **Tiers** are the integers 1–5 (Mortal to Primordial). Map keys are strings (`"4"`) because JSON keys are strings.
- **Every file** starts with `data_version` (semver of the data set), `source` (the doc it implements) and `$schema`.
- **Versioning:** a balance change bumps the patch (1.0.1). A new field bumps the minor. A removed or renamed id bumps the major and needs a save migration (C4).

---

## 4. Key fields by file

### 4.1 `units.json`

| Field | Type | Notes |
|---|---|---|
| `id`, `name_key` | string | `unit.<id>.name` in strings §6 |
| `pantheon` | `greek` · `norse` · `egyptian` · `mesopotamian` | Drives pantheon bonuses and Sigil and Relic myth |
| `tier` | 1–5 | |
| `roles` | 1–2 of `striker` · `mystic` · `guardian` · `support` | First is primary (hybrid blend 60/40, Balanced Court) |
| `element` | `flame` · `tide` · `storm` · `divine` · `abyss` | Evolved forms keep the base element |
| `tweak` | map stat → fraction | ±0.15 max. `crit_points` and `crit_dmg_points` are flat points added to the template (e.g. Medjay `crit_points: 0.05` = +5 CRIT% points) |
| `pool` | `standard` · `event` · `season` | Only `standard` is in the summon pool |
| `summonable`, `evolved`, `evolved_from`, `evolves_to`, `line` | | Evolution links; `line` is the Crest and Legend Stage line |
| `unlock.boss` | boss id | Primordials enter the pool once that boss is beaten (GDD §5.4) |
| `skills.basic`, `skills.passives[1–2]`, `skills.ultimate` | skill | §6 |
| `art` | `sprite`, `shiny_sprite`, `face` [x, y], and for Gods, Primordials and the Völva `showcase`, `shiny_showcase` | `face` is the eye midpoint in the 128 px sprite; portraits are cut from it (UI spec §5.4) |
| `cutscene` | `template` (god · primordial), `eyes` box, `bg`, `signature_vfx` | Gods and Primordials only (GDD §6.1) |
| `tradable_when` | `shiny` · `shiny_paid` · null | Marketplace (v1.2): shiny summonable Gods and Primordials, and the shiny season unit |

### 4.2 `stages.json` and `waves.json`
- **D** (difficulty) is stored on every Story wave and Legend Stage. Infinite D is computed: `40 × chapter + 0.5 × (wave − 1)`.
- **Enemy stats** = archetype template × chapter tweak × `combat.enemy_growth ^ D`; Elites × `elite.hp_mult` / `atk_mult`; bosses use `bosses.template` (× `act10_hp_mult` on Act 10); Raid bosses × `hp_mult` (999) at the Raid's fixed D.
- **Wave slots:** `{enemy | boss, row (front · back), pos, elite?, elite_skill?, act_boss?}`. Positions run left to right; the engine places them on the formation grid (C2 §4).
- **Recommended Power** = `per_chapter_base[chapter] × growth ^ D`. All bases start at 1,500 (`fitted: false`); the balance tool (C7) fits them and sets `fitted: true`.

### 4.3 `economy.json`, `gacha.json`, `rewards.json`
- **Formula constants:** `W(D) = wave_value.base × wave_value.growth ^ D`; XP per wave `800 × 1.004 ^ D`; XP to the next level `k × L ^ exp`. Shapes in §5.
- **Daily caps** are keyed by chapters cleared (`"0"`–`"4"`). Future chapters add keys only by a decision-log entry (economy §3.2).
- **Pass tiers** use placeholders `{season_unit}`, `{season_skin}`, `{season_frame}`, `{season_effect}`, filled from `rewards.pass.seasons[n]`.

### 4.4 `items.json` and the wall
`wall: earned` items can never be granted by a purchase (validator check, C5 §2). `wall: premium` is Ichor only. `wall: earned_or_bought` is Offerings: earned in play or bought in the Offerings packs. `tradable` is the v1.2 Marketplace flag; untradable items are never listed.

---

## 5. Formula shapes (code), constants (data)

| Formula | Code shape | Constants in |
|---|---|---|
| Base stat | `template × (1 + tweak) × tierMult × (1 + k × (level − 1))` | `combat.roles`, `tiers`, `level_factor_per_level` |
| Final stat | `base × (1 + ascension) × (1 + shiny) × (1 + bonusPool) + flat`, then caps | `combat.ascension_mult`, `shiny_mult`, `caps` |
| Attack interval | `base_s × 100 / SPD` | `attack_interval_base_s` |
| Damage | `floor(ATK × pct × mitigation × crit × element × (1 + dmgBonus) × (1 − taken))`, min 1; `mitigation = max(min, 1 / (1 + DEF / (k × ATK)))` | `mitigation`, `element_mult` |
| Enemy stat | `template × tweak × growth ^ D` | `enemies`, `combat.enemy_growth` |
| Recommended Power | `base_c × growth ^ D` | `stages.recommended_power` |
| Unit Power | combat §12.1 | `combat.power` |
| Offerings per wave | `base × growth ^ D` | `economy.offerings.wave_value` |
| XP, Gold, Ore per wave | `base × growth ^ D` | `economy.xp_gold`, `economy.ore` |
| XP to next level | `k × L ^ exp` | `economy.xp_gold.xp_to_next` |
| Skill level bonus | `× (1 + 0.10 × (level − 1))` on ultimate multipliers and passive % | `combat.skill_level_bonus_per_level` |
| Pet scaling | `L1 × (1 + (scale − 1) × (level − 1) / 59) × ascension × shiny` | `pets.rules` |

Remote Config (C6) may override any constant by its JSON path (e.g. `economy.offerings.wave_value.base`). Overrides apply on top of the bundled files at startup and are logged.

---

## 6. The effect language

Skills, passives, pets, Blessings, gear skills, set bonuses, synergies, Elite skills and boss mechanics all use one effect format, so the engine (C2) has one interpreter and the text builder (strings §6.7) has one template per type.

### 6.1 Effect object

```json
{ "type": "damage", "target": "front", "pct": 380 }
{ "type": "chain", "target": "chain", "n": 4, "pct": 260 }
{ "type": "stun", "target": "chain_first", "s": 1 }
{ "type": "passive_stat", "target": "self", "stat": "def", "pct": 10,
  "condition": { "per_ally": { "row": "front", "any_of": { "pantheon": "greek", "role": "guardian" } }, "max_pct": 20 } }
```

| Field | Meaning |
|---|---|
| `type` | One of the types in §6.2 |
| `target` | §6.3. `same` means the target of the previous effect in the list |
| `pct` | Percent points: % of ATK for damage and ATK heals, % of the named stat for HP heals and shields, % bonus for stats |
| `stat` | For heals: `atk`, `target.max_hp`, `self.max_hp`. For buffs and passives: §6.4 |
| `source` | For shields: whose max HP sizes it (`self.max_hp`, `target.max_hp`) |
| `s`, `n`, `chance`, `max_stacks`, `boss_s`, `boss_pct` | Duration, count, % chance, stack cap, boss overrides |
| `condition` | `self_hp_below`, `self_hp_above`, `target_hp_below`, `target_status_any`, `attacker_is`, `per_ally`, `first_ult_in_wave`, `target_dies`, `while_alive` |
| `trigger` | On an effect inside a Blessing, gear or synergy: when it fires (`basic_hit`, `wave_start`, `every_s`, `ally_ult_cast`) |

### 6.2 Types
`damage` · `damage_ignore_def` · `damage_ignore_shield` · `chain` · `multi_hit` · `splash` · `overflow` · `repeat_hit` · `heal` · `heal_from_damage` · `shield` · `taunt` · `stun` · `freeze` · `petrify` · `silence` · `slow` · `burn` · `poison` · `mark` · `status` · `buff` · `debuff` · `dispel_buffs` · `cleanse` · `energy` · `energy_set` · `energy_start` · `execute` · `revive` · `survive_lethal` · `summon` · `spawn` · `passive_stat` · `every_n` · `block_control` · `immune` · `expose_back_row` · `scripted`

`scripted` is the escape hatch for the 3 mechanics that don't fit a generic type: `same_target_stack` (Apep's Coils), `death_roll` (Sobek), `radiance_layers` (Humbaba). Each has a `handler`, its `params` and a `text_key` for its description. **Adding a handler needs a C2 change and a decision-log entry**; everything else is data.

### 6.3 Targets
- **Enemy side:** `front`, `random`, `random_n`, `all`, `all_except_front`, `lowest_hp`, `highest_hp`, `highest_atk`, `highest_atk_n`, `back_most`, `front_row`, `back_row`, `chain`, `chain_first`, `chain_next`, `adjacent`, `same`, `attacker`, `marked`, `next_lowest_hp`, `enemy.all`, `enemy.allies` (an Elite's own side).
- **Our side:** `self`, `ally.all`, `ally.front_row`, `ally.back_row`, `ally.lowest_hp`, `ally.lowest_hp_pct`, `ally.least_energy`, `ally.adjacent`, `ally.first_fallen`, `ally.revived`, `ally.random`, `ally.any`, `ally.all_split`, `ally.slot_minion`, `ally.role.<role>`.
- In boss and enemy data the sides flip: a boss's `ally.front_row` is **our** front row (the player's side). The engine resolves sides from the caster.

### 6.4 Stats and triggers
- **Stats:** `hp`, `atk`, `def`, `spd`, `crit`, `crit_dmg`, `energy_gain`, `healing`, `shield_given`, `shield_received`, `lifesteal`, `dodge`, `damage_taken_reduction`, `damage_dealt`, `damage_vs_elite_boss`, `ult_damage`, `ult_damage_vs_boss`, `taunt_duration`, `enemy_charge_rate`, `all` (HP, ATK, DEF).
- **Passive triggers** (`skill.trigger.on`): `always`, `run_start`, `wave_start`, `kill`, `basic_hit`, `hit_taken`, `crit`, `every_s` (with `s`), `ally_death`, `self_death`, `self_hp_below` (with `threshold`), `ally_revived`, `ally_lethal_hit`; `once_per: run | wave` limits it.
- **Enemy "Energy":** enemies have no Energy bar. Each timed mechanic (boss mechanics, Elite Guard) **charges like Energy** toward its interval. Kronos's `enemy_charge_rate −20` (bosses −10) slows that charge, and silence on an enemy pauses it. This reading of combat §9.1 and §9.3 is listed in §9 for confirmation.

---

## 7. Content totals

| Content | Count |
|---|---|
| Units | 39 (24 summonable + Perseus + Völva + 13 evolved) |
| Evolution steps | 13 across 9 lines |
| Blessings | 15 |
| Pets | 6 (1 egg) |
| Chapter enemies / spawned | 16 / 2 |
| Bosses | 8 Story + 2 Raid |
| Story acts / waves | 40 / 600 |
| Legend Stages | 40 (8 trials × 5) |
| Raids | 2 |
| Store products | 16 (incl. 4 Offerings packs) |
| Daily / weekly quest pool | 9 / 7 |
| Achievements | 12 (2–3 tiers each) |
| Pass tiers | 50 |

---

## 8. Changing content after launch

- **New chapter:** add the chapter to `world.CHAPTERS`, its enemies and bosses, act lean, Legend lines and trials, then rebuild. New units go in `combat.U` with art and strings rows; the validator refuses a unit with no sprite or text.
- **New season:** add `economy.SEASONS[n]` and the season unit; the pass tier layout is reused.
- **New event:** event data (stages, milestone track, point shop) is a separate `data/events/<id>.json` per event, written when the event is designed (first event ~4 weeks after launch, GDD §15). The schema ships with v1.1.
- **Remote changes:** numbers can change by Remote Config (C6) without a release; new ids and new effect types need a release.

---

## 9. Values chosen while writing C3 (owner-approved 2026-12-13, with the changes noted in rows 4, 6, 8 and 18)

These were not fixed in any approved document. The owner approved all 18 on 2026-12-13 (rows 4 and 8 confirmed as already working through D; row 6 changed to 10 waves; row 18 changed to tradable). Each stays easy to change in data.

| # | Item | Starting value | Where |
|---|---|---|---|
| 1 | Ascension passive upgrade at 3★ and 5★ (GDD §7.3 names it, no number) | Passive numbers ×1.15 at 3★, ×1.30 at 5★ | `combat.ascension_passive_mult` |
| 2 | Enemy CRIT (combat §11.2 lists none) | Enemies never crit | `combat.enemy_crit` |
| 3 | "Enemy Energy" for Kronos's passive and silence on enemies | Enemy timed mechanics charge like Energy; −20% (bosses −10%) slows them; silence pauses them (§6.4) | C2 §6 |
| 4 | Chapter tweak (named in combat §11.1, no values) | 1.0 for every chapter until the balance tool fits them. Difficulty already rises per chapter through D (+40 per chapter ≈ ×2.6 enemy stats) and per Infinite wave (+0.5 D ≈ +1.2%); owner confirmed 2026-12-13 | `enemies.chapter_tweak` |
| 5 | Story act lean and Elite skills on acts 1–4 and 6–9 | Generated from §11.3 rules with seed 20261213; act boss Elites rotate Enrage → Guard → Rally → Venom | `waves.json` |
| 6 | Legend Stage layout | **10 waves per stage (~4 min, owner 2026-12-13)**; wave 10 has an Elite act boss; payout raised to 24 × W(D) to match | `stages.legend.stages` |
| 7 | Legend Stage twists (GDD §9.2: "often a rule twist", none named) | One per trial on stages 3 and 5: Thermopylae front-only targeting · Nemea an Elite every wave · Brávellir Guardians +20% DEF · Vígríðr no healing · Ta-Seti back-heavy enemies · Rostau Energy gain −30% · Eanna 1% max HP burn per s · Mashu darkness (+15% CRIT, enemies +20% HP) | `stages.json` |
| 8 | Infinite wave size, Elite chance, boss waves (enemies get harder every wave through D) | 4 enemies to wave 19, 5 to 99, 6 after; 25% Elite chance from wave 10; every 10th wave is the chapter's Act 5 boss plus 2 regulars | `stages.infinite` |
| 9 | Legendary gear skills (economy §8.1 says "list in gear.json"; one example exists) | Dawn Helm (start with 30 Energy), Stone Heart body (15% max HP shield each wave), Keen Edge arm (+15% CRIT DMG), Swift Hand arm (+10% Energy gain) | `gear.legendary_skills` |
| 10 | Featured Shrine rotation order | Zeus, Thor, Ra, Ishtar, Athena, Loki, Anubis, Marduk, then repeat | `gacha.banners.featured.rotation` |
| 11 | Friendship Points per send | 5 per send, 30 sends a day (borrow rewards as GDD §9.6) | `economy.friendship` |
| 12 | Quest pools and counts (economy gives rewards and examples) | 9 daily templates (pick 5), 7 weekly (pick 5); counts in `rewards.quests` | `rewards.json` |
| 13 | Achievements (strings §13 expects them from C3) | 12 achievements, 2–3 tiers, 5–20 Ichor and 5–10 Fate Threads per tier, 6 titles | `rewards.achievements` |
| 14 | Pass tier layout (economy gives ranges) | Free: Offerings or materials each tier, 20,000 Offerings every 5th, 50,000 + 10 Fate Threads every 10th, season unit at 50. Paid: perks at 1, frame 15, effect 30, skin 40, 600 Ichor over 6 tiers, shiny unit at 50 | `rewards.pass.tiers` |
| 15 | Supporter pack Ichor | 200 | `shop.products` |
| 16 | Launch skin prices (range $1.99–4.99) | Zeus and Thor $4.99 / 1,000 Ichor; Ra and Ishtar $2.99 / 600 Ichor | `shop.products` |
| 17 | Missing cutscene eye bands | Zeus and Kronos measured; the other 10 are measured when their cutscenes are rendered (`art/tools/cutscenes.py`) | `units.cutscene.eyes` = null |
| 18 | Evolved forms on the Marketplace | **Owner decision 2026-12-13:** shiny evolved forms are tradable as their own item and keep their form; priced by players: open pricing for 7 days, then ±20% of the 7-day average (owner 2026-12-13) | `units.tradable_when`, `market.seed_reference.shiny_evolved` |

**Correction found while transcribing:**
- **Second evolutions replace the first evolved passive.** Combat §9 says each evolved form "adds a second passive", and the skill names in strings §6.6 ("Phalanx · Bronze Body") show a T3 Mortal-line form has 2 passives, not 3. The data follows strings.

# Game Design Doc — Pantheon Legends: Idle RPG

**Status:** **Approved v3.3** (handoff dry-run fixes (2026-12-13); v3.3 keeps every v3.2 decision) (2026-12-13; changes since v2.5 approved one by one in the owner reviews, see the version line and §16). Planning only; nothing gets built until the go signal. Later changes need a new version and a decisions-log entry.
**Version:** 3.3 · 2026-12-13 · 3.3: systems unlock by **Summoner level** (§7.2; owner 2026-12-13), no Belgium release; plus handoff dry-run fixes ( wording on Offerings packs, Bag/Squad navigation, 128 px sprites, free 3x in the web hook slice). 3.2: Offerings sold in the shop as cash packs; shiny evolved forms tradable, keeping their form; Legend Stages 10 waves. 3.1: Ascension starts at 0★, 1 copy per star (§7.3); support and policy pages set (§14). 3.0: Marketplace pass perks (10 listings, lower fee and tax). 2.9: Summon Skip (season pass perk) and the one-by-one summon reveal. 2.8: Völva season unit, launch skins, Marketplace (v1.2) and the server-owned economy. 2.7: comic panels cut to chapter intros only (26). · 2.0 approved by the owner after the full feature Q&A. 2.0.1: economy values from the approved `design/economy.md` (login, invite, daily caps). 2.1: landscape screen, static 96 px sprites with engine motion, animated effects only, new background style (§11, §12). 2.2: 3x battle speed is part of the paid season pass and speeds everything, farming included (§10). 2.3: FTUE unlock order, Pythia the guide, 59 comic panels (`design/ftue.md`). 2.4: Newcomer's Offer and shop from Othrys Act 3 (day 1); Altar moved to Act 7. 2.5: ultimate presentation (hit-stop, focus dim, Living Frieze) and Pantheon Chain (§4.8); Home HUD redesigned (§11). 2.6: Newcomer's Offer contents and price (§8, §10).
**Based on:** `reports/Pixel auto battler market research.md`

---

## 1. One-liner and pillars

**Pitch:** *Collect the gods, field four.* A pixel-art squad auto-battler. You summon gods and heroes from Greek, Norse, Egyptian and Mesopotamian myth, field four at a time, and fight endless waves of mythical monsters. Every unit can be earned for free, and summons are earned through play.

**Pillars (every feature must serve at least one):**
1. **Fair by design.** Summon currency is earned, never sold directly. Odds and pity are always visible, and luck is never the only way to get a unit. The paid advantages are the season-pass shiny (§5.6), whose normal version is free for everyone, and the season pass's 3x battle speed (§10).
2. **Watch it win, but stay involved.** Combat is automatic, but you tap ultimates by hand. Team-building choices matter.
3. **Snackable.** A run lasts 2–5 minutes, and offline progress keeps the game moving between sessions.
4. **Myth you recognize, art you haven't seen.** Famous figures, original pixel designs, and a short clip-ready moment every session.

**Positioning against the market:** players' top complaints are pay-to-win, forced ads and autopilot combat. We answer them with summon currency that is never sold directly, no forced ads and tap ultimates.

**Marketing claims we can make:** "Every unit can be earned free," "No forced ads."

**Claims we must not make:** "No pay-to-win", "Can't buy power", "You can't buy summons" or "Every summon is free." The paid-track season shiny has higher stats, the season pass's 3x battle speed makes farming summons faster, and **Offerings are sold in the shop** (owner decision 2026-12-13), so those claims would be misleading under advertising rules such as the UK's.

---

## 2. Target player and platform

- **Players:** 16+ mobile players who like idle and gacha collection games but are tired of pay-to-win, plus Roblox players who have aged up from games like Anime Pixel Legends.
- **Platform:** Android first, global. A web build is used for the hook test. iOS comes later.
- **Store targeting:** audience set to 13+, not enrolled in Google Play's Families program. A neutral age screen sends under-16s to non-personalized ads.
- **Session pattern:** 3–6 sessions a day of 2–5 minutes, plus collecting offline rewards.

---

## 3. Core loop

```
   ┌─────────────► FIGHT (auto-battle waves, tap ultimates)
   │                     │
   │                     ▼
   │              EARN  Gold · Ore · Offerings · XP Scrolls
   │                     │
   │                     ▼
   │       SUMMON (Offerings) ──► LEVEL / ASCEND / GEAR UP / EVOLVE
   │                     │
   └──── PUSH FURTHER ◄──┘   (next Story act/place, Infinite wave, Raid tier, Legend stage)

   Meta loops:  daily quests · offline rewards · free pass track · Raids · limited events
```

- **Minutes 0–3 (tutorial, guided, can't be skipped; exact script in `design/ftue.md`, with **Pythia, the Oracle of Delphi** as the hint guide):**
  1. **Age screen.**
  2. **Cold open, about 30 seconds:** a scripted fight with borrowed gods (Zeus, Thor, Ra, Ishtar) against Tiamat's chaos army. The player taps one ultimate, then the gods are overwhelmed and scattered. This is the story's opening, and it's clip-ready.
  3. **"Summon new champions":** the player gets 1,000 free Offerings and is guided through a **x10 summon**. This first x10 is **scripted to guarantee 1 Demigod and all 4 roles**; the rest is random. There's no starter pick, and nobody gets a free God.
  4. **Squad screen:** tap **Equip Best** (or drag units into slots). **All 4 slots are open from the start.**
  5. **Othrys Act 1:** waves 1–3 are guided ("tap the glowing portrait"), then hands-off.
  6. After Act 1: level up one unit with XP Scrolls, then free play.
- **Minutes 3–15:** clear Acts 1–3 of Chapter 1, **Othrys**. The player sees the first pantheon bonus, and Offerings from act clears start flowing into more summons.
- **Day 1 hook:** the Act 5 boss (Medusa) needs a team re-arranged around her stone gaze, which is the first real team-building decision.
- **Day 1–2 goal:** clear Othrys Act 10 (Kronos). That opens **Othrys Infinite** and **Othrys Legend Stages** with the first **Evolution** (Spartan Hoplite → Spartan Champion).
- **Day 3+ goal:** clear Chapter 2 (Ginnungagap) to open **Raid I: Typhon**, the first gear. Pets arrive at the start of Chapter 3. New systems arrive one at a time instead of all at once (§7.2).

---

## 4. Combat

### 4.1 Battlefield
- **4 slots:** Front Left, Front Right, Back Left, Back Right.
- **Front row** is targeted first and takes most melee damage. **Back row** is safe until the front falls, except from ranged or flying enemies.
- Enemies arrive in waves of 3–6.
  - **Story act:** 15 waves, and wave 15 is the act boss.
  - **Infinite:** endless waves, with a boss every 10th wave.
  - **Raid:** a single giant boss.

### 4.2 Unit stats
`HP · ATK · DEF · SPD (attack interval) · CRIT% · CRIT DMG · Energy gain` plus one **Element** (§4.6)

### 4.3 Flow
1. Units attack on their own at a rate set by SPD.
2. Dealing and taking damage fills **Energy**.
3. At 100 Energy the unit's portrait glows and the player **taps it to cast the ultimate**.
4. **Auto-ultimate** unlocks for free at Summoner level 7 and can be toggled any time. Infinite mode gives a small bonus for playing manually (+10% Offerings) to reward playing actively.
5. **Pantheon Chain:** tapping another ultimate within 2 seconds of the last one chains them for extra damage (§4.8).
6. Battle speed: 1x and 2x are free from the start. **3x is active while the paid season pass is owned** (§10). It speeds up everything, farming included; free players' rewards are tuned for 2x (`design/economy.md`). **Everything in the battle** runs at the battle speed (2x = twice as fast): unit movement, attacks, skill effects and cut-ins, procs, pet skills, statuses, boss warnings, damage numbers, wave transitions and timers. Battle results per second of battle time never change; only screens outside the battle (menus, summon reveal, popups) keep normal speed (`art/vfx-list.md` §0).

### 4.4 Roles

| Role | Job | Best slot |
|---|---|---|
| **Guardian** | Taunt, shields, high DEF | Front |
| **Striker** | Single-target burst | Front or back |
| **Mystic** | Area damage, debuffs | Back |
| **Support** | Heal, buff, revive | Back |

### 4.5 Synergies (the team-building layer, with elements in §4.6)
- **Pantheon bonus:**
  - 2 of the same pantheon: +8% to that pantheon's signature stat.
  - 3: +15% plus a passive.
  - 4: +25% plus an upgraded passive.
  - Greek boosts ATK, Norse boosts HP, Egyptian boosts lifesteal and revive.
  - **Mesopotamian: "Tablet of Destinies."** The Mesopotamian lineup is mixed (2 Guardians, 1 Striker, 2 Mystics, 1 Support), so its bonus **adapts to each unit's role**:
    - Strikers and Mystics get **ATK**.
    - Guardians get **HP and DEF**.
    - Supports get **healing and shield strength**.
    - In myth, the Tablet of Destinies decides each being's fate.
- **Role bonus:** 1 of each role gives +10% all stats (the "Balanced Court").
- These two pull in different directions, which is the point. Players choose between a pure pantheon team and a balanced team.

### 4.6 Elements (5)
Every unit, enemy and boss has one element. Elements are a **matchup layer**: they change damage but give no team synergy bonus.

| Element | Theme | Strong against | Weak against |
|---|---|---|---|
| 🔥 **Flame** | Fire, sun-heat, forges | Storm | Tide |
| 🌊 **Tide** | Sea, rivers, ice and frost | Flame | Storm |
| ⚡ **Storm** | Lightning, wind, sandstorms | Tide | Flame |
| ☀️ **Divine** | Light, the heavens | Abyss | Abyss |
| 🌑 **Abyss** | Death, chaos, the underworld | Divine | Divine |

- **Advantage:** +25% damage and +10% CRIT%.
- **Disadvantage:** −15% damage. Everything else is neutral.
- **Divine and Abyss** each hit the other with advantage both ways. Fights between them are high-risk, high-reward.
- **Show the info up front:**
  - Stage, Raid and Legend Stage previews show the enemy elements.
  - The squad screen marks advantage and disadvantage.
  - Damage numbers are tinted by matchup ("Effective!" / "Resisted").
- **Realm mixes:** each chapter's enemies lean toward 2–3 elements, so players build different squads per chapter:
  - Othrys: Storm, Flame, Divine
  - Ginnungagap: Tide, Storm
  - Amduat: Abyss, Flame
  - Apsû: Tide, Abyss, Divine
- **Evolved forms** keep their base unit's element.

### 4.7 Technical rule
The combat simulation is **deterministic**: the same seed and team always give the same result. It runs separately from rendering, and the waves are seeded. That makes balancing testable in code, replays cheap, and offline earnings verifiable.


### 4.8 Ultimate presentation and Pantheon Chain (owner-approved 2026-12-12)
**The battle never stops for an ultimate.** At most a hit-stop of half a second, then everything plays over the running fight.

| Rarity | Hit-stop on a manual tap | What shows while the battle keeps running |
|---|---|---|
| Mortal / Hero | none | Name plaque pops above the unit's head |
| Demigod | 0.15 s | Spotlight + name plaque |
| God | 0.3 s | Spotlight + compact **Living Frieze** banner in the sky band |
| Primordial | 0.5 s | Spotlight + frieze + cracks at the screen edges |

- **On the tap:** the caster flashes white and a gold shaft of light falls on them. A **focus dim** darkens the screen about 30% except the caster and the targets, so the eye goes to the action. It fades in with the hit-stop and out with the banner (about 1.5 s).
- **Living Frieze:** a carved panel slides into the empty sky band under the wave banner for about 1.5 s. The unit appears in it as stone and turns to full colour; the skill name is engraved in gold with "Unit · Tier · target" under it. **The panel never blocks taps.** Each myth has its own panel: marble (Greek), carved runestone (Norse), painted tomb wall (Egyptian), glazed lapis brick (Mesopotamian). It reuses the unit's 96 px sprite, so it needs no new character art.
- **Pantheon Chain:** tapping another ultimate within 2 seconds chains them: the 2nd deals +20%, the 3rd +30%, the 4th +40%. Chained ultimates hit-stop only 0.1 s, and their banners stack. Only manual taps chain; auto-cast ultimates never do. Numbers: combat spec §3.5.
- **Auto-cast ultimates** never hit-stop; they show only the plaque or banner.
- **Speed:** at 2x and 3x **everything in the battle** runs that much faster: hit-stops, focus dim, Living Frieze banner, the Pantheon Chain window, skill effects, boss warnings, damage numbers and wave transitions. **Settings → Cut-ins: All / First per wave / Off.**
- **Fair:** hit-stops pause the simulation clock, so results never change, and timers stop with them.

---

## 5. Roster

### 5.1 Rarity tiers (they come from the myths themselves)

| Tier | Myth layer | Summon rate | Base power |
|---|---|---|---|
| **T1 Mortal** (grey frame) | Soldiers, priests, archers | 75.000% | 0.8x |
| **T2 Hero** (bronze frame) | Legendary mortals | 23.899% | 1.0x |
| **T3 Demigod** (silver frame) | Half-divine, mythic beasts | 1.000% | 1.4x |
| **T4 God** (gold frame) | Olympians, Aesir, Ennead | 0.100% | 2.0x |
| **T5 Primordial** (prismatic frame) | Titans, giants, chaos beings; **the endgame chase** | 0.001% | 2.6x |

The rates are tiny because summons are plentiful: Offerings are paid per Infinite wave and per finished Story act, Legend Stage and Raid, and scale with stage level, up to thousands of summons a day (§6.4).

**Notation rule:** rarity is shown by **tier badge and frame color**. **★ stars always mean Ascension** (§7.3), never rarity.

Lower tiers must stay useful. Mortals and Heroes ascend easily (copies are plentiful) and fill roles well, so a mostly-Mortal and Hero team can clear the Story. Gods make it faster, not possible. **Evolution (§5.5)** lets chosen Mortals and Demigods climb tiers, so a favorite early unit can stay in the team for good.

### 5.2 Launch pantheons
**Greek, Norse, Egyptian, Mesopotamian:** recognizable, visually distinct and not widely worshipped today. Mesopotamian (Gilgamesh, Ishtar, Tiamat) is the oldest recorded mythology and rarely used in mobile games, which gives us a fresh corner.

**Cultural-sensitivity rule:** we do **not** depict deities from living religions (Hindu, Shinto, Abrahamic, Yoruba Orisha and similar). India is a soft-launch market, and offense there is a real business risk. Possible later pantheons: Celtic, Slavic, Aztec. Polynesian would need care and consultation.

**IP rule:** the myths are public domain, but specific *designs* are not. No Marvel-style Thor, Loki or Hela, no God of War-style Kratos, no Hades-game (Supergiant) or Smite lookalikes, and no Percy Jackson characters. Each god gets an original silhouette and color palette.

### 5.3 Launch roster (24 summonable units, plus 13 evolved forms)

| Pantheon | T1 Mortal | T2 Hero | T3 Demigod | T4 God | T5 Primordial |
|---|---|---|---|---|---|
| **Greek** | Spartan Hoplite (Guardian, 🔥) ⇧ | **Odysseus** (Support, tactics and Energy, 🌊) | Heracles (Striker, 🔥) ⇧ | Athena (Guardian, ☀️) · Zeus (Mystic, ⚡) | Kronos (Mystic, 🌑) |
| **Norse** | Shieldmaiden (Guardian, 🌊) ⇧ | **Sigurd** (Striker, dragon-slayer, ⚡) | Valkyrie (Support, revive, ☀️) ⇧ | Thor (Striker, ⚡) · Loki (Mystic, debuff, 🔥) | Ymir (Guardian, 🌊) |
| **Egyptian** | Medjay Archer (Striker, 🔥) ⇧ | **Setne Khamwas** (Mystic, sorcerer-prince, 🌑) | Sphinx (Guardian, ⚡) ⇧ | Anubis (Support, lifesteal, 🌑) · Ra (Mystic, ☀️) | Apep (Striker, 🌊) |
| **Mesopotamian** | Priestess of Uruk (Support, heal, 🌊) ⇧ | **Enkidu** (Guardian, wild man, 🔥) | Gilgamesh (Striker, 🌊) ⇧ | Ishtar (Mystic, ☀️) · Marduk (Guardian, wind shield, ⚡) | **Tiamat** (Mystic, chaos-spawn, 🌑) |

⇧ = has an evolution line (§5.5). Element spread: Flame 5 · Tide 6 · Storm 5 · Divine 4 · Abyss 4.

**Hook slice** uses the first 18 (Greek, Norse, Egyptian). Mesopotamian units arrive with Chapter 4.

Each unit has 1 basic attack, 1 passive and 1 ultimate. Example: **Zeus ult "Aegis Storm":** chain lightning hits 4 enemies and stuns the first one for 1 second.

### 5.4 Places, enemies and bosses

**Story premise:** **Tiamat**, the primordial mother of monsters, has stirred. Her chaos frees the other Primordials (Kronos, Ymir, Apep), who invade the realms of the gods. Your squad pushes them back one realm at a time, then follows the trail down into the Apsû to face Tiamat herself.

**Naming: Myth → Part → Place.** Every chapter is one **place** inside one **myth**, numbered by part. This lets the story return to a myth later with new places, characters and content. For example, Chapter 6 could be *Norse II · Muspelheim, the Ember Realm*.

- **On screen:** "Chapter 2 · Norse I · **Ginnungagap, the Yawning Frost**". Short form (buttons, Infinite names): **Ginnungagap**.
- **Place names use style C:** a lesser-known place from the myth, plus an epithet that explains it to players who don't know the myth.
- **Materials belong to the myth, not the place.** Norse Sigils drop in Ginnungagap and in every later Norse chapter, so Part II chapters keep feeding the same evolutions (§5.5).
- **"Realm"** in this doc means a chapter's place.

| Chapter | Myth · Part | Place | Regular enemies | Act 5 boss | Act 10 boss |
|---|---|---|---|---|---|
| **1** | Greek I | **Othrys, Throne of the Titans** (the Titans' mountain, seat of Kronos) | Harpies, Satyrs, Cyclops, Minotaurs | **Medusa** (petrifies the front row, so swap formation) | **Kronos** (Primordial) |
| **2** | Norse I | **Ginnungagap, the Yawning Frost** (the primordial void where Ymir was born) | Draugr, Frost Wolves, Trolls, Frost Giants | **Fenrir** (enrages under 50% HP) | **Ymir** (Primordial) |
| **3** | Egyptian I | **Amduat, Gates of the Night** (the twelve hours of night where Ra's barque fights Apep) | Mummies, Scarab swarms, Serpent priests, Jackal guards | **Sobek** | **Apep** (Primordial, attacks Ra's sun barque) |
| **4** | Mesopotamian I | **Apsû, the Deep Before Creation** (the primordial deep, Tiamat's domain) | Scorpion-men, Galla demons, Anzu birds, Mušḫuššu dragons | **Humbaba** (forest guardian from the Epic of Gilgamesh; his "seven radiances" are shields that must be broken) | **Tiamat** (Primordial, final boss of Part I; spawns chaos monsters mid-fight) |

**Chapter 1 act names** (the other chapters' act names go in `design/strings.md`, in the same style):

| Act | Name | Act | Name |
|---|---|---|---|
| 1 | Shepherd's Pass | 6 | The Cyclops Forge |
| 2 | Harpy Cliffs | 7 | Labyrinth Gate |
| 3 | The Satyr Grove | 8 | Stair of Storms |
| 4 | The Broken Aqueduct | 9 | The Titan Wall |
| 5 | **Gorgon's Garden** (Medusa) | 10 | **Throne of Othrys** (Kronos) |

**Names and copyright:**
- Names, gods, monsters and places from ancient myths are **public domain**, so we can use them freely.
- **Off-limits** are modern creations: characters and names invented by modern works, specific modern designs and looks, and modern translations' exact wording.
- All lore text is written fresh.
- No myth name is used as our game's brand (§16).

**Legend Stages: one named trial per evolution line.** The chapter's tab reads "Legends · Othrys" and holds that chapter's trials:

| Ch | Evolution line | Trial (5 stages) | Myth source |
|---|---|---|---|
| 1 | Spartan Hoplite | **Thermopylae, the Hot Gates** | The pass the 300 Spartans held |
| 1 | Heracles | **Nemea, Trials of the Lion** | Where his first Labor began; the 5 stages are 5 Labors |
| 2 | Shieldmaiden | **Brávellir, Field of Shieldmaidens** | A legendary battle famous for its shieldmaidens |
| 2 | Valkyrie | **Vígríðr, Choosers of the Slain** | The battle plain of Ragnarök |
| 3 | Medjay Archer | **Ta-Seti, Land of the Bow** | The ancient name for Nubia, homeland of the Medjay |
| 3 | Sphinx | **Rostau, the Riddle Gate** | The old sacred name of Giza |
| 4 | Priestess of Uruk | **Eanna, House of Heaven** | Inanna's temple in Uruk |
| 4 | Gilgamesh | **Mashu, the Twin Peaks** | The mountain Gilgamesh crossed searching for immortality |

**Raids: one every 2 chapters, each a named place** (§9.4). On screen: "**Raid I · Etna, Typhon's Prison**".

| Raid | Unlocks on clearing | Name | Boss | Covers myths |
|---|---|---|---|---|
| **Raid I** | Chapter 2 | **Etna, Typhon's Prison** (Zeus buried Typhon under Mount Etna) | **Typhon**, father of monsters | Greek, Norse |
| **Raid II** | Chapter 4 | **Uruk, the Bull's Rampage** (Ishtar sent the Bull against Gilgamesh's city) | **The Bull of Heaven** | Egyptian, Mesopotamian |

Planned: Raid III · **Hymir's Sea, Where the Serpent Bit** (Jörmungandr); later · **The Hall of Two Truths, the Weighing of Hearts** (Ammit).

**Example future chapters (not locked, shown to prove the naming works):**
- **5:** a new myth's Part I, such as Celtic I · Tír na nÓg.
- **6:** Norse II · Muspelheim, the Ember Realm, with **Raid III: Jörmungandr** and **Egg II**.
- **Later:** Greek II · Asphodel, the Grey Meadows; Egyptian II · Aaru, the Field of Reeds; Mesopotamian II · Kur, the Land of No Return.

**Story arc:** Tiamat is the villain of Part I. Each later part brings a new threat in a place we've already visited or a new one.

**Act bosses (wave 15) and the art budget:**
- Acts 5 and 10 have the unique major bosses listed above: 8 unique boss sprites in total.
- The other 8 acts per chapter end with an **Elite**: a regular enemy scaled up 1.5x, palette-shifted, with an aura and one extra skill. No new sprite is needed.

**Primordials as rewards:** each Primordial enters the summon pool once you've beaten it as an Act 10 boss. Beating them is the "I want that" moment.

### 5.5 Evolution (Mortals and Demigods climb tiers)

Some units can **evolve** into a higher-tier version of themselves, with a new name, new sprite, stronger stats, an upgraded ultimate and an extra passive. **Evolved forms can't be summoned.** The only way to get one is by evolving it, which keeps Mortals and Demigods valuable for the whole game.

**Mortal lines climb 2 tiers (T1 → T2 → T3). Demigod lines climb 1 tier (T3 → T4).** The new T2 Heroes don't evolve at launch.

**Launch evolution lines:**

| Line | Base form | → next tier | → final tier |
|---|---|---|---|
| Greek Guardian | T1 Spartan Hoplite | T2 Spartan Champion | T3 Bronze Colossus of Sparta |
| Norse Guardian | T1 Shieldmaiden | T2 Shield-Jarl | T3 Einherjar Warlord |
| Egyptian Striker | T1 Medjay Archer | T2 Medjay Captain | T3 Sun-Blessed Medjay |
| Greek Striker | T3 Heracles | **T4 Heracles, Ascended** (in myth he joins Olympus) | — |
| Norse Support | T3 Valkyrie | T4 Valkyrie Queen | — |
| Egyptian Guardian | T3 Sphinx | T4 Great Sphinx of Giza | — |
| Mesopotamian Support | T1 Priestess of Uruk | T2 High Priestess of Inanna | T3 Oracle of the Ziggurat |
| Mesopotamian Striker | T3 Gilgamesh | **T4 Gilgamesh, King of Uruk** | — |

Gods and Primordials don't evolve at launch. "Awakened" god forms are an option for later updates.

**Rules:**
- **Requirements:** the unit is at its tier's level cap (Mortal 30, Hero 40, Demigod 60, God 80, Primordial 100) and at least 3★ Ascension, plus the evolution materials and Gold.
- **Carry-over:** after evolving, the unit keeps its level, Ascension stars, gear and skill levels, and its level cap rises to the new tier's cap. **An evolution line counts as one unit for Ascension:** copies of the base form can be sacrificed into its evolved forms (§7.3).
- **Optional:** players can keep a unit un-evolved. The roster screen shows the next form as a silhouette with its material requirements.

**Shiny forms evolve too:** a shiny unit evolves into the shiny version of its next form (§5.6).

**Materials come from the unit's myth (earned only, never sold).** A Norse unit's materials come from **every Norse chapter**: Ginnungagap now, and any later part such as Norse II. Sources are those chapters' Story acts and Infinites, the Raid that covers Norse, and the Norse Legend Stages.

| Material | Source | Used for |
|---|---|---|
| **Myth Sigils** (Greek / Norse / Egyptian / Mesopotamian) | Story acts in any chapter of that myth (first clear and replays) and those chapters' **Infinites** | Bulk material for evolving that myth's units; gear enhancement +6 to +10 |
| **Myth Relics** (Ambrosia for Greek, Golden Apples for Norse, Scarab Amulets for Egyptian, Tablets of Destiny for Mesopotamian) | **Infinite** milestones in that myth's chapters, and the **Raid** that covers that myth | **Skill enhancement** for that myth's units, including its Primordial (skills level 1–5); Shiny Transfer |
| **Legend Crests** (one type per evolution line, e.g. "Crest of Heracles") | **Legend Stages** for that line | The signature material that decides which line you evolve |
| **Eternal Dust** | Every 10th wave in **any Infinite** | Generic material for all evolutions |
| **Divine Cores** | **Raids** (damage-tier rewards) | Rare; needed only for the final step to God tier |
| **Event Relics** | **Limited events** (stages, milestones) | Required to evolve **limited units** (§9.5). Events also give small amounts of the other materials. |

**Starting costs** (to be tuned in `design/economy.md`):

| Step | Sigils | Crests | Eternal Dust | Divine Cores | Gold |
|---|---|---|---|---|---|
| T1 Mortal → T2 | 20 | 5 | 30 | — | 10,000 |
| T2 → T3 (Mortal lines) | 40 | 15 | 80 | — | 40,000 |
| T3 Demigod → T4 God tier | 80 | 30 | 150 | 5 | 100,000 |

---

### 5.6 Shiny units
Every unit, including evolved forms, limited units and season units, has a **shiny version**: a gleaming alternate palette with a sparkle effect and **+20% to all stats**.

**How to get one:**
- **Summon roll:** every summon has a **0.01% shiny chance** (1 in 10,000), separate from the rarity roll. There's no shiny pity. Late-game players see about one shiny a day. Odds are shown on the summon screen.
- **Season pass (paid track):** the season unit's shiny version at the final tier (§9.9), **3x battle speed** and **Summon Skip** while the pass is active.
- **Not obtainable:** units crafted at the Altar are never shiny.

**How shinies behave:**
- **Duplicates:** shiny and normal copies are separate units in your roster. Either can be used as Ascension fodder for the other (§7.3), but sacrificing a shiny needs a second confirmation.
- **Evolution:** a shiny evolves into the shiny version of its next form, keeping the +20%.
- **Synergies and elements:** same as the normal version.

**Shiny Transfer (same unit only):**
- **Purpose:** move shininess from shiny copy A onto a non-shiny copy B **of the same unit**. Example: you pull a fresh shiny Athena but have already invested in a normal one.
- **Result:** B becomes shiny and keeps all of its own level, stars, gear and skills. **A is destroyed.** Its gear returns to inventory, and its levels, stars and other investment are not refunded.
- **Cost:** Gold, plus the **Myth Relics** of that unit's myth. Starting value: 50,000 Gold and 20 Relics, tuned in `design/economy.md`.
- **Rules:** a confirm dialog shows exactly what is destroyed. Locked units can't be used as the source.
- **Evolution lines count as one unit:** a shiny Spartan Hoplite can transfer onto a normal Spartan Champion.

**Art:** shinies are palette-swapped variants of the existing sprites plus a shared sparkle overlay. No new animation frames are needed.

### 5.7 Pets
**One pet per squad.** The pet floats behind the formation, **can't be targeted and never dies**. It joins every mode, including Infinite and Raids.

**What a pet gives:**
- A **squad-wide stat bonus**.
- A **passive**.
- An **active skill** that fires automatically on a cooldown (about 12 seconds), such as a heal, an attack, a shield or a buff.
- An **element**: pet attack skills follow the elemental matchups (§4.6).

**One egg type every 3rd chapter.** Each egg holds pets from the myths of the 3 chapters it closes out.

**Amduat Egg** is the only egg at launch. It starts dropping in Chapter 3 and contains 6 pets:

| Myth | Pet | Element | Tier | Active skill | Passive |
|---|---|---|---|---|---|
| Greek | **Pegasus Foal** | ☀️ Divine | T3 | Heal the lowest-HP ally for 15% of their max HP | +5% squad HP |
| Greek | **Cerberus Pup** | 🌑 Abyss | T3 | Triple bite on 3 random enemies | +5% squad ATK |
| Norse | **Sleipnir Foal** | ⚡ Storm | T3 | +30% squad SPD for 4 seconds | +5% squad SPD |
| Norse | **Odin's Ravens** | 🌑 Abyss | T2 | +25 Energy to the ally with the least Energy | +8% Energy gain |
| Egyptian | **Bennu Chick** | 🔥 Flame | T4 | Heal all allies 6% and cleanse 1 debuff | +5% healing |
| Egyptian | **Sacred Scarab** | 🔥 Flame | T2 | Shield the front row for 10% of their max HP | +5% squad DEF |

**Egg II (Chapter 6, planned):**
- Already designed: **Lamassu Cub** (☀️ Divine, T4, the squad takes 20% less damage for 3 seconds, +3% all stats) and **Mušḫuššu Hatchling** (🌊 Tide, T3, breath attack on all enemies, +5% CRIT DMG).
- Plus pets for chapters 5–6.

**Getting pets: eggs (earned only, never sold):**
- **Pets unlock** when the player **reaches Chapter 3**. The **Act 1 boss guarantees the first egg**, and the pet tutorial runs on that hatch.
- **Sources** (starting values, tuned in `design/economy.md`):
  - **Enemies in the egg's own chapter:**
    - Regular enemy: 0.2%
    - Elite: 2%
    - Act 5 and Act 10 bosses: 25%
    - Includes replays.
  - **Milestones of that chapter's Infinite**, once it unlocks.
  - Damage-tier rewards from **any Raid**, once pets are unlocked. A Raid drops the newest egg the player has unlocked.
- **Anti-farm:** at most **5 egg drops a day** from enemy kills. Infinite milestones and Raids don't count toward the cap. Offline rewards never give eggs.
- **Hatching** is instant and gives one of that egg's pets, weighted by tier.
  - Every hatch has a **1% shiny chance**. There's no pity, matching the God-only pity rule.
- Hatch odds are shown on the egg screen, the same as summon odds.

**Pet progression:**
- **Level** (1–60): fed with **Beast Spirit**, which raises the stat bonus and skill power.
- **Ascension** (0★ to 5★): sacrifice copies of the same pet (§7.3).
- **Shiny pets:** +20% to the pet's stat bonus and skill power, plus a shiny palette and sparkle. Shiny Transfer works the same as for units: same pet only.

**Pet storage, selling and salvage:**
- **Pet storage:** 100 slots. Pets can be **locked**.
- **Sell:** turn an unwanted pet into **Gold** (in-game currency only).
- **Salvage:** turn an unwanted pet into **Beast Spirit**. Higher tier and level give more.
- Both are available one at a time or in bulk, with filters such as "all unlocked T2 at 0★". Shinies and locked pets are never included in bulk actions.
- **Beast Spirit** also drops in small amounts from Infinite.

**Monetization:** pets, eggs and Beast Spirit are **never sold**. Paid **pet skins** (visual only) are allowed in the cosmetic shop.

## 6. Gacha

### 6.1 Rules
- **Currency:** summons cost **Offerings**, earned in play or **bought in Offerings packs** (§10; owner decision 2026-12-13). The paid pass's 3x speed also speeds up earning them.
- **Price:** 1 summon = 100 Offerings. Players summon in volume (§6.4), so the summon screen has:
  - **x1, x10 and x100** buttons.
  - **Auto-summon:** keeps summoning until the Offerings run out or a chosen stop condition hits: a Demigod or better, a God or better, a Primordial, any shiny, or a set number of summons.
  - **Summon flow** (owner decision, 2026-12-13; mockup `screens/32-summon-reveal.png`, previews `art/wip/summon/one_by_one.gif` and `with_skip.gif`):
    - **Without Summon Skip (default):** every pull is shown **one by one** on a dark stage: one card in its tier frame (grey Mortal, bronze Hero, silver Demigod) with the unit, name, tier, stars and a NEW tag, and a "4 / 10" counter. The player **taps to see the next pull**. This applies to every amount, **x1, x10, x100 and auto-summon included** (owner choice: x100 means 100 taps). When a pull is a **God or Primordial**, its cutscene plays **in its turn**, after the previous pull is done. After the last pull, the **results screen** appears.
    - **With Summon Skip** (a **season pass perk**, active while the paid pass is owned, like 3x speed; §10): the summon goes **straight to the results screen**. If the batch holds Gods or Primordials, **only the rarest pull's cutscene** plays first (Primordial over God, shiny over normal, then the first rolled).
    - Pass owners can switch Summon Skip off in Settings to watch pulls one by one. Without the pass, a locked "Skip · Pass" button sits top-right on the reveal screen; tapping it opens the pass page (not a popup offer).
  - **Rare-pull cutscenes** (owner request, 2026-12-13; samples `art/wip/cutscenes/`): every **God** and **Primordial** pull plays a short cutscene before the results. They're built from the unit's 256 px showcase art, its realm background and scripted light effects, so they need no new generated art.
    - **God (about 6 s to the name, 20 fps):**
      1. The altar goes dark and a gold rune circle draws itself on the floor while gold motes spiral in.
      2. An orb gathers power under anime focus lines while the camera pushes in and shakes.
      3. The orb squashes and flares, then launches skyward as a living beam of light: wavy layered gold edges around a white core, two ribbons spiralling around it, rings racing up it and sparks streaming up beside it, with light rays and a shockwave at its base while the camera tilts up. When it hits the sky, rays burst from the top and white floods down the screen.
      4. **Signature beat:** the unit's own ultimate effect plays in its realm. For Zeus, storm clouds roll in and his lightning strikes three times, and each strike lights up his silhouette.
      5. An **eye cut-in** band slides across the frozen frame with speed lines, and the eye glints.
      6. **Impact reveal:** a white flash, the sprite pops in from 130% scale, a shockwave ring and dust burst out, and the camera shake fades.
      7. The name plate slides up, the name's letters stamp in one at a time, and 4 tier stars pop onto the plate's edge.
    - **Primordial (about 8 s to the name):**
      1. The summon screen drains of colour, then black. Two silent violet heartbeats.
      2. **Signature beat:** for Kronos, an ornate gold clock fades in: turning gear teeth around the rim, roman numerals, a counter-turning inner gear and tapered hands. Time runs backwards faster and faster, the hands leave violet afterimages, and the clock starts to shake. The hands snap still and the colour drains out of the clock. Then the glass cracks in three bursts, each with a jolt: a spiderweb of fissures spreads from the centre with violet light leaking through, the pieces shift slightly apart, and glass chips fall.
      3. The whole frame shatters into shards that fly outward over a swirling violet void.
      4. In the darkness only his eyes burn.
      5. His eyes flare, then a colossal gold-and-violet crescent of light sweeps across the screen with two afterimages. The cut line burns white and sheds sparks, then the screen splits open along the curve, light pours out, and his silhouette stands in his boss arena.
      6. The camera pulls back from his face as colour floods in, with a flickering violet aura and rising debris.
      7. "PRIMORDIAL" slams across the middle with a flash and shake, then gives way to the name plate with 5 stars.
    - **Per unit:** each God and Primordial has a data entry with its eye band (a crop of the 256 px showcase), realm background and signature ultimate effect, so every unit and skin gets its own cutscene from existing art.
    - **Shiny:** a shiny God or Primordial uses the shiny sprite everywhere (eye cut-in included). From the moment the unit appears, **glimmer effects** play around it: four-point star glints in white, ice, pink, gold and mint pop and fade all along its outline (a burst of about 60 at the reveal, then a steady twinkle), and a diagonal band of white light sweeps across the sprite at the reveal and again every 2 s. The plate reads "GOD · SHINY" and a ring of light bursts from it. A shiny pull below God keeps the short reveal with the sparkle overlay.
    - **Honesty:** the cutscene starts only after the server has rolled a God or Primordial, and the first flash is always the true tier's colour. There are no fake build-ups that end in a lower tier (audio report, summon ethics).
    - **Tapping:** a tap skips the cutscene to its name plate after 1 s, and another tap continues. This works with or without Summon Skip.
    - **Settings:** Settings → Summon cutscenes: **Always** (default) or **New units only**. "New units only" plays the full cutscene for a unit's first copy and the short reveal for duplicates.
    - **Batches:** without Summon Skip, each cutscene plays in its pull's turn. With Summon Skip, only the rarest pull's cutscene plays, then the results.
    - **Auto-summon:** without Summon Skip, every pull is revealed one by one as it is rolled (tap for next) until a stop condition hits or the Offerings run out. With Summon Skip, auto-summon runs to its stop, then plays only the rarest cutscene and shows the results.
    - **Speed:** cutscenes always run at normal speed, because they're outside battle.
- **Pity: God only.**
  - A **God is guaranteed within 1,000 summons**.
  - The counter **resets to 0 whenever the player gets a God**, whether from pity or from luck before reaching 1,000.
  - Pulling a Primordial doesn't reset it.
  - The counter carries over between banners and is **always visible** on the summon screen ("God guaranteed in 412").
  - **No other pity:** none for Demigods, Primordials or shinies. Primordials (which join the pool only after you beat them as a Story boss) are protected by Essence crafting instead (§6.3).
- **Odds:** shown on the summon screen per tier and per featured unit, to 4 significant figures. That isn't legally required here, but it's on-brand and future-proof.
- **Animations:** **Summon Skip is a season pass perk** (owner decision, 2026-12-13, replacing "skip is free, always"). Without it every pull is revealed one by one. A cutscene can always be tapped through to its name plate.

### 6.2 Banners
- **Standard Temple:** the permanent pool.
- **Featured Shrine:** unlocks at Summoner level 42 and rotates every 2 weeks, spotlighting one God. Same price, buttons and tier rates as the Standard Temple.
  - **When a God is pulled:** **50%** it's the featured God. The other 50% is **split equally** among the other Gods in the pool. With 8 Gods, that's 0.05% featured and about 0.00714% for each other God.
  - **No featured guarantee:** each God pull is a plain 50/50, with no "next one is guaranteed".
  - **God pity is shared** with the Standard Temple: one counter (a God within 1,000 summons, reset on any God) that carries over between both banners.
  - The odds screen lists the featured God's rate and each other God's rate.

### 6.3 Duplicate and luck protection (the craft path)
- Duplicates arrive as **extra copies** of the unit. Sacrifice them to **Ascend** your main copy, up to 5★ (§7.3).
- Every summon also gives **Divine Essence**: Mortal 1, Hero 2, Demigod 20, God 200, Primordial 2,000.
- **Altar of Creation:** spend Essence to **craft any God you've already met in battle or seen in the pool**. That's 5,000 Essence for a God and 150,000 for a Primordial. Luck speeds you up but never locks you out.

### 6.4 Summon economy: Offerings scale with stage level (targets, tunable)
**Offerings are paid per wave or per finish, never per kill.** **Harder stages pay more**: each stage has a difficulty level, and its payout grows with it. Strong players earn more summons, which is the reward for progressing.

| Mode | When Offerings are paid | Notes |
|---|---|---|
| **Infinite** | **Every wave cleared**, growing with the wave number; extra on boss waves (every 10th) | **The best farm.** A deep run pays more with every wave, so pushing your best wave is how you hit the daily caps below |
| **Story acts** | **On finishing an act** (all 15 waves) | First clear pays a big one-time bonus; replays pay a smaller amount. Later chapters and acts pay more |
| **Legend Stages** | **On finishing a stage** | Limited by daily attempts, so a steady side income |
| **Raids** | **On finishing a run**, scaled by damage tier (Bronze → Divine) | Limited by Raid Tickets; a big payout per run |

- A wipe mid-run in Infinite keeps the Offerings from the waves already cleared. In Story, Legend and Raid, nothing is paid unless the run is finished. (A revive or a restart is still available, §9.1.)

| Player stage | Typical farming | Summons per day (heavy active play, up to) | Offerings per day | Expected pulls per day at the cap |
|---|---|---|---|---|
| **New** (Chapter 1) | Othrys acts (first-clear bonuses), early Othrys Infinite | **1,000** | 100,000 | ~10 Demigods, ~1 God; a Primordial about every 100 days |
| **Mid** (Chapters 2–3) | Infinite runs ~wave 50–150, plus Raids | **5,000** | 500,000 | ~50 Demigods, ~5 Gods; a Primordial about every 20 days |
| **Late** (Chapter 4+) | Deep Infinite runs (wave 200+), top Raid tiers | **10,000** | 1,000,000 | ~100 Demigods, ~10 Gods; a Primordial about every 10 days |

- **The caps are hard daily caps on farmed Offerings** by highest chapter cleared (`design/economy.md` §3.2). A casual player gets a fraction of them. God pity (1,000) and Essence crafting keep everyone moving.
- **Fixed sources stay small but matter early:**
  - Daily quests and login give a fixed amount.
  - First clears of each stage and achievements give big one-time bursts, so the first week feels generous.
- **Rewarded ads and quest rewards give boosts, not flat amounts:** "**2x Offerings for 30 minutes**" (3 a day). A flat 50 Offerings would be worthless at these volumes; a boost scales with your stage.
- **Offline rewards** include Offerings at a reduced rate, within the normal offline cap. Active play stays best.
- **Large numbers are abbreviated** in the UI (1.2M).
- **Handling thousands of units:**
  - An **auto-release** setting per tier (**Mortal, Hero, Demigod and God**; owner decision 2026-12-13) handles new copies automatically: **Off**, **Release to Essence**, or **Feed to Ascension** (copies fill that unit's Ascension stars up to 5★, then the overflow is released to Essence).
  - Each tier also has an **Include shinies** switch (default off). With it off, shiny copies are always kept. Turning it on shows a warning that shiny copies also power Shiny Transfer (§5.6).
  - **Never auto-released:** Primordials, the **first copy** of any unit, **locked** units, and **paid-origin copies** (the paid-track season shiny and the Newcomer's Offer God), which would otherwise turn a purchase into Essence (§8).
  - **Consumed copies look consumed** (owner request): on the **reveal card** the whole card turns grey and a tilted stamp crosses it: gold "Fed to Ascension" ("Hoplite ★ up"), or ice-blue "Released · +N Essence", where the card also **cracks** and sheds Essence shards. On the **results** screen the same tiles turn grey (released ones cracked) with a star or gem badge, so the bright tiles are exactly the units you keep. Results show **kept units first**, rarest first (God → Demigod → Hero → Mortal), then the consumed copies, rarest first; x100 and auto-summon results use the same look as x10 at 10 per row and scroll. Mockups `screens/32-summon-reveal.png` (preview `art/wip/summon/one_by_one.gif`) and `screens/33-summon-results-x100.png`.
- **Watch item for the economy doc:** income grows with strength, so stronger players pull ahead faster. The first week must stay generous (the tutorial x10, first-clear bursts) so new players don't feel far behind.


---

## 7. Progression systems

| System | Input | Output |
|---|---|---|
| **Unit level** (cap by tier: 30 / 40 / 60 / 80 / 100) | Gold + XP Scrolls | Base stats |
| **Ascension** (0–5★) | **Sacrifice copies of the same unit** (§7.3) | Bonus stats; upgraded passive at 3★ and 5★ |
| **Evolution** (§5.5) | Myth Sigils, Legend Crests, Eternal Dust, Divine Cores, Event Relics, Gold | Next-tier form, new ultimate and passive, higher level cap |
| **Skill enhancement** (skills level 1–5) | Myth Relics + Gold | Stronger ultimate and passive numbers |
| **Gear** (3 slots: Head, Body, Arm) | **Raids only** (§7.1) | Main stat + random substats; set bonuses and gear skills |
| **Gear enhancement** (+0 to +10) | Ore + Gold; +6 and above also need the Sigils of the gear set's myth | Main stat growth |
| **Reforge** | Ore | Reroll substats (lock 1 substat for extra Ore) |
| **Gear Ascension** (0★–5★) | Sacrifice copies of the same gear piece (§7.1) | Main stat growth, extra substat slot, stronger set bonus |
| **Blessings** (1 slot per unit) | Fate Threads (§7.4) | A random themed bonus, rerolled until you like it |
| **Story progress** (account) | Clearing Story acts | Unlocks every mode and feature (below) |

### 7.1 Gear (Raid-only)
- **Slots:** Head, Body, Arm. Gear **doesn't change how a unit looks**. It's stats and skills only, so sprites stay simple.
- **Source:** only Raids. Each Raid drops its own **set**. Better damage tiers drop higher rarities:
  - Bronze damage tier → Common gear
  - Silver → Rare
  - Gold → Epic
  - Divine → Legendary
- **Main stat by slot:**
  - Head: HP or CRIT%
  - Body: DEF or HP
  - Arm: ATK or SPD
- **Substats:** 1–3 random, depending on rarity.
- **Sets** (2-piece bonus is a stat, 3-piece bonus is a skill):

| Set (Raid) | Myth (for +6 Sigils) | 2-piece | 3-piece skill |
|---|---|---|---|
| **Titanbane** (Raid I, Typhon) | Greek | +12% ATK | Ultimate deals +25% damage to bosses |
| **Lion-Gate** (Raid II, Bull of Heaven) | Mesopotamian | +8% all stats | Basic attacks have a 15% chance to give 20 extra Energy |

**Designed for later Raids:**
- **Jotun-Hide** (Raid III, Jörmungandr, Chapter 6): +15% HP; once per battle, survive a lethal hit at 1 HP.
- **Sun-Barque** (a later Egyptian Raid such as Ammit): +10% lifesteal; healing received +20% and revives gain a 3-second shield.

- Some Legendary pieces also have a **gear skill** of their own, e.g. a helm whose wearer starts each battle with 30 Energy.

**Gear Ascension (stars by sacrifice):**
- New gear starts at **0★**. Each copy sacrificed adds **1 star**, up to **5★**, so it takes **5 copies** to max a piece.
- **"The same gear"** means the same set, the same slot and the same rarity (an Epic Titanbane Helm only takes Epic Titanbane Helms). Substats don't need to match.

| Star | Bonus (starting values) |
|---|---|
| 1★ | Main stat +6% |
| 2★ | Main stat +12% |
| 3★ | Main stat +18%, **plus 1 extra substat slot** (max 4 substats) |
| 4★ | Main stat +26% |
| 5★ | Main stat +35%; this piece's share of its **set bonus is 10% stronger**; "Starforged" frame |

- **Stars are separate from Enhancement.** A piece has both, shown like "Titanbane Helm ★★★ +7".
- **Sacrificed gear:**
  - **50% of the Ore** spent enhancing it comes back.
  - Locked gear can't be sacrificed.
  - Gear equipped on a unit needs an extra confirmation.
- **Salvage** (gear into Ore) still works for pieces you don't want.

### 7.2 Unlocks (systems by Summoner level, realm content by Story progress)

**Story structure:** 4 chapters at launch, each one place (§5.4). Each chapter has **10 acts**, and each act has **15 waves**, with a boss on wave 15.

**The unlock rhythm (holds for every future chapter):**

| Every chapter | Every 2nd chapter | Every 3rd chapter |
|---|---|---|
| On clear: that chapter's **Infinite** and **Legend Stages** (if it has evolution lines), and the next chapter | **While playing it:** Raid Tickets start dropping. **On clear:** the new **Raid** and its gear set | **While playing it:** that chapter's **Pet Egg** starts dropping |

Drops start **during** the chapter, so players arrive at a new Raid with Tickets saved, and pets arrive mid-chapter instead of on a chapter clear.

**Anti-overload rule:** the game introduces **at most one new system at a time**. A new system gets one short hint and a red dot, and side features are staggered mid-chapter instead of landing on a chapter clear.

**Summoner level** (owner decision 2026-12-13): the account level shown on Home ("LV", 1 to 100).
- **XP:**
  - 1 per enemy killed in a live battle, 5 per Elite, 25 per boss (Story, Legend, Infinite or Raid). Kills by the helper, pet and summoned minions count.
  - Offline time also gives XP at a slow rate: 50 waves' worth per hour of the best Infinite wave, inside the offline cap.
- **Curve, two phases** (owner 2026-12-13):
  - **Levels 1–50 are fast**, so players see steady progress. Going from L to L+1 costs **18 × L** XP, and level 50 takes 22,050 XP in total. A casual player (30 min a day) reaches 50 in about **a week**; a player on 1.5 h a day in about 3 days.
  - **Levels 50–100 are steep**, for players who have already invested. Going from L to L+1 costs **2,000 + 53 × (L − 49)²** XP. Level 50 → 51 takes 2,053 XP and level 99 → 100 takes 134,500. Level 100 takes about 2.4M XP: about **6 months** at 3 h a day, 11 months at 1.5 h, and about 2 years for a casual player.
- **Rewards:** 1,000 Gold per level and a profile frame at 25, 50, 75 and 100.
- **What it unlocks:** **systems** unlock by level. Each **chapter's own content** (its Infinite, Legend Stages, Raid, Raid Tickets and eggs) still unlocks by clearing or reaching that chapter, because it is that realm's content and materials.

**Systems by level** (`data/unlocks.json`):

| Level | Unlocks |
|---|---|
| Tutorial | Combat, Standard Temple summons (x10), Squad screen with **all 4 slots**, Equip Best, Leveling (XP Scrolls), Auto-Next and Auto-Repeat |
| 3 | x100 summon, auto-summon |
| 4 | Daily quests (rewarded-ad offers start appearing) |
| 5 | Shop and season pass, with the Newcomer's Offer |
| 6 | **Friends, support helpers, chat**, with the Google Play Games link prompt |
| 7 | Ascension · auto-ultimate · world chat posting |
| 8 | Altar of Creation (Essence crafting) |
| 9 | Skill enhancement |
| 10 | Codex and collection milestones |
| 12 | **Evolution** (needs Legend Crests, which come from Legend Stages after Chapter 1) |
| 30 | **Blessings** (§7.4). The first Fate Threads are given here |
| 40 | **Limited events** |
| 42 | **Featured Shrine** |
| 50 | Leaderboards (v1.1) |
| 50 + account 7 days old + Google linked | Marketplace (v1.2) |

**Realm content by Story progress:**

| Clear or reach… | Unlocks |
|---|---|
| **Chapter 1: Othrys** (Kronos) | **Othrys Infinite** · **Othrys Legend Stages** (Spartan Hoplite, Heracles) · Chapter 2. Introduced one after another (`design/ftue.md` §4) |
| Reach Chapter 2: Ginnungagap | **Raid Tickets** start dropping in every mode. They are stored, up to the hold cap of 10. |
| **Chapter 2: Ginnungagap** (Ymir) | **Ginnungagap Infinite** · **Ginnungagap Legend Stages** (Shieldmaiden, Valkyrie) · **Raid I: Typhon** (gear, Titanbane set, Divine Cores) · Chapter 3 |
| Reach Chapter 3: Amduat | **Amduat Egg** starts dropping. Amduat Act 1 boss guarantees the first egg, which unlocks **Pets** |
| **Chapter 3: Amduat** (Apep) | **Amduat Infinite** (adds egg milestones) · **Amduat Legend Stages** (Medjay Archer, Sphinx) · Chapter 4 |
| **Chapter 4: Apsû** (Tiamat) | **Apsû Infinite** · **Apsû Legend Stages** (Priestess of Uruk, Gilgamesh) · **Raid II: Bull of Heaven** (Lion-Gate set) |

A locked system shows "Unlocks at Lv {n}" (strings `state.locked_level`). If two systems unlock in the same level-up, they are introduced one after another (anti-overload rule).

**Feature check:**
- The first evolution step (T1 → T2) is possible after Chapter 1 and level 12.
- The final God-tier step also needs Divine Cores from Raids, so it lands after Chapter 2 and a few Raid cycles.
- Chapters 6, 12 and so on have both a Raid and an Egg. There's no collision: the egg starts dropping mid-chapter and the Raid opens on clear.

### 7.3 Ascension by sacrifice (units and pets)
Units and pets raise their **Ascension stars (0★ to 5★, max 5)** by **sacrificing copies of the same unit or pet**. Every new unit or pet starts at **0★** (owner decision 2026-12-13).

| Step | Copies sacrificed | Total bonus stats | Extra |
|---|---|---|---|
| 0★ → 1★ | 1 | +5% | — |
| 1★ → 2★ | 1 | +10% | — |
| 2★ → 3★ | 1 | +20% | Passive upgraded (units); evolution requirement met |
| 3★ → 4★ | 1 | +35% | — |
| 4★ → 5★ | 1 | +50% | Passive upgraded again; 5★ frame effect |

A unit or pet needs **5 copies in total** (1 per star) to go from 0★ to 5★, the same as gear. Starting values, tuned in `design/economy.md`.

**Rules:**
- **Same unit only.** An **evolution line counts as one unit**: a spare Spartan Hoplite can be fed to a Spartan Champion. Pets must match exactly.
- **What happens to the copy:**
  - The copy is consumed.
  - Its **gear and pet equipment return to inventory**.
  - Its level, stars and skill levels are lost.
  - The screen shows exactly what will be consumed.
- **Protection:**
  - **Locked** units and pets can't be sacrificed.
  - Sacrificing a **shiny** needs a second confirmation.
  - A unit currently set as your **Support** can't be sacrificed.
- **No other route:** Gold and materials can't replace copies. Copies come from summons, Altar crafting (for Gods and Primordials), eggs (for pets), and limited events or season reruns for those units.
- **Copies beyond 5★:** see §9.9 (release for Essence; pets can be sold or salvaged, §5.7).

### 7.4 Blessings (unit traits)
Every unit has **one Blessing slot**. A Blessing is a random themed bonus from the gods. Players **roll** it with **Fate Threads** (named after the Fates, who spin every mortal's thread) and **reroll** until they like the result.

- **Unlocks** at Summoner level 30 (§7.2).
- **Every Blessing gives several bonuses** (2 at Common, up to 3 effects at the top) built around **a playstyle**. Each Blessing carries **one or two role tags**, so players plan which Blessing belongs on which unit.
- **Role tags:**
  - ⚔️ **Striker** (single-target damage)
  - 🔮 **Mystic** (ultimates, area damage, debuffs)
  - 🛡️ **Guardian** (tank)
  - ✚ **Support** (healing, shields, team buffs)
  - 💨 **Tempo** (speed and Energy; fits any role)
- **Hybrid Blessings** carry **two tags** and mix both playstyles' bonuses (e.g. ⚔️🛡️ Warlord: ATK *and* HP). Each part is smaller than a single-tag Blessing's, but together they suit units that do two jobs.
- **Hybrid units:** a unit can have a **primary and a secondary role** (two role icons). Launch units are single-role unless the combat and balance spec makes some hybrids; candidates are Heracles ⚔️🛡️, Valkyrie ✚⚔️, Marduk 🛡️✚ and Enkidu 🛡️⚔️. Future units can launch as hybrids.
- **Not every role has a Blessing at every rarity.** The pool is uneven on purpose, so some roles have a Mythic to chase and others shine at Legendary.
- **Attunement:**
  - A Blessing whose tag matches one of the unit's roles gets **all its numbers 20% stronger**, and the slot glows.
  - A **hybrid Blessing on a hybrid unit with both matching roles** gets **+30%** instead.
  - Tempo never attunes, but fits any unit.
- **Rolling:**
  - **Normal roll** (1 Fate Thread): random rarity, then a random Blessing from that rarity.
  - **Focused roll** (3 Fate Threads): you **pick a tag**, and the roll only lands on Blessings carrying that tag, hybrids included. Rarities with no Blessing for that tag are skipped, and the odds are recalculated and shown for each tag.
  - Each roll **replaces** the current Blessing. **No pity**, in line with the God-only pity rule.
  - All odds are shown on the Blessing screen. Within a rarity, every Blessing has an equal share.
- **The 15 launch Blessings** (starting values, before Attunement; Mythic reaches +50%):

| Rarity (odds) | Blessing | Tags | Bonuses |
|---|---|---|---|
| **Common** (50%) | **Fierce** | ⚔️ | +6% ATK, +3% CRIT% |
| | **Arcane** | 🔮 | +5% ATK, +5% Energy gain |
| | **Sturdy** | 🛡️ | +6% HP, +4% DEF |
| | **Gentle** | ✚ | +6% healing, +4% HP |
| **Rare** (30%) | **Hawk-Eyed** | ⚔️ | +8% ATK, +6% CRIT%, +10% CRIT DMG |
| | **Battle-Hardened** | 🛡️ | +10% HP, +8% DEF |
| | **Zealous** | 💨 | +8% SPD, +10% Energy gain |
| | **Warden** | 🛡️✚ | +8% DEF, +10% shields given and received |
| **Epic** (15%) | **Bloodthirsty** | ⚔️ | +15% ATK, +10% CRIT DMG, 5% lifesteal |
| | **Battle-Priest** | ✚⚔️ | +12% ATK, +12% healing, basic attacks heal the lowest-HP ally for 2% |
| | **Storm-Sage** | 🔮💨 | ultimate +12% damage, +8% SPD, +10% Energy gain |
| **Legendary** (4.5%) | **Aegis-Born** | 🛡️ | +30% HP, +15% DEF, taunts and shields +15% |
| | **Oracle's Sight** | 🔮 | starts each battle with 50 Energy, +20% Energy gain, ultimate +20% damage |
| **Mythic** (0.5%) | **Chosen of the Fates** | ⚔️ | **+50% ATK**, +30% CRIT DMG, ultimate +25% damage |
| | **Voice of the Gods** | ✚ | **+50% healing and shields**, +25% Energy gain, squad +10% all stats while this unit lives |

**Coverage:**
- Only **2 Mythics** at launch, for damage (⚔️) and support (✚).
- Guardian (🛡️) and Mystic (🔮) top out at Legendary. Tempo (💨) tops out at the hybrid Epic Storm-Sage.
- There are 3 hybrid Blessings: Warden, Battle-Priest and Storm-Sage.
- Later updates add Mythics for the other roles (designed and parked: **Undying** 🛡️, **Heart of the Titan** ⚔️🛡️) and new hybrids (parked: **Warlord** ⚔️🛡️, **Brawler** ⚔️🛡️).

- **Example strategies:**
  - Aegis-Born on a Guardian holds the front row through boss waves.
  - Battle-Priest on a ✚⚔️ hybrid like Valkyrie gets the +30% hybrid Attunement.
  - Voice of the Gods on Priestess of Uruk boosts the whole squad.
  - Oracle's Sight on Zeus opens every battle with an ultimate.
- **Element-hunter Blessings** (such as +20% damage against Abyss) are an option for later updates.
- **Fate Threads are earned only, never sold, and only from these sources:**
  - First-time rewards: first clears of Story acts and Legend Stages, and first-time Infinite milestones.
  - Raid damage tiers.
  - Limited events.
  - Daily login, daily and weekly quests, achievements, collection milestones and the free pass track.
  - **Not** from repeat farming (replays, repeat Infinite waves) and **not** from offline rewards.
  - **Never** on the paid pass track or in any paid bundle. A random reroll bought with money would count as a paid loot box.
- **A Blessing stays with its unit** through leveling, Evolution and Ascension. In a Shiny Transfer, the target keeps its own Blessing.
- **Sacrificed copies lose their Blessing.** The confirmation warns if the copy has an Epic or better Blessing.
- **Lock Blessing** protects a unit's Blessing from accidental rerolls.
- **Blessings count toward Power** and Recommended Power. Equip Best doesn't touch them.
- Pets don't get Blessings.
- The full list (about 20 Blessings) and exact numbers go in the combat and balance spec.

---

## 8. Currencies

| Currency | Earned how | Spent on | Ever sold? |
|---|---|---|---|
| **Offerings** | Gameplay, quests, login, rewarded ads, free pass track; **Marketplace sales (v1.2)**; **Offerings packs in the shop** | Summons; **Marketplace purchases (v1.2)** | **Yes, from launch (owner decision 2026-12-13):** 4 cash packs, $0.99–$19.99, no purchase limit; bought Offerings don't count toward the daily farming cap (§10). Also the paid pass's 3x speed and, from v1.2, Marketplace sales |
| **Gold** | Waves, offline rewards | Leveling | No |
| **Ore** | Waves, bosses, Raids | Gear enhancement, reforge | No |
| **XP Scrolls** | Waves, quests | Leveling | No |
| **Divine Essence** | Every summon | Crafting units | No |
| **Myth and evolution materials** (Myth Sigils, Myth Relics, Legend Crests, Eternal Dust, Divine Cores, Event Relics) | Story acts, Infinite, Legend Stages, Raids, limited events | Evolution, skill enhancement, gear enhancement | No |
| **Gear** (Head, Body, Arm) | Raids only | Equipping | No |
| **Pet Eggs** (one type every 3rd chapter) | Enemies in that chapter (from reaching it), its Infinite milestones, Raids (§5.7) | Hatching pets | No |
| **Beast Spirit** | Pet salvage, Infinite | Pet leveling | No |
| **Raid Tickets** | Rare drop from **any enemy killed** in Story, Infinite or Legend Stages, from reaching Chapter 2 (§9.4) | Raid attempts (any unlocked Raid) | No |
| **Fate Threads** | First-time rewards, Raids, events, login, quests, achievements, collection milestones, free pass track (§7.4) | Rolling Blessings | **Never** (a paid random reroll would be a loot box) |
| **Event Points** | Limited event stages and milestones | Event rewards and limited units | No |
| **Ichor** (premium) | Real money; small amounts from achievements | Skins, frames, effects, convenience | Yes |

**Firewall rules.** Paid paths that exist by owner decision: **Offerings packs** (direct cash, §10), the pass shiny, 3x speed, the Newcomer's Offer and, from v1.2, Marketplace sales of paid items. Everything else stays earned-only:
- Ichor can never buy Offerings (they are sold only as cash packs), summon tickets, unit copies, Essence, evolution materials, Raid Tickets, Event Points, limited units, gear, Pet Eggs, Beast Spirit, Fate Threads or power.
- No paid bundle contains any of those items, except Offerings in the Offerings packs. **One other owner-approved exception:** the Newcomer's Offer (§10) contains one God of the player's choice (a fixed pick, not random) plus XP Scrolls, Gold and Ore. It never contains Offerings, Fate Threads, Essence, eggs or any random reward.
- The **paid pass track** has cosmetics, Ichor and the **shiny season unit** (a deliberate paid power item, §5.6). It never contains Offerings, summon tickets, unit copies, Essence, Pet Eggs or materials. Those stay on the free track.
- The **Ad-Free pass** auto-claims rewarded-ad rewards **except** the 2x Offerings boost placements. Those still need a watched ad, or players just skip them.
- Every future feature gets checked against these rules before it ships.
- **Marketplace (v1.2, §9.11):** the one deliberate break in the wall. Paid-track items (season skin, frame, effects, shiny season unit) can be sold to other players for Offerings, so real money can reach Offerings through another player. The owner accepted this with loot-box compliance (§14). Ichor, Offerings, Fate Threads and everything else bought with money stays bound.

---

## 9. Game modes

Infinite and Legend Stages unlock **per chapter**. Raids unlock **every 2nd chapter** (§7.2).

| Mode | Unlock | Hook test | Launch | Main rewards |
|---|---|---|---|---|
| **Story** | Start | Chapter 1: Othrys (10 acts) | 4 chapters × 10 acts × 15 waves | Gold, XP Scrolls, Ore, **Myth Sigils**, first-clear Offerings |
| **Infinite** (one per chapter) | Clear that chapter | Othrys | All 4 | Gold, Ore, **Myth Sigils**, **Myth Relics**, **Eternal Dust**, Offerings; Pet Eggs from the egg's own chapter |
| **Legend Stages** (one set per chapter, covering its evolution lines) | Clear that chapter | Othrys lines | All 8 lines | **Legend Crests**, Ore |
| **Raids** (one per 2 chapters) | Clear chapters 2, 4, … | — | Raid I (Typhon), Raid II (Bull of Heaven) | **Gear** (Head, Body, Arm), **Divine Cores**, **Myth Relics**, Ore, Offerings; Pet Eggs once pets unlock |
| **Limited events** | Summoner level 40 | — | From v1.1 (first event about 4 weeks after launch) | **Limited units**, **Event Relics**, cosmetics, some other materials |
| **Leaderboards** | Clear Chapter 4 | — | v1.1 | Weekly ranking per chapter Infinite (cosmetic rewards only) |
| **Friends, support helpers, chat** | Summoner level 6 | — | ✓ | Friendship Points, helper ally (§9.6) |
| **PvP Arena** (async) | — | — | v1.2+ | Ranked ladder, cosmetic rewards (§9.6) |
| **Guilds** | — | — | Later, maybe never | Only if retention justifies the server and moderation cost |

### 9.1 Story
- **4 chapters at launch**, each one place within one myth (Myth · Part · Place): Greek I · Othrys, Throne of the Titans; Norse I · Ginnungagap, the Yawning Frost; Egyptian I · Amduat, Gates of the Night; Mesopotamian I · Apsû, the Deep Before Creation (§5.4).
- **10 acts** per chapter, **15 waves** per act, boss on wave 15. Act 5 and Act 10 have major bosses; the others have Elites.
- One act takes about 3–4 minutes at 1x, which fits a single session.
- **Fail state:** when the squad is wiped, the player is offered **one revive per act**:
  - All units return at 50% HP and 50% Energy, and the wave continues.
  - The revive costs a rewarded ad. That's a non-Offering placement, so the Ad-Free pass revives instantly.
  - If no ad is available (no fill or offline), the revive is free. Players are never punished for ad failures.
  - If the player declines, or is wiped again, the act restarts from wave 1. Rewards from cleared waves are kept.
- **Revives in other modes:** Legend Stages and Infinite runs get the same 1 revive. Raids have no revives, since the timer is the challenge.
- **Replay:** cleared acts can be replayed to farm that myth's Sigils, with 3 boosted (2x) replays per day.
- **Cutscenes are pixel-comic panels:**
  - **Chapter intros only** (owner decision 2026-12-13): 5 panels when a chapter is first entered. No outro or boss-intro panels, so auto-repeat and Auto-Next never run into a cutscene at a chapter's end and start.
  - Boss entrances and chapter endings are text-only beats: a speech bubble over the boss sprite, and a Pythia line on the first-clear Victory popup (`design/strings.md` §10).
  - A panel set plays **once**, on first entry. It never plays during Auto-Next or auto-repeat, and can be rewatched from the Codex.
  - At launch that's 5 × 4 chapters = 20 panels, plus 3 prologue panels in the tutorial and the 3-panel first-event vignette = **26 panels**. The 3 prologue panels and Pythia are made (2026-12-13); the 23 chapter and event panels wait for the January credit refill.
  - Each limited event adds a 3-panel vignette.
  - Panels are tappable to advance, have a skip button, and can be rewatched from the Codex.
  - Panels are landscape 16:9 and fill the screen. For TikTok and Shorts they are posted letterboxed or as a slow pan across the panel.
- Lore and dialogue text lives in `design/strings.md`.

### 9.1a Auto-play: Auto-Next and Auto-Repeat
Two toggles on the battle screen, each on or off independently. They're saved between sessions and unlock at the end of the tutorial. There's no instant "sweep": battles always play out, so every replay is visible on screen.

| Auto-Next | Auto-Repeat | After an act is cleared… |
|---|---|---|
| Off | Off | Show the result screen and wait for the player |
| **On** | Off | Start the **next uncleared act**, continuing into the next chapter's Act 1 if it's unlocked. **When a wipe ends the run:** stop and show the result |
| Off | **On** | **Replay the same act** on loop (farming) |
| **On** | **On** | **Auto-Next has priority:** keep advancing. **When a wipe ends the run:** fall back to Auto-Repeat on the **highest cleared act** and keep farming until the player changes something |

**Rules:**
- **Revives in auto-play:**
  - If the Ad-Free pass is owned, or no ad is available, the revive happens automatically.
  - Otherwise the revive prompt waits 10 seconds. If it isn't accepted, it's skipped and the rules above apply.
- **Per mode:**
  - **Story:** both toggles.
  - **Legend Stages:** Auto-Repeat only, which stops when that line's daily attempts run out.
  - **Infinite:** Auto-Repeat starts a new run from wave 1 after a wipe.
  - **Raids:** no auto-play, since Tickets are precious.
- **The app must be open.** Auto-play runs only while the app is open. Offline progress is handled by offline rewards (§9).
- **Inventory full** (e.g. gear): auto-play continues, and overflow goes to the Mail inbox (§9.7).

### 9.2 Legend Stages
- Each evolution line has a set of **5 challenge stages** that retell its myth. **Each stage is 10 waves** (about 4 minutes), with an Elite boss on wave 10 (owner decision 2026-12-13). Examples:
  - Heracles: **Nemea, Trials of the Lion**, five of the Labors (Nemean Lion, Hydra, …)
  - Valkyrie: **Vígríðr, Choosers of the Slain**
  - Spartan Hoplite: **Thermopylae, the Hot Gates**
  - The full list of trial names is in §5.4.
- They're harder than Story stages and often have a rule twist, such as "Guardians only" or "no healing". They drop that line's **Legend Crests**.
- **Daily limit:** 5 attempts per line, plus 1 bonus attempt from a rewarded ad. That ad is a non-Offering placement, so the Ad-Free pass can claim it.
- You don't need to own the unit to play its Legend Stages. Crests are stored until you do.

### 9.3 Infinite (one per chapter)
- Endless waves of that chapter's enemies, scaling in difficulty, with a boss every 10 waves. Each chapter's Infinite tracks its own best wave, shown on your profile.
- Every 10 waves is a milestone that pays **Eternal Dust** and that myth's **Relics**. First-time milestones pay more.
- Regular waves drop that myth's **Sigils**, Gold and Ore.
- **Idle and offline rewards** are based on your best wave in each unlocked Infinite.

### 9.4 Raids (one per 2 chapters)
- **Launch Raids:**
  - **Raid I · Etna, Typhon's Prison** (Typhon, ⚡ Storm). Unlocks on clearing Chapter 2. Summons storms. Drops Greek and Norse Relics and the Titanbane set.
  - **Raid II · Uruk, the Bull's Rampage** (the Bull of Heaven, ☀️ Divine). Unlocks on clearing Chapter 4. Charges, knocking back the front row and exposing the back row. Drops Egyptian and Mesopotamian Relics and the Lion-Gate set.
- **Planned:**
  - **Raid III · Hymir's Sea, Where the Serpent Bit** (Jörmungandr, 🌊 Tide, Chapter 6). Poison ramps up over time; Jotun-Hide set.
  - **The Hall of Two Truths, the Weighing of Hearts** (Ammit, 🌑 Abyss). Devours a random unit's buffs; Sun-Barque set.
- Each Raid is a giant boss with huge HP and needs its own counter-squad.
- The run lasts 90 seconds, and rewards depend on damage dealt (Bronze, Silver, Gold, Divine tiers).
- **The only source of gear** (each Raid has its own set) and the main source of **Divine Cores**.
- **All unlocked Raids are always open.** Each attempt costs 1 **Raid Ticket**, usable on any Raid. Tickets are never sold.
- **How you get Raid Tickets:** every enemy killed in Story, Infinite or Legend Stages has a small drop chance. Starting values, to be tuned in `design/economy.md`:
  - Regular enemy: 0.5%
  - Elite: 3%
  - Boss: 10%
  - That's roughly 1 ticket per 3 acts of play.
  - Tickets start dropping when the player **reaches Chapter 2**, the first chapter with a Raid, from kills in any mode. Players arrive at Raid I with Tickets already saved, up to the hold cap of 10.
- **Anti-farm guards:**
  - At most 6 ticket drops per day.
  - You can hold at most 10 tickets.
  - Offline/idle rewards never give tickets.
  - The daily counter is shown in the Raid screen ("Tickets found today: 2/6").
- Solo at launch. Co-op raids are a possible later feature.

### 9.5 Limited events and limited units
- An event runs for 2–3 weeks and has its own stages, a story vignette and a milestone track.
- **Limited units are earned, never summoned or bought.** Players get them from the event's milestone track and Event Point shop. An engaged free player must be able to earn the event's featured unit within the event window.
- **Event Relics** from the event evolve limited units. Some limited units have their own evolution line.
- **Not missing out for good:** every limited event re-runs (as an "Echo") within 6–12 months, so players who missed a unit can still earn it and keep evolving it later. Leftover Event Relics carry over.
- Events also drop small amounts of Sigils, Crests, Dust and Cores, so they help regular evolutions too.
- Example first event: **"Trials of Olympus"**, with limited unit **Perseus** (Demigod, Striker) who evolves into **Perseus, Gorgon-Slayer** (God tier).

### 9.6 Social: friends, support helpers and chat
The single-player game always works offline. **Social features need a connection** and unlock at Summoner level 6.

**Friends**
- Add friends by friend code, from a "Recommended players" list (similar progress, recently active), or from players you've borrowed a helper from.
- Up to 50 friends. Remove or block at any time.
- A profile shows the player's name, avatar frame, Support unit, best Infinite waves, collection count and Story progress.

**Support helper (5th slot)**
- Each player sets one unit as their **Support**. The server stores a **snapshot** of it (stats, gear, skills), refreshed whenever the owner changes it. The owner doesn't need to be online.
- Before a **Story act, Legend Stage or Raid**, the player may pick one helper. It fights as a **5th AI-controlled ally** in a center "Ally" slot and casts its ultimate automatically.
- **Not allowed in Infinite**, to keep best waves and leaderboards fair.
- Helpers **don't count toward pantheon or role synergies**, which prevents synergy abuse.
- **Limits:**
  - Each friend's helper can be used once per day.
  - **Non-friend helpers** (from the recommended list) are always available too, so players without friends aren't left out. Their power is capped at the borrower's level + 10.
- **Friendship Points:** both the borrower and the lender earn them (lender +10 per borrow, capped at 300 per day). The Friendship shop sells Gold, XP Scrolls, Ore and **1 Raid Ticket per week**. Friendship Points are never sold.

**Chat: friend DMs and world chat**
- **Friend DMs:** text and emotes between accepted friends.
- **World chat:** one channel per language (English at launch, more as languages are added), with a 1 message per 5 seconds rate limit. New accounts can read world chat but post only from Summoner level 7. That cuts spam bots.
- **Safety (required by Google Play's user-generated content policy):**
  - Server-side profanity and slur filter.
  - Links and phone numbers blocked.
  - **Report** and **block** on every message and profile.
  - **Mute** list.
  - Automatic temporary mute after a set number of reports, with a review queue for the developer.
  - Escalating bans.
  - Chat is **off for players under 13** (from the age screen) and can be turned off by anyone in Settings.
- **Not at launch:** guilds, voice, images in chat.

### 9.7 Account, notifications and language
- **Sign-in:**
  - Players start instantly as a **guest**.
  - They're prompted to **link Google Play Games** on reaching Summoner level 6 (when social unlocks), and again before first using friends or chat. Linking protects progress and enables cloud save.
  - Guests can't use social features.
- **Push notifications** (Firebase Cloud Messaging). Android 13+ needs permission: we ask after the first offline-chest claim, with a short explanation, never at first launch. Each category can be toggled in Settings:

| Category | Triggers | Limits |
|---|---|---|
| Offline chest | Idle reward cap reached | Max 1/day |
| Events and Raids | Event starts, event ends in 24h, Raid Tickets at cap | Max 1/day |
| Social | Friend request, new DM, your helper was borrowed (daily digest) | DMs real-time; borrow digest 1/day |
| Daily reminder | Daily quests reset, login reward waiting | Max 1/day; skipped if already played today |

  - Quiet hours from 22:00 to 08:00 local time. No more than 3 non-DM notifications a day in total.
- **Mail inbox:** system messages, compensation, event rewards and inventory overflow. Items expire after 30 days, with a warning.
- **Language:** English only at launch. All text lives in localization files (no hard-coded strings), so more languages can be added later based on where players come from.

### 9.8 Daily login and content cadence
- **Daily login: a 7-day loop.**
  - Day 1: Gold. Day 2: XP Scrolls. Day 3: 5,000 Offerings. Day 4: Ore. Day 5: Eternal Dust. Day 6: 1 Raid Ticket. **Day 7: 30,000 Offerings.** (Amounts: `design/economy.md` §11.2.)
  - Missing a day **pauses** the loop; it never resets.
- **New content cadence: big chapter updates.**
  - About every 3 months, a **chapter update** adds a new Story chapter. It is either a new myth's Part I (e.g. Celtic I) or a returning myth's next part (e.g. Norse II · Muspelheim, the Ember Realm, §5.4).
  - Each chapter update brings 4–5 new summonable units, about 2 evolution lines, an Infinite, Legend Stages and comic panels.
  - Every 2nd chapter also brings a Raid with a new gear set, and every 3rd chapter a new Pet Egg (§7.2).
  - **Between chapter updates:**
    - The Featured Shrine keeps rotating every 2 weeks through existing units.
    - Limited events (one about every 4–6 weeks) bring the limited units.
  - No steady drip of new **summonable** units between chapter updates.
  - **Exceptions:** limited event units and one **season unit per 6-week pass**. Neither enters the summon pool.

### 9.9 Smaller systems (approved)
- **Squad presets:** 3 saved squads, plus each mode remembers its last-used squad.
- **Copies beyond 5★:** extra copies of a fully Ascended unit can be **released** for Divine Essence at the same values as a summon (Mortal 1, Hero 2, Demigod 20, God 200, Primordial 2,000). Auto-release settings are in §6.4 (Mortal to God; shinies only with Include shinies on; Primordials, first copies, locked and paid-origin copies never).
- **Gear inventory:**
  - 200 slots.
  - **Lock** favorite pieces.
  - **Salvage** unwanted gear into Ore (more Ore for higher rarities).
  - Gear can be unequipped and swapped between units for free.
- **Unit storage:** unlimited. It's a collection game, so nobody has to delete units.
- **Daily quests (5), weekly quests (5) and achievements:**
  - They reward Offerings, materials and pass XP.
  - **No quest ever requires watching an ad or spending money.**
  - Achievements also give titles and small amounts of Ichor.
- **Pilgrimage pass (season):**
  - 6 weeks, 50 tiers. Pass XP comes from daily and weekly quests and from play.
  - **Free track:** Offerings and materials, with the **season unit** at tier 50.
  - **Paid track ($4.99):** **3x battle speed** for the whole season, a season skin, a frame, effects and Ichor, with the **shiny version of the season unit** at tier 50.
  - **Season 1 unit: the Völva, Seeress of Hel** (Norse, T3 Demigod, Support, Abyss): marks the strongest enemy, gives the squad Energy and strips enemy defence (`design/combat-balance.md` §9.6). Owner-approved 2026-12-13.
  - **Season units** are new units made for each pass, themed on the pantheons already in the game. They're **season-exclusive**: not in the summon pool and not craftable.
  - Each season can return in a "Pilgrimage Rerun" later, with the same free and paid structure.
  - Because they're not in the summon pool, the free shiny roll can't give a season unit. Its shiny comes only from the paid track.
- **Skins:**
  - 4 at launch (one God per pantheon), plus one per pass season:

    | Skin | God | Look | Effect colour |
    |---|---|---|---|
    | **Storm Tyrant Zeus** | Zeus (Greek) | Black storm-cloud armour, crown of violet lightning | Violet lightning |
    | **Ragnarök Thor** | Thor (Norse) | Dark iron armour with molten runes, wolf-pelt cloak, cracked hammer | Red-orange lightning |
    | **Sun-Forged Ra** | Ra (Egyptian) | Black obsidian armour with molten cracks, ring of forge fire | Molten orange |
    | **Queen of Heaven Ishtar** | Ishtar (Mesopotamian) | Lapis-blue star gown, gold star crown, armoured lion | Lapis blue and gold |
    | **Rune-Bound Loki** | Loki (Norse), Season 1 paid pass | Bound in glowing violet rune chains, rune-ring halo | Violet |

  - A skin changes the battle sprite, the 256 px showcase, and the colour of the god's ultimate, basic attack and passive effects (`art/vfx-list.md` §6b). **No stats.** Shiny still applies on top (sparkles and the shiny colour swap of the skin sprite).
- **Profile:** avatar (any owned unit), frame, title from achievements, Support unit and best Infinite waves.
- **Codex:**
  - Unit lore, an enemy bestiary (entries unlock on first encounter) and comic rewatch.
  - Evolved forms not yet reached show as silhouettes.
- **Daily reset:** 00:00 UTC for everyone, shown as a local-time countdown. One global reset keeps events, chat and leaderboards in sync.
- **Clock-cheat protection:**
  - When online, daily resets and event timers use server time.
  - Offline rewards are capped and checked against the last server timestamp on reconnect. Rewards from a moved-forward device clock are discarded.
- **Account deletion in the app** (Settings → Delete account), plus a web deletion page. **Google Play requires both** for apps with accounts.
- **Support:** a "Contact us" form in Settings that sends the player ID and device info, plus an FAQ link. The player ID is shown in Settings.
- **Performance settings:** a battery-saver mode (30 fps, fewer effects) and a toggle for damage numbers.
- **Tutorial:** the first 3 minutes are guided and unskippable. After that, each new feature gets a short one-time hint when it unlocks.
- **Collection milestones:**
  - Owning more **unique units** pays one-time rewards at 5, 10, 15, 20, 25 and 30 units, plus "all units of one myth" and "all units".
  - Rewards are Offerings, Essence, materials, frames and titles.
  - Evolved forms, limited units, season units and pets count as separate entries, so the targets grow with each chapter update.
  - The Codex shows progress to the next milestone. Starting values are tuned in `design/economy.md`.
- **Invite a friend:**
  - Every account has a referral code (Social screen), shareable as a link.
  - A new player can enter one code within their **first 7 days**.
  - Both players get **30,000 Offerings** when the new player **clears Chapter 1** (`design/economy.md` §11.5), which makes fake accounts expensive to farm.
  - The inviter also earns milestone rewards for 1, 3, 5 and 10 successful invites: Offerings, a frame and a title.
  - **Anti-fraud:** both accounts must be linked to Google; one code per device; no self-invites; at most 10 rewarded invites per account.
  - Rewards are earned, never bought.
- **Accessibility (default, cheap to build):**
  - Element icons use distinct **shapes**, not just colors.
  - Recommended Power uses an icon as well as a color.
  - Text-size setting.
  - **Reduce flashing** option that softens the ultimate's full-screen flash, for players sensitive to flashing light.
- **Power score:** every unit, pet and squad shows one **Power** number that sums up its stats, gear, Ascension and skills. The formula is defined in the combat and balance spec.
- **Recommended Power:**
  - Every Story act, Legend Stage, Infinite milestone and Raid damage tier shows a Recommended Power.
  - It's color-coded against your squad: **green** at or above, **yellow** at 80–99%, **red** below 80%.
  - Red adds a tip: "Level up, Ascend, gear up or Evolve", with a shortcut to the weakest unit.
  - It **never blocks** entry.
- **Equip Best (highest stats):**
  - **Squad screen:**
    - Fills the 4 slots with your **highest-Power units** and the pet slot with your highest-Power pet.
    - Then equips the best gear on each squad unit, front row first.
    - It goes by stats only, ignoring elements and synergies. The player can adjust afterwards.
  - **Unit detail:** equips the Head, Body and Arm pieces that give **that unit the highest Power**.
  - **Rules for both:**
    - Gear can come from inventory or from units **not** in the current squad. Equip Best never strips gear from another unit in the current squad.
    - A before/after Power preview is shown, and one tap confirms.

**Offline rewards:** Gold, Ore, XP Scrolls and a trickle of Offerings and Eternal Dust, based on your best Infinite waves and Story progress. Capped at 8 hours, rising by 1 hour per chapter cleared (12 hours maximum). Raising the cap is never sold.

### 9.10 PvP Arena (planned for v1.2+, not at launch)
Asynchronous fights against saved snapshots of other players' squads, a ranked ladder with weekly seasons, and cosmetic-only rewards. It reuses the same snapshot system as support helpers.

### 9.11 Marketplace (opens in v1.2; its foundations ship at launch)
Players sell selected items to each other for **Offerings**. Decided by the owner on 2026-12-13.

- **Why v1.2:**
  - Fees and price bands are set from soft-launch data on Offering income and item supply.
  - The **server-owned economy it depends on ships at launch** (§13): server-rolled summons, server-held currencies and inventory, reward validation, and a `tradable` flag on every item. That way, opening the market is a feature switch, not a save migration.
- **What can be sold:**

  | Item | Rule |
  |---|---|
  | **Shiny God and Primordial units, and shiny evolved forms** | The only units on the market. **Evolved forms** (e.g. Spartan Champion, Heracles Ascended, Valkyrie Queen) are listed as their own item, at a higher price than their base form, and **keep their evolved form** (owner decision 2026-12-13). A built unit can be listed, but listing **resets it**: level 1, 0★, skill levels 1, Blessings cleared; the form is kept. Its gear returns to the seller's inventory. **Nothing else is refunded**: a red warning lists what will be lost and asks for a second tap. Buyers often use **Shiny Transfer** (same unit only) to move the shine onto their own built copy. |
  | **Limited event gear and Raid gear** | Unequipped pieces only. Enhancement level and Gear Ascension stars are kept. |
  | **Evolution materials** | Legend Crests and Divine Cores, in stacks. |
  | **Paid-track pass items** | The season skin, frame, effects and the shiny season unit (it resets like other units). Owner-accepted paid path, see Compliance below. |

- **Never sellable:**
  - Offerings, Ichor, Fate Threads (Blessing rerolls), Essence, Gold, Ore, XP Scrolls, Raid Tickets, Event Points.
  - Non-shiny units, and shiny base forms below God (shiny evolved forms and the shiny season unit can be sold).
  - Pets and Pet Eggs, Myth Sigils and Relics, Eternal Dust, Event Relics.
  - Everything from the Newcomer's Offer and the Ichor shop, the 4 launch skins, and starter or tutorial rewards.
- **How a sale works:**
  1. The seller picks an item and a price in Offerings.
  2. **Pricing (owner decision 2026-12-13):** for an item's **first 7 days on the market, players set any price** (open pricing, within a global floor of 1,000 and ceiling of 1 billion Offerings). After that, and once it has 20 sales, listings must sit **within ±20% of that item's average sale price** (trimmed mean of the last 7 days, recalculated daily; tunable to ±10%).
  3. The listing costs a **listing fee**, which is not refunded: **5%**, or **3%** while the Pilgrimage Pass is active.
  4. The listing runs **48 hours**. Unsold items return by mail.
  5. A buyer pays the full price. The server moves the item and the Offerings in one transaction.
  6. The seller receives the price minus a **sales tax** by mail: **30%**, or **20%** while the pass is active. The tax removes Offerings from the game.
- **Limits:**
  - **1 active listing** per player, or **10 while the Pilgrimage Pass is active**; 20 purchases per day for everyone. If the pass ends with more than 1 listing up, those listings keep running until they sell or expire; no new one can be added until the player is back under the cap.
  - A bought item **can't be relisted for 7 days**.
  - **No direct player-to-player gifts or trades.** Every transfer goes through listings and is logged.
- **Who can trade:**
  - Google Play Games linked.
  - Account at least 7 days old.
  - Chapter 2 cleared.
  - Age screen 18+ where a country requires it (see Compliance).
- **Screens** (UI spec §6.18):
  - Browse: tabs Units, Gear, Materials, Cosmetics, with filters (myth, tier, element, role, gear set, slot) and sort by price or newest.
  - Item detail: stats, price-history sparkline, Buy.
  - Sell: pick from tradable inventory, price field with the band shown, fee and tax preview, the reset warning for units.
  - My listings and history.
  - It opens from the Home menu. Unlocking it gets a Pythia hint.
- **Anti-abuse:**
  - Price bands, the relist hold and the daily caps.
  - Server-side checks on reward rates, so farmed Offerings can't exceed the earning caps.
  - Flags for accounts that only buy from one seller.
  - The terms ban selling items, accounts or Offerings for real money, and enforce it with bans.
- **Compliance** (owner accepted the paid-track rule):
  - **The issue:** Offerings are sold directly (§10), so summons are effectively paid random items; selling paid items for Offerings adds a second path.
  - **Plan from v1.2:**
    - A **region switch** keeps paid-track items bound in the Netherlands and for under-18s in Brazil. The game isn't released in Belgium.
    - Store labels for random items ("In-game purchases (includes random items)").
    - The age rating is re-answered.
    - The store listing claim "Every god can be earned through play" stays true; the line about the Marketplace is added to the disclosure.
  - **If the pre-launch legal review (§14) says the switch isn't enough, the market doesn't open in those countries.**
- **Monitoring:**
  - Daily Offering supply and burn.
  - Median prices per item.
  - Share of sales that are paid-origin.
  - Accounts flagged for trading with each other.
  - Tuning knobs: fee, tax, band width, relist hold.


---

## 10. Monetization

**Principle:** pay for style, comfort and supporting the game. **Never for summons.** The only paid power is the season-pass shiny. Its normal version is on the free track, and shiny transfer is same-unit only, so the paid advantage stays confined to that one unit.

| Product | Price (USD, regionalized) | Contents |
|---|---|---|
| **Rewarded ads** | free | Opt-in only, ~15 placements/day: 2x offline loot, extra chest, revive (1 per act/run), Legend Stage bonus attempt, **2x Offerings for 30 minutes** (3/day), Ore boost |
| **Ad-Free Pass** | $4.99 one-time | Auto-claims all non-Offering ad rewards |
| **Pilgrimage Pass** (season, 6 weeks) | $4.99 | Paid track: **3x battle speed**, **Summon Skip** and **Marketplace perks** (10 listings instead of 1, 3% fee and 20% tax instead of 5% and 30%; from v1.2) while active, **shiny season unit** (tier 50), 1 exclusive skin, frame, effects, Ichor. The free track has the normal season unit. |
| **Skins** | $1.99–$4.99 (or Ichor) | Alternate god looks, e.g. "Sun-Forged Ra" |
| **Newcomer's Offer** | $1.99, once per account | **$1.99, once per account:** a **God of the player's choice** (pick 1 of the 8 launch Gods; a God already owned counts as a copy for Ascension; never shiny), 500 XP Scrolls, 300,000 Gold, 3,000 Ore, **3 days of 3x battle speed** and the "Laurel of the Summoner" avatar frame. No Offerings, Fate Threads or other random-reward items, so summons and Blessing rolls stay earned-only and no loot-box rules apply (owner decision 2026-12-12; amounts are starting values). Visible from Othrys Act 3 (day 1) with a real 72-hour countdown; never returns |
| **Supporter pack** | $2.99 | Founder frame, cosmetic title, Ichor |
| **Ichor packs** | $0.99–$19.99 | For the cosmetic shop |
| **Offerings packs** (owner decision 2026-12-13) | $0.99 → 20,000 · $4.99 → 110,000 · $9.99 → 240,000 · $19.99 → 500,000 | Summon currency (100 per summon). No purchase limit; bought Offerings don't count toward the daily farming cap. Hidden by a region switch where paid loot boxes are banned (Belgium, Netherlands) and for under-18s in Brazil (§14) |

There are **no forced ads**: no interstitials and no banners. That's a deliberate marketing point.

**Revenue expectation:** mostly rewarded ads in soft-launch markets, with skins and passes adding upside in tier-1 markets. Legend of Slime earns about 60% of its income from ads. This model leans even further toward ads, so **retention is everything**.

---

## 11. Screens (MVP)

1. **Splash / age screen.** Neutral birth-year picker that sets the ad mode.
2. **Home = live battle.** The home screen *is* the battlefield, a common idle-RPG convention: the squad is always fighting, and every other screen opens on top of it. The layout and art are our own. We don't copy the reference game's UI.
   - **What it fights:**
     - By default, the current Story act, with Auto-Next.
     - After a wipe it falls back to farming the highest cleared act (§9.1a).
     - Entering another mode (Infinite, Legend Stage, Raid, event) swaps the battlefield to that fight. Leaving returns to Story.
   - **Layout (landscape, played with both thumbs; the battle fills the whole screen and the HUD sits on top):**
     - **Top-left:** profile, player level and XP, squad Power.
     - **Top-center:** stage name, wave counter (x/15) and boss HP bar; under it Pause, speed toggle and Auto (Auto-Next, Auto-Repeat, auto-ultimate).
     - **Top-right:** Gold, Offerings, Ichor; Events, Pass, Quests and Mail icons below.
     - **Left rail (vertical):** Modes · Squad (units are managed here) · Bag (Pets, Inventory, Codex) · Social and Chat · Shop.
     - **Center:** the battlefield. Squad, pet and helper on the left in two staggered rows, the wave on the right.
     - **Bottom bar:** 4 unit cards (portrait, level, HP and Energy bars), tappable to cast the ultimate, plus the helper card.
     - **Bottom-right:** **Summon** (largest button) and the offline chest.
     - All tap targets sit in the thumb zones at the left and right edges or along the bottom; the center stays clear for the fight.
   - **The battle keeps running under menus.** Panels slide over the battle and full-screen menus pause the view, while the simulation keeps going. Before auto-ultimate unlocks, full Energy simply waits for the player.
   - **Clip mode:** one tap hides the UI, for clean TikTok and Shorts recording.
3. **Modes (map).** Chapters shown as places, grouped by myth and part. Each chapter opens its Story acts, Infinite and Legend Stages; Raids have their own tab. Every stage shows its **Recommended Power** (§9.9). Locked items show what unlocks them.
4. **Squad.** Drag units into slots, synergy and element preview, Power score, **Equip Best** (§9.9).
5. **Unit detail.** Stats, level up, **ascend** (pick same-unit copies to sacrifice, with preview), lock, **Equip Best gear**, **evolve** (next-form preview, material checklist with "where to get" links), **gear** (Head, Body and Arm slots, set bonus, **gear ascend** with same-piece copies), **skills** (enhance), **Blessing** (roll with Fate Threads, odds, lock).
6. **Summon.** Banners, odds button, God pity counter, **x1, x10, x100, auto-summon with stop conditions**, results grid, skip, auto-release settings.
7. **Altar.** Essence crafting.
8. **Collection (Codex).** All units and evolved forms, a lore blurb for each (great for clips), silhouettes for units not yet owned.
9. **Event.** Event story, stages, milestone track, Event Point shop, countdown.
10. **Inventory.** All materials, each with its source.
11. **Quests.** Daily and achievements.
12. **Shop.** Cosmetics, passes, Ichor.
13. **Settings.** Sound, language, privacy and data, purchase history, chat on/off, blocked players, support link.
14. **Pets.** Storage grid, egg hatching (with odds), pet detail (level, ascend, skills, skin), equip to squad, sell or salvage (single or bulk, with filters).
15. **Social.** Friends list, requests, recommended players, set your Support unit, Friendship shop.
16. **Chat.** World chat (language channel) and friend DMs, with report, block and mute on every message.
17. **Helper picker.** Shown before Story, Legend and Raid battles: friend and recommended helpers with power and cooldown.

---

## 12. Art and audio direction

- **Sprites:**
  - **Detailed, static sprites:** units and enemies 128×128 (style v2, art/style-guide.md §4), Story bosses 192×192, Raid bosses 256×256, pets 48×48. Side view, units facing right and enemies facing left.
  - **The engine animates them:** idle bob, dash-to-target attacks, hit flash and knockback, death dissolve, and the ultimate presentation in §4.8 (style guide §5). There are no character animation frames.
  - **Only effects are animated:** hits, projectiles, heals, shields, statuses, and one ultimate effect per unit.
  - **Backgrounds:** one wide 800×360 scene per stage in the owner-approved style: framed set pieces at both edges, an open vista in the middle, a calm floor, one main colour and warm glowing lights (style guide §8).
- **Palette:** one limited master palette, with each pantheon having a signature accent:
  - Greek: marble white and gold.
  - Norse: ice blue and iron.
  - Egyptian: sandstone and turquoise.
  - Mesopotamian: Ishtar-Gate glazed blue and bronze.
- **Ultimates** must read in a 1-second clip, including when the center of the landscape screen is cropped to 9:16 for TikTok and Shorts. That's our marketing channel.
- **Sourcing plan: AI-generated, hand-finished.**
  - Generate units, enemies, bosses and backgrounds with a pixel-art-focused AI tool.
  - **Style lock:** one master palette, fixed sprite sizes, and one style reference sheet that every generation uses.
  - **Prompt rules:** no franchise, studio or artist names ("like Marvel's Thor" or "God of War style" are banned). Use original descriptions only.
  - **Hand finish:** every final sprite is cleaned and edited in Aseprite (outlines, palette, pose details, effect frames). Human edits are what make the characters ownable.
  - Effects and SFX: licensed or CC0 packs are fine.
  - Keep a **provenance log** in `assets/LICENSES.md`: the tool, prompt and edit notes for every AI asset, and the source and license for every pack asset.
- **Shiny variants:** a colour-swapped version of the normal sprite (made by script, no new art) with floating shiny sparkles drawn by the engine, plus a shiny star badge on tiles and portraits (owner decision 2026-12-13; style guide §6).
- **UI:** pixel frames, chunky readable fonts, a landscape layout with controls at the edges for both thumbs.
- **Audio:** licensed or CC0 music and SFX packs. A distinct summon "reveal" sting for each tier.

---

## 13. Tech plan (optimized for building with Claude)

| Layer | Choice | Why |
|---|---|---|
| Language / framework | **Dart + Flutter** | Code-only (no editor clicking); one codebase for Android, iOS later, and web |
| Game engine | **Flame** (2D, on Flutter) | Battle screen, sprites, animations; game loop |
| UI | Flutter widgets (overlaid on Flame) | This game is mostly menus (squad, summon, codex, shop), which is where Flutter is strongest |
| State | Riverpod (or similar) | Predictable game state shared between UI and battle |
| Data | JSON configs (units, waves, rates, economy) | Rebalance without code changes, with remote config later |
| Combat sim | Pure Dart package, deterministic, unit-tested (`flutter test`) | Balance with automated sims; verifiable offline rewards |
| Save | **Server-owned economy with a local cache.** The server owns currencies, inventory and units, rolls summons, and validates rewards against the earning caps. The phone keeps a cache (Hive / Isar), so battles, idle farming, levelling and squad changes work offline. Offline earnings and actions are sent as one sync bundle on reconnect; the server checks them against the earning caps and server time and confirms them (honest play is never trimmed). **Online-only:** summons, Marketplace, shop, friends and chat, event reward claims. | Needed for the v1.2 Marketplace (§9.11), and protects leaderboards, raids and pity from save edits; doing it at launch avoids a save migration |
| Backend | **Firebase**: Auth (guest + Google Play Games link), Firestore (profiles, friends, support snapshots, chat), Cloud Functions (chat filter, report handling, helper and Friendship Point validation, **summon rolls, reward validation, inventory changes; Marketplace listings and purchases from v1.2**), Cloud Storage (save backups) | Needed for friends, helpers and chat; generous free tier, pay as you grow |
| Ads | `google_mobile_ads` (official Google plugin, AdMob; mediation later) | Officially supported |
| IAP | RevenueCat (`purchases_flutter`) | Handles Play Billing and receipts |
| Analytics | Firebase Analytics (FlutterFire) | Retention and funnel tracking |
| Push | Firebase Cloud Messaging + scheduled local notifications | Offline chest and daily reminders are local; events, social and DMs come from the server |
| Localization | Flutter `intl` / ARB files, English only at launch | No hard-coded strings |
| Hook-test hosting | Flutter web build on itch.io | Free shareable link for TikTok and Reddit (slower first load than native, fine for a demo) |

**Why Flutter + Flame:** native Android performance, first-class Google ad and billing support, strong UI for a menu-heavy game, and everything is plain code that Claude can write and test. **Trade-offs:** Flame has a smaller community than Unity or Phaser, and web builds load more slowly. Neither matters much for a 2D pixel game shipping on Android.

**Android requirements to plan for:**
- Target API 36.
- New personal developer account: a **12-tester, 14-day closed test** before production.
- Data Safety form, privacy policy URL (`https://aimstair.app/pantheonlegends/privacy`), IARC questionnaire: answers in `ops/compliance.md` §3 (purchases speed up earning random items, so answer that in-app purchases include random items).

**Key analytics events:** `tutorial_step`, `first_summon`, `stage_clear(mode)`, `stage_fail(mode)`, `chapter_clear`, `mode_unlocked`, `raid_attempt`, `legend_attempt`, `infinite_milestone`, `evolve(line, step)`, `event_milestone`, `summon(tier)`, `ad_offer_shown/watched(placement)`, `session_start/end`, `iap_purchase`.

---

### 13.1 Estimated server costs (Firebase Blaze, pay as you go; checked 2026-12-13)
- **Prices used:**
  - Firestore: $0.03 per 100,000 reads, $0.09 per 100,000 writes. Free: 50,000 reads and 20,000 writes a day, 1 GiB stored.
  - Cloud Functions: 2 million calls a month free, then $0.40 per million, plus compute.
  - Auth, Cloud Messaging, Analytics and Crashlytics: no charge at our scale.
- **Assumed load per daily active player:** about 150 reads, 40 writes and 30 server function calls a day. That covers sync, summons, reward checks, friends and helpers, throttled chat and (from v1.2) Marketplace browsing.

| Daily players | Firestore | Functions | Storage and traffic | **Estimated total** |
|---|---|---|---|---|
| 1,000 (soft launch) | ~$2 | free tier | ~$0 | **$0–10 / month** |
| 10,000 | ~$25 | ~$5 | ~$5 | **$30–60 / month** |
| 100,000 | ~$250 | ~$60 | ~$40 | **$300–500 / month** |

- **Rules that keep it there** (C1 to build them in):
  - One batched write per sync, not one per wave.
  - A player's inventory and units live in a few large documents.
  - The Marketplace browse list is a cached summary the server rebuilds every minute, not a live query per player.
  - World chat runs in capped regional rooms (or Realtime Database) so each message isn't read by every player.
  - A budget alert at $50, $200 and $500 a month, plus a daily spend cap on functions.
  - **Summons are billed per call, not per result.** One x10 or x100 is one function call that rolls every result and saves it in **one write** to the player's record: inventory, pity and the last 200 results in a ring buffer. Auto-summon sends up to **x1,000 per call**.
  - **Rate limit:** at most 1 summon call per second per player. That's slower than the reveal animation and fits Firestore's limit of about 1 sustained write per second per document. Firebase App Check blocks scripted clients.
  - **Worst case checked:** 100,000 daily players each spending the full daily cap (10,000 summons, about 100 calls) is about 300 million calls a month, roughly **$500–700 a month**. At 10,000 such players it's about $60. Real players average far less.
- **Biggest risk:** a naive world chat. With every player listening to one channel, reads grow with players × messages and could cost more than everything else combined.

## 14. Compliance checklist

- [ ] **Offerings packs** are paid random-item purchases: odds shown, store label "In-game purchases (includes random items)", IARC answered that way, packs hidden in the Netherlands (no Belgium release) and for under-18s in Brazil (`ff_offering_packs_<CC>`), lawyer review before launch
- [ ] No paid path (other than the Offerings packs and the Newcomer's Offer) into unit copies, Essence, evolution materials, Raid Tickets, Event Points, limited units, Pet Eggs, Beast Spirit or Fate Threads, audited each release (§8)
- [ ] **From v1.2 (Marketplace):** paid-track items are tradable for Offerings everywhere except where the region switch binds them (Netherlands, under-18s in Brazil; no Belgium release); store labels "includes random items"; IARC re-answered; the terms ban real-money trading; legal review signs off before the market opens (§9.11)
- [ ] Odds and pity counters shown on the summon screen, including the 0.01% shiny odds and the God pity counter
- [ ] Store listing and ads never claim "no pay-to-win", "can't buy power" or "you can't buy summons" (the paid season shiny and paid 3x speed exist)
- [ ] Rewarded ads opt-in only, behind a "Watch" button
- [ ] Neutral age screen: under-16s get non-personalized ads; under-13s get limited data collection
- [ ] Remote per-country switch for Offering-granting ads (in case a regulator treats watching ads as payment)
- [ ] Single premium currency (Ichor) with real-money prices shown
- [ ] Purchase history in Settings
- [ ] Chat safety: filter, report, block, mute, moderation queue, bans; chat off for under-13s; IARC "users interact" answered yes; Data Safety lists messages and user IDs
- [ ] Privacy policy and terms (hosted page)
- [ ] One-hour lawyer review before global launch

---

## 15. Roadmap (tied to the validation gates)

| Stage | Time (est.) | Build | Gate to continue |
|---|---|---|---|
| **0. Hook slice** | 4–5 weeks | Web build: combat, 18 units, summon with God pity (x1, x10, x100, auto-summon), **Chapter 1 Othrys** (10 acts), Othrys Infinite, Othrys Legend Stages, first evolution step (T1 → T2), squad screen | Clips get traction; 12 testers recruited easily |
| **1. Android closed test** | 2–3 weeks + 14 days | Flutter Android build, saves, analytics, quests, offline rewards, skill enhancement, Chapter 2 Ginnungagap, **Raid I: Typhon + gear** | Testers play ~20+ min/day |
| **2. Retention soft launch** | 2–4 weeks | Rewarded ads live, tutorial polish, Chapter 3 Amduat, **pets** (Amduat Egg); ~$500 in installs (India, Philippines) | D1 ≥ 30%, D7 ≥ 8% (**stop if** D1 < 20% or D7 < 4% after 2 fix cycles) |
| **3. Monetization read** | 4 weeks | Shop, passes, skins, Chapter 4 Apsû, **Raid II: Bull of Heaven**, full evolution to God tier; Canada and Australia | D30 ≥ 3–4%, revenue per daily player ≥ $0.15 |
| **4. Global launch** | — | Cloud save, leaderboards; first limited event about 4 weeks later | — |

### Hook slice scope (Stage 0)
**In:**
- 4-slot combat with tap ultimates
- 18 units (Greek, Norse, Egyptian), Othrys enemies, Elites, Medusa and Kronos
- The new tutorial (cold open, guaranteed x10)
- Chapter 1 Othrys (10 acts × 15 waves), with act-gated unlocks
- Othrys Infinite with milestones
- Othrys Legend Stages (Spartan Hoplite and Heracles lines)
- Battle speed 1x/2x/3x, with **3x free** in the web hook slice (it has no purchases; 3x becomes a pass perk from Stage 3)
- **No Summon Skip** in the hook slice: every pull is revealed one by one, x100 included (owner 2026-12-13: the tapping is by design without the pass)
- Evolution: first step only (T1 → T2)
- Standard Temple banner with God pity and odds
- Essence crafting
- Squad screen with synergies
- Local save

**Out:**
- Ads and IAP
- Pets (added in Stage 2 with Chapter 3)
- Raids and gear
- Divine Cores (so no God-tier evolutions yet)
- Skill enhancement
- Blessings and Gear Ascension
- Quests
- Chapters 2–4
- Limited events
- Cloud save
- Android build

---

## 16. Decisions log

| Decision | Choice |
|---|---|
| Name | **Pantheon Legends: Idle RPG**. Run a trademark search (USPTO, EUIPO, WIPO) and a Google Play store-name check before buying the domain or creating the store listing. |
| Art | AI-generated, hand-finished in Aseprite (§12) |
| Tutorial | Cold open with borrowed gods, then a free guaranteed x10 (1 Demigod and all 4 roles), Equip Best, all 4 slots from the start; **no starter pick** (§3) |
| Tech | Flutter + Flame (§13) |
| Auto-release (2026-12-13) | Per tier for **Mortal, Hero, Demigod and God** (Off / Release to Essence / Feed to Ascension), with an **Include shinies** switch per tier (default off). Primordials, first copies, locked units and paid-origin copies are never auto-released. Outcome tagged on reveal cards and results tiles. The owner accepted the faster late-game crafting this gives (~1,470 summons per crafted God, ~44,000 per Primordial). |
| Summon Skip (2026-12-13) | **Season pass perk.** Without it every pull of every amount (x1 to auto-summon) is revealed one by one on a dark stage in its tier frame, tap for next; God and Primordial cutscenes play in their turn; then results. With it: straight to results, only the rarest cutscene plays first. Replaces "skip is free, always". |
| Gear Ascension | Gear starts at 0★; sacrifice 1 same set, slot and rarity copy per star, 5 copies to 5★; main stat up to +35%, extra substat at 3★ (§7.1) |
| Blessings | Name: Blessings, rolled with Fate Threads; 1 slot per unit; 15 multi-stat Blessings (4 Common, 4 Rare, 3 Epic, 2 Legendary, **2 Mythic**) with 1 or 2 role tags (Striker, Mystic, Guardian, Support, Tempo), including hybrid Blessings; uneven spread so not every role has every rarity; units can be hybrid (primary and secondary role); Attunement +20% on a matching role, +30% for a hybrid Blessing on a matching hybrid unit; Focused roll picks the tag for 3 Threads; Mythic up to +50%; no pity; Fate Threads only from first-time rewards, Raids, events, login, quests and other one-off rewards, never sold (§7.4) |
| Mesopotamian bonus | "Tablet of Destinies": adapts to role (damage roles ATK, Guardians HP and DEF, Supports healing and shields) (§4.5) |
| Featured Shrine | Rotates every 2 weeks; featured God gets 50% of God pulls, the other 50% split equally among the other Gods; no featured guarantee; God pity shared with the Standard Temple (§6.2) |
| Tiers | 5 tiers: T1 Mortal 75%, T2 Hero 23.899%, T3 Demigod 1%, T4 God 0.1%, T5 Primordial 0.001% (the endgame chase) (§5.1) |
| New Heroes | Odysseus, Sigurd, Setne Khamwas, Enkidu (T2); roster is now 24 (§5.3) |
| Summon economy | Offerings paid per Infinite wave (the best farm) and per finished Story act, Legend Stage and Raid run; scale with stage level: up to 1,000 summons/day new, 5,000 mid, 10,000 late; x100 and auto-summon; **God pity only: guaranteed within 1,000, resets on any God**; shiny 0.01% with no pity; ads give 2x boosts (§6) |
| Evolution | Mortal lines climb T1 → T3, Demigod lines T3 → T4; evolved forms can't be summoned (§5.5) |
| 4th pantheon | Mesopotamian; chapter Apsû; Tiamat is the final boss and the story's main villain (§5.3, §5.4) |
| Story structure | 4 chapters at launch × 10 acts × 15 waves, boss on wave 15. Chapters are named **Myth · Part · Place** (e.g. Norse I · Ginnungagap, the Yawning Frost), so myths can return later as Part II with new places and characters (§5.4, §9.1) |
| Unlock rhythm | Every chapter: its Infinite and Legend Stages on clear. Every 2nd chapter: Raid Tickets drop from reaching it, and its Raid opens on clear. Every 3rd chapter: its egg drops from reaching it (first egg guaranteed at Act 1). Limited events and the Featured Shrine at Amduat Act 5. At most one new system at a time (§7.2) |
| Invite a friend | Referral code; both players earn Offerings, with anti-fraud rules (§9.9) |
| Collection milestones | Rewards for owning X unique units (§9.9) |
| Raids at launch | Raid I: Typhon (Chapter 2, Titanbane) and Raid II: Bull of Heaven (Chapter 4, Lion-Gate). Jotun-Hide and Sun-Barque sets saved for later Raids (§7.1, §9.4) |
| Myth materials | Sigils and Relics belong to the myth, not the place, so every chapter of a myth feeds the same evolutions (§5.5) |
| Home screen | The home screen is the live battle, with menus over it and a clip mode (§11) |
| Equip Best | Squad: highest-Power units, pet and gear. Unit: highest-Power gear. Never strips other squad members (§9.9) |
| Recommended Power | Shown on every stage and color-coded; never blocks (§9.9) |
| Place names | Style C: a lesser-known myth place plus an epithet (Othrys, Throne of the Titans; Ginnungagap, the Yawning Frost; Amduat, Gates of the Night; Apsû, the Deep Before Creation); each act has its own name (§5.4) |
| Accessibility | Confirmed: element shapes, Recommended Power icons, text size, reduce flashing (§9.9) |
| Legend and Raid names | Style C trial names per evolution line (e.g. Thermopylae, the Hot Gates); Raids named by place (Raid I · Etna, Typhon's Prison; Raid II · Uruk, the Bull's Rampage) (§5.4) |
| Rejected | Temple or home base; share card (players screenshot or record pulls themselves); expeditions; unit bonds; mythology trivia |
| Gear | Head, Body and Arm slots; Raid-only; no visual change, stats and skills only (§7.1) |
| Raid access | All unlocked Raids always open; Raid Tickets drop rarely from kills in Story, Infinite and Legend Stages, with daily cap and hold cap (§9.4) |
| Act failure | 1 revive per act/run via rewarded ad (free if no ad loads); otherwise restart, keeping cleared-wave loot (§9.1) |
| Social | Friends, 5th-slot support helpers (not in Infinite), friend DMs and per-language world chat with full safety tools (§9.6) |
| PvP | Async Arena planned for v1.2+, not at launch |
| Farming | Auto-Next and Auto-Repeat toggles; Auto-Next has priority; no instant sweep (§9.1a) |
| Sign-in | Guest first, prompted to link Google Play Games; guests can't use social features (§9.7) |
| Language | English only at launch, ready for translation (§9.7) |
| Notifications | Offline chest, events and Raids, social, daily reminder; each can be toggled; quiet hours (§9.7) |
| Elements | 5: Flame, Tide, Storm (cycle) plus Divine and Abyss (mutual); matchup damage only, no synergy (§4.6) |
| Content cadence | Chapter update (new myth or a returning myth's next part) about every 3 months with 4–5 units; no drip between; Featured Shrine reruns and limited events fill the gaps (§9.8) |
| Login | 7-day loop that pauses, never resets (§9.8) |
| Shiny units | Every unit has a shiny with +20% all stats; 0.01% per summon, no shiny pity; shinies evolve into shinies (§5.6) |
| Shiny Transfer | Same unit or evolution line only; costs Gold and Myth Relics; destroys the source shiny (§5.6) |
| Pets | 1 per squad, untargetable; stat bonus, passive and an auto active skill; **one egg type every 3rd chapter** (launch: Amduat Egg, 6 pets, drops from reaching Chapter 3), from that chapter's Infinite and from Raids; shiny pets; storage of 100 with sell (Gold) and salvage (Beast Spirit); never sold for money (§5.7) |
| Ascension | 0★ to 5★ by sacrificing copies of the same unit or pet, 1 copy per star, 5 copies to max (an evolution line counts as one); replaces Shards (§7.3; 0★ start, owner decision 2026-12-13) |
| Rarity notation | Tiers T1–T5 with colored frames; ★ means Ascension only (§5.1) |
| Season pass | Season unit at tier 50 on the free track; its shiny on the paid track ($4.99). The **user accepted** this as a deliberate paid power item; marketing must not claim "no pay-to-win" (§1, §9.9) |
| Cutscenes | Pixel-comic panels, chapter intros only: 26 at launch (20 intro + 3 prologue + 3 event), 16:9 landscape, play once, skippable and rewatchable (§9.1) |
| FTUE | Exact tutorial script and unlock order in `design/ftue.md`; guide **Pythia, the Oracle of Delphi** (portrait only, not a unit); Auto-Next and Auto-Repeat at the end of the tutorial; systems unlock by **Summoner level** since 2026-12-13 (§7.2) |
| Limited offers | Visible from day 1 (owner decision): **Newcomer's Offer** ($1.99, once per account: a God of the player's choice, XP Scrolls, Gold, Ore, 3 days of 3x speed and an avatar frame; no Offerings or Fate Threads, §10). Shown from **Othrys Act 3** with a real 72-hour countdown; it never returns once it expires (a fake or resetting timer would break consumer-protection rules) |
| Ultimate presentation | Battle never stops: hit-stop ≤ 0.5 s by rarity, focus dim on caster and targets, non-blocking Living Frieze banner per myth for Gods and Primordials, Pantheon Chain +10% × n within 2 s for manual taps only; RP assumes auto (§4.8) |
| Home HUD | Owner chose a bright, detailed style with our own layout: drachma-coin menus, pediment wave banner, round ultimate medallions with Energy rings, battle controls on the left, Summon altar; UI on a finer 960 × 540 grid over the 640 × 360 battle (`design/ui-spec.md` v2.0) |
| Interface art | Final icons, coins, frames, medallion rims, banner and altar are generated in PixelLab and hand-finished (about 60–100 generations); mockups use script-drawn stand-ins |
| Battle speed | 1x and 2x free; **3x only while the paid season pass is active**, speeding everything including Offerings farming. The **owner accepted** that this sells faster summon farming and drops the "you can't buy summons" claim. Free rates tuned for 2x (economy v1.1) |
| Screen orientation | **Landscape**, like the reference game; logical canvas 640×360, up to 800×360 on wide phones (§11, style guide §2) |
| Character art | Static detailed sprites (units 128×128, chibi style v2, see `art/style-guide.md`); the engine supplies motion; only effects are animated (§12) |
| Background style | Framed stage, three depth layers, calm floor, one main colour, warm lights; Pro-model test `art/wip/ref_bg_othrys_pro_v1.png` is the look target (§12) |
| Limited units | Earned from events only, never summoned or sold; every event re-runs within 6–12 months (§9.5) |
| Newcomer's Offer | **$1.99**, once per account: God of choice (1 of 8), 500 XP Scrolls, 300K Gold, 3,000 Ore, 3 days of 3x speed, avatar frame. The owner first asked for Offerings and Fate Threads too, then chose this loot-box-safe version: selling Offerings or rerolls would make summons a paid loot box (§8, §14) |
| Launch skins | Storm Tyrant Zeus, Ragnarök Thor, Sun-Forged Ra, Queen of Heaven Ishtar; Season 1 paid-pass skin Rune-Bound Loki. Each recolours the god's ultimate, basic attack and passive effects | Owner, 2026-12-13 |
| Season 1 pass unit | **The Völva, Seeress of Hel**: Norse T3 Support, Abyss. Demigod so a free tier-50 reward never undercuts God summons; Support and Abyss fill the thinnest role and element; Norse because the first event is Greek. Alternatives considered: Skaði (Striker), Bastet (God tier) |
| Comic panels | **Chapter intros only, 26 at launch** (20 intro + 3 prologue + 3 event). No outro or boss-intro panels, so auto-repeat never meets a cutscene; boss entrances and chapter endings are text lines. Play once, rewatch in the Codex. Art on hold for now (owner, 2026-12-13) |
| Shiny look | **Colour swap + floating sparkles** (swap by script, sparkles by the engine) and a **shiny mark** (gold four-point glimmer star) on the frame corner of every tile, reveal card and results tile; stats +20% unchanged. Later idea, not planned: twisted shiny costumes based on each myth (e.g. weather-forecaster Zeus, "Hero Burger" Hoplite, gym-coach Heracles, flight-attendant Valkyrie, clockmaker Kronos; original brands only, signature item kept) (owner, 2026-12-13) |
| Marketplace | Opens in **v1.2**; the server-owned economy (server-rolled summons, server-held currencies and inventory, a `tradable` flag on every item) ships at launch. Currency: **Offerings**, with a 5% listing fee and 30% sales tax (3% and 20% with the Pilgrimage Pass), and 1 active listing (10 with the pass). Tradable: shiny God and Primordial units (listing resets them to level 1 and base form, gear returned, **nothing else refunded**), limited and Raid gear, Legend Crests and Divine Cores, and **paid-track pass items** (owner accepted the loot-box compliance this brings; region switch for BE/NL/BR minors) (§9.11) |
| Online and offline | **Summons are online-only** (rolled by the server). Farming is not: Story, Infinite, Legend Stages, idle and offline rewards, levelling and squad changes all work offline and sync on reconnect, checked against the earning caps (§13) |
| Marketplace pass perks | 1 active listing for everyone; **10 with the Pilgrimage Pass**, which also lowers the listing fee to 3% (from 5%) and the sales tax to 20% (from 30%). Owner decision 2026-12-13. |
| Ascension starts at 0★ | Units and pets start at **0★** and reach **5★** by sacrificing copies, **1 copy per star (5 copies)**, like gear. Bonus +5% at 1★; 2★–5★ unchanged (+10/20/35/50%). Marketplace reset goes to 0★ (owner decision 2026-12-13) |
| Summoner level and level unlocks | Account XP from every kill (1, Elite 5, boss 25) and slow offline XP; levels 1–50 fast (18 × L XP each; a casual player reaches 50 in about a week), then steep (2,000 + 53 × (L − 49)² XP each), cap 100 (≈ 6 months at 3 h a day). **Systems unlock by Summoner level**; each chapter's Infinite, Legend Stages, Raid, Raid Tickets and eggs stay on Story progress (§7.2). No Belgium release; no Summon Skip in the web hook slice (owner 2026-12-13) |
| Offerings for sale | The owner reversed "never sell summons": the shop sells **Offerings packs** for cash ($0.99 → 20K, $4.99 → 110K, $9.99 → 240K, $19.99 → 500K), no limit, outside the daily farming cap; Ichor still can't buy Offerings. Loot-box compliance applies (§14) |
| Evolved forms on the Marketplace | **Shiny evolved forms** can be sold as their own item and **keep their evolved form** (level, stars, skills and Blessing still reset). Priced by players like everything else |
| Marketplace pricing | **Players set prices freely** for each item's first 7 days on the market (floor 1,000, ceiling 1 billion Offerings); then, once it has 20 sales, prices are capped to **±20% of its 7-day average sale price** (trimmed mean, daily; tunable 10–20%). Replaces seeded reference prices |
| Legend Stages | **10 waves** per stage (~4 min), Elite boss on wave 10; payout 24 × W(D) |
**Still open:**
- **Economy numbers.** Everything in §6.4 and §10 is a starting guess, to be tuned with the combat simulator and soft-launch data.

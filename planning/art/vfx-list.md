# Pantheon Legends · Skill effects list

**Status:** **Approved v1.0** · 2026-12-13 (owner). Part of the asset list (B3). Skill numbers come from `design/combat-balance.md` §6, §9–§11; visual rules from `art/style-guide.md` §5.

## 0. Rules for every effect

- **Pro effects (owner, 2026-12-15):** every unit basic attack, the 9 evolution strikes and the 15 area ultimates are PixelLab pro sheets; how they are packed and played (including each ultimate's per-enemy `_hit` pack) is in `art/vfx-pro.md`, which wins over this list where they differ.
- **Readable in 1 second** at battle size, including in the middle 9:16 clip crop.
- **Every ultimate has 3 beats:** a **cast** on the caster (0.2–0.3 s, plays during the freeze, GDD §4.8), the **hit** on the targets, and a short **linger** (crackle, embers, a glowing ground mark). The Living Frieze banner and focus dim (GDD §4.8) play on top for Gods and Primordials.
- **Every ultimate has a myth "signature"**: one drawn object from that myth that players remember (a wooden horse, Mjölnir, a feather on scales). Stat-only effects (buffs, Energy, shields) always get a signature, because a glow alone is missed.
- **Buffs and debuffs always show a floating label** (`ATK ▲`, `DEF ▼`, `+30 ENERGY`) for 0.8 s in the element colour, as well as the effect. Numbers stay on the damage-number layer.
- **Shared bases:** similar effects share one base recoloured per element (marked "base: …"). Signatures are never shared.
- **Status overlays** (§5) loop on the unit for as long as the status lasts.
- **Battle speed (owner, 2026-12-13): everything in the battle speeds up** at 2x and 3x: unit movement and attacks, every effect (a 0.7 s ultimate takes 0.35 s / 0.23 s), the freeze, focus dim and Living Frieze banner, the Pantheon Chain window, procs, pet skills, statuses, the shiny sparkle in battle, boss warnings (a 2 s warning is 1 s at 2x), damage numbers, wave transitions and timers. Everything stays in sync. Only screens outside the battle (menus, summon reveal, popups) keep normal speed. So each ultimate's key moment must still read at 3x: the signature object shows for at least 4 frames at 1x.

Readability marks: **Strong** = big and unmistakable as planned. **Upgraded** = was a plain glow, bubble or stat change; the signature added here fixes it.

---

> **Sound:** every ultimate, pet skill, boss move, Elite move and visible passive below has a signature sound layer (`sig_*`), mapped skill by skill in `assets/audio/sfx/skill_sound_map.json` (see `art/audio.md` §5.2).

## 1. Ultimates

### 1.1 Greek

**All made** (2026-12-13). Myth objects are Pro-model pictures placed in the effect as picture layers: bronze hoplon, Trojan horse, Gorgoneion, sand scythe, Medusa's head (`art/wip/ult/ult_*`, 10 credits each, 4 candidates); lion emblem, clock face and hourglass are cheap-model pictures (`art/wip/ult/o_*`). Review sheets: `art/wip/greek_ultimates_1.png`, `_2.png`.

| Unit | Ultimate | Animation (cast → hit → linger) | Readability |
|---|---|---|---|
| Spartan Hoplite | Shield Wall: taunt 4 s, front row shield 15% | Hoplite slams his shield down → a **wall of 3 bronze Greek shields** rises in front of the front row with a dust ring → shields fade to a bronze rim on each front-row unit (shield overlay) + red **taunt ring** on the Hoplite | **Made** (`ult_shield_wall`) |
| Spartan Champion | Shield Wall (stronger) | As above with **5 shields** and a red Spartan crest flash | **Made** (`ult_shield_wall_champion`) |
| Bronze Colossus | + stun front enemy 1.5 s | As Champion, then the shield wall **shoves forward** and knocks the front enemy back; stun stars | **Made** (`ult_shield_wall_colossus`) |
| Odysseus | Gambit of the Horse: all allies +30 Energy, +15% ATK 5 s | Odysseus points → a **wooden Trojan horse silhouette** rises behind the squad and opens its hatch → golden motes pour out into each ally; `+30 ENERGY` and `ATK ▲` labels; allies' Energy bars visibly jump | **Made** (`ult_trojan_horse`) |
| Heracles | Club of Nemea: 380% front enemy, taunt, shield | Overhead club smash (base: heavy_slash) → ground crack + debris + big crit star → a **lion-head shield emblem** flashes on Heracles, taunt ring | **Made** (`ult_club_nemea` + `fx_lion_emblem`) |
| Heracles, Ascended | 450% + splash | As above, plus a gold shockwave ring hitting adjacent enemies | **Made** (`ult_club_nemea_ascended`) |
| Athena | Gorgoneion: taunt, all allies shield 20%, front enemies stunned 1 s | Athena raises her shield → **Medusa's face (Gorgoneion) glows on it** and flashes → a gold dome sweeps over the whole squad (shield overlays) and front enemies flash grey with stun stars | **Made** (`ult_gorgoneion`) |
| Zeus | Aegis Storm: chain lightning, 4 enemies, first stunned | **Made** (`assets/vfx/ult_aegis_storm/`): bolt from the sky on each target in turn 0.2 s apart, white hit blink, flash, crackle; first target gets stun stars | Strong |
| Kronos | Scythe of Ages: 300% all, slow 30%, ally Energy to 50 | A huge **ghostly scythe sweeps across the whole enemy side** → clock faces appear over each enemy and their hands spin backwards (slow overlay) → one ally gets an hourglass flip + `ENERGY 50` | **Made** (`ult_scythe_ages` + `fx_clock_slow` (each enemy) + `fx_hourglass_flip` (the ally)) |
| Perseus | Wings of Hermes: 360% lowest-HP, overflow to next | Perseus **dashes with winged sandals** (afterimages, feathers) → sword strike on target → if it falls, a gold streak jumps to the next target | **Made** (`ult_wings_hermes` (the game draws the dash afterimages and the gold jump streak)) |
| The Völva (Season 1) | Prophecy of Ragnarök: all allies +25 Energy, enemies −20% DEF, Marked enemies silenced | She raises her staff → a **violet rune circle** and the raven's eye glow over the enemy line, cracked-shield `DEF ▼` on every enemy → violet motes stream into every ally (`+25 ENERGY`) → the Marked enemy gets the silence icon. **Made** (`ult_prophecy_ragnarok` on her, `fx_prophecy_weaken` on each enemy, `fx_prophecy_energy` on each ally; basic attack `proj_volva_rune`) |
| Perseus, Gorgon-Slayer | Head of Medusa: 300% all, petrify front row | Perseus lifts **Medusa's head** → green gaze beam sweeps the enemy line → front row turns to stone (base: petrify), cracks | **Made** (`ult_medusa_gaze` (front row then gets `st_petrify`)) |

### 1.2 Norse

**All made** (2026-12-13). Pro pictures: Mjölnir, spectral Valkyrie rider (`art/wip/ult/ult_mjolnir_*`, `ult_rider_*`); cheap-model knotwork ring and wolf head; gold riders, green Loki copy and ghost Einherjar recoloured by script from existing art (`art/wip/ult/o_*`). Review sheets: `art/wip/norse_ultimates_1..3.png`.

| Unit | Ultimate | Animation | Readability |
|---|---|---|---|
| Shieldmaiden | Shield Charge: 200% front, stun 1 s, self-shield | Dash forward with shield (base: shield_bash) → impact flash, stun stars → **knotwork rune circle** on her shield as the self-shield | **Made** (`ult_shield_charge` on the target + `fx_knot_shield` on her) |
| Shield-Jarl | Stronger | As above + a wolf-head flash on the shield | **Made** (as Shieldmaiden + `fx_wolf_flash`) |
| Einherjar Warlord | Hits the whole front row | Wider charge, a ghostly line of **Einherjar warriors** charging with her | **Made** (`ult_einherjar_charge` (ghost warriors are her own sprite recoloured) + `ult_shield_charge` on each front enemy) |
| Sigurd | Gram: 350% highest-HP, ignores 30% DEF | Sword **Gram glows blue**, one long dash slash (base: dash_slash) → armour-break shards burst off the target + `DEF ▼` | **Made** (`fx_gram_glow` on Sigurd + `ult_gram` on the target) |
| Valkyrie | Ride of the Valkyries: 180% to 3 enemies, all allies heal 8% | **Three spectral winged riders** sweep across the screen left to right, each striking one enemy → feathers fall on allies, green heal plus signs | **Made** (`ult_ride_valkyries` over the enemy line + `fx_valkyrie_heal` on each ally) |
| Valkyrie Queen | + heal 12%, +10% ATK | Riders are gold, plus `ATK ▲` on allies | **Made** (`ult_ride_valkyries_queen` (gold riders) + `fx_valkyrie_heal`) |
| Thor | Thunderstrike: 450% front, 120% all, front stunned | **Mjölnir is hurled**, spinning, at the front enemy → huge lightning pillar there + lightning arcs racing to every other enemy (base: Aegis Storm bolt) → stun stars, scorch | **Made** (`ult_thunderstrike` (Mjölnir thrown, lightning lands) + `fx_thor_arc` on every other enemy) |
| Loki | Mischief: 200% all, −25% ATK, −20% DEF | Loki snaps → **green-fire illusion copies of Loki** pop up beside each enemy and explode in green flame → `ATK ▼ DEF ▼` labels, wisps of green mist | **Made** (`ult_loki_mischief` on each enemy (green copy = Loki's sprite recoloured)) |
| Ymir | Rime-Giant's Wrath: taunt, self-shield 30%, 200% all, freeze 1.5 s | Ymir roars, frost mist bursts → **ice spikes erupt under every enemy** (base: ice_spikes) and they freeze solid (base: frozen_solid) → Ymir gets an ice armour shell + taunt ring | **Made** (`fx_ymir_roar` on Ymir + `ult_rime_wrath` (ice spikes) on each enemy, then `st_freeze`) |

### 1.3 Egyptian

**All made** (2026-12-13). Pro pictures: Book of Thoth, golden scales, serpent jaw, winged sun disc (`art/wip/ult/ult_{book,scales,jaw,wingsun}_*`); cheap-model sand "?" (`o_question`). Effects: Medjay `ult_arrow_rain` / `_captain` / `_sun`; Setne `ult_book_thoth` + `fx_glyph_hit` per enemy (then the engine adds the silence icon); Sphinx `ult_sphinx_riddle` / `_great` (the "?" hovers, then slams) + `fx_sphinx_roar`; Anubis `ult_judgment` + `fx_execute_dust`; Ra `ult_solar_flare` + `fx_sun_smite` per enemy; Apep `ult_swallow_light` + `fx_apep_heal`. The engine dims the screen for Apep. Review sheets: `art/wip/egyptian_ultimates_1..4.png`.

| Unit | Ultimate | Animation | Readability |
|---|---|---|---|
| Medjay Archer | Volley: 5 arrows of 90% | **Arrows arc up and rain down** on random enemies (base: arrow_volley), each with a small hit spark | Strong |
| Medjay Captain | 7 arrows | As above, 7 arrows | Strong |
| Sun-Blessed Medjay | Arrows burn | Arrows are **flaming sun-arrows** with gold trails; burn overlay on hit | Strong |
| Setne Khamwas | Spell of the Book: 220% all, silence 3 s | The **Book of Thoth floats open**, pages flying → glowing hieroglyphs fly into every enemy → a "mouth sealed" glyph (silence overlay) over each head | Upgraded |
| Sphinx | Riddle of Ages: taunt, self-shield 25%, stun 2 highest-ATK | Sphinx roars → a **giant "?" made of sand** forms over the 2 targets and crashes down on them → stun stars + sandstone shield ring on the Sphinx, taunt ring | Upgraded |
| Great Sphinx of Giza | Stuns 3 | As above, 3 targets, bigger "?" | Upgraded |
| Anubis | Judgment: 250% lowest-HP, execute < 20%, heal allies | **Golden scales appear over the target**, a feather drops on one pan → the scales tip and a jackal-head slash strikes; on execute the target turns to dust → green-gold heal motes flow back to allies | Strong |
| Ra | Solar Flare: 320% all, burn 10% 4 s | **The sun disc rises behind Ra**, flares white → a wave of sunlight sweeps the enemy side → burn overlay on all | Strong |
| Apep | Swallow the Light: 600% highest-ATK, removes buffs, heals 20% | The screen dims, **a giant serpent jaw** rises from the ground under the target and snaps shut (base: bite_side) → buff icons shatter off the target → dark-green heal swirl back to Apep | Strong |

### 1.4 Mesopotamian

**All made** (2026-12-13). Pro pictures: walls of Uruk, tidal wave (`art/wip/ult/ult_{walls,wave}_*`); script-drawn star of Inanna (`o_inanna_star`); cheap-model wind whirl (`o_whirl`). Effects: Priestess line `ult_hymn_star` (star sigil under the squad) + `fx_hymn_heal` on each ally (High Priestess adds `fx_cleanse`, Oracle adds the lapis `st_shield`); Enkidu `ult_bull_wrestle` (the engine flips the enemy over his shoulder first); Gilgamesh `ult_fall_humbaba`, King adds `ult_walls_uruk`; Ishtar `fx_ishtar_portal` → `ult_star_rain` per enemy → `fx_ishtar_return`; Marduk `ult_four_winds` (four whirls fly in from the corners) then stun stars and `st_shield` (lapis); Tiamat `ult_primordial_flood` (the wave sweeps the enemy side) + `fx_water_splash` per enemy. Review sheets: `art/wip/meso_ultimates_1..3.png`.

| Unit | Ultimate | Animation | Readability |
|---|---|---|---|
| Priestess of Uruk | Hymn of Inanna: heal all 180% ATK | The priestess raises her hands → **eight-pointed star of Inanna** glows on the ground under the squad (rune circle) → healing light column rises on each ally (base: heal_column) + green plus signs | Upgraded |
| High Priestess of Inanna | + cleanse 1 debuff | As above + debuff icons crack and fall off allies | Upgraded |
| Oracle of the Ziggurat | + shield 10% | As above + a lapis-blue shield rim on each ally | Upgraded |
| Enkidu | Bull-Wrestler: 260% front, taunt 3 s | Enkidu **grabs and throws the front enemy over his shoulder** (sprite flip + landing dust + crater) → taunt ring | Strong |
| Gilgamesh | Fall of Humbaba: 420% front, ignores shields | Double-handed axe chop → target's shield **shatters in a ring of shards** (base: shield_break) → big crit star | Strong |
| Gilgamesh, King of Uruk | 500% front + 150% all | As above, then **the walls of Uruk** rise for a moment behind the enemies and a shockwave hits them all | Strong |
| Ishtar | Descent and Return: 280% all, allies +20% ATK | Ishtar dives down into a **portal of stars**, a shower of star-arrows hits every enemy, she bursts back up in gold light → `ATK ▲` on all allies, red-gold aura flash | Strong |
| Marduk | Four Winds: taunt, all allies shield 18%, all enemies stunned 1.5 s | **Four wind spirits** (whirls from the four corners) sweep in and meet on the enemy line → enemies spin with stun stars → lapis shield rims on all allies, taunt ring on Marduk | Upgraded |
| Tiamat | Primordial Flood: 350% all, −30% DEF | A **tidal wave rolls across the screen** from the right, carrying sea-dragon shapes → enemies knocked back, dripping → `DEF ▼` labels, water drips overlay | Strong |

---

## 2. Passives that need a visual

Passives that only change numbers have no effect; those with a moment in battle get a small **proc** effect (under 0.5 s) so players see them work.

**All made** (2026-12-13), `assets/vfx/proc_*`: `proc_zeus_chain`, `proc_mjolnir_return` (the hammer flies back), `proc_labor_stack` (the engine draws the 1–12 counter), `proc_clock_tick`, `proc_loki_dodge` (v2: green afterimages of Loki as he sidesteps, + engine "MISS" label), `proc_riddle`, `proc_sun_barque`, `proc_spawn_pool` (the Chaos Monster rises from the pool), `proc_mirror_block` (+ engine "BLOCKED" label). Reused: Valkyrie → `fx_revive` light, Priestess → `fx_heal`, Ymir → `st_slow`. Review sheet: `art/wip/passive_procs.png`.

| Unit | Passive | Proc effect |
|---|---|---|
| Zeus | Thunderer: 20% chance to chain | Mini lightning arc to the 2nd target (base: Aegis Storm, small) |
| Thor | Mjölnir's Return: every 3rd attack hits twice | A small hammer spins back to Thor after the 2nd hit |
| Heracles | Twelve Labors: +2% ATK per kill | A small red-gold stack counter (1–12) on Heracles' HP bar, pulses on each kill |
| Kronos | Devourer of Time | A faint ticking clock icon over enemies when they gain Energy |
| Loki | Shapeshifter: 15% dodge | "MISS" label + Loki flickers to green smoke for 1 frame |
| Valkyrie | Chooser of the Slain: revive | **Winged rider swoops in** and lifts the fallen ally back up in gold light (revive effect, shared with Einherjar Warlord and Oracle's Foresight) |
| Sphinx | Riddle: 15% chance to stun attacker | A small sand "?" pops over the attacker + stun stars |
| Ra | Sun Barque: heal every 10 s | A small gold sun-boat icon glides above the squad, green plus signs |
| Priestess | Temple Rites: heal every 8 s | A single healing light column on the healed ally |
| Tiamat | Mother of Monsters: spawn | Water splash + a Chaos Spawn rises from a dark pool |
| The Völva | Seiðr Sight: Marks the highest-ATK enemy | A **violet eye sigil** appears over the Marked enemy and stays for the wave. **Made** (`st_volva_mark`, loop) |
| Perseus | Mirrored Shield: blocks a control | Mirror-flash on the shield + "BLOCKED" label |
| Ymir | Primordial Frost: attackers slowed | Frost specks on the attacker (slow overlay) |
| Bronze Colossus / Shield-Jarl / Great Sphinx / others | Stat auras | No effect (shown in the unit screen) |

## 3. Basic attacks

**Every ranged caster has their own projectile** (owner, 2026-12-13: no recoloured orbs). The game uses the pack's `part-projectile` clip, flies it from caster to target at battle speed and draws its own short fading trail in the unit's colour; then the element hit spark plays. All made, in `assets/vfx/proj_*`:

| Unit | Projectile | Folder |
|---|---|---|
| Zeus | Zig-zag thunderbolt javelin, ice-white with gold sparks | `proj_zeus_bolt` |
| Loki | Spinning green-fire dagger | `proj_loki_dagger` |
| Setne Khamwas | Flying papyrus page with a glowing hieroglyph eye | `proj_setne_page` |
| Ra | Spinning solar chakram (sun disc with rays) | `proj_ra_chakram` |
| Kronos | Golden sand crescent, a flying scythe slash | `proj_kronos_sand` |
| Anubis | Three violet shadow claw slashes | `proj_anubis_claw` |
| Tiamat | Small water sea-serpent with a bubble wake | `proj_tiamat_serpent` |
| Ishtar | Gold arrow tipped with her eight-pointed star | `proj_ishtar_star` |
| Priestess of Uruk | Blessed water droplet with a gold star inside | `proj_priestess_drop` |
| Odysseus, Medjay Archer | Arrow (44 px, drawn by script) | `proj_arrow` |

**Evolutions upgrade the basic attack too** (owner, 2026-12-13), so every evolution shows on every hit:

| Line | Base → evolved → evolved |
|---|---|
| Medjay | Arrow → **Captain:** bronze-tipped arrow with a red streamer (`proj_medjay_captain`) → **Sun-Blessed:** arrow wrapped in golden sun fire (`proj_medjay_sun`) |
| Priestess | Blessed droplet → **High Priestess:** droplet with a lavender star-glow ring (`proj_high_priestess`) → **Oracle of the Ziggurat:** lapis orb with a ring of gold cuneiform (`proj_oracle_orb`) |


**Melee basics: every melee unit has its own strike shape** (owner, 2026-12-13: vary the slashes). The unit dashes in, the strike plays on the target, then the element hit spark. All made, in `assets/vfx/melee_*`:

| Unit | Strike | Folder |
|---|---|---|
| Spartan Hoplite | Bronze spear thrust with sparks | `melee_hoplite` |
| Heracles | Overhead club smash: red arc, crater dust | `melee_heracles` |
| Athena | Gold divine spear thrust, owl feathers | `melee_athena` |
| Perseus | Curved gold harpe (sickle) slash | `melee_perseus` |
| Shieldmaiden | Iron axe X-cross, frost sparks | `melee_shieldmaiden` |
| Sigurd | Rising ice-white Gram slash | `melee_sigurd` |
| Valkyrie | Three-hit gold spear combo, feathers | `melee_valkyrie` |
| Thor | Hammer smash with lightning arcs | `melee_thor` |
| Sphinx | Sand claw swipe, debris | `melee_sphinx` |
| Apep | Giant violet serpent bite, poison bubbles | `melee_apep` |
| Enkidu | Wild red claw marks, dust | `melee_enkidu` |
| Gilgamesh | Lapis X-cross, gold sparks | `melee_gilgamesh` |
| Marduk | Lapis wind crescent flung forward | `melee_marduk` |

**Melee evolutions upgrade the strike** (all made, `assets/vfx/evo_*`):

| Evolution | Upgraded strike |
|---|---|
| Spartan Champion | Red crest thrust with a crit star |
| Bronze Colossus | Huge bronze thrust and a bronze shockwave ring on the ground |
| Shield-Jarl | Iron X-cross with a wolf-bite flash |
| Einherjar Warlord | X-cross followed by a ghostly ice echo combo |
| Heracles Ascended | Golden overhead smash with a crit star and crater dust |
| Valkyrie Queen | **Made** (`ult_ride_valkyries_queen` (gold riders) + `fx_valkyrie_heal`) |
| Great Sphinx | Bigger sand claw with a dust storm and debris |
| Gilgamesh King | Royal lapis-and-gold X-cross with a crit star |
| Perseus, Gorgon-Slayer | Gold sweeping harpe slash with a green stone glint |

**Hit sparks (all made):** Flame, Tide, Storm, Divine, Abyss, Physical (`hit_*`).

**Generic projectiles (made) for enemies and Elites** (Satyr Piper, Harpy, Frost Giant Hurler, Serpent Priest, Scorpion-Man Archer, Anzu Bird and others): fireball, storm bolt, water orb, shadow orb, sun disc, glyph orb, star arrow, arrow, spear (`proj_fireball` etc.).

**On-hit statuses:** Ra (burn), Apep (poison), Loki (ATK down) add the status effect on the target.

## 4. Pets (active skills)

**All made** (2026-12-13), using the pet sprites as flying pictures: `pet_scarab_sunball` (v2: twice the size, gold trail, shield flash), `pet_ravens_swoop` + `pet_rune_drop`, `pet_pegasus_feather`, `pet_cerberus_bite` (played on 3 enemies), `pet_sleipnir_gallop`, `pet_bennu_flame` (on the pet) + `pet_bennu_embers` (on each ally). Floating labels (`+25 ENERGY`, `SPD ▲`) are the engine's. Review sheet: `art/wip/pet_skills.png`.

| Pet | Skill | Animation | Readability |
|---|---|---|---|
| Sacred Scarab | Shield front row 10% | The scarab **rolls a golden sun-ball** across the front row, leaving a gold shield rim on each | Upgraded |
| Odin's Ravens | +25 Energy to one ally | **Two ravens swoop** to the ally and drop a glowing rune; `+25 ENERGY` | Upgraded |
| Pegasus Foal | Heal lowest-HP 15% | Pegasus flies over, a **feather drifts down** onto the ally → heal burst + plus signs | Strong |
| Cerberus Pup | 3 bites of 80% | Three quick **bite** effects (base: bite) on 3 enemies, one per head | Strong |
| Sleipnir Foal | +30% SPD all 4 s | Sleipnir **gallops across the squad** leaving wind streaks; `SPD ▲` and speed lines on all allies | Upgraded |
| Bennu Chick | Heal all 6% + cleanse 1 | The bennu bird **bursts into gentle flame** and gold embers fall on all allies; debuff icons burn away | Strong |

## 5. Status overlays and general effects

| Effect | Look |
|---|---|
| Stun | **Made:** 3 gold stars orbiting over the head (`status_icons/icon_stun_8f.png`) |
| Freeze | **Made** (`st_freeze`): ice crust and crystals + the stun stars icon |
| Petrify | **Made** (`st_petrify`, one-shot; the engine then keeps the grey tint) |
| Slow | **Made:** frost mist and specks (`st_slow`) + snowflake icon |
| Silence | **Made:** sealed-mouth bubble icon |
| Burn | **Made** (`st_burn`) |
| Poison | **Made** (`st_poison`) |
| ATK / DEF down | **Made:** red down-arrow icon + floating label |
| ATK / SPD up | **Made:** gold up-arrow icon + floating label |
| Taunt | **Made** (`st_taunt`): red outline pulse and ground ring |
| Shield | **Made** (`st_shield`, gold; the engine recolours it per source: bronze, lapis, ice) |
| Heal | **Made** (`fx_heal`) |
| Cleanse | **Made** (`fx_cleanse`) |
| Revive | **Made** (`fx_revive`, owner 2026-12-13: an angel descends). A winged spirit of light (`fx_revive/revive_angel.png`, Pro model, candidate 2 of 4) descends from above over the fallen unit in 0.45 s, hovers while gold light pours from her palms (sky beam, falling feathers, gold ground ring, rising halos), the unit flashes white and stands up, then she rises and fades (about 1.6 s). The engine moves the angel; the effect pack is the light. Used for the ad revive (one angel per fallen unit), Oracle's Foresight and the Einherjar Warlord. Valkyrie's own revive passive uses the same light, but the Valkyrie herself swoops in instead of the angel. Preview: `art/wip/revive_preview.gif` |
| Death | Enemies: **made** (`fx_death_enemy`, burst into pixels); allies: fade to grey and kneel (engine) |
| Shiny | **Made** (`assets/vfx/shiny_sparkle/`) |
| Level up (in battle) | **Made** (`fx_level_up`) |

## 6. Bosses and Elites

Every boss mechanic has a **2-second warning** (red glow on the boss + a ground marker where it will hit) and its own effect.

**All made** (2026-12-13). Warnings: `fx_boss_glow` (red outline pulse, loops on the boss) and `fx_warn_marker` (red ground ring, loops on the target). Medusa `boss_medusa_gaze` (v2, owner 2026-12-13: a straight green beam from her eyes with stone flashes on the targets, then `st_petrify`); Kronos `boss_kronos_devour` (giant violet clock spinning backwards behind him) + `fx_energy_drain` on each ally, `boss_titan_rise`; Fenrir `boss_fenrir_bite`, `boss_fenrir_enrage` (flame aura, broken chains fly off); Ymir `boss_ymir_snowstorm` (loops) then `ult_rime_wrath` spikes on the back row; Sobek `boss_sobek_roll` (crocodile rises in a whirlpool; the "BREAK IT!" bar is UI); Apep `boss_apep_eclipse` (black sun slides in; the engine darkens the screen to 40%); Humbaba `boss_humbaba_radiance` (loops) / `boss_radiance_break` / `boss_radiance_regrow`; Tiamat reuses `proc_spawn_pool` and `ult_primordial_flood` at boss size; Typhon `boss_typhon_bolt` per ally; Bull of Heaven `boss_bull_paw` then `boss_bull_impact`; Elites `elite_enrage`, `elite_rally` (war horn + ring), `elite_venom`, Guard reuses `st_shield`. Review sheets: `art/wip/boss_effects_1..4.png`.

| Boss | Mechanic | Warning → effect |
|---|---|---|
| Medusa | Stone Gaze: petrify front row | Her eyes glow green, a green cone marks the front row → gaze beam, front row turns to stone |
| Kronos | Devour Time: −30 Energy all | A giant clock appears behind him and spins backwards → Energy motes are sucked out of every ally into his mouth |
| Kronos (50%) | Summons 2 Titans | Ground cracks, Titans climb out |
| Fenrir | Bite lowest-HP; enrage at 50% | Red target mark → huge bite (base: bite_side); enrage: red aura, broken chain links fly |
| Ymir (boss) | Endless Winter; freezes back row at 50% | Snowstorm sweeps the screen (slow overlays) → ice spikes under the back row |
| Sobek | Death Roll | Water swirl under a unit → crocodile jaws drag it into a spinning whirlpool; a "BREAK IT!" bar fills as you deal damage |
| Apep (boss) | Eclipse: darkness, healing −50% | A black sun slides over the sky, the screen darkens to 40%, heals turn grey |
| Humbaba | Seven Radiances | 7 fiery rings orbit him; each shatters with a flash when a layer breaks; one regrows with a glow |
| Tiamat (boss) | Spawns Chaos Monsters; Primordial Flood | Dark pools → monsters rise; the flood is the Tiamat ultimate at boss size |
| Typhon (raid) | Storm Front: 100% all, stun 1 | Storm clouds roll in, lightning on every ally, one gets stun stars |
| Bull of Heaven (raid) | Charge: stun front 2 s | The bull paws the ground (dust), charges across, front row knocked down |
| Elites | Enrage / Guard / Rally / Venom | Red aura / gold shield rim / red war-horn ring on allies / green drips on its weapon |

## 6b. Skin effect sets (made)

A skin uses the god's own effects recoloured by `art/tools/skin_vfx.py` (one hue band moved to the skin's colour; whites, greys and outlines kept). Files: `assets/vfx/skin_<skin>/<effect>/`, same pack layout as the original minus the with-sprite clip. The engine plays the skin folder when the unit wears the skin, otherwise the normal one.

| Skin | Effects recoloured | Colour |
|---|---|---|
| Storm Tyrant Zeus | `ult_aegis_storm`, `proj_zeus_bolt`, `proc_zeus_chain` | Blue lightning → violet |
| Ragnarök Thor | `ult_thunderstrike`, `fx_thor_arc`, `melee_thor`, `proc_mjolnir_return` | Blue lightning → red-orange |
| Sun-Forged Ra | `ult_solar_flare`, `fx_sun_smite`, `proj_ra_chakram` | Gold → molten orange |
| Queen of Heaven Ishtar | `ult_star_rain`, `fx_ishtar_portal`, `fx_ishtar_return`, `proj_ishtar_star` | Red-orange → gold, violet → lapis |
| Rune-Bound Loki | `ult_loki_mischief`, `proj_loki_dagger`, `proc_loki_dodge` | Green → violet |

## 7. Count

| Group | Effects | Made |
|---|---|---|
| Ultimates (own effects plus helper overlays such as the clock and lion emblem; evolved forms get their own versions) | 53 | 53 |
| Passive procs | 9 (+3 reused) | 9 |
| Basic-attack pieces (13 melee strikes + 9 melee evolution strikes, 13 unit projectiles, 9 generic projectiles, 6 hit sparks) | 50 | 50 |
| Pet skills | 8 | 8 |
| Status overlays and general | 17 | 17 |
| Boss and Elite mechanics (incl. the two warning effects) | 20 | 20 |
| Ymir ice dome (`st_ice_dome` loop while the shield lasts, `fx_ice_dome_break` when it ends; `fx_ymir_roar` v2 builds it) | 2 | 2 |
| The Völva, Season 1 (ultimate cast, enemy and ally pieces, Mark sigil, rune bolt) | 5 | 5 |
| Skin effect sets (recoloured copies, 5 skins) | 17 | 17 |
| **Total** | **181** | **181** |

# AI Prompt Sheet (PixelLab) — Pantheon Legends: Idle RPG

**Status:** **Approved v1.1** · 2026-12-12 (v1.1: UI kit and element/role icons moved to PixelLab, §9b). v1.0 approved from draft v0.2. v0.2: Pro model at the new sizes, static sprites, effects via the VFX workbench, landscape backgrounds, budget estimate.
**Tool:** [PixelLab](https://pixellab.ai), **run by Claude through PixelLab's MCP server** (registered in the user-level Claude Code config, never in this folder); the owner reviews and approves results. The web editor steps in §2.1 remain the manual fallback.
**Implements:** `art/style-guide.md` (B1); roster from `GDD.md` §5 and enemies and bosses from `design/combat-balance.md` §9–11
**Feeds:** `art/asset-manifest.md` (B3), `assets/LICENSES.md` (provenance)

Every AI-generated asset starts from a prompt in this file. The **prompt ID** (e.g. `U-ZEUS`) goes into the provenance log, so each final sprite can be traced back to its prompt.

---

## 1. Ground rules

### 1.1 Banned in every prompt
- **Franchise, studio, product and artist names:** Marvel, Disney, God of War, Kratos, Hades (the game), Smite, Age of Mythology, Assassin's Creed, Percy Jackson, Fate, Final Fantasy, Overwatch, any film or actor name, any living or historical artist name.
- **"In the style of …"** anything. The style comes only from our reference sheet and these templates.
- Text, logos, letters, watermarks, UI elements.
- Gore and blood (the game targets a broad age rating, GDD §14).

### 1.2 Look-alike guards
Some myth figures have famous modern versions. Their entries below say what to **avoid** (for example Thor's red cape and winged helmet). If a result still resembles a known character, discard it, don't fix it.

### 1.3 Ownership
- PixelLab's terms (updated 2025-11-23) say the user owns what they create, forbid using outputs to train other models, and refer to the Open RAIL-M license. The compliance pack (D1) confirms the license text before launch.
- Hand-finishing every asset (style guide §10) is what makes it ownable. Never ship a raw generation.

---

## 2. PixelLab tools we use

Claude runs these through PixelLab's MCP server and the owner approves the results. Costs are PixelLab's own (checked 2026-12-12) and are per call.

| Job | PixelLab tool | Size generated | Cost per call | Why |
|---|---|---|---|---|
| Units and enemies (96 × 96) | **Create image (Pro)** with PL-49 as `palette` and the style sheet as style image (`style_copy`: outline, detail, shading) | 96 × 96 | 10 generations, **4 candidates** | Best detail; matches the look target |
| Story bosses (192 × 192) | **Pro**, same settings | 192 × 192 | 10 generations, 1 candidate | — |
| Raid bosses (256 × 256) | **Pro**, same settings | 256 × 256 | 10 generations, 1 candidate | — |
| Pets (48 × 48) | **Pro**, same settings | 48 × 48 | 10 generations, **25 candidates** | Small canvases return many options |
| Battle backgrounds (800 × 360) | **Pro**, `no_background: false`, PL-49 palette | **792 × 336** (the widest canvas it allows) | 25 generations, 1 candidate | Then extend the calm floor 24 px down and 4 px at each side by hand or with Inpaint |
| Effects (hits, projectiles, auras, ultimates) | **VFX workbench** (`vfx_workbench`), built from tuned parts and exported as a sprite sheet | Per style guide §5.2 | **Free for subscribers** | Animated effects are the only animated art |
| Comic panels (320 × 180) | **Pixflux** first; **Pro** (344 × 192, cropped) for key panels | 320 × 180 | 1 or 10 generations | Cheap drafts, Pro where it matters |
| Icons (32 × 32) | **Pixflux** with PL-49 forced | 32 × 32 | 1 generation | Small icons always need hand cleanup anyway |
| Fixes | **Inpaint** (`inpaint_image`) | — | Small | Repair hands, weapons, faces without regenerating |

**Pro has no facing control.** Units must face right and enemies left; a sprite that comes out facing the wrong way is mirrored, then its highlights are checked (style guide §3 rules).

**Budget estimate for launch:** about **2,000–2,300 generations** (units ~570, enemies ~270, Story and Raid bosses ~240, pets ~80, backgrounds ~525, comic panels ~150, icons ~100, UI kit ~60–100, §9b), assuming 1–2 tries per asset. Backgrounds are the biggest item; a fourth chapter scene or fewer variants changes it most. The trial plan (40 generations) covers only the style tests.

**Fixed settings**

| Setting | Value |
|---|---|
| Palette | PL-49 as hex colours (`art/palette/pl49.hex`), `palette_name: "PL-49"`; Pixflux takes `art/palette/pl49.png` as its colour image |
| Style image (Pro) | The style v2 anchors: `art/anchors/anchor_god_zeus_128.png` (Mortal to God) or `art/anchors/anchor_primordial_kronos_128.png` (Primordial), style guide §1 |
| Background | Transparent for characters, pets and icons; opaque for backgrounds and panels |
| Seed | Note the seed of every keeper in the provenance log, so it can be regenerated |

### 2.1 Manual fallback (web editor)

If the MCP route is unavailable, the same tools are in PixelLab's **web editor** (pixellab.ai/editor, desktop browser). Load `pl49.hex` as the palette with **Force colors** on, use **Create image (Pro)** or **Pixflux** with the templates in §4, fix with **Inpaint**, hand-finish against style guide §10, export one PNG per character, and log prompt ID, seed, date and edits in `assets/LICENSES.md`.

**Test results (2026-12-12, trial plan):** every output stayed 100% inside PL-49. Pixflux at small sizes lost detail (a 33 px Hoplite lost its face and spear); the **Pro model at 96 × 96** gave the target detail (`art/wip/ref_zeus_pro_c1`–`c4`). Pro at 344 × 192 gave the target background style (`art/wip/ref_bg_othrys_pro_v1.png`). Facing is not reliable; mirror as needed. Ground shadows sometimes appear and are removed in the finish pass.

---

## 3. Step 0: the style reference sheet (do this first)

The style sheet is the anchor for everything else (style guide §11). Make it with Pro, hand-finish it, and get it **approved by the owner before any batch work**.

| ID | Canvas | Prompt (unit, enemy and boss templates from §4) |
|---|---|---|
| `REF-HOPLITE` | 96 × 96 | Unit template with `U-HOPLITE` |
| `REF-ZEUS` | 96 × 96 | Unit template with `U-ZEUS`. Look target: `art/wip/ref_zeus_pro_c3.png` |
| `REF-MINOTAUR` | 96 × 96 | Enemy template with `E-MINOTAUR` |
| `REF-MEDUSA` | 192 × 192 | Boss template with `B-MEDUSA` |
| `REF-BG` | 792 × 336 → 800 × 360 | Background template with `BG-OTHRYS-B`. Look target: `art/wip/ref_bg_othrys_pro_v1.png` |

Assemble the four finished sprites on the background (feet rows per style guide §2) into a style sheet for review (superseded in style v2 by the anchors in `art/anchors/`). **Approval gate:** the owner signs off the sheet before Step 1.

---

## 4. Locked prompt templates

> **Units use style v2 (owner-approved 2026-12-12).** The unit template, tier details and per-unit descriptions below are replaced by `art/prompts/roster_v2.json` (prefix + description + tier suffix), generated with `create_image_pro` at **128 × 128**, PL-49 palette, `style_copy` = outline, detail, shading, and the style anchor from `art/anchors/` (Zeus for T1–T4, Kronos for T5). For units, the words "anime" and "chibi" are **removed from the negative list**. Enemies, bosses, pets and backgrounds keep the templates below until their own style test.

Fill the `{…}` parts from the tables in §5–§8. Keep the style words as written so every asset matches.

**Unit (T)**
```
highly detailed pixel art game hero character, full body, side view facing right, dynamic battle-ready action pose, {DESCRIPTION}, {ACCENT} colour accents, {TIER DETAIL}, heroic non-anime face, bold dark outline, rich detailed shading with bright highlights lit from top left, vibrant colours, no ground shadow, transparent background
```

**Enemy (E)**
```
highly detailed pixel art game enemy, full body, side view facing left, aggressive action pose, {DESCRIPTION}, {ACCENT} colour accents, bold dark outline, rich detailed shading lit from top left, no ground shadow, transparent background
```

**Boss (B)**
```
highly detailed pixel art boss monster, full body, side view facing left, menacing pose, {DESCRIPTION}, large imposing silhouette, bold dark outline, rich detailed shading with bright highlights lit from top left, no ground shadow, transparent background
```

**Pet (P)**
```
detailed pixel art small companion creature, floating, side view facing right, {DESCRIPTION}, cute but heroic, bold dark outline, detailed shading lit from top left, transparent background
```

**Background (BG)**
```
detailed pixel art 2D side-view game battle stage background, full-bleed wide scene with no border, {SCENE}, large detailed set pieces framing the left and right edges, an open view in the middle, layered distant silhouettes, {SKY}, a wide flat calm {FLOOR} seen from a slight top-down angle filling the entire lower half of the image, the floor's back edge at the middle of the image, all buildings, steps and braziers standing behind that edge, only a few small details on the floor, warm glowing light sources, bold clean pixel clusters, flat 3 to 4 tone shading, minimal dithering, rich saturated colours, no characters, no text
```

**Effect (VFX workbench brief)**
```
{EFFECT}, {ELEMENT} colours from PL-49, {SIZE}, {FRAMES} frames at {FPS} fps, release on frame {KEY}
```

**Negative / avoid (all):** `anime, chibi, big shiny eyes, realistic, photo, 3d render, gradient, blur, glow filter, text, letters, logo, watermark, blood, gore, border, frame`

**Tier detail** (style guide §4):

| Tier | `{TIER DETAIL}` |
|---|---|
| T1 Mortal | `plain practical gear` |
| T2 Hero | `one ornate accent piece` |
| T3 Demigod | `flowing cape and a glowing weapon` |
| T4 God | `ornate gold trim and a soft divine glow` |
| T5 Primordial | `dark violet primordial aura` |

**Accents** (style guide §3): Greek `gold and marble white` · Norse `iron grey and ice blue` · Egyptian `sandstone and turquoise` · Mesopotamian `lapis blue and bronze`.

---

## 5. Units (36 static sprites, 96 × 96: 24 summonable + 12 evolved forms, plus the event Perseus line in §5.5)

### 5.1 Greek

| ID | Unit | `{DESCRIPTION}` | Signature shape | Avoid |
|---|---|---|---|---|
| `U-HOPLITE` | Spartan Hoplite (T1) | `young Spartan hoplite, bronze Corinthian helmet with a side-to-side red-orange crest, linen cuirass, large round bronze shield, short spear` | Round shield | Bare chest, red cape (film look) |
| `U-SPCHAMP` | Spartan Champion (T2) | `veteran Spartan champion, bronze muscled breastplate, taller crest, round shield with a gold rim, spear with a bright tip` | Round shield, tall crest | Same |
| `U-COLOSSUS` | Bronze Colossus of Sparta (T3) | `living bronze statue warrior shaped like a Spartan hoplite, riveted bronze body, glowing eyes, huge round shield` | Statue body | Robot or mech look |
| `U-ODYSSEUS` | Odysseus (T2) | `clever bearded sailor-king, conical felt traveller's cap, sea-blue cloak, bow on his back, holding a small wooden horse figurine` | Cap and horse figurine | — |
| `U-HERACLES` | Heracles (T3) | `muscular bearded hero wearing a lion pelt as hood and cape, the lion's jaws framing his face, heavy olive-wood club` | Lion hood, club | Ash-white skin, red body tattoo, shaved head (game look); cartoon film look |
| `U-HERACLES-A` | Heracles, Ascended (T4) | `same hero ascended to godhood, lion pelt shining gold, laurel wreath, club bound with gold bands` | Gold lion hood | Same |
| `U-ATHENA` | Athena (T4) | `warrior goddess, tall-crested helmet pushed up on her head, cape with a round gorgon-face emblem, round shield, spear, small owl on her shoulder` | Owl, crest | — |
| `U-ZEUS` | Zeus (T4) | `king of the gods, tall and broad-shouldered, flowing storm-grey hair and full curled beard, stern noble face, white robe with a gold key-pattern border, gold shoulder guards and bracers, gold laurel crown, gripping a large jagged crackling lightning bolt` | Thunderbolt | Specific film or game Zeus designs |
| `U-KRONOS` | Kronos (T5) | `towering elder Titan, hooded robe patterned like a night sky, curved harvest sickle, small hourglass at his belt` | Sickle | Grim Reaper skeleton |

### 5.2 Norse

| ID | Unit | `{DESCRIPTION}` | Signature shape | Avoid |
|---|---|---|---|---|
| `U-SHIELDM` | Shieldmaiden (T1) | `young Norse shieldmaiden, braided hair, wool tunic over mail, round wooden shield painted with knotwork, short spear` | Painted round shield | Horned helmet |
| `U-SHJARL` | Shield-Jarl (T2) | `seasoned Norse jarl, fur mantle, iron-rimmed shield with a silver boss, arm rings` | Fur mantle | Horned helmet |
| `U-EINHERJAR` | Einherjar Warlord (T3) | `chosen warrior of the hall of the slain, gilded mail, faint spectral gold outline, broad shield and axe` | Spectral outline | Horned helmet |
| `U-SIGURD` | Sigurd (T2) | `young dragon-slayer, sword with a blue-white edge, dragon-scale bracers, red-gold hair, green cloak` | Bright sword | — |
| `U-VALKYRIE` | Valkyrie (T3) | `armoured battle maiden, white swan-feather cloak, long spear, mail coat, braided hair` | Feather cloak | Winged helmet; superhero armour |
| `U-VALKYRIE-Q` | Valkyrie Queen (T4) | `queen of the valkyries, gold swan-feather mantle, silver circlet crown, spear of light` | Gold feather mantle | Same |
| `U-THOR` | Thor (T4) | `red-bearded thunder god with braided beard, short-handled iron war hammer, iron gauntlets, broad power belt, goat-fur cloak` | Short hammer | **Red cape, winged helmet, clean-shaven or blond look (superhero film)** |
| `U-LOKI` | Loki (T4) | `lean trickster god with a sly grin, two-tone cloak of fire orange and deep violet, serpent-shaped bracelet, mismatched eyes, flickering flame in one hand` | Two-tone cloak | **Green-and-gold outfit, long curved horns (superhero film)** |
| `U-YMIR` | Ymir (T5) | `colossal primordial frost giant made of rime ice, long frozen beard, glowing blue cracks across his body` | Ice cracks | — |

### 5.3 Egyptian

| ID | Unit | `{DESCRIPTION}` | Signature shape | Avoid |
|---|---|---|---|---|
| `U-MEDJAY` | Medjay Archer (T1) | `Nubian desert archer with dark skin, white linen kilt, leather bracer, composite bow, ostrich feather in a headband` | Bow and feather | — |
| `U-MEDJAY-C` | Medjay Captain (T2) | `Nubian archer captain, bronze-plated bracers, turquoise headband, red captain's sash` | Sash | — |
| `U-MEDJAY-S` | Sun-Blessed Medjay (T3) | `sun-blessed archer, sun-disk emblem on the chest, gold-tipped arrows, warm solar glow on the bow` | Sun disk | — |
| `U-SETNE` | Setne Khamwas (T2) | `scholarly sorcerer-prince, shaved head with a single side braid, white robe with a turquoise collar, holding a glowing papyrus scroll` | Glowing scroll | — |
| `U-SPHINX` | Sphinx (T3) | `guardian sphinx with a lion body and a calm human face, striped royal headdress, sandstone colouring, crouched on four legs` | Headdress | — |
| `U-SPHINX-G` | Great Sphinx of Giza (T4) | `great sphinx, larger and grander, gold-and-lapis striped headdress, faint storm-yellow glow in the eyes` | Same | — |
| `U-ANUBIS` | Anubis (T4) | `jackal-headed god with black fur, gold broad collar, white kilt, holding a set of balance scales` | Jackal ears, scales | Superhero or sci-fi film designs |
| `U-RA` | Ra (T4) | `falcon-headed sun god wearing a red-gold sun disk circled by a cobra, staff with a forked base, gold and red robes` | Sun disk | — |
| `U-APEP` | Apep (T5) | `giant rearing chaos serpent, dark river-blue scales, glowing violet eyes, coils raised to strike` | Rearing coils | — |

### 5.4 Mesopotamian

| ID | Unit | `{DESCRIPTION}` | Signature shape | Avoid |
|---|---|---|---|---|
| `U-PRIESTESS` | Priestess of Uruk (T1) | `temple priestess, layered tufted wool skirt, lapis bead necklace, holding a small smoking incense burner` | Incense burner | — |
| `U-PRIESTESS-H` | High Priestess of Inanna (T2) | `high priestess, eight-pointed star diadem, lapis tiara, layered skirt` | Star diadem | — |
| `U-ORACLE` | Oracle of the Ziggurat (T3) | `veiled oracle holding a clay tablet with glowing wedge-shaped marks, lapis veil` | Glowing tablet | Readable text on the tablet |
| `U-ENKIDU` | Enkidu (T2) | `wild man covered in shaggy hair, animal-skin loincloth, bull horn tied at his belt, bare fists` | Shaggy mane | — |
| `U-GILGAMESH` | Gilgamesh (T3) | `king-hero with a curled square black beard, royal headband, bronze axe, short sword at his hip, holding a lion cub under one arm` | Square beard, lion cub | **Gold armour and blond hair (anime franchise look)** |
| `U-GILGAMESH-K` | Gilgamesh, King of Uruk (T4) | `the same king crowned, lapis-and-gold royal robe, horned crown of divinity, bronze axe` | Horned crown | Same |
| `U-ISHTAR` | Ishtar (T4) | `goddess of love and war, eight-pointed star above her head, feathered wings folded down, bow and quiver, lapis jewellery` | Star and wings | **Black twin-tail hair (anime franchise look)** |
| `U-MARDUK` | Marduk (T4) | `storm king god, tall feathered crown, holding a net and a curved thunder weapon, shield with a dragon emblem` | Net and crown | — |
| `U-TIAMAT` | Tiamat (T5) | `primordial sea-dragon mother, curved horns, long serpent body, swirling deep blue and violet waters around her` | Horns and waters | — |

### 5.4b Guide (not a unit, `design/ftue.md` §2)

| ID | Character | `{DESCRIPTION}` | Avoid |
|---|---|---|---|
| `G-PYTHIA` | Pythia, the Oracle of Delphi (96 × 96 sprite, plus a 64 × 64 head-and-shoulders portrait cropped from it) | `veiled oracle priestess of Delphi seated on a bronze tripod, white and gold robes, laurel sprig in one hand, faint violet vapour rising around her, calm all-seeing eyes` (unit template, Greek accents, God-tier detail) | Glowing-eyed horror look |

### 5.5 Event unit (first event, GDD §9.5)

| ID | Unit | `{DESCRIPTION}` | Avoid |
|---|---|---|---|
| `U-PERSEUS` | Perseus (T3, limited) | `young hero with a polished mirror shield, winged sandals, curved sword, leather satchel` | — |
| `U-PERSEUS-G` | Perseus, Gorgon-Slayer (T4) | `the same hero triumphant, gold-trimmed mirror shield, winged sandals glowing, satchel sealed with snakes` | Showing a severed head (gore) |

### 5.6b Season unit (Season 1 Pilgrimage Pass)

| ID | Unit | `{DESCRIPTION}` | Avoid |
|---|---|---|---|
| `U-VOLVA` | The Völva, Seeress of Hel (T3, season) | `hooded Norse seeress, deep violet and black cloak with silver knotwork, tall iron rune staff topped with a glowing violet orb, a black raven on her shoulder, pale glowing eyes under the hood, violet seidr smoke curling at her feet, silver bead braids` | Witch hats, skulls, any real-world religious symbols; the Valkyrie's wings and armour |

### 5.6 Ultimate effects per unit

Characters have no animation frames (style guide §5). Each unit and evolved form gets one **ultimate effect** built in the VFX workbench, described from its ultimate in combat spec §9. Example, Zeus: `a jagged lightning bolt hurled from above strikes the target, white-gold flash and spreading sparks, Storm colours, 192 × 192, 10 frames at 14 fps, release on frame 6`. Ultimates of the same kind share one base effect recoloured per element; `art/asset-manifest.md` (B3) lists which ones are shared.

---

## 6. Enemies and bosses

### 6.1 Regular enemies (96 × 96, facing left)

| ID | Enemy | `{DESCRIPTION}` |
|---|---|---|
| `E-MINOTAUR` | Minotaur (Othrys) | `minotaur with a brown bull head and large curved horns, bronze armbands, double-headed bronze axe, muscular` |
| `E-SATYR` | Satyr Piper (Othrys) | `goat-legged satyr playing panpipes that puff small fireballs` |
| `E-HARPY` | Harpy (Othrys) | `winged harpy with feathered arms and talons, storm-grey feathers` |
| `E-CYCLOPS` | Cyclops (Othrys) | `one-eyed cyclops smith, leather apron, huge hammer` |
| `E-TITAN` | Titan Brute (Kronos's summon) | `hulking young Titan in cracked stone armour` |
| `E-DRAUGR` | Draugr (Ginnungagap) | `frost-covered undead warrior with a rusted sword, blue glowing eyes` |
| `E-FROSTHURL` | Frost Giant Hurler (Ginnungagap) | `frost giant throwing chunks of ice` |
| `E-FROSTWOLF` | Frost Wolf (Ginnungagap) | `lean white wolf with icy breath and crackling fur` |
| `E-TROLL` | Troll (Ginnungagap) | `mossy mountain troll with a tree-trunk club` |
| `E-MUMMY` | Mummy (Amduat) | `linen-wrapped mummy soldier with a bronze khopesh sword` |
| `E-SERPPRIEST` | Serpent Priest (Amduat) | `hooded priest with a snake-headed staff dripping green poison` |
| `E-SCARAB` | Scarab Swarm (Amduat) | `swarm of glowing fire-orange scarab beetles in a cloud shape` |
| `E-JACKAL` | Jackal Guard (Amduat) | `jackal-headed temple guard with a spear and tall shield` |
| `E-GALLA` | Galla Demon (Apsû) | `gaunt underworld demon with clawed hands and tattered dark wings` |
| `E-SCORPMAN` | Scorpion-Man Archer (Apsû) | `scorpion-man with a human torso and scorpion tail, drawing a bow, gold rays around him` |
| `E-ANZU` | Anzu Bird (Apsû) | `lion-headed eagle with water-blue feathers` |
| `E-MUSH` | Mušḫuššu (Apsû) | `snake-necked dragon with lion forelegs and eagle hind legs, blue glazed scales` |
| `E-CHAOS` | Chaos Monster (Tiamat's summon) | `shapeless sea monster of dark water and teeth` |

Enemies are static sprites like units; their attacks use the shared hit, slash and projectile effects. Elites reuse these sprites (style guide §4).

### 6.2 Story bosses (192 × 192, facing left)

| ID | Boss | `{DESCRIPTION}` | Skill effect (VFX workbench) |
|---|---|---|---|
| `B-MEDUSA` | Medusa | `gorgon queen with a human face, many living green snakes for hair, long scaled green serpent tail instead of legs, bronze bracers and chest armour, glowing pale stone-grey eyes, bronze bow` | `eyes flare grey and a petrifying beam sweeps forward` |
| `B-KRONOS` | Kronos | `towering Titan king on a broken stone throne-step, night-sky robe, giant harvest sickle, hourglass glowing` | `slams the sickle and an hourglass shockwave spreads` |
| `B-FENRIR` | Fenrir | `monstrous black wolf with a broken chain on its neck, glowing yellow eyes` | `lunges with a crackling bite` |
| `B-YMIR` | Ymir | `colossal frost giant, frozen beard, ice-crusted shoulders` | `breathes a blizzard forward` |
| `B-SOBEK` | Sobek | `crocodile-headed river god with a heavy staff, green scales, gold collar` | `grabs forward and rolls` |
| `B-APEP` | Apep | `colossal chaos serpent rising from dark water, eclipse-black scales` | `opens its jaws and darkness swallows the light` |
| `B-HUMBABA` | Humbaba | `forest guardian giant with a face of coiled lines, seven glowing auras around him` | `auras pulse outward in rings` |
| `B-TIAMAT` | Tiamat | `primordial sea-dragon mother rising from swirling waters, curved horns` | `a flood wave surges forward` |

### 6.3 Raid bosses (256 × 256, facing left)

| ID | Boss | `{DESCRIPTION}` | Skill effect (VFX workbench) |
|---|---|---|---|
| `R-TYPHON` | Typhon (Raid I · Etna) | `storm giant with serpent coils for legs and many dragon heads on his shoulders, emerging from a volcano` | `storm clouds gather and lightning strikes the ground` |
| `R-BULL` | Bull of Heaven (Raid II · Uruk) | `colossal celestial bull with gold horns and star-speckled hide` | `paws the ground and charges` |

---

## 7. Pets (48 × 48, facing right)

| ID | Pet | `{DESCRIPTION}` | Skill effect (VFX workbench) |
|---|---|---|---|
| `P-PEGASUS` | Pegasus Foal | `tiny white winged foal with a gold mane` | `wings glow and a healing sparkle falls` |
| `P-CERBERUS` | Cerberus Pup | `small three-headed black puppy with violet eyes` | `all three heads bite forward` |
| `P-SLEIPNIR` | Sleipnir Foal | `small grey eight-legged foal with a storm-yellow mane` | `gallops in place with wind trails` |
| `P-RAVENS` | Odin's Ravens | `two small black ravens flying side by side` | `both ravens swoop and drop a glowing feather` |
| `P-BENNU` | Bennu Chick | `small fiery heron chick with flame-tipped feathers` | `spreads wings in a warm burst` |
| `P-SCARAB` | Sacred Scarab | `small turquoise scarab beetle pushing a gold sun-ball` | `sun-ball flashes into a shield` |
| `P-LAMASSU` (Egg II, later) | Lamassu Cub | `small winged bull cub with a human face and a curled beard, lapis wings` | `wings spread into a protective glow` |
| `P-MUSH` (Egg II, later) | Mušḫuššu Hatchling | `small blue snake-necked dragon hatchling` | `breathes a water spray` |

---

## 8. Backgrounds and comic panels

### 8.1 Battle backgrounds (800 × 360, three per chapter)

Background template (§4) with these parts. Main colours and scene list: style guide §8.3.

| ID | Scene `{SCENE}` | `{SKY}` | `{FLOOR}` |
|---|---|---|---|
| `BG-OTHRYS-A` | `a winding mountain path on a sacred Greek mountain with small marble shrines, olive trees and cypress trees, bronze braziers` | `indigo dusk sky with big stylized puffy clouds and early stars` | `dirt and stone path` |
| `BG-OTHRYS-B` | `a ruined white marble temple with tall fluted columns and a broken pediment on the left, marble columns and an olive tree on the right, glowing bronze fire braziers, warm lit doorways, layered purple mountains with a cliff-top sanctuary` | `deep indigo and violet sky with big stylized puffy clouds and a large pale moon` | `stone-paved plaza` (look target: `art/wip/ref_bg_othrys_pro_v1.png`) |
| `BG-OTHRYS-BOSS` | `the summit of a Titan mountain with a colossal broken stone throne and toppled giant statues, fire braziers` | `stormy violet sky with lightning in the distant clouds` | `cracked marble terrace` |
| `BG-GINNUNGAGAP-A` | `a frozen shore with carved rune stones and snow-covered pines, a longhouse with glowing windows` | `night sky with green and violet aurora` | `snow and ice` |
| `BG-GINNUNGAGAP-B` | `an ice-cliff canyon over a misty bottomless chasm, frozen waterfalls, rope bridges, torches` | `pale ice-blue sky with drifting snow clouds` | `frozen ledge of packed ice` |
| `BG-GINNUNGAGAP-BOSS` | `the great hall of a frost giant carved from glacier ice, giant pillars and an ice throne, blue braziers` | `dark sky seen through a broken ice roof, aurora` | `polished ice floor` |
| `BG-AMDUAT-A` | `a night riverbank with tall papyrus reeds, carved sandstone gates and obelisks, turquoise torches` | `deep turquoise night sky with stars` | `sandy riverbank` |
| `BG-AMDUAT-B` | `a golden sun-barque on a dark underworld river between colossal carved gates, glowing hieroglyph-like carvings without readable text` | `starry night sky with a faint sun glow on the horizon` | `stone river quay` |
| `BG-AMDUAT-BOSS` | `dark swirling waters with giant serpent coils rising in the distance, broken gate pillars, fire bowls` | `eclipse sky with a black sun and a gold ring` | `wet black stone` |
| `BG-APSU-A` | `a blue glazed-brick city gate with lion and bull reliefs at the water's edge, palm trees, bronze lamps` | `twilight lapis sky with puffy clouds` | `brick-paved waterside road` |
| `BG-APSU-B` | `sunken ziggurat terraces under deep clear water, bronze statues, shafts of light from above, swaying sea plants` | `rippling water surface far above` | `submerged stone terrace` |
| `BG-APSU-BOSS` | `the abyss before creation, swirling primordial waters of salt and sweet water, ruins dissolving into the deep` | `dark violet and blue swirling void` | `pale stone platform in shallow glowing water` |
| `BG-ETNA` | `a volcano crater with lava cracks and black rock spires, a giant chained in the distance` | `storm clouds lit red with lightning` | `cooled black lava rock` |
| `BG-URUK` | `the walls of an ancient mud-brick city with blue glazed gates and towers at dusk, banners` | `orange-gold dusk sky with long clouds` | `packed earth road` |

After generation: extend the floor 24 px down and 4 px at each side, check that the middle 640 px holds everything important, **run the ground-line check** (style guide §8.1: no step, ledge or wall base crossing the feet rows at y 258 and y 282; the floor starts no lower than y 236), and hand-finish (style guide §10). The first Othrys test (`art/wip/ref_bg_othrys_pro_v1.png`) fails this check: its floor starts at 77% height, so fighters stood on the temple steps.

### 8.2 Comic panels (26 at launch, intros only, 320 × 180, shown at 2×; on hold, not generated yet)

- **Template:** `pixel art comic panel, wide cinematic landscape composition, {SCENE}, dramatic lighting from top left, bold dark outline, detailed 3 to 4 tone shading, no text, no speech bubbles, no border`
- Draft every panel with Pixflux (1 generation); redo the key panels (chapter intros, major bosses) with Pro at 344 × 192, cropped to 320 × 180.
- **Per-panel `{SCENE}` lines are written with the story script** in `design/strings.md` (A5), since the scenes come from the dialogue. That doc adds them here as `PANEL-CH1-INTRO-01` … before panel generation starts.

---

## 9. Icons (Pixflux 32 × 32, then hand-cleaned)

**Template:** `pixel art game icon, single object centred, {OBJECT}, bold dark outline, 3-tone shading lit from top left, transparent background`

| Group | Objects |
|---|---|
| Elements (24 × 24 and 16 × 16, PixelLab from the style guide §7 shapes, hand-cleaned) | Flame, Tide, Storm, Divine, Abyss |
| Roles (24 × 24, PixelLab, hand-cleaned) | Crossed swords, orb, round shield, cross, wind swirl |
| Currencies (32 × 32) | Offerings (`glowing votive offering bowl with incense`), Gold (`stack of gold coins`), Ore (`chunk of bronze ore`), XP Scroll (`rolled parchment scroll with a ribbon`), Divine Essence (`glowing white essence droplet`), Ichor (`small vial of shining gold liquid`), Raid Ticket (`bronze token stamped with a horned helmet`), Fate Thread (`spool of glowing golden thread`), Eternal Dust (`pinch of glittering star dust`), Divine Core (`faceted glowing crystal core`), Beast Spirit (`small glowing paw-print spirit flame`), Friendship Points (`two clasped hands`), Event Points (`laurel token`) |
| Myth Sigils (32 × 32) | Greek owl coin, Norse knotwork rune stone, Egyptian scarab seal, Mesopotamian eight-pointed star seal |
| Myth Relics (32 × 32) | Ambrosia (`gold cup of ambrosia`), Golden Apple, Scarab Amulet, Tablet of Destinies (`small clay tablet with glowing marks`) |
| Legend Crests (32 × 32, one per line) | Shield crest (Hoplite), lion crest (Heracles), knotwork shield crest (Shieldmaiden), feather crest (Valkyrie), bow crest (Medjay), sphinx crest, star crest (Priestess), axe crest (Gilgamesh) |
| Gear (32 × 32) | Titanbane helm, cuirass and bracer (`storm-scarred bronze`); Lion-Gate helm, robe and bracer (`lapis and gold lion motifs`) |
| Pet egg (48 × 48, Pro) | Amduat Egg (`dark turquoise egg with gold sun markings`) |

The full icon list, with file names and status, is in `art/asset-manifest.md` (B3).

### 9b. UI kit (owner-approved 2026-12-12: generated in PixelLab, not by script)

Drawn on the **960 × 540 UI grid** (style guide §2, §9) and matched to `screens/01-home.png`. Use the approved style sheet as the style image; force PL-49; hand-finish; scripts then cut 9-slices and make colour variants.

| ID | Piece | Size | Prompt core |
|---|---|---|---|
| UI-COIN | Drachma-coin button base (one, recoloured per enamel by script) | 60 × 60 and 40 × 40 | `round ancient gold coin button, beaded gold rim, smooth coloured enamel centre, bevel lit from top left` |
| UI-ICON-* | Coin glyphs: crossed swords, Corinthian helmet, laurel wreath, two figures, speech bubble, pause, double chevron, "AUTO" laurel, star, envelope, crown, scroll, gem, chest, egg | 32 × 32 | `{OBJECT} emblem in gold and white, bold dark outline, for a round button` |
| UI-PLAQUE | Name plaque and panel frame (9-slice source) | 96 × 32, 96 × 96 | `bevelled gold frame plaque with small corner studs, dark navy inner panel, Greek key trim` |
| UI-MEDAL | Ultimate medallion rim, one per tier (recoloured), plus Energy-ring segments | 72 × 72 | `round medallion frame, thick metal rim, empty round window, segmented ring around it` |
| UI-PEDIMENT | Wave banner | 300 × 90 | `Greek temple pediment banner, gold gable with palmette, lapis panel, Greek key frieze, empty for text` |
| UI-TABLET | Currency tablet | 282 × 32 | `long gold-framed navy bar, three empty slots` |
| UI-ALTAR | Summon altar | 112 × 112 | `small marble altar with fluted plinth, gold brazier bowl holding a glowing violet summoning orb` |
| UI-FRIEZE-GR / NO / EG / ME | Living Frieze banners | 430 × 62 | Greek: `white marble frieze panel with dentils, gold Greek key band, column ends`; Norse: `carved grey runestone band with knotwork`; Egyptian: `painted sandstone tomb-wall band, turquoise and gold`; Mesopotamian: `glazed blue brick band with gold rosettes` |
| UI-RIBBON | Offer ribbon, boss banner | 170 × 22 | `red cloth ribbon banner with forked ends, gold edge` |

Budget: about 60–100 generations (Pro for the altar, pediment and friezes; Pixflux for the rest).

---

## 10. Generation order

| Batch | Contents | Gate |
|---|---|---|
| **0** | Style reference sheet (§3) | **Owner approves the sheet** |
| **1. Hook slice** | The 18 hook-slice units (GDD §15) and their ultimate effects, shared hit, slash and projectile effects, the 4 Othrys enemies and Titan Brute, Medusa and Kronos, the 3 Othrys backgrounds, element and role icons, core currency icons | Hook slice can be built and clipped |
| **2. Launch roster** | The remaining units and evolved forms (shinies need no art: colour swap script + engine sparkles) | — |
| **3. Chapters 2–4** | Enemies, bosses, the 9 backgrounds, Raid bosses and arenas, boss skill effects | — |
| **4. Pets and icons** | Pets and their skill effects, materials, gear, eggs | — |
| **5. Comic panels** | After `design/strings.md` adds the panel scenes | — |
| **6. Event** | Perseus line | Before the first event |

Every finished asset is checked against style guide §10 and logged in `assets/LICENSES.md` with its prompt ID.

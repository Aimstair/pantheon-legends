# Art Style Guide — Pantheon Legends: Idle RPG

**Status:** **Approved v2.0** · 2026-12-12 (v2.0: **character style v2**, chibi anime HD pixel art at 128 px with style anchors, owner-approved; §1, §4. v1.1: two grids with the 960 × 540 UI grid, UI look and PixelLab UI kit, ultimate presentation). v1.0 approved from draft v0.2. v0.2: landscape screen, detailed static 96 px sprites, engine motion, animated effects only, background style from the owner's references.
**Implements:** `GDD.md` v2.1 §12 (art direction), §5 (roster), §11 (screens); `design/combat-balance.md` §4 (formation), §11 (enemies, bosses)
**Feeds:** `art/prompts.md` (B2), `art/asset-manifest.md` (B3), `screens/` (B5), `design/ui-spec.md` (B6), `assets/` (B7)

Every asset in the game follows this guide. An asset that breaks a rule here is not final, whatever tool made it.

---

## 1. The look in one paragraph

**Characters (style v2, owner-approved 2026-12-12; supersedes the character part of the paragraph below):** **chibi anime-style HD pixel art.** Heroic chibi proportions (head to body about **1 : 3**), big expressive anime faces, full body in a **three-quarter view facing right**, a dynamic battle-ready pose. **Flat 2–3 tone cel shading**, minimal dithering, saturated colours. **Coloured outlines:** dark outlines on faces and hair; gold outlines on the cloth, armour and halos of Gods and Primordials. Every unit has one oversized signature item and a "gist", a single cool idea that reinvents the myth (Zeus is "the sky in person", Kronos is "the time-eater").

- **Style anchors** (every unit generation passes one as the style image): `art/anchors/anchor_god_zeus_128.png` for Mortals to Gods, `art/anchors/anchor_primordial_kronos_128.png` for Primordials. Showcase reference: `art/anchors/ref_showcase_zeus_256.png`.
- **Tier escalation:** Mortals plain gear, no glow · Heroes one ornate piece · Demigods one glowing detail and cloth in motion · **Gods** glowing eyes, gold outlines, a themed halo forming an emblem silhouette, sparkles · **Primordials (ascended)** same chibi body but more godlike: floating, eyes glowing with no pupils, a **large double halo**, floating themed debris (Kronos time shards, Ymir ice, Apep eclipse fragments, Tiamat water and eggs), a cloak or aura drifting upward.
- **Anime look, original characters:** no character may resemble an existing anime, game or film character (look-alike guards in `art/prompts.md` §1.2).
- Glow, bloom, sparkles and the floor circle in showcase moments are **engine effects** layered over the sprite (§5).

**Original v1 paragraph (still valid for enemies, bosses, backgrounds and UI):** **Richly detailed side-view pixel art** at the detail level of today's premium pixel gacha games: characters about **90 px tall** with dense shading clusters, flowing hair and cloth, ornate trim, a **bold dark outline**, light from the **top left** and **flat 3–4 tone shading** with no gradients or blur. Faces are heroic and non-anime. Gods look divine through **gold trim, glow and posture**. Characters are **single static sprites in a strong action pose**; the engine moves them, and only effects are animated. Stages are **wide framed scenes** with a calm floor (§8). Everything must read on a phone held sideways, and when the middle of the screen is cropped to 9:16 for a vertical clip.

**Tool:** all generated art comes from PixelLab, following `art/prompts.md`.

**Look targets (2026-12-12 tests):** `art/wip/ref_zeus_pro_c3.png` (unit detail) and `art/wip/ref_bg_othrys_pro_v1.png` (background style).

**Not this:** anime faces or proportions, realistic painting, soft airbrushed shading, mixed pixel sizes, or anything that resembles an existing game, film, anime or comic character or location (GDD §14, `art/prompts.md` rules).

---

## 2. Screen and scale

| Item | Value |
|---|---|
| Orientation | **Landscape** |
| Logical canvas | **640 × 360 px safe area**. The width grows up to **800 px** on wider phones (20:9); the height is always 360 |
| Scaling | Whole-number scaling only: ×3 on 1080-px-tall phones, ×2 on 720. Screens narrower than 16:9 (tablets) are letterboxed top and bottom with the menu backdrop colour (C1 defines this) |
| Pixel size | **Two grids.** The **world** (backgrounds, fighters, effects, damage numbers) uses the 640 × 360 grid: one art pixel = one world pixel, ×3 on a 1080p phone. The **UI** (HUD, panels, icons, frames, text) uses a finer **960 × 540 grid** over the same screen: one UI art pixel = 1.5 world pixels, ×2 on a 1080p phone. Nearest-neighbour only; positions are rounded to whole pixels of their own grid (owner-approved 2026-12-12) |
| Battle area | The whole screen. The background fills 800 × 360 and the HUD sits on top (GDD §11) |
| Battle layout | World grid 640 × 360. Fighting area y 56–287; the bottom HUD (ultimate medallions) covers y 287–360. Feet rows: back row **y 258**, front row **y 282** (moved up from 266/290 so feet land on open floor, §8.1). Squad on the left third, enemies on the right third, bosses centred in the right half. HUD layout and the UI's own pixel grid: `design/ui-spec.md` |

---

## 3. Master palette: PL-49

All game art uses only these 49 colours. The file is `art/palette/pl49.hex` (load it into Aseprite).

| Ramp | Colours (dark → light) | Used for |
|---|---|---|
| **Neutrals and outline** | `#0d0b14` `#1f1a2e` `#3a3350` `#5c5470` `#847c96` `#b3abc0` `#dcd6e4` `#ffffff` | Outline (`#0d0b14` only), marble, stone, metal highlights, UI panels |
| **Skin** | `#3d2219` `#6b3a2a` `#9c5a3c` `#c98a5e` `#e8b58c` `#f7dcc0` | All skin tones: each character uses 3 adjacent steps |
| **Gold** (Greek accent, divinity) | `#5e3d0f` `#9a6a1c` `#d4a02a` `#f2d065` `#fff2b3` | Greek trim, God-tier trim, UI gold, Divine element |
| **Iron and ice** (Norse accent) | `#2b3440` `#4a5868` `#7a8a9c` · `#3a6f9e` `#6fb2e0` `#bfe8ff` | Norse armour, frost, Tide highlights |
| **Sandstone and turquoise** (Egyptian accent) | `#7a5534` `#b8895a` `#e0c08f` · `#0f6b6b` `#22a8a0` `#7ee8d6` | Egyptian cloth, faience, desert |
| **Lapis and bronze** (Mesopotamian accent) | `#142a6b` `#2a4fb8` `#5c86e8` · `#5a2e14` `#8f5527` `#c4823e` | Glazed-brick blue, bronze armour |
| **Flame** | `#5c1414` `#a3261e` `#e0502a` `#ff9a3c` | Fire, blood-free hit flashes, Flame element |
| **Foliage** | `#1d3b22` `#2f6b34` `#5aa848` `#a8dc6a` | Plants, poison |
| **Abyss** | `#2a1240` `#52206e` `#8a3fb0` `#c98ce8` | Shadow magic, Abyss element, Primordials |

**Rules:**
- **Mirroring:** a sprite generated facing the wrong way may be mirrored. Check that highlights still sit on the top-left side and repaint them if not.
- **Outline:** `#0d0b14` around the outside of every sprite. Inner lines may use the darkest step of the local ramp (selective outlining).
- **Shading:** 3 tones per material (shadow, base, light), a 4th only for metal or gold highlights. Light comes from the top left.
- **No anti-aliasing** beyond hand-placed pixels from the palette. **No gradients, blur, glow filters or semi-transparency** in sprites. Glow is drawn with palette pixels. (The engine may add additive flash effects for ultimates, C2.)
- **Dithering:** only in backgrounds and comic panels, 2×2 checker only.
- **Pantheon accents:** each unit uses its myth's accent ramp for at least 20% of its coloured pixels, so the myth reads at a glance.

---

---

**Facing rule (2026-12-13):** every file in `assets/units/` faces right, with its weapon or shield pointed right; every file in `assets/pets/` faces right too (pets fly with the squad); every file in `assets/enemies/` and `assets/bosses/` faces left. The engine never has to guess: it draws units as stored on the squad side and enemies as stored on the enemy side, and mirrors only when a unit appears on the enemy side (PvP later).

## 4. Sprite sizes and framing

Every character is **one static PNG**: no idle, attack or death frames (§5).

| Asset | Canvas | Character height | Facing | Anchor (feet) |
|---|---|---|---|---|
| Units (all tiers, evolved forms), **style v2** | **128 × 128**, drawn on the **960 × 540 UI grid** in battle (×2 on a 1080p phone), so on screen they stay the same size as the old 96 px world sprites while carrying more detail | 110–124 px | Right (three-quarter) | Bottom centre (64, 125) |
| **Showcase sprite** (summon reveal, unit screen) | **256 × 256**, for every God and Primordial; Mortals to Demigods if credits allow (otherwise the 128 px sprite shown at 2×) | 220–245 px | Right (three-quarter) | Centre |
| Regular enemies | **128 × 128** (as made) | 80–120 px | Left | Same |
| Elites | Same sprite as the enemy, drawn at **1.5×** by the engine (nearest-neighbour), with a palette shift and aura (combat spec §11.2) | — | Left | Same |
| Story bosses | **192 × 192** | 150–186 px | Left | Bottom centre (96, 189) |
| Raid bosses | **256 × 256** | Fills the canvas; may be cropped by the screen edge on purpose | Left | Bottom centre (128, 253) |
| Primordials as Story bosses | Their own **192 × 192** boss sprite (Kronos, Ymir, Apep, Tiamat), separate from their 128 × 128 unit sprite | — | Left | — |
| Pets | **64 × 64** (as made) | 52–62 px | Right | Floating: centre at (32, 36) |
| Chaos Spawn (Tiamat's minion) | 96 × 96 | 48 px | Right | Same as units |

- **3 px empty margin** on every side, so outlines never touch the edge.
- **Action-ready pose:** because the sprite never changes, it must already look like it's fighting: weapon raised or held forward, weight on the front foot, cloth and hair in motion. No neutral standing poses.
- **No ground shadow** in the sprite; the engine draws a shared shadow ellipse.
- **Silhouette test:** each unit must be recognisable as a solid black shape at actual size. Every unit needs one signature shape (Hoplite's round shield, Thor's hammer, Anubis's ears, Tiamat's horns).
- **(v1, superseded for units by §1 tier escalation) Tier reads through detail, not size:** Mortals have plain gear; Heroes add one ornate piece; Demigods add a cape or weapon glow; Gods have gold trim and a glow drawn in palette pixels; Primordials have an Abyss-ramp aura.

---

## 5. Motion (engine) and effects (the only animated art)

### 5.1 Engine motion

The engine moves the static sprites. These are the defaults; the combat engine doc (C2) owns the final timings.

| Moment | What the engine does |
|---|---|
| Idle | Bob 2 px up and down over 1.2 s, each unit offset so they don't move in sync. Bosses: 3 px over 2 s |
| Melee attack | Dash to 24 px from the target in 120 ms, 1-frame squash, damage lands on arrival, hit effect, slide back in 200 ms |
| Ranged attack | Lunge 8 px forward, the projectile effect flies to the target, damage lands on impact |
| Hit | 60 ms white flash (sprite drawn in `#ffffff`), 4 px knockback |
| Critical hit | Hit plus a 2 px screen shake for 120 ms and a gold damage number |
| Death | 3 white flashes over 300 ms, then a dissolve into palette-coloured particles over 400 ms |
| Ultimate | See GDD §4.8. Manual tap: hit-stop by rarity (0–0.5 s), the caster flashes white, a gold light shaft falls on them, a ~30% **focus dim** covers everything except caster and targets; then the battle runs on while the effect plays, the spotlight fades over 0.6 s and the plaque or **Living Frieze** banner shows for ~1.5 s. Auto-cast: no hit-stop, banner only |
| Boss skill | As the ultimate, with a red banner |
| Pet skill | The pet hops 6 px and its skill effect plays |
| Shadows | One shared dark ellipse under every grounded character |

### 5.2 Effects

| Effect | Size | Frames | Frame time | Key frame |
|---|---|---|---|---|
| Hit sparks (one per element: Flame, Tide, Storm, Divine, Abyss, plus physical) | 48 × 48 | 5 | 50 ms | Frame 1 |
| Slash and impact (physical) | 64 × 64 | 5 | 50 ms | Frame 2 |
| Projectiles (arrow, spear, bolt, fireball, water orb, shadow orb, sun disc) | 32 × 32 | 4, looping | 60 ms | — |
| Heal, shield, buff and debuff auras | 96 × 96 | 6 | 80 ms | Frame 3 |
| Status overlays (stun, burn, poison, freeze, petrify, slow) | 24 × 24 | 4, looping | 120 ms | — |
| **Ultimates** (one per unit and evolved form, plus Perseus) | 192 × 192 on the target, or a 640 × 160 screen-wide strip | 8–12 | 70 ms | Release frame noted per skill |
| Boss skills (one per mechanic, combat spec §11.5) | 256 × 256 or screen-wide | 8–12 | 70 ms | Release frame noted per skill |
| Pet skills | 96 × 96 | 6 | 80 ms | Frame 3 |
| Shiny sparkle overlay | 96 × 96 and 48 × 48 | 8, looping | 100 ms | — |

- **How they are made (tested 2026-12-13):** PixelLab's VFX workbench, free with the subscription. Each effect is built from tuned parts and custom layers around the real sprite, checked frame by frame, and exported with `--game-pack`: a folder in `assets/vfx/<id>/` with the GIF, the sheet + JSON, and `pack/manifest.json` (anchor, offsets, behind/front clips). Palette ramps are passed as PL-49 colours.
- **Chained ultimates** (Aegis Storm and similar) are one per-target strike the engine plays on each target in turn, 0.2 s apart; the chain reads from the sequence.
- **Sharing:** ultimates of the same kind share one base effect recoloured per element (for example one lightning strike for Zeus and Thor). `art/asset-manifest.md` (B3) lists which ultimates get their own effect.
- Effects use palette colours only; the engine may draw them with additive blending for glow.
- Every ultimate must read within 1 second, including in the middle 9:16 crop of the screen.
- **Later, optional:** a second "attack pose" sprite for Gods and Primordials. Not needed at launch.

---

## 6. Shiny variants

- **Launch rule (owner decision 2026-12-13): colour swap plus sparkles.** A shiny is the normal sprite with its colours swapped, made by script (`art/tools/shiny_swap.py`), so no new art and no credits.
- **Swap rule:** outline, neutrals (marble, white hair, steel) and skin are kept. Every accent ramp maps step for step to a contrasting PL-49 ramp: gold → ice/silver-blue, iron → gold, ice → gold, sandstone → violet, turquoise → flame, lapis → deep violet, bronze → silver, flame/red → teal, foliage → violet, abyss → gold. One table for every unit; a unit can get its own table later if a swap reads badly. Preview: `art/wip/shiny_preview.png`.
- Files: `assets/units/unit_<id>_shiny.png` and `assets/pets/pet_<id>_shiny.png`, regenerated with `python3 art/tools/shiny_swap.py --all` after any sprite change.
- The engine draws **floating shiny sparkles** around it: 4–6 small four-point stars (white core, gold and pale-ice tips) drifting up around the sprite's outline and twinkling, about 1 every 0.4 s. They draw behind and in front of the sprite so they wrap it. This uses the shared sparkle overlay (§5), scaled to the sprite's size.
- Sparkles show in battle, on the Squad frieze, in the unit shrine (Shiny form) and in the summon reveal. Small tiles and portraits get a **shiny star badge** in the corner plus 1–2 sparkles.
- Pet shinies follow the same rule. Reduce flashing (settings) halves the number of sparkles and stops the twinkle.
- On top of the swap, the engine draws the sparkles below.
- **Later, optional:** "twisted" shiny costumes (alternate outfits such as a weather-forecaster Zeus or a fast-food Hoplite, original brands only). The idea list is kept in GDD §16; not planned for launch.

---

## 7. Elements and tiers (icons and frames)

| Element | Colour ramp | Icon shape (24 × 24, 16 × 16 for inline text) |
|---|---|---|
| 🔥 Flame | Flame | Upward flame / triangle |
| 🌊 Tide | Ice | Water drop |
| ⚡ Storm | Gold + Abyss | Zig-zag bolt |
| ☀️ Divine | Gold | Ring with 8 rays |
| 🌑 Abyss | Abyss | Crescent |

The shapes stay distinct in greyscale, for colour-blind players (GDD §9.9 accessibility).

| Tier | Card and portrait frame |
|---|---|
| T1 Mortal | Grey (neutrals) |
| T2 Hero | Bronze (lapis-and-bronze ramp, bronze side) |
| T3 Demigod | Silver (neutrals, light end) |
| T4 God | Gold |
| T5 Primordial | Prismatic: an animated 4-frame cycle through gold, ice, turquoise and Abyss |

Role icons (24 × 24): ⚔️ crossed swords, 🔮 orb, 🛡️ round shield, ✚ cross, 💨 wind swirl (Blessing Tempo tag). Hybrid units show two role icons.

---

## 8. Backgrounds

### 8.1 The style (from the owner's references, 2026-12-12)

- **Framed stage:** large, detailed set pieces at the left and right edges (temples, trees, cliffs, gates) and an open view in the middle.
- **Three depth layers in one image:** detailed foreground frame, a mid-ground landmark, and a simple far silhouette with sky.
- **Deep, calm floor (the ground line rule):** the walkable floor starts **no lower than y 236** (about 65% of the height; ground-tested 2026-12-13 with 128 px sprites) and runs to the bottom edge. Generate at 792 × 336 and extend to 800 × 360 by script (24 floor rows mirrored at the bottom, 4 edge columns each side); final files live in `assets/backgrounds/`. It is flat, low-detail ground (paving, sand, ice, shallow water) seen at a slight top-down angle, with only a few pebbles and tufts. **Nothing that reads as a wall, step, plinth or ledge may cross the feet band y 240–300**: set pieces (temple steps, braziers, columns) stand *behind* it with their bases above y 230. Units' feet (back row y 258, front row y 282) must land on open floor, or the fighters look like they float.
- **Ground-line check (every background):** overlay the feet-row guide (`art/guides/feet-rows.png`, two lines at y 258 and y 282) before approving. If either line crosses a step, ledge, wall base or the floor's back edge, regenerate or extend the floor with Inpaint. The engine draws a soft contact shadow under every fighter (an ellipse, 44–50 px wide, 6 px tall).
- **One main colour per stage** (indigo for Othrys, ice blue for Ginnungagap, turquoise night for Amduat, lapis for Apsû), with **warm glowing accents**: fire, braziers, lit doorways, glowing runes.
- **Clean pixel clusters:** flat 3–4 tone shading, very little dithering, stylised puffy clouds.
- **Same pixel scale as the sprites** (one art pixel = one logical pixel).
- Every stage is a **myth place**. Never copy a location or landmark from another game, film or anime.

### 8.2 Sizes and variants

| Asset | Size | Notes |
|---|---|---|
| Battle background | **800 × 360**, one static image | The middle 640 px is the safe area; 80 px at each side may be cropped on 16:9 phones, so nothing important goes there. Optional engine extras: slow cloud drift, flickering fire effects |
| Variants per chapter | **3**: Acts 1–4, Acts 5–9, Act 10 boss arena | Infinite reuses the Acts 5–9 scene with a dusk tint; Legend Stages reuse their chapter's scenes with a colour tint (engine) |
| Raid arenas | 800 × 360 each | Etna, Uruk |
| Home screen | The current battle background | The home screen is a live battle (GDD §11) |
| Menu backdrops | 800 × 360, using only the 2 darkest steps of a ramp | — |
| **Comic panels** | **320 × 180**, shown full screen at **2×** | 26 at launch, chapter intros only (GDD §9.1), landscape. Prologue 1–3 made; the rest wait for the January refill. The one allowed exception to the one-pixel rule. Speech is added in-engine, never drawn into the panel |

### 8.3 Chapter scenes

| Chapter | Main colour | Scenes (Acts 1–4 · 5–9 · 10) |
|---|---|---|
| **Othrys** | Indigo dusk + gold firelight | Mountain path with shrines · ruined marble temple plaza with braziers (look target) · Titan throne on the summit under a storm |
| **Ginnungagap** | Ice blue + green and violet aurora | Frozen shore and rune stones · ice-cliff canyon over a misty chasm · the giant's frozen hall |
| **Amduat** | Turquoise night + gold torchlight | Riverbank with reeds and carved gates · the sun-barque's river under the night sky · the serpent's dark waters |
| **Apsû** | Lapis blue + bronze | Glazed-brick gate at the water's edge · sunken ziggurat terraces with light shafts · the deep abyss before creation |

---

## 9. UI art

| Item | Size and rule |
|---|---|
| Grid and look | All UI art is drawn on the **960 × 540 UI grid** (§2). The look is bright, chunky and gilded: beaded **drachma-coin** buttons with colour-coded enamel, bevelled gold **plaques** with corner studs, a **temple-pediment** wave banner, round **ultimate medallions** with a segmented Energy ring, the **Summon altar** (violet orb on a gold brazier and marble plinth), Greek-key trim. Each myth may reskin the banner and frieze later. Mockups: `screens/01-home.png`, `screens/09-ultimate-cutin.png` |
| Who makes it | **PixelLab.** The kit's 16 source pieces (`assets/ui/`, PixelLab Pro UI tool) and the icons (`assets/icons/`) are generated in PixelLab. `screens/src/apply_kit.py` 9-slices them (tiled edges, corners never repeated) into every sized piece the approved mockups use, in `screens/src/img/ui/`. A few small overlays are drawn by script on the kit colours (crack, shiny star, energy ring, item-frame plinths in `items.py`). **The app ships the built pieces from `screens/src/img/ui/`** as `assets/ui/built/` so it matches the mockups exactly; a new size is made by adding it to `apply_kit.py` and re-running it |
| Panels and buttons | 9-slice frames with **12 × 12 corners** (UI grid), neutrals with a gold or myth-accent trim |
| Tap targets | **60 × 60** UI px for main buttons, **40 × 40** minimum for secondary ones with 6 px gaps (on a ×2 phone one UI px is about 0.67 dp, so 60 px ≈ 40 dp) |
| Buttons | 40 px tall minimum (UI grid), with a 2-frame pressed state |
| Unit portraits | **One head-and-shoulders crop per unit** (head plus upper body), cleaned by hand, used everywhere a unit appears small: **round** in the 72 × 72 ultimate medallion, a 54 × 50 window in the 64 × 76 roster cards (Squad, Units), and list tiles. Full-body sprites appear only in the battle, the Squad frieze, the detail scroll and Unit detail (owner decision 2026-12-12) |
| Item and currency icons | **32 × 32** (16 × 16 versions for inline text) |
| Red dot (new) | 7 × 7 |
| HUD pieces (UI grid, from `design/ui-spec.md` §3) | Player medallion 64 × 64 · pediment banner 300 × 90 · currency tablet 282 × 32 · shortcut coin 40 × 40 · nav coin 60 × 60 · control coin 42 × 42 · name plaques 56–92 × 18–30 · ultimate medallion **72 × 72** · helper medallion 56 × 56 · pet coin 44 × 44 · chest 48 × 48 · Summon altar 112 × 112 · header bar 72 px tall · side panel 480 px wide · pointer finger 4 frames |
| **Fonts** | **Pixelify Sans 600**, uppercase with a 1 px ink outline, for words; **Silkscreen Regular** for numbers. Sizes on the UI grid: 11 / 13 / 16 / 24–30. Both SIL OFL, free for commercial use, listed in `assets/LICENSES.md` |
| Numbers | Pixelify's digits misread (5 ≈ S, bold 23 ≈ 83), so **every number uses Silkscreen** (16 px; 8 px in badges) or the damage-number font (`design/ui-spec.md` §2.1) |
| Damage numbers | A custom 7 × 10 bitmap number font in the palette: white for normal, gold for crits, green for heals, ice-blue for shields |
| Living Frieze banners | One per myth, 430 × 62 UI px (UI grid): marble with dentils and a Greek-key band (Greek), runestone (Norse), painted tomb wall (Egyptian), glazed lapis brick (Mesopotamian); the unit's sprite at 1× overlaps its left end; the skill name in gold, 24 px. Red-trimmed variant for boss skills. Name plaque for Mortal–Demigod: 160 × 24 |

The full component list and layouts are in `design/ui-spec.md` (B6).

---

## 10. Hand-finish checklist (every AI asset)

An asset becomes **final** only when all of these are true. The check is recorded in `art/asset-manifest.md`.

1. **Palette:** every pixel is from PL-49 (Aseprite: Sprite → Color Mode → Indexed with `pl49.hex`).
2. **Size and anchor** match §4, with the 3 px margin.
3. **Outline:** a clean `#0d0b14` outline, no doubled or broken lines, no stray pixels.
4. **Shading:** light from the top left, 3–4 tones per material, no gradients or noise.
5. **Pose and facing:** one action-ready pose (§4), facing the right way, no ground shadow, no motion blur.
6. **Silhouette test** passes at actual size.
7. **Effects:** frame counts and key frames match §5.2, and the loop has no jump.
8. **Originality check:** it doesn't resemble any existing game, film, anime, comic or toy character or location; no logos, text or watermarks.
9. **Human edits made** and noted (what was redrawn), since edits are what make the art ownable (GDD §12).
10. **Provenance** logged in `assets/LICENSES.md`: tool, prompt ID from `art/prompts.md`, seed, date and edit notes.

**Scripted pass (done 2026-12-13, `art/tools/finish_audit.py`):** checks items 1–3 and 5 on every sprite and fixes what it can.
- **Stray pixels:** only dark lone pixels (lightness under 25%) count as noise and are removed. Bright or coloured 1–3 px specks are the drawn sparkles, embers and floating debris of Gods and Primordials, and they stay.
- **Margins:** sprites are moved so every side has 3 px, and the face point in `screens/src/make_art.py` moves with them. Accepted exceptions, centred with at least 1 px a side because the art is wider than the canvas allows: Hoplite Champion, Ishtar (and her Queen of Heaven skin), Perseus, Thor, all six pets, and the Pythia portrait (full-bleed by design).
- **Facing and light:** the Minotaur was regenerated facing left with top-left light (it had been mirrored).
- **Palette:** every sprite, icon, UI piece, background and comic panel uses only PL-49. The store feature graphic is the one exception (store art with lettering).
- **Still the owner's:** item 8 (originality look-over) and item 9 (human touch-up edits in Aseprite, noted per file). Edits by a person are what make the art ownable, so a script pass can't stand in for them.

---

## 11. Files and naming

| Rule | Value |
|---|---|
| Working files | Aseprite `.aseprite` in `art/source/<category>/` |
| Exported sprites | One PNG per character (static), in `assets/<category>/`, plus a `_shiny` PNG per unit and pet from the swap script; the engine adds the sparkles |
| Exported effects | One horizontal PNG strip per effect plus the Aseprite JSON, in `assets/vfx/` |
| Name pattern | `<category>_<id>[_variant].png`, lowercase, underscores. Examples: `unit_zeus.png`, `unit_zeus_shiny.png`, `enemy_minotaur.png`, `boss_medusa.png`, `vfx_ult_zeus.png`, `vfx_hit_storm.png`, `bg_othrys_a.png` (Acts 1–4), `bg_othrys_b.png`, `bg_othrys_boss.png`, `panel_ch1_intro_03.png`, `icon_element_flame.png` |
| IDs | The unit ids in `design/strings.md` §6 (e.g. `hoplite`, `hoplite_champion`, `heracles_ascended`); `data/*.json` (C3) uses the same ids. Unit sprites: `assets/units/unit_<id>.png`, showcase `unit_<id>_256.png` |
| Reference anchor | Style v2: every generation uses an anchor from `art/anchors/` as the style image (§1). The old v1 style sheet is not used. |

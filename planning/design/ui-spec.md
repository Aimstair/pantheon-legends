# UI Spec — Pantheon Legends: Idle RPG

**Status:** **Approved v2.1** (handoff dry-run fixes (2026-12-13); v2.1 keeps every v2.0 decision) · 2026-12-12 (v2.0: owner-approved Home redesign on the 960 × 540 UI grid, §2.1 and §3; §11 records the v1.1 fixes it supersedes)
**Implements:** `GDD.md` v2.5 §11 (screens), §9.6–9.9 (social, account, quality of life, accessibility); `art/style-guide.md` v1.0 §2 and §9 (canvas, UI art); `design/ftue.md` v1.0 (hints, unlock order)
**Feeds:** `screens/` mockups (B5), `design/strings.md` (A5), `tech/architecture.md` (C1), `art/asset-manifest.md` (B3: UI pieces)

This is the layout and behaviour of every screen, component and state. UI numbers are **logical pixels on the 960 × 540 UI grid** (§2.1); world numbers are on the 640 × 360 world grid (style guide §2). Sections §5–§10 still give some sizes on the old 640 × 360 basis: multiply those by 1.5 until the remaining mockups are redrawn. The mockups in `screens/` are drawn from this doc.

---

## 1. Principles

1. **The battle never stops.** Home is the live battle; every menu opens on top of it and the simulation keeps running (GDD §11).
2. **Thumbs live at the edges.** Battle controls on the left, menus on the right, squad and Summon along the bottom. The middle of the screen stays clear for the fight.
3. **One tap to the main things:** Summon, the next fight, Equip Best, claim rewards.
4. **Readable at arm's length:** body text 12 px minimum (16 px with Large text), main tap targets 44 × 44, secondary 32 × 32 with 8 px gaps (style guide §9).
5. **Never surprise the player with a loss:** anything that destroys or spends something rare needs a confirmation (§5.9).
6. **Every list has an empty state, every online feature has an offline state** (§7).

---

## 2. Layout grid and layers

### 2.1 Grids (two grids, one screen)

| Rule | Value |
|---|---|
| **World grid** | 640 × 360 safe area (style guide §2): background, fighters, effects, damage numbers. ×3 on a 1080p phone. Screen width 640–800; extra width goes to the background only |
| **UI grid** | **960 × 540**, the same safe area at 1.5× the density (×2 on a 1080p phone). Every HUD element, panel and modal is drawn and positioned on this grid, so frames and text stay fine and detailed over the chunkier world. **All UI coordinates in this doc are on the UI grid** unless marked "world" |
| Anchors | Every HUD element is anchored to a corner or edge of the safe area, never to the raw screen edge. Wider phones: left items stay left, right items stay right, the gap grows |
| Display cutouts | Android cutout insets push left- and right-anchored elements inward when a notch or hole-punch overlaps them |
| Spacing | 6 px base unit on the UI grid; margin 12 px, gap 6 px between related items, 12 px between groups |
| Text (UI grid) | **Pixelify Sans 600, uppercase with a 1 px ink outline** for labels and words: 11 (micro), 13 (labels, plaques), 16 (titles, buttons), 24–30 (headers, skill names). **Silkscreen Regular 16** for every number (Pixelify digits misread: 5≈S, 23≈83); Silkscreen 8 for tiny counts in badges. Large text option: +1 step for each size |

### 2.2 Layers (bottom to top)

| # | Layer | Contents |
|---|---|---|
| 1 | World | Background, units, enemies, effects, damage numbers |
| 2 | Battle HUD | Top bar, rails, bottom bar (§3) |
| 3 | Side panels | Slide in from the left or right edge over part of the battle (Quests, Mail, Chat) |
| 4 | Full screens | Cover the screen; the battle keeps simulating behind and its sound is ducked |
| 5 | Modals | Centred dialogs over a 60% black scrim |
| 6 | Toasts | Top-centre messages, 2 s |
| 7 | Hint overlay | Pythia hint bubble, pointer finger, dimmed cut-out around the target (`design/ftue.md`) |
| 8 | System | Boot/loading, forced update, maintenance |

---

### 2.3 Centring labels (owner rule, 2026-12-12)
Text, icons and bars inside a plaque, button, chip, tab, badge or coin sit in its exact centre: the gap on the left equals the gap on the right, and the gap on top equals the gap below (measured on the visible pixels, outline included). The owner's reference is the Home "Units" plaque.
- Build it as one centring box that covers the whole frame, not as text placed a few pixels below the frame's top edge. Line height 1 (in Flutter, `TextHeightBehavior` with even leading and `height: 1.0`).
- Buttons centre on the face above their 3-unit dark lip.
- Silkscreen numbers sit 1 unit low in their line box: lift a number that stands alone by 1 unit. Pixelify Sans caps need no correction.
- Centre on the cap height: descenders and tails (the Q in "SQUAD", commas in "1,000") may hang below and are not counted.
- Exempt by design: list rows, stat rows, cards, chapter cards and the search field are left-aligned with equal left padding (they are centred vertically only); item tiles keep their count in the bottom-right corner; picture strips keep a corner caption inset equally from both edges.
- Check: `screens/src/center_audit.py` measures every box on every mockup and lists anything more than 1 unit off-centre.

## 3. Home = battle HUD

Mockup: `screens/01-home.png` (source `screens/src/01-home.html`). Coordinates are UI-grid pixels (960 × 540), x from the left, y from the top; right-anchored items keep their distance from the right edge.

**Style:** bright, chunky and gilded, with our own layout (owner-approved 2026-12-12). Menus are round **drachma coins** with beaded gold rims and colour-coded enamel, each with a name plaque under it; frames are bevelled gold plaques with corner studs; the wave counter is a **temple pediment**. Final art comes from PixelLab (style guide §9); the mockup pieces are script-drawn stand-ins.

**Padding inside frames (owner request 2026-12-13).** Content never touches a frame:
- Kit panels (marble and gold frame): content starts **20 units** in from every panel edge (frame 10–12 + 8 padding). Titles sit at that inset too, clear of the gold corner caps.
- Inner boxes and list rows (thin gold frame): **10 units** from the box edge.
- Plaques and buttons: label centred, at least 1 unit clear of the frame on every side. A two-line button label needs a 50-unit-tall button.
- Checked by `screens/src/pad_audit.py` (text against its frame) alongside `center_audit.py` (centring).

**Frame levels (owner request 2026-12-13).** A piece never uses the same frame as the container it sits in:
- **Level 1, containers:** popups, panels and side panels use the marble-and-gold kit frame. Only containers use it.
- **Level 2, rows and cards inside a container:** a flat plate with a 1-unit bronze edge and a soft bevel. No Greek-key band, no corner caps, no gold line.
- **Buttons:** the main action is gold; secondary actions are blue enamel in the same shape; colour buttons (green, violet, red) for special actions. A button sits at least 8 units inside its container's frame, top and bottom included.
- Checked by `pad_audit.py --els` (every button, row and tab against the panel it sits in).

### 3.1 Top band

| Element | Position and size | Contents and behaviour |
|---|---|---|
| **Player medallion** | x 12, y 10, 64 × 64 | Avatar (a unit portrait the player picks) in a gold ring that fills with XP. "LV 23" plaque under it (x 16, y 68, 56 × 20). Tap → **Profile** modal (name, player ID, level, Power, link status, Settings) |
| Name and Power | x 84, y 14 / y 40 | Player name (13 px); crossed-swords icon + squad Power (Silkscreen 16). Tap Power → Squad |
| **Offer ribbon** | x 84, y 62, ~170 × 22 | Red ribbon "★ NEW OFFER 71:58" while a limited offer runs (real countdown, §6.11). Hidden otherwise |
| **Pediment banner** | Centred, x 330, y 4, 300 × 90 | Gable with a Greek-key frieze; "Othrys · Act 3" (11 px), "WAVE 7/15" (Silkscreen 16), and 15 **wave pips** (cleared gold, current white, boss pip red). Infinite: "Othrys Infinite · Wave 142", no pips. Raid: the timer. Boss waves add the boss HP bar under the banner (300 × 10, name in red; Raid shows the damage-tier marks Bronze → Divine). Each myth gets its own banner shape later (Norse wooden plaque, Egyptian cartouche, Mesopotamian brick lintel) |
| **Currency tablet** | Right-anchored, x 668, y 8, 282 × 32 | Offerings, Gold, Ichor. Number format §5.12. Tap a currency → **Source popup** (§5.11). Hold Offerings → "Offerings today: 482K / 500K, resets in 6h 12m" (daily cap) |
| **Shortcut coins** | Right-anchored, y 48, five 40 × 40 coins 6 px apart (x 726–910) | **Events** (red), **Mail**, **Pass** (gold), **Quests** (violet), **Shop** (pink gem). Each appears only once unlocked; red dot or count badge |

### 3.2 Right column: main menus

Three **nav coins**, 60 × 60, right-anchored at x 884, y 104 / 190 / 276, each with a 66 × 20 name plaque under it.

| Order | Coin | Enamel | Opens |
|---|---|---|---|
| 1 | **Modes** | Red, crossed swords | Modes map (§6.2) |
| 2 | **Squad** | Violet, Corinthian helmet | Squad (§6.3) |
| 3 | **Bag** | Green, gold pouch | Bag: tabs Pets · Inventory · Codex (§6.4). Units are managed in Squad (§6.3); there is no separate Units screen (owner 2026-12-13) |

Locked coins show a lock and stay tappable: tap → toast "Unlocks at Lv 6" (`state.locked_level`). **Shop** lives in the shortcut coins (§3.1).

### 3.3 Left column: battle controls and Social

The left thumb runs the battle; the right thumb runs menus.

| Coin | Position and size | Behaviour |
|---|---|---|
| **Pause** | x 14, y 118, 42 × 42 | Pauses the simulation; Pause modal (Resume, Retreat, Settings) |
| **Speed** | x 14, y 168, 42 × 42 | Cycles 1x → 2x → 3x. Without the season pass 3x shows a lock; tapping it opens the pass page (not a popup offer) |
| **Auto** | x 14, y 218, 42 × 42 | Pop-out with **Auto-Next**, **Auto-Repeat**, **Auto-ultimate** (each once unlocked). Gold glow when any is on |
| **Social** | x 6, y 276, 60 × 60 + "Social" plaque | Social (§6.12); badge for friend requests |
| Clip mode | Inside the Pause modal and Settings | Hides the HUD (§3.6) |

### 3.4 Bottom band

| Element | Position and size | Contents and behaviour |
|---|---|---|
| **Chat coin** | x 12, y 474, 52 × 52 | Opens the Chat panel; unread count badge. Shown once Social unlocks and chat is on |
| **Pet coin** | x 84, y 458, 44 × 44 + 56 × 18 plaque | Pet portrait with a skill cooldown ring; "No pet" when empty. Tap → pet info |
| **Ultimate medallions** ×4 | x 156 / 256 / 356 / 456, y 428, each 72 × 72, card order = slot order (Front L, Front R, Back L, Back R) | **Simple round medallion like the Helper's** (owner 2026-12-13): a thin gold rim, then the **Energy ring** as a 7 px band inside the rim (starts at 12 o'clock, fills clockwise in blue over a dark track), then the round portrait. No ornate frame, so the ring is the first thing the eye reads. **Ready (100 Energy):** the band turns striped gold, a warm glow pulses behind the medallion (1.2 s loop), sparkles twinkle round it, the portrait gets a gold outline, a red "TAP!" tab sits above it, and it gives one soft bounce plus a light haptic the moment it fills. Not-ready medallions never glow, so a ready one stands out from across the screen (owner 2026-12-13). **Tap at 100 Energy → cast the ultimate** (GDD §4.8). Under each: a 92 × 30 name plaque with level and a green HP bar. Dead: greyed with a skull; revived: flash. Before auto-ultimate unlocks, a full medallion waits |
| **Helper medallion** | x 566, y 438, 56 × 56, dashed rim + "Helper" plaque | Friend's helper; casts automatically, so it isn't tappable for ultimates. Tap → helper info. Hidden if no helper |
| **Offline chest** | x 672, y 450, 48 × 48 + timer plaque | Appears when ≥ 10 min of offline rewards are waiting; shows time stored ("2h 10m"); bounces when full. Tap → Offline rewards modal |
| **Summon button** | Right-anchored, x 822, y 402, 100 × 100 medallion + "Summon" plaque (y 508) | Gold-rimmed crimson medallion holding a swirling cyan portal (`ui_summon.png`), with a warm glow behind it so it stands out from the floor (owner 2026-12-13; replaces the grey altar, which blended in): the largest target on screen. Badge with summons affordable ("x124"). Red dot when ≥ 1,000 Offerings (10 x100s) are waiting |

### 3.5 In-battle feedback

- **Fighters** stand on the two feet rows (world y 258 back, 282 front) with a contact shadow each. Squad left (world x ≈ 48–256), enemies right (≈ 368–584), leaving an open centre for effects.
- **HP bars** float above every fighter: 48 × 5 (UI grid), green for ours, red for enemies. No numbers; tap a fighter for details.
- **Damage numbers** (style guide §9): Silkscreen, rise 12 px and fade over 600 ms; crits gold and 1.5× size; heals green; shields ice-blue. Off by setting.
- **Ultimates:** hit-stop, focus dim, spotlight and the **Living Frieze** banner (GDD §4.8; mockup `screens/09-ultimate-cutin.png`). The frieze sits in the sky band (x 250–680, y 112–174 on the UI grid) and never blocks taps. **Pantheon Chain** counter "CHAIN x2 · +20%" at its right end.
- **Wave transition:** "WAVE 8" pops on the pediment 400 ms; boss wave: the boss pip pulses red and a 1 s "BOSS" warning.
- **Wipe:** Revive modal (§6.16) or, with Auto-play, the 10 s auto-skip rule (GDD §9.1a).
- **Recommended Power warning:** before a fight starts, if squad Power is below the stage's RP, the pediment shows the red RP icon (GDD §9.9). It never blocks.

### 3.6 Clip mode

- Turned on from the Pause modal or Settings → all HUD fades out in 200 ms. The battle continues with damage numbers and the ultimate banners (they are the show).
- Tap anywhere → a small "Exit clip mode" chip for 3 s; tap it to restore the HUD.
- Optional **9:16 guide**: a faint frame showing the vertical crop (Settings → Clip mode guide).
- Ultimates can't be tapped in clip mode, so auto-ultimate is switched on while it's active (restored on exit).

---

## 4. Navigation map

```
Home (battle HUD)
├─ Profile modal ─ Settings (full)
├─ Right column (nav coins) + Shop shortcut + Social coin (left)
│  ├─ Modes (full) ─ Chapter → Story acts / Infinite / Legend Stages ; Raids tab ; Events tab
│  │                 └─ Stage info modal → Helper picker modal → battle
│  ├─ Squad (full) ─ unit roster, presets, pet slot → Unit detail (tabs: Stats · Gear · Skills · Blessing · Evolve)
│  ├─ Bag (full, tabs) ─ Pets → Pet detail · Eggs
│  │                   ─ Inventory
│  │                   ─ Codex → Unit / enemy entries, comic rewatch, collection milestones
│  ├─ Social (full) ─ Friends · Requests · Recommended · Support unit · Friendship shop
│  └─ Shop (full) ─ Offers · Offerings · Passes · Skins · Ichor
├─ Shortcuts: Events (full) · Pass (full) · Quests (side panel, right) · Mail (side panel, right)
├─ Summon (full) ─ Standard Temple · Featured Shrine · Altar tab ; Odds modal ; Results
└─ Chat (side panel, left)
```

| Type | Behaviour |
|---|---|
| **Full screen** | Slides up 180 ms. Header bar (§5.2) with back arrow, title and the currencies it uses. Wider phones: content stretches to the full width |
| **Side panel** | 320 px wide, slides from its edge 180 ms; the battle stays visible beside it. Tap outside or swipe toward the edge to close |
| **Modal** | Scale 0.9 → 1.0 in 120 ms over the scrim |

**Android back button:** closes the top layer (hint → modal → panel → full screen). On Home it opens "Leave the game?" (Leave / Stay). It never cancels a purchase sheet or a running summon animation mid-way; during a reveal it skips the reveal.

**Notification deep links:** offline chest → Home + chest modal; event → Events; DM → Chat on that thread; Raid Tickets full → Modes · Raids.

---

## 5. Components

### 5.1 Buttons

| Type | Size | Look | Use |
|---|---|---|---|
| Primary | ≥ 44 tall, ≥ 96 wide | Gold 9-slice, dark text | Main action per screen (one only) |
| Secondary | ≥ 32 tall | Neutral 9-slice, light text | Other actions |
| Danger | ≥ 32 tall | Flame ramp 9-slice | Destructive actions (always followed by a confirmation, §5.9) |
| Icon | 32 × 32 or 40 × 40 | Icon only, label shown on long-press | HUD and toolbars |
| Cost button | Primary or secondary + cost line | "x10 · 1,000" with currency icon | Spending actions; text turns red and the button disables when short |

States: normal · pressed (2 frames, 1 px down) · disabled (50% darker, no press) · **locked** (lock icon + unlock text on tap) · loading (3-dot spinner, not tappable). Minimum gap between buttons: 8 px.

### 5.2 Header bar (full screens)
48 px tall: back arrow (40 × 40, left), title (Pixelify 16), right side shows the currency pills relevant to the screen (e.g. Summon: Offerings + Essence).

### 5.3 Tabs
Top tab strip, 32 px tall, max 5 tabs; selected tab gold with an underline. Red dots on tabs that contain something new.

### 5.4 Unit tile (lists and grids)
64 × 64 portrait in the tier frame (grey, bronze, silver, gold, prismatic), plus:
- top-left level ("42"), top-right element icon (16 × 16),
- bottom: Ascension stars (★ 1–5, 8 px each),
- role icon(s) bottom-right (16 × 16; two for hybrids),
- overlays: lock (padlock), **shiny mark** (owner request 2026-12-13: a **gold** four-point glimmer star with a white-hot core and a small glint, `img/ui/shiny_mark_19.png` / `_27` / `_35`, drawn by `screens/src/make_shiny.py`, sitting on the frame's top-left corner, 7 px outside it, plus a white inner rim and sparkles), "In squad" ribbon, "Helper" ribbon, Blessing rarity gem (top edge),
- greyed with a silhouette in the Codex if not owned.

Same pattern for **pet tiles** (48 × 48 portrait) and **gear tiles** (32 × 32 icon in a 48 × 48 rarity frame, stars and "+7").

### 5.4b Reward item tile (owner redesign 2026-12-13; **style A Plinth chosen by the owner**; samples in `screens/34-item-frame-samples.png`, B and C are not used)
Used for rewards, shop contents, quest and mail rewards, results. Drawn by `screens/src/items.py`, one frame per rarity (common grey, bronze, silver, gold, prismatic):
- **A Plinth** (64 × 64): bevelled square frame in the rarity metal, rarity gem on the top edge, corner brackets, a glowing niche in the rarity colour, the icon (32 px, drop shadow) standing on a small stone plinth, amount on a dark inner plate at the bottom (Silkscreen 13), name under the tile (12 px). Without an amount the plate is dropped and the plinth moves down.
- **B Medallion** (64 px round): notched metal ring with a top gem and laurel sprigs, glowing disc, amount on a tab hanging under the ring.
- **C Temple niche** (60 × 76): arched card with a keystone gem, light rays, fluted pilasters, plinth, amount on a striped base plate.
- **Portrait framing (owner 2026-12-13):** every head-and-shoulders portrait (tiles, roster cards, medallions, avatars, result tiles) is cut from the 128 px sprite so the **midpoint between the eyes sits on the frame's vertical centre line and at 42 % of its height**, at the same zoom for every unit; so all heads sit in the same place in their frames. The measured eye point for each unit is in `screens/src/make_art.py` (`FACE`, also written to `img/faces.json`); shiny and skin variants reuse their base unit's point, and a new unit needs its point measured before its portrait is made. In the game, store the same point per unit in the unit data and crop at runtime. The level label on a roster card sits on the shoulders, below the mouth, never across the face.
- **Released / fed badges** on unit tiles use the Essence drop icon (`img/it/essence_trim.png`, 8 × 12) or "→ ★", centred with equal padding.

### 5.5 Progress bars
HP (green), Energy (blue, gold when full), XP (violet), Pity (gold), event and pass tracks (gold segments). Each bar can show "value / max" text centred on it.

### 5.6 Toggles, sliders, steppers
Toggle 40 × 20. Slider for volume (0–100, 5 steps). Stepper (− / value / +) for amounts such as "summon N times" and bulk sell counts, with a Max button.

### 5.7 Reward popup
Title ("Act cleared!"), a grid of item icons (32 × 32) with counts, first-clear items marked "First clear". Items fly to their counters on Claim. Rare items (God, shiny, Primordial, egg) get a 600 ms glow. Max 12 icons per page; more → "+N more" page.

### 5.8 Hint bubble and pointer (from `design/ftue.md`)
Pythia portrait 64 × 64 + bubble 240 × 48 (max 2 lines, 90 characters) placed away from the target; pointer finger (4-frame tap loop) on the target; everything except the target dimmed 50%. Only the target accepts taps.

### 5.9 Confirmations

| Level | When | How |
|---|---|---|
| Simple | Spending common resources (Gold, Ore, x100 summon) | No dialog; an undo-less action is fine |
| Confirm | Spending rare resources (Fate Threads, Divine Cores, Essence crafting), selling or salvaging, leaving a run | Modal with what is spent and what is gained, Cancel / Confirm |
| **Hold to confirm** | Sacrifices that destroy units, pets or gear: Ascension, release, Shiny Transfer, bulk sell/salvage | Modal listing every destroyed item; the Confirm button must be **held 1 s** (fills as you hold). Extra warning lines for: a shiny, a locked item (can't be selected at all), gear equipped on a unit, an Epic+ Blessing, a unit in a squad preset |
| **Typed** | Delete account | Type DELETE, then a 2nd confirmation |

### 5.10 Toast
Top-centre, 280 × 28, 2 s, max one at a time (queued). For: "Unlocks at …", "Saved", "Daily cap reached", errors that need no action.

### 5.11 Source popup
Tapping any currency or material icon anywhere opens a small modal: name, amount owned, what it's for, and **"Where to get"** rows that jump to the mode (e.g. "Othrys Infinite · milestones →"). Locked sources show their unlock.

### 5.12 Number and time formats

| Range | Format | Example |
|---|---|---|
| < 1,000 | Plain number | 850 |
| < 1 million | One decimal + K, always (owner rule 2026-12-13) | 1.0K · 10.2K · 482.5K |
| < 1 billion | One decimal + M | 12.4M |
| ≥ 1 billion | One decimal + B | 1.2B |
| Rounding | Round to one decimal; 999,960 shows 1.0M, never 1000.0K. Applies everywhere a count or amount is shown: rewards, prices in Offerings, damage numbers, power, points. Not to player IDs, years or durations | 2,481 → 2.5K |
| Odds | 4 significant figures | 0.1000% · 0.007143% |
| Timers | Largest two units | 6h 12m · 2d 4h · 45s |

Exact values appear in the source popup and on long-press.

### 5.13 Recommended Power badge
Shield icon + RP number, coloured and shaped by the squad's Power ratio: **green check** (≥ 100%), **yellow triangle** (80–99%), **red cross** (< 80%). Shape plus colour, for colour-blind players.

---

## 6. Screens

Each screen lists its type, layout regions and states. Unlock and empty texts are string keys in A5.

### 6.1 Boot, age and system screens
- **System splash (Android 12+, drawn by Android, ~0.5 s):** the gold lightning monogram (`assets/brand/splash_icon_1152.png`, the icon inside the central 768 px circle) on navy `#1f1a2e` (`splash_bg.txt`). Same image and colour for older Android through `flutter_native_splash`. No artwork beyond the icon: Android only allows an icon on one colour.
- **Launch sequence** (owner chose transition A "Ring opens", 2026-12-13). Animation `art/wip/brand/boot_preview.gif` (12 fps, real timing); stills `screens/27-boot.png` (loading) and `screens/29-title.png` (title). Rebuilt by `art/tools/brand/launch_transitions.py final`. Flutter's first frame matches the system splash exactly (same navy, same monogram at the same size and place), so the hand-off is invisible. Keep the native splash up with `FlutterNativeSplash.preserve()` until that first frame is drawn, then remove it.
  1. **Strike (0.5 s):** the bolt flashes white with the ring lit (2 frames), then ice-blue (1 frame), while a 5-pixel glint runs once around the ring.
  2. **Ring opens (0.75 s, 9 frames):** the monogram's gold ring becomes an iris that grows from radius 52 to 570 (UI px: 52, 62, 84, 120, 170, 240, 330, 440, 570), showing the boot scene inside it and navy outside. The ring edge is 4 px gold (1 px light gold on top) with a 2 px ink outline. The bolt stays for the first 2 frames.
  3. **Logo lands (0.7 s):** the stacked logo (×3) drops from above (y -140, -40, 60, 106, 92, 96) and the screen shakes 4 px then 2 px down/up.
  4. **Bar and tip fade up (3 steps).**
  5. **Phases** (label above the bar; the bar fills across all of them): "Checking for updates…" (version and maintenance check, ≈ 0–8%), "Loading…" (assets, ≈ 8–86%), "Signing in…" (account and cloud save, ≈ 86–100%), then "Ready". The bar never moves backwards; if a phase is slow, the fill eases toward its phase limit instead of stopping.
  6. **Hand-off to the title screen** (cross-fade, 4 steps) — the same picture, with the bar replaced by "Tap to start".
- **Boot layout:** Othrys background (`bg_othrys_a`, 640 × 360 world window) dimmed with navy at 43%, panning slowly right (0.5 world px per frame, at most 40 px), with a darker stepped band behind the bar. Logo ×3 centred, top at y 96. Every 2 s a diagonal light band sweeps across the logo (8 frames). Loading bar 376 × 34 (art ×2) centred at y 392: ink outline, gold frame, navy trough; ice-blue fill with a jittering white lightning line and sparks at its leading edge. Phase label centred 14 above the bar. Tip line (gold, `boot.tip` + a random `tip.N`) centred 64 below the bar; it changes every 2 s if loading runs long. Target: under 5 s from icon tap to "Tap to start" on a mid-range phone after the first install.
- **Title screen** (`screens/29-title.png`):
  - "Tap to start" (`boot.tap_start`, 24 px gold, centred at y 396) pulses between 100% and 45% opacity on a 1.2 s cycle. Tapping anywhere except the corner buttons starts the game. The first launch goes to the Age screen, later launches go to Home.
  - **Corner buttons** (bottom-left, navy 48 × 48, label underneath):
    - **Notices:** news and maintenance posts. It has a red dot when something is unread.
    - **Account:** link or switch Google Play Games, and copy the player ID.
    - **Repair:** confirm, then clear the cache, re-check the game files and restart. Progress is not touched.
  - **Version and player ID:** bottom-right, Silkscreen 10, `#847c96`, so support requests can quote them.
  - Background music starts on the title screen, not on the splash.
- **Update check** (during "Checking for updates…"):
  - **What the game compares:** its own version against two server values, `min_supported_version` and `latest_version`. These live in remote config; C1 decides the service. It also asks Google Play's In-App Updates API (`AppUpdateManager`) whether an update is available.
  - **Below `min_supported_version`:** the **Update required** modal (`screens/30-update-required.png`) covers the title screen.
    - It has no close button, and Back exits the app.
    - **Update** starts Play's *immediate* in-app update: a full-screen Play flow, after which the game restarts.
    - If Play's API is unavailable (sideloaded build or no Play Store), Update opens the Play Store listing instead.
    - Progress is safe because the cloud save already synced at the last session.
  - **Below `latest_version` only:** the **Update available** modal (`screens/31-update-available.png`) appears once per new version, after loading.
    - **Later** closes it and remembers that version.
    - **Update** starts Play's *flexible* update, which downloads in the background while the player keeps playing.
    - When the download finishes, a toast "Update downloaded. Restart to finish." appears on Home with a **Restart** button.
  - **Maintenance:** if the server reports maintenance, the Maintenance screen replaces the title screen.
  - **No connection:** if the check fails, the game retries once. It then continues in offline mode, but only if the installed version is not below the last `min_supported_version` it saw.
    - The title screen shows a small "Offline" chip.
    - Social, shop and cloud save stay off until the connection returns.
    - If the installed version is already known to be too old, the Update required modal shows straight away.
  - **iOS later:** the same two modals, using the App Store lookup instead of Play's API.
- **Between-area loading** (realm, Raid, summon, any load > 300 ms between scenes). Mockup `screens/28-area-loading.png`, animation `art/wip/brand/area_loading_preview.gif`. Fade the scene to navy (3 steps), then the monogram ×2 sits 24/20 from the bottom-right corner with a glint running around its ring and "Loading…" to its left, vertically centred on it. When ready, fade the new scene in (3 steps). Loads under 300 ms skip the overlay and only fade.
- **Battle speed** does not affect any of these (they are outside battle).
- **Age screen:** title, year wheel (default blank, not a pre-filled adult year), Continue (disabled until picked). Shown once.
- **Forced update:** see "Update check" above (`screens/30-update-required.png`).
- **Maintenance:** full screen with message and countdown; single-player still playable if the build allows offline (C1 decides), social and shop show offline state.

### 6.2 Modes (full) — owner-chosen "Temple Steps" layout (2026-12-12; mockup `screens/07-modes.png`; to be refined later)
- **Top: mode tabs** Story · Infinite · Legends · Raids · Events (locked tabs show a lock; tap → the unlock requirement).
- **Left column: chapters** (220 wide): one card per chapter with its background picture, myth and part, name, and acts cleared ("2/10"); locked chapters are dimmed with the requirement ("Clear Othrys").
- **Middle column: acts** (330 wide): the chapter's elements and "2/10 cleared"; 10 rows (act number, name, BOSS tag on Acts 5 and 10, and on the right "✓ claimed", NEXT or a lock). The next act glows.
- **Right column: the chosen act** (384 wide):
  - act number and name; a **wave 1 preview** on the chapter background (your squad vs the first enemies);
  - waves, Elites from wave 10, boss on wave 15; **"Strong here"** elements;
  - **Recommended Power bar** (red / yellow / green, GDD §9.9) with the squad's marker and both numbers;
  - **Enemies frame**: headshots of the act's enemies with element badges and names, the Elite (crowned) and, on Acts 5 and 10, the boss headshot with a boss tag;
  - **Rewards frame**: First clear tiles (Offerings, Myth Sigils, Fate Thread, XP and Gold ×3) and Each replay tiles (Offerings, Sigils), each tile icon + amount, tap → item info;
  - **Fight**, **Auto-Next** and **Auto-Repeat** switches (Auto-Next wins).
- The Infinite, Legends, Raids and Events tabs reuse the same three columns (chapter / list of waves, trials or bosses / detail with enemies and rewards frames).

### 6.3 Squad (full) — owner-chosen "Frieze & Scroll" layout (2026-12-12; mockup `screens/05-squad.png`)
Squad, roster and selected-unit detail on **one screen, with no top tabs** (Gear, Pets and Codex stay reachable from the Home menus).
- **Top: the squad frieze** (panel 944 × 150): the 4 units stand full size on a marble ledge over the current battlefield, left to right **Back L · Back R · Front L · Front R**, each labelled on the ledge with name and level. Tap a unit to select it; drag one from the roster onto a slot to swap. Left end: **preset chips 1 · 2 · 3** and squad Power. Centre top: synergy plaque (pantheon bonus, role bonus). Right end: **Equip Best** (before/after Power preview, one tap confirms; GDD §9.9), pet slot and helper slot.
- **Bottom left: roster** (panel 600 × 298): search box and **Role / Myth / Sort** filters; the grid scrolls inside the panel (fade + gold scrollbar), and **Release** and **Auto-release** buttons sit under it (§6.4 describes both); a grid of 64 × 76 **unit cards**: tier-metal rim, a **head-and-shoulders portrait** (the same crop as the Home ultimate medallions, not the full body), level on a dark fade at the portrait's foot, Ascension stars in a band below, name under the card, a green check for units in the squad and a **red dot when an upgrade is ready** (copies for Ascension, an evolution, a Blessing roll). Tap a card to show it in the scroll; tap again for Unit detail (§6.5).
- **Bottom right: the detail scroll** (parchment, 336 × 298): unit art, name, tier · element · role, level, stars, HP / ATK / Power, passive, ultimate, Blessing, **Swap in** and **Upgrade** (red dot when ready; opens Unit detail on the right tab), "Details ›".

### 6.4 Bag (full, tabs Pets · Inventory · Codex)
- **No Units tab.** The Squad roster (§6.3) is the one place to browse and manage units. Under it: **Release** (bulk mode: multi-select, hold-to-confirm) and **Auto-release** → modal with one row per tier (Mortal, Hero, Demigod, God): Off · Release to Essence · Feed to Ascension, plus an **Include shinies** switch per row (default off; turning it on asks for confirmation and mentions Shiny Transfer). Footer line: "Primordials, first copies, locked units and paid items are always kept."
- **Pets** (`screens/25-pets.png`): same controls as Units and Inventory: search field · Sort dropdown (Rarest, Level, Newest, Name) · Tier dropdown; element chips (All, Flame, Tide, Storm, Divine, Abyss); then one scrolling grid, 6 per row, with a bottom fade and gold scrollbar. Storage count ("14 / 100") beside the tabs; Hatch (with odds), Sell / Salvage (bulk mode uses the same filters) and Egg odds stay pinned under the grid.
- **Inventory** (`screens/26-inventory.png`, owner 2026-12-13): one scrolling grid instead of category columns, so a type with many items (one crest per evolution line, one sigil per realm, event relics) never overflows.
  - **Top row:** search field (matches item names as you type) · Sort dropdown (Rarity, Amount, Name, Recently gained) · Hide empty switch.
  - **Type chips:** All · Upgrade (XP Scrolls, Ore, Beast Spirit, Dust) · Evolution (Crests, Divine Cores) · Sigils · Tickets (Raid Tickets, Fate Threads) · Event (relics). One active at a time; the choice and sort are remembered.
  - **Grid:** 5 per row, item frame A tiles with names under them; rarest first, then amount; empty items sink to the end and show dimmed. Bottom fade and a gold scrollbar show there is more.
  - Tapping a tile highlights it and fills the source panel on the right (what it does, where to get it, Go buttons).
- **Codex:** units by myth (owned / silhouettes), enemies bestiary, comic rewatch, collection milestones track with claim buttons.

### 6.5 Unit detail (full) — owner-chosen "Shrine" layout (2026-12-12; mockup `screens/06-unit-detail.png`)
Everything on **one page, no tabs**. The header shows the unit's name; swipe left or right moves to the previous / next unit in the list.
- **Centre: the shrine** (440 × 300): the unit's full-body sprite large on a marble pedestal in its myth's temple. Top: **form switch Normal · Shiny · Skins** (Shiny shows the shiny palette, greyed if not owned; Skins previews owned and shop skins). Left of the unit: element icon and badges for element, role(s) and myth. Right: tier badge and the **3 gear slots (Head · Body · Arm)** on a rack; tap a slot → gear picker (equip, enhance to +10, **gear Ascend**, salvage, lock); empty slots say where the gear drops.
- **Below the shrine** (440 × 150): Ascension stars and "copies ready", Power, Blessing name and rarity, active set bonus; buttons **Add to squad** (or "In squad"), **Ascend** (pick copies, preview, hold-to-confirm; red dot when ready) and **Evolve** (requirement checklist with "Where to get" links; locked with the reason when not possible, e.g. Gods don't evolve).
- **Left column: stats** (250 × 456): HP, ATK, DEF, SPD, CRIT, CRIT DMG, Energy gain, Lifesteal, each with its bonus in green (tap for the breakdown); level and XP bar; **Level up** and **Max** with the XP Scroll and Gold cost.
- **Right column: skills and lore** (250 × 456): Ultimate (with **Enhance**, Myth Relic cost and skill level), Passive, Basic, then the unit's lore. **Blessing** opens from the Blessing line under the shrine: current Blessing, Attunement, **Roll** (1 Thread), **Focused roll** (3 Threads), odds, Lock Blessing.
- **Shiny Transfer** appears as a button under the shrine when a shiny copy of the same line exists: source / target, cost, hold-to-confirm.

### 6.6 Summon (full)
- **Left (180 px):** banner list: Standard Temple, Featured Shrine (countdown), **Altar** tab. Locked banners stay in the list, greyed out, with "🔒 Unlocks at Lv {n}" in amber in place of their subtitle (Featured Shrine: Lv 42; Altar: Lv 8); no footnote under the list.
- **Summon buttons** show the price with the Offerings icon (x1 100, x10 1.0K, x100 10.0K). No "Offerings = N x100s" line under them. Any button that costs a currency shows that currency's icon, never its name (e.g. pet Level up: Beast Spirit icon + 120).
- **Centre:** banner art (the featured God's sprite large on a shrine background), **God pity bar** "God guaranteed in 412", odds button (ⓘ).
- **Bottom:** **x1 · x10 · x100** cost buttons, **Auto-summon** button → modal: stop conditions (Demigod+, God+, Primordial, any shiny, after N summons) and Start.
- **One-by-one reveal** (no Summon Skip; mockup `screens/32-summon-reveal.png`, built by `screens/src/build_reveal.py`; preview `art/wip/summon/one_by_one.gif`):
  - **Stage:** ink background with a soft radial glow in the tier colour behind the card.
  - **Counter:** `120 × 24` plaque centred at x 420, y 30: "4 / 10" (for x100 and auto-summon "37 / 100", "1,204").
  - **Card:** `300 × 372` frame at x 330, y 74 with a rim in the tier metal (Mortal grey, Hero bronze, Demigod silver). Inside: tier-colour glow, the unit sprite ×2 (256 px) centred at the top, 5 tier stars (16 px, 20 px apart) above a flat bronze name plate `260 × 74` (name 20 px, tier 14 px in the tier colour, "· Shiny" added for shinies, which also get the glimmer). NEW badge on the card's top-right corner.
  - **Entry (per pull):** a tier-colour flash and the card pops in from 85 % over 0.3 s, with the tier stinger.
  - **Tap anywhere** for the next pull; "Tap for next" sits under the card. A God or Primordial pull plays its cutscene in its turn instead of a card. After the last pull, the results grid appears.
  - **Locked "Skip · Pass" button** (stone, `150 × 46`, top-right at x 790, y 20) when the pass isn't owned; it opens the pass page. Pass owners who turned Summon Skip off see a working **Skip** button there instead, which jumps to the results.
- **With Summon Skip** (season pass): straight to the results grid; if the batch has Gods or Primordials, only the rarest pull's cutscene plays first (preview `art/wip/summon/with_skip.gif`).
- **Results** (both amounts use the same look: world background, ribbon, tiles with names, outcome badges):
  - **Sort (owner rule):** **kept units first**, rarest first (God → Demigod → Hero → Mortal; shiny, then new, then other kept copies); then **consumed copies**, rarest first, fed to Ascension before released.
  - **x10** (`screens/04-summon-results.png`): 5 × 2 grid of 72 px tiles (the best kept pull at 96 px with a glow), name and tier under each tile; badges NEW (red), "→ ★" (gold, fed to Ascension), "+N" with the Essence gem icon (ice, released). Summary plaque "Kept 3 · Fed to Ascension: 3 · Released: 4 → +4 Essence"; Again x10 (gold) and Done (navy).
  - **x100 and auto-summon** (`screens/33-summon-results-x100.png`, built by `screens/src/build_results100.py`): same style, **10 per row**, 56 px tiles in 92 × 84 cells with the name under each tile (13 px; grey for consumed copies). The list sits in a 916 × 364 area at x 20, y 62 and **scrolls vertically** (fade on the bottom edge, gold scrollbar at x 942). Kept God and Demigod tiles get a gold glow; shinies a white rim and sparkles. Summary plaque at y 434; Again x100 (gold, `200 × 56`) and Done (navy, `180 × 52`) at y 476. Auto-summon uses the same list with its total in the ribbon.
  - **Consumed tiles** (fed or released): `grayscale(1) brightness(.55)`; released tiles add the crack overlay (`img/ui/crack_56.png`, `crack_72.png`). Their badge keeps its colour.
  - **Reveal cards** (one by one; sample `art/wip/summon/reveal_consumed_cards.png`): a consumed copy's whole card goes grey (`grayscale(1) brightness(.62)`) and a stamp `280 × 70`, rotated -8°, crosses it at card y +128: gold "Fed to Ascension" with "{unit} ★ up", or ice-blue "Released" with "+N Essence". Shiny cards carry the 35 px shiny mark on the frame's top-left corner. Released cards also get the crack overlay `img/ui/crack_card.png` (300 × 372) and six ice Essence shards drifting up. In the game the card plays 0.3 s in colour, then the grey and the stamp land with `summon_card_settle`.
- **Rare-pull cutscenes** (GDD §6 summons; samples `art/wip/cutscenes/god_zeus.gif`, `god_zeus_shiny.gif`, `primordial_kronos.gif`; built by `art/tools/cutscenes.py`):
  - **Layout** (960 × 540):
    - The showcase sprite ×2 (512 px), centred, top at y -24 for a God and -8 for a Primordial, bobbing ±3 px.
    - The name plate is 520 × 112, centred at y 416, and slides up 150 px over 5 frames; the name stamps in one letter every 2 frames. It's navy with a gold frame. It holds three lines centred in the plate: the tier at plate y +24 (PixelifySans 16, gold for God, violet `#c98ce8` for Primordial, ice for shiny), the name at +56 (Silkscreen Bold 32, white) and the title at +88 (PixelifySans 16).
    - "Tap to continue" sits top-right and blinks.
  - **Timings:** 20 fps. God: about 6 s to the name plate. Primordial: about 8 s. Beat-by-beat list in GDD §6. Per-unit data: `eyes` crop box, `eye_spot`, realm background, signature ultimate effect and which of its parts to use (`art/tools/cutscenes.py` `UNITS`).
  - **Stars:** 4 (God) or 5 (Primordial), 32 px, popping onto the plate's top edge one every 2 frames after the name.
  - **Settings:** Summon cutscenes: Always / New units only. Summon Skip: On / Off (shown only while the season pass is active; default On).
  - **Audio hooks:** `summon_god` and `summon_primordial` start on the first flash; the Primordial's silence lasts for the black frames. Buttons: Again (same amount), Done. Auto-summon shows a live counter and a Stop button.
- **Odds modal:** per-tier rates, rate including pity, per-unit rates for the Featured Shrine, shiny rate, God pity rules, pool list. Scrollable.
- **Altar:** list of craftable Gods and Primordials (met in battle or seen in pool), Essence cost, Craft (confirm).

### 6.7 Event (full)
Event header art and countdown; tabs **Story** (event stages), **Milestones** (point track with claims), **Shop** (Event Point exchange); limited unit preview with "Earnable free" tag.

### 6.8 Quests (side panel, right)
Tabs Daily · Weekly · Achievements; each row: description, progress bar, reward icons, Go (jumps to the place) / Claim. "Claim all" button. Reset timer at the top.

### 6.9 Mail (side panel, right)
List of messages (system, rewards, compensation) with expiry; open → text + attached rewards, Claim; "Claim all", delete read.

### 6.10 Pass (full)
Season name and countdown, tier and pass XP bar, two tracks (Free / Paid) as a horizontal scroll of 50 tiers, claim buttons, **paid track lock with price** and the list of paid perks (3x battle speed, Summon Skip, shiny season unit, skin, frame, effects, Ichor).

### 6.11 Shop (full)
Tabs: **Offers** (Newcomer's Offer while active, Supporter pack, Ad-Free Pass) · **Offerings** (4 cash packs, owner decision 2026-12-13) · **Passes** · **Skins** (preview on the unit sprite) · **Ichor** (packs). Mockup `screens/35-shop.png` (built by `screens/src/build_shop.py`):
- **Offers tab:** a large **featured card** (580 × 400, violet with a gold meander frame) for the Newcomer's Offer while it's active: red title ribbon, "Ends in 71:58 · once per account", a fan of three God portraits with a "?" badge (God of your choice · pick 1 of 8), its five reward tiles (500 XP Scrolls, 300K Gold, 3,000 Ore, 3 days of 3x speed, Laurel frame) and a **Buy $1.99** button. After the offer ends the featured slot shows the current season pass.
- **Right column:** three product cards (332 × 124): Supporter Pack ($2.99: founder frame, title, Ichor), Ad-Free Pass ($4.99), Pilgrimage Pass ($4.99: 3x speed, Summon Skip, shiny unit, countdown). Each has its reward tile, name, one-line contents and a gold price button.
- **Offerings tab** (`screens/41-shop-offerings.png`): a 2 × 2 grid of pack cards (456 × 180): a pile of offering bowls that grows with the pack, the amount (Offerings icon + 20.0K / 110.0K / 240.0K / 500.0K), "Offerings · N summons", a red "+10% / +20% / +25% bonus" ribbon on the larger packs, and a gold price button. Footer: "Summon rates are shown on the Summon screen · bought Offerings don't count toward the daily farming cap". The tab is hidden where `ff_offering_packs_<CC>` is false.
- **Newcomer's Offer popup** (`screens/08-shop-offer.png`): 620 × 420 modal over the dimmed shop with the same God fan, the five reward tiles, Buy $1.99 and Later (no footer line, owner 2026-12-13).
Every price comes from Google Play Billing via RevenueCat in local currency. Purchase → Google Play sheet → result modal (success list or error, §7). **Limited offers are shown from day 1** (owner decision): the Newcomer's Offer opens with the shop at Othrys Act 3 with a real 72-hour countdown (`design/ftue.md` §5). Every countdown must be genuine: an offer never resets or comes back after its timer ends.

### 6.12 Social (full)
Tabs **Friends** (list with online dot, Power, DM and remove), **Requests**, **Recommended** (add), **Support unit** (pick your lent unit; shows borrows today), **Friendship shop**. Friend code with copy button, invite link (referral). Guests see a "Link Google Play Games to use friends" card instead.

### 6.13 Chat (side panel, left)
Tabs **World** (language channel) · **DMs** (thread list → thread). Message row: avatar, name, level, text, time; long-press → **Report / Block / Mute**. Input box with send (rate-limit countdown when hit). Under-13 and chat-off players see "Chat is off" with the reason. Posting locked until Othrys Act 5 (read-only banner).

### 6.14 Settings (full)
Sections: **Sound** (music, effects, sliders) · **Display** (Large text, reduce flashing, damage numbers, battery saver, clip-mode guide, show tips) · **Notifications** (per category, quiet hours info) · **Account** (player ID with copy, link Google Play Games, purchase history, restore purchases) · **Privacy** (privacy policy, terms, ad personalisation / consent form, data request) · **Chat** (on/off, blocked players) · **Support** (contact form, FAQ) · **Delete account** (typed confirmation) · version number.

### 6.15 Offline rewards modal
Time away (capped), reward grid (Gold, Ore, XP Scrolls, Offerings trickle, Eternal Dust), **Claim** and **Claim 2x (ad)** buttons. First claim triggers the notification pre-prompt (GDD §9.7).

### 6.16 Battle result modals
- **Clear:** reward popup (§5.7) with Next / Repeat / Back to map; Auto-Next skips it and shows a 1.5 s toast instead.
- **Wipe:** "Your squad fell" + **Revive (ad)** (or "Revive" free when no ad is available or with the Ad-Free Pass), **Retreat**, and tips (RP badge, "Try Equip Best", "Upgrade units" with links).
- **Raid end:** damage dealt, tier reached, rewards.

### 6.17 Other modals
- **Login rewards:** 7-day row, today highlighted, Claim; missing a day pauses, never resets (GDD §9.7).
- **Unlock moment:** new feature card (icon, name, one line) + "Show me" (starts the hint) / "Later".
- **Google link prompt** (Act 4 and before first social use): why it matters (protect progress), Link / Not now.
- **Notification pre-prompt:** one sentence why, then the Android system prompt.
- **Profile:** see §3.1. Layout (`screens/22-profile.png`, 560 × 356 modal): identity column left (avatar 88 px, name, Rename, Lv and XP bar); 2 × 2 stat tiles right (icon well, label over value: Squad Power, Story, Collection, Support unit) with the Player ID row and Copy under them; full-width Guest account banner with Link account; Settings centred at the bottom.

---


### 6.18 Marketplace (v1.2, GDD §9.11; mockups made before v1.2 work starts)
- **Pass perks shown in the UI:** the listing counter reads `n / 1` without the pass and `n / 10` with it, with a small gold pass badge beside it. The fee and tax rows show the player's own rate (5% / 30%, or 3% / 20% marked "Pass rate"). At the cap, the Sell button is disabled with "Listing limit reached" and, without the pass, a one-line pass note under it (no pop-up).
- **Mockups:** `screens/36-market-browse.png` to `40-market-listings.png` (2026-12-13). Sell has Units, Gear, Materials and Cosmetics like Browse; untradable items stay visible, greyed with a lock and the reason (Not shiny, Below God, Paid item in your region…). Prices use the Offerings icon and the 1.0K number rule.
- **Entry:** Home menu → Marketplace. When it unlocks (Chapter 2 cleared and Google Play Games linked), Pythia shows a one-time hint.
- **Browse:**
  - Tabs: Units, Gear, Materials, Cosmetics.
  - Filters: myth, tier, element, role, gear set, slot.
  - Sort: price, newest.
  - Each listing card shows the item tile, the price in Offerings and the time left.
- **Item detail:**
  - Full stats. Units show their base-form stats, because they arrive at level 1.
  - A 7-day price sparkline and the band (±20% of the 7-day average), or "Open pricing · set any price for N more days" during the item's first week.
  - Buy (gold button).
  - A short "Bought items can't be relisted for 7 days" note.
- **Sell:**
  - Pick from tradable inventory. Bound items are greyed out with a lock and a "Not tradable" tag.
  - The price field shows the allowed band, plus a fee and tax preview ("You receive …").
  - Units show a red reset warning listing what will be lost, and need a second tap to confirm.
- **My listings:** active listings with a cancel button (the fee isn't refunded), sold and expired history, and mail links.
- **States:**
  - Locked (gate text).
  - Region-bound paid items show "Not tradable in your region".
  - Offline: the tab is disabled.

## 7. States

| State | Where | Behaviour |
|---|---|---|
| **Loading** | Any server call > 300 ms | Button shows the spinner state; full-screen lists show 6 skeleton tiles |
| **Offline** | Social, Chat, Shop, cloud save, events needing the server | Banner at the top of that screen: "You're offline. This needs a connection." + Retry. Single-player play never blocks |
| **Server error** | Same | Toast "Something went wrong. Try again." + error code in small text (for support) |
| **Purchase failed / cancelled** | Shop | Cancelled: no message. Failed: modal with the store's reason and "Nothing was charged" when true. Pending: "Waiting for Google Play" with auto-refresh |
| **Ad unavailable** | Ad buttons | Button disabled with "No ad right now" — except **revive**, which becomes free (GDD §9.1) |
| **Empty** | Every list | Icon + one line + one action, e.g. Pets: "No pets yet. Eggs drop in Amduat." · Friends: "Add friends with a code or from Recommended." · Mail: "No mail." · DMs: "No messages yet." |
| **Locked** | Rails, tabs, modes | Lock icon; tap → toast with the unlock condition |
| **Daily cap reached** | Offerings | Pill shows the full cap meter; toast once per day "Daily Offerings cap reached, resets in 6h 12m" |
| **Storage full** | Pets (100), gear (200) | Red count; new drops go to Mail (kept 7 days) with a toast "Pet storage full: extra eggs sent to Mail" |

---

## 8. Motion, sound and haptics hooks

| Moment | Motion | Haptic | Sound (B4) |
|---|---|---|---|
| Button press | 2-frame press | — | `ui_tap` |
| Panel open / close | Slide 180 ms ease-out | — | `ui_open` / `ui_close` |
| Ultimate tap | Medallion flash, hit-stop by rarity, focus dim, gold light shaft, frieze banner (GDD §4.8) | Light (God and Primordial: medium) | per-unit ultimate; chain link sting rises in pitch with x2–x4 |
| God / Primordial / shiny pull | Reveal | Medium | `summon_god` / `summon_primordial` / `summon_shiny` |
| Reward claim | Icons fly to counters 400 ms | — | `reward_small` / `reward_big`, then `currency_tick` … `currency_end` |
| Unlock moment | Card scales in with sparkles | Light | `unlock` |
| Error / not enough | 2 px shake of the button | Light | `ui_error` / `ui_insufficient` |

Full sound list, triggers, mixing and the sound manager rules: `art/audio.md`.

Battery saver halves particle counts and turns off screen shake.

---

## 9. Accessibility

- **Large text** (Settings): 12 → 16, 16 → 24; layouts reserve space for it (text boxes are sized for Large).
- **Element and RP shapes**, not colour only (style guide §7, §5.13).
- **Reduce flashing:** ultimate flash at 30% strength and no screen shake.
- **No time pressure on choices:** every modal waits, except the auto-play revive's 10 s skip (it only applies with Auto on).
- **Left-handed layout** (Settings → Display → Swap sides): swaps the left battle-control column and the right nav column; Summon stays bottom-right.
- **Cut-ins** (Settings → Display): All / First per wave / Off (GDD §4.8). Reduce flashing also softens the ultimate's white flash and light shaft.
- Long-press on any icon shows its name.

---

## 11. Fixes from the mockups (v1.1)

| Found | Fix |
|---|---|
| The bottom bar didn't fit 640 px: ticker 120 + pet 40 + 4 cards + helper + Summon + gaps = 652 | Ticker narrowed to 96; fixed x positions in §3.4 (total 630) |
| Silkscreen at 12 px is too wide (the stage plate wrapped) | Silkscreen only at 8 px; Pixelify for 12 px body (§2.1) |
| Pixelify's 5 reads as S at 12 px ("Wave 7/1S", "71h S8m") | Small numbers use Silkscreen 8 or the custom number font (§2.1, style guide §9) |
| Shortcut row needs 5 icons once the Offer icon exists | Row starts at x 500: Offer, Events, Pass, Quests, Mail at x 500 / 528 / 556 / 584 / 608 |

## 10. Changes to other docs (applied when this doc is approved)

| Doc | Change |
|---|---|
| `art/style-guide.md` §9 | Add: unit card 68 × 68 (64 portrait + bars overlaid), left-rail button 48 × 44, header bar 48 px, side panel 320 px, pointer finger 4 frames |
| `art/asset-manifest.md` (B3) | UI pieces listed here: 9-slices (primary, secondary, danger, panel, card frames ×5 tiers), icons (rail, right column, shortcuts, status), pointer, skeleton tile |
| `GDD.md` §11 | Points to this doc for layouts; adds the Profile modal and left-handed option |

# Store listing (D3)

**Status:** **Approved v1.0** · 2026-12-13 (owner; ASO pass added §3.6, §10).
**Research behind it:** `App Ideas/reports/Mobile game store listing creative.md` (12 live competitor listings, ASO test studies, current Google and Apple rules).
**Built here (planning machine):** logo, app icons, feature graphic, all store text, the screenshot and video plans.
**Built on the dev machine (after the build):** the 8 phone and 4 tablet screenshots and the promo video, from the real game, following §6–§7 exactly.

---

## 1. Rules for every listing asset

1. **Real game only.** Screenshots and video are captures of the actual build. No concept art, AI video or cinematic trailer. A "not actual gameplay" note does not make a misleading asset acceptable.
2. **Never in the title, icon, feature graphic or screenshots:** "Free", "#1", "Best", "Top", "New", years, prices, "% off", download counts, award or ranking badges, emojis, store badges, device frames, fake notification dots, "Play now" or other calls to action.
3. **No paid items in images.** The shop, Newcomer's Offer, prices and season-pass rewards never appear in a screenshot or the video.
4. **Purchases are always disclosed in text** (§3.4 closing paragraph). Never write "no pay-to-win", "you can't buy summons", "every summon is free" or "no purchases" (Offerings are sold in the shop since 2026-12-13): the paid pass's 3x speed speeds up Offerings farming and its paid track holds a shiny unit.
5. **Lettering is scripted, never drawn by the AI art tool** (it misspells). Captions use the house fonts and are centred exactly in their band (UI sizing and centring rule).
6. **Pixel-perfect scaling only:** whole-number nearest-neighbour scales (the world canvas 640 × 360 × 3 = 1920 × 1080).
7. **Myth names are fine; franchise looks are not.** Zeus, Thor, Ra and the others are public domain; nothing may resemble Marvel, *God of War*, *Smite* or *Age of Mythology* designs.

---

## 2. Brand assets (made, `assets/brand/`)

All three are rebuilt by script from `art/tools/brand/` (`logo.py`, `icons.py`, `feature.py`). Previews: `art/wip/brand/`.

| Asset | Files | Use |
|---|---|---|
| **Stacked logo** | `logo_stacked_1x.png` (131 × 39), `logo_stacked_x6.png` | Boot and splash screen, loading screen, video end card, feature graphic (×2), social headers |
| **Horizontal logo** | `logo_horizontal_1x.png` (173 × 16), `logo_horizontal_x4.png` | Screenshot corner (frame 1), small banners |
| **Monogram** | `logo_monogram_1x.png` (26 × 26), `logo_monogram_x8.png` | Favicon, social avatar, loading spinner, places where words don't fit |
| **App icon, control: Zeus** | `app_icon_zeus_512.png`; adaptive `app_icon_zeus_fg_432.png` + `app_icon_zeus_bg_432.png` | Store icon and Android launcher icon (default) |
| **App icon, challenger: Kronos** | `app_icon_kronos_512.png` + `_fg_432` / `_bg_432` | Store icon A/B test (§9) |
| **Monochrome icon** | `app_icon_monochrome_432.png` (lightning bolt) | Android themed icons (Android 13+; auto-theming since Android 16) |
| **Feature graphic** | `feature_graphic_1024x500.png` (composed at 512 × 250, ×2) | Play video cover and large-format tiles |

**Logo:** "PANTHEON" in gold, "LEGENDS" in marble, both in Silkscreen Bold, 1 px dark outline, carved-stone depth, gold diamond ornaments. Lettered by script from the font, no AI. **Before it's locked:** run the trademark search on "Pantheon Legends" (USPTO, EUIPO, WIPO, a Google Play name check), already an open item in GDD §13.

**App icons:**
- **Design rules:** one god's face filling the frame, open-mouthed battle cry, glowing eyes, bright single-colour background with rays, no text.
- **Zeus (control):** shouting, blue lightning eyes, a golden thunderbolt beside his face, on electric blue. PixelLab bust #2 of 4 (`art/wip/icon/`), 128 px × 4.
- **Kronos (challenger):** roaring, solid-gold eyes, clock-gear halo, on violet. Bust #4 of 4.
- **Specs:**
  - Store icon: 512 × 512 opaque 32-bit PNG, square. Google adds the rounded corners and shadow, so neither is drawn in.
  - Launcher icon: adaptive, 108 dp layers (432 px at xxxhdpi). The face sits inside the central 66 dp (264 px) safe zone, and the bust's cut edge sits on the 72 dp visible edge.
  - Checked at 48 px on light and dark backgrounds, in circle and rounded-square masks (`art/wip/brand/icons_review.png`, `icons_adaptive_review.png`).

**Feature graphic:**
- **Scene:** Zeus, Thor, Ra and Ishtar charge Tiamat in her vortex arena (`bg_apsu_boss`). The logo and an "IDLE RPG" ribbon sit top left, out of the cropped edges, with a bright background and no other text.
- **Spec:** 24-bit PNG, no transparency.
- **Alt text** (101 characters): *Pixel-art gods Zeus, Thor, Ra and Ishtar face the primordial Tiamat beside the Pantheon Legends logo.*

---

## 3. Google Play text

### 3.1 Title (30 max)
**Pantheon Legends: Idle RPG** (26). Fallback if "AFK" searches prove worth it: "Pantheon Legends: AFK Idle RPG" (30). Titles can't be A/B tested on Play; a switch would be a dated before/after change.

### 3.2 Short description (80 max) — two versions for the A/B test
- **A (control):** *Summon Zeus, Thor, Ra and Tiamat in a pixel-art idle RPG. Loot piles up offline.* (80)
- **B:** *Summon mythology gods in a pixel-art idle RPG. Auto battles, AFK loot offline.* (78)
- **Why these two:** Google weighs the short description heavily for search. A leads with the god names people search for; B packs the genre terms (mythology, idle RPG, auto battle, AFK, offline). Both keep "idle RPG" and "summon".

### 3.3 Long description (4,000 max; draft ≈ 2,300)

> Summon gods from Greek, Norse, Egyptian and Mesopotamian mythology and lead them in a pixel-art idle RPG that auto battles and earns AFK loot even while you're offline. The gods are scattered and the Primordials are loose. Build your squad and take them back.
>
> **GODS OF FOUR MYTHS**
> Zeus, Thor, Ra, Ishtar and more: collect 24 heroes, demigods, gods and primordials from Greek, Norse, Egyptian and Mesopotamian myth. Raise mortals into legends, evolve heroes into gods, and hunt for rare shiny forms.
>
> **SUMMON WITHOUT LIMITS**
> A gacha hero collector where every stage pays Offerings, the currency you summon with. Climb higher, earn more, and pull again and again. Summon rates are shown in the game.
>
> **IDLE PROGRESS, REAL STRATEGY**
> Your squad of four auto battles on its own, wave after wave. Build around pantheon and role bonuses, equip gear and pets, roll Blessings, and tap a god's ultimate at the right moment to chain a combo across your whole team.
>
> **LOOT WHILE YOU'RE AWAY**
> Close the game and your gods keep farming. This idle RPG pays out while you're AFK: come back to gold, XP and Offerings waiting for you.
>
> **FROM OLYMPUS TO THE DEEP**
> Fight through Othrys, Ginnungagap, the Amduat and the Apsû. Take on Legend Stages based on famous myths, push your record in the Infinite tower, and topple raid bosses like Typhon and the Bull of Heaven.
>
> **PLAY WITH FRIENDS**
> Add friends, borrow their best god as a helper, and chat with players around the world.
>
> **NEW MYTHS AND EVENTS**
> Limited events bring new legends to earn, starting with Perseus and the Trials of Olympus.
>
> Pantheon Legends is free to play. Every god can be earned through play. Optional in-app purchases include Offerings (the summon currency), a season pass, cosmetic skins and a starter offer, and optional rewarded ads give bonus rewards. Summon rates are listed in the game.

**Keyword check (ASO pass):** the first sentence (the part Google weighs most and that shows before "Read more") holds the main terms: summon, gods, the four myths, mythology, pixel-art, idle RPG, auto battle, AFK, offline. Across the text: "idle RPG" ×2 plus the title; "gods" ×7; mythology words ×7; "AFK" ×2; "auto battle(s)" ×2; "gacha" and "hero collector" ×1; "pixel-art" ×1. About 2–3% density, all in natural sentences, no keyword lists (Google penalises stuffing).

**Facts to re-check against the final build before publishing:**
- the unit count (24 summonable at launch)
- offline rewards
- the friend helper and chat
- the event name
- the realm and raid names

### 3.4 Disclosure (the last paragraph above)
**From v1.2 (Marketplace):** add to the closing paragraph: "Some items, including some from the paid season pass, can be traded with other players for Offerings in the in-game Marketplace." Re-answer the IARC random-items question and check the store's "includes random items" label at the same time (GDD §9.11, §14).
It must stay. It satisfies Google's rule that paid features mentioned in the listing are flagged as paid, and Apple's 2.3.2. Update it if the offer list changes.

### 3.6 ASO upkeep (keyword research and listing care)
- **Target terms:** *idle RPG* (title), *pixel RPG*, *AFK RPG*, *auto battler*, *gacha*, *hero collector*, *mythology game*, *gods game*, plus the god names (Zeus, Thor, Ra, Anubis). Before launch, check search volume and difficulty with a free tier of an ASO tool (AppTweak, Sensor Tower or AppFollow), then keep the five strongest in the short description and the first sentence.
- **No competitor names** anywhere in the text (Google policy), and no repeated keyword lists.
- **Screenshot captions carry search words too:** frame 1 *GODS OF FOUR MYTHS*, frame 2 *SUMMON LEGENDARY GODS*, frame 3 the idle promise. Google reads text in images for relevance, and buyers decide from the first three frames.
- **Promotional content (Play LiveOps cards):** one card per event (e.g. *Trials of Olympus*), season and major update. They show in Play search and the Events tab, and they count toward listing freshness.
- **Localised listings:** English at launch. Add machine-translated-then-reviewed listings for the top non-English soft-launch markets once data shows them (Hindi, Filipino, then Spanish and Portuguese), with captions re-rendered in the same template.
- **Ratings:** keep the review prompt rules in §5. The star rating affects both ranking and conversion, so reply to low reviews within a few days.
- **Monthly check:** ranks for the target terms, store conversion rate (visitors to installs) per country, and which A/B winner is live. Update the short description when an event or a new myth ships.

### 3.5 Other Play fields
- **Category:** Games › Role Playing. **Tags:** Idle RPG, Gacha, Pixel, Fantasy, Casual (choose from the Console list).
- **Contact email and privacy policy URL:** aimteralabs@gmail.com and `https://aimstair.app/pantheonlegends/privacy` (D1 §12).
- **Contains ads:** yes. **In-app purchases:** yes.
- **Content rating:** IARC questionnaire, answered conservatively. Fantasy violence, user chat and purchases all apply. Answer the random-items question with the paid-speed path in mind, so expect the "includes random items" note. Australia's minimum is M. Full answers in D1.

---

## 4. Apple App Store text (for the later iOS release)

| Field | Draft |
|---|---|
| Name (30) | Pantheon Legends: Idle RPG |
| Subtitle (30, searchable, no repeats of title words) | Pixel Gods & Mythic Heroes (26) |
| Keywords (100, comma-separated, no spaces, no title or subtitle words) | `afk,gacha,mythology,greek,norse,egyptian,babylon,summon,offline,retro,8bit,zeus,thor,anubis,tiamat` (98). Drop `thor` if review objects (trademark). |
| Promotional text (170, not searchable, changeable any time) | For events, e.g. *New event: the Trials of Olympus. Earn Perseus and his Gorgon-Slayer form before the event ends.* |
| Description | Same as §3.3 |

**Apple-specific rules:**
- Screenshots show the app in use.
- Previews are screen captures only.
- All creative suits a 4+ audience.
- No Android or Google Play imagery.
- No prices in the screenshots.

---

## 5. Ratings and the review prompt
- **Prompt once,** after a clear win: the first God-tier pull, or the first chapter-boss clear. Never after a loss, near the shop or during a purchase.
- **Google:** In-App Review API. It can't be triggered from a button, can't be preceded by "Do you like the game?", and has a hidden quota of about one request a month. **Apple:** at most 3 prompts a year.
- **Before soft launch:** run the closed test (12 testers for 14 days if the developer account needs it). Reviews from closed tests stay private.
- **Reply to reviews** in the Console within a few days during the soft launch.

---

## 6. Screenshots (made on the dev machine from the real build)

### 6.1 Specs
- **Phone:** 8 screenshots, **1920 × 1080 landscape** = the 640 × 360 world × 3, nearest-neighbour. This meets Google's games-promotion rule (at least three 16:9 shots at 1920 × 1080 or more).
- **Tablet:** 4 more at the same size, so large-screen listings qualify.
- **iOS later:** 2556 × 1179 (iPhone); captures at ×4 cropped to fit.
- **Captions** take at most 20% of the image.

### 6.2 Capture mode (dev build flag `captureMode`)
A debug-only toggle that, when on:
- hides debug overlays, the FPS counter, the notch padding and the red dots;
- fills the profile with fictional names (no real players);
- locks the RNG seed and the camera so a shot can be repeated;
- loads a preset save for each frame (§6.3 "Setup");
- adds a "snap" key that saves the world layer and the UI layer at ×3.

Captions are added afterwards by a script (`tools/store_captions`, written on the dev machine) from the template in §6.4.

### 6.3 Shot list (in this order; frames 1–3 must work alone)

| # | Headline (≤ 5 words, scripted) | What's on screen (real game) | Setup |
|---|---|---|---|
| 1 | **GODS OF FOUR MYTHS. ONE SQUAD.** | Home battle, Zeus's ultimate mid-strike (gold light shaft, focus dim, big numbers); Zeus 256 px showcase as a cut-out at the left; horizontal logo top left | Squad Zeus, Thor, Ra, Ishtar; Othrys B; Minotaurs |
| 2 | **SUMMON LEGENDARY GODS** | Summon x10 result with a God-tier halo reveal | x10 pull with a scripted God result (seeded) |
| 3 | **YOUR GODS FIGHT ON WITHOUT YOU** | Offline rewards popup over the battle (gold, XP, Offerings) | 12 h away save |
| 4 | **TOPPLE TITANS AND PRIMORDIALS** | Raid boss fight: Typhon at Etna, boss health bar, warning banner | Raid I save |
| 5 | **CHAIN DIVINE ULTIMATES** | Two medallions firing, Living Frieze banner, Pantheon Chain x2 | Full squad energy |
| 6 | **COLLECT THE PANTHEONS** | Squad screen (Frieze & Scroll) showing all four myths | Late-game collection save |
| 7 | **FROM OLYMPUS TO THE DEEP** | Modes screen (Temple Steps) across the four realms | All chapters unlocked |
| 8 | **ASCEND, EVOLVE, RAISE PETS** | Unit screen (Shrine) for an evolved unit with a pet | Evolved Heracles + Pegasus |

**Never shown:** the shop, prices, the pass, the Newcomer's Offer, summon odds UI, other players' real names.

### 6.4 Caption template
- **Band:** a dark navy band (`#1f1a2e` at 92%) across the top 140 px of the 1080 (13%), with a 6 px gold rule (`#d4a02a`) under it.
- **Headline:** Silkscreen Bold at 48 px (×6 of 8 px), gold-to-white ramp, 3 px dark outline, centred exactly in the band.
- **Frame 1 only:** the horizontal logo at ×3 in the band's left corner, with the headline centred in the remaining width.
- **Character cut-out** (frames 1, 2 and 6 only): a 256 px showcase at ×3 overlapping the band edge on the left. It never covers the gameplay focal point.

---

## 7. Promo video (25–30 s, YouTube, unlisted, ads off)

Sound-off design. Real gameplay from the first frame, at least 80% gameplay overall, no logo card at the start.

| Time | Shot (real capture) |
|---|---|
| 0–3 s | Cold open: Zeus's ultimate lands in battle (light shaft, focus dim, damage numbers) |
| 3–8 s | Summon x10, tiers climb to a God reveal |
| 8–14 s | Auto-battle with Auto-Next, numbers ticking up, then the offline-rewards popup |
| 14–22 s | One quick cut per realm (Othrys, Ginnungagap, Amduat, Apsû), then Typhon's raid |
| 22–27 s | Pantheon Chain: three ultimates in a row |
| 27–30 s | End card: stacked logo on the feature-graphic background, "IDLE RPG" ribbon |

- **Overlays:** at most 5 words each, the same template as §6.4, and no claims from §1.
- **Optional:** one 2-second prologue comic panel (PROLOGUE-01) between 14 and 22 s.
- **Masters:** capture at ×3 (1080p) and upload a ×6 (4K) master so YouTube keeps the pixels sharp.
- **Apple later:** up to 3 previews of 15–30 s each, screen captures only.

---

## 8. Policy checklist (before every submission)

- [ ] No banned words or badges in the title, icon, feature graphic or screenshots (§1.2)
- [ ] Every screenshot and video shot is from the current build
- [ ] No shop, prices or pass rewards in images
- [ ] Purchase disclosure paragraph present
- [ ] Summon odds visible in game (summon screen "Rates" button)
- [ ] IARC answered truthfully (chat, ads, purchases, random items); Australia M expected
- [ ] Privacy policy URL and Data Safety form match the actual SDKs (D1)
- [ ] Trademark search on the name done
- [ ] Feature-graphic alt text set
- [ ] Before the Canada and Australia phase: read the Australian Classification Board FAQ on gambling-like content and settle whether earned summons sped up by paid 3x count as "paid chance-based items"

---

## 9. Store A/B tests (India and Philippines soft launch, then repeat in Canada and Australia)

Google Play store listing experiments run one at a time per listing, A/B/B (two identical B arms must agree), for at least 7 full days each. A 90% confidence result is treated as provisional.

| Order | Test | Variants |
|---|---|---|
| 1 | App icon | Zeus (control) vs Kronos |
| 2 | Screenshot frame 1 | "Gods of four myths" vs "Summon legendary gods" vs the idle-loot frame first |
| 3 | Video | On vs off |
| 4 | Short description | A vs B (§3.2) |
| 5 | Feature graphic | Current vs a Zeus close-up version |

- **Country listings:** a custom store listing per soft-launch country keeps tests separate from the global default.
- **Sample size:** if organic traffic is too thin for a clean read, a small Google App Campaign budget may be needed.
- **Pre-registration:** only for the Canada and Australia phase. Its reward must be delivered (a one-time item).

---

## 10. Open items
1. Trademark search on "Pantheon Legends" (blocks locking the logo).
2. ~~Owner approval of the icon control and challenger and the feature graphic.~~ Approved 2026-12-13.
3. Australian classification question (§8, last item).
4. Final unit and feature counts in §3.3 after the build.
5. Keyword volumes from an ASO tool before launch (§3.6).

# Screen mockups (B5)

Mockups drawn from `design/ui-spec.md`. **Approved style:** 01 and 09 use the two-grid layout (world 640 × 360 under a 960 × 540 UI grid), rendered at 1920 × 1080. Screens 02–08 were rebuilt in the same style on 2026-12-12 (in review). Art is placeholder: test sprites from `art/wip/`, grey silhouettes for units without art, and UI pieces drawn by `src/make_ui.py` as stand-ins for the PixelLab UI kit (`art/prompts.md` §9b).

| # | Screen | File | UI spec |
|---|---|---|---|
| 01 | Home = live battle HUD (**approved style**) | `01-home.png` | §3 |
| 02 | Tutorial hint (step T2a: tap the ultimate) | `02-tutorial-hint.png` | §5.8, `design/ftue.md` §3 |
| 03 | Summon (Standard Temple) | `03-summon.png` | §6.6 |
| 04 | x10 summon results | `04-summon-results.png` | §6.6 |
| 05 | Squad (owner-chosen "Frieze & Scroll" loadout, no top tabs) | `05-squad.png` | §6.3 |
| 06 | Unit detail (owner-chosen "Shrine" layout, one page, no tabs) | `06-unit-detail.png` | §6.5 |
| 07 | Modes · Story (owner-chosen "Temple Steps" layout, to be refined) | `07-modes.png` | §6.2 |
| 08 | Newcomer's Offer popup over the shop: God of your choice + 5 reward tiles, $1.99 | `08-shop-offer.png` | §6.11 |
| 10 | Battle result · clear | `10-result-clear.png` | §6.16 |
| 11 | Battle result · wipe (Revive) | `11-result-wipe.png` | §6.16 |
| 12 | Offline rewards | `12-offline.png` | §6.15 |
| 13 | Daily login (7-day loop) | `13-login.png` | §6.17 |
| 14 | Quests side panel | `14-quests.png` | §6.8 |
| 15 | Mail (side panel): opened message with rewards, unread / read rows, Delete read, Claim all | `15-mail.png` | §6.9 |
| 16 | Pilgrimage Pass: season, tier and pass XP, free and paid tracks, tier 50 season unit and shiny, paid perks and Unlock | `16-pass.png` | §6.10 |
| 17 | Event, Milestones tab: "Trials of Olympus" example, Perseus "Earnable free", point milestones | `17-event.png` | §6.7 |
| 18 | Social, Friends tab: friend code, Copy / Invite, Friendship Points, friend rows with Support unit, DM, remove | `18-social.png` | §6.12 |
| 19 | Chat (side panel): World tab, long-press Report / Block / Mute, rate limit, input | `19-chat.png` | §6.13 |
| 20 | Boot finished + age screen: neutral year wheel (no pre-filled year), Continue locked until picked | `20-age.png` | §6.1 |
| 21 | Settings, Display section: Large text, Reduce flashing, damage numbers, cut-ins, left-handed, battery saver, clip guide, tips | `21-settings.png` | §6.14 |
| 22 | Profile modal: avatar, name, player ID, level, Power, story, collection, support unit, Google link prompt | `22-profile.png` | §3.1, §6.17 |
| 23 | Unlock moment (Ascension after Othrys Act 6): Later / Show me | `23-unlock.png` | §6.17 |
| 24 | Helper picker before a Story act: friends' support units, used-today state, No helper / Fight | `24-helper.png` | §6 flow, GDD §9.6 |
| 25 | Bag, Pets tab: search, sort, tier and element chips over one scrolling grid, pet detail panel | `25-pets.png` | §6.4, GDD §5.8 |
| 26 | Bag, Inventory tab: search, sort, hide-empty and type chips over one scrolling grid, plus the "where to get" source panel | `26-inventory.png` | §5.11, §6.4 |
| 27 | Boot loading screen after the system splash and ring-open transition | `27-boot.png` | §6.1 |
| 28 | Between-area loading overlay (animation: `art/wip/brand/area_loading_preview.gif`) | `28-area-loading.png` | §6.1 |
| 29 | Title screen: "Tap to start", Notices, Account, Repair, version and player ID (launch animation: `art/wip/brand/boot_preview.gif`) | `29-title.png` | §6.1 |
| 30 | Update required (blocks play) | `30-update-required.png` | §6.1 |
| 31 | Update available (Later / Update) | `31-update-available.png` | §6.1 |
| 32 | Summon reveal, one by one (no Summon Skip) | `32-summon-reveal.png` | §6.6 |
| 33 | Summon results x100: x10 style, 10 per row, kept units first, scrolls | `33-summon-results-x100.png` | §6.6 |
| 34 | Reward item frame samples A (Plinth) / B (Medallion) / C (Temple niche) | `34-item-frame-samples.png` | §5.4b |
| 35 | Shop, Offers tab: featured Newcomer's Offer with its rewards, product cards | `35-shop.png` | §6.11 |
| 36 | Marketplace browse (v1.2): Units tab, filters, listing cards with price and time left | `36-market-browse.png` | §6.18 |
| 37 | Marketplace item detail: base-form stats, 7-day price line, allowed band, Buy | `37-market-item.png` | §6.18 |
| 38 | Marketplace sell: tradable vs locked items with the reason, price in band, fee and tax preview | `38-market-sell.png` | §6.18 |
| 39 | Marketplace reset warning: every loss listed, second tap to list | `39-market-sell-confirm.png` | §6.18 |
| 40 | Marketplace my listings: active with Cancel, recent sold, expired and bought | `40-market-listings.png` | §6.18 |
| 41 | Shop, Offerings tab: 4 Offerings cash packs with bonus ribbons | `41-shop-offerings.png` | §6.11 |
| 09 | God ultimate, 0.4 s after the tap: focus dim, spotlight, Living Frieze, chain (**approved**) | `09-ultimate-cutin.png` | §3.5, GDD §4.8 |

**Batch 2 (not drawn yet):** boot and age screen, stage info and helper picker, battle result modals (clear, wipe, Raid end), offline rewards, login rewards, Quests and Mail panels, Pass, Event, Social, Chat, Settings, Profile, unlock moment, Unit detail's other tabs (Gear, Skills, Blessing, Evolve), Pets and Inventory.

## How to edit and re-render
- Sources are plain HTML in `src/` sharing `src/mockup.css` and `src/kit3.css` (fonts load from `assets/fonts/`). UI stand-in pieces: `python3 make_ui.py && python3 make_ui2.py` (run inside `src/`) write `src/img/ui/`; `python3 build_loadouts.py`, `python3 build_unitdetail.py` `python3 build_modes.py` and `python3 build_batch2a.py`, `python3 build_batch2b.py`, `build_batch2c.py` (each also runs `build_screens.py`) write the HTML for 02–08 and 10–26; 01 is hand-written and `python3 build_ultimate.py` builds 09 from 01 plus `ultimate_overlay.html`. Checks: `python3 center_audit.py --full` (labels centred in their boxes, UI spec 2.3) and `python3 audit.py` (text size, edges, overlaps).
- Render: `zsh screens/src/render.sh` (all) or `zsh screens/src/render.sh squad` (one). Needs Google Chrome installed.
- The dev machine can open the HTML files directly in a browser to measure positions; the numbers in the CSS are the logical pixels from the UI spec.

## Art skin (2026-12-13)

The mockups now use the PixelLab UI kit and icons (`assets/ui/`, `assets/icons/`). After any `make_ui*.py` run, run `python3 apply_kit.py` in `screens/src/`: it rebuilds panels, plaques and buttons as 9-slices of the kit (edges tiled from a clean middle strip), the coin buttons with their glyphs, the ultimate medallions with real portraits, the wave banner, currency bar, altar and frieze, and swaps every icon for the 32 px art (shown in 16 px slots). The old script-drawn stand-ins are kept in `screens/src/img_standin/`. All screens now show the style-v2 art. Full rebuild, inside `screens/src/`: `python3 make_art.py` (copies sprites to `img/u/`, `img/e/` and cuts head-and-shoulders portraits to `img/p/`, `img/pe/`), then `python3 make_ui.py && python3 make_ui2.py`, then the builders (`build_loadouts.py`, `build_modes.py`, `build_unitdetail.py`, `build_batch2a.py`, `build_batch2b.py`, `build_batch2c.py`, `build_ultimate.py`), then `python3 apply_kit.py`, then `zsh render.sh`. Silhouettes remain only where the art is intentionally undecided: the Newcomer's Offer God of your choice and the TBD Season 1 unit.

## Checks (2026-12-13)
- `python3 center_audit.py [--full]`: labels centred in their plaques, buttons and tiles.
- `python3 pad_audit.py [--full]`: text clear of its panel frame (20-unit panel inset, 10-unit box inset).
- Remaining flags are letter tails (the Q in Squad / Quests / Equip, commas in numbers) and chat rows partly under the long-press menu.

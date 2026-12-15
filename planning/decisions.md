# Decision Log (E3) — Pantheon Legends: Idle RPG

**Status:** **Approved v1.0** · 2026-12-13 (owner)

Where decisions live:
- **Product and design decisions:** `GDD.md` §16, one row per decision (the full list, kept up to date).
- **This file:** the decisions the development machine most needs, each with its reason and where it's specified, plus every decision that was **reversed or superseded**, so an old note in a doc or an asset isn't taken as current.

Rule: a new decision gets a row in GDD §16 (product) or §2 here (technical), the owner's date, and the doc section that implements it.

---

## 1. Core product decisions (with the reason)

| Decision | Why | Spec |
|---|---|---|
| Original mythology IP: Greek, Norse, Egyptian, Mesopotamian; no anime, no living-religion deities | Avoid infringement and religious offence; myths are public domain | GDD §1, §5.3 |
| Gacha where **every unit can be earned free**, but Offerings are also **sold** (4 cash packs, no limit, outside the daily cap; 2026-12-13) | Owner wants a generous free path and direct monetization; accepted loot-box compliance | GDD §8, §10, §14; economy §11.10 |
| Summons are plentiful: up to ~1,000 a day new, 5,000 mid, 10,000 late; tiny tier rates (God 0.1%, Primordial 0.001%) with God pity at 1,000 | The fun is pulling a lot; rarity lives in the rates | GDD §6; economy §3–§4 |
| Paid power the owner accepted: the season shiny (paid track), 3x battle speed (pass), Newcomer's Offer God, Offerings packs | Monetization; so never claim "no pay-to-win" or "every summon is free" | GDD §1, §10 |
| Landscape, pixel art, chibi style v2 at 128 px, static sprites with engine motion, animated effects only | Matches the reference genre; cheap to produce with AI art | GDD §11–§12, style guide |
| Ascension 0★→5★, 1 copy per star (5 copies); gear the same | Simple, one rule for units, pets and gear (2026-12-13) | GDD §7.3 |
| Story 4 chapters × 10 acts × 15 waves; Legend Stages 10 waves; Raid every 2nd chapter; egg every 3rd | Owner's structure; one new system at a time | GDD §5.4, §7.2, §9 |
| Marketplace in v1.2: shiny Gods, Primordials, shiny evolved forms (form kept), paid-track items, gear, Crests, Cores; Offerings only; 5%/30% (3%/20% with pass); 1 listing (10 with pass); open pricing for 7 days, then ±20% of the 7-day average | Player economy with strong Offering sinks and pass value | GDD §9.11; economy §11.9 |
| English only at launch; Android first; soft launch India and Philippines, then Canada and Australia, then global | Cheapest validation path for a solo developer | GDD §13, §15 |

## 2. Technical decisions

| Decision | Why | Spec |
|---|---|---|
| Package `com.aimteralabs.pantheonlegends`; publisher Aimtera Labs | Owner choice (2026-12-13) | C8 §1 |
| Flutter + Flame, Riverpod 3, freezed, Isar (drift fallback), go_router | Owner chose Flutter; one codebase for Android, web hook slice and later iOS | C1 §8 |
| Pure-Dart deterministic simulation with fixed 50 ms ticks and an own RNG | Same results on every platform; testable; offline progress and replays | C2 |
| Server-owned economy, local cache, one batched sync; summons, Blessing rolls, egg hatches, shop, claims, social, Marketplace online only | Anti-cheat and a possible Marketplace; farming still works offline | C4, C5 |
| Cloud Functions in **TypeScript** with Dart↔TS parity tests | Dart isn't first-party on Cloud Functions | C1 §3, C7 §6 |
| Firebase region `asia-southeast1` (Singapore) | Nearest to the soft-launch markets; can't change later | C1 §7 |
| All numbers in `data/*.json`, generated from `tech/tools/data_src/*.py` and validated | One source of truth, safe tuning, Remote Config overrides by JSON path | C3 |
| Rewarded ads only (AdMob, SSV for Offering rewards); RevenueCat for purchases with server webhook grants | Policy safety; server is the only granter | C6 |
| Support aimteralabs@gmail.com; pages at `aimstair.app/pantheonlegends/privacy`, `/terms`, `/delete`, `/support` | Required by Play; owner confirmed the domain | D1 §12 |
| Battlefield: 2 rows × 3 lanes per enemy side with fixed world coordinates; battle seed = SHA-256 → SplitMix64 → xoshiro128** | Deterministic placement and replays the dev machine can implement without guessing | C2 §4, §6.1 |
| Strings: `strings.md` is the source; `build_strings.py` builds `data/strings.json` and fails on missing keys; skill text is assembled from §6.7 phrases | One text source, no hand-copied keys, every data key checked | C1 §9, strings.md §6.7 |
| Summon cutscenes rendered at runtime from per-unit data (not video files) | Every God, Primordial and skin gets one from existing art; small download | C1 §9, GDD §6.1 |
| Music and SFX on `flutter_soloud` + `audio_session` | Gapless loops and voice priority (art/audio.md) | C1 §8, audio.md §9 |
| **Summoner level** (owner 2026-12-13): XP from every kill (1, Elite 5, boss 25) plus offline time at a slow rate; fast to level 50 (a casual player in about a week), then steep; cap 100 (≈ 6 months at 3 h a day); **systems unlock by level**, each chapter's content stays on that chapter | Owner wants a long account goal and level-based feature gates | GDD §7.2, economy §5.3, `data/unlocks.json` |
| UI kit: the PixelLab kit (16 source pieces + icons) 9-sliced by `apply_kit.py`; the app ships the built pieces | Matches the approved mockups exactly | Style guide §9, C1 §9 |
| No Belgium release | Owner: small market, not worth the loot-box risk | D1 §2, C8 §6 |
| No Summon Skip in the web hook slice | Owner: one-by-one tapping is the design without the pass | GDD §15 Stage 0 |

## 3. Reversed or superseded (don't follow the old version)

| Old | Now | When |
|---|---|---|
| "Never sell summons, directly or indirectly"; "You can't buy summons" pitch; "Every summon is free" claim | **Offerings packs are sold**; those claims are banned | 2026-12-13 |
| Player picks a starter (Athena, Thor or Anubis) | No starter pick: cold open, then a guaranteed x10 | GDD v1.x → v2.0 |
| Portrait 270×480 canvas, 48 px units | Landscape 640×360, 128 px chibi units (style v2) | 2026-12-12 |
| Rarity by stars; Shards | Tiers T1–T5 by frame colour; ★ = Ascension only; Shards replaced by Ascension | GDD v1.1 |
| Ascension 1★→5★, 6 copies | 0★→5★, 1 copy per star | 2026-12-13 |
| Fourth realm "Primordial Void" | Mesopotamian chapter Apsû | GDD v1.1 |
| Realm-named chapters (Olympus, Asgard, Duat) | Myth · Part · Place names (Othrys, Ginnungagap, Amduat, Apsû) | GDD v1.2 |
| 3x speed free from Othrys Act 8 | 3x only while the paid pass is active | GDD v2.2 |
| Newcomer's Offer $0.99 with Offerings and Fate Threads | $1.99, God of choice + XP Scrolls, Gold, Ore, 3 days 3x, frame | GDD v2.6 |
| Summon skip free for everyone | Summon Skip is a pass perk; otherwise one-by-one reveal | GDD v2.9 |
| 59 then 56 comic panels incl. boss and outro panels | 26 chapter-intro panels; **on hold, not made yet** | GDD v2.7 |
| Legend Stages 5 waves, 12 × W | 10 waves, 24 × W | 2026-12-13 |
| Marketplace: evolved forms never tradable; reset to base form; seeded reference prices with a 50%–300% band | Shiny evolved forms tradable and keep their form; open pricing 7 days, then ±20% of the 7-day average | 2026-12-13 |
| Marketplace: 10 listings for everyone, 2% fee, 10% tax | 1 listing (10 with pass), 5%/30% (3%/20% with pass) | GDD v3.0 |
| "Units" home coin and a separate Units screen | Units managed in Squad; home coin is the **Bag** (Pets, Inventory, Codex) | 2026-12-13 |
| Mockup approval covered screens 01–26 | All 41 mockups are the reference (34 is a sample sheet of item-frame styles; style A chosen) | 2026-12-13 |
| Basic attacks, evolution strikes and area ultimates: PixelLab effect-editor packs (and a script-drawn "v3" redraw, never shipped) | **PixelLab pro sheets**, unique per unit, generated frames only (no scripted scatter), area ultimates = one effect over the enemy line + an impact on every enemy hit; see `art/vfx-pro.md` | 2026-12-15 |
| System unlocks tied to Story acts (Othrys Act 2, 3, 4, 6–9, Ginnungagap Act 5, Amduat Act 5) | **Summoner levels**; realm content still unlocks by chapter | 2026-12-13 |

## 4. Still open (owner)
- Trademark search for the name (GDD §16 "Name") before the store listing goes live.
- Owner touch-up edits on generated art for ownership (style guide §10.9).
- Comic panels: on hold; chapter-intro scripts are ready in `design/strings.md` §10.
- Lawyer review of D1 before global launch.

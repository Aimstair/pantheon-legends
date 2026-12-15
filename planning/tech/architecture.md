# System Architecture (C1) — Pantheon Legends: Idle RPG

**Status:** **Approved v1.1** (handoff dry-run fixes (2026-12-13); v1.1 keeps every v1.0 decision) · 2026-12-13
**Implements:** `GDD.md` v3.0 §13 (tech plan, server costs), §9.6–§9.7 (social, account), §9.11 (Marketplace foundations)
**Read with:** C2 combat engine · C3 data · C4 save · C5 gacha and currency · C6 integrations · C7 testing · C8 build

**App id:** `com.aimteralabs.pantheonlegends` · **Display name:** Pantheon Legends · **Platforms:** Android first (minSdk 24, target API 36), web build for the hook test, iOS later.

---

## 1. Principles

1. **The simulation is pure Dart.** Combat, economy maths and reward calculation live in packages with no Flutter or Flame import, so they run in unit tests, on the phone, in the web build and (for validation) in Cloud Functions-compatible form.
2. **Data drives everything.** No balance number in code (C3). Remote Config overrides data at startup.
3. **The server owns the economy; the phone owns the moment.** Currencies, inventory, units, pity and summons are authoritative on the server. Battles, idle farming, levelling and squad changes run locally and offline, then sync as one bundle (C4).
4. **Rendering never decides results.** Flame draws what the simulation's event stream says (C2 §7). Battle speed, hit-stops and effects never change outcomes.
5. **One write per sync, one call per summon.** Server costs stay at the GDD §13.1 estimate.
6. **Built for Claude to write and test.** Plain code, small files, clear layers, a test beside every rule.

---

## 2. Layers

```
┌──────────────────────────────────────────────────────────────┐
│ app (Flutter)          screens, widgets, navigation, theming │
│   └─ features/*        home, summon, squad, unit, modes, …   │
├──────────────────────────────────────────────────────────────┤
│ battle_view (Flame)    BattleGame: sprites, VFX packs, camera│
│                        reads the event stream, plays audio   │
├──────────────────────────────────────────────────────────────┤
│ state (Riverpod)       providers: session, profile, wallet,  │
│                        roster, battle controller, sync queue │
├──────────────────────────────────────────────────────────────┤
│ domain (pure Dart)     sim/ combat engine (C2)               │
│                        econ/ rewards, offline, caps, pity    │
│                        rules/ evolution, ascension, gear …   │
│                        content/ typed models of data/*.json  │
├──────────────────────────────────────────────────────────────┤
│ data (Dart)            repositories: local cache (Isar),     │
│                        server API (Cloud Functions), remote  │
│                        config, asset loader                  │
├──────────────────────────────────────────────────────────────┤
│ platform               Firebase, AdMob, RevenueCat, Play     │
│                        Games, FCM, local notifications       │
└──────────────────────────────────────────────────────────────┘
```

**Dependency rule:** arrows point down only. `domain` imports nothing from Flutter, Flame, Firebase or Riverpod. `battle_view` and `app` never write to the cache directly; they go through providers.

---

## 3. Repository and folder structure

One repository, a Dart workspace with packages:

```
pantheon_legends/
├─ CLAUDE.md                     # E2: rules for the dev machine
├─ pubspec.yaml                  # workspace root
├─ packages/
│  ├─ pl_content/                # typed models + loader for data/*.json (generated from schemas)
│  ├─ pl_sim/                    # combat engine (C2), deterministic, no Flutter
│  ├─ pl_econ/                   # rewards, caps, offline calc, pity maths, Power, RP
│  └─ pl_protocol/               # shared request/response types for the server API
├─ app/                          # the Flutter app
│  ├─ lib/
│  │  ├─ main.dart, bootstrap.dart, app.dart
│  │  ├─ core/                   # theme (kit3 tokens), router, l10n, logging, errors
│  │  ├─ data/                   # repositories: cache (isar), api, remote_config, assets
│  │  ├─ state/                  # Riverpod providers
│  │  ├─ battle/                 # Flame BattleGame, components, vfx player, audio bus
│  │  ├─ features/               # one folder per screen group (§4)
│  │  └─ platform/               # ads, purchases, auth, push, analytics wrappers
│  ├─ assets/
│  │  ├─ data/                   # copied from planning repo data/*.json
│  │  ├─ sprites/ backgrounds/ ui/ icons/ fonts/ vfx/ audio/   # copied from assets/
│  │  └─ l10n/app_en.arb         # generated from design/strings.md
│  └─ test/ integration_test/
├─ functions/                    # Cloud Functions (TypeScript, Node 22)
│  └─ src/ summon.ts, sync.ts, social.ts, chat.ts, purchases.ts, market.ts, admin.ts
├─ firestore.rules, firestore.indexes.json, database.rules.json
├─ tools/                        # data build/validate (from tech/tools), strings→ARB, asset packer, sim CLI
└─ .github/workflows/            # CI (C8)
```

**Server language:** Cloud Functions are **TypeScript**, not Dart (Dart on Cloud Functions isn't first-party). The server re-implements only what it must check: summon rolls, reward caps, inventory moves and the offline/sync validation maths in `pl_econ`. Shared constants come from the same `data/*.json`, and C7 runs a **parity test** (same inputs → same outputs in Dart and TypeScript) on every economy formula the server uses.

---

## 4. App modules (features)

| Feature folder | Screens (mockup #) | Notes |
|---|---|---|
| `boot` | Boot, area loading, title, update required/available (27–31), age screen (20) | Version gate from Remote Config (C8 §7) |
| `tutorial` | FTUE T0–T8 (02) | `design/ftue.md` |
| `home` | Home battle + HUD (01) | Runs the idle battle loop |
| `battle` | Battle HUD, results, revive (09, 10, 11) | Hosts `BattleGame` |
| `summon` | Summon, reveal, cutscenes, results x10/x100 (03, 04, 32, 33) | Online only |
| `squad` | Squad, roster, release, auto-release (05) | Presets, Equip Best |
| `unit` | Unit detail, evolution, ascension, skills, Blessings, gear (06) | |
| `modes` | Story, Infinite, Legend, Raid (07) | |
| `bag` | Pets, Inventory, Codex (25, 26) | |
| `quests` | Daily, weekly, achievements (14) | |
| `pass` | Pilgrimage Pass (16) | |
| `shop` | Offers, Ichor, skins, Newcomer's Offer (08, 35) | Online only |
| `social` | Friends, helper picker, chat (18, 19, 24) | Online, Google-linked only |
| `mail` | Inbox (15) | |
| `events` | Event hub (17) | v1.1 |
| `market` | Browse, item, sell, listings (36–40) | v1.2, behind a flag |
| `settings` | Settings, profile, account deletion, support (21, 22) | |

Each feature folder holds `view/` (widgets), `controller.dart` (Riverpod Notifier) and `model.dart` (view state). Controllers call repositories and domain services, never Firebase directly.

---

## 5. State management (Riverpod)

- **Package:** `flutter_riverpod` 3.x with code generation (`riverpod_annotation`, `riverpod_generator`).
- **Root providers:**
  - `contentProvider`: the loaded, validated content (C3) with Remote Config overrides applied. Immutable for the session.
  - `sessionProvider`: auth state (guest or Google-linked), player id, server time offset, online/offline.
  - `profileProvider`: Story progress, unlocks, settings, cosmetics.
  - `walletProvider`: currencies and materials. **Two views:** `confirmed` (last server-acknowledged values) and `pending` (local earnings not yet synced). The UI shows confirmed + pending.
  - `rosterProvider`: units, pets, gear, Blessings.
  - `battleControllerProvider`: drives a `pl_sim` battle and exposes its event stream to `battle_view`.
  - `syncQueueProvider`: the outbox of actions and earnings waiting to sync (C4 §5).
- **Rule:** writes go `controller → repository → (cache + sync queue)`. The cache write is immediate, so the UI updates instantly; the server confirmation updates `confirmed`.

---

## 6. Battle view (Flame)

- `BattleGame extends FlameGame`, embedded in a `GameWidget` under the Flutter HUD (`Stack`).
- **Virtual resolution:** 640 × 360 world canvas, scaled by whole numbers (2× on 1280-wide, 3× on 1920-wide), letterboxed, `FilterQuality.none` (pixel-perfect, style guide §2). The HUD is laid out on the 960 × 540 UI grid (UI spec §2) and scaled to fit.
- **Components:** `FormationLayer` (ally and enemy slots from C2 §4), `UnitSprite` (static sprite with lunge, recoil, hit flash, death fade; units aren't frame-animated, GDD §12), `VfxPlayer` (plays `assets/vfx/<id>/pack` sheets at their anchors), `DamageNumbers`, `StatusOverlays`, `CameraShake`, `UltimateOverlay` (frieze banner, focus dim, hit-stop).
- **The loop:** `pl_sim` advances in fixed ticks (C2 §2). `BattleGame.update(dt)` asks the controller to advance `dt × battleSpeed` of simulation time, minus any hit-stop, and applies the events it returns.
- **Battery saver:** 30 fps cap, reduced particles, damage numbers optional (GDD §9.9).
- **Idle on Home:** the same `BattleGame` runs the player's current farm (Auto-Repeat or Infinite) behind the Home HUD.

---

## 7. Server architecture (Firebase)

| Service | Use |
|---|---|
| **Auth** | Anonymous (guest) at first launch; link Google Play Games (`play.google.com` provider) at Summoner level 6 |
| **Firestore** | `players/{uid}` (profile, progress), `players/{uid}/state/econ` (wallet, pity, caps, last sync), `players/{uid}/state/roster` (units, pets, gear in a few large docs), `players/{uid}/summons/ring` (last 200 results), `snapshots/{uid}` (support helper), `friends`, `reports`, `mail`, `market/*` (v1.2) |
| **Realtime Database** | World chat rooms (capped regional rooms, GDD §13.1) |
| **Cloud Functions (2nd gen)** | `summon`, `sync`, `claimMail`, `rollBlessing`, `evolve`, `ascend`, `enhanceGear`, `purchaseValidated` (RevenueCat webhook), `helperBorrow`, `friendOps`, `chatSend` (filter), `report`, `deleteAccount`, `market*` (v1.2), scheduled jobs (daily reset, report review, chat room pruning) |
| **Remote Config** | Balance overrides, feature flags, version gate, country switches (C6) |
| **Cloud Messaging** | Server pushes (events, social, DMs) |
| **App Check** | Play Integrity on Android; every callable function enforces it |
| **Analytics, Crashlytics** | C6, D2 |
| **Cloud Storage** | Nightly save backups (C4 §8) |

**Region:** `asia-southeast1` (Singapore) for Firestore, Functions and Realtime Database: closest to the India and Philippines soft launch and fine for Canada and Australia. GDPR doesn't require EU hosting; data transfers are covered in the privacy policy (D1). Set once at first deploy; Firestore's location can't be changed later.

**Which actions are server-checked** (everything that touches the economy wall, C5):

| Action | Where it runs | Online? |
|---|---|---|
| Battles, idle, Story progress, levelling, squad, Equip Best | Local, synced later | Offline OK |
| Ascension, evolution, skill enhance, gear enhance/reforge/salvage, pet level/salvage, release | Local optimistic, validated on sync | Offline OK |
| Summon, Altar craft, Blessing roll, egg hatch | Server function | Online only |
| Shop, pass, quests and mail claims, event claims | Server function | Online only |
| Friends, helpers, chat, Marketplace | Server | Online only |

Blessing rolls and egg hatches are random and earned-only, so like summons they're rolled on the server (one call, one write).

---

## 8. Pinned dependencies (resolve on the dev machine, then lock)

Pin with `pubspec.lock` committed. Versions are the latest stable on the day the project is created; the list below is the set, and C8 §3 records the exact versions after the first `flutter pub get`.

| Package | Purpose |
|---|---|
| Flutter (stable channel), Dart 3 | Framework |
| `flame` | Battle rendering and game loop |
| `flutter_riverpod`, `riverpod_annotation`, `riverpod_generator` | State |
| `freezed`, `json_serializable`, `build_runner` | Models for content, protocol and save |
| `isar` (or `isar_community`), `isar_flutter_libs` | Local cache (C4) |
| `firebase_core`, `firebase_auth`, `cloud_firestore`, `cloud_functions`, `firebase_database`, `firebase_remote_config`, `firebase_messaging`, `firebase_analytics`, `firebase_crashlytics`, `firebase_app_check` | Firebase |
| `games_services` or `google_sign_in` + Play Games plugin | Play Games sign-in |
| `google_mobile_ads` | Rewarded ads (AdMob), UMP consent |
| `purchases_flutter` (RevenueCat) | In-app purchases |
| `flutter_local_notifications`, `timezone` | Local reminders |
| `flutter_soloud` + `audio_session` | Gapless Ogg music loops with loop points, prioritised SFX voices, audio focus (art/audio.md §9; not flame_audio or audioplayers) |
| `go_router` | Navigation |
| `intl`, `flutter_localizations` | Localization (ARB) |
| `package_info_plus`, `device_info_plus`, `url_launcher`, `in_app_review`, `in_app_update` | Version gate, support, review prompt, updates |
| Dev: `flutter_lints`, `mocktail`, `golden_toolkit` or `alchemist`, `integration_test` | Tests (C7) |

If Isar isn't maintained when the project starts, use `drift` (SQLite) with the same repository interface (C4 §3).

---

## 9. Assets pipeline

- `tools/sync_assets.dart` copies `assets/` and `data/` from the planning package into `app/assets/`, renames to the Flutter layout and writes `assets_manifest.g.dart` with typed paths.
- **Sprites** stay single PNGs (pixel art is small; no atlasing needed at launch). **VFX** use their pack sheets and `manifest.json` (frames, anchors, fps). Unit basics and area ultimates are the pro set: placement and the per-enemy `ult_<id>_hit` packs are in `art/vfx-pro.md` §2–§3.
- **UI kit:** `sync_assets` also copies `screens/src/img/ui/` to `app/assets/ui/built/`: the PixelLab kit 9-sliced into every size the mockups use (style guide §9). Widgets draw these PNGs at whole-number scale; no runtime 9-slice stretching. A missing size is added to `screens/src/apply_kit.py` and rebuilt.
- **Fonts:** Silkscreen (titles), Pixelify Sans (UI), the damage-number bitmap font when made.
- **Strings:** `planning/tech/tools/build_strings.py` turns `design/strings.md` tables into `data/strings.json` (key → English; mapping rules in its header) and fails on any key the data uses but strings.md lacks. `tools/strings_to_arb.dart` converts that file to `app_en.arb` (keys with dots become camelCase ARB ids, `{name}` placeholders become ARB placeholders). Skill descriptions are assembled at runtime from the `fx.*`, `tgt.*`, `cond.*`, `trig.*` and `stat.*` phrases (strings.md §6.7). CI fails on a key used in code but missing from the ARB.
- **Audio:** Ogg Vorbis, music with loop-point JSON, SFX pooled by `sfx_manifest.json`.

---

- **Summon cutscenes** (GDD §6.1, mockups 32 and 33): rendered **at runtime** by a `CutscenePlayer` Flame component in the `summon` module, not shipped as video. It ports the two templates in `planning/art/tools/cutscenes.py` (the approved reference; its GIF/MP4 output in `art/wip/cutscenes/` is the visual target) beat for beat at 20 fps on the 960 × 540 UI grid. Per unit it reads `units.json → cutscene` (`template` god or primordial, `eye_band`, `eye_glint` or `eye_glow`, `bg`, `signature_vfx`) and the 256 px showcase sprite. The signature beat plays the unit's `signature_vfx` pack over its `bg`; Zeus's triple lightning and Kronos's clock are the bespoke versions in the script and every other unit uses its ultimate effect. Sound follows the God and Primordial cue sheets in `art/audio.md` §5.1, with the unit's own signature sound from `assets/audio/sfx/skill_sound_map.json` at the signature beat. Golden test: frames 0, 40, 80, 120 of Zeus and Kronos match the reference within the golden tolerance (C7 §7).

## 10. Performance budgets

| Budget | Target |
|---|---|
| Cold start to Home | ≤ 4 s on a mid-range 2021 Android (Snapdragon 680 class) |
| Battle | 60 fps with 4 allies, helper, pet, 6 enemies and an ultimate on screen; 30 fps in battery saver |
| Simulation | ≤ 1 ms per tick on the phone; offline calc ≤ 300 ms for 12 h (C2 §9) |
| APK/AAB download | ≤ 150 MB base (Play limit 200 MB); music streamed from the bundle, no asset packs needed at launch |
| Memory | ≤ 400 MB on a 3 GB device |
| Server | One write per sync and per summon call; ≤ 30 function calls per daily player (GDD §13.1) |

---

## 11. Feature flags (Remote Config)

`ff_events`, `ff_leaderboards`, `ff_market`, `ff_world_chat`, `ff_newcomer_offer`, `ff_offering_ads_<country>` (country switch, GDD §14), `ff_market_paid_items_<country>`. Defaults ship in `remote_config_defaults.json`; C6 lists every key.

---

## 12. Error handling and offline behaviour

- **Offline:** the app shows an "Offline" chip. Online-only buttons (summon, shop, social, market, claims) are disabled with `state.offline` text (strings §3.1). Battles and idle keep running.
- **Server errors:** every callable returns `{ok, code, data}`. Known codes map to strings (`err.*`); unknown codes show "Something went wrong, try again" and are logged to Crashlytics.
- **Conflicts:** if the server rejects part of a sync bundle, the client takes the server's state, shows a one-line mail notice when items changed, and logs the reason (C4 §6).

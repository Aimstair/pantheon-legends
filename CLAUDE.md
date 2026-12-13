# CLAUDE.md — Pantheon Legends: Idle RPG

You are building **Pantheon Legends: Idle RPG**, an original mythology pixel-art gacha auto-battler for Android (Flutter + Flame), package `com.aimteralabs.pantheonlegends`, publisher Aimtera Labs. The owner is a solo developer who builds with Claude; every design question is already answered in the planning docs. Build from them; don't redesign.

## Where things are

The approved planning package lives in `planning/` (copied from the planning machine). Treat it as **read-only reference**, except `planning/handoff-check.md` §3 (open questions) and `planning/tech/tools/data_src/` (balance numbers).

| Need | Read |
|---|---|
| What the game is, every rule | `planning/GDD.md` (v3.3) |
| Combat formulas and unit kits | `planning/design/combat-balance.md` |
| Economy numbers and pacing | `planning/design/economy.md` |
| First-time flow | `planning/design/ftue.md` |
| Every player-facing string | `planning/design/strings.md` |
| Layout, sizes, components | `planning/design/ui-spec.md` + `planning/screens/*.png` (approved mockups, 960×540 at 2×) |
| Art rules, assets, audio | `planning/art/style-guide.md`, `planning/art/asset-manifest.md`, `planning/art/audio.md`, `planning/assets/` |
| Architecture | `planning/tech/architecture.md` (C1) |
| Combat engine | `planning/tech/combat-engine.md` (C2) |
| Data files and effect language | `planning/tech/data-schemas.md` (C3), `planning/data/*.json` |
| Saves and sync | `planning/tech/save-system.md` (C4) |
| Gacha and currency wall | `planning/tech/gacha-currency.md` (C5) |
| Ads, purchases, Firebase, Remote Config | `planning/tech/integrations.md` (C6) |
| Tests | `planning/tech/testing.md` (C7) |
| Build and release | `planning/tech/build-release.md` (C8) |
| Compliance and analytics | `planning/ops/compliance.md` (D1), `planning/ops/analytics-kpis.md` (D2) |
| Build order | `planning/tech/implementation-plan.md` (E1) |
| Why things are the way they are | `planning/decisions.md` (E3) |

## Stack (fixed)
Dart + Flutter (stable, pinned with FVM) · Flame for battle · Riverpod 3 with codegen · freezed/json_serializable · Isar (or drift) cache · Firebase (Auth, Firestore, Functions in TypeScript, Realtime DB for chat, Remote Config, FCM, Analytics, Crashlytics, App Check), region `asia-southeast1` · AdMob rewarded only · RevenueCat · go_router · intl/ARB, English only. Landscape only, minSdk 24, target API 36.

## Rules
1. **Follow the docs.** If code and a doc disagree, the doc wins. If a doc is silent or two docs conflict, write the question in `planning/handoff-check.md` §3 and ask the owner; don't invent a rule.
2. **No balance number in code.** Every number comes from `data/*.json`. To change one, edit `planning/tech/tools/data_src/*.py`, run `python3 planning/tech/tools/build_data.py` and `python3 planning/tech/tools/validate_data.py --schemas`, then `dart run tools/sync_assets.dart`.
3. **The simulation is pure Dart** (`packages/pl_sim`, `pl_econ`, `pl_content`): no Flutter, Flame, Firebase or Riverpod imports. Rendering never changes results; battle speed and hit-stop are presentation only (C2 §2).
4. **The server owns the economy** (C4). Summons, Blessing rolls, egg hatches, shop, claims, social and Marketplace are online only. All grants go through `wallet.grant` with its source rules (C5 §2).
5. **Every rule gets a test in the same change** (C7). CI must stay green.
6. **UI:** match the mockups. Keep the compact sizes (enlarging was rejected). Centre every label exactly in its frame with equal padding. Frame levels: marble-gold frames on containers only, flat bronze plates inside, navy secondary buttons. Currency buttons show the currency icon, never its name. Numbers of 1,000 or more use one decimal with K/M (1.0K, 10.2K, 10.0M).
7. **Text comes from `strings.md`** via `data/strings.json` (built by `build_strings.py`, mapping rules in its header) and the generated ARB file. Never hard-code player-facing text.
8. **Pixel art stays pixel-perfect:** whole-number scaling, `FilterQuality.none`, no smoothing.

## Never
- Never put secrets in the repo (keystores, service-account JSON, webhook secrets, API keys for paid tools). Use CI secrets and Secret Manager (C8 §4).
- Never use interstitial or banner ads, or ads that aren't opt-in.
- Never let a purchase grant an earned-only item other than Offerings packs and the approved Newcomer's Offer items (C5 §2).
- Never write marketing or store text that claims "no pay-to-win", "can't buy power", "you can't buy summons" or "every summon is free".
- Never show real deities from living religions or religious symbols, never use anime characters or another game's names, art or music, and never let AI draw lettering in art.
- Never use faked footage in store screenshots or video.
- Never commit or push unless the owner asks; never deploy to production or change Play Console without the owner's go-ahead.

## Commands
- Data: `python3 planning/tech/tools/build_data.py` · `python3 planning/tech/tools/validate_data.py --schemas`
- Assets: `dart run tools/sync_assets.dart` · Strings: `python3 planning/tech/tools/build_strings.py` (writes `data/strings.json`, fails on missing keys), then `dart run tools/strings_to_arb.dart`
- Tests: `dart test` in each package · `flutter test` in `app/` · `npm test` in `functions/` (Firebase emulators)
- Web hook slice: `flutter build web --release` · Android: `flutter build appbundle --flavor prod --release --obfuscate --split-debug-info=build/symbols`

## Contacts and pages
Support aimteralabs@gmail.com · `https://aimstair.app/pantheonlegends/privacy`, `/terms`, `/delete`, `/support`.

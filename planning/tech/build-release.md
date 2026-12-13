# Build and Release (C8) — Pantheon Legends: Idle RPG

**Status:** **Approved v1.0** · 2026-12-13
**Implements:** GDD v3.0 §13 (Android requirements), §15 (roadmap stages), store listing D3 §8 (policy checklist)

---

## 1. Identity

| Item | Value |
|---|---|
| **Application id (package)** | `com.aimteralabs.pantheonlegends` |
| Dev flavor id | `com.aimteralabs.pantheonlegends.dev` (installs beside production) |
| App name | Pantheon Legends (store title: *Pantheon Legends: Idle RPG*, D3 §3.1) |
| Publisher | Aimtera Labs |
| minSdk / targetSdk / compileSdk | 24 / 36 / 36 (Play requires target API 36 for new apps) |
| Orientation | Landscape only (`sensorLandscape`) |
| Architectures | arm64-v8a, armeabi-v7a, x86_64 (in the AAB; Play splits) |
| Format | Android App Bundle (`.aab`) |
| Launcher icon | Adaptive: `assets/brand/app_icon_zeus_fg_432.png` + `_bg_432.png`, monochrome `app_icon_monochrome_432.png` (D3 §2) |
| Splash | Android 12+ splash API: dark background, monogram (`logo_monogram`), then the Flutter boot screen (mockup 27) |

---

## 2. Environments and flavors

| Flavor | Firebase project | AdMob | RevenueCat | Use |
|---|---|---|---|---|
| `dev` | `pantheon-legends-dev` | Test ad units | Sandbox | Daily development, emulators |
| `prod` | `pantheon-legends-prod` | Real ad units | Production | Closed test, soft launch, live |

- `flutterfire configure` writes `firebase_options_dev.dart` and `_prod.dart`; the flavor selects one at startup.
- Server region `asia-southeast1` for both projects (C1 §7), chosen at first deploy.
- **Web hook-slice build** (GDD §15 Stage 0): `flutter build web --release` with the local-only save mode (C4 §3), deployed to itch.io as a zip. No Firebase, ads or IAP.

---

## 3. Versioning

- `version: MAJOR.MINOR.PATCH+BUILD` in `pubspec.yaml`. `versionCode` = BUILD, strictly increasing, set by CI (`run number + 1000`).
- **Content versions:** `data_version` (C3 §3) and the save `schema` (C4 §4) are separate; the app logs all three on session start.
- **Release names:** `0.1` hook slice (web), `0.5` closed test, `0.8` soft launch, `1.0` global, `1.1` events and leaderboards, `1.2` Marketplace and PvP prep.
- **Dependency lock:** commit `pubspec.lock` and `functions/package-lock.json`. Record the Flutter version in `.fvmrc` (FVM) so CI and the dev machine match. Upgrades happen in their own PR with the full test suite.

---

## 4. Signing and secrets

- **Play App Signing** on (Google holds the app signing key). The **upload key** is a keystore created on the dev machine:
  `keytool -genkey -v -keystore upload.jks -keyalg RSA -keysize 4096 -validity 10000 -alias upload`
- Keystore and passwords in the password manager and CI secrets (`ANDROID_KEYSTORE_B64`, `ANDROID_KEY_ALIAS`, `ANDROID_KEY_PASSWORD`, `ANDROID_STORE_PASSWORD`). `key.properties` is git-ignored.
- Other CI secrets: `FIREBASE_TOKEN` or a deploy service account (`GCP_SA_KEY`), `PLAY_SERVICE_ACCOUNT_JSON` (upload), RevenueCat and AdMob ids as build-time `--dart-define`s (ids aren't secret; webhook secrets are server-side only).
- **Never commit:** keystores, `google-services.json` for prod (CI injects it), service-account JSON, `.env`.

---

## 5. CI (GitHub Actions)

| Workflow | Trigger | Steps |
|---|---|---|
| `ci.yml` | Every push and PR | FVM Flutter setup → `dart format --set-exit-if-changed` → `flutter analyze` → data validation (`tools/validate_data`) → `dart test` in packages (unit, sim fast set, data) → `flutter test` (widget, golden) → `functions`: `npm ci`, lint, Jest with Firebase emulators → parity tests |
| `nightly.yml` | 02:00 UTC | Full balance and economy sims (C7 §4–§5), integration tests on an Android emulator, determinism test VM vs web |
| `release.yml` | Tag `v*` | Build `prod` AAB with the upload key → upload to Play **internal testing** via the Play Developer API (`r0adkill/upload-google-play` or fastlane `supply`) → attach mapping files → deploy Functions, Firestore rules and indexes to `prod` (server first, C4 §4) |
| `web.yml` | Tag `web-*` | Build web hook slice → artifact zip for itch.io |

Release builds: `flutter build appbundle --flavor prod --release --obfuscate --split-debug-info=build/symbols`; upload symbols to Crashlytics.

---

## 6. Play Console setup (owner, once)

1. Create the app: name, default language English (US), game, free, category **Role Playing**.
2. **App content:** privacy policy URL (`https://aimstair.app/pantheonlegends/privacy`), ads (yes), app access (no login needed; guest), content rating (IARC questionnaire, D1 §3), target audience (13+ primary; the game is not designed for children, but a neutral age screen handles younger players, D1 §5), Data Safety (D1 §4), government apps (no), financial features (no), news (no), **account deletion URL** (`https://aimstair.app/pantheonlegends/delete`, D1 §7).
3. **Store listing:** text, graphics and video from D3.
4. **Monetization:** create the in-app products from C6 §3.1 with regional pricing; link the Play service account to RevenueCat.
5. **Testing:**
   - **Internal testing** track for the owner's devices (instant).
   - **Closed testing** track: if the developer account is a new personal account, **at least 12 testers opted in for 14 continuous days** before production access can be requested (GDD §13). Recruit 20+ to keep 12 active. Testers come from the hook-slice audience.
6. **Production:** request access after the closed test, then roll out by country: India and Philippines (soft launch) → Canada and Australia → global (GDD §15), **excluding Belgium** (D1 §2; owner decision 2026-12-13). Use **staged rollouts** (10% → 50% → 100%) for every update.
7. Pre-launch report: review crashes and accessibility warnings on each release.

---

## 7. Updates and the version gate

- **Remote Config** `min_version_code` and `recommended_version_code` (C6 §5).
- Below `min`: the "Update required" screen (mockup 30) blocks play and opens Play's immediate in-app update. Below `recommended`: the "Update available" prompt (mockup 31) with Later and Update.
- **Order for breaking changes:** deploy the server (accepting old and new clients) → release the client with staged rollout → after ≥ 95% adoption raise `min_version_code`.
- Server functions stay backward compatible for at least 2 client versions.

---

## 8. Release checklist (every release)

- [ ] All CI and nightly checks green; manual checklist (C7 §8) signed off
- [ ] `data_version` bumped if data changed; decision-log entries for balance changes
- [ ] Policy checklist from D3 §8 and compliance checklist from D1 §10 passed
- [ ] Release notes written (plain English, no claims from D3 §1.2)
- [ ] Server deployed first if needed; Remote Config template reviewed and published
- [ ] Staged rollout started at 10%; Crashlytics crash-free users ≥ 99.5% before widening
- [ ] Budget alerts and function error alerts checked after 24 h

---

## 9. Monitoring after launch

| Signal | Tool | Alert |
|---|---|---|
| Crash-free users | Crashlytics | < 99.5% |
| ANR rate | Play Console vitals | > 0.47% (Play's bad-behaviour threshold) |
| Function errors | Cloud Monitoring | > 1% of calls in 15 min |
| Spend | Billing budgets | $50 / $200 / $500 a month (GDD §13.1) |
| Sync rejections | Custom metric | > 0.5% of syncs (possible bug or cheat wave) |
| Purchase webhook failures | RevenueCat + logs | Any |

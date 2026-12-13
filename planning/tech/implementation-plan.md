# Implementation Plan (E1) — Pantheon Legends: Idle RPG

**Status:** **Approved v1.0** · 2026-12-13 (owner)
**Follows:** GDD v3.2 §15 (roadmap and validation gates) · C1–C8 · D1–D2
**Who runs it:** Claude Code on the development machine, with the owner reviewing at each milestone. `CLAUDE.md` (E2) holds the working rules.

Each milestone ends with something the owner can run and check, and a list of tests that must pass (C7 ids). Don't start a milestone until the previous one's checks are green and the owner has looked at it.

---

## 0. Setup (owner + Claude, ~1 day)

| Step | Who | Done when |
|---|---|---|
| Copy this planning folder into the new repo as `planning/` (read-only reference) | Owner | `planning/README.md` exists in the repo |
| Install Flutter (stable) with FVM, Android Studio, Node 22, Firebase CLI, Java 17, Python 3.11+ with `pip install jsonschema pillow` (for the planning tools) | Owner | `flutter doctor` clean; `python3 planning/tech/tools/validate_data.py` prints `data OK` |
| Create the repo layout from C1 §3 (`packages/`, `app/`, `functions/`, `tools/`) and the root `CLAUDE.md` (copy from `planning/CLAUDE.md`) | Claude | `dart pub get` works in every package |
| Port `planning/tech/tools/validate_data.py` checks to `tools/validate_data.dart` and copy `planning/data/` to `app/assets/data/` with `tools/sync_assets.dart` | Claude | `T-DATA-1…6` green |
| Strings: run `planning/tech/tools/build_strings.py`, write `tools/strings_to_arb.dart` (C1 §9) | Claude | `app_en.arb` generated; no missing keys |
| CI (`ci.yml`, C8 §5): format, analyze, data checks, strings check, tests | Claude | First green run |

Test helpers named in C7 (golden harness, seeded battle runner, emulator fixtures) don't exist yet: write each one in the milestone whose check first needs it.

Accounts (Firebase, Play Console, AdMob, RevenueCat) are **not** needed until Milestone 6. The hook slice runs without them.

---

## Stage 0 — Hook slice (web, local save) · GDD §15 Stage 0 · ~4–5 weeks

### M1 · Content models and data loading (`pl_content`)
- Typed `freezed` models for every `data/*.json` file (C3 §4), loader with Remote Config override hook (no-op for now).
- **Check:** loads all 18 files; `T-DATA-*` green; a unit test prints Zeus's final stats at level 80, 3★ matching combat §2.

### M2 · Combat engine (`pl_sim`) · C2
- Tick loop, RNG, targeting, effect resolvers (all C3 §6.2 types), statuses, energy, auto-ult rules, Pantheon Chain, boss and Elite mechanics, event stream, replay.
- Build in this order: damage pipeline → basic attacks and targeting → energy and ultimates → statuses → passives and triggers → synergies → bosses → scripted handlers.
- **Check:** C7 §3 unit tests (one file per effect type, every unit kit, every boss mechanic); determinism test on VM and dart2js; `T-BAL-1…3` on Chapter 1 with reference squads.

### M3 · Economy rules (`pl_econ`)
- Stat pipeline, Power, Recommended Power, wave rewards (Offerings, XP, Gold, Ore), caps by chapter, offline formula, level-up, Summoner level (XP per kill and offline, two-phase curve, economy §5.3) and level-gated unlocks from `data/unlocks.json`, Ascension (0★→5★, 1 copy per star), evolution T1→T2, Essence and Altar, summon rolls with God pity (local in the hook slice), auto-release.
- **Check:** economy unit tests (C7 §3), `T-GACHA-1…7` against the local roller, `T-ECON-3` level targets for Chapter 1.

### M4 · Battle view (Flame) and Home
- `BattleGame` (C1 §6): 640×360 pixel-perfect world, static sprites with lunge/recoil/flash, VFX packs, damage numbers, status overlays, ultimate overlay (hit-stop, focus dim, Living Frieze), speed 1x/2x/3x (3x free in the hook slice).
- Home HUD (mockup 01, UI spec §3): medallions with energy rings and TAP!, wave banner, nav coins, Summon portal.
- **Check:** 60 fps with an ultimate on a mid-range Android emulator profile in the web build; screenshots match mockup 01 within the golden tolerance (C7 §7).

### M5 · Hook-slice screens and flow
- Boot, area loading and title (27–29; the update gate 30–31 comes in M6), tutorial T0–T8 (`design/ftue.md`, mockup 02), ultimate presentation (09), unlock popups (23), Summon with one-by-one reveal and the God/Primordial cutscenes (03, 04, 32, 33), Squad (05), Unit detail (06, evolution T1→T2 only), Modes for Othrys Story, Infinite and Legend (07), results and revive (10, 11 with a free revive), offline chest (12), Bag inventory (26).
- Music and SFX per `art/audio.md` and `assets/audio/sfx/sfx_manifest.json`.
- Local-only save (C4 §3).
- **Check:** `T-E2E` fresh install → tutorial → guaranteed x10 → Act 1 clear, in the web build; goldens for the screens above; owner plays Chapter 1 end to end.
- **Release:** `web.yml` builds the itch.io zip. Owner records clips. **Gate:** clips get traction and 12+ testers sign up (GDD §15).

---

## Stage 1 — Android closed test · ~2–3 weeks + 14 days

### M6 · Accounts and server foundation · C1 §7, C4, C5, C6
- Owner creates Firebase dev/prod, Play Console app `com.aimteralabs.pantheonlegends`, upload keystore (C8 §4). Region `asia-southeast1`.
- Firestore documents and rules (C4 §2), anonymous auth + Play Games link, `sync` with the outbox and server checks, `summon` / `rollBlessing` / `hatch` functions with the wallet `grant` wall, App Check, Remote Config defaults (write `tools/gen_rc_defaults.dart` to produce `app/assets/remote_config_defaults.json` from the C6 §5 table and the data files), Crashlytics, Analytics events (D2 §2).
- **Check:** Jest emulator suite, `T-SYNC-*`, `T-GACHA-*` server-side, `T-WALL-1`, `T-PARITY-1`.

### M7 · Stage 1 content
- Offline chest and the offline rewards modal (12; formula from M3, server clock checks C4 §7), cloud save through the server, quests, skill enhancement, Chapter 2 Ginnungagap (Story, Infinite, Legends), Raid I Typhon with gear (equip, enhance, Gear Ascension, Equip Best), Blessings (Ginnungagap Act 5), friends, helpers, chat with filter/report/block (D1 §6), mail, daily login, notifications (C6 §7), settings and account deletion (D1 §7), age screen (D1 §5).
- Screens 12–15 and 18–22, 24 as in the mockups; the update gate (30, 31) with Remote Config.
- Privacy, terms, delete and support pages live at `aimstair.app/pantheonlegends/…` (D1 §12) before the first Play upload: Google checks the privacy and deletion links for closed testing.
- **Check:** goldens; `T-BAL-4` for Chapters 1–2; `T-ECON-1, 2, 4`; manual checklist (C7 §8).
- **Release:** `release.yml` to internal testing, then closed testing with 20+ testers for 14 days (C8 §6). **Gate:** testers play ~20+ minutes a day.

---

## Stage 2 — Retention soft launch (India, Philippines) · ~2–4 weeks

### M8 · Ads, Chapter 3 and pets
- AdMob rewarded placements with SSV and UMP consent (C6 §2), Ad-Free Pass purchase (RevenueCat, C6 §3), Chapter 3 Amduat, Amduat Egg and pets (25), Featured Shrine and Altar unlocks, tutorial polish from closed-test feedback.
- **Check:** compliance checklist D1 §10; release checklist C8 §8. **Gate:** D1 ≥ 30%, D7 ≥ 8% (stop if D1 < 20% or D7 < 4% after 2 fix cycles; D2 §4).

---

## Stage 3 — Monetization read (Canada, Australia) · ~4 weeks

### M9 · Shop and full progression
- Shop (35, 41) with Offerings packs and region switch, Newcomer's Offer (08), Pilgrimage Pass Season 1 with 3x speed, Summon Skip and the Völva (16), skins, Ichor packs, purchase history and restore.
- Chapter 4 Apsû, Raid II Bull of Heaven, God-tier evolutions with Divine Cores, Primordial pool rules.
- **Check:** `T-WALL-*`, purchase webhook tests, `T-BAL-5…14`, `T-ECON-5`. **Gate:** D30 ≥ 3–4%, ARPDAU ≥ $0.15.

---

## Stage 4 — Global launch and after

### M10 · Global launch
- Leaderboards behind `ff_leaderboards`, store listing D3 final, staged rollout (C8 §6), dashboards (D2 §5).
### M11 · v1.1 events (~4 weeks after launch)
- Event data format `data/events/<id>.json` (C3 §8), Trials of Olympus with Perseus.
### M12 · v1.2 Marketplace
- Screens 36–40, market functions, pricing rules (open pricing 7 days, then ±20% of the 7-day average), region switches, lawyer sign-off (D1 §10).

---

## Working rules for every milestone
- Read the referenced docs first; when a doc and the code disagree, the doc wins unless the owner says otherwise. Log any gap in `planning/handoff-check.md` §3 and ask the owner.
- Numbers come from `data/*.json` only; change them in `planning/tech/tools/data_src/` and rebuild (C3 §2).
- Every new rule gets a test in the same change.
- Show the owner a build (web link or APK) at the end of each milestone.

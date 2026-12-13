# Pantheon Legends: Idle RPG — Handoff Package

This folder is the **complete, approved specification** for building the game. The development machine builds from these files alone, so every "how" question must already be answered here.

**Rule:** a document is final only when its status is **Approved**. Handoff happens when every row is Approved and the readiness check passes.

Status key: `Not started` → `Draft` → `In review` → `Approved`

## A. Product and design

| # | Document | Path | Status |
|---|---|---|---|
| A1 | Game design doc | `GDD.md` | Approved (v3.3) |
| A2 | First-time user experience: tutorial script, first 10 minutes, unlock pacing | `design/ftue.md` | Approved (v1.2) |
| A3 | Combat and balance spec: formulas, scaling, targeting, skill definitions | `design/combat-balance.md` | Approved (v1.4) |
| A4 | Economy model: sources and sinks, Offering pacing, pity math, simulation results | `design/economy.md` | Approved (v1.3) |
| A5 | Copy and strings: all UI text, unit lore, skill text (English, ready for translation) | `design/strings.md` | Approved (v1.1) |

## B. Art, audio and screens

| # | Document | Path | Status |
|---|---|---|---|
| B1 | Art style guide: palette, sizes, motion and effects, backgrounds, outline rules | `art/style-guide.md` | Approved (v2.0) |
| B2 | AI prompt sheet: locked template plus a prompt for each asset | `art/prompts.md` | Approved (v1.1) |
| B3 | Asset manifest: every file, name, size, frame count, status | `art/asset-manifest.md` | Approved (v1.0, 2026-12-13; built by `art/tools/build_manifest.py`) |
| B4 | Audio list: music and SFX, sources, licenses | `art/audio.md` | Approved (v1.0; 25 music cues, 206 effects in 246 Ogg files) |
| B5 | Screen designs: mockups for every screen and state | `screens/` | Approved: 01–41 (34 is the item-frame sample sheet; Squad, Unit and Modes from owner-chosen samples; labels centred per UI spec 2.3) |
| B6 | UI spec: navigation map, components, layout grid, states (loading, empty, error) | `design/ui-spec.md` | Approved (v2.1) |
| B7 | Final assets plus provenance log | `assets/`, `art/provenance.md` | In progress: units, showcases, shinies, enemies, bosses, pets, 14 backgrounds, icons, UI kit and all 159 battle effects (`art/vfx-list.md`, approved v1.0) made; scripted hand-finish pass done 2026-12-13 (`art/tools/finish_audit.py`, 0 issues); remaining: owner touch-up edits for ownership (style guide §10.9) and the comic panels (on hold) |

## C. Technical

| # | Document | Path | Status |
|---|---|---|---|
| C1 | System architecture: layers, modules, state management, folder structure, pinned dependencies | `tech/architecture.md` | Approved (v1.1) |
| C2 | Combat engine spec: tick model, seeded RNG, determinism, event output for rendering | `tech/combat-engine.md` | Approved (v1.1) |
| C3 | Data schemas and content files: JSON schemas plus the actual unit, wave, gacha and economy data | `tech/data-schemas.md`, `data/*.json` | Approved (v1.0) |
| C4 | Save system: save schema, versioning, migrations, offline-time and clock-cheat handling | `tech/save-system.md` | Approved (v1.0) |
| C5 | Gacha and currency implementation: pity logic, currency firewall enforcement, audit tests | `tech/gacha-currency.md` | Approved (v1.0) |
| C6 | Integrations: AdMob placements, RevenueCat products, Firebase Analytics events, Remote Config keys | `tech/integrations.md` | Approved (v1.0) |
| C7 | Testing strategy: unit, simulation and balance tests, widget and golden tests, acceptance criteria | `tech/testing.md` | Approved (v1.0) |
| C8 | Build and release: package ID, signing, flavors, versioning, CI, Play Console setup, closed-test steps | `tech/build-release.md` | Approved (v1.0) |

## D. Compliance and operations

| # | Document | Path | Status |
|---|---|---|---|
| D1 | Compliance pack: privacy policy, terms, Data Safety answers, IARC answers, age-screen logic | `ops/compliance.md` | Approved (v1.0) |
| D2 | Analytics and KPI spec: events, funnels, soft-launch gates, dashboard | `ops/analytics-kpis.md` | Approved (v1.0) |
| D3 | Store listing: title, descriptions, keywords, screenshot plan, feature graphic | `ops/store-listing.md` | Approved (v1.0, 2026-12-13; ASO pass, logo, icons and feature graphic) |

## E. Handoff

| # | Document | Path | Status |
|---|---|---|---|
| E1 | Implementation plan: milestones split into ordered tasks, each with acceptance criteria | `tech/implementation-plan.md` | Approved (v1.0) |
| E2 | `CLAUDE.md`: rules, stack, conventions, build order and "never do" list for the dev machine | `CLAUDE.md` | Approved (v1.0) |
| E3 | Decision log: every choice made and why, so nothing gets reopened | `decisions.md` | Approved (v1.0) |
| E4 | Readiness check: a dry run reading the package as the dev machine would, logging every open question until none remain | `handoff-check.md` | Approved (v1.0; dry run done, owner answers in §3) |

### Handoff steps
1. ~~Owner approves E1–E4 and answers `handoff-check.md` §3~~ Done 2026-12-13.
2. Copy this whole folder to the dev machine as `planning/` inside a new repo, and copy `planning/CLAUDE.md` to the repo root.
3. On the dev machine, check `python3 planning/tech/tools/validate_data.py --schemas` prints `data OK` and `python3 planning/tech/tools/build_strings.py` reports 0 missing.
4. Start Claude Code in the repo and begin at `tech/implementation-plan.md` §0 (Setup), then M1.

## Related research
- Market research report: `../reports/Pixel auto battler market research.md`

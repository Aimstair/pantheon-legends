# Handoff readiness check (E4)

**Status:** **Approved v1.0** · 2026-12-13 (owner)

**Goal:** the dev machine builds Pantheon Legends from `planning/` without asking how. To test that, a fresh agent read the whole package as if it were the dev machine. It followed `CLAUDE.md` and `tech/implementation-plan.md` milestone by milestone and logged every point where it would have had to stop and ask.

## 1. Method
1. **Dry run:** the agent read `CLAUDE.md`, then every doc in the tracker, then the data files, in build order (Setup, M1–M12). It logged blockers (would stop work), contradictions between docs, missing references and minor gaps.
2. **Fixes:** each item was fixed in the docs or data, or became an owner question (§3).
3. **Checks:** after the fixes, these all pass:
   - `build_data.py`: 20 files.
   - `validate_data.py --schemas`: `data OK · 18 schemas · 39 units · 18 enemies · 10 bosses`.
   - `build_strings.py`: 1,596 keys, every one of the 442 keys the data uses resolves, 0 conflicts.

## 2. Resolved

### Blockers (the dev machine would have stopped)
| # | Gap | Fix |
|---|---|---|
| A1 | Wave data put enemies off the formation grid | 2 rows × 3 lanes; Story and Legend waves placed with `place()`; validator rejects off-grid or duplicate cells |
| A2 | No battlefield coordinates | C2 §4.1: world positions for every ally, enemy, boss, helper, pet and minion slot on the 640 × 360 canvas, plus distance and adjacency rules |
| A3 | Battle seed undefined | C2 §6.1: SHA-256 of `playerId\|mode\|stageId\|runIndex` → SplitMix64 → xoshiro128\*\*, with a parity test |
| A4 | Hook-slice unit pool, launch Gods and tutorial Demigods not in data | `gacha.json → pools` (validated) |
| A5 | Tutorial cold-open battle not in data; prologue panel keys named 3 ways | `stages.json → tutorial`; one key form `panel.prologue.0N.caption` / `.speech` across data, FTUE and strings |
| A6 | Cutscene eye positions for 10 of 12 units missing; no build method | All 12 measured or derived and checked by eye; C1 §9: rendered at runtime by `CutscenePlayer`, porting `art/tools/cutscenes.py` |
| A8 | Skill text templates covered 26 of the 39 effect types and no targets, conditions, triggers or stats | strings.md §6.7: `fx.*`, `tgt.*`, `cond.*`, `trig.*`, `stat.*` for everything the data uses; checked by `build_strings.py` |
| A9 | No way from strings.md to the app's ARB file; 43 keys missing | `tech/tools/build_strings.py` → `data/strings.json` (rules in its header). Added achievements, relic names, Legend twists, server errors, Apep's Coils, evolved-form skill names; removed 2 duplicate keys |
| A10 | "Player level" on Home undefined | Summoner level, designed with the owner (§3 Q2) |
| A11 | No worked stat example | combat-balance §2.4: Zeus L80 3★ = 8,506 HP / 1,515 ATK / 482 DEF (test `T-STAT-1`) |

### Contradictions fixed
- **Offerings wording:** "never sold" and "single paid power item" lines updated for the Offerings packs (GDD §6.1, §10 checklist, economy rule 1, compliance wall audit).
- **Old Units screen:** removed from the GDD Home rail, the UI spec screen tree and FTUE T7. Units live in Squad; Bag holds Pets, Inventory and Codex.
- **Sprite size:** the GDD said 96 px; it's 128 px (style v2).
- **Audio library:** C1 said just_audio; it's `flutter_soloud` + `audio_session`, per audio.md.
- **Offline progress:** the combat spec's "simulation" wording now matches the rate formula (C2 §9, C4 §7).
- **Plan order:**
  - The offline chest and cloud save moved into M7 (GDD Stage 1).
  - The public pages must be live before the first Play upload.
  - 3x speed is free in the web hook slice.
- **Item frames:** UI spec §5.4b records style A Plinth (owner's pick).
- **Style reference:** `art/reference/style-sheet.png` replaced by the v2 anchors in the prompt sheet and style guide.
- **Sound map:** `skill_sound_map.json` rekeyed to data ids; it had 13 old unit ids, 9 old passive ids and 6 old boss ids. A name with no file is now a `_1/_2` variant group. The validator checks every key and sound.
- **Counts and versions:** the sound count is 206 effects in 246 Ogg files; the music licence row lists 25 cues. Every changed doc's version was bumped and synced with the tracker.

### Missing pieces added
- **Setup step:** Python 3.11+ with `jsonschema` and `pillow`; the strings build and ARB tool; a note to write the C7 test helpers when first needed.
- **Remote Config defaults:** generator named (`tools/gen_rc_defaults.dart`, M6).
- **Effect manifests:** added for `proj_arrow` and `proj_spear`.
- **Licence entries:** ElevenLabs music and SFX, PixelLab and scripted effects.
- **Validator checks:** music ids have files; pool ids exist; sound-map keys and sounds resolve.
- **`ftue.md` link:** now points to `ops/analytics-kpis.md`.

### Minor items accepted as written
The dry run also listed small items that a builder can resolve from the docs as they stand:
- the UI spec's 1.5× note;
- reach vs clear wording on unlocks;
- the Marketplace edge case with fewer than 20 sales (open pricing continues until 20);
- the golden tolerance (C7 §7);
- the chat read-only threshold (D1 §6);
- Brazil's under-18 age bands (D1 §5).

## 3. Owner answers (2026-12-13)

| # | Question | Answer, now in the docs |
|---|---|---|
| Q1 | Which UI kit ships? | **It is the PixelLab kit.** The 16 PixelLab source pieces (`assets/ui/`) and icons are 9-sliced by `screens/src/apply_kit.py` into the sized pieces the mockups use. My question had this wrong. The app ships those built pieces (style guide §9, C1 §9) |
| Q2 | Account level | **Summoner level:** XP from every kill (1, Elite 5, boss 25) plus slow offline XP. Fast to level 50 (18 × L XP a level; a casual player in about a week), then steep (2,000 + 53 × (L − 49)²), cap 100, about 6 months at 3 h a day. **Systems unlock by level**; each chapter's content stays on that chapter (GDD §7.2, economy §5.3, `data/unlocks.json`, FTUE §4, tests `T-LEVEL-1/2`) |
| Q3 | Summon Skip in the web hook slice | **None.** The one-by-one tapping is the design without the pass (GDD §15 Stage 0) |
| Q4 | Belgium | **Not released in Belgium** (D1 §2, C8 §6) |
| Q5 | Owner art touch-ups for ownership | Still open: recommended before the Play closed test (decisions §4) |

New questions go here during the build (CLAUDE.md rule 1).

## 4. Result
With Q1–Q4 answered, the dry run found nothing left that would make the dev machine stop and ask. Q5 is art work for you, not a build question. The handoff steps are in `README.md` → "Handoff".

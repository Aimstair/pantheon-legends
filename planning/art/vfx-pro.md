# Pantheon Legends · Pro battle effects (basic attacks and area ultimates)

**Status:** **Approved** · 2026-12-15 (owner). Replaces the earlier effect packs for every unit basic attack, the 9 evolution strikes and the 15 area ultimates. Everything else in `assets/vfx/` (hit sparks, bosses, statuses, procs, pets, skins, enemy projectiles) is unchanged.

Previews of every effect on the battlefield: `art/wip/vfx_pro2/ingame_gifs/` (39 basic attacks, `Ultimates/` 15). They show the intended timing, placement and targets; match them.

## 1. Owner rules
- Drawn by PixelLab's pro model, **unique per unit** (no shared templates, no element-recoloured sparks), exaggerated, never cut at the sides.
- **Generated frames only**: the break-up/scatter at the end is drawn in the frames. Don't add scripted scatter or particles on top.
- **Area attacks must visibly hit every target**: one big effect over the enemy line, then an impact on each enemy hit, one after another.
- Each effect ends within about 1.2 s at 1x. At 2x and 3x everything plays faster (divide `frame_ms` by the battle speed).

## 2. What's in `assets/vfx/` (68 packs)

| Packs | Count | Anchor (`manifest.anchor`) | Play it |
|---|---|---|---|
| `melee_*`, `evo_*` | 13 + 9 | `feet` | at the target's feet, as now |
| `proj_*` (unit casters) | 15 | `feet` (`whole` = the impact) | fly `part-projectile`, then play `whole` at the target's feet on arrival |
| `fx_ymir_roar` | 1 | `feet` | **once**, centred on the front row (it is a frost wall that covers the row) |
| `ult_<id>` | 15 | `enemy_line_feet` | once on the enemy line: x = centre of the targets, y = lowest feet (`_playOnLine`) |
| `ult_<id>_hit` | 15 | `feet` | on **each** enemy hit, one frame (110 ms at 1x) apart, starting on the area effect's 3rd frame (220 ms) |

Pack format is the one `app/lib/battle/vfx.dart` already reads: `frame_ms`, clip `whole` (and `part-projectile` for flights), `offset` = frame top-left from the anchor, drawn 1:1 in world pixels. Flight sprites are drawn facing right (+x); the game rotates them toward the target as now. Each projectile has 2 flight frames so it cycles in flight.

Targets per ultimate (from `data/units.json`): all enemies, except `ult_gorgoneion` and `ult_einherjar_charge` (front row) and both `ult_ride_valkyries*` (3 random enemies).

## 3. Battle code changes needed (dev device)
1. **Ranged unit basics:** on arrival, play the pack's `whole` at the target's feet (today only `hit_<element>` plays for ranged).
2. **Unit basics:** don't add `hit_<element>` on top: every pro attack draws its own impact. Enemies and bosses keep their element hit sparks.
3. **Ultimates:** play every `ult_<id>` on the enemy line (move `ult_solar_flare`, `ult_book_thoth`, `ult_gorgoneion`, `ult_einherjar_charge` out of `_ultOnCaster`, and add `ult_star_rain`, `ult_rime_wrath`, `ult_loki_mischief`, `ult_thunderstrike` to `_ultOnEnemyLine`), then `ult_<id>_hit` on each enemy target, staggered as in §2. The caster flash, focus dim and frieze stay as they are. Ally-side parts (shields, heals, buffs) keep their existing status overlays and labels.
4. **Ymir's basic** (`fx_ymir_roar`, front row): play once on the front row, not once per target.

Then run `dart run tools/sync_assets.dart`. Tests that read packs (`battle_feel_test.dart`: `proj_zeus_bolt` flight cycles) still hold.

## 4. Not done yet
- **Two ultimates still show a straight cut edge** and will be redrawn when PixelLab credits refill (2027-01-12): `ult_medusa_gaze` (beam ends in a straight line on the right) and `ult_einherjar_charge` (frame 4). They work as they are.
- **Skin effect recolours** (`assets/vfx/skin_*`) are still made from the earlier packs; they need rebuilding from the pro set.
- `ult_primordial_flood` has 4 area frames (its scatter sheet failed); its per-enemy impacts finish the break-up.

## 5. Source and tools
- Prompts: `art/prompts/vfx_pro/` (`basic_attacks_6f.json`, `ultimates.json`). Sheets: `art/wip/vfx_pro2/` (`sheets/`, `sheets6/`, `ult/`, `proj/`).
- Export: `python3 art/tools/vfx_pro/export_pro.py [ids]` writes the packs; previews: `art/tools/vfx_pro/preview*.py`, `collect_gifs.py`.
- The replaced packs stay in git history (and on the planning machine in `art/wip/vfx_old_v3/`); they are not game files.

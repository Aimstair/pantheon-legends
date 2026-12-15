# Asset manifest — Pantheon Legends

**Status:** **Approved v1.0** (owner 2026-12-13) · built by `art/tools/build_manifest.py` (rerun after any asset change).

Every file the game ships, where it came from and how finished it is. Provenance (prompt, job id, credits) for each AI file is in `art/provenance.md`; licences in `assets/LICENSES.md`.

**Status key:** *Cleaned* = owner-approved and through the scripted hand-finish pass (style guide §10 items 1–7 and 10, checked by `art/tools/finish_audit.py`; results in `art/finish_audit.json`); the owner's own touch-up edits (item 9) are still to be made · *Final* = cleaned plus the owner's edits · *Generated* = not yet through the pass · *Planned* · *On hold* · *Engine* = drawn in code, no file.

## 1. Summary

| Group | Files |
|---|---|
| Units: battle sprites 128 px, showcases 256 px, shiny swaps | 126 |
| Enemies 128 px | 18 |
| Bosses 256 / 336 px | 10 |
| Pets 64 px plus shiny swaps | 12 |
| Battle backgrounds 800 x 360 | 14 |
| Icons 32 px | 66 |
| UI kit pieces | 16 |
| Comic panels 320 x 180 (prologue) | 3 |
| Brand: logo, app icons, feature graphic | 17 |
| Fonts | 5 |
| Music: 25 cues, Ogg plus loop-point JSON | 50 |
| Sound effects: 246 Ogg files (variant groups included), plus `sfx_manifest.json` and `skill_sound_map.json` | 248 |
| Battle effects | 166 |
| **Total shipped so far** | **751** (effects counted as one folder each) |

Still to make: 9 items planned, 1 on hold (comic panels), 1 engine-drawn. Audio rules and triggers are in `art/audio.md` (B4).

## Units: battle sprites 128 px, showcases 256 px, shiny swaps

Folder `assets/units/` · source: PixelLab Pro (style v2); shiny = script colour swap

| File | Size (px) | Status |
|---|---|---|
| `npc_pythia.png` | 128 x 128 | Cleaned |
| `npc_pythia_portrait.png` | 64 x 64 | Cleaned |
| `skin_ishtar_queen_heaven.png` | 128 x 128 | Cleaned |
| `skin_ishtar_queen_heaven_256.png` | 256 x 256 | Cleaned |
| `skin_ishtar_queen_heaven_256_shiny.png` | 256 x 256 | Cleaned |
| `skin_ishtar_queen_heaven_shiny.png` | 128 x 128 | Cleaned |
| `skin_loki_rune_bound.png` | 128 x 128 | Cleaned |
| `skin_loki_rune_bound_256.png` | 256 x 256 | Cleaned |
| `skin_loki_rune_bound_256_shiny.png` | 256 x 256 | Cleaned |
| `skin_loki_rune_bound_shiny.png` | 128 x 128 | Cleaned |
| `skin_ra_sun_forged.png` | 128 x 128 | Cleaned |
| `skin_ra_sun_forged_256.png` | 256 x 256 | Cleaned |
| `skin_ra_sun_forged_256_shiny.png` | 256 x 256 | Cleaned |
| `skin_ra_sun_forged_shiny.png` | 128 x 128 | Cleaned |
| `skin_thor_ragnarok.png` | 128 x 128 | Cleaned |
| `skin_thor_ragnarok_256.png` | 256 x 256 | Cleaned |
| `skin_thor_ragnarok_256_shiny.png` | 256 x 256 | Cleaned |
| `skin_thor_ragnarok_shiny.png` | 128 x 128 | Cleaned |
| `skin_zeus_storm_tyrant.png` | 128 x 128 | Cleaned |
| `skin_zeus_storm_tyrant_256.png` | 256 x 256 | Cleaned |
| `skin_zeus_storm_tyrant_256_shiny.png` | 256 x 256 | Cleaned |
| `skin_zeus_storm_tyrant_shiny.png` | 128 x 128 | Cleaned |
| `unit_anubis.png` | 128 x 128 | Cleaned |
| `unit_anubis_256.png` | 256 x 256 | Cleaned |
| `unit_anubis_256_shiny.png` | 256 x 256 | Cleaned |
| `unit_anubis_shiny.png` | 128 x 128 | Cleaned |
| `unit_apep.png` | 128 x 128 | Cleaned |
| `unit_apep_256.png` | 256 x 256 | Cleaned |
| `unit_apep_256_shiny.png` | 256 x 256 | Cleaned |
| `unit_apep_shiny.png` | 128 x 128 | Cleaned |
| `unit_athena.png` | 128 x 128 | Cleaned |
| `unit_athena_256.png` | 256 x 256 | Cleaned |
| `unit_athena_256_shiny.png` | 256 x 256 | Cleaned |
| `unit_athena_shiny.png` | 128 x 128 | Cleaned |
| `unit_enkidu.png` | 128 x 128 | Cleaned |
| `unit_enkidu_shiny.png` | 128 x 128 | Cleaned |
| `unit_gilgamesh.png` | 128 x 128 | Cleaned |
| `unit_gilgamesh_king.png` | 128 x 128 | Cleaned |
| `unit_gilgamesh_king_shiny.png` | 128 x 128 | Cleaned |
| `unit_gilgamesh_shiny.png` | 128 x 128 | Cleaned |
| `unit_heracles.png` | 128 x 128 | Cleaned |
| `unit_heracles_ascended.png` | 128 x 128 | Cleaned |
| `unit_heracles_ascended_shiny.png` | 128 x 128 | Cleaned |
| `unit_heracles_shiny.png` | 128 x 128 | Cleaned |
| `unit_hoplite.png` | 128 x 128 | Cleaned |
| `unit_hoplite_champion.png` | 128 x 128 | Cleaned |
| `unit_hoplite_champion_shiny.png` | 128 x 128 | Cleaned |
| `unit_hoplite_colossus.png` | 128 x 128 | Cleaned |
| `unit_hoplite_colossus_shiny.png` | 128 x 128 | Cleaned |
| `unit_hoplite_shiny.png` | 128 x 128 | Cleaned |
| `unit_ishtar.png` | 128 x 128 | Cleaned |
| `unit_ishtar_256.png` | 256 x 256 | Cleaned |
| `unit_ishtar_256_shiny.png` | 256 x 256 | Cleaned |
| `unit_ishtar_shiny.png` | 128 x 128 | Cleaned |
| `unit_kronos.png` | 128 x 128 | Cleaned |
| `unit_kronos_256.png` | 256 x 256 | Cleaned |
| `unit_kronos_256_shiny.png` | 256 x 256 | Cleaned |
| `unit_kronos_shiny.png` | 128 x 128 | Cleaned |
| `unit_loki.png` | 128 x 128 | Cleaned |
| `unit_loki_256.png` | 256 x 256 | Cleaned |
| `unit_loki_256_shiny.png` | 256 x 256 | Cleaned |
| `unit_loki_shiny.png` | 128 x 128 | Cleaned |
| `unit_marduk.png` | 128 x 128 | Cleaned |
| `unit_marduk_256.png` | 256 x 256 | Cleaned |
| `unit_marduk_256_shiny.png` | 256 x 256 | Cleaned |
| `unit_marduk_shiny.png` | 128 x 128 | Cleaned |
| `unit_medjay.png` | 128 x 128 | Cleaned |
| `unit_medjay_captain.png` | 128 x 128 | Cleaned |
| `unit_medjay_captain_shiny.png` | 128 x 128 | Cleaned |
| `unit_medjay_shiny.png` | 128 x 128 | Cleaned |
| `unit_medjay_sunblessed.png` | 128 x 128 | Cleaned |
| `unit_medjay_sunblessed_shiny.png` | 128 x 128 | Cleaned |
| `unit_odysseus.png` | 128 x 128 | Cleaned |
| `unit_odysseus_shiny.png` | 128 x 128 | Cleaned |
| `unit_perseus.png` | 128 x 128 | Cleaned |
| `unit_perseus_shiny.png` | 128 x 128 | Cleaned |
| `unit_perseus_slayer.png` | 128 x 128 | Cleaned |
| `unit_perseus_slayer_shiny.png` | 128 x 128 | Cleaned |
| `unit_priestess.png` | 128 x 128 | Cleaned |
| `unit_priestess_high.png` | 128 x 128 | Cleaned |
| `unit_priestess_high_shiny.png` | 128 x 128 | Cleaned |
| `unit_priestess_oracle.png` | 128 x 128 | Cleaned |
| `unit_priestess_oracle_shiny.png` | 128 x 128 | Cleaned |
| `unit_priestess_shiny.png` | 128 x 128 | Cleaned |
| `unit_ra.png` | 128 x 128 | Cleaned |
| `unit_ra_256.png` | 256 x 256 | Cleaned |
| `unit_ra_256_shiny.png` | 256 x 256 | Cleaned |
| `unit_ra_shiny.png` | 128 x 128 | Cleaned |
| `unit_setne.png` | 128 x 128 | Cleaned |
| `unit_setne_shiny.png` | 128 x 128 | Cleaned |
| `unit_shieldmaiden.png` | 128 x 128 | Cleaned |
| `unit_shieldmaiden_jarl.png` | 128 x 128 | Cleaned |
| `unit_shieldmaiden_jarl_shiny.png` | 128 x 128 | Cleaned |
| `unit_shieldmaiden_shiny.png` | 128 x 128 | Cleaned |
| `unit_shieldmaiden_warlord.png` | 128 x 128 | Cleaned |
| `unit_shieldmaiden_warlord_shiny.png` | 128 x 128 | Cleaned |
| `unit_sigurd.png` | 128 x 128 | Cleaned |
| `unit_sigurd_shiny.png` | 128 x 128 | Cleaned |
| `unit_sphinx.png` | 128 x 128 | Cleaned |
| `unit_sphinx_great.png` | 128 x 128 | Cleaned |
| `unit_sphinx_great_shiny.png` | 128 x 128 | Cleaned |
| `unit_sphinx_shiny.png` | 128 x 128 | Cleaned |
| `unit_thor.png` | 128 x 128 | Cleaned |
| `unit_thor_256.png` | 256 x 256 | Cleaned |
| `unit_thor_256_shiny.png` | 256 x 256 | Cleaned |
| `unit_thor_shiny.png` | 128 x 128 | Cleaned |
| `unit_tiamat.png` | 128 x 128 | Cleaned |
| `unit_tiamat_256.png` | 256 x 256 | Cleaned |
| `unit_tiamat_256_shiny.png` | 256 x 256 | Cleaned |
| `unit_tiamat_shiny.png` | 128 x 128 | Cleaned |
| `unit_valkyrie.png` | 128 x 128 | Cleaned |
| `unit_valkyrie_queen.png` | 128 x 128 | Cleaned |
| `unit_valkyrie_queen_shiny.png` | 128 x 128 | Cleaned |
| `unit_valkyrie_shiny.png` | 128 x 128 | Cleaned |
| `unit_volva.png` | 128 x 128 | Cleaned |
| `unit_volva_256.png` | 256 x 256 | Cleaned |
| `unit_volva_256_shiny.png` | 256 x 256 | Cleaned |
| `unit_volva_shiny.png` | 128 x 128 | Cleaned |
| `unit_ymir.png` | 128 x 128 | Cleaned |
| `unit_ymir_256.png` | 256 x 256 | Cleaned |
| `unit_ymir_256_shiny.png` | 256 x 256 | Cleaned |
| `unit_ymir_shiny.png` | 128 x 128 | Cleaned |
| `unit_zeus.png` | 128 x 128 | Cleaned |
| `unit_zeus_256.png` | 256 x 256 | Cleaned |
| `unit_zeus_256_shiny.png` | 256 x 256 | Cleaned |
| `unit_zeus_shiny.png` | 128 x 128 | Cleaned |

## Enemies 128 px

Folder `assets/enemies/` · source: PixelLab Pro

| File | Size (px) | Status |
|---|---|---|
| `enemy_anzu.png` | 128 x 128 | Cleaned |
| `enemy_chaos_monster.png` | 128 x 128 | Cleaned |
| `enemy_cyclops.png` | 128 x 128 | Cleaned |
| `enemy_draugr.png` | 128 x 128 | Cleaned |
| `enemy_frost_giant_hurler.png` | 128 x 128 | Cleaned |
| `enemy_frost_wolf.png` | 128 x 128 | Cleaned |
| `enemy_galla.png` | 128 x 128 | Cleaned |
| `enemy_harpy.png` | 128 x 128 | Cleaned |
| `enemy_jackal_guard.png` | 128 x 128 | Cleaned |
| `enemy_minotaur.png` | 128 x 128 | Cleaned |
| `enemy_mummy.png` | 128 x 128 | Cleaned |
| `enemy_mushhushshu_enemy.png` | 128 x 128 | Cleaned |
| `enemy_satyr_piper.png` | 128 x 128 | Cleaned |
| `enemy_scarab_swarm.png` | 128 x 128 | Cleaned |
| `enemy_scorpion_archer.png` | 128 x 128 | Cleaned |
| `enemy_serpent_priest.png` | 128 x 128 | Cleaned |
| `enemy_titan.png` | 128 x 128 | Cleaned |
| `enemy_troll.png` | 128 x 128 | Cleaned |

## Bosses 256 / 336 px

Folder `assets/bosses/` · source: PixelLab Pro (Primordials mirrored from showcases)

| File | Size (px) | Status |
|---|---|---|
| `boss_apep.png` | 256 x 256 | Cleaned |
| `boss_bull_heaven.png` | 336 x 336 | Cleaned |
| `boss_fenrir.png` | 256 x 256 | Cleaned |
| `boss_humbaba.png` | 256 x 256 | Cleaned |
| `boss_kronos.png` | 256 x 256 | Cleaned |
| `boss_medusa.png` | 256 x 256 | Cleaned |
| `boss_sobek.png` | 256 x 256 | Cleaned |
| `boss_tiamat.png` | 256 x 256 | Cleaned |
| `boss_typhon.png` | 336 x 336 | Cleaned |
| `boss_ymir.png` | 256 x 256 | Cleaned |

## Pets 64 px plus shiny swaps

Folder `assets/pets/` · source: PixelLab Pro; shiny = script colour swap

| File | Size (px) | Status |
|---|---|---|
| `pet_bennu.png` | 64 x 64 | Cleaned |
| `pet_bennu_shiny.png` | 64 x 64 | Cleaned |
| `pet_cerberus.png` | 64 x 64 | Cleaned |
| `pet_cerberus_shiny.png` | 64 x 64 | Cleaned |
| `pet_pegasus.png` | 64 x 64 | Cleaned |
| `pet_pegasus_shiny.png` | 64 x 64 | Cleaned |
| `pet_ravens.png` | 64 x 64 | Cleaned |
| `pet_ravens_shiny.png` | 64 x 64 | Cleaned |
| `pet_scarab.png` | 64 x 64 | Cleaned |
| `pet_scarab_shiny.png` | 64 x 64 | Cleaned |
| `pet_sleipnir.png` | 64 x 64 | Cleaned |
| `pet_sleipnir_shiny.png` | 64 x 64 | Cleaned |

## Battle backgrounds 800 x 360

Folder `assets/backgrounds/` · source: PixelLab Pro, extended by script

| File | Size (px) | Status |
|---|---|---|
| `bg_amduat_a.png` | 800 x 360 | Cleaned |
| `bg_amduat_b.png` | 800 x 360 | Cleaned |
| `bg_amduat_boss.png` | 800 x 360 | Cleaned |
| `bg_apsu_a.png` | 800 x 360 | Cleaned |
| `bg_apsu_b.png` | 800 x 360 | Cleaned |
| `bg_apsu_boss.png` | 800 x 360 | Cleaned |
| `bg_etna.png` | 800 x 360 | Cleaned |
| `bg_ginnungagap_a.png` | 800 x 360 | Cleaned |
| `bg_ginnungagap_b.png` | 800 x 360 | Cleaned |
| `bg_ginnungagap_boss.png` | 800 x 360 | Cleaned |
| `bg_othrys_a.png` | 800 x 360 | Cleaned |
| `bg_othrys_b.png` | 800 x 360 | Cleaned |
| `bg_othrys_boss.png` | 800 x 360 | Cleaned |
| `bg_uruk.png` | 800 x 360 | Cleaned |

## Icons 32 px

Folder `assets/icons/` · source: PixelLab (batch objects)

| File | Size (px) | Status |
|---|---|---|
| `crest_gilgamesh.png` | 32 x 32 | Cleaned |
| `crest_heracles.png` | 32 x 32 | Cleaned |
| `crest_hoplite.png` | 32 x 32 | Cleaned |
| `crest_medjay.png` | 32 x 32 | Cleaned |
| `crest_priestess.png` | 32 x 32 | Cleaned |
| `crest_shieldmaiden.png` | 32 x 32 | Cleaned |
| `crest_sphinx.png` | 32 x 32 | Cleaned |
| `crest_valkyrie.png` | 32 x 32 | Cleaned |
| `cur_beast_spirit.png` | 32 x 32 | Cleaned |
| `cur_divine_core.png` | 32 x 32 | Cleaned |
| `cur_divine_essence.png` | 32 x 32 | Cleaned |
| `cur_eternal_dust.png` | 32 x 32 | Cleaned |
| `cur_event_points.png` | 32 x 32 | Cleaned |
| `cur_fate_thread.png` | 32 x 32 | Cleaned |
| `cur_friendship.png` | 32 x 32 | Cleaned |
| `cur_gold.png` | 32 x 32 | Cleaned |
| `cur_ichor.png` | 32 x 32 | Cleaned |
| `cur_offerings.png` | 32 x 32 | Cleaned |
| `cur_ore.png` | 32 x 32 | Cleaned |
| `cur_raid_ticket.png` | 32 x 32 | Cleaned |
| `cur_xp_scroll.png` | 32 x 32 | Cleaned |
| `egg_amduat.png` | 32 x 32 | Cleaned |
| `el_abyss.png` | 32 x 32 | Cleaned |
| `el_divine.png` | 32 x 32 | Cleaned |
| `el_flame.png` | 32 x 32 | Cleaned |
| `el_storm.png` | 32 x 32 | Cleaned |
| `el_tide.png` | 32 x 32 | Cleaned |
| `gear_liongate_bracer.png` | 32 x 32 | Cleaned |
| `gear_liongate_helm.png` | 32 x 32 | Cleaned |
| `gear_liongate_robe.png` | 32 x 32 | Cleaned |
| `gear_titanbane_bracer.png` | 32 x 32 | Cleaned |
| `gear_titanbane_cuirass.png` | 32 x 32 | Cleaned |
| `gear_titanbane_helm.png` | 32 x 32 | Cleaned |
| `relic_ambrosia.png` | 32 x 32 | Cleaned |
| `relic_golden_apple.png` | 32 x 32 | Cleaned |
| `relic_scarab_amulet.png` | 32 x 32 | Cleaned |
| `relic_tablet_destinies.png` | 32 x 32 | Cleaned |
| `role_guardian.png` | 32 x 32 | Cleaned |
| `role_mystic.png` | 32 x 32 | Cleaned |
| `role_striker.png` | 32 x 32 | Cleaned |
| `role_support.png` | 32 x 32 | Cleaned |
| `role_tempo.png` | 32 x 32 | Cleaned |
| `sigil_egyptian.png` | 32 x 32 | Cleaned |
| `sigil_greek.png` | 32 x 32 | Cleaned |
| `sigil_meso.png` | 32 x 32 | Cleaned |
| `sigil_norse.png` | 32 x 32 | Cleaned |
| `st_burn.png` | 32 x 32 | Cleaned |
| `st_freeze.png` | 32 x 32 | Cleaned |
| `st_poison.png` | 32 x 32 | Cleaned |
| `st_shield.png` | 32 x 32 | Cleaned |
| `st_stun.png` | 32 x 32 | Cleaned |
| `ui_bag.png` | 64 x 64 | Cleaned |
| `ui_chat.png` | 32 x 32 | Cleaned |
| `ui_chest.png` | 32 x 32 | Cleaned |
| `ui_event.png` | 32 x 32 | Cleaned |
| `ui_mail.png` | 32 x 32 | Cleaned |
| `ui_modes.png` | 32 x 32 | Cleaned |
| `ui_pass.png` | 32 x 32 | Cleaned |
| `ui_pause.png` | 32 x 32 | Cleaned |
| `ui_quests.png` | 32 x 32 | Cleaned |
| `ui_shop.png` | 32 x 32 | Cleaned |
| `ui_social.png` | 32 x 32 | Cleaned |
| `ui_speed.png` | 32 x 32 | Cleaned |
| `ui_squad.png` | 32 x 32 | Cleaned |
| `ui_summon.png` | 64 x 64 | Cleaned |
| `ui_units.png` | 32 x 32 | Cleaned |

## UI kit pieces

Folder `assets/ui/` · source: PixelLab Pro UI tool; medallion hollowed by script

| File | Size (px) | Status |
|---|---|---|
| `ui_altar.png` | 112 x 112 | Cleaned |
| `ui_button.png` | 129 x 41 | Cleaned |
| `ui_card.png` | 65 x 81 | Cleaned |
| `ui_coin_lg.png` | 65 x 61 | Cleaned |
| `ui_coin_sm.png` | 42 x 41 | Cleaned |
| `ui_frieze_egyptian.png` | 431 x 102 | Cleaned |
| `ui_frieze_greek.png` | 431 x 98 | Cleaned |
| `ui_frieze_meso.png` | 431 x 103 | Cleaned |
| `ui_frieze_norse.png` | 431 x 90 | Cleaned |
| `ui_medallion.png` | 68 x 72 | Cleaned |
| `ui_medallion_hollow.png` | 68 x 72 | Cleaned |
| `ui_panel.png` | 97 x 98 | Cleaned |
| `ui_pediment.png` | 309 x 96 | Cleaned |
| `ui_plaque.png` | 100 x 33 | Cleaned |
| `ui_ribbon.png` | 173 x 27 | Cleaned |
| `ui_tablet.png` | 283 x 37 | Cleaned |

## Comic panels 320 x 180 (prologue)

Folder `assets/comics/` · source: PixelLab Pro; text added by the engine, preview `art/tools/comic_preview.py`

| File | Size (px) | Status |
|---|---|---|
| `prologue_1.png` | 320 x 180 | Cleaned |
| `prologue_2.png` | 320 x 180 | Cleaned |
| `prologue_3.png` | 320 x 180 | Cleaned |

## Brand: logo, app icons, feature graphic

Folder `assets/brand/` · source: Scripted lettering; icon busts PixelLab Pro; composed by `art/tools/brand/`

| File | Size (px) | Status |
|---|---|---|
| `app_icon_kronos_512.png` | 512 x 512 | Cleaned |
| `app_icon_kronos_bg_432.png` | 432 x 432 | Cleaned |
| `app_icon_kronos_fg_432.png` | 432 x 432 | Cleaned |
| `app_icon_monochrome_432.png` | 432 x 432 | Cleaned |
| `app_icon_zeus_512.png` | 512 x 512 | Cleaned |
| `app_icon_zeus_bg_432.png` | 432 x 432 | Cleaned |
| `app_icon_zeus_fg_432.png` | 432 x 432 | Cleaned |
| `feature_graphic_1024x500.png` | 1024 x 500 | Cleaned |
| `feature_graphic_1x.png` | 512 x 250 | Cleaned |
| `logo_horizontal_1x.png` | 173 x 16 | Cleaned |
| `logo_horizontal_x4.png` | 692 x 64 | Cleaned |
| `logo_monogram_1x.png` | 26 x 26 | Cleaned |
| `logo_monogram_x8.png` | 208 x 208 | Cleaned |
| `logo_stacked_1x.png` | 131 x 39 | Cleaned |
| `logo_stacked_x6.png` | 786 x 234 | Cleaned |
| `splash_bg.txt` | - | Cleaned |
| `splash_icon_1152.png` | 1152 x 1152 | Cleaned |

## Fonts

Folder `assets/fonts/` · source: Google Fonts, SIL OFL 1.1 (assets/LICENSES.md)

| File | Size (px) | Status |
|---|---|---|
| `OFL-PixelifySans.txt` | - | Final |
| `OFL-Silkscreen.txt` | - | Final |
| `PixelifySans.ttf` | - | Final |
| `Silkscreen-Bold.ttf` | - | Final |
| `Silkscreen-Regular.ttf` | - | Final |

## Music: 25 cues, Ogg plus loop-point JSON

Folder `assets/audio/music/` · source: ElevenLabs Music (Starter plan); cut and levelled by `art/tools/audio/finalize.py`; details `art/audio.md`

| File | Size (px) | Status |
|---|---|---|
| `amduat_battle_loop.json` | 0 KB | Generated |
| `amduat_battle_loop.ogg` | 1382 KB | Generated |
| `apsu_battle_loop.json` | 0 KB | Generated |
| `apsu_battle_loop.ogg` | 1251 KB | Generated |
| `comic_dread.json` | 0 KB | Generated |
| `comic_dread.ogg` | 694 KB | Generated |
| `comic_tale.json` | 0 KB | Generated |
| `comic_tale.ogg` | 561 KB | Generated |
| `ginnungagap_battle_loop.json` | 0 KB | Generated |
| `ginnungagap_battle_loop.ogg` | 1469 KB | Generated |
| `main_theme.json` | 0 KB | Generated |
| `main_theme.ogg` | 1044 KB | Generated |
| `othrys_battle_loop.json` | 0 KB | Generated |
| `othrys_battle_loop.ogg` | 1289 KB | Generated |
| `raid_etna_typhon.json` | 0 KB | Generated |
| `raid_etna_typhon.ogg` | 1333 KB | Generated |
| `raid_uruk_bull.json` | 0 KB | Generated |
| `raid_uruk_bull.ogg` | 1071 KB | Generated |
| `sting_act_clear.json` | 0 KB | Generated |
| `sting_act_clear.ogg` | 43 KB | Generated |
| `sting_boss_appears.json` | 0 KB | Generated |
| `sting_boss_appears.ogg` | 47 KB | Generated |
| `sting_chain_finisher.json` | 0 KB | Generated |
| `sting_chain_finisher.ogg` | 36 KB | Generated |
| `sting_defeat.json` | 0 KB | Generated |
| `sting_defeat.ogg` | 47 KB | Generated |
| `sting_frieze_god.json` | 0 KB | Generated |
| `sting_frieze_god.ogg` | 48 KB | Generated |
| `sting_frieze_primordial.json` | 0 KB | Generated |
| `sting_frieze_primordial.ogg` | 49 KB | Generated |
| `sting_offline_rewards.json` | 0 KB | Generated |
| `sting_offline_rewards.ogg` | 38 KB | Generated |
| `sting_realm_unlock.json` | 0 KB | Generated |
| `sting_realm_unlock.ogg` | 67 KB | Generated |
| `story_boss_theme.json` | 0 KB | Generated |
| `story_boss_theme.ogg` | 937 KB | Generated |
| `summon_altar.json` | 0 KB | Generated |
| `summon_altar.ogg` | 686 KB | Generated |
| `summon_demigod.json` | 0 KB | Generated |
| `summon_demigod.ogg` | 44 KB | Generated |
| `summon_god.json` | 0 KB | Generated |
| `summon_god.ogg` | 77 KB | Generated |
| `summon_hero.json` | 0 KB | Generated |
| `summon_hero.ogg` | 43 KB | Generated |
| `summon_mortal.json` | 0 KB | Generated |
| `summon_mortal.ogg` | 34 KB | Generated |
| `summon_primordial.json` | 0 KB | Generated |
| `summon_primordial.ogg` | 105 KB | Generated |
| `summon_shiny.json` | 0 KB | Generated |
| `summon_shiny.ogg` | 43 KB | Generated |

## Sound effects: 246 Ogg files (variant groups included), plus `sfx_manifest.json` and `skill_sound_map.json`

Folder `assets/audio/sfx/` · source: ElevenLabs sound effects and code synthesis (`art/tools/audio/`); details `art/audio.md`

| File | Size | Status |
|---|---|---|
| `achievement.ogg` | 11 KB | Generated |
| `ally_down.ogg` | 8 KB | Generated |
| `ascension_build.ogg` | 13 KB | Generated |
| `ascension_resolve.ogg` | 14 KB | Generated |
| `atk_arrow_hit_1.ogg` | 6 KB | Generated |
| `atk_arrow_hit_2.ogg` | 6 KB | Generated |
| `atk_arrow_hit_3.ogg` | 6 KB | Generated |
| `atk_blade_hit_1.ogg` | 6 KB | Generated |
| `atk_blade_hit_2.ogg` | 6 KB | Generated |
| `atk_blade_hit_3.ogg` | 6 KB | Generated |
| `atk_blade_swing_1.ogg` | 6 KB | Generated |
| `atk_blade_swing_2.ogg` | 6 KB | Generated |
| `atk_blade_swing_3.ogg` | 6 KB | Generated |
| `atk_blunt_hit_1.ogg` | 6 KB | Generated |
| `atk_blunt_hit_2.ogg` | 6 KB | Generated |
| `atk_blunt_hit_3.ogg` | 6 KB | Generated |
| `atk_blunt_swing_1.ogg` | 5 KB | Generated |
| `atk_blunt_swing_2.ogg` | 5 KB | Generated |
| `atk_blunt_swing_3.ogg` | 5 KB | Generated |
| `atk_bolt_hit_1.ogg` | 8 KB | Generated |
| `atk_bolt_hit_2.ogg` | 8 KB | Generated |
| `atk_bolt_hit_3.ogg` | 8 KB | Generated |
| `atk_bolt_launch_1.ogg` | 8 KB | Generated |
| `atk_bolt_launch_2.ogg` | 8 KB | Generated |
| `atk_bow_release_1.ogg` | 6 KB | Generated |
| `atk_bow_release_2.ogg` | 6 KB | Generated |
| `atk_bow_release_3.ogg` | 6 KB | Generated |
| `atk_spear_thrust_1.ogg` | 6 KB | Generated |
| `atk_spear_thrust_2.ogg` | 6 KB | Generated |
| `atk_spear_thrust_3.ogg` | 6 KB | Generated |
| `atk_spell_hit_1.ogg` | 7 KB | Generated |
| `atk_spell_hit_2.ogg` | 8 KB | Generated |
| `atk_spell_hit_3.ogg` | 7 KB | Generated |
| `atk_spell_launch_1.ogg` | 7 KB | Generated |
| `atk_spell_launch_2.ogg` | 7 KB | Generated |
| `atk_thrown_hit_1.ogg` | 6 KB | Generated |
| `atk_thrown_hit_2.ogg` | 6 KB | Generated |
| `atk_thrown_hit_3.ogg` | 6 KB | Generated |
| `atk_thrown_launch_1.ogg` | 6 KB | Generated |
| `atk_thrown_launch_2.ogg` | 6 KB | Generated |
| `atk_unarmed_hit_1.ogg` | 6 KB | Generated |
| `atk_unarmed_hit_2.ogg` | 6 KB | Generated |
| `atk_unarmed_hit_3.ogg` | 6 KB | Generated |
| `auto_toggle.ogg` | 4 KB | Generated |
| `badge_dot.ogg` | 3 KB | Generated |
| `blessing_land_1.ogg` | 6 KB | Generated |
| `blessing_land_2.ogg` | 7 KB | Generated |
| `blessing_land_3.ogg` | 7 KB | Generated |
| `blessing_land_4.ogg` | 8 KB | Generated |
| `blessing_land_5.ogg` | 10 KB | Generated |
| `blessing_roll.ogg` | 13 KB | Generated |
| `boss_defeat.ogg` | 18 KB | Generated |
| `boss_enrage.ogg` | 11 KB | Generated |
| `boss_heavy_impact_1.ogg` | 9 KB | Generated |
| `boss_heavy_impact_2.ogg` | 9 KB | Generated |
| `boss_intro_roar.ogg` | 16 KB | Generated |
| `boss_phase_change.ogg` | 12 KB | Generated |
| `boss_telegraph_charge.ogg` | 13 KB | Generated |
| `boss_telegraph_warn.ogg` | 8 KB | Generated |
| `chain_finisher_hit.ogg` | 11 KB | Generated |
| `chain_link_1.ogg` | 6 KB | Generated |
| `chain_link_2.ogg` | 6 KB | Generated |
| `chain_link_3.ogg` | 6 KB | Generated |
| `chain_link_4.ogg` | 6 KB | Generated |
| `chain_link_5.ogg` | 6 KB | Generated |
| `chain_link_6.ogg` | 6 KB | Generated |
| `coin_pickup.ogg` | 5 KB | Generated |
| `cs_clock_appear.ogg` | 13 KB | Generated |
| `cs_clock_tremble.ogg` | 13 KB | Generated |
| `cs_colour_drain.ogg` | 9 KB | Generated |
| `cs_cut_sizzle.ogg` | 11 KB | Generated |
| `cs_dark_aura.ogg` | 13 KB | Generated |
| `cs_debris_rise.ogg` | 21 KB | Generated |
| `cs_eyes_flare.ogg` | 8 KB | Generated |
| `cs_focus_rush.ogg` | 10 KB | Generated |
| `cs_gears_grind.ogg` | 23 KB | Generated |
| `cs_glass_tinkle.ogg` | 12 KB | Generated |
| `cs_light_pour.ogg` | 13 KB | Generated |
| `cs_motes_swirl.ogg` | 12 KB | Generated |
| `cs_orb_charge.ogg` | 10 KB | Generated |
| `cs_pillar_launch.ogg` | 12 KB | Generated |
| `cs_rewind_whir.ogg` | 18 KB | Generated |
| `cs_rune_circle.ogg` | 13 KB | Generated |
| `cs_shards_fly.ogg` | 11 KB | Generated |
| `cs_storm_gather.ogg` | 14 KB | Generated |
| `cs_void_drone.ogg` | 17 KB | Generated |
| `cs_void_pulse.ogg` | 8 KB | Generated |
| `cs_void_swirl.ogg` | 14 KB | Generated |
| `currency_end.ogg` | 7 KB | Generated |
| `currency_tick.ogg` | 3 KB | Generated |
| `dodge_whiff_1.ogg` | 5 KB | Generated |
| `dodge_whiff_2.ogg` | 5 KB | Generated |
| `elem_abyss_hit_1.ogg` | 6 KB | Generated |
| `elem_abyss_hit_2.ogg` | 6 KB | Generated |
| `elem_divine_hit_1.ogg` | 6 KB | Generated |
| `elem_divine_hit_2.ogg` | 6 KB | Generated |
| `elem_flame_hit_1.ogg` | 7 KB | Generated |
| `elem_flame_hit_2.ogg` | 7 KB | Generated |
| `elem_storm_hit_1.ogg` | 7 KB | Generated |
| `elem_storm_hit_2.ogg` | 8 KB | Generated |
| `elem_tide_hit_1.ogg` | 8 KB | Generated |
| `elem_tide_hit_2.ogg` | 8 KB | Generated |
| `enemy_pop_1.ogg` | 8 KB | Generated |
| `enemy_pop_2.ogg` | 8 KB | Generated |
| `enemy_pop_3.ogg` | 7 KB | Generated |
| `evolution_build.ogg` | 21 KB | Generated |
| `evolution_resolve.ogg` | 12 KB | Generated |
| `gear_ascend.ogg` | 10 KB | Generated |
| `gear_equip_1.ogg` | 7 KB | Generated |
| `gear_equip_2.ogg` | 7 KB | Generated |
| `hit_armor_1.ogg` | 6 KB | Generated |
| `hit_armor_2.ogg` | 6 KB | Generated |
| `hit_armor_3.ogg` | 6 KB | Generated |
| `hit_crit_1.ogg` | 7 KB | Generated |
| `hit_crit_2.ogg` | 7 KB | Generated |
| `hit_flesh.ogg` | 3 KB | Generated |
| `hit_shield_1.ogg` | 6 KB | Generated |
| `hit_shield_2.ogg` | 6 KB | Generated |
| `layer_egypt.ogg` | 11 KB | Generated |
| `layer_greek.ogg` | 12 KB | Generated |
| `layer_meso.ogg` | 11 KB | Generated |
| `layer_norse.ogg` | 10 KB | Generated |
| `level_up.ogg` | 9 KB | Generated |
| `login_day7.ogg` | 10 KB | Generated |
| `login_stamp.ogg` | 4 KB | Generated |
| `market_listed.ogg` | 5 KB | Generated |
| `market_sold.ogg` | 7 KB | Generated |
| `node_select.ogg` | 4 KB | Generated |
| `notification.ogg` | 4 KB | Generated |
| `offline_chest_open.ogg` | 18 KB | Generated |
| `pass_tier_up.ogg` | 8 KB | Generated |
| `pet_feed.ogg` | 10 KB | Generated |
| `pet_level.ogg` | 6 KB | Generated |
| `pet_skill.ogg` | 10 KB | Generated |
| `purchase_ok.ogg` | 6 KB | Generated |
| `quest_complete.ogg` | 8 KB | Generated |
| `raid_end.ogg` | 8 KB | Generated |
| `raid_start.ogg` | 14 KB | Generated |
| `raid_timer_beep.ogg` | 3 KB | Generated |
| `revive.ogg` | 15 KB | Generated |
| `reward_big.ogg` | 8 KB | Generated |
| `reward_small.ogg` | 6 KB | Generated |
| `sfx_manifest.json` | 60 KB | Generated |
| `sig_aegis_thunder.ogg` | 12 KB | Generated |
| `sig_anubis_scales.ogg` | 13 KB | Generated |
| `sig_arrow_rain.ogg` | 11 KB | Generated |
| `sig_book_thoth.ogg` | 15 KB | Generated |
| `sig_boss_bull_charge.ogg` | 14 KB | Generated |
| `sig_boss_chaos_spawn.ogg` | 10 KB | Generated |
| `sig_boss_death_roll.ogg` | 12 KB | Generated |
| `sig_boss_devour_time.ogg` | 13 KB | Generated |
| `sig_boss_eclipse.ogg` | 13 KB | Generated |
| `sig_boss_fenrir.ogg` | 11 KB | Generated |
| `sig_boss_medusa_gaze.ogg` | 12 KB | Generated |
| `sig_boss_radiance_break.ogg` | 11 KB | Generated |
| `sig_boss_snowstorm.ogg` | 19 KB | Generated |
| `sig_boss_storm_front.ogg` | 16 KB | Generated |
| `sig_boss_titans_climb.ogg` | 14 KB | Generated |
| `sig_bull_throw.ogg` | 9 KB | Generated |
| `sig_einherjar_charge.ogg` | 14 KB | Generated |
| `sig_elite_enrage.ogg` | 10 KB | Generated |
| `sig_elite_guard.ogg` | 9 KB | Generated |
| `sig_elite_rally.ogg` | 9 KB | Generated |
| `sig_elite_venom.ogg` | 11 KB | Generated |
| `sig_four_winds.ogg` | 12 KB | Generated |
| `sig_gorgoneion.ogg` | 14 KB | Generated |
| `sig_gram_slash.ogg` | 9 KB | Generated |
| `sig_hammer_return.ogg` | 9 KB | Generated |
| `sig_humbaba_axe.ogg` | 10 KB | Generated |
| `sig_hymn_inanna.ogg` | 14 KB | Generated |
| `sig_ice_spikes.ogg` | 13 KB | Generated |
| `sig_labor_stack.ogg` | 7 KB | Generated |
| `sig_loki_illusion.ogg` | 13 KB | Generated |
| `sig_medusa_head.ogg` | 13 KB | Generated |
| `sig_mirror_block.ogg` | 7 KB | Generated |
| `sig_mjolnir_throw.ogg` | 10 KB | Generated |
| `sig_mother_spawn.ogg` | 11 KB | Generated |
| `sig_nemea_club.ogg` | 10 KB | Generated |
| `sig_pet_bennu.ogg` | 10 KB | Generated |
| `sig_pet_cerberus.ogg` | 10 KB | Generated |
| `sig_pet_pegasus.ogg` | 11 KB | Generated |
| `sig_pet_ravens.ogg` | 9 KB | Generated |
| `sig_pet_scarab.ogg` | 10 KB | Generated |
| `sig_pet_sleipnir.ogg` | 12 KB | Generated |
| `sig_ragnarok_prophecy.ogg` | 11 KB | Generated |
| `sig_sand_riddle.ogg` | 13 KB | Generated |
| `sig_scythe_ages.ogg` | 13 KB | Generated |
| `sig_serpent_jaw.ogg` | 13 KB | Generated |
| `sig_shield_charge.ogg` | 8 KB | Generated |
| `sig_shield_wall.ogg` | 9 KB | Generated |
| `sig_star_portal.ogg` | 12 KB | Generated |
| `sig_sun_arrows.ogg` | 9 KB | Generated |
| `sig_sun_disc.ogg` | 15 KB | Generated |
| `sig_tidal_wave.ogg` | 18 KB | Generated |
| `sig_trojan_horse.ogg` | 12 KB | Generated |
| `sig_valkyrie_ride.ogg` | 16 KB | Generated |
| `sig_walls_uruk.ogg` | 10 KB | Generated |
| `sig_winged_dash.ogg` | 9 KB | Generated |
| `skill_sound_map.json` | 3 KB | Generated |
| `speed_toggle.ogg` | 4 KB | Generated |
| `st_burn.ogg` | 8 KB | Generated |
| `st_cleanse.ogg` | 9 KB | Generated |
| `st_freeze.ogg` | 10 KB | Generated |
| `st_heal.ogg` | 11 KB | Generated |
| `st_mark.ogg` | 7 KB | Generated |
| `st_poison.ogg` | 9 KB | Generated |
| `st_shield_break.ogg` | 8 KB | Generated |
| `st_shield_up.ogg` | 9 KB | Generated |
| `st_silence.ogg` | 6 KB | Generated |
| `st_slow.ogg` | 7 KB | Generated |
| `st_stone.ogg` | 11 KB | Generated |
| `st_stun.ogg` | 9 KB | Generated |
| `st_taunt.ogg` | 7 KB | Generated |
| `stage_start_horn.ogg` | 8 KB | Generated |
| `summon_auto_tick.ogg` | 3 KB | Generated |
| `summon_batch_summary.ogg` | 8 KB | Generated |
| `summon_build_1.ogg` | 14 KB | Generated |
| `summon_build_2.ogg` | 14 KB | Generated |
| `summon_build_3.ogg` | 14 KB | Generated |
| `summon_card_settle_1.ogg` | 6 KB | Generated |
| `summon_card_settle_2.ogg` | 6 KB | Generated |
| `summon_invoke.ogg` | 12 KB | Generated |
| `summon_shiny_sparkle.ogg` | 14 KB | Generated |
| `summon_skip.ogg` | 4 KB | Generated |
| `ui_back.ogg` | 3 KB | Generated |
| `ui_close.ogg` | 4 KB | Generated |
| `ui_confirm_hold.ogg` | 10 KB | Generated |
| `ui_error.ogg` | 5 KB | Generated |
| `ui_insufficient.ogg` | 5 KB | Generated |
| `ui_open.ogg` | 4 KB | Generated |
| `ui_panel_advance.ogg` | 4 KB | Generated |
| `ui_popup.ogg` | 6 KB | Generated |
| `ui_scroll_tick.ogg` | 3 KB | Generated |
| `ui_tab.ogg` | 3 KB | Generated |
| `ui_tap.ogg` | 3 KB | Generated |
| `ui_text_tick.ogg` | 3 KB | Generated |
| `ui_toggle_off.ogg` | 4 KB | Generated |
| `ui_toggle_on.ogg` | 4 KB | Generated |
| `ult_abyss.ogg` | 11 KB | Generated |
| `ult_activate.ogg` | 6 KB | Generated |
| `ult_banner_whoosh.ogg` | 5 KB | Generated |
| `ult_divine.ogg` | 12 KB | Generated |
| `ult_flame.ogg` | 12 KB | Generated |
| `ult_freeze_swell.ogg` | 7 KB | Generated |
| `ult_storm.ogg` | 11 KB | Generated |
| `ult_tide.ogg` | 14 KB | Generated |
| `unlock.ogg` | 8 KB | Generated |
| `wave_clear.ogg` | 7 KB | Generated |

## Battle effects

**Pro set (2026-12-15):** unit basics, evolution strikes and area ultimates (68 packs, incl. one `ult_<id>_hit` per ultimate) are listed in `art/vfx-pro.md` §2; where this table gives other frame counts or anchors for those ids, `art/vfx-pro.md` wins.

Folder `assets/vfx/<id>/`: `<name>.png` sprite sheet, `<name>.json` frame data (anchor = where the unit's feet sit on the sheet), `<name>.gif` preview, `pack/` game pack (whole effect, behind-sprite and in-front clips, one clip per part, `manifest.json` with anchor offsets). What each effect is for: `art/vfx-list.md`. Source: PixelLab VFX workbench (free); myth objects from PixelLab Pro.

| Effect id | Frames | Anchor on sheet | Files | Status |
|---|---|---|---|---|
| `boss_apep_eclipse` | 24 | feet 225,322 | sheet + GIF + game pack | Generated |
| `boss_bull_impact` | 12 | feet 112,124 | sheet + GIF + game pack | Generated |
| `boss_bull_paw` | 17 | feet 142,285 | sheet + GIF + game pack | Generated |
| `boss_fenrir_bite` | 18 | feet 84,130 | sheet + GIF + game pack | Generated |
| `boss_fenrir_enrage` | 17 | feet 117,234 | sheet + GIF + game pack | Generated |
| `boss_humbaba_radiance` | 14 | feet 120,240 | sheet + GIF + game pack | Generated |
| `boss_kronos_devour` | 22 | feet 106,353 | sheet + GIF + game pack | Generated |
| `boss_medusa_gaze` | 22 | feet 500,271 | sheet + GIF + game pack | Generated |
| `boss_radiance_break` | 11 | feet 120,240 | sheet + GIF + game pack | Generated |
| `boss_radiance_regrow` | 12 | feet 120,240 | sheet + GIF + game pack | Generated |
| `boss_sobek_roll` | 36 | feet 70,131 | sheet + GIF + game pack | Generated |
| `boss_titan_rise` | 17 | feet 78,125 | sheet + GIF + game pack | Generated |
| `boss_typhon_bolt` | 22 | feet 63,238 | sheet + GIF + game pack | Generated |
| `boss_ymir_snowstorm` | 19 | feet 129,124 | sheet + GIF + game pack | Generated |
| `elite_enrage` | 12 | feet 54,121 | sheet + GIF + game pack | Generated |
| `elite_rally` | 14 | feet 112,155 | sheet + GIF + game pack | Generated |
| `elite_venom` | 12 | feet 54,121 | sheet + GIF + game pack | Generated |
| `evo_bronze_colossus` | 8 | feet 90,121 | sheet + GIF + game pack | Generated |
| `evo_einherjar_warlord` | 15 | feet 57,121 | sheet + GIF + game pack | Generated |
| `evo_gilgamesh_king` | 12 | feet 61,121 | sheet + GIF + game pack | Generated |
| `evo_gorgon_slayer` | 9 | feet 56,121 | sheet + GIF + game pack | Generated |
| `evo_great_sphinx` | 12 | feet 57,121 | sheet + GIF + game pack | Generated |
| `evo_heracles_ascended` | 14 | feet 56,139 | sheet + GIF + game pack | Generated |
| `evo_shield_jarl` | 14 | feet 57,121 | sheet + GIF + game pack | Generated |
| `evo_spartan_champion` | 8 | feet 54,121 | sheet + GIF + game pack | Generated |
| `evo_valkyrie_queen` | 14 | feet 85,132 | sheet + GIF + game pack | Generated |
| `fx_apep_heal` | 14 | feet 61,125 | sheet + GIF + game pack | Generated |
| `fx_boss_glow` | 12 | feet 124,246 | sheet + GIF + game pack | Generated |
| `fx_cleanse` | 10 | feet 63,124 | sheet + GIF + game pack | Generated |
| `fx_clock_slow` | 15 | feet 54,156 | sheet + GIF + game pack | Generated |
| `fx_death_enemy` | 14 | feet 62,122 | sheet + GIF + game pack | Generated |
| `fx_energy_drain` | 11 | feet 63,124 | sheet + GIF + game pack | Generated |
| `fx_execute_dust` | 14 | feet 54,121 | sheet + GIF + game pack | Generated |
| `fx_glyph_hit` | 13 | feet 54,121 | sheet + GIF + game pack | Generated |
| `fx_gram_glow` | 10 | feet 49,137 | sheet + GIF + game pack | Generated |
| `fx_heal` | 14 | feet 63,154 | sheet + GIF + game pack | Generated |
| `fx_hourglass_flip` | 15 | feet 63,157 | sheet + GIF + game pack | Generated |
| `fx_hymn_heal` | 17 | feet 63,124 | sheet + GIF + game pack | Generated |
| `fx_ice_dome_break` | 12 | feet 103,143 | sheet + GIF + game pack | Generated |
| `fx_ishtar_portal` | 12 | feet 60,126 | sheet + GIF + game pack | Generated |
| `fx_ishtar_return` | 16 | feet 60,126 | sheet + GIF + game pack | Generated |
| `fx_knot_shield` | 16 | feet 57,108 | sheet + GIF + game pack | Generated |
| `fx_level_up` | 14 | feet 63,168 | sheet + GIF + game pack | Generated |
| `fx_lion_emblem` | 14 | feet 59,143 | sheet + GIF + game pack | Generated |
| `fx_prophecy_energy` | 16 | feet 84,148 | sheet + GIF + game pack | Generated |
| `fx_prophecy_weaken` | 12 | feet 54,121 | sheet + GIF + game pack | Generated |
| `fx_revive` | 22 | feet 74,173 | sheet + GIF + game pack | Generated |
| `fx_sphinx_roar` | 11 | feet 85,118 | sheet + GIF + game pack | Generated |
| `fx_sun_smite` | 13 | feet 54,137 | sheet + GIF + game pack | Generated |
| `fx_thor_arc` | 14 | feet 54,121 | sheet + GIF + game pack | Generated |
| `fx_valkyrie_heal` | 20 | feet 70,213 | sheet + GIF + game pack | Generated |
| `fx_warn_marker` | 12 | feet 65,126 | sheet + GIF + game pack | Generated |
| `fx_water_splash` | 14 | feet 54,121 | sheet + GIF + game pack | Generated |
| `fx_wolf_flash` | 14 | feet 58,123 | sheet + GIF + game pack | Generated |
| `fx_ymir_roar` | 20 | feet 86,151 | sheet + GIF + game pack | Generated |
| `hit_abyss` | 8 | feet 54,121 | sheet + GIF + game pack | Generated |
| `hit_divine` | 8 | feet 54,121 | sheet + GIF + game pack | Generated |
| `hit_flame` | 8 | feet 64,121 | sheet + GIF + game pack | Generated |
| `hit_physical` | 8 | feet 54,121 | sheet + GIF + game pack | Generated |
| `hit_storm` | 8 | feet 54,121 | sheet + GIF + game pack | Generated |
| `hit_tide` | 8 | feet 54,121 | sheet + GIF + game pack | Generated |
| `melee_apep` | 16 | feet 72,121 | sheet + GIF + game pack | Generated |
| `melee_athena` | 14 | feet 57,121 | sheet + GIF + game pack | Generated |
| `melee_enkidu` | 8 | feet 54,121 | sheet + GIF + game pack | Generated |
| `melee_gilgamesh` | 12 | feet 54,121 | sheet + GIF + game pack | Generated |
| `melee_heracles` | 14 | feet 54,124 | sheet + GIF + game pack | Generated |
| `melee_hoplite` | 12 | feet 57,121 | sheet + GIF + game pack | Generated |
| `melee_marduk` | 14 | feet 54,121 | sheet + GIF + game pack | Generated |
| `melee_perseus` | 8 | feet 54,121 | sheet + GIF + game pack | Generated |
| `melee_shieldmaiden` | 12 | feet 54,121 | sheet + GIF + game pack | Generated |
| `melee_sigurd` | 12 | feet 54,147 | sheet + GIF + game pack | Generated |
| `melee_sphinx` | 12 | feet 54,121 | sheet + GIF + game pack | Generated |
| `melee_thor` | 14 | feet 54,124 | sheet + GIF + game pack | Generated |
| `melee_valkyrie` | 14 | feet 54,121 | sheet + GIF + game pack | Generated |
| `pet_bennu_embers` | 14 | feet 63,177 | sheet + GIF + game pack | Generated |
| `pet_bennu_flame` | 12 | feet 32,88 | sheet + GIF + game pack | Generated |
| `pet_cerberus_bite` | 12 | feet 54,121 | sheet + GIF + game pack | Generated |
| `pet_pegasus_feather` | 28 | feet 181,213 | sheet + GIF + game pack | Generated |
| `pet_ravens_swoop` | 24 | feet 179,238 | sheet + GIF + game pack | Generated |
| `pet_rune_drop` | 16 | feet 63,185 | sheet + GIF + game pack | Generated |
| `pet_scarab_sunball` | 20 | feet 197,126 | sheet + GIF + game pack | Generated |
| `pet_sleipnir_gallop` | 14 | feet 178,124 | sheet + GIF + game pack | Generated |
| `proc_clock_tick` | 9 | feet 54,148 | sheet + GIF + game pack | Generated |
| `proc_labor_stack` | 7 | feet 59,145 | sheet + GIF + game pack | Generated |
| `proc_loki_dodge` | 12 | feet 150,175 | sheet + GIF + game pack | Generated |
| `proc_mirror_block` | 8 | feet 58,126 | sheet + GIF + game pack | Generated |
| `proc_mjolnir_return` | 9 | feet 65,124 | sheet + GIF + game pack | Generated |
| `proc_riddle` | 9 | feet 54,164 | sheet + GIF + game pack | Generated |
| `proc_spawn_pool` | 14 | feet 62,116 | sheet + GIF + game pack | Generated |
| `proc_sun_barque` | 14 | feet 102,167 | sheet + GIF + game pack | Generated |
| `proc_zeus_chain` | 8 | feet 54,121 | sheet + GIF + game pack | Generated |
| `proj_anubis_claw` | 12 | origin 151,144 | sheet + GIF + game pack | Generated |
| `proj_arrow` | - | - | 1 icon PNGs | Generated |
| `proj_bolt` | 4 | origin 40,8 | sheet + GIF + game pack | Generated |
| `proj_fireball` | 12 | origin 72,17 | sheet + GIF + game pack | Generated |
| `proj_glyph_orb` | 8 | origin 45,13 | sheet + GIF + game pack | Generated |
| `proj_high_priestess` | 12 | origin 148,156 | sheet + GIF + game pack | Generated |
| `proj_ishtar_star` | 12 | origin 159,151 | sheet + GIF + game pack | Generated |
| `proj_kronos_sand` | 12 | origin 148,147 | sheet + GIF + game pack | Generated |
| `proj_loki_dagger` | 12 | origin 153,172 | sheet + GIF + game pack | Generated |
| `proj_medjay_captain` | 12 | origin 153,160 | sheet + GIF + game pack | Generated |
| `proj_medjay_sun` | 12 | origin 158,154 | sheet + GIF + game pack | Generated |
| `proj_oracle_orb` | 12 | origin 144,140 | sheet + GIF + game pack | Generated |
| `proj_priestess_drop` | 12 | origin 140,153 | sheet + GIF + game pack | Generated |
| `proj_ra_chakram` | 12 | origin 144,144 | sheet + GIF + game pack | Generated |
| `proj_setne_page` | 12 | origin 143,143 | sheet + GIF + game pack | Generated |
| `proj_shadow_orb` | 8 | origin 45,13 | sheet + GIF + game pack | Generated |
| `proj_spear` | - | - | 1 icon PNGs | Generated |
| `proj_star_arrow` | 8 | origin 63,19 | sheet + GIF + game pack | Generated |
| `proj_sun_disc` | 8 | origin 56,16 | sheet + GIF + game pack | Generated |
| `proj_tiamat_serpent` | 12 | origin 152,186 | sheet + GIF + game pack | Generated |
| `proj_volva_rune` | 8 | origin 36,20 | sheet + GIF + game pack | Generated |
| `proj_water_orb` | 8 | origin 45,13 | sheet + GIF + game pack | Generated |
| `proj_zeus_bolt` | 12 | origin 161,154 | sheet + GIF + game pack | Generated |
| `shiny_sparkle` | 16 | feet 56,134 | sheet + GIF + game pack | Generated |
| `skin_ishtar_queen_heaven` | - | - | 0 icon PNGs | Generated |
| `skin_loki_rune_bound` | - | - | 0 icon PNGs | Generated |
| `skin_ra_sun_forged` | - | - | 0 icon PNGs | Generated |
| `skin_thor_ragnarok` | - | - | 0 icon PNGs | Generated |
| `skin_zeus_storm_tyrant` | - | - | 0 icon PNGs | Generated |
| `st_burn` | 12 | feet 54,121 | sheet + GIF + game pack | Generated |
| `st_freeze` | 12 | feet 54,121 | sheet + GIF + game pack | Generated |
| `st_ice_dome` | 12 | feet 86,151 | sheet + GIF + game pack | Generated |
| `st_petrify` | 16 | feet 54,121 | sheet + GIF + game pack | Generated |
| `st_poison` | 16 | feet 54,121 | sheet + GIF + game pack | Generated |
| `st_shield` | 12 | feet 63,124 | sheet + GIF + game pack | Generated |
| `st_slow` | 16 | feet 65,133 | sheet + GIF + game pack | Generated |
| `st_taunt` | 12 | feet 65,126 | sheet + GIF + game pack | Generated |
| `st_volva_mark` | 12 | feet 54,168 | sheet + GIF + game pack | Generated |
| `status_icons` | - | - | 5 icon PNGs | Generated |
| `ult_aegis_storm` | 14 | feet 129,301 | sheet + GIF + game pack | Generated |
| `ult_arrow_rain` | 11 | feet 78,254 | sheet + GIF + game pack | Generated |
| `ult_arrow_rain_captain` | 11 | feet 79,254 | sheet + GIF + game pack | Generated |
| `ult_arrow_rain_sun` | 11 | feet 79,259 | sheet + GIF + game pack | Generated |
| `ult_book_thoth` | 30 | feet 60,190 | sheet + GIF + game pack | Generated |
| `ult_bull_wrestle` | 12 | feet 85,121 | sheet + GIF + game pack | Generated |
| `ult_club_nemea` | 18 | feet 61,154 | sheet + GIF + game pack | Generated |
| `ult_club_nemea_ascended` | 19 | feet 133,176 | sheet + GIF + game pack | Generated |
| `ult_einherjar_charge` | 16 | feet 269,118 | sheet + GIF + game pack | Generated |
| `ult_fall_humbaba` | 18 | feet 54,169 | sheet + GIF + game pack | Generated |
| `ult_four_winds` | 22 | feet 184,190 | sheet + GIF + game pack | Generated |
| `ult_gorgoneion` | 24 | feet 155,124 | sheet + GIF + game pack | Generated |
| `ult_gram` | 14 | feet 120,121 | sheet + GIF + game pack | Generated |
| `ult_hymn_star` | 19 | feet 100,124 | sheet + GIF + game pack | Generated |
| `ult_judgment` | 26 | feet 54,171 | sheet + GIF + game pack | Generated |
| `ult_loki_mischief` | 18 | feet 97,121 | sheet + GIF + game pack | Generated |
| `ult_medusa_gaze` | 22 | feet 80,201 | sheet + GIF + game pack | Generated |
| `ult_primordial_flood` | 27 | feet 351,123 | sheet + GIF + game pack | Generated |
| `ult_prophecy_ragnarok` | 22 | feet 121,196 | sheet + GIF + game pack | Generated |
| `ult_ride_valkyries` | 34 | feet 329,185 | sheet + GIF + game pack | Generated |
| `ult_ride_valkyries_queen` | 34 | feet 329,185 | sheet + GIF + game pack | Generated |
| `ult_rime_wrath` | 15 | feet 54,121 | sheet + GIF + game pack | Generated |
| `ult_scythe_ages` | 26 | feet 201,121 | sheet + GIF + game pack | Generated |
| `ult_shield_charge` | 14 | feet 79,121 | sheet + GIF + game pack | Generated |
| `ult_shield_wall` | 17 | feet 63,124 | sheet + GIF + game pack | Generated |
| `ult_shield_wall_champion` | 18 | feet 64,123 | sheet + GIF + game pack | Generated |
| `ult_shield_wall_colossus` | 20 | feet 60,123 | sheet + GIF + game pack | Generated |
| `ult_solar_flare` | 24 | feet 63,177 | sheet + GIF + game pack | Generated |
| `ult_sphinx_riddle` | 16 | feet 54,233 | sheet + GIF + game pack | Generated |
| `ult_sphinx_riddle_great` | 16 | feet 101,233 | sheet + GIF + game pack | Generated |
| `ult_star_rain` | 12 | feet 54,260 | sheet + GIF + game pack | Generated |
| `ult_swallow_light` | 28 | feet 69,135 | sheet + GIF + game pack | Generated |
| `ult_thunderstrike` | 25 | feet 202,258 | sheet + GIF + game pack | Generated |
| `ult_trojan_horse` | 20 | feet 139,125 | sheet + GIF + game pack | Generated |
| `ult_walls_uruk` | 19 | feet 155,121 | sheet + GIF + game pack | Generated |
| `ult_wings_hermes` | 14 | feet 82,145 | sheet + GIF + game pack | Generated |

## Still to make

| Asset | Files | Status | How |
|---|---|---|---|
| Unit portraits: head-and-shoulders crop per unit (38 + shinies) | `assets/portraits/portrait_<id>.png`, 64 x 64 | Planned | Script crop from the battle sprites, then hand-clean |
| Pet, enemy and boss headshots for tiles and the Modes enemy frame | `assets/portraits/` | Planned | Script crop |
| Tier frames: grey, bronze, silver, gold, prismatic (4-frame) | `assets/ui/frame_tier_<1-5>.png`, 64 x 64 and 64 x 76 | Planned | PixelLab UI tool or script from the kit colours |
| Buttons: pressed states (2 frames each) | `assets/ui/ui_button_pressed.png` etc. | Planned | Script (darken + 1 px shift) |
| Red dot 7 x 7, pointer finger (4-frame tap loop), lock badge, shiny star badge | `assets/ui/` | Planned | Hand-drawn pixels (pixelart workbench, free) |
| Damage-number bitmap font 7 x 10 (white, gold, green, ice-blue) | `assets/fonts/dmg_digits.png` + `.json` | Planned | Hand-drawn pixels |
| Menu backdrops (2 darkest ramp steps of each chapter scene) | `assets/backgrounds/menu_<chapter>.png` | Planned | Script from the battle backgrounds |
| Store screenshots (8 phone + 4 tablet) and the promo video | dev machine, from the real build | Planned | Shot list, caption template and video cut in `ops/store-listing.md` §6–7 |
| Comic panels: 23 left (20 chapter intros + 3 event vignette), 320 x 180; the 3 prologue panels are made | `assets/comics/<chapter>_<n>.png` | On hold | About 230 credits after the 2027-01-12 refill (owner: chapters later) (script in `design/strings.md` §10) |
| Infinite dusk tint, Legend tints, cloud drift, screen dim, floating labels, projectile flight and trails | none | Engine | Drawn in code (style guide §8.2, `art/vfx-list.md` §0) |
| Owner touch-up edits on AI art (style guide §10 item 9: human edits for ownership) | units, enemies, bosses, pets first | Planned | Owner, in Aseprite: small redraws per sprite, noted in `assets/LICENSES.md`; the scripted pass is done |


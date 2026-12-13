# Pantheon Legends: Sound and Music (B4)

**Status:** **Approved v1.0** · 2026-12-13 (was Draft v0.1)
**Research:** `../../reports/Idle RPG sound and music design.md` (Tier A sourcing chosen by the owner).
**Assets:** `assets/audio/music/` (25 cues) and `assets/audio/sfx/` (206 sounds, 246 files). Every file is listed in `art/provenance.md`.

This doc tells the dev machine what plays when, how loud, how it loops, and how the sound system behaves. The data files next to the audio (`*.json` for music, `sfx_manifest.json` for sound effects) are the source of truth for numbers; this doc explains them.

---

## 1. Direction

- **Identity:** a retro 16-bit chiptune base with one or two real instruments per realm as colour: lyre and aulos (Othrys), Hardanger fiddle and nyckelharpa (Ginnungagap), oud, harp and sistrum (Amduat), the lyre of Ur and reed pipe (Apsû). The "desert" clichés (Hijaz scale, duduk) are banned in every prompt.
- **Long sessions:** battle loops are 1–2 minutes of steady, unobtrusive music with no harsh lead. Loudness never jumps between tracks.
- **Muted play:** 9–40 % of players play muted. Nothing in the game relies on sound alone. Every cue that matters also has a visual and, where listed, a haptic.
- **Honest summons:** every summon uses the same `summon_invoke`. The build-up sound and the reveal stinger are chosen only after the server has rolled the result, and always match the true tier. There are no fake build-ups, no fanfare without a pull, no sound on the pity counter, and skipping is always allowed.

## 2. Sourcing and licences

| Source | What | Licence |
|---|---|---|
| ElevenLabs Music (`music_v2_5`), Starter plan | All 25 music cues | Paid plan: commercial use allowed, no attribution required. Indie-game use allowed under the Eleven Music terms (check the current terms before release). AI-only music has no copyright in the US, so the game does not own it exclusively. |
| ElevenLabs sound effects, Starter plan | 76 sound effects | Paid plan, commercial use allowed. |
| Code (`art/tools/audio/sfx_synth.py`) | 54 retro sound effects | Ours. |

- **Content ID:** none of the audio is registered with YouTube Content ID or similar, so gameplay clips and ads are safe. Before paid ad campaigns, upload a test video unlisted to confirm no claims appear.
- **Do not** generate final assets on a free plan: ElevenLabs free-plan output can never be used commercially.
- **Regenerating:** every cue's plan is in `art/prompts/music/*.v25.json` and every effect's prompt in `art/prompts/sfx/sfx_11.py`. Music costs about 750 credits a minute; effects about 40 credits a second.

## 3. Music

25 cues, 16.4 minutes, 12.1 MB. All are Ogg Vorbis, 44.1 kHz stereo, about 100 kbps, at -18 LUFS with true peaks below -1 dBTP.

| Cue | Plays | Playback | Pack | Size |
|---|---|---|---|---|
| `main_theme` | Title screen (starts on "Tap to start" screen), first-launch tutorial cold open, credits | once · 82.6 s | install | 1044 KB |
| `othrys_battle_loop` | Chapter 1 Othrys: Story, Infinite, Legend Stages, and the live Home battle while Othrys is the active realm | loop · 128 BPM · intro 11.3 s, then loops 82.5 s (`loop_start` 497152, `loop_end` 4135516 frames) | install | 1289 KB |
| `ginnungagap_battle_loop` | Chapter 2 Ginnungagap: Story, Infinite, Legend, Home | loop · 120 BPM · intro 40.0 s, then loops 72.0 s (`loop_start` 1765376, `loop_end` 4940288 frames) | fast-follow pack | 1469 KB |
| `amduat_battle_loop` | Chapter 3 Amduat: Story, Infinite, Legend, Home | loop · 100 BPM · intro 12.0 s, then loops 96.0 s (`loop_start` 530432, `loop_end` 4764136 frames) | on-demand pack (Ch 3) | 1382 KB |
| `apsu_battle_loop` | Chapter 4 Apsû: Story, Infinite, Legend, Home | loop · 90 BPM · intro 18.7 s, then loops 74.7 s (`loop_start` 824320, `loop_end` 4117236 frames) | on-demand pack (Ch 4) | 1251 KB |
| `story_boss_theme` | Wave 15 of every Story act (Elite or major boss), Legend Stage bosses, the boss on every 10th wave of Infinite | loop · 150 BPM · intro 27.2 s, then loops 44.8 s (`loop_start` 1201152, `loop_end` 3176804 frames) | install | 937 KB |
| `raid_etna_typhon` | Raid I: Etna, Typhon's Prison | loop · 140 BPM · intro 18.9 s, then loops 82.3 s (`loop_start` 833024, `loop_end` 4461448 frames) | fast-follow pack | 1333 KB |
| `raid_uruk_bull` | Raid II: Uruk, the Bull's Rampage | loop · 135 BPM · intro 17.8 s, then loops 64.0 s (`loop_start` 784896, `loop_end` 3607044 frames) | on-demand pack (Ch 4) | 1071 KB |
| `summon_altar` | Summon screen: Standard Temple, Featured Shrine and Altar tabs | loop · 70 BPM · intro 12.7 s, then loops 54.9 s (`loop_start` 559616, `loop_end` 2979228 frames) | install | 686 KB |
| `comic_tale` | Comic panels with calm or wonder beats (prologue panels 1 and 3, chapter intros) | loop · 80 BPM · intro 0.1 s, then loops 48.0 s (`loop_start` 3584, `loop_end` 2120236 frames) | install | 561 KB |
| `comic_dread` | Comic panels with villain beats (prologue panel 2, Primordial reveals in chapter intros) | loop · 70 BPM · intro 17.2 s, then loops 48.0 s (`loop_start` 758784, `loop_end` 2875712 frames) | install | 694 KB |
| `sting_act_clear` | Act cleared / raid won result screen | once · 3.5 s | install | 43 KB |
| `sting_defeat` | Defeat screen (wipe, before the revive offer) | once · 3.9 s | install | 47 KB |
| `sting_boss_appears` | Boss wave starts (before the boss theme takes over) | once · 4.0 s | install | 47 KB |
| `sting_realm_unlock` | New chapter / realm unlocked | once · 5.6 s | install | 67 KB |
| `sting_offline_rewards` | Offline chest claim modal opens | once · 2.9 s | install | 38 KB |
| `sting_chain_finisher` | Pantheon Chain 4th link (finisher) | once · 2.9 s | install | 36 KB |
| `sting_frieze_god` | God-tier ultimate frieze banner | once · 4.0 s | install | 48 KB |
| `sting_frieze_primordial` | Primordial ultimate frieze banner | once · 4.0 s | install | 49 KB |
| `summon_mortal` | Summon result: best pull of the batch is Mortal | once · 2.9 s | install | 34 KB |
| `summon_hero` | Summon result: best pull is Hero | once · 3.5 s | install | 43 KB |
| `summon_demigod` | Summon result: best pull is Demigod (short reveal) | once · 3.8 s | install | 44 KB |
| `summon_god` | God rare-pull cutscene: starts on its first gold flash | once · 6.5 s | install | 77 KB |
| `summon_primordial` | Primordial rare-pull cutscene: starts when the cracks begin (after the silent heartbeats) | once · 8.7 s | install | 105 KB |
| `summon_shiny` | Layered on top of any tier's reveal when the pull is shiny | once · 3.0 s | install | 43 KB |

**Packs:** `install` cues (5.8 MB) ship in the base app. `fast-follow` downloads right after install. `on-demand` downloads when the player first reaches that chapter (Play Asset Delivery). If a pack isn't ready, play `othrys_battle_loop` in its place.

### 3.1 Looping
- Each loop's JSON gives `loop_start` and `loop_end` in sample frames. Play from 0. When playback reaches `loop_end`, jump to `loop_start`. The intro before `loop_start` plays only once per entry into the mode.
- The loop points were chosen by `art/tools/audio/finalize.py` on bar lines where the music matches best, and the file's last 2048 samples already crossfade into the audio just before `loop_start`, so the jump is seamless without a runtime crossfade.
- With flutter_soloud: load the Ogg, `setLooping(true)` and `setLoopPoint(loop_start / 44100)`; the file ends at `loop_end`.

### 3.2 Switching music
- **Between modes or realms:** 0.8 s crossfade.
- **Boss wave:** `sting_boss_appears` plays, the battle loop ducks to silence over 0.5 s, then `story_boss_theme` starts from 0 (with its intro). After the boss: 1.0 s crossfade back to the realm loop from its `loop_start`.
- **Result screens:** the loop ducks by 10 dB while `sting_act_clear` or `sting_defeat` plays, then returns over 1 s.
- **Summon screen:** `summon_altar` replaces the battle loop. During a reveal it ducks by 12 dB; God and Primordial cutscenes duck it to silence.
- **Comic panels:** `comic_tale` or `comic_dread` per panel (the panel data names its cue); 0.6 s crossfade between panels when the cue changes.
- **Battle speed does not change music tempo.** At 2x and 3x the music plays at normal speed; only sound effects follow the battle clock (section 5).
- **App in background:** pause all audio; resume on return. Respect audio focus (another app's music or a phone call pauses ours) using the `audio_session` package.

## 4. Sound effects

206 sounds, 246 files (pitch variants of hit sounds), 2.3 MB, mono Ogg Vorbis. Full data: `assets/audio/sfx/sfx_manifest.json` (files, mix class, priority, max copies, retrigger gap, pitch and gain jitter).

### UI (14)

| Id | Trigger | Class | Priority | Files |
|---|---|---|---|---|
| `ui_confirm_hold` | hold-to-confirm fill (stops on release) | ui | 2 | 1 |
| `ui_toggle_off` | toggle switched off | ui | 2 | 1 |
| `ui_popup` | toast / small popup appears | ui | 2 | 1 |
| `ui_error` | invalid action | ui | 2 | 1 |
| `ui_back` | Back button / Android back | ui | 2 | 1 |
| `ui_close` | panel or modal closes | ui | 2 | 1 |
| `ui_open` | panel or modal opens | ui | 2 | 1 |
| `ui_tap` | any button press | ui | 2 | 1 |
| `ui_toggle_on` | toggle switched on | ui | 2 | 1 |
| `ui_scroll_tick` | list snaps to an item (max 1 per 80 ms) | ui | 2 | 1 |
| `ui_tab` | tab switch | ui | 2 | 1 |
| `ui_insufficient` | not enough currency | ui | 2 | 1 |
| `ui_text_tick` | typewriter caption, one per 2 characters | ui | 2 | 1 |
| `ui_panel_advance` | comic panel or tutorial step advances | ui | 2 | 1 |

### Rewards and economy (16)

| Id | Trigger | Class | Priority | Files |
|---|---|---|---|---|
| `offline_chest_open` | offline chest opens | reward | 2 | 1 |
| `badge_dot` | red dot appears | reward | 2 | 1 |
| `quest_complete` | quest complete | reward | 2 | 1 |
| `currency_end` | counter finishes | reward | 2 | 1 |
| `purchase_ok` | purchase confirmed | reward | 2 | 1 |
| `currency_tick` | counter rolling up (max 1 per 60 ms) | reward | 2 | 1 |
| `market_sold` | Marketplace sale (v1.2) | reward | 2 | 1 |
| `login_day7` | day-7 login reward | reward | 2 | 1 |
| `login_stamp` | daily login stamp | reward | 2 | 1 |
| `coin_pickup` | drop collected in battle | reward | 2 | 1 |
| `unlock` | feature / unit / gear unlocked | reward | 2 | 1 |
| `market_listed` | Marketplace item listed (v1.2) | reward | 2 | 1 |
| `pass_tier_up` | season pass tier reached | reward | 2 | 1 |
| `achievement` | collection milestone or achievement | reward | 2 | 1 |
| `reward_small` | claim of a single small reward | reward | 2 | 1 |
| `reward_big` | claim of a large or multi reward | reward | 2 | 1 |

### Progression (15)

| Id | Trigger | Class | Priority | Files |
|---|---|---|---|---|
| `evolution_build` | evolution confirmed (build, 2.5 s) | signature | 1 | 1 |
| `evolution_resolve` | evolution completes | signature | 1 | 1 |
| `ascension_build` | Ascension confirmed (build) | signature | 1 | 1 |
| `ascension_resolve` | Ascension star gained | signature | 1 | 1 |
| `gear_equip` | gear equipped (also Equip Best, once) | reward | 2 | 2 |
| `pet_feed` | pet fed / salvage | reward | 3 | 1 |
| `blessing_roll` | Blessing reroll starts | reward | 2 | 1 |
| `blessing_land_1` | Blessing lands, rarity Common | reward | 2 | 1 |
| `blessing_land_3` | Blessing lands, rarity Epic | reward | 2 | 1 |
| `blessing_land_2` | Blessing lands, rarity Rare | reward | 2 | 1 |
| `blessing_land_5` | Blessing lands, rarity Mythic | reward | 2 | 1 |
| `blessing_land_4` | Blessing lands, rarity Legendary | reward | 2 | 1 |
| `gear_ascend` | gear Ascension star gained | reward | 2 | 1 |
| `pet_level` | pet level up | reward | 3 | 1 |
| `level_up` | unit or account level up | reward | 2 | 1 |

### Summon (9)

| Id | Trigger | Class | Priority | Files |
|---|---|---|---|---|
| `summon_invoke` | every summon, identical for all tiers | signature | 1 | 1 |
| `summon_build_1` | reveal build for Demigod | signature | 1 | 1 |
| `summon_build_2` | reveal build for God (under the pillar beat) | signature | 1 | 1 |
| `summon_build_3` | reveal build for Primordial (under the clock beat) | signature | 1 | 1 |
| `summon_card_settle` | each result card lands | ui | 1 | 2 |
| `summon_shiny_sparkle` | shiny glimmer appears | signature | 1 | 1 |
| `summon_batch_summary` | x100 / auto-summon summary card | reward | 1 | 1 |
| `summon_skip` | reveal skipped | ui | 1 | 1 |
| `summon_auto_tick` | auto-summon counter tick | ui | 1 | 1 |

### Combat: weapons (14)

| Id | Trigger | Class | Priority | Files |
|---|---|---|---|---|
| `atk_blade_swing` | blade basic attack starts | combat | 4 | 3 |
| `atk_blade_hit` | blade basic attack lands | combat | 4 | 3 |
| `atk_blunt_swing` | club/hammer attack starts | combat | 4 | 3 |
| `atk_blunt_hit` | club/hammer lands | combat | 4 | 3 |
| `atk_unarmed_hit` | claw / bite / punch lands | combat | 4 | 3 |
| `atk_bow_release` | bow fires | combat | 4 | 3 |
| `atk_arrow_hit` | arrow lands | combat | 4 | 3 |
| `atk_spear_thrust` | spear attack lands | combat | 4 | 3 |
| `atk_bolt_launch` | thunderbolt thrown | combat | 4 | 2 |
| `atk_bolt_hit` | thunderbolt lands | combat | 4 | 3 |
| `atk_thrown_launch` | dagger / chakram / page thrown | combat | 4 | 2 |
| `atk_thrown_hit` | thrown weapon lands | combat | 4 | 3 |
| `atk_spell_launch` | orb / magic projectile fired | combat | 4 | 2 |
| `atk_spell_hit` | orb / magic projectile lands | combat | 4 | 3 |

### Combat: reactions (11)

| Id | Trigger | Class | Priority | Files |
|---|---|---|---|---|
| `hit_armor` | hit on an armoured enemy | combat | 3 | 3 |
| `hit_shield` | hit absorbed by a shield | combat | 3 | 2 |
| `hit_crit` | critical hit (layered on the weapon hit) | combat | 2 | 2 |
| `dodge_whiff` | attack dodged / MISS | combat | 3 | 2 |
| `enemy_pop` | enemy defeated | combat | 3 | 3 |
| `ally_down` | unit knocked out | combat | 2 | 1 |
| `revive` | revive angel descends | signature | 1 | 1 |
| `stage_start_horn` | act or stage begins | reward | 3 | 1 |
| `pet_skill` | pet skill fires (generic, layered with element) | combat | 3 | 1 |
| `wave_clear` | wave cleared | reward | 2 | 1 |
| `hit_flesh` | basic hit on an unarmoured enemy | combat | 3 | 1 |

### Elements (10)

| Id | Trigger | Class | Priority | Files |
|---|---|---|---|---|
| `elem_flame_hit` | Flame hit sweetener (layered on the weapon hit) | combat | 3 | 2 |
| `elem_tide_hit` | Tide hit sweetener (layered on the weapon hit) | combat | 3 | 2 |
| `elem_storm_hit` | Storm hit sweetener (layered on the weapon hit) | combat | 3 | 2 |
| `elem_divine_hit` | Divine hit sweetener (layered on the weapon hit) | combat | 3 | 2 |
| `elem_abyss_hit` | Abyss hit sweetener (layered on the weapon hit) | combat | 3 | 2 |
| `ult_flame` | Flame element ultimate release | signature | 1 | 1 |
| `ult_tide` | Tide element ultimate release | signature | 1 | 1 |
| `ult_storm` | Storm element ultimate release | signature | 1 | 1 |
| `ult_divine` | Divine element ultimate release | signature | 1 | 1 |
| `ult_abyss` | Abyss element ultimate release | signature | 1 | 1 |

### Status effects (13)

| Id | Trigger | Class | Priority | Files |
|---|---|---|---|---|
| `st_burn` | Burn applied | combat | 3 | 1 |
| `st_freeze` | Freeze applied | combat | 3 | 1 |
| `st_stun` | Stun applied | combat | 3 | 1 |
| `st_poison` | Poison applied | combat | 3 | 1 |
| `st_stone` | Stone applied | combat | 3 | 1 |
| `st_silence` | Silence applied | combat | 3 | 1 |
| `st_slow` | Slow applied | combat | 3 | 1 |
| `st_shield_up` | shield gained | combat | 3 | 1 |
| `st_shield_break` | shield broken | combat | 3 | 1 |
| `st_heal` | heal received | combat | 3 | 1 |
| `st_cleanse` | cleanse | combat | 3 | 1 |
| `st_mark` | Mark applied (Völva) | combat | 3 | 1 |
| `st_taunt` | Taunt applied | combat | 3 | 1 |

### Ultimates and Pantheon Chain (14)

| Id | Trigger | Class | Priority | Files |
|---|---|---|---|---|
| `ult_activate` | ultimate medallion tapped | signature | 1 | 1 |
| `ult_freeze_swell` | ultimate hit-stop freeze | signature | 1 | 1 |
| `ult_banner_whoosh` | frieze banner slides in | signature | 1 | 1 |
| `layer_greek` | Greek unit ultimate layer | signature | 1 | 1 |
| `layer_norse` | Norse unit ultimate layer | signature | 1 | 1 |
| `layer_egypt` | Egyptian unit ultimate layer | signature | 1 | 1 |
| `layer_meso` | Mesopotamian unit ultimate layer | signature | 1 | 1 |
| `chain_finisher_hit` | Pantheon Chain finisher impact | signature | 1 | 1 |
| `chain_link_5` | Pantheon Chain link 5 (each link one step up the scale) | signature | 1 | 1 |
| `chain_link_4` | Pantheon Chain link 4 (each link one step up the scale) | signature | 1 | 1 |
| `chain_link_6` | Pantheon Chain link 6 (each link one step up the scale) | signature | 1 | 1 |
| `chain_link_3` | Pantheon Chain link 3 (each link one step up the scale) | signature | 1 | 1 |
| `chain_link_2` | Pantheon Chain link 2 (each link one step up the scale) | signature | 1 | 1 |
| `chain_link_1` | Pantheon Chain link 1 (each link one step up the scale) | signature | 1 | 1 |

### Bosses and raids (10)

| Id | Trigger | Class | Priority | Files |
|---|---|---|---|---|
| `boss_intro_roar` | boss appears | signature | 0 | 1 |
| `boss_telegraph_warn` | boss warning begins (2 s telegraph) | signature | 0 | 1 |
| `boss_telegraph_charge` | boss charge-up during the telegraph | signature | 0 | 1 |
| `boss_heavy_impact` | boss heavy attack lands | signature | 0 | 2 |
| `boss_phase_change` | boss phase change | signature | 0 | 1 |
| `boss_enrage` | boss enrage | signature | 0 | 1 |
| `boss_defeat` | boss defeated | signature | 0 | 1 |
| `raid_start` | raid begins | signature | 0 | 1 |
| `raid_end` | raid timer reaches 0 | reward | 0 | 1 |
| `raid_timer_beep` | raid timer, last 5 s, once per second | ui | 0 | 1 |

### Controls (4)

| Id | Trigger | Class | Priority | Files |
|---|---|---|---|---|
| `node_select` | stage node selected | ui | 2 | 1 |
| `notification` | in-game notification | reward | 2 | 1 |
| `speed_toggle` | 1x/2x/3x button | ui | 2 | 1 |
| `auto_toggle` | Auto-Next / Auto-Repeat toggled | ui | 2 | 1 |

## 5. The sound manager (rules the dev machine implements)

A small Dart `SfxManager` sits on top of flutter_soloud. The engine's own voice cap keeps the loudest voices, not the most important, so priority lives here.

| Rule | Value |
|---|---|
| Priority classes | 0 boss and raid · 1 signature (ultimates, chain, summon, revive, evolution) · 2 outcomes, rewards, UI · 3 hits, statuses, elements · 4 basic swings and launches |
| Global cap | 14 sounds at once. A new sound that would exceed it replaces the oldest sound of the lowest priority below its own; otherwise it is dropped. |
| Copies per sound | `max_instances` in the manifest (1 for priority 0–1, 2 for 2, 3 for 3–4). |
| Retrigger gap | `retrigger_ms`: 40 ms for combat, 60 ms for UI. A repeat inside the gap is dropped. |
| Variation | Pick a random file from `files` (never the same one twice in a row) and apply `pitch_jitter` (±3 %) and `gain_jitter_db` (±1.5 dB) to combat sounds. |
| Layering | Weapon hit + element sweetener (`elem_*_hit`) on every elemental hit; `hit_crit` on crits. Ultimates: `ult_activate` on tap, `ult_freeze_swell` on the freeze, then the element ultimate (`ult_*`) + the unit's pantheon layer (`layer_*`) on release: 5 × 4 = 20 combinations from 9 files. God and Primordial ultimates also play `sting_frieze_god` / `sting_frieze_primordial` with the banner. |
| Pantheon Chain | Link n plays `chain_link_n` (one scale step higher each); the 4th link also plays `chain_finisher_hit` and `sting_chain_finisher`. |
| Damage numbers | Silent, except crits (`hit_crit`). |
| Battle speed | Sound effects are scheduled on the battle clock, so they come faster at 2x and 3x, but are never pitched up. At 2x, priority-4 sounds play at 50 %; at 3x, 33 % (drop the rest). Ultimates, chain, boss and outcome sounds always play. |
| Ducking | While an ultimate freeze is on screen, music and priority 3–4 effects duck by 6 dB and the music is low-passed to 1.2 kHz for 0.5 s. While a panel or modal is open over a running battle, battle effects duck by 6 dB. |
| Summon | `summon_invoke` on every pull. Then, only after the result is known: Demigod `summon_build_1` + `summon_demigod`; God and Primordial follow the cue sheets in §5.1 (`summon_god` lands on the impact reveal, `summon_primordial` on the shatter); shiny adds `summon_shiny` + `summon_shiny_sparkle` on the glimmer. Mortal and Hero: `summon_card_settle` + `summon_mortal` / `summon_hero`. **One by one (no Summon Skip):** each card plays its tier's stinger as it pops in; the next tap fades the previous stinger out over 0.15 s before the next one starts, so fast tapping never stacks them. God and Primordial pulls play their full cue sheet (§5.1) in their turn. **With Summon Skip:** only the rarest pull's cutscene sound plays, then `summon_batch_summary` on the results. |
| Revive | `revive` when the angel appears; never on a timer. |
| Typewriter | `ui_text_tick` every 2 characters, never faster than 40 ms. |

### 5.1 Rare-pull cutscene cue sheets

Times are from the cutscene's first frame (20 fps, `art/tools/cutscenes.py`). The summon altar bed fades out over the first 0.6 s. `heartbeat` is a soft 55 Hz double thump made in code. Previews with this exact mix: `art/wip/cutscenes/god_zeus.mp4`, `god_zeus_shiny.mp4`, `primordial_kronos.mp4` (built by `art/tools/audio/cutscene_av.py`). Every God and Primordial uses the same sheet; only the unit's signature beat (lightning strikes for Zeus) swaps to its own ultimate's sounds, and the letter ticks and star notes follow the name length and star count.

**God (Zeus)**

| Time | Sound | Gain |
|---|---|---|
|  0.00 s | `summon_invoke` | -3 dB |
|  0.00 s | `cs_rune_circle` | -1 dB |
|  0.25 s | `cs_motes_swirl` | -3 dB |
|  0.70 s | `cs_rune_circle` | -8 dB |
|  0.90 s | `cs_orb_charge` | +0 dB |
|  1.00 s | `summon_build_2` | -5 dB |
|  1.70 s | `ult_activate` | -3 dB |
|  1.85 s | `cs_pillar_launch` | +0 dB |
|  1.85 s | `ult_banner_whoosh` | -7 dB |
|  2.30 s | `ascension_resolve` | -2 dB |
|  2.55 s | `cs_storm_gather` | -2 dB |
|  2.85 s | `atk_bolt_hit` | -1 dB |
|  3.25 s | `atk_bolt_hit` | -1 dB |
|  3.65 s | `ult_storm` | +0 dB |
|  4.05 s | `ult_banner_whoosh` | -3 dB |
|  4.05 s | `boss_telegraph_charge` | -9 dB |
|  4.35 s | `badge_dot` | -2 dB |
|  4.65 s | `dodge_whiff` | -4 dB |
|  4.85 s | `summon_god` | +1 dB |
|  4.85 s | `chain_finisher_hit` | -2 dB |
|  4.95 s | `ascension_resolve` | -7 dB |
|  4.95 s | `elem_storm_hit` | -9 dB |
|  5.20 s | `elem_storm_hit` | -11 dB |
|  5.20 s | `cs_motes_swirl` | -6 dB |
|  5.75 s | `ui_open` | -2 dB |
|  6.00 s | `ui_text_tick` | +2 dB |
|  6.10 s | `ui_text_tick` | +2 dB |
|  6.20 s | `ui_text_tick` | +2 dB |
|  6.30 s | `ui_text_tick` | +2 dB |
|  6.50 s | `chain_link_1` | -4 dB |
|  6.60 s | `chain_link_2` | -4 dB |
|  6.70 s | `chain_link_3` | -4 dB |
|  6.80 s | `chain_link_4` | -4 dB |
|  7.00 s | `bed_in` | +4 dB |

Shiny adds `summon_shiny` at 4.85 s and `summon_shiny_sparkle` at 4.95 s.

**Primordial (Kronos)**

| Time | Sound | Gain |
|---|---|---|
|  0.00 s | `summon_invoke` | -3 dB |
|  0.05 s | `cs_colour_drain` | -1 dB |
|  0.40 s | `cs_void_drone` | -5 dB |
|  0.50 s | `heartbeat` | +3 dB |
|  0.50 s | `cs_void_pulse` | -3 dB |
|  0.95 s | `heartbeat` | +3 dB |
|  0.95 s | `cs_void_pulse` | -3 dB |
|  1.40 s | `cs_clock_appear` | -1 dB |
|  1.40 s | `summon_build_3` | -5 dB |
|  1.50 s | `cs_gears_grind` | -5 dB | cut after 1.00 s
|  1.55 s | `ui_scroll_tick` | -2 dB |
|  1.65 s | `ui_scroll_tick` | -2 dB |
|  1.70 s | `cs_rewind_whir` | -3 dB | cut after 0.80 s
|  1.75 s | `ui_scroll_tick` | -2 dB |
|  1.85 s | `ui_scroll_tick` | -2 dB |
|  1.90 s | `ui_scroll_tick` | -2 dB |
|  1.95 s | `cs_focus_rush` | -5 dB | cut after 0.55 s
|  1.95 s | `ui_scroll_tick` | -2 dB |
|  2.00 s | `ui_scroll_tick` | -2 dB |
|  2.05 s | `cs_clock_tremble` | -4 dB | cut after 0.45 s
|  2.05 s | `ui_scroll_tick` | -2 dB |
|  2.05 s | `ui_scroll_tick` | -2 dB |
|  2.10 s | `ui_scroll_tick` | -2 dB |
|  2.15 s | `ui_scroll_tick` | -2 dB |
|  2.15 s | `ui_scroll_tick` | -2 dB |
|  2.20 s | `ui_scroll_tick` | -2 dB |
|  2.20 s | `ui_scroll_tick` | -2 dB |
|  2.25 s | `ui_scroll_tick` | -2 dB |
|  2.30 s | `ui_scroll_tick` | -2 dB |
|  2.30 s | `ui_scroll_tick` | -2 dB |
|  2.35 s | `ult_freeze_swell` | -1 dB |
|  2.35 s | `ui_scroll_tick` | -2 dB |
|  2.35 s | `ui_scroll_tick` | -2 dB |
|  2.40 s | `ui_scroll_tick` | -2 dB |
|  2.50 s | `st_slow` | -3 dB |
|  2.55 s | `cs_colour_drain` | -6 dB |
|  2.65 s | `st_shield_break` | -2 dB |
|  2.85 s | `st_shield_break` | -1 dB |
|  3.05 s | `st_shield_break` | +0 dB |
|  3.10 s | `cs_glass_tinkle` | -2 dB |
|  3.40 s | `boss_heavy_impact` | +0 dB |
|  3.40 s | `summon_primordial` | +1 dB |
|  3.40 s | `cs_shards_fly` | -1 dB |
|  3.50 s | `cs_void_swirl` | -5 dB |
|  4.00 s | `cs_void_swirl` | -7 dB |
|  4.00 s | `cs_void_drone` | -8 dB |
|  4.10 s | `cs_eyes_flare` | -3 dB |
|  4.30 s | `boss_telegraph_warn` | -9 dB |
|  5.00 s | `cs_eyes_flare` | -1 dB |
|  5.00 s | `cs_focus_rush` | -4 dB |
|  5.20 s | `ult_banner_whoosh` | -1 dB |
|  5.20 s | `atk_blade_swing` | -2 dB |
|  5.60 s | `hit_crit` | -2 dB |
|  5.60 s | `ult_abyss` | -4 dB |
|  5.60 s | `cs_cut_sizzle` | -2 dB |
|  5.90 s | `boss_heavy_impact` | -3 dB |
|  5.90 s | `cs_light_pour` | -1 dB |
|  6.40 s | `cs_dark_aura` | -4 dB |
|  6.40 s | `cs_debris_rise` | -5 dB |
|  6.50 s | `cs_gears_grind` | -14 dB |
|  7.45 s | `chain_finisher_hit` | -1 dB |
|  7.50 s | `cs_motes_swirl` | -8 dB |
|  8.00 s | `cs_dark_aura` | -10 dB |
|  8.60 s | `ui_open` | -2 dB |
|  8.60 s | `cs_dark_aura` | -7 dB |
|  8.80 s | `cs_motes_swirl` | -7 dB |
|  8.85 s | `ui_text_tick` | +2 dB |
|  8.95 s | `ui_text_tick` | +2 dB |
|  9.05 s | `ui_text_tick` | +2 dB |
|  9.15 s | `ui_text_tick` | +2 dB |
|  9.25 s | `ui_text_tick` | +2 dB |
|  9.35 s | `ui_text_tick` | +2 dB |
|  9.50 s | `bed_in` | +4 dB |
|  9.55 s | `chain_link_1` | -4 dB |
|  9.65 s | `chain_link_2` | -4 dB |
|  9.75 s | `chain_link_3` | -4 dB |
|  9.85 s | `chain_link_4` | -4 dB |
|  9.95 s | `chain_link_5` | -4 dB |

`bed_in` = the summon altar music fading back in from its loop start over 0.8 s, under the held name plate. The `cs_*` sounds are cutscene-only effects: 21 in all, one for every visual beat (rune circle, sparks, orb, pillar, storm, colour drain, ring waves, clock, gears, rewind, trembling, glass, shards, vortex, eye flare, speed lines, burning cut, light pouring out, aura, debris, void drone). "cut after" = stop the sound with a 0.08 s fade after that long, so it ends exactly when its visual does.

### 5.2 Skill signature layers

Every ultimate, pet skill, boss and raid move, Elite move and visible passive has one **signature layer** that plays on top of the shared sounds, so each skill is recognisable by ear. 55 sounds (`sig_*`, ElevenLabs), mapped skill by skill in `assets/audio/sfx/skill_sound_map.json`:

- **Ultimates (30 layers, 38 units with evolutions):** shared `ult_activate` + `ult_freeze_swell` + element ult + pantheon layer, then the unit's `sig_*` on the effect's main visual beat (`art/vfx-list.md` §1). Evolved forms reuse their base layer unless the map lists their own (Gilgamesh, King of Uruk adds `sig_walls_uruk`; Perseus, Gorgon-Slayer uses `sig_medusa_head`).
- **Pets (6):** `pet_cast` + element, then `sig_pet_*`. Priority 3.
- **Bosses and raids (11) and Elites (4):** the `sig_boss_*` layer replaces the generic slam or charge on that move; telegraph warnings stay. Boss moves priority 0, Elites 2.
- **Passives (4 new + 9 existing):** short layers (`sig_hammer_return`, `sig_labor_stack`, `sig_mother_spawn`, `sig_mirror_block`); the other visible passives map to existing sounds (revive, dodge, mark, stun, heal, slow).
- Like everything in battle, signature layers speed up at 2x and 3x and obey the sound manager's caps (§5).

Preview: `art/wip/audio/signature_preview.wav`, index in `signature_preview_index.txt`.

## 6. Mix levels and loudness

| Group | Level |
|---|---|
| Music | -18 LUFS integrated, true peak ≤ -1 dBTP (already applied to every file) |
| Signature effects | -16 dBFS RMS of the sounding part |
| Combat effects | -18 dBFS RMS |
| Reward effects | -20 dBFS RMS |
| UI effects | -24 dBFS RMS |
| Default sliders | Music 70 %, Effects 100 % |

Phone speakers are effectively mono: every loop was checked summed to mono (it keeps at least -2.3 dB of its level).

## 7. Haptics

Flutter `HapticFeedback` only, behind one global toggle, and off in battery saver. At most one haptic every 100 ms.

| Event | Call |
|---|---|
| Tab, slider snap | `selectionClick` |
| Ultimate tap | `lightImpact` (God and Primordial: `mediumImpact`) |
| Pantheon Chain link / finisher | `lightImpact` per link / `heavyImpact` |
| Boss telegraph | `vibrate` pattern equivalent of a warning (two light pulses) |
| Act clear, boss defeated | `mediumImpact` |
| Summon: Demigod / God / Primordial / shiny | `lightImpact` / `heavyImpact` / `heavyImpact` / one `selectionClick` |
| Level-up, evolution, Ascension | `mediumImpact` |
| Error, not enough currency | `lightImpact` |
| Routine hits, damage numbers | none |

At 2x and 3x, combat haptics are off except ultimates and boss telegraphs.

## 8. Settings

Settings → Sound (UI spec §6.14): **Music** slider, **Effects** slider, **Mute all**, **Haptics** on/off, **Let other apps' music play** (when on, our music stays silent and effects mix with the other app), **Mono audio**, **Summon cutscenes** (Always / New units only), **Reduce flashes**. Saved locally and in the cloud save.

## 9. Technical

- **Engine:** flutter_soloud (gapless Ogg loops, low latency, many voices) plus `audio_session` for audio focus. Do not use flame_audio or audioplayers (loop gaps, latency).
- **Loading:** initialise the engine during the splash. Preload all install-pack effects (2.3 MB) and stream music.
- **Formats:** music Ogg Vorbis stereo ~100 kbps; effects Ogg Vorbis mono. 44.1 kHz throughout.
- **Size:** base install 5.8 MB music + 2.3 MB effects = 8.1 MB.
- **Test first:** before building on it, measure tap-to-sound latency and a 30-minute 3x battle on a low-end Android phone.

## 10. Tools

| Tool | Does |
|---|---|
| `art/tools/audio/finalize.py` | Music: trims, finds bar-aligned loop points, normalises to -18 LUFS, encodes Ogg, writes the JSON sidecar and a seam-test WAV |
| `art/tools/audio/sfx_synth.py` | Synthesises the 54 retro effects |
| `art/tools/audio/gen_sfx_11.sh` | Generates the ElevenLabs effects from `art/prompts/sfx/sfx_11.py` (skips existing files) |
| `art/tools/audio/finalize_sfx.py` | Effects: mono, trim, level by class, pitch variants, Ogg, `sfx_manifest.json` |
| `art/tools/audio/main_theme_sample.py` | The code-composed sample from the sourcing decision (not used in the game) |

Review files: `art/wip/audio/sfx_preview.wav` (every effect, with `sfx_preview_index.txt`) and `art/wip/audio/*_seam_test.wav` (loop joins).

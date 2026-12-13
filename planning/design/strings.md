# Pantheon Legends: Copy and Strings

**Status:** **Approved v1.1** (handoff dry-run fixes (2026-12-13); v1.1 keeps every v1.0 decision) · 2026-12-12
**Implements:** `GDD.md` v2.5, `design/ftue.md` v1.1, `design/ui-spec.md` v2.0, `design/combat-balance.md` v1.1, `design/economy.md` v1.1, mockups `screens/01–26`.
**Used by:** C3 (content JSON carries the keys below), C1 (localization setup), D3 (store text reuses the glossary).

Every word the player sees is here. The dev machine copies these into the English localization file; nothing is typed into code by hand. Numbers in skills come from the data files (C3), never from this doc.

---

## 1. Rules

### 1.1 Format
- **File:** one Flutter ARB file, `lib/l10n/app_en.arb` (C1 sets the folder). Keys below become ARB keys; dots are written as underscores in ARB (`home.summon` → `home_summon`).
- **Placeholders** use ICU syntax: `{count}`, `{name}`. Plurals: `{count, plural, =1{1 pet} other{{count} pets}}`.
- **Numbers** are formatted by code (UI spec §5.12: 12.4K, 1.2M, 1,940) and passed in as strings. Never hard-code a formatted number into a string.
- **Durations** are formatted by code: `2h 10m`, `12d 04h`, `38d 6h`, `71:58`.
- **Content text** (unit names, lore, skills, enemies, places) lives in the content JSON (C3) under the keys in §6–§10, also exported to the ARB so it can be translated.

### 1.2 Case
- Strings are stored in **sentence case** ("Equip best"). The look of each component decides display case: labels, plaques, tabs and buttons are drawn **uppercase** by style (UI spec §2.3); body text, descriptions and chat stay as written.
- Proper names keep their spelling, accents and diacritics: Ginnungagap, Apsû, Brávellir, Vígríðr, Mušḫuššu, Mjölnir, Ta-Seti. The two pixel fonts include these glyphs (checked: Pixelify Sans and Silkscreen cover Latin Extended-A).

### 1.3 Voice
- **Plain and short.** Buttons are verbs ("Claim", "Level up"); one line explains a feature.
- **Warm, a little mythic, never archaic.** "The gods are gone. Summon new champions!" — not "Thou must summon".
- **Pythia** (the guide) speaks in short, friendly sentences. She can be a bit cryptic, never confusing.
- **Never** pressure or shame: no "Don't miss out!", "Only fools wait", fake scarcity, or guilt about spending. Countdowns state facts ("Ends in 12d 04h").
- **Never** say "free" about something that costs an ad; say "Watch an ad".
- **Forbidden claims** (GDD §10, §14): "no pay-to-win", "you can't buy power", "you can't buy summons", "every summon is free", "summons are earned through play" (Offerings are sold since 2026-12-13). Allowed: "Every unit can be earned through play."
- Myth content is **written fresh** for this game. Don't paste lines from modern translations, films or other games.

### 1.4 Length limits (UI grid units; one Pixelify character ≈ 7 units at 12 px)

| Component | Max characters |
|---|---|
| Nav plaque (Modes, Squad…) | 8 |
| Tab | 14 |
| Button, small (≤ 120 wide) | 10 |
| Button, large | 18 |
| Unit name on a card | 16 (longer names get a short form, §6.2) |
| Toast | 60 |
| Hint bubble (Pythia) | 90, max 2 lines |
| Skill description | 140 |
| Lore | 260 |
| Push notification title / body | 30 / 90 |

A translator may exceed these only if the layout test (C7) still passes.

---

## 2. Glossary (keep these words fixed everywhere)

| Term | Meaning | Don't say |
|---|---|---|
| **Summoner** | The player | Hero, master, user |
| **Squad** | The 4 fielded units | Team, party, deck |
| **Unit** | Any collectible character | Card, character, hero (Hero is a tier) |
| **Mortal · Hero · Demigod · God · Primordial** | The 5 tiers (T1–T5) | Common/Rare/SSR |
| **Striker · Mystic · Guardian · Support** | Roles | DPS, tank, healer |
| **Flame · Tide · Storm · Divine · Abyss** | Elements | Fire, water… |
| **Offerings** | Summon currency | Gems, crystals |
| **Gold · Ore · XP Scrolls · Divine Essence** | Basic resources | — |
| **Ichor** | Premium currency (paid) | Gems, diamonds |
| **Myth Sigils · Myth Relics · Legend Crests · Eternal Dust · Divine Cores · Event Relics** | Materials | — |
| **Fate Threads** | Blessing rolls | — |
| **Beast Spirit** | Pet leveling | — |
| **Raid Tickets** | Raid entries | Keys |
| **Event Points** | Event currency | — |
| **Ascension / Ascend** | Stars from copies (★) | Star up, limit break |
| **Evolution / Evolve** | Moving a line up a tier | Awaken |
| **Blessing** | The unit trait slot | Trait, rune |
| **Attunement** | Blessing tag matches role | — |
| **Shiny** | Recoloured, sparkling +20% variant | Alt, variant |
| **Shiny Transfer** | Moving shininess between copies | — |
| **Story · Infinite · Legend Stages · Raids · Events** | Modes | Campaign, tower |
| **Act · Wave** | Story stage and its waves | Level, stage (Stage = Legend Stage) |
| **Recommended Power (RP)** | Stage difficulty in Power | — |
| **Power** | Unit or squad score | CP, BR |
| **Helper** | A friend's borrowed unit | Mercenary |
| **Support unit** | The unit you lend | — |
| **Pilgrimage Pass** | The season pass | Battle pass |
| **Newcomer's Offer** | The day-1 offer | Starter pack |
| **Standard Temple · Featured Shrine · Altar of Creation** | Summon screens | Banner, gacha |
| **Pantheon Chain** | Chained manual ultimates | Combo |
| **Pythia** | The guide | Oracle (lowercase "the Oracle" is fine in her lines) |

---

## 3. Common strings

| Key | Text |
|---|---|
| common.ok | OK |
| common.cancel | Cancel |
| common.close | Close |
| common.back | Back |
| common.confirm | Confirm |
| common.claim | Claim |
| common.claim_all | Claim all |
| common.claimed | Claimed |
| common.go | Go |
| common.later | Later |
| common.retry | Retry |
| common.done | Done |
| common.next | Next |
| common.skip | Skip |
| common.locked | Locked |
| common.new | New |
| common.max | Max |
| common.hold_to_confirm | Hold to confirm |
| common.watch_ad | Watch ad |
| common.lv | Lv {level} |
| common.power | Power |
| common.free | Free |
| common.ends_in | Ends in {time} |
| common.resets_in | Resets in {time} |
| common.unlocks_at | Unlocks at {condition} |
| common.not_enough | Not enough {item} |
| common.where_to_get | Where to get |
| common.never_sold | {item} are never sold |
| common.copy | Copy |
| common.copied | Copied |
| common.loading | Loading… |

**Server errors** (`err.*`, C1 §12; any unknown code shows `err.unknown`)

| Key | Text |
|---|---|
| err.unknown | Something went wrong. Try again. |
| err.offline | You're offline. Connect to do this. |
| err.rate_limited | Too fast! Wait a moment. |
| err.not_enough | Not enough {item}. |
| err.locked | That's not unlocked yet. |
| err.daily_cap | Daily cap reached. It resets at 00:00 UTC. |
| err.sync_rejected | Some offline actions couldn't be confirmed. Check your mail. |
| err.purchase_failed | The purchase didn't go through. You weren't charged. |
| err.purchase_pending | Your purchase is being confirmed. It'll arrive shortly. |
| err.update_required | Update the game to keep playing. |
| err.maintenance | The gods are resting. Back soon. |
| err.account_banned | This account is suspended. Contact support. |

### 3.1 States (UI spec §7)

| Key | Text |
|---|---|
| state.offline | You're offline. This needs a connection. |
| state.server_error | Something went wrong. Try again. |
| state.error_code | Code {code} |
| state.ad_unavailable | No ad right now |
| state.revive_free | No ad right now. This revive is on us. |
| state.purchase_failed.title | Purchase failed |
| state.purchase_failed.body | {reason} |
| state.purchase_failed.not_charged | Nothing was charged. |
| state.purchase_pending | Waiting for Google Play… |
| state.locked_toast | Unlocks at {condition} |
| state.offerings_cap | Daily Offerings cap reached, resets in {time} |
| state.offerings_today | Offerings today: {earned} / {cap}, resets in {time} |
| state.pet_storage_full | Pet storage full: extra eggs sent to Mail |
| state.gear_storage_full | Gear storage full: extra gear sent to Mail |
| empty.pets | No pets yet. Eggs drop in Amduat. |
| empty.friends | Add friends with a code or from Recommended. |
| empty.mail | No mail. |
| empty.dms | No messages yet. |
| empty.gear | No gear yet. Gear drops in Raids. |
| empty.quests_done | All done for today. New quests in {time}. |
| empty.search | Nothing matches. Try other filters. |

### 3.2 Unlock conditions (used in `state.locked_toast` and lock tooltips; `unlock_cond.*` so they don't mix with the skill-text `cond.*` phrases in §6.7)

| Key | Text |
|---|---|
| unlock_cond.level | Reach Lv {n} |
| unlock_cond.act | Clear {place} Act {act} |
| unlock_cond.chapter | Clear {place} |
| unlock_cond.reach_chapter | Reach {place} |
| unlock_cond.account_age | Play for {days} days |
| unlock_cond.link_google | Link your Google account |
| state.locked_level | Unlocks at Lv {n} |

**Summoner level** (GDD §7.2)

| Key | Text |
|---|---|
| level.label | Lv {n} |
| level.name | Summoner level |
| level.up.title | Level up! |
| level.up.body | Summoner level {n}. +{gold} Gold |
| level.up.unlock | New: {system} |
| level.xp | {xp} / {next} XP |
| level.max | Max level |
| level.offline_xp | +{xp} Summoner XP while you were away |
| level.frame_reward | New profile frame: {frame} |

---

## 4. Screens

Keys follow the mockup numbers in `screens/README.md`.

### 4.1 Home HUD (01)

| Key | Text |
|---|---|
| home.player.lv | Lv {level} |
| home.offer_ribbon | New offer {time} |
| home.wave_place | {place} · Act {act} |
| home.wave | Wave {wave}/{total} |
| home.wave_infinite | {place} Infinite · Wave {wave} |
| home.raid_timer | {time} left |
| home.nav.modes | Modes |
| home.nav.squad | Squad |
| home.nav.bag | Bag |
| home.nav.social | Social |
| home.nav.summon | Summon |
| home.ctl.pause | Pause |
| home.ctl.speed | {speed}x |
| home.ctl.auto | Auto |
| home.pet.none | No pet |
| home.helper | Helper |
| home.chest_timer | {time} |
| home.tap_ult | Tap! |
| home.boss_hp | {boss} |
| home.chain | Chain x{n} · +{pct}% |
| home.chain_prompt | Tap another! |
| home.paused | Paused |
| home.speed_locked | 3x comes with the Pilgrimage Pass |
| home.auto_next | Auto-Next |
| home.auto_repeat | Auto-Repeat |
| home.auto_rule | Auto-Next goes first when both are on |
| home.clip_mode | Clip mode |
| home.coin.events | Events |
| home.coin.mail | Mail |
| home.coin.pass | Pass |
| home.coin.quests | Quests |
| home.coin.shop | Shop |

### 4.2 Tutorial (02) — Pythia's lines (FTUE T0–T8)

| Key | Text |
|---|---|
| ftue.age.title | What year were you born? |
| ftue.coldopen.tap_ult | Tap a god to unleash their power! |
| ftue.coldopen.flood | Tiamat rises… |
| ftue.summon.open | The gods are gone. Summon new champions! |
| ftue.summon.x10 | Ten at once. Let's see who answers. |
| ftue.summon.result | A Demigod! The myths still remember you. |
| ftue.squad.equip_best | Let the Oracle choose your best four. |
| ftue.squad.rows | Tough fighters in front, damage and healers behind. |
| ftue.battle.start | Othrys first. The Titans hold the mountain. |
| ftue.battle.tap_ult | Full Energy! Tap the glowing medallion. |
| ftue.battle.speed | Speed things up! |
| ftue.clear.first | First clears pay the most. Claim it! |
| ftue.level.up | Stronger champions climb higher. |
| ftue.auto.next | Auto-Next is on. Your squad will keep climbing. |
| ftue.medusa.wipe | Medusa turns the front row to stone. Put your toughest in front. |
| ftue.speed.badge | 0.3x |
| ftue.pythia.name | Pythia |

### 4.3 Summon (03, 04)

| Key | Text |
|---|---|
| summon.title | Summon |
| summon.banner.standard | Standard Temple |
| summon.banner.featured | Featured Shrine |
| summon.banner.altar | Altar of Creation |
| summon.featured.unit | Featured: {unit} |
| summon.pity | God guaranteed within {left} summons |
| summon.pity_note | Shared by the Temple and the Shrine. Resets on any God. |
| summon.odds_line | Mortal {t1}% · Hero {t2}% · Demigod {t3}% · God {t4}% · Primordial {t5}% |
| summon.odds_button | Odds |
| summon.odds.title | Summon odds |
| summon.odds.with_pity | God rate including pity: {rate}% |
| summon.odds.shiny | Shiny chance on every summon: {rate}% |
| summon.odds.primordial_note | A Primordial joins the pool after you beat it as a Story boss. |
| summon.odds.featured_note | When you get a God here, it has a 50% chance to be {unit}. |
| summon.x1 | x1 |
| summon.x10 | x10 |
| summon.x100 | x100 |
| summon.auto | Auto |
| summon.cost | {cost} |
| summon.auto.title | Auto-summon |
| summon.auto.stop_on | Stop when I get… |
| summon.auto.stop_god | Any God |
| summon.auto.stop_primordial | A Primordial |
| summon.auto.stop_shiny | A shiny |
| summon.auto.stop_unit | A specific unit |
| summon.auto.stop_offerings | When Offerings drop below {amount} |
| summon.auto.start | Start |
| summon.auto.running | Summoning… {done} so far |
| summon.auto.stop | Stop |
| summon.results.title | Results |
| summon.results.tag_new | New |
| summon.results.tag_feed | → ★ |
| summon.results.tag_essence | +{n} {icon:essence} |
| summon.results.summary | {new} new · {fed} fed to Ascension · {released} released for {essence} Essence |
| summon.results.again | Again x{n} |
| summon.reveal.god | A God answers! |
| summon.reveal.primordial | A Primordial stirs! |
| summon.reveal.shiny | Shiny! |
| altar.title | Altar of Creation |
| altar.body | Craft any unit you've seen, using Divine Essence. Shinies can't be crafted. |
| altar.cost | {cost} Essence |
| altar.craft | Craft |

### 4.4 Squad (05)

| Key | Text |
|---|---|
| squad.title | Squad |
| squad.preset | {n} |
| squad.power | Squad Power |
| squad.equip_best | Equip best |
| squad.slot.back_l | Back L |
| squad.slot.back_r | Back R |
| squad.slot.front_l | Front L |
| squad.slot.front_r | Front R |
| squad.slot.empty | Empty |
| squad.pet | Pet |
| squad.helper | Helper |
| squad.synergy.title | Synergies |
| squad.synergy.pantheon | {myth} ×{n} · {name} +{pct}% |
| squad.synergy.balanced | Balanced Court +{pct}% |
| squad.filter.search | Search |
| squad.filter.role | Role |
| squad.filter.myth | Myth |
| squad.filter.sort | Sort |
| squad.sort.power | Power |
| squad.sort.level | Level |
| squad.sort.tier | Tier |
| squad.sort.new | Newest |
| squad.in_squad | In squad |
| squad.swap_in | Swap in |
| squad.upgrade | Upgrade |
| squad.details | Details › |
| squad.power_preview | {from} → {to} |

### 4.5 Unit detail (06)

| Key | Text |
|---|---|
| unit.form.normal | Normal |
| unit.form.shiny | Shiny |
| unit.form.skins | Skins |
| unit.stats.hp | HP |
| unit.stats.atk | ATK |
| unit.stats.def | DEF |
| unit.stats.spd | SPD |
| unit.stats.crit | CRIT% |
| unit.stats.crit_dmg | CRIT DMG |
| unit.stats.energy | Energy gain |
| unit.stats.heal | Healing |
| unit.level_up | Level up |
| unit.level_up_x10 | x10 |
| unit.level_max | Max |
| unit.level_cost | {xp} XP Scrolls · {gold} Gold |
| unit.add_to_squad | Add to squad |
| unit.ascend | Ascend |
| unit.ascend.copies | {have}/{need} copies |
| unit.ascend.ready | Copies ready |
| unit.evolve | Evolve |
| unit.evolve.into | Evolves into {unit} |
| unit.evolve.no_line | Gods and Primordials don't evolve |
| unit.evolve.need | Needs {materials} |
| unit.skill.ultimate | Ultimate |
| unit.skill.passive | Passive |
| unit.skill.passive2 | Evolved passive |
| unit.skill.basic | Basic |
| unit.skill.enhance | Enhance |
| unit.skill.level | Skill Lv {n} |
| unit.gear.head | Head |
| unit.gear.body | Body |
| unit.gear.arm | Arm |
| unit.gear.empty | Drops in Raids |
| unit.gear.set_bonus | {set} ({n}/3): {bonus} |
| unit.blessing | Blessing |
| unit.blessing.none | No Blessing yet |
| unit.lore | Lore |
| unit.lock | Lock |
| unit.locked | Locked |
| unit.shiny_transfer | Shiny Transfer |
| unit.tier.t1 | Mortal |
| unit.tier.t2 | Hero |
| unit.tier.t3 | Demigod |
| unit.tier.t4 | God |
| unit.tier.t5 | Primordial |

### 4.6 Ascension, Evolution, Shiny Transfer, release (confirmations)

| Key | Text |
|---|---|
| ascend.title | Ascend {unit} |
| ascend.body | Use {n} copies to reach {stars}★. The copies are used up. |
| ascend.warn_blessing | One copy has a {rarity} Blessing. It will be lost. |
| ascend.warn_shiny | One copy is shiny. Shinies are never used up automatically. Pick another copy. |
| evolve.title | Evolve {unit} |
| evolve.body | {unit} becomes {next}. Level, stars, gear, Blessing and skill levels carry over. |
| shiny_transfer.title | Shiny Transfer |
| shiny_transfer.body | Move the shine from this copy onto your {unit}. This copy is destroyed. Your {unit} keeps its levels, stars, gear, skills and Blessing. |
| shiny_transfer.cost | Costs {gold} Gold and {materials} |
| shiny_transfer.locked_pass | Pass shinies can't be transferred. |
| release.title | Release units |
| release.body | {count, plural, =1{Release 1 unit} other{Release {count} units}} for {essence} Divine Essence? |
| release.never | Gods, Primordials, shinies and locked units are never released. |
| auto_release.title | Auto-release |
| auto_release.off | Off |
| auto_release.essence | Release to Essence |
| auto_release.feed | Feed to Ascension |
| auto_release.tier_row | {tier} extras |
| auto_release.include_shiny | Include shinies |
| auto_release.include_shiny_confirm | Shiny copies will be released too. They can also power Shiny Transfer. Continue? |
| auto_release.always_kept | Primordials, first copies, locked units and paid items are always kept. |
| summon.reveal.stamp_fed | Fed to Ascension |
| summon.reveal.stamp_fed_sub | {unit} ★ up |
| summon.reveal.stamp_released | Released |
| summon.reveal.stamp_released_sub | +{n} Essence |
| summon.results.title_x100 | Summon x100 |
| summon.results.legend_ascension | Ascension |
| summon.results.legend_essence | Essence |
| reroll_warn.blessing | This replaces {blessing} ({rarity}). |

### 4.7 Blessings

| Key | Text |
|---|---|
| blessing.title | Blessing |
| blessing.roll | Roll |
| blessing.roll_cost | 1 Fate Thread |
| blessing.focused | Focused roll |
| blessing.focused_cost | 3 Fate Threads |
| blessing.focused_pick | Pick a role tag |
| blessing.odds | Odds |
| blessing.lock | Lock Blessing |
| blessing.attuned | Attuned +{pct}% |
| blessing.no_pity | Each roll replaces the current Blessing. No pity. |
| blessing.rarity.common | Common |
| blessing.rarity.rare | Rare |
| blessing.rarity.epic | Epic |
| blessing.rarity.legendary | Legendary |
| blessing.rarity.mythic | Mythic |
| blessing.tag.striker | Striker |
| blessing.tag.mystic | Mystic |
| blessing.tag.guardian | Guardian |
| blessing.tag.support | Support |
| blessing.tag.tempo | Tempo |

### 4.8 Modes (07) and helper picker (24)

| Key | Text |
|---|---|
| modes.tab.story | Story |
| modes.tab.infinite | Infinite |
| modes.tab.legends | Legends |
| modes.tab.raids | Raids |
| modes.tab.events | Events |
| modes.chapter | Chapter {n} |
| modes.myth_part | {myth} {part} |
| modes.act_row | Act {n} · {name} |
| modes.boss | Boss |
| modes.next | Next |
| modes.cleared | Cleared |
| modes.waves | {n} waves |
| modes.elites_from | Elites from wave {n} |
| modes.boss_on | Boss on wave {n} |
| modes.preview | Wave 1 preview |
| modes.rp | Recommended {rp} |
| modes.your_power | You {power} |
| modes.strong_here | Strong here |
| modes.enemies | Enemies |
| modes.rewards | Rewards |
| modes.first_clear | First clear |
| modes.each_replay | Each replay |
| modes.fight | Fight |
| modes.legends_tab | Legends · {place} |
| modes.infinite_name | {place} Infinite |
| modes.infinite_best | Best wave {n} |
| modes.infinite_milestone | Wave {n} milestone |
| modes.raid_name | Raid {roman} · {name} |
| modes.raid_tickets | Raid Tickets {have}/{cap} |
| modes.raid_tiers | Bronze · Silver · Gold · Divine |
| helper.title | Pick a helper |
| helper.tab.friends | Friends |
| helper.tab.recommended | Recommended |
| helper.used_today | Used today |
| helper.rules | Helpers fight as a fifth ally · they don't count for synergies · not allowed in Infinite · each friend once a day |
| helper.fp | +{n} Friendship Points for you and the owner |
| helper.none | No helper |

### 4.9 Results, revive, offline, login (10–13)

| Key | Text |
|---|---|
| result.victory | Victory! |
| result.time | {waves} waves · {time} |
| result.level_up | Lv {from} → {to} |
| result.back_to_map | Back to map |
| result.repeat | Repeat |
| result.next_act | Next act |
| result.toast_auto | Act {n} cleared · +{offerings} Offerings |
| result.defeat | Your squad fell |
| result.boss_left | {boss} has {pct}% HP left |
| result.revive | Revive |
| result.revive_sub | Squad back at 50% HP · 1 per act |
| result.get_stronger | Get stronger |
| result.retreat | Retreat |
| result.raid.title | Raid over |
| result.raid.damage | Damage {damage} |
| result.raid.tier | {tier} tier reached |
| offline.title | Welcome back! |
| offline.away | Away {time} · cap {cap} |
| offline.claim | Claim |
| offline.claim_2x | Claim 2x |
| offline.no_offerings_yet | Offerings join offline rewards after you clear Othrys. |
| login.title | Daily login |
| login.day | Day {n} |
| login.today | Today |
| login.note | Miss a day and the loop just waits for you. |

### 4.10 Quests, mail, pass, event (14–17)

| Key | Text |
|---|---|
| quests.title | Quests |
| quests.tab.daily | Daily |
| quests.tab.weekly | Weekly |
| quests.tab.achievements | Achievements |
| quests.bonus | All {n} done |
| quests.go | Go |
| quests.reset | Resets in {time} |
| mail.title | Mail |
| mail.unread | {count} unread |
| mail.delete_read | Delete read |
| mail.expires | Expires in {time} |
| mail.from | From {sender} |
| pass.title | Pilgrimage Pass |
| pass.season | Season {n} |
| pass.tier | Tier |
| pass.xp | {xp}/{need} pass XP |
| pass.track.free | Free |
| pass.track.paid | Pilgrim |
| pass.final | Tier 50 |
| pass.season_unit | Season unit |
| pass.shiny_unit | Shiny season unit |
| pass.perks.title | Pilgrim track |
| pass.perk.speed | 3x battle speed all season |
| pass.perk.shiny | Shiny season unit at tier 50 |
| pass.perk.skin | Exclusive skin, frame and effects |
| pass.perk.ichor | Ichor on the way |
| pass.unlock | Unlock {price} |
| event.ends | Ends in {time} |
| event.tab.story | Story |
| event.tab.milestones | Milestones |
| event.tab.shop | Shop |
| event.points | {n} points |
| event.earnable | Earnable free |
| event.evolves | Evolves into {unit} with Event Relics |
| event.echo | Echo: this event returns later, so nothing is lost for good. |
| event.play | Play event |

**Quest templates** (C3 fills the numbers):

| Key | Text |
|---|---|
| quest.clear_acts | Clear {n} Story acts |
| quest.infinite_wave | Reach wave {n} in any Infinite |
| quest.raid | Do {n} Raid |
| quest.summon | Summon {n} times |
| quest.level_unit | Level up a unit {n} times |
| quest.ultimates | Cast {n} ultimates by hand |
| quest.legend | Clear {n} Legend Stage |
| quest.offline | Claim offline rewards |
| quest.friend_fp | Send Friendship Points {n} times |
| quest.ascend | Ascend a unit |

**Achievements** (`achievement.{id}.name`; tiers and rewards in `data/rewards.json`)

| Key | Text |
|---|---|
| achievement.first_steps.name | First Steps: clear {n} Story acts |
| achievement.summoner.name | Summoner: summon {n} times |
| achievement.god_seeker.name | God Seeker: pull {n} Gods |
| achievement.titan_slayer.name | Titan Slayer: defeat {n} chapter bosses |
| achievement.endless.name | Endless: reach wave {n} in Infinite |
| achievement.raider.name | Raider: reach {tier} in a Raid |
| achievement.evolver.name | Evolver: evolve {n} units |
| achievement.ascendant.name | Ascendant: raise {n} units to 5★ |
| achievement.chain_master.name | Chain Master: land a 4-link Pantheon Chain {n} times |
| achievement.beast_keeper.name | Beast Keeper: hatch {n} pets |
| achievement.blessed.name | Blessed: roll a {rarity} Blessing |
| achievement.friend_of_gods.name | Friend of the Gods: send Friendship Points {n} times |

### 4.11 Shop and offer (08)

| Key | Text |
|---|---|
| shop.title | Shop |
| shop.tab.offers | Offers |
| shop.tab.ichor | Ichor |
| shop.tab.cosmetics | Cosmetics |
| shop.tab.pass | Pass |
| shop.newcomer.title | Newcomer's Offer |
| shop.newcomer.once | Once per account |
| shop.buy | Buy {price} |
| shop.owned | Owned |
| shop.ad_free.title | Ad-Free Pass |
| shop.ad_free.body | Ad rewards are claimed for you, except the 2x Offerings boost. |
| shop.supporter.title | Supporter Pack |
| shop.restore | Restore purchases |
| shop.firewall_note | Every unit can be earned through play. Summon rates are shown on the Summon screen. |
| shop.tab.offerings | Offerings |
| shop.offerings.pack | {n} Offerings · {summons} summons |
| shop.offerings.bonus | +{pct}% bonus |
| shop.offerings.note | Summon rates are shown on the Summon screen · bought Offerings don't count toward the daily farming cap |

| shop.newcomer.price | {price} |
| shop.newcomer.god | A God of your choice |
| shop.newcomer.god_sub | Pick 1 of 8. Already own it? It counts as a copy for Ascension. |
| shop.newcomer.xp | {n} XP Scrolls |
| shop.newcomer.gold | {n} Gold |
| shop.newcomer.ore | {n} Ore |
| shop.newcomer.speed | 3x battle speed for 3 days |
| shop.newcomer.frame | Laurel of the Summoner frame |
| shop.newcomer.ends | Ends in {time} · never returns |
| shop.newcomer.pick_title | Choose your God |
| shop.newcomer.pick_confirm | Take {unit} |

Contents and price: GDD §10 ($1.99; God of choice, 500 XP Scrolls, 300,000 Gold, 3,000 Ore, 3 days of 3x speed, frame).

### 4.12 Social, chat (18, 19)

| Key | Text |
|---|---|
| social.title | Social |
| social.tab.friends | Friends |
| social.tab.requests | Requests |
| social.tab.recommended | Recommended |
| social.tab.support | Support unit |
| social.tab.shop | Friendship shop |
| social.code | Your friend code |
| social.invite | Invite |
| social.invite_note | You both get {reward} when they clear Othrys. |
| social.friends_count | Friends {n}/{cap} |
| social.fp | Friendship Points |
| social.lent_today | Helpers lent today |
| social.your_support | Your Support unit |
| social.online | Online |
| social.last_seen | {time} ago |
| social.add | Add |
| social.accept | Accept |
| social.decline | Decline |
| social.remove | Remove friend |
| social.remove_confirm | Remove {name} from friends? |
| social.dm | Message |
| social.guest_block | Link your Google account to use friends and chat. |
| chat.title | Chat |
| chat.tab.world | World |
| chat.tab.dms | DMs |
| chat.channel | English |
| chat.placeholder | Say something… |
| chat.send | Send |
| chat.rate_limit | One message every 5 seconds. Be kind. |
| chat.report | Report |
| chat.block | Block |
| chat.mute | Mute |
| chat.reported | Thanks. A moderator will look at it. |
| chat.blocked | You won't see {name}'s messages. |
| chat.off_under13 | Chat is off for this account. |
| chat.filtered | *** |
| chat.post_locked | World chat posting opens at Lv 7. |

### 4.13 Age, settings, profile, unlock, pets, inventory (20–26)

| Key | Text |
|---|---|
| summon.cut.god | GOD |
| summon.cut.primordial | PRIMORDIAL |
| summon.cut.shiny | SHINY |
| summon.cut.tap | Tap to continue |
| summon.reveal.counter | {n} / {total} |
| summon.reveal.tap | Tap for next |
| summon.reveal.skip | Skip |
| summon.reveal.skip_locked | Skip · Pass |
| summon.reveal.skip_locked_hint | Summon Skip comes with the Pilgrimage Pass |
| settings.summon_skip | Summon Skip |
| settings.summon_skip.desc | Go straight to the results. Only the rarest cutscene plays. |
| pass.perk.summon_skip | Summon Skip: straight to your results |
| settings.summon_cutscenes | Summon cutscenes |
| settings.summon_cutscenes.always | Always |
| settings.summon_cutscenes.new | New units only |
| boot.tip | Tip: {tip} |
| boot.checking | Checking for updates… |
| boot.loading | Loading… |
| boot.signing_in | Signing in… |
| boot.ready | Ready |
| boot.tap_start | Tap to start |
| boot.notices | Notices |
| boot.account | Account |
| boot.repair | Repair |
| boot.repair.confirm | Repair game files? The game re-checks its data and restarts. Your progress is safe. |
| boot.repair.go | Repair |
| boot.offline | Offline |
| boot.version | v{version} · ID {player_id} |
| update.required.title | Update required |
| update.required.body | A new version of Pantheon Legends is out. Update to keep playing. Your progress is saved. |
| update.required.versions | Your version {current} · Needed {required} |
| update.available.title | Update available |
| update.available.body | A new version is ready with fixes and new content. |
| update.available.versions | Your version {current} · New {latest} |
| update.later | Later |
| update.go | Update |
| update.ready_toast | Update downloaded. Restart to finish. |
| update.restart | Restart |
| age.title | What year were you born? |
| age.body | We use it to set up chat and ads for your age. It is not shared. |
| age.placeholder | Select year |
| age.continue | Continue |
| age.continue_hint | Continue unlocks once a year is picked |
| settings.title | Settings |
| settings.sec.sound | Sound |
| settings.sec.display | Display |
| settings.sec.notifications | Notifications |
| settings.sec.account | Account |
| settings.sec.privacy | Privacy |
| settings.sec.chat | Chat |
| settings.sec.support | Support |
| settings.sec.delete | Delete account |
| settings.music | Music |
| settings.effects | Sound effects |
| settings.large_text | Large text |
| settings.large_text.sub | Bigger text in menus and battle |
| settings.reduce_flashing | Reduce flashing |
| settings.reduce_flashing.sub | Softer ultimate flash and screen shake |
| settings.damage_numbers | Damage numbers |
| settings.damage_numbers.sub | Show the numbers over enemies |
| settings.opt.on | On |
| settings.opt.crits | Crits only |
| settings.opt.off | Off |
| settings.cutins | Ultimate cut-ins |
| settings.cutins.sub | The frieze banner when an ultimate is cast |
| settings.opt.all | All |
| settings.opt.first_wave | First per wave |
| settings.left_handed | Left-handed controls |
| settings.left_handed.sub | Swap the left and right button columns |
| settings.battery | Battery saver |
| settings.battery.sub | 30 fps and fewer effects |
| settings.clip_guide | Clip-mode guide |
| settings.clip_guide.sub | Show the 9:16 frame in clip mode |
| settings.tips | Show tips |
| settings.tips.sub | Pythia's hints for new features |
| settings.notif.offline | Offline chest full |
| settings.notif.events | Events and Raids |
| settings.notif.social | Friends and messages |
| settings.notif.daily | Daily reminder |
| settings.notif.quiet | Quiet hours 22:00–08:00. At most 3 a day. |
| settings.player_id | Player ID |
| settings.link_google | Link Google Play Games |
| settings.linked | Linked |
| settings.purchases | Purchase history |
| settings.restore | Restore purchases |
| settings.privacy_policy | Privacy policy |
| settings.terms | Terms of service |
| settings.ad_consent | Ad choices |
| settings.data_request | Request my data |
| settings.chat_toggle | Chat |
| settings.blocked | Blocked players |
| settings.contact | Contact support |
| settings.faq | FAQ |
| settings.version | Pantheon Legends {version} · player ID {id} |
| delete.title | Delete account |
| delete.body | This deletes your progress, units and purchases on every device. It can't be undone. |
| delete.type | Type DELETE to confirm |
| delete.button | Delete forever |
| profile.title | Profile |
| profile.rename | Rename |
| profile.player_id | Player ID |
| profile.story | Story |
| profile.collection | Collection |
| profile.collection_value | {n} / {total} units |
| profile.support | Support unit |
| profile.best_infinite | Best Infinite |
| profile.title_badge | Title |
| profile.guest | Guest account |
| profile.guest_sub | Link Google Play Games so your progress is never lost |
| profile.link | Link account |
| profile.settings | Settings |
| unlock.title | New feature! |
| unlock.show_me | Show me |
| pets.count | {n} / {cap} pets |
| pets.hatch | Hatch · {egg} x{n} |
| pets.sell_salvage | Sell / Salvage |
| pets.egg_odds | Egg odds |
| pets.active | Active · every {s} s |
| pets.passive | Passive |
| pets.equip | Equip |
| pets.level_up | Level up |
| pets.level_cost | {n} Beast Spirit |
| pets.sell_for | Sell for {gold} Gold |
| pets.salvage_for | Salvage for {spirit} Beast Spirit |
| pets.bulk_rule | Shinies and locked pets are never included. |
| inventory.group.sigils | Myth Sigils |
| inventory.group.crests | Legend Crests · Dust · Cores |
| inventory.group.leveling | Leveling |
| inventory.group.tickets | Tickets and threads |
| inventory.you_have | You have {n} |
| summon.banner.locked | Unlocks at Lv {n} |
| inventory.search | Search items… |
| inventory.sort | Sort: {by} |
| inventory.sort.rarity | Rarity |
| inventory.sort.amount | Amount |
| inventory.sort.name | Name |
| inventory.sort.recent | Recently gained |
| inventory.hide_empty | Hide empty |
| inventory.chip.all | All |
| inventory.chip.upgrade | Upgrade |
| inventory.chip.evolution | Evolution |
| inventory.chip.sigils | Sigils |
| inventory.chip.tickets | Tickets |
| inventory.chip.event | Event |
| inventory.empty_search | Nothing matches "{query}" |
| pets.search | Search pets… |
| pets.sort | Sort: {by} |
| pets.sort.rarest | Rarest |
| pets.sort.level | Level |
| pets.sort.newest | Newest |
| pets.sort.name | Name |
| pets.tier | Tier: {tier} |
| pets.tier.all | All |
| pets.chip.all | All |

### 4.14 Unlock cards (one per system, FTUE §4 order)

| Key | Name | Line |
|---|---|---|
| unlock.leveling | Leveling | Spend XP Scrolls and Gold to make units stronger. |
| unlock.quests | Daily quests | Five small goals a day. Finish all five for a bonus. |
| unlock.shop | Shop and Pass | Cosmetics, the Pilgrimage Pass and your Newcomer's Offer. |
| unlock.social | Friends | Add friends, borrow their units as helpers, and chat. |
| unlock.ascension | Ascension | Feed copies of a unit to it to raise its stars. Each star adds stats, up to 5. |
| unlock.altar | Altar of Creation | Turn Divine Essence into any unit you've seen. |
| unlock.skills | Skill enhancement | Use Myth Relics to power up ultimates and passives. |
| unlock.codex | Codex | Your collection, the bestiary and every comic. Milestones pay out. |
| unlock.infinite | Infinite | Endless waves. The best place to farm Offerings. |
| unlock.legends | Legend Stages | Trials that drop Legend Crests for evolution. |
| unlock.evolution | Evolution | Raise a Mortal or Demigod line into the next tier. |
| unlock.raids | Raids | 90 seconds against a giant. More damage, better gear. |
| unlock.raid_tickets | Raid Tickets | Tickets now drop from any enemy. Save them for Raid I. |
| unlock.blessings | Blessings | Roll a gift from the gods with Fate Threads. |
| unlock.pets | Pets | A pet fights beside your squad with its own skill. |
| unlock.events | Limited events | Time-limited stories with a unit you can earn. |
| unlock.featured | Featured Shrine | One God in the spotlight every two weeks. |
| unlock.auto_ult | Auto-ultimate | Your squad casts on its own. Tapping still chains. |

### 4.15 Hints and tooltips

| Key | Text |
|---|---|
| hint.auto_toggles | Auto-Next moves on after a clear. Auto-Repeat replays this act. |
| hint.x100 | Summon 100 at once. |
| hint.raid_ticket_first | A Raid Ticket! Keep it for Raid I. |
| hint.first_crest | A Legend Crest. Evolution is close. |
| hint.inventory | Tap any material to see where it drops. |
| hint.chain | Tap ultimates within 2 seconds to chain them. |
| hint.rp_low | Below Recommended Power. Level up or Equip best. |
| tip.1 | Tap a glowing medallion to cast an ultimate. |
| tip.2 | Infinite pays Offerings every wave. |
| tip.3 | Stars always mean Ascension, never rarity. |
| tip.4 | Element advantage: +25% damage. |
| tip.5 | Lock your favorite units so they're never released. |
| tip.6 | Pantheon bonuses grow with 3 or 4 units from one myth. |

### 4.16 Push notifications (GDD §9.7)

| Key | Title | Body |
|---|---|---|
| push.offline_full | Your chest is full | Your squad has been busy. Come claim the spoils. |
| push.event_start | {event} has begun | A new story and a unit you can earn. |
| push.event_ending | {event} ends tomorrow | Last day to collect milestone rewards. |
| push.tickets_cap | Raid Tickets full | You're holding {cap}. Time for a Raid. |
| push.friend_request | New friend request | {name} wants to be friends. |
| push.dm | {name} | {message} |
| push.helper_digest | Your {unit} helped | Borrowed {n} times today. +{fp} Friendship Points. |
| push.daily | New day, new quests | Your login reward is waiting. |
| push.preprompt | — | Want a ping when your chest is full or an event starts? You can change this any time. |

### 4.17 Elements, roles, status effects

| Key | Text | Short description |
|---|---|---|
| element.flame | Flame | Strong vs Storm |
| element.tide | Tide | Strong vs Flame |
| element.storm | Storm | Strong vs Tide |
| element.divine | Divine | Strong vs Abyss |
| element.abyss | Abyss | Strong vs Divine |
| role.striker | Striker | Single-target damage |
| role.mystic | Mystic | Ultimates, area damage, debuffs |
| role.guardian | Guardian | Front row, taunts, shields |
| role.support | Support | Healing, shields, team buffs |
| status.stun | Stun | Can't act |
| status.freeze | Freeze | Can't act |
| status.petrify | Stone | Can't act |
| status.silence | Silence | Can't cast ultimates |
| status.taunt | Taunt | Enemies must attack this unit |
| status.slow | Slow | Lower SPD |
| status.burn | Burn | Damage over time |
| status.poison | Poison | Damage over time |
| status.shield | Shield | Absorbs damage |
| status.atk_down | ATK down | Lower ATK |
| status.def_down | DEF down | Lower DEF |
| status.atk_up | ATK up | Higher ATK |
| status.darkness | Eclipse | Healing −50% |

Element cycle check (must match GDD §4.6): Flame > Storm > Tide > Flame; Divine ↔ Abyss.

---

## 5. Currencies and materials (`item.*`)

| Key | Name | Description |
|---|---|---|
| item.offerings | Offerings | Gifts to the gods. Spent on summons. Earned through play. |
| item.gold | Gold | Spent on leveling units. |
| item.ore | Ore | Enhances and reforges gear. |
| item.xp_scroll | XP Scrolls | Each one teaches a unit 100 XP. |
| item.essence | Divine Essence | Left over from every summon. Crafts units at the Altar. |
| item.ichor | Ichor | The blood of the gods. Buys cosmetics and convenience. |
| item.sigil.greek | Greek Sigils | Evolve Greek units. Drop in Greek chapters. |
| item.sigil.norse | Norse Sigils | Evolve Norse units. Drop in Norse chapters. |
| item.sigil.egyptian | Egyptian Sigils | Evolve Egyptian units. Drop in Egyptian chapters. |
| item.sigil.mesopotamian | Mesopotamian Sigils | Evolve Mesopotamian units. Drop in Mesopotamian chapters. |
| item.relic.greek | Ambrosia | Myth Relic: enhance the skills of Greek units. |
| item.relic.norse | Golden Apples | Myth Relic: enhance the skills of Norse units. |
| item.relic.egyptian | Scarab Amulets | Myth Relic: enhance the skills of Egyptian units. |
| item.relic.mesopotamian | Tablets of Destiny | Myth Relic: enhance the skills of Mesopotamian units. |
| item.crest | Legend Crests | Evolve Mortals, Heroes and Demigods. Each evolution line has its own Legend Stages. |
| item.dust | Eternal Dust | Needed for higher evolutions. Drops from Infinite boss waves. |
| item.core | Divine Cores | Raise a line to God tier. Drop in Raids. |
| item.event_relic | Event Relics | Evolve limited units. Carry over to the event's Echo. |
| item.fate_thread | Fate Threads | Roll Blessings. Spun by the Fates; earned, never sold. |
| item.beast_spirit | Beast Spirit | Levels up pets. |
| item.raid_ticket | Raid Tickets | One Raid attempt each. Drop rarely from any enemy. |
| item.event_points | Event Points | Spend in the event shop and climb its milestones. |
| item.egg.amduat | Amduat Egg | Hatches one of 6 pets. Odds on the egg screen. |

Sources lines for the "Where to get" panel come from C3 (`sources.json`), using `cond.*` and mode names.

---

## 6. Units (`unit.{id}.*`)

Each unit has: **name**, **short** (for cards, ≤ 16 chars, only when the name is longer), **title** (one line under the name), **lore** (≤ 260 chars) and **skill names** with a one-line **flavor**. Skill **effect text** is generated from data with the templates in §6.6, so numbers never drift from the combat spec.

### 6.1 Greek

| id | Name | Title | Lore |
|---|---|---|---|
| hoplite | Spartan Hoplite | Bronze of the Phalanx | Trained from boyhood to hold the line. A Hoplite alone is a soldier; a row of them is a wall the Titans can't climb. |
| hoplite_champion | Spartan Champion | First Spear of Sparta | The one the others form up behind. When the line bends, the Champion is the reason it doesn't break. |
| hoplite_colossus | Bronze Colossus of Sparta | Living Statue | Raised in bronze by grateful smiths and woken by the gods' need. It remembers every battle it was cast to honor. |
| odysseus | Odysseus | King of Ithaca, Man of Many Turns | He won a ten-year war with a wooden horse and spent ten more getting home. He fights by making everyone else faster. |
| heracles | Heracles | Son of Zeus | The strongest of the half-divine, sentenced to twelve impossible Labors and finished every one. Each fight only makes him stronger. |
| heracles_ascended | Heracles, Ascended | Hero Made God | The pyre burned away the mortal half. What climbed to Olympus could not be stunned, stopped or turned back. |
| athena | Athena | Grey-Eyed Strategist | Goddess of wisdom and the just war. She carries the aegis, and behind it nobody in her squad is ever truly exposed. |
| zeus | Zeus | King of Olympus | Lord of the sky and wielder of the thunderbolt. He overthrew his father once. He's ready to do it again. |
| kronos | Kronos | Titan of Ages | The Titan who swallowed his children to keep his throne. Freed by Tiamat's chaos, he means to devour time itself. |

Short forms: `hoplite_colossus` → "Bronze Colossus", `heracles_ascended` → "Heracles+", `hoplite_champion` → "Champion".

### 6.2 Norse

| id | Name | Title | Lore |
|---|---|---|---|
| shieldmaiden | Shieldmaiden | Linden and Iron | She stands with a painted linden shield and no fear of the cold. Every fourth blow she takes barely lands. |
| shieldmaiden_jarl | Shield-Jarl | Lord of the Shield Wall | Earned the right to command by never stepping back. Those beside her fight braver for it. |
| shieldmaiden_warlord | Einherjar Warlord | Chosen of Valhalla | Fell in battle once and came back from the feasting hall. Death is now just a short delay. |
| sigurd | Sigurd | Slayer of Fáfnir | He killed a dragon with a reforged blade and tasted its blood. Big things fall hardest to him. |
| valkyrie | Valkyrie | Chooser of the Slain | She rides above the battle deciding who falls. In your squad, the first to fall gets back up. |
| valkyrie_queen | Valkyrie Queen | Captain of the Ride | Leader of the shield-maidens of the sky. Those she brings back come back angry. |
| thor | Thor | Thunderer of Asgard | Protector of gods and mortals with a hammer that always returns. Every third swing lands twice. |
| loki | Loki | The Trickster | Shape-changer, schemer, occasional ally. Hard to hit and harder to trust, but enemies near him get weaker. |
| ymir | Ymir | First of the Giants | The frost giant from whose body the world was made. Free again, he wants the world back. |

Short forms: `shieldmaiden_warlord` → "Einherjar".

### 6.3 Egyptian

| id | Name | Title | Lore |
|---|---|---|---|
| medjay | Medjay Archer | Desert Patrol | Scouts and bow-warriors of the southern desert. They always find the weakest target first. |
| medjay_captain | Medjay Captain | Commander of the Patrol | Leads the hunters of the dunes. Every Striker under her aims a little truer. |
| medjay_sunblessed | Sun-Blessed Medjay | Arrow of Ra | Touched by the sun barque's light. Her arrows leave fire behind. |
| setne | Setne Khamwas | Sorcerer-Prince | A prince who stole the Book of Thoth and paid for it. He still reads from it, carefully. |
| sphinx | Sphinx | Keeper of Riddles | A lion's body and a question no one answers twice. Attackers often freeze mid-swing. |
| sphinx_great | Great Sphinx of Giza | Guardian of the Plateau | Woken from the sand where it watched for ages. Those behind it are very hard to reach. |
| anubis | Anubis | Weigher of Hearts | Jackal-headed guide of the dead who weighs each heart against a feather. His squad steals life with every blow. |
| ra | Ra | Sun of the Two Lands | He sails the sky by day and the underworld by night. His light heals allies and burns everything else. |
| apep | Apep | Serpent of Chaos | The great serpent who tries every night to swallow the sun. This time it nearly worked. |

Short forms: `medjay_sunblessed` → "Sun Medjay", `sphinx_great` → "Great Sphinx".

### 6.4 Mesopotamian

| id | Name | Title | Lore |
|---|---|---|---|
| priestess | Priestess of Uruk | Voice of the Temple | She keeps the hymns of Inanna and the wounded alive. Her rites work best when everyone else is busy fighting. |
| priestess_high | High Priestess of Inanna | Keeper of the Sacred Grove | Trusted with the goddess's inner rooms. Her blessings wash curses off whoever she touches. |
| priestess_oracle | Oracle of the Ziggurat | Reader of Omens | From the top of the stepped temple she sees the blow coming. Once a battle, it doesn't land. |
| enkidu | Enkidu | Wild Man of the Steppe | Made from clay to rival a king and became his truest friend. Fierce when fresh, stubborn when hurt. |
| gilgamesh | Gilgamesh | Two-Thirds Divine | King of Uruk, builder of its walls, slayer of Humbaba. Stronger with his own people beside him. |
| gilgamesh_king | Gilgamesh, King of Uruk | Builder of the Great Walls | He searched the world for immortality and came home with something better: a city that remembers him. |
| ishtar | Ishtar | Morning Star | Goddess of love and war, both at full strength. Her light sharpens every blade in the squad. |
| marduk | Marduk | Lord of the Fifty Names | The young god who faced Tiamat with the four winds. His shields hold what others can't. |
| tiamat | Tiamat | Mother of Monsters | The salt-water deep that was here before the world. She has woken, and she wants the world unmade. |

Short forms: `priestess_high` → "High Priestess", `priestess_oracle` → "Ziggurat Oracle", `gilgamesh_king` → "Gilgamesh+".

### 6.5 Event and summoned units

| id | Name | Title | Lore |
|---|---|---|---|
| perseus | Perseus | Son of Danaë | Armed by the gods with a mirrored shield and winged sandals. He doesn't look at what he's fighting, and still wins. |
| perseus_slayer | Perseus, Gorgon-Slayer | Bearer of the Head | He came back from the edge of the world carrying Medusa's head. Now the stone stare is his. |
| volva | The Völva | Seeress of Hel | Odin woke her from the grave to tell the gods how they would end. She told him. Then she told you. |
| chaos_spawn | Chaos Spawn | Tiamat's brood | A scrap of the primordial deep given a body. It doesn't last long. |

### 6.5b Skins (`skin.{id}.*`)

| id | Name | Line |
|---|---|---|
| zeus_storm_tyrant | Storm Tyrant Zeus | The sky stopped asking. |
| thor_ragnarok | Ragnarök Thor | He has seen the last battle. He's ready for it. |
| ra_sun_forged | Sun-Forged Ra | The sun, hammered into armour. |
| ishtar_queen_heaven | Queen of Heaven Ishtar | Every star is hers to command. |
| loki_rune_bound | Rune-Bound Loki | The gods chained him. He kept the chains. |

Perseus's kit is in `design/combat-balance.md` §9.5 (Divine Striker, Demigod; evolves with Event Relics).

### 6.6 Skill names and flavor

| Unit | Basic | Passive | Ultimate | Flavor (shown under the ultimate) |
|---|---|---|---|---|
| Spartan Hoplite | Spear Thrust | Phalanx | Shield Wall | "Shields up. Nobody passes." |
| Spartan Champion | Spear Thrust | Phalanx · Hold the Line | Shield Wall | "Hold." |
| Bronze Colossus | Bronze Fist | Phalanx · Bronze Body | Shield Wall | "The bronze remembers." |
| Odysseus | Trick Shot | Cunning | Gambit of the Horse | "A gift for the enemy. A plan for us." |
| Heracles | Club Swing | Twelve Labors | Club of Nemea | "One more Labor." |
| Heracles, Ascended | Club Swing | Twelve Labors · Apotheosis | Club of Nemea | "Olympus answers." |
| Athena | Spear of Wisdom | Aegis | Gorgoneion | "Look upon the aegis." |
| Zeus | Bolt | Thunderer | Aegis Storm | "Kneel to the sky." |
| Kronos | Scythe Sweep | Devourer of Time | Scythe of Ages | "All things end." |
| Shieldmaiden | Shield Bash | Linden Shield | Shield Charge | "Through you, not around." |
| Shield-Jarl | Shield Bash | Linden Shield · Shield Brothers | Shield Charge | "Close the wall!" |
| Einherjar Warlord | Axe Cleave | Linden Shield · Valhalla-Bound | Shield Charge | "Valhalla can wait." |
| Sigurd | Gram's Edge | Dragon's Blood | Gram | "Dragons first." |
| Valkyrie | Spear Dive | Chooser of the Slain | Ride of the Valkyries | "Not today." |
| Valkyrie Queen | Spear Dive | Chooser of the Slain · Einherjar's Call | Ride of the Valkyries | "Rise and ride!" |
| Thor | Hammer Blow | Mjölnir's Return | Thunderstrike | "It always comes back." |
| Loki | Sly Strike | Shapeshifter | Mischief | "Oops." |
| Ymir | Glacier Slam | Primordial Frost | Rime-Giant's Wrath | "Freeze, little gods." |
| Medjay Archer | Aimed Shot | Desert Hunter | Volley | "Loose!" |
| Medjay Captain | Aimed Shot | Desert Hunter · Patrol Command | Volley | "On my mark." |
| Sun-Blessed Medjay | Sun Arrow | Desert Hunter · Blessed Aim | Volley | "By Ra's light." |
| Setne Khamwas | Hex Bolt | Book of Thoth | Spell of the Book | "Page forty-two…" |
| Sphinx | Lion Swipe | Riddle | Riddle of Ages | "Answer me." |
| Great Sphinx | Lion Swipe | Riddle · Guardian of the Plateau | Riddle of Ages | "None pass the plateau." |
| Anubis | Jackal's Bite | Weigher of Hearts | Judgment | "Your heart is heavy." |
| Ra | Sunbeam | Sun Barque | Solar Flare | "Behold the noon." |
| Apep | Venom Fang | Coils | Swallow the Light | "Darkness hungers." |
| Priestess of Uruk | Temple Staff | Temple Rites | Hymn of Inanna | "Sing with me." |
| High Priestess | Temple Staff | Temple Rites · Sacred Grove | Hymn of Inanna | "Be clean." |
| Ziggurat Oracle | Temple Staff | Temple Rites · Foresight | Hymn of Inanna | "I saw this coming." |
| Enkidu | Wild Swipe | Wild Strength | Bull-Wrestler | "By the horns!" |
| Gilgamesh | Royal Axe | Two-Thirds Divine | Fall of Humbaba | "For Uruk." |
| Gilgamesh, King | Royal Axe | Two-Thirds Divine · Walls of Uruk | Fall of Humbaba | "Behold my walls." |
| Ishtar | Star Arrow | Morning Star | Descent and Return | "I came back. Did you?" |
| Marduk | Wind Mace | Fifty Names | Four Winds | "North, south, east, west." |
| Tiamat | Brine Lash | Mother of Monsters | Primordial Flood | "Return to the deep." |
| Perseus | Harpe Slash | Mirrored Shield | Wings of Hermes | "Don't look." |
| Perseus, Gorgon-Slayer | Harpe Slash | Mirrored Shield · Stone Stare | Head of Medusa | "Look now." |
| The Völva | Rune Bolt | Seiðr Sight | Prophecy of Ragnarök | "I have seen how this ends." |

**Scripted skill text** (the 3 skills that use a `scripted` handler, C3 §6.2)

| Key | Text |
|---|---|
| skill.apep.coils.desc | Each basic hit on the same enemy adds a Coil (up to 5). At 5 Coils the enemy is crushed for {pct}% ATK and the Coils reset. |

### 6.7 Effect templates (skill text is built from data)

The skill description is built from the skill's effect list (C3 §6): one template per effect, joined by "; ", with the trigger phrase in front for passives and the condition phrase after the effect. Values come from `units.json`; `{target}` is replaced by the target phrase below, `{stat}` by the stat name. Keys: `fx.<type>`, `tgt.<target>`, `cond.<condition>`, `trig.<trigger>`, `stat.<stat>`.

| Key | Text |
|---|---|
| fx.damage | {pct}% ATK to {target} |
| fx.damage_ignore_def | {pct}% ATK to {target}, ignoring {ignore}% of its DEF |
| fx.damage_ignore_shield | {pct}% ATK to {target}, ignoring shields |
| fx.chain | chains to {n} enemies for {pct}% ATK each |
| fx.multi_hit | {n} hits of {pct}% ATK at {target} |
| fx.splash | plus {pct}% to nearby enemies |
| fx.overflow | damage beyond the kill carries to {target} |
| fx.repeat_hit | strikes {target} again for {pct}% ATK |
| fx.heal | heals {target} for {pct}% {stat} |
| fx.heal_from_damage | heals {target} for {pct}% of the damage dealt |
| fx.shield | shields {target} for {pct}% of {source}'s max HP |
| fx.taunt | taunts for {s} s |
| fx.stun | stuns {target} for {s} s |
| fx.freeze | freezes {target} for {s} s |
| fx.petrify | turns {target} to stone for {s} s |
| fx.silence | silences {target} for {s} s |
| fx.slow | slows {target} by {pct}% for {s} s |
| fx.burn | burns {target} for {pct}% ATK each second for {s} s |
| fx.poison | poisons {target} for {pct}% ATK each second for {s} s, rising each second |
| fx.mark | marks {target} for {s} s: it takes 15% more damage |
| fx.status | applies {status} to {target} for {s} s |
| fx.buff | {target} +{pct}% {stat} for {s} s |
| fx.debuff | {target} −{pct}% {stat} for {s} s |
| fx.dispel_buffs | removes {n} buffs from {target} |
| fx.cleanse | removes harmful effects from {target} |
| fx.energy | {target} +{n} Energy |
| fx.energy_set | sets {target}'s Energy to {n} |
| fx.energy_start | {target} start each run with {n} Energy |
| fx.execute | defeats {target} below {pct}% HP (not bosses) |
| fx.revive | revives {target} at {pct}% HP |
| fx.survive_lethal | survives a lethal hit at 1 HP |
| fx.summon | summons {unit} for {s} s |
| fx.spawn | calls {n} {unit} |
| fx.passive_stat | +{pct}% {stat} |
| fx.every_n | every {n}th {action}: {effect} |
| fx.block_control | ignores the next stun, freeze or silence |
| fx.immune | {target} can't be {status} |
| fx.expose_back_row | the enemy back row can be hit as if it were the front for {s} s |
| fx.scripted | (text from the skill's `text_key`) |
| tgt.front | the front enemy |
| tgt.random | a random enemy |
| tgt.random_n | {n} random enemies |
| tgt.all | all enemies |
| tgt.all_except_front | all enemies behind the front one |
| tgt.lowest_hp | the lowest-HP enemy |
| tgt.next_lowest_hp | the next-lowest-HP enemy |
| tgt.highest_hp | the highest-HP enemy |
| tgt.highest_atk | the strongest enemy |
| tgt.highest_atk_n | the {n} strongest enemies |
| tgt.back_most | the back-most enemy |
| tgt.front_row | the enemy front row |
| tgt.chain | each enemy in the chain |
| tgt.chain_first | the first enemy hit |
| tgt.chain_next | the next enemy in the chain |
| tgt.adjacent | enemies next to the target |
| tgt.same | that enemy |
| tgt.attacker | the attacker |
| tgt.marked | marked enemies |
| tgt.enemy.all | all enemies |
| tgt.enemy.allies | its allies |
| tgt.self | self |
| tgt.ally.all | all allies |
| tgt.ally.all_split | all allies, split evenly |
| tgt.ally.front_row | the front row |
| tgt.ally.back_row | the back row |
| tgt.ally.adjacent | adjacent allies |
| tgt.ally.lowest_hp | the lowest-HP ally |
| tgt.ally.lowest_hp_pct | the most wounded ally |
| tgt.ally.least_energy | the ally with the least Energy |
| tgt.ally.random | a random ally |
| tgt.ally.any | an ally |
| tgt.ally.first_fallen | the first ally to fall |
| tgt.ally.revived | the revived ally |
| tgt.ally.slot_minion | the summoned ally |
| tgt.ally.role.striker | allied Strikers |
| cond.self_hp_below | while below {pct}% HP |
| cond.self_hp_above | while above {pct}% HP |
| cond.target_hp_below | against targets below {pct}% HP |
| cond.target_status_any | against {status} enemies |
| cond.attacker_is | against {who} |
| cond.per_ally | for each {ally} (up to {max}%) |
| cond.max_pct | (up to {max}%) |
| cond.first_ult_in_wave | on the first ultimate of each wave |
| cond.target_dies | if the target dies |
| cond.while_alive | while this unit is alive |
| trig.always | Always: |
| trig.run_start | At the start of each run: |
| trig.wave_start | At the start of each wave: |
| trig.kill | On a kill: |
| trig.basic_hit | On each basic hit: |
| trig.hit_taken | When hit: |
| trig.crit | On a critical hit: |
| trig.every_s | Every {s} s: |
| trig.ally_death | When an ally falls: |
| trig.self_death | When this unit falls: |
| trig.self_hp_below | Below {threshold}% HP (once per {once}): |
| trig.ally_revived | When an ally is revived: |
| trig.ally_lethal_hit | When an ally takes a lethal hit (once per {once}): |
| stat.hp | HP |
| stat.atk | ATK |
| stat.def | DEF |
| stat.spd | SPD |
| stat.crit | CRIT |
| stat.crit_dmg | CRIT DMG |
| stat.energy_gain | Energy gain |
| stat.healing | healing done |
| stat.shield_given | shields given |
| stat.shield_received | shields received |
| stat.lifesteal | lifesteal |
| stat.dodge | dodge |
| stat.damage_taken_reduction | less damage taken |
| stat.damage_dealt | damage dealt |
| stat.damage_vs_elite_boss | damage to Elites and bosses |
| stat.ult_damage | ultimate damage |
| stat.ult_damage_vs_boss | ultimate damage to bosses |
| stat.taunt_duration | taunt duration |
| stat.enemy_charge_rate | enemy mechanic charge |
| stat.all | HP, ATK and DEF |
| stat.self.max_hp | its own max HP |
| stat.target.max_hp | the target's max HP |

The first letter of the finished description is capitalised. Numbers follow the number rule (§1.1).

**Example (Zeus, Aegis Storm):** "Chains to 4 enemies for 260% ATK each; Stuns the first enemy for 1 s". The "first enemy" comes from `tgt.chain_first`.

---

## 7. Pets (`pet.*`)

| id | Name | Lore | Active skill name |
|---|---|---|---|
| scarab | Sacred Scarab | A beetle that rolls the sun. Small, but nothing gets past its shell. | Sun Shell |
| ravens | Odin's Ravens | Thought and Memory, on loan. They whisper Energy into tired ears. | Whispered Word |
| pegasus | Pegasus Foal | A winged colt born from the sea foam. It mends wounds with a touch of its wings. | Healing Wing |
| cerberus | Cerberus Pup | Three heads, three appetites, one very good boy. | Triple Bite |
| sleipnir | Sleipnir Foal | Eight legs and no patience. Everyone runs faster near it. | Gallop |
| bennu | Bennu Chick | The heron of rebirth, still fluffy. Its song washes curses away. | Song of Renewal |
| lamassu (Egg II) | Lamassu Cub | Winged bull-guardian of palace gates, small for now. | Gate Ward |
| mushhushshu (Egg II) | Mušḫuššu Hatchling | Marduk's serpent-dragon, already breathing. | Serpent Breath |

---

## 8. Blessings, gear, synergies

### 8.1 Blessings (`blessing.{id}.name`, `.desc` generated from data with §6.7)

| id | Name | Flavor |
|---|---|---|
| fierce | Fierce | Hits a little harder, a little luckier. |
| arcane | Arcane | Power hums under the skin. |
| sturdy | Sturdy | Built to take it. |
| gentle | Gentle | Hands that heal. |
| hawk_eyed | Hawk-Eyed | Sees the gap in every guard. |
| battle_hardened | Battle-Hardened | Scars become armor. |
| zealous | Zealous | Can't wait to act. |
| warden | Warden | Shields hold better here. |
| bloodthirsty | Bloodthirsty | Every wound feeds the next blow. |
| battle_priest | Battle-Priest | Prays with one hand, fights with the other. |
| storm_sage | Storm-Sage | Thunder on call. |
| aegis_born | Aegis-Born | Born behind a god's shield. |
| oracles_sight | Oracle's Sight | Already knows how this ends. |
| chosen_fates | Chosen of the Fates | The thread is long and golden. |
| voice_gods | Voice of the Gods | When this one speaks, the squad hears Olympus. |

### 8.2 Gear (`gear.*`)

| Key | Text |
|---|---|
| gear.set.titanbane | Titanbane |
| gear.set.titanbane.flavor | Forged to bring down things larger than mountains. |
| gear.set.lion_gate | Lion-Gate |
| gear.set.lion_gate.flavor | From the gate where stone lions keep watch. |
| gear.piece.head | {set} Helm |
| gear.piece.body | {set} Cuirass |
| gear.piece.arm | {set} Bracer |
| gear.rarity.common | Common |
| gear.rarity.rare | Rare |
| gear.rarity.epic | Epic |
| gear.rarity.legendary | Legendary |
| gear.enhance | Enhance |
| gear.reforge | Reforge |
| gear.salvage | Salvage |
| gear.equip | Equip |
| gear.unequip | Unequip |
| gear.set_2 | 2-piece: {bonus} |
| gear.set_3 | 3-piece: {bonus} |

Gear set to Raid mapping comes from C3 (Titanbane from Raid I; Lion-Gate from Raid II).

### 8.3 Pantheon bonuses (`synergy.*`)

| Key | Name | Line |
|---|---|---|
| synergy.greek | Greek Glory | The first ultimate each wave hits harder. |
| synergy.norse | Norse Berserk | Hurt units hit harder. |
| synergy.egyptian | Egyptian Rebirth | The first unit to fall rises again. |
| synergy.mesopotamian | Mesopotamian Decree | Ultimates give Energy to the ally with the least. |
| synergy.tablet | Tablet of Destinies | Each role gets the stat it needs most. |
| synergy.balanced | Balanced Court | One of each role. |

---

## 9. Places, stages and enemies

### 9.1 Chapters (`chapter.{n}.*`)

| n | myth_part | name | short | epithet | Intro line (chapter select) |
|---|---|---|---|---|---|
| 1 | Greek I | Othrys, Throne of the Titans | Othrys | Throne of the Titans | Kronos is free, and the Titans hold the mountain again. |
| 2 | Norse I | Ginnungagap, the Yawning Frost | Ginnungagap | the Yawning Frost | In the gap before the world, the first giant stirs. |
| 3 | Egyptian I | Amduat, Gates of the Night | Amduat | Gates of the Night | The sun barque sails the twelve hours of night, and Apep is waiting. |
| 4 | Mesopotamian I | Apsû, the Deep Before Creation | Apsû | the Deep Before Creation | Every trail leads down, to the waters older than the gods. |

### 9.2 Acts (`act.{chapter}.{n}`)

| Act | Othrys | Ginnungagap | Amduat | Apsû |
|---|---|---|---|---|
| 1 | Shepherd's Pass | Rime Shore | The First Hour | The Salt Marsh |
| 2 | Harpy Cliffs | Draugr Barrows | Waters of Wernes | Reed Gate of Eridu |
| 3 | The Satyr Grove | Wolfwind Pass | The Scarab Dunes | Galla Hollows |
| 4 | The Broken Aqueduct | The Élivágar Rivers | Sands of Sokar | Anzu's Crag |
| 5 | **Gorgon's Garden** (Medusa) | **Gleipnir's Hollow** (Fenrir) | **Crocodile Shallows** (Sobek) | **The Cedar Forest** (Humbaba) |
| 6 | The Cyclops Forge | Hvergelmir Spring | The Sunken Tombs | Scorpion Gate |
| 7 | Labyrinth Gate | Frost Giant Steps | The Hall of Lamps | Waters of the Deep |
| 8 | Stair of Storms | The Ice-Hewn Hall | Coil-Cut Causeway | Kingu's Camp |
| 9 | The Titan Wall | Audhumla's Pasture | The Weeping Pylons | The Tablet Vault |
| 10 | **Throne of Othrys** (Kronos) | **Ymir's Cradle** (Ymir) | **Barque of the Last Hour** (Apep) | **Heart of the Apsû** (Tiamat) |

Myth notes for the new names (for the writer and reviewers, not shown in game): Élivágar are the venom-cold rivers that flowed into Ginnungagap; Gleipnir is the fetter that bound Fenrir; Hvergelmir is the spring that fed those rivers; Audhumla is the cow that nursed Ymir. Wernes is the waterway of the Amduat's second hour; Sokar's sands are the fourth and fifth hours; in the seventh hour Apep is cut and held. Eridu was Enki's city on the Apsû; the scorpion-men guard Mount Mashu's gate; Kingu led Tiamat's host and held the Tablet of Destinies.

### 9.3 Legend Stages (`legend.{trial}.*`)

| Trial | Stage 1 | Stage 2 | Stage 3 | Stage 4 | Stage 5 |
|---|---|---|---|---|---|
| **Thermopylae, the Hot Gates** (Hoplite) | The Coastal Road | The Phocian Wall | The Mountain Path | Last Light | The Stand |
| **Nemea, Trials of the Lion** (Heracles) | The Nemean Lion | The Hydra of Lerna | The Erymanthian Boar | The Stymphalian Birds | The Cretan Bull |
| **Brávellir, Field of Shieldmaidens** (Shieldmaiden) | Gathering of Kings | The Shield Ring | Banner of the Maidens | The Broken Line | Field of Shields |
| **Vígríðr, Choosers of the Slain** (Valkyrie) | The Horn Sounds | Riders of the Clouds | The Wolf Comes | Fires of Surtr | The Last Field |
| **Ta-Seti, Land of the Bow** (Medjay) | The Southern Road | Bowmen of the South | The First Cataract | The Desert Watch | Land of the Bow |
| **Rostau, the Riddle Gate** (Sphinx) | The First Riddle | Sand-Buried Paws | The Causeway | The Guardian's Question | The Riddle Gate |
| **Eanna, House of Heaven** (Priestess) | The Outer Court | Hymns at Dawn | The Sacred Grove | Inanna's Descent | House of Heaven |
| **Mashu, the Twin Peaks** (Gilgamesh) | Road to the Mountain | Scorpion Sentinels | Twelve Leagues of Dark | Garden of Jewels | The Far Shore |

### 9.3b Legend twists (hint shown on stages 3 and 5, `legend.twist.*`)

| Key | Text |
|---|---|
| legend.twist.hold_front | Hold the line: only the enemy front row can be hit |
| legend.twist.elites | An Elite leads every wave |
| legend.twist.shield_ring | Shield ring: Guardians get +20% DEF |
| legend.twist.no_healing | No healing in this trial |
| legend.twist.archers | Archers: enemies gather in the back row |
| legend.twist.riddle | The riddle: start with no Energy, and it fills 30% slower |
| legend.twist.burning_court | Burning court: your squad loses 1% max HP every second |
| legend.twist.dark_road | Dark road: everyone gets +15% CRIT, enemies +20% HP |

### 9.4 Raids

| Key | Text |
|---|---|
| raid.1.name | Etna, Typhon's Prison |
| raid.1.boss | Typhon |
| raid.1.line | Zeus buried the father of monsters under a mountain. The mountain is cracking. |
| raid.2.name | Uruk, the Bull's Rampage |
| raid.2.boss | The Bull of Heaven |
| raid.2.line | Ishtar's bull is loose in Uruk. The walls won't hold it for long. |
| raid.tier.bronze | Bronze |
| raid.tier.silver | Silver |
| raid.tier.gold | Gold |
| raid.tier.divine | Divine |
| raid.cant_win | You can't beat it. Deal as much damage as you can in 90 seconds. |

### 9.5 Enemies and bosses (`enemy.*`, bestiary lines)

| id | Name | Bestiary line |
|---|---|---|
| minotaur | Minotaur | Bull-headed and furious about it. Charges the front line. |
| satyr_piper | Satyr Piper | Plays a tune that burns. Stays at the back. |
| harpy | Harpy | Snatches at whoever is weakest. Hard to pin down. |
| cyclops | Cyclops | One eye, one hammer, every fourth swing hits everyone in front. |
| draugr | Draugr | A dead warrior who refused to stay buried. |
| frost_giant_hurler | Frost Giant Hurler | Throws ice the size of a cart from the back. |
| frost_wolf | Frost Wolf | Hunts the wounded across the ice. |
| troll | Troll | Slow, stubborn, and it hits the whole front row. |
| mummy | Mummy | Wrapped, cursed and walking. |
| serpent_priest | Serpent Priest | Apep's faithful. Its spells poison. |
| scarab_swarm | Scarab Swarm | Thousands of beetles that move as one. |
| jackal_guard | Jackal Guard | Tomb guard with a heavy blade. |
| galla | Galla Demon | Drags the living toward the underworld. |
| scorpion_archer | Scorpion-Man Archer | Guardian of the mountain gate, half man, half scorpion. |
| anzu | Anzu Bird | Lion-headed storm bird. Strikes from above. |
| mushhushshu_enemy | Mušḫuššu | Serpent-dragon of the deep. Its tail sweeps the front row. |
| titan_elite | Titan | Kronos's siblings, summoned mid-fight. |
| chaos_monster | Chaos Monster | Born from Tiamat's waters. Endless. |
| medusa | Medusa | The Gorgon whose gaze turns flesh to stone. Don't put your damage in front. |
| kronos_boss | Kronos | The Titan who eats time. Your squad's Energy drains when he speaks. |
| fenrir | Fenrir | The bound wolf, unbound. Wounded, he gets faster. |
| ymir_boss | Ymir | The first giant. His winter slows everything. |
| sobek | Sobek | The crocodile god of the river. His death roll can be broken with damage. |
| apep_boss | Apep | The serpent of chaos. When he eclipses the sun, healing weakens. |
| humbaba | Humbaba | Guardian of the Cedar Forest, wrapped in seven radiances. Break them. |
| tiamat_boss | Tiamat | The primordial deep. She floods the field and spawns monsters. |
| typhon | Typhon | Father of monsters, imprisoned under Etna. |
| bull_heaven | The Bull of Heaven | Sent by Ishtar against Uruk. It tramples the front and scatters the back. |

### 9.6 Boss warnings (shown 2 s before a mechanic)

| Key | Text |
|---|---|
| boss.medusa.gaze | Stone Gaze! |
| boss.kronos.devour | Devour Time! |
| boss.kronos.titans | The Titans answer! |
| boss.fenrir.enrage | Fenrir breaks free! |
| boss.ymir.winter | Endless Winter |
| boss.ymir.freeze | The back row freezes! |
| boss.sobek.roll | Death Roll! Break it! |
| boss.apep.eclipse | Eclipse! |
| boss.humbaba.layers | Seven Radiances: {n} left |
| boss.tiamat.spawn | Chaos rises |
| boss.tiamat.flood | Primordial Flood! |
| boss.typhon.storm | Storm Front! |
| boss.bull.charge | Charge! |

---

## 10. Story script (comic panels)

26 panels at launch (GDD §9.1, owner decision 2026-12-13: intros only): 3 prologue, 5 per chapter intro (20), and the 3-panel first-event vignette. Boss entrances and chapter endings are text-only beats (below each chapter). The 3 prologue panels are made (`assets/comics/prologue_1-3.png`, preview `art/wip/comics/prologue_preview.gif`); the other 23 are not generated yet. Each panel is 16:9 landscape. **Caption** sits in a box at the top (≤ 80 characters); **speech** in bubbles (≤ 60 characters each, at most 2 per panel). The **scene** line is the art brief for the panel prompt (B2) and is not shown. Key: `panel.{id}.caption`, `panel.{id}.s1`, `panel.{id}.s2`.

### 10.1 Prologue (`PANEL-PROLOGUE-01`–`03`, FTUE T2c)

| id | Scene | Caption | Speech |
|---|---|---|---|
| PROLOGUE-01 | Tiamat towers out of a black sea; a wave the height of a mountain falls on Zeus, Thor, Ra and Ishtar. | Before the world, there was only the deep. Now the deep is awake. | Tiamat: "Return to me, little gods." |
| PROLOGUE-02 | Four shafts of light scatter across a map: a mountain, an ice gap, a night river, a drowned ziggurat. The Primordials rise in each. | The gods were scattered. The Primordials broke their chains. | — |
| PROLOGUE-03 | Pythia on her tripod at Delphi, smoke curling, looking straight at the reader. | The myths need a Summoner. | Pythia: "That's you. Let's begin." |

### 10.2 Chapter 1 · Othrys

| id | Scene | Caption | Speech |
|---|---|---|---|
| CH1-INTRO-01 | Mount Othrys at dusk, broken temples climbing its slopes, storm clouds circling the peak. | Othrys. The old mountain of the Titans. | — |
| CH1-INTRO-02 | Minotaurs and satyrs pour down a mountain road past a burning shrine. | Kronos is free, and his army is coming down the mountain. | — |
| CH1-INTRO-03 | The new squad stands on the Shepherd's Pass, small against the mountain. | — | Pythia: "The Titans think the gods are gone." |
| CH1-INTRO-04 | Close-up: Pythia smiling. | — | Pythia: "They forgot the people who remember them." |
| CH1-INTRO-05 | The squad charges uphill toward the first wave. | Climb. | — |

**Text-only beats (no panel art).** Boss entrance lines show as a speech bubble over the boss sprite when it appears; the chapter-clear line shows on the Victory popup after Act 10, first clear only.

| key | Text |
|---|---|
| boss.ch1.act5.entrance | Medusa: "Look at me. Everyone does, eventually." |
| boss.ch1.act10.entrance | Kronos: "I ate my children once. You're smaller." |
| chapter.ch1.clear | Pythia: "Kronos wasn't the only one she freed." |

### 10.3 Chapter 2 · Ginnungagap

| id | Scene | Caption | Speech |
|---|---|---|---|
| CH2-INTRO-01 | An endless chasm between walls of fire and ice; mist rolls from its depths. | Ginnungagap. Where the first giant was born. | — |
| CH2-INTRO-02 | Draugr climb out of snow-covered barrows. | The dead don't stay buried here. | — |
| CH2-INTRO-03 | A frozen longship; the squad crosses its deck. | — | Pythia: "Ymir is waking. The cold is his breathing." |
| CH2-INTRO-04 | Far below, a vast shape in the ice opens one eye. | — | — |
| CH2-INTRO-05 | The squad walks into a blizzard. | Into the frost. | — |

**Text-only beats (no panel art).** Boss entrance lines show as a speech bubble over the boss sprite when it appears; the chapter-clear line shows on the Victory popup after Act 10, first clear only.

| key | Text |
|---|---|
| boss.ch2.act5.entrance | Fenrir: "They tied me with a lie. I'm hungry now." |
| boss.ch2.act10.entrance | Ymir: "The world was made from me. I want it back." |
| chapter.ch2.clear | Pythia: "Something is swallowing the sun." |

### 10.4 Chapter 3 · Amduat

| id | Scene | Caption | Speech |
|---|---|---|---|
| CH3-INTRO-01 | A river running through a dark underworld; twelve gates line its banks. | The Amduat. The sun's road through the night. | — |
| CH3-INTRO-02 | Ra's barque, stranded on a sandbank, its lantern-sun barely glowing. | Ra's barque is stuck in the dark. | — |
| CH3-INTRO-03 | Mummies and jackal guards line the riverbank, turned against the boat. | — | Pythia: "Every hour of the night has turned on him." |
| CH3-INTRO-04 | A coil of a giant serpent glimpsed in the black water. | — | — |
| CH3-INTRO-05 | The squad boards a reed boat and pushes off. | Twelve hours. One sun. | — |

**Text-only beats (no panel art).** Boss entrance lines show as a speech bubble over the boss sprite when it appears; the chapter-clear line shows on the Victory popup after Act 10, first clear only.

| key | Text |
|---|---|
| boss.ch3.act5.entrance | Sobek: "The river takes what falls in." |
| boss.ch3.act10.entrance | Apep: "Dawn is cancelled." |
| chapter.ch3.clear | Pythia: "Every Primordial pointed here. To her." |

### 10.5 Chapter 4 · Apsû

| id | Scene | Caption | Speech |
|---|---|---|---|
| CH4-INTRO-01 | A drowned ziggurat under an underground sea, lit by glowing reeds. | The Apsû. The waters that were here first. | — |
| CH4-INTRO-02 | Galla demons and scorpion-men guard a sunken gate. | Tiamat's army. | — |
| CH4-INTRO-03 | Ishtar's star, faint, glowing under the water. | — | Pythia: "The last scattered god is down there." |
| CH4-INTRO-04 | Gilgamesh and Enkidu (the player's units, if owned; otherwise silhouettes) looking down into the dark. | — | — |
| CH4-INTRO-05 | The squad steps off the stair into the water. | Down. | — |

**Text-only beats (no panel art).** Boss entrance lines show as a speech bubble over the boss sprite when it appears; the chapter-clear line shows on the Victory popup after Act 10, first clear only.

| key | Text |
|---|---|
| boss.ch4.act5.entrance | Humbaba: "Seven lights. Break one, and I grow another." |
| boss.ch4.act10.entrance | Tiamat: "I made the first monsters. I'll make more." |
| chapter.ch4.clear | Pythia: "There are other myths. Other doors." |

### 10.6 First event vignette · Trials of Olympus (3 panels)

| id | Scene | Caption | Speech |
|---|---|---|---|
| EV-OLY-01 | Olympus in sunlight; the gods announce games with banners and laurels. | The Trials of Olympus are open. | — |
| EV-OLY-02 | Perseus arrives with a mirrored shield and winged sandals. | — | Perseus: "I hear there's a Gorgon in the garden." |
| EV-OLY-03 | Perseus looking at Medusa's reflection in his shield. | Win the trials. Earn Perseus. | — |

---

## 10b. Marketplace (v1.2, screens 36–40)

| Key | English |
|---|---|
| `market.title` | Marketplace |
| `market.tab.units` | Units |
| `market.tab.gear` | Gear |
| `market.tab.materials` | Materials |
| `market.tab.cosmetics` | Cosmetics |
| `market.my_listings` | My listings |
| `market.sell` | + Sell |
| `market.search` | Search… |
| `market.count` | {n} listings |
| `market.time_left` | ⧗ {time} |
| `market.tier.shiny_god` | Shiny God |
| `market.tier.shiny_primordial` | Shiny Primordial |
| `market.tier.season` | Season unit |
| `market.arrives_as` | Arrives as: Lv 1 · 0★ · same form · skills Lv 1 |
| `market.shiny_kept` | Shiny: +20% all stats, kept by the buyer |
| `market.last7` | Last 7 days |
| `market.median` | Average {price} |
| `market.band` | Allowed price: {min} – {max} (±{pct}% of the 7-day average) |
| `market.band_open` | Open pricing · set any price for {days} more days |
| `market.price` | Price |
| `market.buy` | Buy |
| `market.relist_hold` | Bought items can't be relisted for 7 days |
| `market.listed_meta` | Listed {ago} ago · {left} left · Purchases today {n} / 20 |
| `market.sell.pick` | Pick an item |
| `market.sell.tradable` | Tradable |
| `market.sell.not_shiny` | Not shiny |
| `market.sell.below_god` | Base form below God |
| `market.sell.region` | Not tradable in your region |
| `market.sell.only` | Only shiny Gods, shiny Primordials and the shiny season unit can be sold |
| `market.sell.active` | Active listings {n} / 10 |
| `market.sell.resets` | Listing resets this unit (see next step) |
| `market.sell.your_price` | Your price |
| `market.sell.allowed` | Allowed: {min} – {max} · average {avg} |
| `market.sell.fee` | Listing fee {pct}% (not refunded) |
| `market.sell.tax` | Sales tax {pct}% (taken on sale) |
| `market.sell.pass_rate` | Pass rate |
| `market.sell.pass_upsell` | Pilgrimage Pass: 10 listings, 3% fee, 20% tax |
| `market.sell.cap_full` | Listing limit reached ({n} / {max}) |
| `market.sell.receive` | You receive if it sells |
| `market.sell.runs` | Runs 48 h · unsold items come back by mail |
| `market.sell.list` | List for {price} |
| `market.sell.rmt` | Selling for real money is banned |
| `market.reset.title` | Listing resets {unit} |
| `market.reset.body` | The buyer gets a fresh copy. You lose everything below; nothing is refunded. |
| `market.reset.level` | Level |
| `market.reset.ascension` | Ascension |
| `market.reset.evolution` | Evolution |
| `market.reset.skills` | Skill levels |
| `market.reset.blessing` | Blessing |
| `market.reset.gear` | Gear ({n} pieces) goes back to your inventory |
| `market.reset.confirm` | Tap again to list |
| `market.reset.fee` | Listing fee {fee} is charged when you confirm |
| `market.mine.active` | Active |
| `market.mine.history` | History |
| `market.mine.caps` | Listings {n} / 10 · Purchases today {m} / 20 |
| `market.mine.no_sale` | No sale yet |
| `market.mine.ending` | Ending soon |
| `market.mine.cancel` | Cancel |
| `market.mine.cancel_note` | Cancelling keeps the listing fee |
| `market.mine.recent` | Recent |
| `market.mine.sold` | Sold |
| `market.mine.expired` | Expired |
| `market.mine.bought` | Bought |
| `market.mine.got` | You got {price} by mail |
| `market.mine.returned` | Returned by mail |
| `market.mine.relist_in` | Relist in {days} days |
| `market.mine.open_mail` | Open mail |
| `market.mine.view` | View |

## 11. Mail and system messages

| Key | Sender | Title | Body |
|---|---|---|---|
| mail.welcome | Pythia | Welcome, Summoner | The myths are glad you came. Here's something to start with. |
| mail.compensation | The Pantheon team | Sorry for the trouble | We had a problem on {date}. Here's a gift for your patience. |
| mail.maintenance | The Pantheon team | Maintenance gift | Thanks for waiting. |
| mail.invite_reward | Pythia | Invite reward | {name} cleared Othrys. Here's your reward. |
| mail.event_reward | Pythia | {event} rewards | Your unclaimed rewards from {event}. |
| mail.overflow_pet | System | Pet storage full | This egg didn't fit. Make room and claim it within 7 days. |
| mail.overflow_gear | System | Gear storage full | This gear didn't fit. Make room and claim it within 7 days. |
| mail.season_start | Pythia | Season {n} begins | A new Pilgrimage, a new season unit. |

---

## 12. Store and compliance text (summaries; the full legal text lives in D1)

| Key | Text |
|---|---|
| odds.disclosure | Summon odds, the God rate including pity and the shiny chance are always shown on the summon screen. |
| store.loot_box_notice | Contains random items (summons). Offerings, the summon currency, can be earned through play or bought. |
| store.ichor_note | Ichor is premium currency for cosmetics and convenience. |
| ads.label | Ad |
| ads.reward_note | Optional. Watch an ad for {reward}. |

**Forbidden in any store or ad text:** "no pay-to-win", "you can't buy power", "you can't buy summons" (GDD §10, §14).

---

## 13. Open items

1. ~~Perseus kit~~: added to `design/combat-balance.md` v1.2 §9.5.
2. ~~Newcomer's Offer~~: decided ($1.99, GDD §10); strings in §4.11.
3. ~~Season 1 unit~~: the Völva, Seeress of Hel (`unit.volva`); pass strings keep `{unit}` so later seasons reuse them.
4. **Achievement list**: titles and names come with C3 (`achievements.json`), written in the voice of §1.3.
5. **Translation**: English only at launch. When a language is added, the length limits in §1.4 and the layout test in C7 apply.

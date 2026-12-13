# First-Time User Experience (FTUE) — Pantheon Legends: Idle RPG

**Status:** **Approved v1.2** (handoff dry-run fixes (2026-12-13); v1.2 keeps every v1.1 decision) · 2026-12-12 (v1.1: shop and the Newcomer's Offer from Othrys Act 3, Altar moved to Act 7, by owner decision; changes in §9 applied to GDD v2.4)
**Implements:** `GDD.md` v2.2 §3 (core loop, minutes 0–3), §7.2 (unlocks), §9.6–9.9 (social, account, hints); `design/economy.md` v1.1 (tutorial Offerings, first clears)
**Feeds:** `design/strings.md` (A5: every line below has a string key), `design/ui-spec.md` (B6: hint and pointer components), `screens/` (B5), `ops/analytics-kpis.md` (D2: funnel events), `art/asset-manifest.md` (B3: cold-open assets)

This doc is the exact script for a new player's first session and the order in which every system appears afterwards. The dev machine builds the tutorial from it step by step.

---

## 1. Goals and rules

| Goal | Target |
|---|---|
| First tap on a fight | **≤ 20 s** after the age screen |
| First summon | **≤ 90 s** after first launch |
| Guided part of the tutorial | **≤ 3 min**, can't be skipped (GDD §9.9) |
| Tutorial completion | **≥ 90%** of installs (analytics funnel, §8) |
| Othrys Act 3 cleared | By minute ~15 |
| First Medusa attempt (Act 5) | In the first session or early in the second |
| Day 1 retention | ≥ 30% (soft-launch gate, GDD §15) |

**Rules**
1. **Play first, read later.** No text box longer than 2 lines and 90 characters. No screen of rules.
2. **One new system at a time** (GDD §7.2). A *system* is a new screen, currency or mode. A *control* (a button such as x100 or a speed toggle) can appear with a one-line tooltip at any time.
3. **Every new system gets exactly one guided moment:** a pointer finger plus one line, then a red dot on its button until the player opens it once. Later reminders are red dots only.
4. **No login, no permission prompts and no ads** during the tutorial. The first rewarded-ad offer appears at Summoner level 4, about Othrys Act 2 (§5).
5. **The tutorial works offline.** Nothing in it needs the server.
6. **Nothing is lost if the app closes.** Progress is saved at every checkpoint (§3).

---

## 2. The guide: Pythia, the Oracle

A guide voice is needed for the one-line hints. **Proposal: Pythia, the Oracle of Delphi** (Greek myth, public domain): a veiled priestess who sees the gods' fall and calls the player, "the Summoner", to gather new champions.

- She appears as a **64 × 64 portrait** next to hint text, never as a unit and never in combat.
- New art (made 2026-12-13): a 128 × 128 sprite `assets/units/npc_pythia.png` (comic panels and the Codex) and the 64 × 64 portrait `npc_pythia_portrait.png`. Prompt: `G-PYTHIA` in `art/prompts.md` §5.4b.
- Not a summonable unit at launch. Could become an event unit later.

---

## 3. Tutorial script (guided, about 3 minutes)

Each step is a **checkpoint**: on restart the game resumes at the start of the last unfinished step. Text lines are placeholders; final wording goes in `design/strings.md` under the listed key.

| Step | Screen | What happens | Player action | Line (key) | Event |
|---|---|---|---|---|---|
| **T0** | Boot | Logo, then loading (target < 5 s on a mid-range phone). No sign-in | — | — | `app_first_open` |
| **T1** | Age screen | Neutral birth-year picker (GDD §14). Sets the ad mode and, for under-13s, turns chat off | Pick a year, tap Continue | `ftue.age.title` | `tutorial_step(T1)` |
| **T2** | Cold open (Apsû boss arena) | Zeus, Thor, Ra and Ishtar fight 2 waves of Chaos Spawn on auto. They **cannot lose** this part | Watch ~8 s | — | `tutorial_step(T2)` |
| **T2a** | Same | Zeus reaches full Energy; the battle slows to 0.3x and a pointer appears on his card | **Tap Zeus's card** (the battle waits until they do) | `ftue.coldopen.tap_ult` "Tap a god to unleash their power!" | `first_ultimate` |
| **T2b** | Same | Zeus's ultimate clears the wave. **Tiamat rises** from the flood, a wave sweeps the screen, white flash | Watch ~6 s | — | — |
| **T2c** | Comic panels `PANEL-PROLOGUE-01`–`03` | The gods are scattered across the myths; Pythia calls the Summoner | Tap to advance (skip button hidden this first time) | `panel.prologue.01`–`03` (`.caption`, `.speech`) | `tutorial_step(T2c)` |
| **T3** | Home (Othrys A background, empty squad) | 1,000 Offerings fly into the counter. The Summon button pulses | **Tap Summon** | `ftue.summon.open` "The gods are gone. Summon new champions!" | `tutorial_step(T3)` |
| **T3a** | Summon (Standard Temple) | Only the x10 button is active | **Tap x10** | `ftue.summon.x10` | `first_summon` |
| **T3b** | Summon reveal and results | **Scripted x10** (§3.1): the 10 pulls are revealed one by one (no Summon Skip yet), the Demigod in its turn, then the results grid | Tap for each pull, then tap to continue | `ftue.summon.result` | — |
| **T4** | Squad | Pointer on **Equip Best**. All 4 slots are open | **Tap Equip Best** | `ftue.squad.equip_best` "Let the Oracle choose your best four." | `tutorial_step(T4)` |
| **T4a** | Squad | The squad fills; a one-line note on rows | Tap **Fight** | `ftue.squad.rows` "Tough fighters in front, damage and healers behind." | — |
| **T5** | Battle: Othrys Act 1 | Wave 1 plays on auto at 1x | Watch | — | `tutorial_step(T5)` |
| **T5a** | Same, wave 2 | First squad member at full Energy: slow-down and pointer, as in T2a | **Tap the glowing card** | `ftue.battle.tap_ult` | — |
| **T5b** | Same, wave 3 | Pointer on the speed button | **Tap 2x** | `ftue.battle.speed` "Speed things up!" | — |
| **T5c** | Same, waves 4–15 | Hands-off. Wave 15 is the act boss (a Minotaur Elite). **The guided part ends here** | Play | — | `tutorial_guided_done` |
| **T6** | Act 1 cleared | First-clear rewards popup: Offerings, Gold, XP Scrolls, Myth Sigils | Tap Claim | `ftue.clear.first` | `stage_clear(story)` |
| **T7** | Unit detail | Pointer: Squad → the Demigod from T3b → **Level up** (uses the XP Scrolls just earned) | **Tap Level up** | `ftue.level.up` "Stronger champions climb higher." | `tutorial_step(T7)` |
| **T8** | Home | Auto-Next and Auto-Repeat toggles appear with a tooltip; Auto-Next is turned **on**. Act 2 starts by itself | — | `ftue.auto.next` | `tutorial_complete` |

**Time budget:** T0–T1 ~15 s · T2 ~35 s · T3 ~30 s · T4 ~15 s · T5–T5b ~60 s · total guided ≈ **2 min 35 s**. Waves 4–15 of Act 1 add ~90 s at 2x, and Act 1 is tuned so a tutorial squad can't fail it.

### 3.1 The scripted x10

- **Exactly 1 T3 Demigod**, picked at random from the hook-slice Demigods (Heracles, Valkyrie, Sphinx).
- The other 9 are random T1 and T2 units from the pool, **re-rolled until all 4 roles appear** across the 10 (Guardian, Striker, Mystic, Support).
- No T4 or T5 and no shinies in this pull. It **does count toward God pity** (10 of 1,000).
- The result is **saved before the reveal plays**, so closing the app can't re-roll it.

### 3.2 Failure and edge cases

| Case | What happens |
|---|---|
| App closed during T2–T2c | Resume at T2 (the cold open replays; it's short) |
| App closed after T3a | Resume at T3b with the saved results |
| Player taps elsewhere during a pointer step | Nothing happens; the pointer pulses again after 3 s |
| Player leaves Act 1 mid-way after T5c | Allowed; Act 1 resumes from wave 1 when they return |
| Player wipes in Act 1 | Can't happen with tutorial tuning; if the simulation still produces a wipe, the wave restarts with full HP and no revive offer |
| No internet | Everything works; cloud save syncs later |
| Under 13 (from T1) | Chat stays off for the account, ads are non-personalised (GDD §8, §9.6) |
| Reinstall on the same Google account | The link prompt (§4, level 6) restores progress; before linking, a reinstall starts fresh |

---

## 4. Unlock pacing (the full order)

The GDD's unlock table (§7.2) put several systems on the same act. This order keeps **one system per moment** and fills the gaps the GDD left open (Ascension, ads, login, shop, offline chest, mail). §6 lists the resulting GDD changes.

Since 2026-12-13 systems unlock by **Summoner level** (GDD §7.2; XP from kills; fast to level 50, then steep; economy §5.3). An Othrys act gives about 70 XP, so levels 3–10 land on about the same acts as the old act points; the "about" column shows where an engaged player usually is.

| When | About | New **system** (guided moment) | New **controls** (tooltip only) |
|---|---|---|---|
| Tutorial | — | Summon, Squad + Equip Best, battle, ultimates, Leveling (T7) | 2x speed; Auto-Next and Auto-Repeat (T8) |
| Level 3 | Othrys Act 1 | — | x100 summon, auto-summon |
| Level 4 | Act 2 | **Daily quests** | Rewarded-ad offers start appearing (revive, 2x Offerings) |
| Level 5 | Act 3 (minute ~15) | **Shop and season pass**, with the **Newcomer's Offer** (one popup, then the Offer icon with its countdown) | — |
| Level 6 | Act 4 | **Social**: friends, support helpers, chat, with the **Google Play Games link prompt** | Helper picker before Story acts |
| Othrys Act 5 | — | Medusa: the formation lesson (one hint after the first wipe: "Put your toughest in front") | — |
| Level 7 | Act 6 | **Ascension** (sacrifice copies) | Auto-ultimate toggle; world chat posting |
| **Chapter 1 clear** (Kronos) | Level 9 | **Othrys Infinite** (guided right away) | — |
| Level 8 | Act 8 | **Altar of Creation** (Essence crafting) | — |
| First Infinite run ends, or next session | — | **Legend Stages** | — |
| Level 9 | Act 10 | **Skill enhancement** | — |
| Level 10 | Minutes into Othrys Infinite | **Codex and collection milestones** | — |
| Level 12 (and first Legend Crest) | Day 1–2 | **Evolution** | Inventory hint ("where to get" links) |
| Reach Chapter 2 | — | **Raid Tickets** (hint when the first one drops) | — |
| Level 30 | Day 1 (engaged), day 2–3 (casual) | **Blessings** (first Fate Threads given) | — |
| Chapter 2 clear | — | **Raid I** and **gear** | Gear Equip Best |
| Reach Chapter 3 | — | **Pets** (Act 1 boss guarantees the first egg) | — |
| Level 40 | Day 2 (engaged), day 4 (casual) | **Limited events** | — |
| Level 42 | Next session after events | **Featured Shrine** | — |
| Chapter 4 clear | — | **Raid II** | — |
| Level 50 | Day 3 (engaged), day 7 (casual) | Leaderboards (v1.1). Levels get steep from here | — |

If two unlocks fall due together (for example a level-up during a chapter clear), the second waits for the next battle end or session, so there's still **one system at a time**.

**Always-on, no guided moment:**
- **Offline chest:** appears the first time the player returns after ≥ 10 minutes away (after T8). Its first claim is when the notification permission is asked (GDD §9.7).
- **Login rewards:** the 7-day loop starts on the first day; its popup first shows at the start of the **second session**, so the first session stays clean.
- **Mail:** the icon appears with the first message.
- **Pass and events icons:** hidden until their unlock above.

### 4.1 Hint queue

- When two unlocks happen close together, the second waits in a queue.
- A queued hint fires when the player has **opened the previous system once**, or after **3 minutes**, whichever is first; never during a boss wave.
- A hint never interrupts an ultimate tap or a summon reveal.
- **Settings → "Show tips"** turns off future guided moments (red dots stay).

---

## 5. Ads and monetization in the first sessions

| Moment | Rule |
|---|---|
| Tutorial and up to level 3 | No ads, no shop, no prices shown |
| Level 4 (about Act 2) | Rewarded-ad offers appear in their normal places (revive after a wipe, 2x Offerings) |
| Level 5 (about Act 3, day 1) | Shop and season pass appear, with the **Newcomer's Offer**: one popup when it unlocks, then the Offer icon with a real 72-hour countdown. **$1.99:** a God of the player's choice, 500 XP Scrolls, 300,000 Gold, 3,000 Ore, 3 days of 3x speed and the "Laurel of the Summoner" frame (GDD §10) |
| Later | At most one offer popup per day, never mid-battle or during a boss wave or summon reveal |

---

## 6. First week beats (engaged player, 1.5 h a day)

Chapter-clear days follow `design/economy.md` §13.

| Day | Main beat | Feeling we want |
|---|---|---|
| 1 | Tutorial, Othrys Acts 1–6, first Medusa win, ~800 summons, first God likely | "I'm collecting fast" |
| 2 | Kronos falls, Othrys Infinite opens, first Legend Stage | "There's a farm and a goal" |
| 3 | First evolution (Hoplite → Champion), Ginnungagap starts, first Raid Tickets | "My units grow" |
| 4 | Level 40–50: events and Blessing builds; the steep part of the level curve begins | "Builds have depth" |
| 5 | Chapter 2 clear, **Raid I** and first gear | "New mode, new loot" |
| 6–7 | Raid gear sets, login Day 7 (30,000 Offerings), pushing Amduat | "Worth coming back tomorrow" |

---

## 7. Assets this doc needs (for B3)

- Cold open: Zeus, Thor, Ra, Ishtar (already roster units), Chaos Spawn, Tiamat's 192 × 192 boss sprite and the **Apsû boss background**. These move into the **hook slice** art batch.
- Prologue comic panels `PANEL-PROLOGUE-01`–`03` (counted in GDD §9.1's 26).
- Pythia sprite and portrait (§2), if approved.
- UI: pointer finger (animated, 4 frames), hint bubble with portrait, slow-motion vignette for T2a and T5a.

---

## 8. Funnel analytics

Every step logs `tutorial_step(step_id, seconds_since_install)`. The dashboard (D2) shows the drop-off per step.

| Watch | Alarm if |
|---|---|
| T1 → T3a | < 95% continue |
| T3a → T5 | < 95% |
| T5 → `tutorial_complete` | < 92% |
| Median time to `first_summon` | > 90 s |
| Act 3 cleared in session 1 | < 70% |
| Medusa first-attempt wipe rate | > 70% (too hard) or < 20% (lesson doesn't land) |

---

## 9. Changes to the GDD (applied when this doc is approved)

| Item | GDD now | This doc |
|---|---|---|
| Auto-Next and Auto-Repeat | Unlock after Othrys Act 2 (§9.1a) | After **Act 1** (tutorial step T8) |
| Friends, helpers, chat | Othrys Act 3 (§9, §9.6) | **Act 4**, so it doesn't land with the shop |
| Shop and season pass | Act 7 (v1.0) | **Act 3**, with the Newcomer's Offer (owner: limited offers visible on day 1) |
| Altar of Creation | Act 3 | **Act 7** |
| Google link prompt | After Act 3 | With Social at **Act 4** (and before first friend or chat use) |
| Ascension, Shop/pass, Codex | No unlock point | Acts 6, 7 and 9 |
| **All system unlocks** (owner 2026-12-13) | Story acts | **Summoner levels** (§4 table; GDD §7.2). Realm content stays on chapters |
| Legend Stages and Evolution | On Chapter 1 clear, with Infinite | Unlocked on clear, but **introduced** one after another (§4) |
| Guide character | None | **Pythia, the Oracle** (§2) |
| Comic panels | 56 | **26** (intros only, owner decision 2026-12-13; includes the 3 prologue panels) |
| §3 "Offerings from kills" | Outdated wording | "Offerings from act clears and waves" |

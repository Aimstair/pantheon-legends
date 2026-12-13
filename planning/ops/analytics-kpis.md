# Analytics and KPI Spec (D2) — Pantheon Legends: Idle RPG

**Status:** **Approved v1.0** · 2026-12-13
**Implements:** GDD v3.0 §13 (key events), §15 (validation gates), economy §14 (what to watch), C6 §4 (implementation rules)
**Tools:** Firebase Analytics with BigQuery export, Crashlytics, Play Console, RevenueCat, AdMob reports.

---

## 1. Rules

- Event names snake_case, ≤ 40 characters; ≤ 25 parameters; no personal data (no names, chat text or emails).
- Every event carries the default context set by the wrapper: `chapter_reached`, `squad_power`, `session_id`, `app_version`, `data_version`, `ff_*` flags in effect.
- Under-13 players send only the events marked **E** (essential) below (D1 §5).
- New events are added here first, then to the generated enum (C6 §4).

---

## 2. Event dictionary

### 2.1 Lifecycle and FTUE

| Event | Params | E | Notes |
|---|---|---|---|
| `session_start` / `session_end` | `length_s` (end) | E | Firebase also logs `session_start` |
| `age_screen_done` | `age_band` | E | |
| `tutorial_step` | `step` (T0…T8), `ms_since_install` | E | `design/ftue.md` steps |
| `tutorial_complete` | `ms_since_install` | E | |
| `summoner_level_up` | `level`, `hours_since_install`, `xp_source_share` (live / offline) | E | Pacing check for economy §5.3 |
| `system_unlocked` | `system`, `level` | | One per `data/unlocks.json` entry |
| `first_summon` | `count`, `best_tier` | | The guaranteed x10 |
| `account_link_prompt` / `account_linked` | `trigger` | E | |
| `update_prompt` | `kind` (soft/forced), `action` | E | |

### 2.2 Progression

| Event | Params |
|---|---|
| `stage_start` | `mode` (story/legend/infinite/raid), `stage_id`, `squad_power`, `rp`, `helper` (bool), `speed` |
| `stage_clear` | `mode`, `stage_id`, `duration_s`, `revived`, `chain_max`, `manual_ults`, `first_clear` |
| `stage_fail` | `mode`, `stage_id`, `wave`, `squad_power`, `rp`, `revive_offered`, `revive_taken` |
| `chapter_clear` | `chapter`, `days_since_install` |
| `mode_unlocked` | `system` (unlocks.json id) |
| `infinite_milestone` | `chapter`, `wave`, `first_time` |
| `raid_attempt` | `raid`, `tier`, `damage` |
| `legend_attempt` | `trial`, `stage`, `result` |
| `unit_level_up` | `unit`, `level` (sampled 1 in 10 except tier caps) |
| `evolve` | `line`, `step`, `days_since_install` |
| `ascend` | `unit`, `stars` |
| `skill_enhance` | `unit`, `skill`, `level` |
| `blessing_roll` | `mode`, `tag`, `rarity`, `kept` |
| `gear_enhance` | `rarity`, `level` |
| `pet_hatch` | `pet`, `tier`, `shiny` |
| `offline_claim` | `hours`, `ad_doubled` |
| `daily_cap_reached` | `resource` |

### 2.3 Gacha and economy

| Event | Params |
|---|---|
| `summon` | `banner`, `count`, `skip` (bool), `tiers` (counts per tier), `shinies`, `pity_before`, `pity_after` |
| `summon_cutscene` | `tier`, `skipped_at_s` |
| `altar_craft` | `unit`, `tier` |
| `release` | `tier`, `count`, `auto` |
| `currency_earned` | `item`, `amount`, `source` (batched per run) |
| `currency_spent` | `item`, `amount`, `sink` |
| `sync_rejected` | `reason`, `entries` |

### 2.4 Monetization

| Event | Params |
|---|---|
| `ad_offer_shown` | `placement` |
| `ad_watched` | `placement`, `reward`, `ad_free` |
| `ad_no_fill` | `placement` |
| `shop_view` | `tab`, `entry_point` |
| `offer_view` | `offer` (newcomer, pass), `hours_left` |
| `iap_start` / `iap_purchase` / `iap_fail` | `product_id`, `price_usd`, `currency` (Firebase also logs `in_app_purchase`) |
| `pass_tier` | `season`, `tier`, `paid` |

### 2.5 Social

| Event | Params |
|---|---|
| `friend_add` / `friend_accept` | `source` |
| `helper_borrow` | `friend` (bool), `mode` |
| `chat_send` | `channel` (dm/world) (no content) |
| `chat_report` | `reason` |
| `market_list` / `market_buy` (v1.2) | `item_kind`, `price`, `pass` |

### 2.6 Settings and quality

| Event | Params |
|---|---|
| `setting_changed` | `setting`, `value` (non-personal) |
| `battle_speed` | `speed` |
| `perf_sample` | `fps_p50`, `fps_p5`, `device_tier` (sampled 1%) |

---

## 3. Funnels

1. **FTUE:** install → `age_screen_done` → each `tutorial_step` → `tutorial_complete` → first `stage_clear` (Act 1) → Act 3 clear → Act 5 (Medusa) clear → `chapter_clear` 1. Target: ≥ 85% from install to T8; ≥ 60% reach Act 5 on day 1.
2. **Summon loop:** `stage_clear` → `summon` → `ascend` or `evolve` within the session.
3. **Ad funnel per placement:** `ad_offer_shown` → `ad_watched` (target ≥ 30% for `offerings_2x`).
4. **Purchase funnel:** `shop_view` → `offer_view` → `iap_start` → `iap_purchase`.
5. **Chapter funnel:** share of D7 players who reached each chapter (Ch 2 by day 5 engaged, economy §13).

---

## 4. KPIs and soft-launch gates (GDD §15)

| Stage | KPI | Gate |
|---|---|---|
| 0 Hook slice (web) | Clip views, demo plays, tester sign-ups | 12+ testers recruited easily |
| 1 Closed test | Minutes per day per tester | ≥ 20 min/day |
| 2 Retention soft launch (India, Philippines) | **D1 ≥ 30%, D7 ≥ 8%** | **Stop if D1 < 20% or D7 < 4%** after 2 fix cycles |
| 3 Monetization read (Canada, Australia) | **D30 ≥ 3–4%**, ARPDAU ≥ **$0.15** | Continue to global |
| Live | Crash-free ≥ 99.5%, ANR < 0.47% | Release gate (C8 §9) |

**Watch list from the economy (economy §14):**
- Share of DAU hitting the Offerings cap (target < 10%).
- Pass vs free summons at equal play time (target ≤ 1.4×).
- Day each God gets maxed (early warning for running out of goals).
- Time to first T4 evolution (target day 7–12, engaged).
- Fate Thread, Ore and Gold balances over time (rising balances mean a missing sink).
- Raid Ticket waste at the hold cap of 10.
- Revive ad take rate and no-fill rate.
- `sync_rejected` rate (< 0.5%).

**Monetization mix:** ad revenue share (expect ~60%+ in soft launch), payer conversion, Newcomer's Offer conversion within its 72 h, pass attach rate per season.

---

## 5. Dashboards

Built in Looker Studio on the BigQuery export (free tier):
1. **Daily health:** DAU, new installs, D1/D7/D30 cohorts, sessions per user, minutes per day, crash-free.
2. **FTUE funnel:** step-by-step drop-off.
3. **Progression:** chapter reached by install-day cohort; stage fail heatmap (stage × squad_power/RP).
4. **Economy:** Offerings earned vs cap by player type; summons per day; Gods per player; currency balances.
5. **Monetization:** ARPDAU (ads + IAP), ad funnels per placement, IAP funnel, pass tiers.
6. **Social and safety:** chat volume, reports per 1,000 messages, mutes and bans.

Review cadence: daily during soft launch, weekly after global launch. Every tuning change (Remote Config) is noted on the dashboards with its decision-log entry.

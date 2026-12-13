# Integrations (C6) — Pantheon Legends: Idle RPG

**Status:** **Approved v1.0** · 2026-12-13
**Implements:** GDD v3.0 §10 (monetization), §9.7 (account, push), §13 (tech plan), §14 (compliance), economy §11.7 (ads), §14 (Remote Config knobs)
**Code:** `app/lib/platform/` (ads.dart, purchases.dart, auth.dart, push.dart, analytics.dart, remote_config.dart), `functions/src/purchases.ts`, `ads_ssv.ts`

---

## 1. Accounts to create (owner, before the dev machine starts)

| Service | Account / project | Notes |
|---|---|---|
| Google Play Console | Developer account (personal or organisation) | A new personal account needs the 12-tester, 14-day closed test (C8 §6) |
| Firebase | Project `pantheon-legends-prod`, plus `pantheon-legends-dev` | Blaze plan with budget alerts at $50 / $200 / $500 (GDD §13.1) |
| Google Cloud | Same projects | Play Integrity API enabled for App Check |
| AdMob | App "Pantheon Legends (Android)" linked to Firebase | Rewarded ad units only (§2) |
| RevenueCat | Project "Pantheon Legends", Android app `com.aimteralabs.pantheonlegends` | Play service-account credentials for receipt validation |
| Play Games Services | Game project linked to the app | For sign-in (and achievements later, optional) |
| Domain + hosting | `aimstair.app/pantheonlegends` (static pages; Firebase Hosting or the domain's own host) | `/privacy`, `/terms`, `/delete`, `/support` (D1 §12); support email aimteralabs@gmail.com |

Secrets (service-account keys, RevenueCat webhook secret) live in Google Secret Manager and CI secrets, **never in the repo** (C8 §4).

---

## 2. Ads (AdMob, `google_mobile_ads`)

**Rewarded only.** No interstitials, no banners (GDD §10). Every ad is opt-in behind a "Watch" button.

| Placement id | Ad unit name | Per day | Reward (economy §11.7) | Ad-Free Pass |
|---|---|---|---|---|
| `offerings_2x` | `rw_offerings_2x` | 3 | 2x farmed Offerings for 30 min (counts toward cap) | **Still needs the ad** |
| `offline_2x` | `rw_offline_2x` | 1 | Doubles the offline chest | Auto-claimed |
| `extra_chest` | `rw_extra_chest` | 3 | 30 min of best-wave Gold, XP, Ore | Auto-claimed |
| `revive` | `rw_revive` | 1 per act/run | Revive (GDD §9.1) | Instant |
| `legend_attempt` | `rw_legend_attempt` | 1 per line | +1 Legend attempt | Auto-claimed |
| `ore_2x` | `rw_ore_2x` | 2 | 2x Ore for 30 min | Auto-claimed |

- **Server-side verification (SSV):** AdMob calls `adsSsv` (HTTPS function) with the signed reward callback; the function verifies the signature with Google's public keys and records `{uid, placement, serverDay}`. A reward that grants Offerings (`offerings_2x`) or doubles the offline chest is applied **only** after SSV succeeds. Other rewards apply on the client callback and are reconciled on sync.
- **No fill / offline:** the revive is free (GDD §9.1); other placements show "No ad available right now".
- **Consent:** Google UMP SDK shows the consent form where required (EEA, UK, and as the law requires). Ads requested with `npa=1` (non-personalised) when consent is refused or the age screen says under 16; **under 13: no personalised ads, child-directed tag on, limited data** (D1 §5).
- **Country switch:** Remote Config `ff_offering_ads_<CC>` turns the `offerings_2x` placement off per country (GDD §14).
- **Mediation:** not at launch; add AdMob mediation (AppLovin, Unity, Meta) after soft launch if fill is low.
- **Test ads:** debug builds use Google's test ad unit ids; real ids only in release (C8 §5).

---

## 3. In-app purchases (RevenueCat, `purchases_flutter`)

### 3.1 Products (Play Console ids = `data/shop.json` ids)

| Product id | Type (Play) | Price (USD base, regionalised) | Grants |
|---|---|---|---|
| `pl_ad_free` | One-time (non-consumable) | 4.99 | Ad-Free Pass |
| `pl_pass_s1` | One-time (non-consumable), one per season | 4.99 | Pilgrimage Pass paid track, Season 1 (new id per season: `pl_pass_s2`, …) |
| `pl_newcomer` | One-time | 1.99 | Newcomer's Offer (God choice, 500 XP Scrolls, 300K Gold, 3K Ore, 3 days 3x, frame); shown 72 h from Summoner level 5 |
| `pl_supporter` | One-time | 2.99 | Founder frame, title, 200 Ichor |
| `pl_ichor_60` / `_330` / `_700` / `_1500` | Consumable | 0.99 / 4.99 / 9.99 / 19.99 | Ichor |
| `pl_offerings_20k` / `_110k` / `_240k` / `_500k` | Consumable | 0.99 / 4.99 / 9.99 / 19.99 | 20,000 / 110,000 / 240,000 / 500,000 Offerings; no limit; outside the daily farming cap; hidden where `ff_offering_packs_<CC>` is false |
| `pl_skin_<id>` | One-time | 2.99–4.99 | A skin (or buy with Ichor in game) |

- **RevenueCat entitlements:** `ad_free`, `pass_s1` (…), `supporter`, `skin_<id>`, `newcomer`. Ichor and Offerings packs are consumables with no entitlement.
- **Granting:** RevenueCat sends the **webhook** to `purchaseWebhook` (HTTPS function, shared secret). The function maps the product to `data/shop.json` grants and calls `wallet.grant(source: purchase)` (C5 §2), idempotent by RevenueCat transaction id. The client never grants a purchase itself; it waits for the server (a spinner, then the reward popup).
- **Restore purchases** button in Settings → Purchase history; entitlements also restore on login.
- **Refunds and chargebacks:** the webhook's `CANCELLATION`/`REFUND` events revoke entitlements (skin, pass perks, ad-free) and deduct remaining unspent Ichor; items already used are not clawed back (simple and fair; logged for fraud review).
- **Prices:** set in Play Console with Google's regional pricing templates; the shop shows the store's localised price string, never a hard-coded one.

### 3.2 Pass seasons
Each season is a new one-time product. Perks are active while `now < seasonEnd` for that season's entitlement. Season dates come from `rewards.pass.seasons` plus Remote Config `pass_season_start_utc` (§5).

---

## 4. Analytics (Firebase Analytics)

Full event dictionary, funnels and KPIs are in **D2** (`ops/analytics-kpis.md`). Implementation rules:
- One wrapper, `Analytics.log(EventName, params)`, with an enum of event names generated from D2; free-form names are a lint error.
- Parameters ≤ 25 per event, names snake_case, values non-personal.
- **Under-13 players:** analytics collection limited to essential events (D1 §5); `setAnalyticsCollectionEnabled` respects consent.
- User properties: `chapter_reached`, `payer_tier` (none/minnow/dolphin/whale by lifetime spend band), `ad_free`, `pass_active`, `age_band`, `install_cohort_week`.
- **Crashlytics** on in release builds with non-fatal logging for server errors (C1 §12).
- BigQuery export enabled (free tier) for the soft-launch dashboards (D2 §5).

---

## 5. Remote Config keys

Defaults ship in `app/assets/remote_config_defaults.json` (generated from this table). Balance overrides use the C3 JSON path as the key, prefixed `data.`.

| Key | Type | Default | Purpose |
|---|---|---|---|
| `min_version_code` | int | build's own | Force update below this (C8 §7) |
| `recommended_version_code` | int | build's own | Soft update prompt below this |
| `maintenance` | bool / message key | false | Shows a maintenance screen |
| `ff_events` | bool | false | Limited events (v1.1) |
| `ff_leaderboards` | bool | false | v1.1 |
| `ff_market` | bool | false | Marketplace (v1.2) |
| `ff_world_chat` | bool | true | Kill switch for world chat |
| `ff_newcomer_offer` | bool | true | |
| `ff_offering_ads_<CC>` | bool | true | Per-country switch for the Offerings ad (GDD §14) |
| `ff_market_paid_items_<CC>` | bool | true (false for BE, NL) | Region switch for paid-item trading (GDD §9.11) |
| `ff_offering_packs_<CC>` | bool | true (false for BE, NL; BR for under-18s) | Region switch for the Offerings packs (GDD §10, §14) |
| `pass_season` / `pass_season_start_utc` | int / string | 1 / launch date | Current season |
| `featured_banner` / `featured_rotation_start_utc` | string | from `gacha.json` | Featured God override |
| `data.<path>` | number | value in `data/*.json` | Balance override, e.g. `data.economy.offerings.wave_value.base` |
| `data_overrides_version` | string | "" | Logged with every session for analysis |

**Rules:** overrides are applied once at startup and on the next cold start (never mid-session, so a battle can't change rules midway). The server reads the **same** Remote Config template (Admin SDK) so caps and payouts match. Every override change is a decision-log entry.

---

## 6. Authentication

- **First launch:** `FirebaseAuth.signInAnonymously()`; the server creates `players/{uid}` on the first callable.
- **Google Play Games link:** prompted at Summoner level 6 and before first social use (GDD §9.7). Uses the Play Games sign-in to get a server auth code → `PlayGamesAuthProvider.credential` → `linkWithCredential`. Same uid, so nothing migrates.
- **Already-linked account on a new device:** signing in with Play Games restores the uid. If the device's guest uid has progress, ask which save to keep (show both: chapter, units, last played) and discard the other after confirmation.
- **Guests can't** use friends, helpers, chat or the Marketplace (GDD §9.7, §9.11).

---

## 7. Push notifications

| Category | Source | Rule (GDD §9.7) |
|---|---|---|
| Offline chest full | **Local** notification scheduled at `lastActive + cap` | Max 1/day |
| Daily reminder | **Local**, 19:00 local time if the player hasn't played that UTC day | Max 1/day |
| Events and Raids | **FCM** topic `events_en`; Raid Tickets at cap → local | Max 1/day |
| Social | **FCM** to the player's token (DMs real time; borrow digest daily) | DM real time; digest 1/day |

- Android 13+ permission asked **after the first offline-chest claim**, with a short explanation (never at first launch).
- Quiet hours 22:00–08:00 local; at most 3 non-DM notifications a day (client-side scheduler + server checks timezone offset stored in profile).
- Each category toggled in Settings; tokens stored in `players/{uid}.fcm` and removed on sign-out or deletion.

---

## 8. Play Games, reviews, updates

- **In-app review:** `in_app_review` after the first God-tier pull or first chapter-boss clear, never after a loss or near the shop (store listing §5).
- **In-app updates:** `in_app_update` flexible flow for a soft update, immediate flow when below `min_version_code` (C8 §7).
- **Play Integrity** via Firebase App Check on every callable function and on Firestore.

---

## 9. Social backends

- **Friends:** `friends/{uid}/list/{friendUid}` with status (pending, accepted, blocked); max 50. Recommended players: a daily-rebuilt list of active players near the same chapter.
- **Helpers:** `helperBorrow` checks once per friend per day; non-friend helpers capped at the borrower's level + 10; awards Friendship Points (lender +10 per borrow, cap 300/day).
- **Chat:** Realtime Database rooms `chat/world_en/{room}` (capped at 500 active readers per room, new rooms opened automatically) and `dm/{pairId}`. All sends go through `chatSend` (filter: profanity and slur list, links and phone numbers blocked, 1 message per 5 s, posting from Summoner level 7). Report, block, mute; auto temporary mute after 3 reports in 24 h; moderation queue in Firestore `reports/` reviewed by the owner (D1 §6).

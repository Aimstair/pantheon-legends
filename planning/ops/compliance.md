# Compliance Pack (D1) — Pantheon Legends: Idle RPG

**Status:** **Approved v1.0** · 2026-12-13 · a one-hour lawyer review is still due before global launch (GDD §14)
**Implements:** GDD v3.0 §14 (checklist), §9.6 (chat safety), §9.7 (account), §9.9 (deletion, support), §9.11 (Marketplace), §10 (monetization); store listing D3
**Not legal advice.** These are working drafts for the developer and the reviewing lawyer.

---

## 1. Product facts the answers depend on

| Fact | Value |
|---|---|
| Developer | Aimtera Labs · app id `com.aimteralabs.pantheonlegends` |
| Support and pages | aimteralabs@gmail.com · `https://aimstair.app/pantheonlegends/privacy` · `/terms` · `/delete` · `/support` |
| Audience | General audience, **not directed at children**; designed for 13+; neutral age screen at first launch |
| Accounts | Guest (Firebase anonymous) at first launch; optional Google Play Games link |
| Random items | Summons, Blessing rolls and egg hatches are random. **Offerings (the summon currency) are sold directly** in 4 cash packs (owner decision 2026-12-13), so summons are **paid random items**. Blessing rolls and eggs stay earned only. The pass's 3x speed also speeds up earning; from v1.2 paid-track items can be sold for Offerings |
| Purchases | Ichor (premium currency, cosmetic), skins, Ad-Free Pass, Pilgrimage Pass, Supporter pack, Newcomer's Offer (C6 §3.1) |
| Ads | Rewarded only, opt-in; no interstitials or banners; AdMob |
| User interaction | Friend DMs and world chat (text and emotes), friend requests, helper profiles |
| Data processors | Google (Firebase, AdMob, Play), RevenueCat |
| Server region | Singapore (`asia-southeast1`) |

---

## 2. Loot-box and gambling rules by market

| Market | Rule | Our position | Action |
|---|---|---|---|
| **Global (Google Play)** | Odds disclosure for random items bought directly or indirectly | Odds, per-unit rates and pity always shown (C5 §6) | Odds screen on summon, Blessing and egg screens; odds link on the Offerings tab |
| **Belgium** | Paid loot boxes treated as gambling | Offerings packs make summons paid random items | **Not released in Belgium** (owner decision 2026-12-13: small market, not worth the risk). Exclude it in Play Console country availability |
| **Netherlands** | Paid and tradable loot-box contents have been treated as gambling | Offerings packs make summons paid random items | `ff_offering_packs_NL = false`, `ff_market_paid_items_NL = false` |
| **Brazil** | 2024–25 law restricts loot boxes for minors (ECA Digital) | Paid summons via packs | Offerings packs and paid-item trading hidden for under-18s (age screen); review before Brazil opens |
| **South Korea** | Probability disclosure required for paid random items (Game Industry Promotion Act, since March 2024) | Not a launch market; we disclose anyway | If Korea opens: Korean odds page, item-level probabilities, notify KGRB format |
| **China** | Strict rules, licensing | Not a market | Not released |
| **Australia** | Classification: in-game purchases linked to chance → minimum **M**; simulated gambling → R18+ | Expect **M** | Answer IARC conservatively; read the Classification Board FAQ before the Canada/Australia phase (D3 §8) |
| **UK / EU consumer law** | Fair pricing, clear premium-currency prices, no pressure on minors | One premium currency with real-money prices; no countdown pressure except the real 72-h Newcomer window | Shop shows store prices; no fake timers |

**Marketing rule (GDD §14, D3 §1):** never claim "no pay-to-win", "can't buy power" or "you can't buy summons".

---

## 3. IARC questionnaire (Play Console content rating)

Answer truthfully and conservatively. Expected results: **PEGI 12**, **ESRB Teen**, **USK 12**, **Australia M**, **IARC 12+** (fantasy violence, user interaction, in-game purchases).

| Question area | Answer |
|---|---|
| Violence | Yes: fantasy violence against fantasy creatures and humanoid figures, pixel art, no blood or gore, no realistic weapons focus |
| Fear, horror | Mild: undead and monsters in a stylised pixel style |
| Sexuality, nudity | No |
| Language | No (chat is user-generated, see interaction) |
| Drugs, alcohol, tobacco | No |
| Gambling | **No real-money gambling.** Simulated gambling: no casino games |
| **Random items / loot boxes** | **Yes, the game contains randomised items, and they can be bought:** Offerings packs buy summons directly; the pass's 3x speed also speeds up earning them. From v1.2 paid items can be traded for the earned currency. Answer that in-game purchases **include random items**, so the store shows "In-app purchases (includes random items)" |
| Users interact | **Yes:** chat (DMs and world chat), friend requests. Moderation: filter, report, block, mute |
| Shares location | No |
| Digital purchases | Yes |
| Personal info shared with other users | Display name, avatar, Support unit, progress |

Re-answer when: the Marketplace opens (v1.2), PvP opens, or any purchase changes.

---

## 4. Data Safety form (Play Console)

| Data type | Collected | Shared | Purpose | Optional? |
|---|---|---|---|---|
| **User IDs** (Firebase uid, Play Games id) | Yes | No | App functionality, account management, fraud prevention | Required |
| **Device or other IDs** (advertising id, Firebase installation id) | Yes | **Yes** (AdMob) | Advertising, analytics, fraud prevention | Ads personalisation optional (consent) |
| **App interactions** (progress, sessions, events) | Yes | No | Analytics, app functionality | Required |
| **In-app messages** (chat) | Yes | No | App functionality (chat), safety moderation | Optional (chat can be turned off) |
| **Other user-generated content** (display name) | Yes | No | App functionality | Required (a generated default name) |
| **Purchase history** | Yes | No | App functionality (entitlements), analytics | Only if buying |
| **Crash logs, diagnostics** | Yes | No | Analytics (stability) | Required |
| **Approximate location** | No (country from store/IP only for regional rules, not stored as location) | — | — | — |
| Email, phone, contacts, photos, health, financial info | **No** | — | — | — |

- **Encrypted in transit:** yes (TLS).
- **Deletion:** users can request deletion in the app and on the web (§7).
- **Families policy:** not enrolled (not child-directed).

---

## 5. Age screen logic (neutral age gate)

Shown once at first launch, before any data beyond essentials is collected. Neutral wording, year of birth (and month for the boundary years), no hint about which answer unlocks what.

| Age band | Ads | Analytics | Chat | Purchases |
|---|---|---|---|---|
| **Under 13** | AdMob `tag_for_child_directed_treatment = true`, non-personalised, no ad id use | Essential events only; ad id collection off | **Off, can't be enabled** | Allowed through Play (Google family controls apply); spend reminders shown |
| **13–15** | Non-personalised (`npa=1`) | Normal, no ad personalisation | On; can be disabled | Allowed |
| **16+** | Personalised only with consent (UMP where required) | Normal | On | Allowed |

- The answer is stored on the server (`ageBand`) and can't be changed by the player afterwards (support can correct it with proof).
- Under-16 limits on ads follow the GDD (§14); the stricter EEA age of digital consent (up to 16) is covered by the same band.

---

## 6. Chat safety (Google Play user-generated content policy)

| Requirement | Implementation (C6 §9) |
|---|---|
| Terms that ban abuse, accepted before posting | First chat open shows the community rules with Accept |
| Filtering | Server-side profanity and slur filter; links and phone numbers blocked |
| Reporting | Report on every message and profile (reasons: abuse, spam, cheating, real-money trading, other) |
| Blocking and muting | Block (hides both ways), mute list |
| Moderation | Auto temporary mute after 3 reports in 24 h; review queue (`reports/`) checked by the owner at least daily during soft launch; escalating bans (24 h → 7 days → permanent) |
| Minors | Chat off for under-13s; anyone can turn chat off in Settings |
| Spam | World chat posting from Summoner level 7; 1 message per 5 s; new accounts read-only |
| Records | Reported messages kept 90 days for review; other chat kept 30 days |

---

## 7. Account deletion

- **In app:** Settings → Account → Delete account → confirm (shows what is deleted) → 7-day grace period, cancel by logging in.
- **On the web:** `https://aimstair.app/pantheonlegends/delete` (a form taking the player id shown in Settings and a confirmation through the linked Google account or a support ticket for guests).
- **What's deleted:** profile, progress, inventory, chat history, friends, helper snapshot, push tokens, Auth user. **Kept:** purchase records held by Google and RevenueCat (legal and tax), anonymised analytics, Marketplace transaction records anonymised (v1.2).
- Play Console's "Account deletion" field points to the web page.

---

## 8. Privacy policy (draft outline for the lawyer)

Hosted at `https://aimstair.app/pantheonlegends/privacy`. Plain English, short sections:
1. **Who we are:** Aimtera Labs, the developer of Pantheon Legends. Contact: aimteralabs@gmail.com.
2. **What we collect:** the table in §4, in plain words.
3. **Why:** run the game and your account, sync your progress, prevent cheating and fraud, show rewarded ads you choose to watch, understand how the game is played, keep chat safe.
4. **Ads:** AdMob; personalised only with consent and never for under-16s; how to opt out.
5. **Who we share with:** Google (Firebase, AdMob, Play), RevenueCat, as processors; law enforcement only when legally required. We don't sell personal data.
6. **Children:** not directed at children; the age screen limits data and turns chat off for under-13s; parents can request deletion.
7. **Where data is stored:** Google Cloud in Singapore; international transfer safeguards (standard contractual clauses).
8. **How long:** account data until deletion; chat 30 days (reported 90); analytics per Firebase defaults (14 months).
9. **Your rights:** access, correction, deletion, objection, data portability (GDPR, UK GDPR, CCPA/CPRA, India DPDP Act, Philippines Data Privacy Act); how to exercise them.
10. **Security:** encryption in transit, access controls.
11. **Changes:** notice in game and on this page.

## 9. Terms of service (draft outline)

Hosted at `https://aimstair.app/pantheonlegends/terms`:
1. Licence to play; the game is provided as is; we may change or end it with notice.
2. Accounts: one per person; guests can lose progress without a linked account.
3. **Virtual items** (Offerings, Ichor, units, skins) are a licence, not property; no cash value; **no real-money trading** of accounts or items (Marketplace trades are in-game only).
4. Purchases: through Google Play; refunds per Play policy; chargebacks may revoke items.
5. Rules of conduct: no cheating, bots, exploits, harassment, hate speech, spam, impersonation.
6. Enforcement: warnings, mutes, suspensions, bans; appeals by email.
7. User content (names, chat): you keep ownership; you give us a licence to display and moderate it.
8. Odds and random items: odds are shown in game.
9. Liability limits, governing law (to be set by the lawyer for the developer's country), dispute resolution.
10. Contact.

---

## 10. Compliance checklist (each release)

- [ ] Offerings packs: odds link on the Offerings tab, region switch set (BE, NL, BR under-18), store shows "In-app purchases (includes random items)"
- [ ] Wall audit: no paid path (other than Offerings packs) into unit copies, Essence, evolution materials, Raid Tickets, Event Points, limited units, eggs, Beast Spirit or Fate Threads, except the approved Newcomer's Offer items (C5 §2; CI `T-WALL-*`)
- [ ] Odds, pity counter and the 0.01% shiny odds visible; Blessing and egg odds visible
- [ ] Store listing and ads free of "no pay-to-win"-type claims
- [ ] Rewarded ads opt-in behind a Watch button; no interstitials or banners
- [ ] Age screen bands applied (ads, analytics, chat)
- [ ] Country switch for the Offerings ad ready (`ff_offering_ads_<CC>`)
- [ ] Ichor priced in real money in the shop; purchase history in Settings
- [ ] Chat safety tools working; moderation queue staffed
- [ ] Privacy policy, terms and deletion page live and linked in Settings and the store
- [ ] Data Safety and IARC answers match the current SDKs and features
- [ ] **v1.2 only:** Marketplace region switch (BE, NL, BR under-18), IARC re-answered, terms ban real-money trading, lawyer sign-off

---

## 11. Owner inputs needed before submission

1. ~~Support email and website~~ **Set (2026-12-13):** support aimteralabs@gmail.com; pages at `https://aimstair.app/pantheonlegends/privacy`, `/terms`, `/delete` and `/support`. Domain spelling confirmed by the owner.
2. **Developer's legal country and address** (Play Console shows it; the terms' governing law depends on it).
3. **Lawyer review** booked before global launch (one hour, GDD §14).

---

## 12. Public pages

| Page | URL | Linked from |
|---|---|---|
| Privacy policy | `https://aimstair.app/pantheonlegends/privacy` | Play Console (App content, store listing), Settings → About, age screen |
| Terms of service | `https://aimstair.app/pantheonlegends/terms` | Settings → About, first chat open, shop footer |
| Account deletion | `https://aimstair.app/pantheonlegends/delete` | Play Console (Account deletion), Settings → Account |
| Support | `https://aimstair.app/pantheonlegends/support` (form or mailto aimteralabs@gmail.com) | Settings → Support, store listing contact |

- The store listing's contact email is **aimteralabs@gmail.com**; Play shows it publicly.
- All four pages must be live before the closed test starts (Play reviews the privacy and deletion URLs).

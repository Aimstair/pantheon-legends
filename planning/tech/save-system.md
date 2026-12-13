# Save System (C4) — Pantheon Legends: Idle RPG

**Status:** **Approved v1.0** · 2026-12-13
**Implements:** GDD v3.0 §13 (server-owned economy with a local cache), §9.9 (clock-cheat protection, daily reset, offline rewards), §9.11 (Marketplace foundations), economy §3.2 and §12 (daily caps)
**Read with:** C1 architecture §7 · C5 gacha and currency · C3 data (ids)

---

## 1. Model in one paragraph

The **server owns** currencies, inventory, units, pets, gear, pity, caps and the Marketplace. The **phone keeps a full cache** so battles, idle farming, Story progress, levelling, Ascension, evolution and squad changes work offline. Everything the phone does offline goes into an **outbox**. On reconnect the outbox is sent as **one sync bundle**; the server replays it against its own state, checks earnings against the daily caps and server time, and returns the confirmed state. Honest play is never trimmed. Summons, Blessing rolls, egg hatches, shop, claims, social and Marketplace are **online only** and change server state directly.

---

## 2. Documents (Firestore)

All under `players/{uid}/`. Few, large documents keep reads and writes cheap (GDD §13.1).

| Document | Contents | Written by |
|---|---|---|
| `players/{uid}` | `schema`, `createdAt`, `name`, `avatar`, `frame`, `title`, `support` (unit id), `ageBand`, `region`, `linked` (google), `flags` | client (cosmetic fields), server |
| `state/econ` | `wallet` {item: amount}, `materials` {sigil.greek: n, …}, `caps` {day, offerings, sigils{}, relics{}, dust, tickets, eggs, beast, passXp}, `pity` {god: n}, `lastSyncAt`, `syncSeq`, `serverDay`, `stats` (lifetime counters) | server only |
| `state/roster` | `units` {instanceId: Unit}, `pets` {instanceId: Pet}, `gear` {instanceId: Gear}, `nextInstanceId` | server only |
| `state/progress` | Story (cleared acts, best D), Infinite best waves per chapter, Legend clears and attempts today, Raid best tiers, unlocks, FTUE step, codex, collection, achievements, quests (today/week), login loop day, pass (season, xp, claimed tiers, paid) | server only |
| `state/settings` | Audio, battle speed, auto toggles, notifications, battery saver, text size, reduce flashing, summon skip on/off, cutscene setting, chat on/off | client |
| `summons/ring` | Last 200 summon results (ring buffer) and pity history | server only |
| `mail/{id}` | Mail items (rewards, notices), 30-day expiry | server only (client marks read) |
| `snapshots/{uid}` (top level) | Support helper snapshot (C2 §8) | server, on support change and on sync |

**Firestore rules:** clients may read their own `players/{uid}` and `state/*`, write only `state/settings` and the cosmetic fields of `players/{uid}`. Everything else is written by Cloud Functions with the Admin SDK.

### 2.1 Object shapes (pl_protocol, freezed)

```text
Unit    { iid, id, level, xp, ascension(0-5), shiny, skills{ult, passive}, blessing{id, locked}|null,
          gear{head, body, arm}: iid|null, locked, origin(summon|altar|event|season|paid|tutorial), acquiredAt }
Pet     { iid, id, level, ascension, shiny, locked, origin }
Gear    { iid, set, slot, rarity, main{stat, value}, enhance(0-10), stars(0-5), subs[{stat, value}], skill|null, locked, equippedOn|null }
```

- `iid` (instance id) is a server-assigned integer, unique per player. Duplicate copies are separate instances (GDD §6.3).
- `origin: paid` marks the Newcomer's Offer God and the paid-track season shiny: never auto-released, never Essence (GDD §6.4, §9.9).
- `tradable` is derived from content (C3 §4.1) plus `origin`; it isn't stored.

---

## 3. Local cache (phone)

- **Store:** Isar (fallback `drift`), one database `pl_cache`, collections mirroring the server documents plus `outbox`, `contentCache` (Remote Config merged content hash), `battleState` (to resume a run after the app is killed).
- **Encryption:** not needed for integrity (the server is the authority). Use Android's file-based encryption only.
- **Guest accounts** have a server record from first launch (anonymous Auth), so a guest's progress is already server-backed; linking Google keeps the same uid.
- **Hook-slice web build** (GDD §15 Stage 0) uses a **local-only** save mode with the same interfaces and no server; it's never connected to production data.

---

## 4. Versioning and migrations

- Every document has `schema: <int>`. The current schema is **1**.
- **Server-side migrations:** a function `migratePlayer(uid)` runs on the first callable from a client whose stored `schema` is older; it applies `migrations/1_to_2.ts` and so on in order, in one transaction, and writes the new `schema`.
- **Client cache migrations:** the cache is disposable. On a schema bump the client wipes the cache and re-downloads from the server (the outbox is synced first).
- **Content ids** (C3) are stable forever. Renaming or removing an id needs a migration that maps old ids to new ones in `state/roster` and `state/progress`.
- **Rule:** never ship a client that writes a schema the deployed server can't read. Server first, then client (C8 §7).

---

## 5. The outbox and sync

### 5.1 What the outbox records
Each entry is an **action** or an **earning**, appended in order with a local sequence number and the device's monotonic clock:

| Kind | Examples | Payload |
|---|---|---|
| `run` | Story act cleared or failed, Infinite run, Legend Stage | stage id, seed, runIndex, result, waves cleared, kills by type, duration (sim seconds), squad hash, inputs count |
| `idle` | Auto-Repeat and Infinite farming while open | batched `run` entries (one per finished run) |
| `offline_claim` | Opening the offline chest | claimed duration, ad doubled (bool, verified by ad SSV, C6) |
| `spend` | Level up, Ascension, evolution, skill enhance, gear enhance/reforge/salvage/ascend, pet level/salvage/sell, release, Shiny Transfer, squad change | ids, amounts |
| `cosmetic` | Avatar, frame, title | ids |

The client applies each entry to its cache immediately (optimistic), so the UI never waits.

### 5.2 When sync happens
- On app start and resume, after every finished run (debounced to at most once per 60 s), before any online-only action, and every 5 minutes while open.
- **One callable, one write:** `sync({fromSeq, entries[], clientState hash})` → the server replays entries in a transaction on `state/econ`, `state/roster`, `state/progress` (3 documents, 1 batched write).

### 5.3 What the server checks
1. **Order and replay:** `entries[0].seq == syncSeq + 1`; duplicates are ignored (idempotent by seq).
2. **Plausibility of each run:** the stage is unlocked; the run's sim duration is at least the minimum for its waves (from combat §13 pacing at the squad's Power, with margin); kill counts match the wave data; rewards are recomputed **on the server** from the stage, result and `data/*.json` (the client's numbers are never trusted).
3. **Time:** total sim time claimed since `lastSyncAt` ≤ (server now − lastSyncAt) × 3 (the 3x speed limit) + offline allowance. This is the anti-speedhack check.
4. **Caps:** farmed Offerings, Sigils, Relics, Dust, Raid Tickets, eggs, Beast Spirit and pass XP are added up to the day's cap (economy §12) by **server day** (§6). Beyond the cap, the reward is dropped and the client is told why (the UI already shows "Daily cap reached").
5. **Spends:** each spend is legal at that point in the replay (enough materials, level cap reached, 3★ for evolution, unit not locked, not the Support unit, etc.).
6. **Result:** returns the confirmed `econ`, `roster` and `progress` plus a list of rejected entries with reasons.

**Honest play is never trimmed:** caps and checks are set so a real player at 3x speed never hits a rejection except the published daily caps.

### 5.4 Conflicts
The server state wins. If a rejection changes what the player sees (for example a spend that failed after an offline replay), the client rebuilds its cache from the response and posts a mail notice ("Some offline actions couldn't be confirmed"). Rejections are logged with the reason for review (D2 `sync_rejected`).

### 5.5 Size limits
At most 500 entries per call; idle runs batch into one entry per finished run. A player offline for days syncs in pages.

---

## 6. Time, daily reset and clock cheats

- **Server time is the truth.** Every callable returns `serverNow`; the client keeps `serverOffset = serverNow − deviceNow` and uses it for timers and countdowns while online.
- **Daily reset:** 00:00 UTC for everyone (GDD §9.9). The server's `serverDay = floor(serverNow / 86,400 s)`. Caps, quests, Legend attempts, ad counts and login all key on `serverDay`.
- **Offline:** the client uses the device clock **plus the last known offset**, and the monotonic clock since the last server contact to detect jumps. If the device clock moved forward more than the monotonic clock allows, the gap isn't counted.
- **On reconnect:** offline rewards are recomputed from `lastSyncAt` and server time; rewards from a moved-forward device clock are discarded (GDD §9.9). A moved-back clock just gives nothing extra.

---

## 7. Offline rewards

Computed by `pl_econ.offline` on the client (to show the chest) and **recomputed by the server** at claim (the server's number is final):

```
hoursAway   = min((serverNow − lastActiveAt) / 3600, cap)       cap = 8 + 1 per chapter cleared, max 12
D_best      = D of the best wave in the player's best unlocked Infinite
gold, xp, ore = 150 × perWave(D_best) × hoursAway                 (economy §11.6)
offerings   = 15 × W(D_best) × hoursAway   (0 before Chapter 1 is cleared; counts toward the daily cap)
dust        = 1 × hoursAway
ad doubles everything once (verified rewarded ad, C6)
```

Never eggs, Raid Tickets, Fate Threads or Relics (economy §11.6). `lastActiveAt` is set by the server on every sync and when the app goes to background.

---

## 8. Backups, deletion and support

- **Nightly export** of `players/*` to Cloud Storage (Firestore managed export), kept 30 days. Restores are per player by an admin function.
- **Account deletion** (Settings → Delete account, and the web page, GDD §9.9): a 7-day grace period with a "cancel deletion" option on next login; then a function deletes `players/{uid}` and subcollections, the helper snapshot, chat history keys, friends links and the Auth user, and anonymises Marketplace history (v1.2). Purchase records stay with RevenueCat and Google as required by tax law.
- **Support:** Settings shows the player id (`uid` short form). Support can look a player up by it, read the last 50 sync results and summon ring, and grant compensation by mail.

---

## 9. What's online only (and why)

| Action | Why |
|---|---|
| Summons, Altar crafting, Blessing rolls, egg hatches | Random results are rolled on the server so pity and odds can't be edited (C5) |
| Shop, pass, Newcomer's Offer | Receipts are validated server-side (RevenueCat webhook, C6) |
| Quest, achievement, collection, mail, event claims | Grants earned-only currencies; the server checks completion |
| Friends, helpers, chat | Shared data |
| Marketplace (v1.2) | Two-player transactions |

The UI disables these offline with a clear reason (C1 §12).

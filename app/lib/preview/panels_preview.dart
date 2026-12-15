import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pl_content/pl_content.dart';

import '../app.dart';

/// LOCAL PREVIEW DATA for the server-owned panels and modals (Quests, Mail,
/// Chat, Profile, Helper picker) while the cloud (M6) is not built.
///
/// Quest goals, quest and bonus rewards, achievement tiers, mail rewards
/// and Friendship Points come from the real data files (rewards.json,
/// economy.json); progress, messages, player names ("player names are
/// examples", mockups 19 and 24), expiries and the player ID are sample
/// entries standing in for what the server will send. Nothing here touches
/// the save, and every action on these screens that the server owns shows
/// the offline toast instead.
///
/// Replace this provider with the server-backed one in M6.
final panelsPreviewProvider = Provider<PanelsPreview>(
  (ref) => PanelsPreview(ref.watch(gameProvider).content),
);

/// Quest panel tabs (ui-spec §6.8).
enum QuestTab { daily, weekly, achievements }

/// One quest row: the strings key with its goal, sample progress, and what
/// it pays (pass XP from the data, plus achievement grants).
class QuestRow {
  const QuestRow({
    required this.id,
    required this.key,
    required this.n,
    required this.progress,
    required this.claimed,
    required this.event,
    this.passXp = 0,
    this.rewards = const [],
  });

  final String id;

  /// Strings key with an `{n}` placeholder (`quest.*`, `achievement.*`).
  final String key;
  final int n;
  final int progress;
  final bool claimed;

  /// The game event that counts (rewards.json `event`), for Go.
  final String event;
  final int passXp;
  final List<Grant> rewards;

  bool get done => progress >= n;
}

/// The quest tab's list and its all-done bonus.
class QuestSet {
  const QuestSet({required this.rows, required this.bonus});
  final List<QuestRow> rows;

  /// The all-done bonus (rewards.json `bonus`); empty for achievements.
  final List<Grant> bonus;

  int get doneCount => rows.where((r) => r.done).length;
}

/// One mail message (ui-spec §6.9). [kind] picks the strings
/// (`mail.<kind>` sender, `.title`, `.body`).
class MailMessage {
  const MailMessage({
    required this.id,
    required this.kind,
    required this.icon,
    required this.expires,
    this.rewards = const [],
    this.args = const {},
    this.read = false,
  });

  final String id;
  final String kind;

  /// assets/icons file (32 px) for the row's icon well.
  final String icon;
  final Duration expires;
  final List<Grant> rewards;

  /// Placeholder values for the title and body strings.
  final Map<String, Object> args;
  final bool read;
}

/// One chat line (ui-spec §6.13): sample user content.
class ChatLine {
  const ChatLine({
    required this.name,
    required this.level,
    required this.avatar,
    required this.text,
    required this.ago,
  });

  final String name;
  final int level;

  /// av_* file stem under assets/ui/built (an `_40` file exists).
  final String avatar;
  final String text;
  final Duration ago;
}

/// A DM thread: the friend and the messages, newest last.
class DmThread {
  const DmThread({required this.friend, required this.lines, this.unread = 0});
  final ChatLine friend;
  final List<ChatLine> lines;
  final int unread;
}

/// A helper card (GDD §9.6): a lent unit's snapshot and its owner.
class HelperCard {
  const HelperCard({
    required this.id,
    required this.unitId,
    required this.level,
    required this.owner,
    required this.avatar,
    required this.power,
    this.usedToday = false,
  });

  final String id;
  final String unitId;
  final int level;
  final String owner;

  /// av_* file stem under assets/ui/built (an `_56` file exists).
  final String avatar;
  final int power;
  final bool usedToday;
}

/// The preview data, built from [content].
class PanelsPreview {
  PanelsPreview(this.content);

  final Content content;

  // Sample progress per row (fraction of the goal, claimed), as mockup 14:
  // claimable, under way, claimable, claimed, not started.
  static const _progress = [
    (1.0, false),
    (0.82, false),
    (1.0, false),
    (1.0, true),
    (0.0, false),
  ];

  QuestRow _row(
    int i,
    String id,
    String key,
    int n,
    String event, {
    int passXp = 0,
    List<Grant> rewards = const [],
  }) {
    final (f, claimed) = _progress[i % _progress.length];
    return QuestRow(
      id: id,
      key: key,
      n: n,
      progress: (n * f).floor(),
      claimed: claimed,
      event: event,
      passXp: passXp,
      rewards: rewards,
    );
  }

  /// The tab's rows: the pool's first `pick` goals for daily and weekly,
  /// each achievement's first tier.
  QuestSet quests(QuestTab tab) {
    switch (tab) {
      case QuestTab.daily:
      case QuestTab.weekly:
        final pool = tab == QuestTab.daily
            ? content.rewards.quests.daily
            : content.rewards.quests.weekly;
        final picked = pool.pool.take(pool.pick).toList();
        return QuestSet(
          rows: [
            for (final (i, q) in picked.indexed)
              _row(i, q.id, q.key, q.n, q.event, passXp: pool.passXpEach),
          ],
          bonus: pool.bonus,
        );
      case QuestTab.achievements:
        return QuestSet(
          rows: [
            for (final (i, a) in content.rewards.achievements.indexed)
              if (a.tiers.isNotEmpty)
                _row(
                  i,
                  a.id,
                  a.nameKey,
                  a.tiers.first.n,
                  a.event,
                  rewards: [
                    if (a.tiers.first.ichor > 0)
                      Grant(item: 'ichor', n: a.tiers.first.ichor),
                    if (a.tiers.first.fate > 0)
                      Grant(item: 'fate_thread', n: a.tiers.first.fate),
                  ],
                ),
          ],
          bonus: const [],
        );
    }
  }

  /// Sample mail; the rewards come from the data (login days 1–3, day 3
  /// alone, the invite reward).
  List<MailMessage> mail() {
    final days = content.rewards.login.days;
    final welcome = [for (final d in days.take(3)) ...d.rewards];
    final gift = days.length > 2 ? days[2].rewards : const <Grant>[];
    return [
      MailMessage(
        id: 'welcome',
        kind: 'welcome',
        icon: 'ui_mail',
        expires: const Duration(days: 29),
        rewards: welcome,
      ),
      MailMessage(
        id: 'maintenance',
        kind: 'maintenance',
        icon: 'ui_chest',
        expires: const Duration(days: 6),
        rewards: gift,
      ),
      MailMessage(
        id: 'invite',
        kind: 'invite_reward',
        icon: 'ui_social',
        expires: const Duration(days: 13),
        rewards: content.rewards.invites.reward,
        args: const {'name': 'Thalassa'},
      ),
      const MailMessage(
        id: 'season',
        kind: 'season_start',
        icon: 'ui_pass',
        expires: Duration(days: 40),
        args: {'n': 1},
        read: true,
      ),
    ];
  }

  /// Sample world chat, oldest first (mockup 19's example players).
  List<ChatLine> world() => const [
    ChatLine(
      name: 'Thalassa',
      level: 41,
      avatar: 'av_hop',
      text: 'anyone got Medusa down with no God?',
      ago: Duration(minutes: 2),
    ),
    ChatLine(
      name: 'IronHoplite',
      level: 39,
      avatar: 'av_sil1',
      text: 'yes, tank in front, Medusa petrifies the front row only',
      ago: Duration(minutes: 2),
    ),
    ChatLine(
      name: 'Nyx_Wanderer',
      level: 48,
      avatar: 'av_zeus',
      text: 'Greek x4 Glory + chain Zeus first, easy',
      ago: Duration(minutes: 1),
    ),
    ChatLine(
      name: 'Sekhmet88',
      level: 36,
      avatar: 'av_sil2',
      text: 'thx! trying now',
      ago: Duration(minutes: 1),
    ),
    ChatLine(
      name: 'Odin_Eye',
      level: 52,
      avatar: 'av_hop',
      text: 'Raid I opens after Ginnungagap, save your tickets',
      ago: Duration(minutes: 1),
    ),
  ];

  /// Sample DM threads.
  List<DmThread> dms() => const [
    DmThread(
      friend: ChatLine(
        name: 'Nyx_Wanderer',
        level: 48,
        avatar: 'av_zeus',
        text: 'borrow my Zeus for the Medusa act',
        ago: Duration(minutes: 5),
      ),
      unread: 1,
      lines: [
        ChatLine(
          name: 'Nyx_Wanderer',
          level: 48,
          avatar: 'av_zeus',
          text: 'hey, thanks for the add',
          ago: Duration(hours: 1),
        ),
        ChatLine(
          name: 'Nyx_Wanderer',
          level: 48,
          avatar: 'av_zeus',
          text: 'borrow my Zeus for the Medusa act',
          ago: Duration(minutes: 5),
        ),
      ],
    ),
    DmThread(
      friend: ChatLine(
        name: 'Thalassa',
        level: 41,
        avatar: 'av_hop',
        text: 'gg',
        ago: Duration(hours: 3),
      ),
      lines: [
        ChatLine(
          name: 'Thalassa',
          level: 41,
          avatar: 'av_hop',
          text: 'gg',
          ago: Duration(hours: 3),
        ),
      ],
    ),
  ];

  /// Friends' and recommended helpers (sample snapshots).
  List<HelperCard> helpers({required bool friends}) => friends
      ? const [
          HelperCard(
            id: 'f1',
            unitId: 'zeus',
            level: 44,
            owner: 'Nyx_Wanderer',
            avatar: 'av_zeus',
            power: 61400,
          ),
          HelperCard(
            id: 'f2',
            unitId: 'hoplite',
            level: 45,
            owner: 'Thalassa',
            avatar: 'av_hop',
            power: 52000,
          ),
          HelperCard(
            id: 'f3',
            unitId: 'valkyrie',
            level: 38,
            owner: 'IronHoplite',
            avatar: 'av_sil1',
            power: 40100,
            usedToday: true,
          ),
          HelperCard(
            id: 'f4',
            unitId: 'sphinx',
            level: 35,
            owner: 'Sekhmet88',
            avatar: 'av_sil2',
            power: 40900,
          ),
        ]
      : const [
          HelperCard(
            id: 'r1',
            unitId: 'heracles',
            level: 30,
            owner: 'Odin_Eye',
            avatar: 'av_sil1',
            power: 31200,
          ),
          HelperCard(
            id: 'r2',
            unitId: 'athena',
            level: 29,
            owner: 'Meret',
            avatar: 'av_sil2',
            power: 29800,
          ),
        ];

  /// Friendship Points a borrow pays (economy.json `friendship`).
  int get helperFp => content.economy.friendship.fpLenderPerBorrow;

  /// The server-assigned player ID (sample).
  String get playerId => '8F3K-22QX';

  /// The guest state (Google Play Games not linked).
  bool get guest => true;
}

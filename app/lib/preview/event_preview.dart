import 'package:pl_content/pl_content.dart';

/// One milestone on an event's point track.
typedef EventMilestone = ({int points, Grant reward});

/// One Event Point shop entry.
typedef EventShopEntry = ({Grant item, int cost, int stock});

/// LOCAL PREVIEW DATA for a limited event (M6, the cloud, isn't approved
/// yet, and event data files `data/events/<id>.json` come with the first
/// event, C3 §8).
///
/// This is the GDD §9.5 example event, "Trials of Olympus" with the limited
/// unit Perseus (Demigod, Striker) who evolves into Perseus, Gorgon-Slayer,
/// laid out as mockup 17. The milestone points, rewards, shop prices and
/// the player's points are sample values (the mockup marks its point values
/// as placeholders), never balance numbers: nothing here is granted or
/// saved, and every claim or purchase shows the offline toast.
class EventPreview {
  EventPreview(this.content);

  final Content content;

  /// The limited unit and its evolution (units.json ids).
  final String unit = 'perseus';
  final String evolvesTo = 'perseus_slayer';

  /// The event's comic vignette (strings.md §10.6).
  final String vignette = 'panel.ev.oly';

  /// The banner background (an Othrys scene, as on mockup 17).
  final String banner = 'assets/backgrounds/bg_othrys_a.png';

  final Duration left = const Duration(days: 12, hours: 4);

  /// The player's Event Points.
  final int points = 2481;

  final List<EventMilestone> milestones = const [
    (points: 500, reward: Grant(item: 'event_relic', n: 3)),
    (points: 1000, reward: Grant(item: 'offerings', n: 20000)),
    (points: 2000, reward: Grant(item: 'fate_thread', n: 3)),
    (points: 3500, reward: Grant(item: 'event_relic', n: 6)),
    (points: 5000, reward: Grant(item: 'unit', id: 'perseus', n: 1)),
    (points: 7500, reward: Grant(item: 'event_relic', n: 10)),
    (points: 10000, reward: Grant(item: 'unit', id: 'perseus', n: 1)),
  ];

  /// Milestones already claimed (the first three on mockup 17).
  final int claimed = 3;

  /// Event stages (Story tab) and how many are cleared.
  final int stages = 10;
  final int cleared = 3;

  final List<EventShopEntry> shop = const [
    (item: Grant(item: 'event_relic', n: 5), cost: 400, stock: 10),
    (item: Grant(item: 'fate_thread', n: 2), cost: 600, stock: 5),
    (item: Grant(item: 'offerings', n: 10000), cost: 300, stock: 20),
    (item: Grant(item: 'dust', n: 5), cost: 500, stock: 5),
    (item: Grant(item: 'xp_scroll', n: 50), cost: 150, stock: 20),
    (item: Grant(item: 'unit', id: 'perseus', n: 1), cost: 4000, stock: 1),
  ];

  UnitDef? get unitDef => content.unitById[unit];

  /// The next unreached milestone, or null when all are reached.
  EventMilestone? get next =>
      milestones.where((m) => m.points > points).firstOrNull;
}

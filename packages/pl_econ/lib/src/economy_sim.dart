// Economy model for the reference players (economy §2, §13; C7 §5). Plays a
// player day by day with the throughput model of economy §2.2 and the real
// formulas from data. The combat simulator's measured clear times replace the
// doc rates once Q14 settles the pacing.
import 'dart:math' as math;

import 'package:pl_content/pl_content.dart';

import 'rewards.dart';

/// A reference player (economy §2.1, §13).
class ReferencePlayer {
  const ReferencePlayer({
    required this.name,
    required this.activeHoursPerDay,
    required this.chapterClearDays,
  });
  final String name;
  final double activeHoursPerDay;

  /// Day each chapter is cleared (economy §13 assumptions).
  final List<int> chapterClearDays;

  static const casual = ReferencePlayer(
    name: 'casual',
    activeHoursPerDay: 0.5,
    chapterClearDays: [3, 9, 20, 40],
  );
  static const engaged = ReferencePlayer(
    name: 'engaged',
    activeHoursPerDay: 1.5,
    chapterClearDays: [2, 5, 11, 22],
  );
  static const heavy = ReferencePlayer(
    name: 'heavy',
    activeHoursPerDay: 4,
    chapterClearDays: [1, 3, 6, 12],
  );
}

/// Throughput rates from economy §2.2 (free player at 2x).
class Throughput {
  const Throughput({
    this.firstClearMinutes = 3.5,
    this.speed = 2,
    this.infiniteWavesPerHour = 900,
    this.replaysPerHour = 40,
  });

  /// Story Auto-Repeat acts per hour at 2x (economy §2.2).
  final double replaysPerHour;

  /// Story act first clear at 1x (combat §13: 3–4 min).
  final double firstClearMinutes;
  final double speed;
  final double infiniteWavesPerHour;
}

class EconomyDay {
  EconomyDay(this.day, this.xpTotal, this.chaptersCleared);
  final int day;
  final double xpTotal;
  final int chaptersCleared;
}

class EconomySim {
  EconomySim(this.content, {this.rates = const Throughput()})
    : _r = Rewards(content);

  final Content content;
  final Throughput rates;
  final Rewards _r;

  List<StoryAct> _acts(int chapter) =>
      content.waves.acts.where((a) => a.chapter == chapter).toList()
        ..sort((a, b) => a.act.compareTo(b.act));

  /// XP for finishing [a] (economy §5.1, the same rule the app pays).
  double actXp(StoryAct a, {required bool first}) => _r
      .storyActPay([for (final w in a.waves) w.d ?? 0], first: first)
      .xp
      .toDouble();

  double firstClearXp(StoryAct a) => actXp(a, first: true);

  /// Runs [days] days and returns the running XP total at the end of each.
  List<EconomyDay> run(ReferencePlayer p, int days) {
    final out = <EconomyDay>[];
    var xp = 0.0;
    var cleared = 0;
    var nextAct = 0; // index into the current chapter's acts
    var dayInChapter = 0;
    for (var day = 1; day <= days; day++) {
      var hours = p.activeHoursPerDay;
      final chapter = cleared + 1;
      if (chapter <= p.chapterClearDays.length &&
          content.waves.acts.any((a) => a.chapter == chapter)) {
        final acts = _acts(chapter);
        final start = cleared == 0 ? 0 : p.chapterClearDays[cleared - 1];
        final span = math.max(1, p.chapterClearDays[cleared] - start);
        dayInChapter++;
        // Spread the chapter's first clears evenly over its days.
        final target = (acts.length * dayInChapter / span).ceil().clamp(
          0,
          acts.length,
        );
        while (nextAct < target && hours > 0) {
          xp += firstClearXp(acts[nextAct]);
          hours -= rates.firstClearMinutes / rates.speed / 60;
          nextAct++;
        }
        if (nextAct >= acts.length) {
          cleared++;
          nextAct = 0;
          dayInChapter = 0;
        }
      }
      final frontierD = _frontierD(cleared, nextAct);
      final infinite = cleared >= 1; // unlocks.json: infinite after Ch 1
      if (hours > 0) {
        if (infinite) {
          // The rest of the active time farms Infinite at the frontier D.
          xp += hours * rates.infiniteWavesPerHour * _r.xpPerWave(frontierD);
        } else if (nextAct > 0) {
          // Before Infinite: Auto-Repeat the last cleared act.
          final act = _acts(cleared + 1)[nextAct - 1];
          xp += hours * rates.replaysPerHour * actXp(act, first: false);
        }
      }
      // Offline pays from the best unlocked Infinite (economy §11.6).
      if (infinite) {
        final away = Duration(
          seconds: ((24 - p.activeHoursPerDay) * 3600).round(),
        );
        xp += _r.offline(away, bestD: frontierD, chaptersCleared: cleared).xp;
      }
      out.add(EconomyDay(day, xp, cleared));
    }
    return out;
  }

  double _frontierD(int cleared, int nextAct) {
    final acts = content.waves.acts.toList()
      ..sort((a, b) => (a.chapter * 100 + a.act) - (b.chapter * 100 + b.act));
    final done = acts.where(
      (a) =>
          a.chapter <= cleared ||
          (a.chapter == cleared + 1 && a.act <= nextAct),
    );
    if (done.isEmpty) return 0;
    return done.last.waves.last.d!.toDouble();
  }

  /// Highest level a unit reaches with [xp] (economy §5.1 curve).
  int levelForXp(double xp, {int cap = 100}) {
    var lvl = 1;
    var need = 0.0;
    while (lvl < cap) {
      need += _r.xpToNext(lvl);
      if (need > xp) break;
      lvl++;
    }
    return lvl;
  }

  /// Total XP from level 1 to [level].
  int xpToLevel(int level) {
    var t = 0;
    for (var l = 1; l < level; l++) {
      t += _r.xpToNext(l);
    }
    return t;
  }
}

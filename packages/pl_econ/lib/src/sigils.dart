// Myth Sigil sources (economy §6.2, GDD §5.5): Story act first clears and
// replays, and that myth's Infinite. Pure rules; the app keeps the daily
// counters.
import 'package:pl_content/pl_content.dart';

/// Sigils one Story act clear grants, before the daily cap.
class StorySigils {
  const StorySigils({required this.amount, required this.usedBoost});

  /// Sigils earned.
  final int amount;

  /// This replay used one of the day's boosted replays.
  final bool usedBoost;
}

/// Sigils one Infinite run grants: [first] is one-time (uncapped), [farmed]
/// counts toward the daily cap.
class InfiniteSigils {
  const InfiniteSigils({required this.first, required this.farmed});
  final int first;
  final int farmed;
}

class SigilRulesCalc {
  SigilRulesCalc(this.content);
  final Content content;

  SigilRules get _s => content.economy.sigils;

  int get dailyCapPerMyth => _s.dailyCapPerMyth;
  int get boostedReplaysPerDay => _s.boostedReplaysPerDay;

  /// A Story act clear: first clear pays `first_clear`; a replay pays
  /// `replay_boosted` while boosted replays are left today, else `replay`.
  StorySigils storyClear({required bool first, required int boostedUsedToday}) {
    if (first) return StorySigils(amount: _s.firstClear, usedBoost: false);
    final boosted = boostedUsedToday < _s.boostedReplaysPerDay;
    return StorySigils(
      amount: boosted ? _s.replayBoosted : _s.replay,
      usedBoost: boosted,
    );
  }

  /// An Infinite run: each regular wave has `infinite_wave_chance` of one
  /// Sigil; each boss (milestone) wave reached for the first time pays
  /// `infinite_first_milestone`, and a repeat boss wave pays
  /// `infinite_boss_wave`. [random] gives uniform [0, 1) values.
  InfiniteSigils infiniteRun({
    required int wavesCleared,
    required int previousBest,
    required int bossEvery,
    required double Function() random,
  }) {
    var first = 0;
    var farmed = 0;
    for (var w = 1; w <= wavesCleared; w++) {
      if (w % bossEvery == 0) {
        if (w > previousBest) {
          first += _s.infiniteFirstMilestone;
        } else {
          farmed += _s.infiniteBossWave;
        }
      } else if (random() < _s.infiniteWaveChance) {
        farmed += 1;
      }
    }
    return InfiniteSigils(first: first, farmed: farmed);
  }

  /// What is still allowed under the per-myth daily cap.
  int underCap(int amount, {required int earnedToday}) {
    final left = _s.dailyCapPerMyth - earnedToday;
    if (left <= 0) return 0;
    return amount < left ? amount : left;
  }
}

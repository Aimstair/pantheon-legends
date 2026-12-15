// Infinite and Legend Stage rewards and gates (GDD §9.2–§9.3, economy §3,
// §6.2, §7, ftue §4). Every number comes from economy.json / stages.json /
// unlocks.json.
import 'dart:math' as math;

import 'package:pl_content/pl_content.dart';

import 'rewards.dart';
import 'unlocks.dart';

/// What an Infinite run paid, before daily caps are applied by the caller.
class InfinitePay {
  const InfinitePay({
    required this.wavesCleared,
    required this.farmedOfferings,
    required this.milestoneOfferings,
    required this.gold,
    required this.xp,
    required this.firstMilestones,
    required this.repeatMilestones,
    required this.dustFirst,
    required this.dustRepeat,
    required this.relicsFirst,
    required this.relicsRepeat,
    required this.fateThreads,
    required this.newBest,
  });

  final int wavesCleared;

  /// `W(D)` per wave, ×5 on boss waves: counts toward the daily cap.
  final int farmedOfferings;

  /// `50 × W(D)` per first-time milestone: one-time, outside the cap.
  final int milestoneOfferings;
  final int gold;
  final int xp;

  /// Milestone waves (every `boss_every`) cleared for the first time, and
  /// again.
  final List<int> firstMilestones;
  final List<int> repeatMilestones;

  /// Eternal Dust: first-time boss waves (one-time) and repeats (capped).
  final int dustFirst;
  final int dustRepeat;

  /// Myth Relics of the chapter's myth: first-time (one-time) and repeat
  /// (capped per myth).
  final int relicsFirst;
  final int relicsRepeat;
  final int fateThreads;

  /// The run beat the previous best wave.
  final bool newBest;
}

/// What finishing a Legend Stage paid.
class LegendPay {
  const LegendPay({
    required this.offerings,
    required this.crests,
    required this.fateThreads,
    required this.firstClear,
  });

  /// `legend_w × W(D)`: counts toward the daily cap.
  final int offerings;

  /// The line's Legend Crests (first clear or replay amount by stage).
  final int crests;
  final int fateThreads;
  final bool firstClear;
}

class ModeRewards {
  ModeRewards(this.content) : _r = Rewards(content);
  final Content content;
  final Rewards _r;

  EconomyFile get _e => content.economy;

  InfiniteChapter _ch(int chapter) =>
      content.stages.infinite.perChapter[chapter] ??
      (throw ArgumentError('no Infinite for chapter $chapter'));

  /// D of Infinite wave [wave] in [chapter].
  double infiniteD(int chapter, int wave) {
    final ch = _ch(chapter);
    return ch.dStart.toDouble() + ch.dPerWave * (wave - 1);
  }

  /// Waves between milestones (each boss wave is one, GDD §9.3).
  int milestoneEvery(int chapter) => _ch(chapter).bossEvery;

  /// The next milestone wave after [bestWave].
  int nextMilestone(int chapter, int bestWave) {
    final e = milestoneEvery(chapter);
    return (bestWave ~/ e + 1) * e;
  }

  /// Pays an Infinite run that cleared [wavesCleared] waves; first-time
  /// milestones are those above [previousBest] (economy §3.1, §3.3, §6.2,
  /// §7). Wipes keep what cleared waves paid.
  InfinitePay infiniteRun(
    int chapter, {
    required int wavesCleared,
    required int previousBest,
  }) {
    var farmed = 0;
    var milestone = 0;
    var gold = 0;
    var xp = 0;
    final first = <int>[];
    final repeat = <int>[];
    final every = milestoneEvery(chapter);
    for (var w = 1; w <= wavesCleared; w++) {
      final d = infiniteD(chapter, w);
      farmed += _r.infiniteWaveOfferings(w, d);
      gold += _r.goldPerWave(d);
      xp += _r.xpPerWave(d);
      if (w % every == 0) {
        if (w > previousBest) {
          first.add(w);
          milestone += (_e.offerings.infiniteFirstMilestoneW * _r.waveValue(d))
              .round();
        } else {
          repeat.add(w);
        }
      }
    }
    return InfinitePay(
      wavesCleared: wavesCleared,
      farmedOfferings: farmed,
      milestoneOfferings: milestone,
      gold: gold,
      xp: xp,
      firstMilestones: first,
      repeatMilestones: repeat,
      dustFirst: first.length * _e.dust.infiniteBossFirst,
      dustRepeat: repeat.length * _e.dust.infiniteBossRepeat,
      relicsFirst: first.length * _e.relics.infiniteFirstMilestone,
      relicsRepeat: repeat.length * _e.relics.infiniteRepeatMilestone,
      fateThreads: first.length * _e.fateThreads.infiniteFirstMilestone,
      newBest: wavesCleared > previousBest,
    );
  }

  LegendStage legendStage(String id) => content.stages.legend.stages.firstWhere(
    (s) => s.id == id,
    orElse: () => throw ArgumentError('no Legend Stage $id'),
  );

  /// Legend Stages of [chapter]'s lines, grouped by line in chapter order,
  /// stages 1–5 each.
  List<LegendStage> legendStagesOf(int chapter) {
    final lines = content.stages.chapters
        .firstWhere((c) => c.id == chapter)
        .legendLines;
    final out = <LegendStage>[];
    for (final line in lines) {
      out.addAll(
        content.stages.legend.stages
            .where((s) => s.chapter == chapter && s.line == line)
            .toList()
          ..sort((a, b) => a.stage.compareTo(b.stage)),
      );
    }
    return out;
  }

  /// Pays finishing a Legend Stage (economy §3.1, §6.2). Stages pay only on
  /// finishing (GDD §6.4).
  LegendPay legendClear(LegendStage s, {required bool first}) {
    final cr = _e.crests;
    final i = s.stage - 1;
    return LegendPay(
      offerings: _r.legendOfferings(s.d.toDouble()),
      crests: first ? cr.firstClear[i] : cr.replay[i],
      fateThreads: first ? _e.fateThreads.legendFirstClear : 0,
      firstClear: first,
    );
  }

  /// Daily attempts per line (stages.json `legend.attempts_per_day`); the
  /// rewarded-ad bonus attempt comes with ads (M6).
  int get legendAttemptsPerDay => content.stages.legend.attemptsPerDay;

  /// Applies a daily cap: how much of [amount] may still be granted.
  static int underCap(
    int amount, {
    required int earnedToday,
    required int cap,
  }) => math.max(0, math.min(amount, cap - earnedToday));

  int get dustDailyCap => _e.dust.dailyCap;
  int get relicsDailyCapPerMyth => _e.relics.dailyCapPerMyth;
}

/// Per-chapter mode gates (unlocks.json `per_chapter`, GDD §9: Infinite and
/// Legend Stages of a chapter open when that chapter is cleared).
extension ModeUnlocks on Unlocks {
  bool modeOpen(String system, int chapter, UnlockState s) {
    final e = content.unlocks.unlocks
        .where((u) => u.system == system)
        .firstOrNull;
    if (e == null || !isUnlocked(system, s)) return false;
    if (e.perChapter ?? false) return s.chaptersCleared >= chapter;
    return true;
  }
}

/// ftue §4: Legend Stages are introduced when the first Infinite run ends,
/// or at the next session after Infinite opened, whichever comes first.
bool legendIntroduced({
  required bool legendUnlocked,
  required int infiniteRunsEnded,
  required bool sessionSinceInfiniteOpened,
}) => legendUnlocked && (infiniteRunsEnded > 0 || sessionSinceInfiniteOpened);

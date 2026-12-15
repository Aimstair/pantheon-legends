// Othrys Infinite and Legend Stages over the local save (hook slice, E1 M5;
// the server economy takes over in M6, C4). Every rule is in pl_sim /
// pl_econ; every number comes from the data files.
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';
import 'package:pl_sim/pl_sim.dart';

import '../app.dart';
import '../save/modes_progress.dart';
import 'game.dart';

export '../save/modes_progress.dart';

/// Which mode a [ModeRun] plays.
enum ModeKind { story, infinite, legend }

/// What the Modes screen asks Home to run (returned through Navigator.pop).
class ModeRun {
  const ModeRun._(this.kind, this.stage, {this.legendStageId});

  factory ModeRun.story(Content content, int chapter, int act) =>
      ModeRun._(ModeKind.story, StageSpec.story(content, chapter, act));

  factory ModeRun.infinite(Content content, int chapter) =>
      ModeRun._(ModeKind.infinite, StageSpec.infinite(content, chapter));

  factory ModeRun.legend(Content content, String stageId) => ModeRun._(
    ModeKind.legend,
    StageSpec.legend(content, stageId),
    legendStageId: stageId,
  );

  final ModeKind kind;
  final StageSpec stage;
  final String? legendStageId;

  int get chapter => stage.chapter;

  /// `mode` part of the battle seed (C2 §6.1): story, infinite or legend.
  String get seedMode => kind.name;

  /// One revive per run in every mode here (GDD §9.1).
  int get revives => 1;
}

/// The player's [ModesProgress], saved inside PlayerSave.
final modesProgressProvider = Provider<ModesProgress>(
  (ref) => ref.watch(gameProvider).s.modes,
);

/// What an Infinite run granted after caps, for the result modal.
class InfiniteRewards {
  const InfiniteRewards({
    required this.waves,
    required this.offerings,
    required this.gold,
    required this.xpScrolls,
    required this.dust,
    required this.relics,
    required this.fateThreads,
    this.sigils = 0,
    this.myth = '',
    required this.newBest,
    required this.summonerLevelsGained,
  });
  final int waves;
  final int offerings;
  final int gold;
  final int xpScrolls;
  final int dust;
  final int relics;
  final int fateThreads;

  /// Myth Sigils of [myth] (economy §6.2).
  final int sigils;
  final String myth;
  final bool newBest;
  final int summonerLevelsGained;
}

/// What a Legend Stage clear granted after caps.
class LegendRewards {
  const LegendRewards({
    required this.offerings,
    required this.crests,
    required this.line,
    required this.fateThreads,
    required this.firstClear,
    required this.summonerLevelsGained,
  });
  final int offerings;
  final int crests;
  final String line;
  final int fateThreads;
  final bool firstClear;
  final int summonerLevelsGained;
}

/// UTC day key, as GameModel uses for the Offerings cap.
String modesDay(DateTime now) {
  final n = now.toUtc();
  return '${n.year}-${n.month}-${n.day}';
}

extension GameModes on GameModel {
  ModeRewards get modeRewards => ModeRewards(content);

  ChapterDef chapterDef(int chapter) =>
      content.stages.chapters.firstWhere((c) => c.id == chapter);

  // ---------------------------------------------------------------- gates

  /// Infinite of [chapter] opens when that chapter is cleared (GDD §9).
  bool infiniteOpen(int chapter) =>
      Unlocks(content).modeOpen('infinite', chapter, unlockState) &&
      content.stages.infinite.perChapter.containsKey(chapter);

  /// Legend Stages of [chapter] are unlocked (chapter cleared)…
  bool legendUnlocked(int chapter) =>
      Unlocks(content).modeOpen('legend', chapter, unlockState);

  /// …and shown once introduced (ftue §4).
  bool legendOpen(ModesProgress p, int chapter) => legendIntroduced(
    legendUnlocked: legendUnlocked(chapter),
    infiniteRunsEnded: p.infiniteRunsEnded,
    sessionSinceInfiniteOpened: p.sessionSinceInfinite,
  );

  /// Call once per app session (boot): a session that starts with Infinite
  /// already open introduces Legend Stages (ftue §4).
  void modesSessionStart(ModesProgress p) {
    if (!p.sessionSinceInfinite && infiniteOpen(1)) {
      p.sessionSinceInfinite = true;
      commit();
    }
  }

  /// A line's stages open in order: stage 1, then each after the one before
  /// is cleared (see the M5 report: order is not fixed by the docs).
  bool legendStageOpen(ModesProgress p, LegendStage st) {
    if (!legendOpen(p, st.chapter)) return false;
    if (st.stage == 1) return true;
    return content.stages.legend.stages.any(
      (x) =>
          x.line == st.line &&
          x.stage == st.stage - 1 &&
          p.legendCleared.contains(x.id),
    );
  }

  void _rollDay(ModesProgress p, DateTime now) {
    final day = modesDay(now);
    if (p.attemptsDay != day) {
      p.attemptsDay = day;
      p.legendAttempts.clear();
    }
    if (p.capsDay != day) {
      p.capsDay = day;
      p.dustToday = 0;
      p.relicsToday.clear();
      p.sigilsToday.clear();
      p.boostedReplaysToday = 0;
    }
  }

  int legendAttemptsLeft(ModesProgress p, String line, {DateTime? now}) {
    final day = modesDay(now ?? DateTime.now());
    final used = p.attemptsDay == day ? (p.legendAttempts[line] ?? 0) : 0;
    return math.max(0, modeRewards.legendAttemptsPerDay - used);
  }

  // ---------------------------------------------------------------- runs

  // ---------------------------------------------------------------- sigils

  SigilRulesCalc get sigilRules => SigilRulesCalc(content);

  /// Adds [n] Myth Sigils of [myth] to the materials.
  void _addSigils(String myth, int n) {
    if (n <= 0) return;
    final k = EvoItem.sigil(myth);
    s.items[k] = (s.items[k] ?? 0) + n;
  }

  /// Farmed Sigils under the per-myth daily cap; returns what was granted.
  int _grantFarmedSigils(ModesProgress p, String myth, int n) {
    final ok = sigilRules.underCap(n, earnedToday: p.sigilsToday[myth] ?? 0);
    p.sigilsToday[myth] = (p.sigilsToday[myth] ?? 0) + ok;
    _addSigils(myth, ok);
    return ok;
  }

  /// Sigils for a Story act clear of [chapter] (economy §6.2): first clears
  /// are one-time; replays use the day's boosted replays first and count
  /// toward the daily cap. Doesn't save; the caller commits.
  int grantStorySigils(int chapter, {required bool first, DateTime? now}) {
    final p = s.modes;
    _rollDay(p, now ?? DateTime.now());
    final myth = chapterDef(chapter).myth;
    final r = sigilRules.storyClear(
      first: first,
      boostedUsedToday: p.boostedReplaysToday,
    );
    if (r.usedBoost) p.boostedReplaysToday++;
    if (first) {
      _addSigils(myth, r.amount);
      return r.amount;
    }
    return _grantFarmedSigils(p, myth, r.amount);
  }

  ModeRun? startInfinite(int chapter) =>
      infiniteOpen(chapter) ? ModeRun.infinite(content, chapter) : null;

  /// Uses one of the line's daily attempts and returns the run, or null when
  /// the stage is locked or no attempt is left (GDD §9.2).
  ModeRun? startLegend(ModesProgress p, String stageId, {DateTime? now}) {
    final st = modeRewards.legendStage(stageId);
    final t = now ?? DateTime.now();
    if (!legendStageOpen(p, st)) return null;
    if (legendAttemptsLeft(p, st.line, now: t) <= 0) return null;
    _rollDay(p, t);
    p.legendAttempts[st.line] = (p.legendAttempts[st.line] ?? 0) + 1;
    commit();
    return ModeRun.legend(content, stageId);
  }

  int _grantOfferings(int amount, DateTime now) {
    final today = modesDay(now);
    if (s.offeringsDay != today) {
      s.offeringsDay = today;
      s.offeringsToday = 0;
    }
    final off = rewards.capped(
      amount,
      earnedToday: s.offeringsToday,
      chaptersCleared: math.max(0, s.chaptersCleared()),
    );
    s.offeringsToday += off;
    s.offerings += off;
    return off;
  }

  int _grantKills(RunResult r) {
    final lv = rewards.addSummonerXp(
      s.summonerLevel,
      s.summonerXp,
      rewards.summonerXpForKills(r.kills),
    );
    s.summonerLevel = lv.level;
    s.summonerXp = lv.xp;
    s.gold += lv.gained * content.economy.summonerLevel.rewardGoldPerLevel;
    return lv.gained;
  }

  /// Pays an ended Infinite run (economy §3.1, §3.3, §5.1, §6.2, §7): every
  /// cleared wave keeps its pay; first-time milestones are one-time, repeat
  /// Dust and Relics count toward their daily caps.
  InfiniteRewards payInfiniteRun(
    ModesProgress p,
    int chapter,
    RunResult r, {
    DateTime? now,
    double Function()? random,
  }) {
    final t = now ?? DateTime.now();
    _rollDay(p, t);
    final best = p.infiniteBest[chapter] ?? 0;
    final pay = modeRewards.infiniteRun(
      chapter,
      wavesCleared: r.wavesCleared,
      previousBest: best,
    );
    final off =
        _grantOfferings(pay.farmedOfferings, t) + pay.milestoneOfferings;
    s.offerings += pay.milestoneOfferings;
    s.gold += pay.gold;
    final scrolls = (pay.xp / content.economy.xpGold.xpScroll).floor();
    s.xpScrolls += scrolls;

    final dustRep = ModeRewards.underCap(
      pay.dustRepeat,
      earnedToday: p.dustToday,
      cap: modeRewards.dustDailyCap,
    );
    p.dustToday += dustRep;
    p.dust += pay.dustFirst + dustRep;

    final myth = chapterDef(chapter).myth;
    final relRep = ModeRewards.underCap(
      pay.relicsRepeat,
      earnedToday: p.relicsToday[myth] ?? 0,
      cap: modeRewards.relicsDailyCapPerMyth,
    );
    p.relicsToday[myth] = (p.relicsToday[myth] ?? 0) + relRep;
    p.relics[myth] = (p.relics[myth] ?? 0) + pay.relicsFirst + relRep;
    p.fateThreads += pay.fateThreads;

    final sig = sigilRules.infiniteRun(
      wavesCleared: r.wavesCleared,
      previousBest: best,
      bossEvery: modeRewards.milestoneEvery(chapter),
      random: random ?? math.Random().nextDouble,
    );
    _addSigils(myth, sig.first);
    final sigils = sig.first + _grantFarmedSigils(p, myth, sig.farmed);

    if (pay.newBest) p.infiniteBest[chapter] = r.wavesCleared;
    p.infiniteRunsEnded++;
    final lv = _grantKills(r);
    s.runIndex++;
    commit();
    return InfiniteRewards(
      waves: r.wavesCleared,
      offerings: off,
      gold: pay.gold,
      xpScrolls: scrolls,
      dust: pay.dustFirst + dustRep,
      relics: pay.relicsFirst + relRep,
      fateThreads: pay.fateThreads,
      sigils: sigils,
      myth: myth,
      newBest: pay.newBest,
      summonerLevelsGained: lv,
    );
  }

  /// Pays a finished Legend Stage (economy §3.1, §6.2). A wipe pays nothing
  /// but Summoner XP for kills (GDD §6.4); returns null then.
  LegendRewards? payLegendRun(
    ModesProgress p,
    String stageId,
    RunResult r, {
    DateTime? now,
  }) {
    final t = now ?? DateTime.now();
    final st = modeRewards.legendStage(stageId);
    final lv = _grantKills(r);
    s.runIndex++;
    if (r.outcome != RunOutcome.win) {
      commit();
      return null;
    }
    final first = !p.legendCleared.contains(stageId);
    final pay = modeRewards.legendClear(st, first: first);
    final off = _grantOfferings(pay.offerings, t);
    p.crests[st.line] = (p.crests[st.line] ?? 0) + pay.crests;
    p.fateThreads += pay.fateThreads;
    p.legendCleared.add(stageId);
    commit();
    return LegendRewards(
      offerings: off,
      crests: pay.crests,
      line: st.line,
      fateThreads: pay.fateThreads,
      firstClear: first,
      summonerLevelsGained: lv,
    );
  }
}

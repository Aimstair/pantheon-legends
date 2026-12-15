// Wave rewards, caps, levels and offline maths (economy §3, §5, §6).
// Every number comes from economy.json / stages.json / waves.json.
import 'dart:math' as math;

import 'package:pl_content/pl_content.dart';

class Rewards {
  Rewards(this.content);
  final Content content;

  EconomyFile get _e => content.economy;

  /// `W(D)`: base value of one Infinite wave (economy §3.1).
  double waveValue(double d) =>
      _e.offerings.waveValue.base * math.pow(_e.offerings.waveValue.growth, d);

  /// Infinite: W(D) per wave, ×5 on every 10th wave.
  int infiniteWaveOfferings(int wave, double d) {
    final inf = _e.offerings.infinite;
    final mult = wave % inf.bossWaveEvery == 0 ? inf.bossWaveMult : 1;
    return (inf.perWaveW * waveValue(d) * mult).round();
  }

  /// Story replay: 9 × W(D of the act's last wave).
  int storyReplayOfferings(double lastWaveD) =>
      (_e.offerings.storyReplayW * waveValue(lastWaveD)).round();

  /// Story first clear (one-time).
  int storyFirstClearOfferings(int chapter, int act) {
    final f = _e.offerings.storyFirstClear;
    final mult = f.bossActs.contains(act) ? f.bossActMult : 1;
    return (f.base * chapter * (1 + f.perAct * (act - 1)) * mult).round();
  }

  int legendOfferings(double d) =>
      (_e.offerings.legendW * waveValue(d)).round();

  /// Daily cap on farmed Offerings by highest chapter cleared.
  int dailyCap(int chaptersCleared) {
    final caps = _e.offerings.dailyCapByChaptersCleared;
    var best = caps[0] ?? 0;
    for (final e in caps.entries) {
      if (e.key <= chaptersCleared) best = math.max(best, e.value);
    }
    return best;
  }

  /// Applies the cap: returns how much of [amount] may be granted today.
  int capped(
    int amount, {
    required int earnedToday,
    required int chaptersCleared,
  }) => math.max(0, math.min(amount, dailyCap(chaptersCleared) - earnedToday));

  /// Unit XP per wave: 800 × 1.004^D.
  int xpPerWave(double d) {
    final c = _e.xpGold.perWave.xp;
    return (c.base * math.pow(c.growth, d)).floor();
  }

  /// Gold per wave: 1,200 × 1.004^D.
  int goldPerWave(double d) {
    final c = _e.xpGold.perWave.gold;
    return (c.base * math.pow(c.growth, d)).floor();
  }

  /// Gold and XP for finishing a Story act (economy §5.1): every wave's pay,
  /// plus `act_finish_waves` waves' worth again (at the act's average wave),
  /// ×`first_clear_mult` on a first clear.
  ({int gold, int xp}) storyActPay(List<num> waveDs, {required bool first}) {
    if (waveDs.isEmpty) return (gold: 0, xp: 0);
    var gold = 0;
    var xp = 0;
    for (final d in waveDs) {
      gold += goldPerWave(d.toDouble());
      xp += xpPerWave(d.toDouble());
    }
    final xg = _e.xpGold;
    final k =
        xg.actFinishWaves / waveDs.length * (first ? xg.firstClearMult : 1);
    return (gold: gold + (gold * k).round(), xp: xp + (xp * k).round());
  }

  /// XP for a unit to go from level L to L+1: 40 × L².
  int xpToNext(int level) =>
      (_e.xpGold.xpToNext.k * math.pow(level, _e.xpGold.xpToNext.exp)).round();

  /// Gold to level up: 1 Gold per XP point.
  int goldToNext(int level) => (xpToNext(level) * _e.xpGold.goldPerXp).round();

  /// Summoner level: XP to go from L to L+1 (economy §5.3, two phases).
  int summonerXpToNext(int level) {
    for (final s in _e.summonerLevel.xpToNext) {
      if (level < s.levels[0] || level > s.levels[1]) continue;
      switch (s.formula) {
        case 'linear':
          return (s.k * level).round();
        case 'base_plus_square':
          final o = level - (s.offset ?? 0);
          return ((s.base ?? 0) + s.k * o * o).round();
      }
      throw StateError('unknown formula ${s.formula}');
    }
    throw RangeError.range(level, 1, _e.summonerLevel.cap - 1, 'level');
  }

  /// Total XP from level 1 to [level].
  int summonerXpTotal(int level) {
    var t = 0;
    for (var l = 1; l < level; l++) {
      t += summonerXpToNext(l);
    }
    return t;
  }

  /// Summoner XP for kills (regular 1, Elite 5, boss 25).
  int summonerXpForKills(Map<String, int> kills) {
    var t = 0.0;
    kills.forEach((k, n) => t += (_e.summonerLevel.xpPerKill[k] ?? 0) * n);
    return t.round();
  }

  /// Adds Summoner XP; returns the new (level, xp into level, levels gained).
  ({int level, int xp, int gained}) addSummonerXp(int level, int xp, int add) {
    final cap = _e.summonerLevel.cap;
    var l = level;
    var x = xp + add;
    var g = 0;
    while (l < cap && x >= summonerXpToNext(l)) {
      x -= summonerXpToNext(l);
      l++;
      g++;
    }
    if (l >= cap) x = 0;
    return (level: l, xp: x, gained: g);
  }

  /// Offline cap in hours (economy §6): base + per chapter cleared, max.
  double offlineHours(int chaptersCleared) {
    final o = _e.offline;
    return math.min(
      o.hoursMax.toDouble(),
      (o.hoursBase + o.hoursPerChapter * chaptersCleared).toDouble(),
    );
  }

  /// Ore per wave: `0.5 × 1.006^D`, fractions accumulate (economy §8.3);
  /// boss waves and Act bosses pay ×10.
  double orePerWave(double d, {bool boss = false}) {
    final o = _e.ore;
    final v = o.perWave.base * math.pow(o.perWave.growth, d);
    return boss ? v * o.bossWaveMult : v.toDouble();
  }

  /// Adds [earned] Ore to a fractional carry; returns whole Ore to grant and
  /// the new carry (economy §8.3 "fractions accumulate").
  ({int whole, double carry}) accumulateOre(double carry, double earned) {
    final t = carry + earned;
    final w = t.floor();
    return (whole: w, carry: t - w);
  }

  /// Offline payout for [elapsed] at the best wave's D (C4 §7, economy §11.6).
  ({int gold, int xp, int ore, int dust, int offerings, Duration counted})
  offline(
    Duration elapsed, {
    required double bestD,
    required int chaptersCleared,
  }) {
    final o = _e.offline;
    final capH = offlineHours(chaptersCleared);
    final h = math.min(elapsed.inSeconds / 3600, capH);
    final waves = o.wavesPerHourGoldXpOre * h;
    final offeringsOk = chaptersCleared >= o.requiresChapterClearedForOfferings;
    return (
      gold: (goldPerWave(bestD) * waves).floor(),
      xp: (xpPerWave(bestD) * waves).floor(),
      ore: (orePerWave(bestD) * waves).floor(),
      dust: (_e.dust.offlinePerHour * h).floor(),
      offerings: offeringsOk
          ? (o.offeringsWavesPerHour * h * waveValue(bestD)).floor()
          : 0,
      counted: Duration(seconds: (h * 3600).round()),
    );
  }
}

// Infinite and Legend Stage rewards and gates (GDD §9.2–§9.3, economy §3.1,
// §3.3, §6.2, §7, ftue §4).
import 'dart:math' as math;

import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';
import 'package:test/test.dart';

import 'support.dart';

void main() {
  late Content c;
  late ModeRewards m;
  late Rewards r;
  setUpAll(() async {
    c = await content();
    m = ModeRewards(c);
    r = Rewards(c);
  });

  double w(double d) =>
      c.economy.offerings.waveValue.base *
      math.pow(c.economy.offerings.waveValue.growth, d);

  group('Infinite (economy §3.1)', () {
    test('wave D: 40 × chapter + 0.5 × (wave − 1)', () {
      expect(m.infiniteD(1, 1), 40);
      expect(m.infiniteD(2, 100), 129.5);
    });

    test('economy example: Ginnungagap wave 100 pays 131, boss wave 654', () {
      // economy §3.1 example (W(129.5) ≈ 131; ×5 on the 10th wave).
      expect(r.infiniteWaveOfferings(99, m.infiniteD(2, 100)), 131);
      expect(r.infiniteWaveOfferings(100, m.infiniteD(2, 100)), 654);
    });

    test('a run pays W(D) per cleared wave, ×5 every 10th, plus XP and '
        'Gold per wave', () {
      final p = m.infiniteRun(1, wavesCleared: 23, previousBest: 100);
      var off = 0, gold = 0, xp = 0;
      for (var i = 1; i <= 23; i++) {
        final d = m.infiniteD(1, i);
        off += (w(d) * (i % 10 == 0 ? 5 : 1)).round();
        gold += r.goldPerWave(d);
        xp += r.xpPerWave(d);
      }
      expect(p.farmedOfferings, off);
      expect(p.gold, gold);
      expect(p.xp, xp);
      expect(p.newBest, isFalse);
    });

    test('milestones every 10 waves: first time vs repeat', () {
      final p = m.infiniteRun(1, wavesCleared: 35, previousBest: 15);
      expect(p.firstMilestones, [20, 30]);
      expect(p.repeatMilestones, [10]);
      final e = c.economy;
      expect(p.dustFirst, 2 * e.dust.infiniteBossFirst);
      expect(p.dustRepeat, e.dust.infiniteBossRepeat);
      expect(p.relicsFirst, 2 * e.relics.infiniteFirstMilestone);
      expect(p.relicsRepeat, e.relics.infiniteRepeatMilestone);
      expect(p.fateThreads, 2 * e.fateThreads.infiniteFirstMilestone);
      final want =
          (e.offerings.infiniteFirstMilestoneW * w(m.infiniteD(1, 20)))
              .round() +
          (e.offerings.infiniteFirstMilestoneW * w(m.infiniteD(1, 30))).round();
      expect(p.milestoneOfferings, want);
      expect(p.newBest, isTrue);
    });

    test('economy table: first milestone 10 Dust / 5 Relics, repeat 1 / 1', () {
      final e = c.economy;
      expect(e.dust.infiniteBossFirst, 10);
      expect(e.dust.infiniteBossRepeat, 1);
      expect(e.dust.dailyCap, 40);
      expect(e.relics.infiniteFirstMilestone, 5);
      expect(e.relics.infiniteRepeatMilestone, 1);
      expect(e.relics.dailyCapPerMyth, 30);
    });

    test('a wipe on wave 1 pays nothing', () {
      final p = m.infiniteRun(1, wavesCleared: 0, previousBest: 0);
      expect(p.farmedOfferings + p.milestoneOfferings + p.gold + p.xp, 0);
      expect(p.newBest, isFalse);
    });

    test('next milestone after the best wave', () {
      expect(m.nextMilestone(1, 0), 10);
      expect(m.nextMilestone(1, 10), 20);
      expect(m.nextMilestone(1, 27), 30);
    });

    test('daily caps clamp what may still be granted', () {
      expect(ModeRewards.underCap(10, earnedToday: 35, cap: 40), 5);
      expect(ModeRewards.underCap(10, earnedToday: 40, cap: 40), 0);
      expect(ModeRewards.underCap(3, earnedToday: 0, cap: 40), 3);
    });
  });

  group('Legend Stages (economy §3.1, §6.2)', () {
    test('Othrys lines: Thermopylae then Nemea, stages 1–5', () {
      final s = m.legendStagesOf(1);
      expect(s.length, 10);
      expect(s.take(5).map((x) => x.trial).toSet(), {'thermopylae'});
      expect(s.skip(5).map((x) => x.trial).toSet(), {'nemea'});
      expect(s.take(5).map((x) => x.stage), [1, 2, 3, 4, 5]);
    });

    test('pays legend_w × W(D) and the stage Crests', () {
      final s = m.legendStage('legend_nemea_5');
      final first = m.legendClear(s, first: true);
      // economy §3.1 example: Nemea stage 5 (D 44) pays 1,728 (the doc rounds
      // W first: 24 × 72; exact 24 × W(44) rounds to 1,729).
      expect(first.offerings, closeTo(1728, 1));
      expect(first.offerings, (24 * w(44)).round());
      expect(first.crests, c.economy.crests.firstClear[4]);
      expect(first.fateThreads, c.economy.fateThreads.legendFirstClear);
      final again = m.legendClear(s, first: false);
      expect(again.crests, c.economy.crests.replay[4]);
      expect(again.fateThreads, 0);
    });

    test('Crests: first clear 2/2/3/3/5 (15 per line), replay 1/1/1/2/2', () {
      expect(c.economy.crests.firstClear, [2, 2, 3, 3, 5]);
      expect(c.economy.crests.replay, [1, 1, 1, 2, 2]);
    });

    test('5 attempts per line per day', () {
      expect(m.legendAttemptsPerDay, 5);
    });
  });

  group('gates (unlocks.json per_chapter, ftue §4)', () {
    test('Infinite and Legend of a chapter open when it is cleared', () {
      final u = Unlocks(c);
      const none = UnlockState();
      const ch1 = UnlockState(chaptersCleared: 1, chapterReached: 2);
      for (final sys in ['infinite', 'legend']) {
        expect(u.modeOpen(sys, 1, none), isFalse);
        expect(u.modeOpen(sys, 1, ch1), isTrue);
        expect(u.modeOpen(sys, 2, ch1), isFalse);
      }
      expect(u.modeOpen('nope', 1, ch1), isFalse);
    });

    test('Legend Stages are introduced after the first Infinite run ends or '
        'the next session', () {
      expect(
        legendIntroduced(
          legendUnlocked: true,
          infiniteRunsEnded: 0,
          sessionSinceInfiniteOpened: false,
        ),
        isFalse,
      );
      expect(
        legendIntroduced(
          legendUnlocked: true,
          infiniteRunsEnded: 1,
          sessionSinceInfiniteOpened: false,
        ),
        isTrue,
      );
      expect(
        legendIntroduced(
          legendUnlocked: true,
          infiniteRunsEnded: 0,
          sessionSinceInfiniteOpened: true,
        ),
        isTrue,
      );
      expect(
        legendIntroduced(
          legendUnlocked: false,
          infiniteRunsEnded: 3,
          sessionSinceInfiniteOpened: true,
        ),
        isFalse,
      );
    });
  });
}

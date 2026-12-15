import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';
import 'package:test/test.dart';

import 'support.dart';

void main() {
  late SigilRulesCalc calc;
  late SigilRules s;
  setUpAll(() async {
    final c = await content();
    calc = SigilRulesCalc(c);
    s = c.economy.sigils;
  });

  group('Story Sigils (economy §6.2)', () {
    test('a first clear pays first_clear and uses no boost', () {
      final r = calc.storyClear(first: true, boostedUsedToday: 0);
      expect(r.amount, s.firstClear);
      expect(r.usedBoost, isFalse);
    });

    test('the first boosted_replays_per_day replays pay replay_boosted', () {
      for (var used = 0; used < s.boostedReplaysPerDay; used++) {
        final r = calc.storyClear(first: false, boostedUsedToday: used);
        expect(r.amount, s.replayBoosted);
        expect(r.usedBoost, isTrue);
      }
    });

    test('later replays pay replay', () {
      final r = calc.storyClear(
        first: false,
        boostedUsedToday: s.boostedReplaysPerDay,
      );
      expect(r.amount, s.replay);
      expect(r.usedBoost, isFalse);
    });
  });

  group('Infinite Sigils (economy §6.2)', () {
    test(
      'new boss waves pay the first-time milestone, repeats the boss pay',
      () {
        final r = calc.infiniteRun(
          wavesCleared: 30,
          previousBest: 15,
          bossEvery: 10,
          random: () => 0.99, // no regular-wave drops
        );
        expect(r.first, 2 * s.infiniteFirstMilestone); // waves 20, 30
        expect(r.farmed, s.infiniteBossWave); // wave 10
      },
    );

    test('each regular wave rolls infinite_wave_chance for one Sigil', () {
      final hit = calc.infiniteRun(
        wavesCleared: 9,
        previousBest: 99,
        bossEvery: 10,
        random: () => 0.0,
      );
      expect(hit.farmed, 9);
      final miss = calc.infiniteRun(
        wavesCleared: 9,
        previousBest: 99,
        bossEvery: 10,
        random: () => s.infiniteWaveChance,
      );
      expect(miss.farmed, 0);
    });
  });

  test('farmed Sigils stop at daily_cap_per_myth', () {
    final cap = s.dailyCapPerMyth;
    expect(calc.underCap(5, earnedToday: 0), 5);
    expect(calc.underCap(5, earnedToday: cap - 2), 2);
    expect(calc.underCap(5, earnedToday: cap), 0);
  });
}

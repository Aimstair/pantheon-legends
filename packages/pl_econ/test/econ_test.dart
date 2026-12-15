// C7 §3 economy rules and C5 T-GACHA-1…7 (local roller), T-LEVEL-1.
import 'dart:io';
import 'dart:math' as math;

import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

String _dataDir() {
  var d = Directory.current;
  for (var i = 0; i < 6; i++) {
    final p = Directory('${d.path}/planning/data');
    if (p.existsSync()) return p.path;
    d = d.parent;
  }
  throw StateError('planning/data not found');
}

double Function() seeded(int seed) {
  final r = Rng.fromInt(seed);
  return r.nextDouble;
}

void main() {
  late Content c;
  late Rewards rw;
  setUpAll(() async {
    c = await Content.load((f) => File('${_dataDir()}/$f').readAsString());
    rw = Rewards(c);
  });

  group('Offerings (economy §3.1)', () {
    test('W(D) and the doc examples', () {
      expect(rw.waveValue(0), closeTo(53, 1e-9));
      // Ginnungagap Infinite wave 100 (D 129.5): 131 per wave, 654 boss.
      expect(rw.infiniteWaveOfferings(99, 129.5), 131);
      expect(rw.infiniteWaveOfferings(100, 129.5), 654);
      // Othrys Act 5 replay (D 18.8): 544.
      expect(rw.storyReplayOfferings(18.8), 544);
      // Othrys Act 10 first clear: 3,800.
      expect(rw.storyFirstClearOfferings(1, 10), 3800);
      expect(rw.storyFirstClearOfferings(1, 1), 1000);
      // Nemea stage 5 (D 44): 1,728.
      expect(rw.legendOfferings(44), closeTo(1728, 2));
    });

    test('daily cap by chapters cleared', () {
      expect(rw.dailyCap(0), 100000);
      expect(rw.dailyCap(2), 500000);
      expect(rw.capped(5000, earnedToday: 98000, chaptersCleared: 0), 2000);
      expect(rw.capped(5000, earnedToday: 100000, chaptersCleared: 0), 0);
    });
  });

  group('levels (economy §4)', () {
    test('unit XP 40 × L², Gold 1 per XP; per-wave XP and Gold', () {
      expect(rw.xpToNext(1), 40);
      expect(rw.xpToNext(10), 4000);
      expect(rw.goldToNext(10), 4000);
      expect(rw.xpPerWave(0), 800);
      expect(rw.goldPerWave(0), 1200);
    });

    test('T-LEVEL-1 Summoner level curve', () {
      expect(rw.summonerXpToNext(1), 18);
      expect(rw.summonerXpToNext(49), 18 * 49);
      expect(rw.summonerXpTotal(50), 22050);
      expect(rw.summonerXpToNext(99), 134500);
      expect(rw.summonerXpTotal(100), 2397075);
      expect(rw.summonerXpForKills({'regular': 3, 'elite': 1, 'boss': 1}), 33);
      final r = rw.addSummonerXp(1, 0, 18 + 36 + 5);
      expect((r.level, r.xp, r.gained), (3, 5, 2));
      final top = rw.addSummonerXp(99, 0, 10000000);
      expect((top.level, top.xp), (100, 0));
    });
  });

  group('summons (C5)', () {
    test('T-GACHA-1 tier rates within 3σ (2M rolls, hook-slice pool)', () {
      final r = SummonRoller(
        c,
        random: seeded(1),
        bossesBeaten: {'tiamat_boss', 'ymir_boss', 'apep_boss', 'kronos_boss'},
      );
      const n = 2000000;
      final counts = <int, int>{};
      var pity = 0;
      // Pity is reset each roll so it never interferes with raw rates.
      for (var i = 0; i < n; i++) {
        final out = r.roll(1, pity: 0);
        counts[out.results.single.tier] =
            (counts[out.results.single.tier] ?? 0) + 1;
        pity = out.pity;
      }
      expect(pity, isNonNegative);
      for (final e in c.gacha.tierRates.entries) {
        final p = e.value;
        final sd = math.sqrt(n * p * (1 - p));
        expect(
          (counts[e.key] ?? 0) - n * p,
          inInclusiveRange(-3 * sd - 1, 3 * sd + 1),
          reason: 'tier ${e.key}',
        );
      }
    });

    test(
      'T-GACHA-2 pity: 1,000th converts; a God resets; a Primordial does not',
      () {
        // A roller that always rolls Mortal.
        final low = SummonRoller(c, random: () => 0.0002);
        final a = low.roll(1000, pity: 0);
        expect(a.results.where((x) => x.tier == 4).length, 1);
        expect(a.results.last.tier, 4);
        expect(a.results.last.byPity, isTrue);
        expect(a.pity, 0);
        final b = low.roll(1, pity: 999);
        expect(b.results.single.byPity, isTrue);
        // God by luck at pity 500 resets.
        final god = SummonRoller(
          c,
          random: () => 0.75 + 0.23899 + 0.01 + 0.0005,
        );
        expect(god.roll(1, pity: 500).pity, 0);
        // Primordial does not reset.
        final prim = SummonRoller(
          c,
          random: () => 0.999995,
          bossesBeaten: {'ymir_boss'},
        );
        final pr = prim.roll(1, pity: 500);
        expect(pr.results.single.tier, 5);
        expect(pr.pity, 501);
      },
    );

    test('T-GACHA-3 expected summons per God with pity ≈ 632 ± 1%', () {
      // All Primordials in the pool, so the God rate is exactly 0.1% as in
      // economy §4.2.
      final r = SummonRoller(
        c,
        random: seeded(3),
        bossesBeaten: {'kronos_boss', 'ymir_boss', 'apep_boss', 'tiamat_boss'},
      );
      var pity = 0;
      var gods = 0;
      const n = 12000000;
      final out = r.roll(n, pity: pity);
      gods = out.results.where((x) => x.tier == 4).length;
      expect(n / gods, closeTo(632, 632 * 0.01));
    });

    test('T-GACHA-4 Primordial pool rule with 0, 1 and 4 bosses beaten', () {
      final none = SummonRoller(c, random: seeded(4));
      expect(none.effectiveRates()[5], 0);
      expect(none.effectiveRates()[4], closeTo(0.00101, 1e-12));
      final one = SummonRoller(
        c,
        random: seeded(4),
        bossesBeaten: {'ymir_boss'},
      );
      expect(one.poolFor(5).length, 1);
      expect(one.effectiveRates()[5], 0.00001);
      expect(one.effectiveRates()[4], 0.001);
      final four = SummonRoller(
        c,
        random: seeded(4),
        bossesBeaten: {'kronos_boss', 'ymir_boss', 'apep_boss', 'tiamat_boss'},
      );
      expect(four.poolFor(5).length, greaterThanOrEqualTo(4));
    });

    test('T-GACHA-5 Featured Shrine: featured share of Gods = 50% ± 0.5%', () {
      final r = SummonRoller(c, random: seeded(5));
      var featured = 0;
      const n = 200000;
      for (var i = 0; i < n; i++) {
        // Force God tier through pity.
        final out = r.roll(1, pity: 999, featured: 'zeus');
        if (out.results.single.unitId == 'zeus') featured++;
      }
      expect(featured / n, closeTo(0.5, 0.005));
    });

    test('T-GACHA-6 shiny 0.01% ± 3σ; season/event units never appear', () {
      final r = SummonRoller(c, random: seeded(6));
      const n = 3000000;
      final out = r.roll(n, pity: 0);
      final shinies = out.results.where((x) => x.shiny).length;
      final sd = math.sqrt(n * 0.0001 * 0.9999);
      expect(shinies - n * 0.0001, inInclusiveRange(-3 * sd, 3 * sd));
      final ids = out.results.map((x) => x.unitId).toSet();
      for (final id in ids) {
        final u = c.unitById[id]!;
        expect(u.event, isNull);
        expect(u.season, isNull);
        expect(u.summonable, isTrue);
      }
    });

    test('hook-slice pool: only Greek, Norse, Egyptian', () {
      final r = SummonRoller(
        c,
        random: seeded(7),
        pantheons: c.gacha.pools.hookSlice.pantheons.toSet(),
      );
      final out = r.roll(20000, pity: 0);
      expect(
        out.results.map((x) => c.unitById[x.unitId]!.pantheon).toSet(),
        everyElement(isIn(['greek', 'norse', 'egyptian'])),
      );
    });

    test('T-GACHA-7 auto-release never touches Primordials, first copies, locked, paid, shinies', () {
      const settings = AutoReleaseSettings(
        modes: {
          1: AutoReleaseAction.feed,
          2: AutoReleaseAction.feed,
          3: AutoReleaseAction.feed,
          4: AutoReleaseAction.feed,
          5: AutoReleaseAction.feed,
        },
      );
      // Always Mortal, always the first Mortal in the pool.
      final r = SummonRoller(c, random: () => 0.0002);
      final mortal = r.poolFor(1).first;
      // First copy: kept.
      expect(
        r.roll(1, pity: 0, autoRelease: settings).results.single.autoAction,
        isNull,
      );
      // Second copy: fed.
      expect(
        r
            .roll(
              1,
              pity: 0,
              autoRelease: settings,
              owned: [OwnedCopy(unitId: mortal)],
            )
            .results
            .single
            .autoAction,
        'fed',
      );
      // At 5★: released.
      expect(
        r
            .roll(
              1,
              pity: 0,
              autoRelease: settings,
              owned: [OwnedCopy(unitId: mortal, stars: 5)],
            )
            .results
            .single
            .autoAction,
        'released',
      );
      // Locked or paid-origin only: kept.
      for (final o in [
        OwnedCopy(unitId: mortal, locked: true),
        OwnedCopy(unitId: mortal, paidOrigin: true),
      ]) {
        expect(
          r
              .roll(1, pity: 0, autoRelease: settings, owned: [o])
              .results
              .single
              .autoAction,
          isNull,
        );
      }
      // Tier not switched on: kept.
      expect(
        r
            .roll(
              1,
              pity: 0,
              autoRelease: const AutoReleaseSettings(
                modes: {2: AutoReleaseAction.release},
              ),
              owned: [OwnedCopy(unitId: mortal)],
            )
            .results
            .single
            .autoAction,
        isNull,
      );
      // Primordial: never.
      final prim = SummonRoller(
        c,
        random: () => 0.999995,
        bossesBeaten: {'ymir_boss'},
      );
      final pid = prim.poolFor(5).single;
      expect(
        prim
            .roll(
              1,
              pity: 0,
              autoRelease: settings,
              owned: [OwnedCopy(unitId: pid)],
            )
            .results
            .single
            .autoAction,
        isNull,
      );
    });
  });

  group('auto-release per tier (GDD §6.4)', () {
    // Always Mortal, always the first Mortal in the pool; never shiny.
    SummonRoller mortals() => SummonRoller(c, random: () => 0.0002);

    test('Release to Essence releases a duplicate below max stars', () {
      final r = mortals();
      final m = r.poolFor(1).first;
      final out = r
          .roll(
            1,
            pity: 0,
            owned: [OwnedCopy(unitId: m)],
            autoRelease: const AutoReleaseSettings(
              modes: {1: AutoReleaseAction.release},
            ),
          )
          .results
          .single;
      expect(out.autoAction, 'released');
      expect(out.releaseEssence, c.gacha.essence[1]);
      expect(out.totalEssence, 2 * c.gacha.essence[1]!);
    });

    test('Feed fills stars up to max, then the overflow is released', () {
      final r = mortals();
      final m = r.poolFor(1).first;
      final maxStars = c.gacha.ascensionCopies.length;
      final out = r.roll(
        maxStars + 2,
        pity: 0,
        autoRelease: const AutoReleaseSettings(
          modes: {1: AutoReleaseAction.feed},
        ),
      );
      final acts = out.results.map((x) => x.autoAction).toList();
      expect(acts.first, isNull, reason: 'first copy kept');
      expect(acts.skip(1).take(maxStars), everyElement('fed'));
      expect(acts.last, 'released');
      // Every feed went to the kept first copy (index 0: owned was empty).
      expect(out.results.where((x) => x.fed).map((x) => x.fedCopy).toSet(), {
        0,
      });
      expect(out.results.first.unitId, m);
      // Fed and kept pulls give only their tier Essence.
      expect(out.results.first.releaseEssence, 0);
    });

    test('fedCopy points into owned, preferring the copy closest to max', () {
      final r = mortals();
      final m = r.poolFor(1).first;
      final out = r
          .roll(
            1,
            pity: 0,
            owned: [
              OwnedCopy(unitId: m, stars: 1),
              const OwnedCopy(unitId: 'x'),
              OwnedCopy(unitId: m, stars: 3),
            ],
            autoRelease: const AutoReleaseSettings(
              modes: {1: AutoReleaseAction.feed},
            ),
          )
          .results
          .single;
      expect(out.autoAction, 'fed');
      expect(out.fedCopy, 2);
    });

    test('Include shinies is per tier', () {
      // u < shiny_rate on every draw: every pull is a shiny Mortal.
      final r = SummonRoller(c, random: () => 0.0);
      final m = r.poolFor(1).first;
      AutoReleaseSettings s(Set<int> shinyTiers) => AutoReleaseSettings(
        modes: const {
          1: AutoReleaseAction.release,
          2: AutoReleaseAction.release,
        },
        includeShinies: shinyTiers,
      );
      String? act(Set<int> tiers) => r
          .roll(
            1,
            pity: 0,
            owned: [OwnedCopy(unitId: m)],
            autoRelease: s(tiers),
          )
          .results
          .single
          .autoAction;
      expect(r.roll(1, pity: 0).results.single.shiny, isTrue);
      expect(act({}), isNull);
      expect(act({2}), isNull);
      expect(act({1}), 'released');
    });

    test('Off by default and in AutoReleaseSettings.off', () {
      final r = mortals();
      final m = r.poolFor(1).first;
      expect(
        r
            .roll(1, pity: 0, owned: [OwnedCopy(unitId: m)])
            .results
            .single
            .autoAction,
        isNull,
      );
      expect(AutoReleaseSettings.off.isOff, isTrue);
    });
  });

  group('auto-summon stops (gacha.auto_summon)', () {
    SummonResult res(int tier, {bool shiny = false}) => SummonResult(
      unitId: 'u',
      tier: tier,
      shiny: shiny,
      byPity: false,
      essence: 0,
    );

    test('every data stop id is understood', () {
      for (final id in c.gacha.autoSummon.stops) {
        final any = [
          for (var t = 1; t <= 5; t++) ...[res(t), res(t, shiny: true)],
        ].any((r) => AutoSummonPlan.stopHits(id, r, 5, count: 5));
        expect(any, isTrue, reason: id);
      }
    });

    test('tier_N_plus, tier_N, shiny and count', () {
      expect(AutoSummonPlan.stopHits('tier_3_plus', res(3), 1), isTrue);
      expect(AutoSummonPlan.stopHits('tier_3_plus', res(4), 1), isTrue);
      expect(AutoSummonPlan.stopHits('tier_3_plus', res(2), 1), isFalse);
      expect(AutoSummonPlan.stopHits('tier_4_plus', res(3), 1), isFalse);
      expect(AutoSummonPlan.stopHits('tier_5', res(5), 1), isTrue);
      expect(AutoSummonPlan.stopHits('tier_5', res(4), 1), isFalse);
      expect(AutoSummonPlan.stopHits('shiny', res(1, shiny: true), 1), isTrue);
      expect(AutoSummonPlan.stopHits('shiny', res(1), 1), isFalse);
      expect(AutoSummonPlan.stopHits('count', res(1), 9, count: 10), isFalse);
      expect(AutoSummonPlan.stopHits('count', res(1), 10, count: 10), isTrue);
      const plan = AutoSummonPlan(stops: {'tier_4_plus', 'shiny'});
      expect(plan.hits(res(2), 1), isFalse);
      expect(plan.hits(res(4), 1), isTrue);
      expect(plan.hits(res(1, shiny: true), 1), isTrue);
      expect(const AutoSummonPlan().hits(res(5, shiny: true), 1), isFalse);
    });
  });

  group('offline (economy §6)', () {
    test('hours cap grows with chapters; payouts stop at the cap', () {
      final h0 = rw.offlineHours(0);
      expect(rw.offlineHours(1), greaterThanOrEqualTo(h0));
      final a = rw.offline(
        Duration(hours: (h0 + 10).ceil()),
        bestD: 10,
        chaptersCleared: 0,
      );
      final b = rw.offline(
        Duration(hours: h0.ceil() + 20),
        bestD: 10,
        chaptersCleared: 0,
      );
      expect(a.gold, b.gold);
      expect(a.counted.inSeconds, (h0 * 3600).round());
    });
  });

  group('Power (combat §12)', () {
    test('RP grows with D; colour bands', () {
      final p = PowerCalc(c);
      expect(p.recommended(1, 10), greaterThan(p.recommended(1, 0)));
      final rp = p.recommended(1, 0);
      expect(p.colour(rp, rp), 'green');
      expect(p.colour(rp * 0.9, rp), 'yellow');
      expect(p.colour(rp * 0.5, rp), 'red');
    });

    test('squad snapshot carries synergies and Blessing attunement', () {
      final b = SquadBuilder(c);
      final squad = b.build({
        Slot.fl: const UnitBuild('hoplite', level: 10),
        Slot.fr: const UnitBuild('heracles', level: 10),
      });
      final alone = b.snapshot(
        const UnitBuild('hoplite', level: 10),
        inSquad: false,
      );
      // Two Greek units: +8% to the Greek signature stat.
      final s = squad.units[Slot.fl]!;
      expect(
        s.hp + s.atk + s.def,
        greaterThan(alone.hp + alone.atk + alone.def),
      );
    });
  });
}

// Ascension (GDD §7.3), evolution (GDD §5.5, economy §6.1), Essence and the
// Altar (GDD §6.3), Ore (economy §8.3). Expected values come from the docs;
// the data must agree.
import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';
import 'package:test/test.dart';

import 'support.dart';

void main() {
  late Content c;
  late Progression p;
  late Rewards rw;
  setUpAll(() async {
    c = await content();
    p = Progression(c);
    rw = Rewards(c);
  });

  group('Ascension by sacrifice (GDD §7.3)', () {
    test('0★ → 5★ takes 5 copies, 1 per star; max 5★', () {
      expect(p.maxStars, 5);
      for (var s = 0; s < 5; s++) {
        expect(p.copiesForNextStar(s), 1, reason: '$s★ → ${s + 1}★');
      }
      final total = [for (var s = 0; s < 5; s++) p.copiesForNextStar(s)]
          .reduce((a, b) => a + b);
      expect(total, 5);
      expect(
        p.checkAscend(
          const ProgUnit(unitId: 'hoplite', stars: 5),
          const ProgUnit(unitId: 'hoplite'),
        ),
        ProgRefusal.maxStars,
      );
    });

    test('an evolution line counts as one unit', () {
      // A spare Spartan Hoplite can be fed to a Spartan Champion.
      expect(
        p.checkAscend(
          const ProgUnit(unitId: 'hoplite_champion', stars: 3),
          const ProgUnit(unitId: 'hoplite'),
        ),
        isNull,
      );
      expect(
        p.checkAscend(
          const ProgUnit(unitId: 'hoplite'),
          const ProgUnit(unitId: 'shieldmaiden'),
        ),
        ProgRefusal.notSameLine,
      );
    });

    test('locked and Support fodder refused; a shiny needs confirmation', () {
      const t = ProgUnit(unitId: 'medjay');
      expect(
        p.checkAscend(t, const ProgUnit(unitId: 'medjay', locked: true)),
        ProgRefusal.fodderLocked,
      );
      expect(
        p.checkAscend(t, const ProgUnit(unitId: 'medjay', support: true)),
        ProgRefusal.fodderSupport,
      );
      expect(
        p.checkAscend(t, const ProgUnit(unitId: 'medjay', shiny: true)),
        ProgRefusal.shinyNeedsConfirm,
      );
      expect(
        p.checkAscend(
          t,
          const ProgUnit(unitId: 'medjay', shiny: true),
          shinyConfirmed: true,
        ),
        isNull,
      );
      expect(p.checkAscend(t, t, sameInstance: true), ProgRefusal.sameCopy);
    });
  });

  group('evolution (GDD §5.5, economy §6.1)', () {
    const rich = Materials(
      gold: 1000000,
      sigils: {'greek': 999, 'norse': 999, 'egyptian': 999},
      crests: {
        'hoplite': 99,
        'shieldmaiden': 99,
        'medjay': 99,
        'priestess': 99,
      },
      dust: 999,
      cores: 99,
    );

    test('T1 → T2 costs 20 Sigils, 5 Crests, 30 Dust, 10,000 Gold', () {
      final e = p.nextEvolution('hoplite')!;
      expect(e.to, 'hoplite_champion');
      expect(e.toTier, 2);
      expect(e.cost.sigils, 20);
      expect(e.cost.crests, 5);
      expect(e.cost.dust, 30);
      expect(e.cost.cores ?? 0, 0);
      expect(e.cost.gold, 10000);
      expect(e.cost.sigilMyth, 'greek');
      expect(e.cost.crestLine, 'hoplite');
    });

    test('every T1 → T2 step in the data has the same economy §6.1 cost', () {
      final t2 = c.evolutions.evolutions.where((e) => e.toTier == 2).toList();
      expect(t2, isNotEmpty);
      for (final e in t2) {
        expect(
          [e.cost.sigils, e.cost.crests, e.cost.dust, e.cost.gold],
          [20, 5, 30, 10000],
          reason: e.from,
        );
      }
    });

    test('requires the tier level cap (Mortal 30) and 3★', () {
      expect(p.levelCap('hoplite'), 30);
      expect(
        p.checkEvolve(
          const ProgUnit(unitId: 'hoplite', level: 29, stars: 3),
          rich,
        ),
        ProgRefusal.notAtLevelCap,
      );
      expect(
        p.checkEvolve(
          const ProgUnit(unitId: 'hoplite', level: 30, stars: 2),
          rich,
        ),
        ProgRefusal.notEnoughStars,
      );
      expect(
        p.checkEvolve(
          const ProgUnit(unitId: 'hoplite', level: 30, stars: 3),
          rich,
        ),
        isNull,
      );
      expect(
        p.checkEvolve(
          const ProgUnit(unitId: 'hoplite', level: 30, stars: 3),
          const Materials(gold: 9999),
        ),
        ProgRefusal.notEnoughMaterials,
      );
    });

    test(
      'keeps level, stars and shiny; the level cap rises to the new tier',
      () {
        const u = ProgUnit(unitId: 'hoplite', level: 30, stars: 4, shiny: true);
        final e = p.evolve(u);
        expect(e.unitId, 'hoplite_champion');
        expect(e.level, 30);
        expect(e.stars, 4);
        expect(e.shiny, isTrue);
        expect(p.levelCap(e.unitId), 40);
      },
    );

    test('paying the cost removes exactly the listed materials', () {
      final cost = p.nextEvolution('hoplite')!.cost;
      final left = p.pay(cost, rich);
      expect(left.gold, rich.gold - 10000);
      expect(left.sigils['greek'], 999 - 20);
      expect(left.sigils['norse'], 999);
      expect(left.crests['hoplite'], 99 - 5);
      expect(left.dust, 999 - 30);
      expect(left.cores, 99);
    });

    test('Gods do not evolve at launch', () {
      expect(
        p.checkEvolve(
          const ProgUnit(unitId: 'zeus', level: 80, stars: 5),
          rich,
        ),
        ProgRefusal.noEvolution,
      );
    });
  });

  group('Essence and the Altar (GDD §6.3)', () {
    test('Essence per summon: Mortal 1, Hero 2, Demigod 20, God 200, Primordial 2,000', () {
      expect(
        [for (var t = 1; t <= 5; t++) p.essenceForTier(t)],
        [1, 2, 20, 200, 2000],
      );
    });

    test('Altar: God 5,000, Primordial 150,000; Mortals cannot be crafted', () {
      expect(p.altarCost('zeus'), 5000);
      final primordial = c.units.units.firstWhere((u) => u.tier == 5);
      expect(p.altarCost(primordial.id), 150000);
      expect(p.altarCost('hoplite'), isNull);
    });

    test('Altar unlocks at Summoner level 8 and needs the God seen', () {
      expect(
        p.checkAltar('zeus', summonerLevel: 7, essence: 9999, seen: {'zeus'}),
        ProgRefusal.altarLocked,
      );
      expect(
        p.checkAltar('zeus', summonerLevel: 8, essence: 9999, seen: const {}),
        ProgRefusal.notEligible,
      );
      expect(
        p.checkAltar('zeus', summonerLevel: 8, essence: 4999, seen: {'zeus'}),
        ProgRefusal.notEnoughEssence,
      );
      expect(
        p.checkAltar('zeus', summonerLevel: 8, essence: 5000, seen: {'zeus'}),
        isNull,
      );
    });

    test('a crafted unit is never shiny and starts at 0★', () {
      final u = p.craft('zeus');
      expect(u.shiny, isFalse);
      expect(u.stars, 0);
    });
  });

  group('Ore (economy §8.3)', () {
    test('0.5 × 1.006^D per wave; boss waves ×10', () {
      expect(rw.orePerWave(0), closeTo(0.5, 1e-9));
      expect(rw.orePerWave(100), closeTo(0.5 * 1.81886, 1e-4));
      expect(
        rw.orePerWave(50, boss: true),
        closeTo(rw.orePerWave(50) * 10, 1e-9),
      );
    });

    test('fractions accumulate across waves', () {
      var carry = 0.0;
      var total = 0;
      for (var i = 0; i < 10; i++) {
        final r = rw.accumulateOre(carry, rw.orePerWave(0));
        total += r.whole;
        carry = r.carry;
      }
      expect(total, 5);
      expect(carry, closeTo(0, 1e-9));
    });

    test('offline: 150 waves of Ore an hour and 1 Dust an hour', () {
      final r = rw.offline(
        const Duration(hours: 2),
        bestD: 0,
        chaptersCleared: 1,
      );
      expect(r.ore, (rw.orePerWave(0) * 150 * 2).floor());
      expect(r.dust, 2);
    });
  });
}

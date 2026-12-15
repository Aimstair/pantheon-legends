// C7 §3: Greek unit kits (combat §9.1), basic / passive / ultimate each.
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  /// DEF of the unit at FL as seen through the first Grunt hit it takes.
  void expectDefOnHit(
    Map<Slot, UnitSnapshot> units,
    int baseDef,
    double defMult, {
    String target = 'p0',
  }) {
    final s = battle(c, units, [enemy('mummy')]);
    final h = firstHit(run(s, 200), 'e0', target);
    expect(
      h.amount,
      dmg(
        c,
        actor(s, 'e0').baseAtk,
        100,
        baseDef * defMult,
        matchup: h.matchup,
      ),
    );
  }

  group('hoplite', () {
    test('basic: 90% to the front enemy', () => checkBasic(c, 'hoplite', 90));

    test('passive Phalanx: +10% DEF per other Greek/Guardian in front', () {
      // Greek Guardian, non-Greek Guardian: +10% each.
      for (final ally in ['athena', 'shieldmaiden']) {
        expectDefOnHit(
          {Slot.fl: hero('hoplite', def: 20000), Slot.fr: hero(ally)},
          20000,
          1 + 0.10,
        );
      }
      // A non-Greek Striker in front, a Greek in the back row: nothing.
      expectDefOnHit(
        {
          Slot.fl: hero('hoplite', def: 20000),
          Slot.fr: hero('sigurd'),
          Slot.bl: hero('odysseus'),
        },
        20000,
        1,
      );
    });

    test('ultimate Shield Wall: taunt 4 s; front row shield 15% max HP', () {
      final s = battle(c, {
        Slot.fl: hero('hoplite'),
        Slot.fr: hero('sigurd'),
        Slot.bl: hero('zeus'),
      }, front3);
      final ev = castUlt(s, Slot.fl);
      expect(statusesIn(ev, 'taunt', target: 'p0').single.ticks, ticks(4));
      expect(shieldsIn(ev, target: 'p0').single.amount, kHp * 15 ~/ 100);
      expect(shieldsIn(ev, target: 'p1').single.amount, kHp * 15 ~/ 100);
      expect(shieldsIn(ev, target: 'p2'), isEmpty);
    });
  });

  group('hoplite_champion', () {
    test(
      'basic: 90% to the front enemy',
      () => checkBasic(c, 'hoplite_champion', 90),
    );

    test('passive Hold the Line: once per run below 30% HP, shield 25%', () {
      final s = battle(
        c,
        {Slot.fl: hero('hoplite_champion', hp: 1000, atk: 1)},
        [enemy('mummy')],
        d: 100,
      );
      final ev = run(s, 1200);
      final shields = shieldsIn(ev, target: 'p0');
      expect(shields.length, 1);
      expect(shields.single.amount, 250);
      // It lands on the hit that takes HP below 30%.
      var hp = 1000;
      final crossing = hitsIn(ev, target: 'p0').firstWhere((h) {
        hp -= h.amount;
        return hp < 300;
      });
      expect(shields.single.tick, crossing.tick);
    });

    test('ultimate: taunt 5 s; front row shield 20% max HP', () {
      final s = battle(c, {
        Slot.fl: hero('hoplite_champion'),
        Slot.fr: hero('sigurd'),
      }, front3);
      final ev = castUlt(s, Slot.fl);
      expect(statusesIn(ev, 'taunt', target: 'p0').single.ticks, ticks(5));
      expect(shieldsIn(ev, target: 'p0').single.amount, kHp * 20 ~/ 100);
      expect(shieldsIn(ev, target: 'p1').single.amount, kHp * 20 ~/ 100);
    });
  });

  group('hoplite_colossus', () {
    test(
      'basic: 90% to the front enemy',
      () => checkBasic(c, 'hoplite_colossus', 90),
    );

    test('passive Bronze Body: 10% less damage from bosses only', () {
      final s = battle(
        c,
        {Slot.fl: hero('hoplite_colossus')},
        [boss('medusa')],
        d: 0,
      );
      final b = actor(s, 'e1');
      final h = firstHit(run(s, 200), 'e1', 'p0');
      expect(h.amount, dmg(c, b.baseAtk, 100, 0, taken: 0.9));

      final g = battle(
        c,
        {Slot.fl: hero('hoplite_colossus')},
        [enemy('mummy')],
      );
      final gh = firstHit(run(g, 200), 'e0', 'p0');
      expect(gh.amount, dmg(c, actor(g, 'e0').baseAtk, 100, 0));
    });

    test('ultimate: taunt 5 s, shield 20%, stuns the front enemy 1.5 s', () {
      final s = battle(c, {Slot.fl: hero('hoplite_colossus')}, front3);
      final ev = castUlt(s, Slot.fl);
      expect(statusesIn(ev, 'taunt', target: 'p0').single.ticks, ticks(5));
      expect(shieldsIn(ev, target: 'p0').single.amount, kHp * 20 ~/ 100);
      final stuns = statusesIn(ev, 'stun');
      expect(stuns.single.target, 'e0');
      expect(stuns.single.ticks, ticks(1.5));
    });
  });

  group('odysseus', () {
    test(
      'basic: 80% to the enemy with the highest ATK',
      () => checkBasic(
        c,
        'odysseus',
        80,
        // Serpent Priest (Ranged, ATK 40 × its Q57 tweak) out-hits the Galla
        // (a fast Grunt with light hits).
        slots: [
          enemy('galla'),
          enemy('serpent_priest', row: 'back'),
        ],
        expectTarget: 'e3',
      ),
    );

    test('passive Cunning: all allies start the run with +20 Energy', () {
      final s = battle(c, {
        Slot.fl: hero('odysseus'),
        Slot.fr: hero('sigurd'),
        Slot.bl: hero('zeus'),
      }, front3);
      expect(s.squadUnits.map((u) => u.energy), everyElement(2000));
    });

    test('ultimate Gambit: all allies +30 Energy and +15% ATK for 5 s', () {
      final s = battle(c, {
        Slot.fl: hero('odysseus'),
        Slot.fr: hero('sigurd'),
        Slot.bl: hero('hoplite'),
      }, front3);
      final before = [at(s, Slot.fr).energy, at(s, Slot.bl).energy];
      final ev = castUlt(s, Slot.fl);
      final en = ev.whereType<EnergyChanged>();
      expect(en.where((e) => e.unit == 'p1').last.value, before[0] ~/ 100 + 30);
      expect(en.where((e) => e.unit == 'p2').last.value, before[1] ~/ 100 + 30);
      for (final id in ['p0', 'p1', 'p2']) {
        expect(statusesIn(ev, 'atk_up', target: id).single.ticks, ticks(5));
        final st = actor(s, id).statuses.firstWhere((x) => x.kind == 'buff');
        expect(st.pct, closeTo(0.15, 1e-9));
      }
      // Sigurd's next basic uses +15% ATK.
      final u = basicsBy(run(s, 40), 'p1').first.hits.single;
      expect(u.amount, dmgTo(c, actor(s, u.target), 115, atkMult: 1 + 0.15));
    });
  });

  group('heracles', () {
    test(
      'basic: 120% to the front enemy',
      () => checkBasic(c, 'heracles', 120),
    );

    test('passive Twelve Labors: each kill gives +2% ATK for the run', () {
      // D 0: the first basic kills the Mummy (400 HP); the Titan survives.
      final s = battle(
        c,
        {Slot.fl: hero('heracles', atk: 500)},
        [enemy('mummy'), enemy('titan_elite', pos: 2)],
        d: 0,
      );
      final ev = run(s, 200);
      expect(ev.whereType<Death>().first.unit, 'e0');
      final b = basicsBy(ev, 'p0');
      final second = b[1].hits.single;
      expect(second.target, 'e1');
      expect(
        second.amount,
        dmgTo(c, actor(s, 'e1'), 120, atk: 500, atkMult: 1 + 0.02),
      );
    });

    test('ultimate Club of Nemea: 380% front; taunt 2 s; shield 10%', () {
      final s = battle(c, {Slot.fl: hero('heracles')}, front3);
      final ev = castUlt(s, Slot.fl);
      final h = hitsIn(ev, src: 'p0').single;
      expect(h.target, 'e0');
      expect(h.amount, dmgTo(c, actor(s, 'e0'), 380));
      expect(statusesIn(ev, 'taunt', target: 'p0').single.ticks, ticks(2));
      expect(shieldsIn(ev, target: 'p0').single.amount, kHp * 10 ~/ 100);
    });
  });

  group('heracles_ascended', () {
    test(
      'basic: 120% to the front enemy',
      () => checkBasic(c, 'heracles_ascended', 120),
    );

    test('passive Apotheosis: +10% HP', () {
      final s = battle(c, {Slot.fl: hero('heracles_ascended')}, front3);
      expect(s.maxHpOf(at(s, Slot.fl)), (kHp * (1 + 0.10)).floor());
    });

    test('passive Apotheosis: immune to stun', () {
      // Bull of Heaven's Charge stuns the front row at 12 s.
      final s = battle(
        c,
        {
          Slot.fl: hero('heracles_ascended', atk: 1),
          Slot.fr: hero('hoplite', atk: 1),
        },
        [boss('bull_heaven')],
        d: 0,
      );
      final ev = run(s, 280);
      expect(statusesIn(ev, 'stun', target: 'p1'), isNotEmpty);
      expect(statusesIn(ev, 'stun', target: 'p0'), isEmpty);
    });

    test('ultimate: 450% front; taunt 2 s; shield 10% max HP', () {
      final s = battle(c, {Slot.fl: hero('heracles_ascended')}, front3);
      final ev = castUlt(s, Slot.fl);
      final main = hitsIn(ev, src: 'p0', target: 'e0').first;
      expect(main.amount, dmgTo(c, actor(s, 'e0'), 450));
      expect(statusesIn(ev, 'taunt', target: 'p0').single.ticks, ticks(2));
      expect(
        shieldsIn(ev, target: 'p0').single.amount,
        (kHp * (1 + 0.10)).floor() * 10 ~/ 100,
      );
    });

    test('ultimate: plus 50% splash to enemies adjacent to the target', () {
      // Front target at pos 2: its neighbours are front pos 3 and back pos 2.
      final s = battle(
        c,
        {Slot.fl: hero('heracles_ascended')},
        [
          enemy('mummy', pos: 2),
          enemy('mummy', pos: 3),
          enemy('mummy', row: 'back', pos: 2),
          enemy('mummy', row: 'back', pos: 3),
        ],
      );
      final ev = castUlt(s, Slot.fl);
      expect(hitsIn(ev, src: 'p0', target: 'e1').length, 1);
      for (final id in ['e2', 'e4']) {
        expect(
          hitsIn(ev, src: 'p0', target: id).single.amount,
          dmgTo(c, actor(s, id), 50),
        );
      }
      expect(hitsIn(ev, src: 'p0', target: 'e5'), isEmpty);
    });
  });

  group('athena', () {
    test(
      'basic: 100% to the front enemy',
      () => checkBasic(
        c,
        'athena',
        100,
        slots: [enemy('minotaur'), enemy('minotaur', pos: 2)],
      ),
    );

    test('passive Aegis: back-row allies take 10% less damage', () {
      // A Ranged enemy hits anyone at random.
      final s = battle(
        c,
        {Slot.fl: hero('athena'), Slot.bl: hero('sigurd')},
        [enemy('serpent_priest', row: 'back')],
      );
      final ev = run(s, 1200);
      final e = actor(s, 'e3');
      final back = firstHit(ev, 'e3', 'p2');
      expect(back.amount, dmg(c, e.baseAtk, 100, 0, taken: 0.9));
      final front = firstHit(ev, 'e3', 'p0');
      expect(front.amount, dmg(c, e.baseAtk, 100, 0, matchup: front.matchup));
    });

    test('ultimate Gorgoneion: taunt 4 s; all allies shield 20%; '
        'front-row enemies stunned 1 s', () {
      final s = battle(
        c,
        {
          Slot.fl: hero('athena'),
          Slot.fr: hero('sigurd'),
          Slot.bl: hero('hoplite'),
        },
        [
          enemy('minotaur'),
          enemy('minotaur', pos: 2),
          enemy('satyr_piper', row: 'back'),
        ],
      );
      final ev = castUlt(s, Slot.fl);
      expect(statusesIn(ev, 'taunt', target: 'p0').single.ticks, ticks(4));
      for (final id in ['p0', 'p1', 'p2']) {
        expect(shieldsIn(ev, target: id).single.amount, kHp * 20 ~/ 100);
      }
      final stuns = statusesIn(ev, 'stun');
      expect(stuns.map((x) => x.target).toSet(), {'e0', 'e1'});
      expect(stuns.map((x) => x.ticks), everyElement(ticks(1)));
    });
  });

  group('zeus', () {
    test('basic: 110% to a random enemy', () {
      final firsts = <String>{};
      for (var seed = 1; seed <= 8; seed++) {
        final s = sim(
          c,
          {Slot.fl: hero('zeus')},
          oneWave(front3, d: kD),
          seed: seed,
          auto: false,
        );
        final h = basicsBy(run(s, 40), 'p0').first.hits.first;
        expect(h.amount, dmgTo(c, actor(s, h.target), 110));
        firsts.add(h.target);
      }
      expect(firsts.length, greaterThan(1));
    });

    test('passive Thunderer: 20% chance to chain to 1 more enemy for 50%', () {
      final s = battle(c, {
        Slot.fl: hero('zeus', atk: 2000, hp: 100000000),
      }, front3);
      final ev = run(s, 2400);
      var basics = 0;
      var procs = 0;
      for (var i = 0; i < ev.length; i++) {
        final a = ev[i];
        if (a is! Attack || a.actor != 'p0' || a.kind != AttackKind.basic) {
          continue;
        }
        basics++;
        final extra = <Hit>[];
        for (var j = i + 1; j < ev.length; j++) {
          final e = ev[j];
          if (e.tick != a.tick || (e is Attack && e.actor == 'p0')) break;
          if (e is Hit && e.source == 'p0' && !e.dot) extra.add(e);
        }
        if (extra.isEmpty) continue;
        procs++;
        final h = extra.single;
        expect(a.targets, isNot(contains(h.target)));
        expect(h.amount, dmgTo(c, actor(s, h.target), 50, atk: 2000));
      }
      expect(basics, greaterThan(50));
      expect(procs / basics, inInclusiveRange(0.08, 0.35));
    });

    test('ultimate Aegis Storm: chain hits 4 enemies for 260%; '
        'the first is stunned 1 s', () {
      final s = battle(
        c,
        {Slot.fl: hero('zeus')},
        [
          ...front3,
          enemy('galla', row: 'back'),
          enemy('galla', row: 'back', pos: 2),
        ],
      );
      final ev = castUlt(s, Slot.fl);
      final hits = hitsIn(ev, src: 'p0');
      expect(hits.length, 4);
      expect(hits.map((h) => h.target).toSet().length, 4);
      for (final h in hits) {
        expect(h.amount, dmgTo(c, actor(s, h.target), 260));
      }
      final stun = statusesIn(ev, 'stun').single;
      expect(stun.target, hits.first.target);
      expect(stun.ticks, ticks(1));
    });
  });

  group('kronos', () {
    test(
      'basic: 120% to the back-most enemy',
      () => checkBasic(
        c,
        'kronos',
        120,
        slots: [
          enemy('mummy'),
          enemy('serpent_priest', row: 'back'),
        ],
        expectTarget: 'e3',
      ),
    );

    test('passive Devourer of Time: allies +10% SPD', () {
      List<int> swings(Map<Slot, UnitSnapshot> units) {
        final s = battle(c, units, [enemy('mummy')]);
        return [for (final u in basicsBy(run(s, 600), 'p0')) u.attack.tick];
      }

      final base = swings({Slot.fl: hero('sigurd', atk: 1)});
      expect(base[10] - base[0], 10 * ticks(1.6));
      final fast = swings({
        Slot.fl: hero('sigurd', atk: 1),
        Slot.bl: hero('kronos', atk: 1),
      });
      // 1.6 s × 100 / 110 per attack.
      expect(fast[10] - fast[0], closeTo(10 * ticks(1.6) * 100 / 110, 1));
    });

    test(
      'passive Devourer of Time: enemies charge 20% slower (bosses 10%)',
      () {
        // C3 §6.4: enemy "Energy" is the charge of their timed skills.
        int guardTick(Map<Slot, UnitSnapshot> units) {
          final s = battle(c, units, [
            enemy('mummy', elite: true, skill: 'guard'),
          ]);
          return shieldsIn(run(s, 400), target: 'e0').first.tick;
        }

        final g0 = guardTick({Slot.fl: hero('hoplite', atk: 1)});
        final g1 = guardTick({
          Slot.fl: hero('hoplite', atk: 1),
          Slot.bl: hero('kronos', atk: 1),
        });
        expect(g1 + 1, closeTo((g0 + 1) / 0.8, 1));

        int gazeTick(Map<Slot, UnitSnapshot> units) {
          final s = battle(c, units, [boss('medusa')], d: 0);
          return run(s, 400).whereType<MechanicFire>().first.tick;
        }

        final m0 = gazeTick({Slot.fl: hero('hoplite', atk: 1)});
        final m1 = gazeTick({
          Slot.fl: hero('hoplite', atk: 1),
          Slot.bl: hero('kronos', atk: 1),
        });
        expect(m1 + 1, closeTo((m0 + 1) / 0.9, 1));
      },
    );

    test('ultimate Scythe of Ages: 300% all, slow 30% 4 s; '
        'least-Energy ally set to 50', () {
      final s = battle(
        c,
        {
          Slot.fl: hero('sigurd'),
          Slot.fr: hero('thor'),
          Slot.bl: hero('kronos'),
        },
        [
          enemy('mummy'),
          enemy('mummy', pos: 2),
          enemy('serpent_priest', row: 'back'),
        ],
      );
      at(s, Slot.fl).energy = 3000;
      at(s, Slot.fr).energy = 1000;
      final ev = castUlt(s, Slot.bl);
      for (final id in ['e0', 'e1', 'e3']) {
        expect(
          hitsIn(ev, src: 'p2', target: id).single.amount,
          dmgTo(c, actor(s, id), 300),
        );
        expect(statusesIn(ev, 'slow', target: id).single.ticks, ticks(4));
        final st = actor(s, id).statuses.firstWhere((x) => x.stat == 'spd');
        expect(st.pct, closeTo(0.30, 1e-9));
      }
      final en = ev.whereType<EnergyChanged>();
      expect(en.where((e) => e.unit == 'p1').single.value, 50);
      expect(en.where((e) => e.unit == 'p0'), isEmpty);
    });
  });
}

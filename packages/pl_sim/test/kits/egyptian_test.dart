// C7 §3: Egyptian unit kits (combat §9.3), basic / passive / ultimate each.
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  /// Mummy in front, the weaker Serpent Priest (Ranged) behind it.
  final lowBack = [enemy('mummy'), enemy('serpent_priest', row: 'back')];
  final mixed = [
    enemy('mummy'),
    enemy('mummy', pos: 2),
    enemy('serpent_priest', row: 'back'),
  ];

  /// Every basic hit by the unit at FL is a crit.
  bool allBasicsCrit(Map<Slot, UnitSnapshot> units, String src) {
    final s = battle(c, units, [enemy('mummy')]);
    final hits = basicsBy(run(s, 2400), src).expand((u) => u.hits).toList();
    expect(hits.length, greaterThan(60));
    return hits.every((h) => h.crit);
  }

  void checkVolley(String id, int arrows) {
    final s = battle(c, {Slot.fl: hero(id)}, front3);
    final ev = castUlt(s, Slot.fl);
    final hits = hitsIn(ev, src: 'p0');
    expect(hits.length, arrows);
    for (final h in hits) {
      expect(h.amount, dmgTo(c, actor(s, h.target), 90));
    }
  }

  group('medjay', () {
    test(
      'basic: 110% to the lowest-HP enemy',
      () => checkBasic(c, 'medjay', 110, slots: lowBack, expectTarget: 'e3'),
    );

    test('passive Desert Hunter: +10% CRIT%', () {
      // 90% + 10% = every hit crits; without it some miss.
      expect(
        allBasicsCrit({
          Slot.fl: hero('medjay', atk: 1, hp: 100000000, crit: 0.9),
        }, 'p0'),
        isTrue,
      );
      expect(
        allBasicsCrit({
          Slot.fl: hero('sigurd', atk: 1, hp: 100000000, crit: 0.9),
        }, 'p0'),
        isFalse,
      );
    });

    test('ultimate Volley: 5 arrows of 90% at random enemies', () {
      checkVolley('medjay', 5);
    });
  });

  group('medjay_captain', () {
    test(
      'basic: 110% to the lowest-HP enemy',
      () => checkBasic(
        c,
        'medjay_captain',
        110,
        slots: lowBack,
        expectTarget: 'e3',
      ),
    );

    test('passive Patrol Command: allied Strikers get +8% CRIT%', () {
      expect(
        allBasicsCrit({
          Slot.fl: hero('sigurd', atk: 1, hp: 100000000, crit: 0.92),
          Slot.bl: hero('medjay_captain', atk: 1),
        }, 'p0'),
        isTrue,
      );
      // A Guardian ally gets nothing.
      expect(
        allBasicsCrit({
          Slot.fl: hero('hoplite', atk: 1, hp: 100000000, crit: 0.92),
          Slot.bl: hero('medjay_captain', atk: 1),
        }, 'p0'),
        isFalse,
      );
    });

    test('ultimate: 7 arrows of 90%', () => checkVolley('medjay_captain', 7));
  });

  group('medjay_sunblessed', () {
    test(
      'basic: 110% to the lowest-HP enemy',
      () => checkBasic(
        c,
        'medjay_sunblessed',
        110,
        slots: lowBack,
        expectTarget: 'e3',
      ),
    );

    test('passive Blessed Aim: crits give +3 Energy', () {
      List<int> deltas(String id) {
        final s = battle(c, {Slot.fl: hero(id, crit: 1.0)}, [enemy('mummy')]);
        return energyDeltas(run(s, 200), 'p0');
      }

      expect(deltas('medjay_sunblessed'), contains(3));
      expect(deltas('medjay'), isNot(contains(3)));
    });

    test('ultimate: 7 arrows of 90% that apply burn 5% for 4 s', () {
      final s = battle(c, {Slot.fl: hero('medjay_sunblessed')}, front3);
      final ev = castUlt(s, Slot.fl);
      final hits = hitsIn(ev, src: 'p0');
      expect(hits.length, 7);
      for (final h in hits) {
        expect(h.amount, dmgTo(c, actor(s, h.target), 90));
      }
      final burns = statusesIn(ev, 'burn');
      expect(
        burns.map((b) => b.target).toSet(),
        hits.map((h) => h.target).toSet(),
      );
      expect(burns.map((b) => b.ticks), everyElement(ticks(4)));
      // Burn: 5% of the caster's ATK each second.
      final dots = run(
        s,
        25,
      ).whereType<Hit>().where((h) => h.source == 'p0' && h.dot);
      expect(dots, isNotEmpty);
      expect(dots.map((h) => h.amount), everyElement(kAtk * 5 ~/ 100));
    });
  });

  group('setne', () {
    test('basic: 100% to the front enemy', () => checkBasic(c, 'setne', 100));

    test('passive Book of Thoth: +15% damage to enemies below 30% HP', () {
      final s = battle(c, {Slot.fl: hero('setne')}, front3);
      final e0 = actor(s, 'e0');
      e0.hp = e0.baseMaxHp * 20 ~/ 100;
      final h = basicsBy(run(s, 40), 'p0').first.hits.single;
      expect(h.target, 'e0');
      expect(h.amount, dmgTo(c, e0, 100, bonus: 0.15));
    });

    test('ultimate Spell of the Book: 220% all; silence 3 s (bosses 1 s)', () {
      final s = battle(c, {Slot.fl: hero('setne')}, mixed);
      final ev = castUlt(s, Slot.fl);
      for (final id in ['e0', 'e1', 'e3']) {
        expect(
          hitsIn(ev, src: 'p0', target: id).single.amount,
          dmgTo(c, actor(s, id), 220),
        );
        expect(statusesIn(ev, 'silence', target: id).single.ticks, ticks(3));
      }
      final b = battle(c, {Slot.fl: hero('setne')}, [boss('medusa')]);
      expect(statusesIn(castUlt(b, Slot.fl), 'silence').single.ticks, ticks(1));
    });
  });

  group('sphinx', () {
    test('basic: 100% to the front enemy', () => checkBasic(c, 'sphinx', 100));

    test('passive Riddle: attackers have a 15% chance to be stunned 1 s, '
        'once per 3 s per enemy', () {
      final s = battle(c, {
        Slot.fl: hero('sphinx', atk: 1, hp: 100000000),
      }, front3);
      final ev = run(s, 2400);
      final taken = hitsIn(ev, target: 'p0').length;
      final stuns = statusesIn(ev, 'stun');
      expect(stuns.map((x) => x.ticks), everyElement(ticks(1)));
      expect(stuns.length / taken, inInclusiveRange(0.05, 0.25));
      for (final id in ['e0', 'e1', 'e2']) {
        final t = stuns
            .where((x) => x.target == id)
            .map((x) => x.tick)
            .toList();
        for (var i = 1; i < t.length; i++) {
          expect(t[i] - t[i - 1], greaterThanOrEqualTo(ticks(3)));
        }
      }
    });

    test('ultimate Riddle of Ages: taunt 4 s, self-shield 25%; '
        'stuns the 2 highest-ATK enemies 2 s', () {
      final s = battle(
        c,
        {Slot.fl: hero('sphinx')},
        [
          // Galla: a fast Grunt with light hits (Q57), the lowest ATK here.
          enemy('galla'),
          enemy('titan_elite', pos: 2),
          enemy('serpent_priest', row: 'back'),
        ],
      );
      final ev = castUlt(s, Slot.fl);
      expect(statusesIn(ev, 'taunt', target: 'p0').single.ticks, ticks(4));
      expect(shieldsIn(ev, target: 'p0').single.amount, kHp * 25 ~/ 100);
      final stuns = statusesIn(ev, 'stun');
      expect(stuns.map((x) => x.target).toSet(), {'e1', 'e3'});
      expect(stuns.map((x) => x.ticks), everyElement(ticks(2)));
    });
  });

  group('sphinx_great', () {
    test(
      'basic: 100% to the front enemy',
      () => checkBasic(c, 'sphinx_great', 100),
    );

    test('passive Guardian of the Plateau: back-row allies get +15% DEF', () {
      final s = battle(
        c,
        {
          Slot.fl: hero('sphinx_great', atk: 1),
          Slot.bl: hero('sigurd', atk: 1, def: 20000),
        },
        [enemy('serpent_priest', row: 'back')],
      );
      final h = firstHit(run(s, 1200), 'e3', 'p2');
      expect(h.amount, dmg(c, actor(s, 'e3').baseAtk, 100, 20000 * (1 + 0.15)));
    });

    test('ultimate: stuns the 3 highest-ATK enemies 2 s', () {
      // ATK: Titan (Elite Brute) > Serpent Priest > Mummy > Harpy.
      final s = battle(
        c,
        {Slot.fl: hero('sphinx_great')},
        [
          enemy('harpy'),
          enemy('titan_elite', pos: 2),
          enemy('mummy', pos: 3),
          enemy('serpent_priest', row: 'back'),
        ],
      );
      final ev = castUlt(s, Slot.fl);
      expect(statusesIn(ev, 'taunt', target: 'p0').single.ticks, ticks(4));
      expect(shieldsIn(ev, target: 'p0').single.amount, kHp * 25 ~/ 100);
      final stuns = statusesIn(ev, 'stun');
      expect(stuns.map((x) => x.target).toSet(), {'e1', 'e2', 'e3'});
      expect(stuns.map((x) => x.ticks), everyElement(ticks(2)));
    });
  });

  group('anubis', () {
    test(
      'basic: 100% to the lowest-HP enemy',
      () => checkBasic(c, 'anubis', 100, slots: lowBack, expectTarget: 'e3'),
    );

    test('passive Weigher of Hearts: all allies get 6% lifesteal', () {
      final s = battle(
        c,
        {Slot.fl: hero('sigurd'), Slot.bl: hero('anubis', atk: 1)},
        [enemy('mummy')],
      );
      at(s, Slot.fl).hp = kHp ~/ 2;
      final ev = run(s, 40);
      final h = basicsBy(ev, 'p0').first.hits.single;
      final heal = healsIn(ev, src: 'p0', target: 'p0').first;
      expect(heal.tick, h.tick);
      expect(heal.amount, ((h.amount + h.shieldAbsorbed) * 0.06).floor());
    });

    test('ultimate Judgment: 250% to the lowest-HP enemy; allies split a '
        'heal of 30% of the damage', () {
      final s = battle(c, {
        Slot.fl: hero('sigurd'),
        Slot.bl: hero('anubis'),
      }, lowBack);
      at(s, Slot.fl).hp = kHp ~/ 2;
      at(s, Slot.bl).hp = kHp ~/ 2;
      final ev = castUlt(s, Slot.bl);
      final h = hitsIn(ev, src: 'p2').single;
      expect(h.target, 'e3');
      expect(h.amount, dmgTo(c, actor(s, 'e3'), 250));
      for (final id in ['p0', 'p2']) {
        expect(
          // Anubis's own heal comes after his 6% lifesteal on the hit.
          healsIn(ev, src: 'p2', target: id).last.amount,
          (h.amount * 30 / 100 / 2).floor(),
        );
      }
    });

    test('ultimate Judgment: executes a non-boss left below 20% HP', () {
      final s = battle(c, {Slot.fl: hero('anubis')}, lowBack);
      final e3 = actor(s, 'e3');
      e3.hp = dmgTo(c, e3, 250) + e3.baseMaxHp * 10 ~/ 100;
      final ev = castUlt(s, Slot.fl);
      expect(ev.whereType<Death>().map((d) => d.unit), contains('e3'));

      final b = battle(c, {Slot.fl: hero('anubis')}, [boss('medusa')]);
      final m = actor(b, 'e1');
      m.hp = dmgTo(c, m, 250) + m.baseMaxHp * 10 ~/ 100;
      final bev = castUlt(b, Slot.fl);
      expect(bev.whereType<Death>(), isEmpty);
      expect(m.alive, isTrue);
    });
  });

  group('ra', () {
    test('basic: 110% to the front enemy plus burn 5% for 3 s', () {
      final s = battle(
        c,
        {Slot.fl: hero('ra')},
        [enemy('minotaur'), enemy('minotaur', pos: 2)],
      );
      // 4 s: the first attack can wait up to 1.6 s (first-attack jitter, Q57).
      final ev = run(s, 80);
      final h = basicsBy(ev, 'p0').first.hits.single;
      expect(h.target, 'e0');
      expect(h.amount, dmgTo(c, actor(s, 'e0'), 110));
      final burn = statusesIn(ev, 'burn', target: 'e0').first;
      expect(burn.ticks, ticks(3));
      final dot = ev.whereType<Hit>().firstWhere(
        (x) => x.source == 'p0' && x.dot,
      );
      expect(dot.amount, kAtk * 5 ~/ 100);
      expect(dot.tick - burn.tick, ticks(1));
    });

    test('passive Sun Barque: every 10 s all allies heal 3% of max HP', () {
      final s = battle(
        c,
        {Slot.fl: hero('sigurd', atk: 1), Slot.bl: hero('ra', atk: 1)},
        [enemy('minotaur')],
      );
      at(s, Slot.fl).hp = kHp ~/ 2;
      at(s, Slot.bl).hp = kHp ~/ 2;
      final heals = healsIn(run(s, 420), src: 'p2');
      final ticksSeen = heals.map((h) => h.tick).toSet().toList();
      expect(ticksSeen.length, 2);
      expect(ticksSeen[0] + 1, closeTo(ticks(10), 1));
      expect(ticksSeen[1] - ticksSeen[0], ticks(10));
      for (final h in heals) {
        expect(h.amount, kHp * 3 ~/ 100);
      }
      expect(heals.map((h) => h.target).toSet(), {'p0', 'p2'});
    });

    test('ultimate Solar Flare: 320% all plus burn 10% for 4 s', () {
      final s = battle(
        c,
        {Slot.fl: hero('ra')},
        [
          enemy('minotaur'),
          enemy('minotaur', pos: 2),
          enemy('satyr_piper', row: 'back'),
        ],
      );
      final ev = castUlt(s, Slot.fl);
      for (final id in ['e0', 'e1', 'e3']) {
        expect(
          hitsIn(ev, src: 'p0', target: id).single.amount,
          dmgTo(c, actor(s, id), 320),
        );
        expect(statusesIn(ev, 'burn', target: id).single.ticks, ticks(4));
        final st = actor(s, id).statuses.firstWhere((x) => x.kind == 'burn');
        expect(st.pct, closeTo(0.10, 1e-9));
      }
    });
  });

  group('apep', () {
    test('basic: 130% to the front enemy plus poison 4% for 4 s', () {
      final s = battle(c, {Slot.fl: hero('apep')}, front3);
      // 4 s: the first attack can wait up to 1.6 s (first-attack jitter, Q57).
      final ev = run(s, 80);
      final h = basicsBy(ev, 'p0').first.hits.single;
      expect(h.target, 'e0');
      expect(h.amount, dmgTo(c, actor(s, 'e0'), 130));
      expect(statusesIn(ev, 'poison', target: 'e0').first.ticks, ticks(4));
      final dot = ev.whereType<Hit>().firstWhere(
        (x) => x.source == 'p0' && x.dot,
      );
      expect(dot.amount, kAtk * 4 ~/ 100);
    });

    test('passive Coils: repeated hits on one target +6% each (max 5)', () {
      final s = battle(c, {Slot.fl: hero('apep')}, [enemy('troll')]);
      final hits = basicsBy(
        run(s, 300),
        'p0',
      ).map((u) => u.hits.single).toList();
      expect(hits.length, greaterThanOrEqualTo(8));
      final e0 = actor(s, 'e0');
      for (var i = 0; i < 8; i++) {
        final stacks = i < 5 ? i : 5;
        expect(
          hits[i].amount,
          dmgTo(c, e0, 130, bonus: stacks * 0.06, matchup: hits[i].matchup),
          reason: 'hit $i',
        );
      }
    });

    test('ultimate Swallow the Light: 600% to the highest-ATK enemy, '
        'removing its buffs; Apep heals 20%', () {
      final s = battle(c, {Slot.fl: hero('apep')}, lowBack);
      final e3 = actor(s, 'e3');
      addStatus(e3, 'buff', stat: 'atk', pct: 0.3, debuff: false);
      at(s, Slot.fl).hp = kHp ~/ 2;
      final ev = castUlt(s, Slot.fl);
      final h = hitsIn(ev, src: 'p0').single;
      expect(h.target, 'e3');
      expect(h.amount, dmgTo(c, e3, 600));
      expect(e3.statuses.where((x) => x.kind == 'buff'), isEmpty);
      expect(
        healsIn(ev, src: 'p0', target: 'p0').single.amount,
        kHp * 20 ~/ 100,
      );
    });
  });
}

// C7 §3: Mesopotamian unit kits (combat §9.4), basic / passive / ultimate.
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  final mixed = [
    enemy('mummy'),
    enemy('mummy', pos: 2),
    enemy('serpent_priest', row: 'back'),
  ];

  /// DEF of [target] as seen through the first Grunt hit it takes.
  void expectDefOnHit(
    Map<Slot, UnitSnapshot> units,
    String target,
    int baseDef,
    double defMult,
  ) {
    final s = battle(c, units, [enemy('mummy')]);
    final h = firstHit(run(s, 400), 'e0', target);
    expect(h.amount, dmg(c, actor(s, 'e0').baseAtk, 100, baseDef * defMult));
  }

  /// A Priestess-line ultimate cast from BL with Sigurd at FL, both at half
  /// HP.
  (BattleSim, List<SimEvent>) priestessUlt(
    String id, {
    void Function(BattleSim)? before,
  }) {
    final s = battle(c, {Slot.fl: hero('sigurd'), Slot.bl: hero(id)}, front3);
    at(s, Slot.fl).hp = kHp ~/ 2;
    at(s, Slot.bl).hp = kHp ~/ 2;
    before?.call(s);
    return (s, castUlt(s, Slot.bl));
  }

  /// Seeds an older DEF down and a newer ATK down on Sigurd (p0).
  void twoDebuffs(BattleSim s) {
    final a = at(s, Slot.fl);
    addStatus(
      a,
      'debuff',
      stat: 'def',
      pct: 0.1,
      remaining: 200,
      appliedTick: -10,
    );
    addStatus(
      a,
      'debuff',
      stat: 'atk',
      pct: 0.1,
      remaining: 200,
      appliedTick: -5,
    );
  }

  void expectCleansedNewest(BattleSim s, List<SimEvent> ev) {
    final left = at(s, Slot.fl).statuses.where((x) => x.kind == 'debuff');
    expect(left.map((x) => x.stat), ['def']);
    expect(
      ev
          .whereType<StatusExpired>()
          .where((e) => e.target == 'p0')
          .single
          .status,
      'atk_down',
    );
  }

  group('priestess', () {
    test('basic: 70% to the front enemy', () => checkBasic(c, 'priestess', 70));

    test('passive Temple Rites: every 8 s heals the lowest-HP ally for '
        '120% ATK', () {
      final s = battle(
        c,
        {Slot.fl: hero('sigurd', atk: 1), Slot.bl: hero('priestess')},
        [enemy('mummy')],
      );
      at(s, Slot.fl).hp = kHp ~/ 2;
      final heals = healsIn(run(s, 340), src: 'p2');
      expect(heals.length, 2);
      expect(heals.map((h) => h.target), everyElement('p0'));
      expect(heals.map((h) => h.amount), everyElement(kAtk * 120 ~/ 100));
      expect(heals[0].tick + 1, closeTo(ticks(8), 1));
      expect(heals[1].tick - heals[0].tick, ticks(8));
    });

    test('ultimate Hymn of Inanna: heals all allies for 180% ATK', () {
      final (_, ev) = priestessUlt('priestess');
      for (final id in ['p0', 'p2']) {
        expect(healsIn(ev, target: id).single.amount, kAtk * 180 ~/ 100);
      }
    });
  });

  group('priestess_high', () {
    test(
      'basic: 70% to the front enemy',
      () => checkBasic(c, 'priestess_high', 70),
    );

    test('passive Sacred Grove: +15% healing', () {
      final (_, ev) = priestessUlt('priestess_high');
      for (final id in ['p0', 'p2']) {
        expect(
          healsIn(ev, target: id).single.amount,
          (kAtk * 180 / 100 * (1 + 0.15)).floor(),
        );
      }
    });

    test('ultimate: also cleanses 1 debuff (the newest) from every ally', () {
      final (s, ev) = priestessUlt('priestess_high', before: twoDebuffs);
      expectCleansedNewest(s, ev);
    });
  });

  group('priestess_oracle', () {
    test(
      'basic: 70% to the front enemy',
      () => checkBasic(c, 'priestess_oracle', 70),
    );

    test('passive Foresight: the first lethal hit on an ally each run '
        'leaves it at 1 HP', () {
      final s = battle(
        c,
        {
          Slot.fl: hero('hoplite', atk: 1, hp: 20000),
          Slot.bl: hero('priestess_oracle', atk: 1),
        },
        [enemy('mummy')],
      );
      final ev = run(s, 600);
      final hits = hitsIn(ev, target: 'p0');
      // Hit 1 leaves 20000 − h1; hit 2 would kill but leaves 1 HP.
      expect(hits[1].amount, 20000 - hits[0].amount - 1);
      final death = ev.whereType<Death>().firstWhere((d) => d.unit == 'p0');
      expect(death.tick, hits[2].tick); // the next lethal hit kills
    });

    test('ultimate: heals 180% ATK, cleanses, shields all allies 10% of '
        'her max HP', () {
      final (s, ev) = priestessUlt('priestess_oracle', before: twoDebuffs);
      for (final id in ['p0', 'p2']) {
        expect(healsIn(ev, target: id).single.amount, kAtk * 180 ~/ 100);
        expect(shieldsIn(ev, target: id).single.amount, kHp * 10 ~/ 100);
      }
      expectCleansedNewest(s, ev);
    });
  });

  group('enkidu', () {
    test(
      'basic: 110% to the front enemy (+15% ATK at full HP)',
      () => checkBasic(c, 'enkidu', 110, atkMult: 1 + 0.15),
    );

    test('passive Wild Strength: +15% DEF and no ATK bonus below 50% HP', () {
      final s = battle(
        c,
        {Slot.fl: hero('enkidu', def: 20000)},
        [enemy('mummy')],
      );
      at(s, Slot.fl).hp = kHp * 40 ~/ 100;
      final ev = run(s, 200);
      final b = basicsBy(ev, 'p0').first.hits.single;
      expect(b.amount, dmgTo(c, actor(s, 'e0'), 110));
      final h = firstHit(ev, 'e0', 'p0');
      expect(h.amount, dmg(c, actor(s, 'e0').baseAtk, 100, 20000 * (1 + 0.15)));
    });

    test('ultimate Bull-Wrestler: 260% to the front enemy; taunt 3 s', () {
      final s = battle(c, {Slot.fl: hero('enkidu')}, front3);
      final ev = castUlt(s, Slot.fl);
      final h = hitsIn(ev, src: 'p0').single;
      expect(h.target, 'e0');
      expect(h.amount, dmgTo(c, actor(s, 'e0'), 260, atkMult: 1 + 0.15));
      expect(statusesIn(ev, 'taunt', target: 'p0').single.ticks, ticks(3));
    });
  });

  group('gilgamesh', () {
    test(
      'basic: 120% to the front enemy',
      () => checkBasic(c, 'gilgamesh', 120),
    );

    test('passive Two-Thirds Divine: +10% ATK per other Mesopotamian ally '
        '(max +20%)', () {
      void check(Map<Slot, UnitSnapshot> allies, double atkMult) {
        final s = battle(c, {Slot.fl: hero('gilgamesh'), ...allies}, front3);
        final h = basicsBy(run(s, 40), 'p0').first.hits.single;
        expect(
          h.amount,
          dmgTo(c, actor(s, h.target), 120, atkMult: atkMult),
          reason: '${allies.values.map((u) => u.unitId)}',
        );
      }

      check({Slot.bl: hero('sigurd', atk: 1)}, 1);
      check({Slot.bl: hero('priestess', atk: 1)}, 1 + 0.10);
      check({
        Slot.bl: hero('priestess', atk: 1),
        Slot.fr: hero('marduk', atk: 1),
      }, 1 + 0.20);
      check({
        Slot.bl: hero('priestess', atk: 1),
        Slot.fr: hero('marduk', atk: 1),
        Slot.br: hero('tiamat', atk: 1),
      }, 1 + 0.20);
    });

    test('ultimate Fall of Humbaba: 420% to the front enemy, ignoring '
        'shields', () {
      final s = battle(c, {Slot.fl: hero('gilgamesh')}, front3);
      final e0 = actor(s, 'e0');
      addShield(e0, 1000000);
      final ev = castUlt(s, Slot.fl);
      final h = hitsIn(ev, src: 'p0').single;
      expect(h.target, 'e0');
      expect(h.shieldAbsorbed, 0);
      expect(h.amount, dmgTo(c, e0, 420));
      expect(e0.shieldTotal, 1000000);
    });
  });

  group('gilgamesh_king', () {
    test(
      'basic: 120% to the front enemy',
      () => checkBasic(c, 'gilgamesh_king', 120),
    );

    test('passive Walls of Uruk: all allies +8% DEF', () {
      expectDefOnHit(
        {
          Slot.fl: hero('sigurd', atk: 1, def: 20000),
          Slot.bl: hero('gilgamesh_king', atk: 1),
        },
        'p0',
        20000,
        1 + 0.08,
      );
    });

    test('ultimate: 500% to the front enemy ignoring shields, then 150% '
        'to all', () {
      final s = battle(c, {Slot.fl: hero('gilgamesh_king')}, mixed);
      final e0 = actor(s, 'e0');
      addShield(e0, 1000000);
      final ev = castUlt(s, Slot.fl);
      final onFront = hitsIn(ev, src: 'p0', target: 'e0');
      expect(onFront.length, 2);
      expect(onFront[0].shieldAbsorbed, 0);
      expect(onFront[0].amount, dmgTo(c, e0, 500));
      // The 150% wave is a normal hit: the shield takes it.
      expect(onFront[1].amount + onFront[1].shieldAbsorbed, dmgTo(c, e0, 150));
      for (final id in ['e1', 'e3']) {
        expect(
          hitsIn(ev, src: 'p0', target: id).single.amount,
          dmgTo(c, actor(s, id), 150),
        );
      }
    });
  });

  group('ishtar', () {
    test('basic: 105% to a random enemy', () {
      final targets = <String>{};
      for (var seed = 1; seed <= 8; seed++) {
        final s = sim(
          c,
          {Slot.fl: hero('ishtar')},
          oneWave([
            enemy('minotaur'),
            enemy('minotaur', pos: 2),
            enemy('minotaur', pos: 3),
          ], d: kD),
          seed: seed,
          auto: false,
        );
        final h = basicsBy(run(s, 40), 'p0').first.hits.single;
        expect(h.amount, dmgTo(c, actor(s, h.target), 105));
        targets.add(h.target);
      }
      expect(targets.length, greaterThan(1));
    });

    test('passive Morning Star: all allies get +10% CRIT%', () {
      final s = battle(
        c,
        {
          Slot.fl: hero('sigurd', atk: 1, hp: 100000000, crit: 0.9),
          Slot.bl: hero('ishtar', atk: 1),
        },
        [enemy('mummy')],
      );
      final hits = basicsBy(run(s, 2400), 'p0').expand((u) => u.hits).toList();
      expect(hits.length, greaterThan(60));
      expect(hits.every((h) => h.crit), isTrue);
    });

    test('ultimate Descent and Return: 280% all; all allies +20% ATK 5 s', () {
      final s = battle(
        c,
        {Slot.fl: hero('sigurd'), Slot.bl: hero('ishtar')},
        [
          enemy('minotaur'),
          enemy('minotaur', pos: 2),
          enemy('satyr_piper', row: 'back'),
        ],
      );
      final ev = castUlt(s, Slot.bl);
      for (final id in ['e0', 'e1', 'e3']) {
        expect(
          hitsIn(ev, src: 'p2', target: id).single.amount,
          dmgTo(c, actor(s, id), 280),
        );
      }
      for (final id in ['p0', 'p2']) {
        expect(statusesIn(ev, 'atk_up', target: id).single.ticks, ticks(5));
        final st = actor(s, id).statuses.firstWhere((x) => x.kind == 'buff');
        expect(st.pct, closeTo(0.20, 1e-9));
      }
    });
  });

  group('marduk', () {
    test('basic: 100% to the front enemy', () => checkBasic(c, 'marduk', 100));

    test('passive Fifty Names: shields on allies are 20% stronger', () {
      final s = battle(c, {
        Slot.fl: hero('hoplite'),
        Slot.fr: hero('sigurd'),
        Slot.bl: hero('marduk'),
      }, front3);
      final ev = castUlt(s, Slot.fl); // Hoplite: front row shield 15%
      for (final id in ['p0', 'p1']) {
        expect(
          shieldsIn(ev, target: id).single.amount,
          (kHp * 15 / 100 * (1 + 0.20)).floor(),
        );
      }
    });

    test('ultimate Four Winds: taunt 3 s; all allies shield 18% of his max '
        'HP; all enemies stunned 1.5 s', () {
      final s = battle(c, {
        Slot.fl: hero('marduk'),
        Slot.fr: hero('sigurd'),
        Slot.bl: hero('hoplite'),
      }, mixed);
      final ev = castUlt(s, Slot.fl);
      expect(statusesIn(ev, 'taunt', target: 'p0').single.ticks, ticks(3));
      for (final id in ['p0', 'p1', 'p2']) {
        // With his own Fifty Names (+20%) on top.
        expect(
          shieldsIn(ev, target: id).single.amount,
          (kHp * 18 / 100 * (1 + 0.20)).floor(),
        );
      }
      final stuns = statusesIn(ev, 'stun');
      expect(stuns.map((x) => x.target).toSet(), {'e0', 'e1', 'e3'});
      expect(stuns.map((x) => x.ticks), everyElement(ticks(1.5)));
    });
  });

  group('tiamat', () {
    test('basic: 120% to 2 random enemies', () {
      final s = battle(c, {Slot.fl: hero('tiamat')}, front3);
      final u = basicsBy(run(s, 40), 'p0').first;
      expect(u.hits.length, 2);
      expect(u.hits.map((h) => h.target).toSet().length, 2);
      for (final h in u.hits) {
        expect(h.amount, dmgTo(c, actor(s, h.target), 120));
      }
    });

    test('passive Mother of Monsters: every 15 s a Chaos Spawn (20% of HP '
        'and ATK, 10 s, max 1) that hits for 80% every 1.6 s', () {
      final s = battle(c, {Slot.bl: hero('tiamat')}, [enemy('troll')]);
      final ev = <SimEvent>[];
      Actor? spawn;
      for (var i = 0; i < 660; i++) {
        final step = run(s, 1);
        ev.addAll(step);
        if (spawn == null && step.whereType<Spawn>().isNotEmpty) {
          spawn = s.minion;
        }
      }
      final spawns = ev.whereType<Spawn>().toList();
      expect(spawns.map((x) => x.id), everyElement('chaos_spawn'));
      expect(spawns.length, 2);
      expect(spawns[0].tick + 1, closeTo(ticks(15), 1));
      expect(spawns[1].tick - spawns[0].tick, ticks(15));
      expect(spawn!.baseMaxHp, kHp * 20 ~/ 100);
      expect(spawn.baseAtk, kAtk * 20 ~/ 100);
      final gone = ev.whereType<Death>().firstWhere((d) => d.unit == 'm');
      expect(gone.tick - spawns[0].tick, closeTo(ticks(10), 1));
      // Its attacks: 80% of its ATK, every 1.6 s.
      final hits = hitsIn(ev, src: 'm');
      expect(hits, isNotEmpty);
      for (final h in hits) {
        expect(
          h.amount,
          dmgTo(c, actor(s, 'e0'), 80, atk: spawn.baseAtk, matchup: h.matchup),
        );
      }
      final at = [
        for (final a in ev.whereType<Attack>().where(
          (a) => a.actor == 'm' && a.tick < gone.tick,
        ))
          a.tick,
      ];
      for (var i = 1; i < at.length; i++) {
        expect(at[i] - at[i - 1], ticks(1.6));
      }
    });

    test('ultimate Primordial Flood: 350% all; −30% DEF for 5 s', () {
      final s = battle(c, {Slot.fl: hero('tiamat')}, mixed);
      final ev = castUlt(s, Slot.fl);
      for (final id in ['e0', 'e1', 'e3']) {
        expect(
          hitsIn(ev, src: 'p0', target: id).single.amount,
          dmgTo(c, actor(s, id), 350),
        );
        expect(statusesIn(ev, 'def_down', target: id).single.ticks, ticks(5));
        final st = actor(s, id).statuses.firstWhere((x) => x.stat == 'def');
        expect(st.pct, closeTo(0.30, 1e-9));
      }
    });
  });
}

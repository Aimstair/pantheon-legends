// C7 §3: Norse unit kits (combat §9.2), basic / passive / ultimate each.
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  final storm = [
    enemy('minotaur'),
    enemy('minotaur', pos: 2),
    enemy('minotaur', pos: 3),
    enemy('minotaur', row: 'back'),
  ];

  /// Runs until two squad deaths (or [max] ticks) and records the HP of each
  /// unit right after it is revived.
  (List<SimEvent>, Map<String, int>) runRevives(BattleSim s, {int max = 3000}) {
    final ev = <SimEvent>[];
    final hpAfter = <String, int>{};
    for (var i = 0; i < max && s.result == null; i++) {
      final step = s.advance(const Duration(milliseconds: 50));
      ev.addAll(step);
      for (final r in step.whereType<Revive>()) {
        hpAfter[r.unit] = actor(s, r.unit).hp;
      }
      if (s.state == SimState.wiped) break;
      if (ev.whereType<Death>().where((d) => d.unit.startsWith('p')).length >=
          2) {
        break;
      }
    }
    return (ev, hpAfter);
  }

  group('shieldmaiden', () {
    test(
      'basic: 90% to the front enemy',
      () => checkBasic(c, 'shieldmaiden', 90),
    );

    test('passive Linden Shield: every 4th hit taken is reduced by 40%', () {
      final s = battle(
        c,
        {Slot.fl: hero('shieldmaiden', atk: 1)},
        [enemy('mummy')],
      );
      final hits = hitsIn(run(s, 400), src: 'e0', target: 'p0');
      expect(hits.length, greaterThanOrEqualTo(8));
      final atk = actor(s, 'e0').baseAtk;
      for (var i = 0; i < 8; i++) {
        final taken = (i + 1) % 4 == 0 ? 1 - 0.4 : 1.0;
        expect(hits[i].amount, dmg(c, atk, 100, 0, taken: taken), reason: '$i');
      }
    });

    test('ultimate Shield Charge: 200% front, stun 1 s, self-shield 15%', () {
      final s = battle(c, {Slot.fl: hero('shieldmaiden')}, front3);
      final ev = castUlt(s, Slot.fl);
      final h = hitsIn(ev, src: 'p0').single;
      expect(h.target, 'e0');
      expect(h.amount, dmgTo(c, actor(s, 'e0'), 200));
      final stun = statusesIn(ev, 'stun').single;
      expect((stun.target, stun.ticks), ('e0', ticks(1)));
      expect(shieldsIn(ev, target: 'p0').single.amount, kHp * 15 ~/ 100);
    });
  });

  group('shieldmaiden_jarl', () {
    test(
      'basic: 90% to the front enemy',
      () => checkBasic(c, 'shieldmaiden_jarl', 90),
    );

    test('passive Shield Brothers: allies next to it get +10% DEF', () {
      final s = battle(
        c,
        {
          Slot.fl: hero('shieldmaiden_jarl', atk: 1),
          Slot.fr: hero('sigurd', atk: 1, def: 20000),
        },
        [enemy('mummy')],
      );
      final h = firstHit(run(s, 400), 'e0', 'p1');
      expect(h.amount, dmg(c, actor(s, 'e0').baseAtk, 100, 20000 * (1 + 0.10)));
    });

    test('ultimate: 200% front, stun 1.5 s, self-shield 20%', () {
      final s = battle(c, {Slot.fl: hero('shieldmaiden_jarl')}, front3);
      final ev = castUlt(s, Slot.fl);
      expect(
        hitsIn(ev, src: 'p0').single.amount,
        dmgTo(c, actor(s, 'e0'), 200),
      );
      final stun = statusesIn(ev, 'stun').single;
      expect((stun.target, stun.ticks), ('e0', ticks(1.5)));
      expect(shieldsIn(ev, target: 'p0').single.amount, kHp * 20 ~/ 100);
    });
  });

  group('shieldmaiden_warlord', () {
    test(
      'basic: 90% to the front enemy',
      () => checkBasic(c, 'shieldmaiden_warlord', 90),
    );

    test('passive Valhalla-Bound: revives once per run at 40% HP', () {
      final s = battle(
        c,
        {Slot.fl: hero('shieldmaiden_warlord', atk: 1, hp: 20000)},
        [enemy('mummy')],
      );
      final (ev, hpAfter) = runRevives(s);
      expect(ev.whereType<Revive>().map((r) => r.unit), ['p0']);
      expect(hpAfter['p0'], 20000 * 40 ~/ 100);
      expect(ev.whereType<Death>().where((d) => d.unit == 'p0').length, 2);
    });

    test('ultimate: hits the whole front row for 200%, stun 1.5 s, '
        'shield 20%', () {
      final s = battle(
        c,
        {Slot.fl: hero('shieldmaiden_warlord')},
        [enemy('mummy'), enemy('mummy', pos: 2), enemy('mummy', row: 'back')],
      );
      final ev = castUlt(s, Slot.fl);
      final hits = hitsIn(ev, src: 'p0');
      expect(hits.map((h) => h.target).toSet(), {'e0', 'e1'});
      for (final h in hits) {
        expect(h.amount, dmgTo(c, actor(s, h.target), 200));
      }
      final stun = statusesIn(ev, 'stun').single;
      expect((stun.target, stun.ticks), ('e0', ticks(1.5)));
      expect(shieldsIn(ev, target: 'p0').single.amount, kHp * 20 ~/ 100);
    });
  });

  group('sigurd', () {
    test('basic: 115% to the front enemy', () => checkBasic(c, 'sigurd', 115));

    test("passive Dragon's Blood: +15% damage to Elites and bosses", () {
      for (final slot in [enemy('mummy', elite: true), boss('medusa')]) {
        final s = battle(c, {Slot.fl: hero('sigurd')}, [slot]);
        final h = basicsBy(run(s, 40), 'p0').first.hits.single;
        expect(
          h.amount,
          dmgTo(c, actor(s, h.target), 115, bonus: 0.15, matchup: h.matchup),
        );
      }
    });

    test('ultimate Gram: 350% to the highest-HP enemy, ignoring 30% DEF', () {
      final s = battle(
        c,
        {Slot.fl: hero('sigurd')},
        [enemy('mummy'), enemy('troll', pos: 2)],
      );
      final ev = castUlt(s, Slot.fl);
      final h = hitsIn(ev, src: 'p0').single;
      expect(h.target, 'e1'); // the Troll (Brute) has the most HP
      expect(
        h.amount,
        dmgTo(c, actor(s, 'e1'), 350, defMult: 1 - 0.30, matchup: h.matchup),
      );
    });
  });

  group('valkyrie', () {
    test(
      'basic: 100% to the front enemy',
      () => checkBasic(
        c,
        'valkyrie',
        100,
        slots: [enemy('minotaur'), enemy('minotaur', pos: 2)],
      ),
    );

    test('passive Chooser of the Slain: first ally to fall revives at 30%', () {
      final s = battle(
        c,
        {
          Slot.fl: hero('hoplite', atk: 1, hp: 20000),
          Slot.fr: hero('athena', atk: 1, hp: 20000),
          Slot.bl: hero('valkyrie', atk: 1),
        },
        [enemy('minotaur'), enemy('minotaur', pos: 2)],
      );
      final (ev, hpAfter) = runRevives(s);
      final deaths = ev.whereType<Death>().where((d) => d.unit.startsWith('p'));
      expect(deaths.length, 2);
      final revives = ev.whereType<Revive>().toList();
      expect(revives.length, 1);
      expect(revives.single.unit, deaths.first.unit);
      expect(hpAfter[deaths.first.unit], 20000 * 30 ~/ 100);
    });

    test('ultimate Ride: 180% to 3 random enemies; all allies heal 8%', () {
      final s = battle(c, {
        Slot.fl: hero('hoplite'),
        Slot.bl: hero('valkyrie'),
      }, storm);
      at(s, Slot.fl).hp = kHp ~/ 2;
      at(s, Slot.bl).hp = kHp ~/ 2;
      final ev = castUlt(s, Slot.bl);
      final hits = hitsIn(ev, src: 'p2');
      expect(hits.length, 3);
      expect(hits.map((h) => h.target).toSet().length, 3);
      for (final h in hits) {
        expect(h.amount, dmgTo(c, actor(s, h.target), 180));
      }
      for (final id in ['p0', 'p2']) {
        expect(healsIn(ev, target: id).single.amount, kHp * 8 ~/ 100);
      }
    });
  });

  group('valkyrie_queen', () {
    test(
      'basic: 100% to the front enemy',
      () => checkBasic(
        c,
        'valkyrie_queen',
        100,
        slots: [enemy('minotaur'), enemy('minotaur', pos: 2)],
      ),
    );

    test("passive Einherjar's Call: the revive is at 50% HP and the revived "
        'ally gets +20% ATK for 6 s', () {
      final s = battle(
        c,
        {
          Slot.fl: hero('hoplite', atk: 1, hp: 20000),
          Slot.bl: hero('valkyrie_queen', atk: 1),
        },
        [enemy('minotaur')],
      );
      final (ev, hpAfter) = runRevives(s);
      expect(ev.whereType<Revive>().single.unit, 'p0');
      expect(hpAfter['p0'], 20000 * 50 ~/ 100);
      final buff = statusesIn(ev, 'atk_up', target: 'p0').single;
      expect(buff.ticks, ticks(6));
      expect(buff.tick, ev.whereType<Revive>().single.tick);
    });

    test('ultimate: 180% to 3 random enemies; heal 12%; +10% ATK 5 s', () {
      final s = battle(c, {
        Slot.fl: hero('hoplite'),
        Slot.bl: hero('valkyrie_queen'),
      }, storm);
      at(s, Slot.fl).hp = kHp ~/ 2;
      at(s, Slot.bl).hp = kHp ~/ 2;
      final ev = castUlt(s, Slot.bl);
      final hits = hitsIn(ev, src: 'p2');
      expect(hits.map((h) => h.target).toSet().length, 3);
      for (final h in hits) {
        expect(h.amount, dmgTo(c, actor(s, h.target), 180));
      }
      for (final id in ['p0', 'p2']) {
        expect(healsIn(ev, target: id).single.amount, kHp * 12 ~/ 100);
        expect(statusesIn(ev, 'atk_up', target: id).single.ticks, ticks(5));
        final st = actor(s, id).statuses.firstWhere((x) => x.kind == 'buff');
        expect(st.pct, closeTo(0.10, 1e-9));
      }
    });
  });

  group('thor', () {
    test('basic: 125% to the front enemy', () => checkBasic(c, 'thor', 125));

    test("passive Mjölnir's Return: every 3rd basic attack hits twice", () {
      final s = battle(c, {Slot.fl: hero('thor', atk: 1)}, [enemy('mummy')]);
      final swings = <int, int>{};
      for (final u in basicsBy(run(s, 400), 'p0')) {
        expect(u.hits.length, 1);
        swings[u.attack.tick] = (swings[u.attack.tick] ?? 0) + 1;
      }
      final counts = swings.values.take(9).toList();
      expect(counts, [1, 1, 2, 1, 1, 2, 1, 1, 2]);
    });

    test('ultimate Thunderstrike: 450% front, 120% all others; '
        'front stunned 1.5 s', () {
      final s = battle(
        c,
        {Slot.fl: hero('thor')},
        [
          enemy('mummy'),
          enemy('mummy', pos: 2),
          enemy('serpent_priest', row: 'back'),
        ],
      );
      final ev = castUlt(s, Slot.fl);
      expect(
        hitsIn(ev, src: 'p0', target: 'e0').single.amount,
        dmgTo(c, actor(s, 'e0'), 450),
      );
      for (final id in ['e1', 'e3']) {
        expect(
          hitsIn(ev, src: 'p0', target: id).single.amount,
          dmgTo(c, actor(s, id), 120),
        );
      }
      final stun = statusesIn(ev, 'stun').single;
      expect((stun.target, stun.ticks), ('e0', ticks(1.5)));
    });
  });

  group('loki', () {
    test('basic: 100% to a random enemy, −5% ATK for 6 s (max 3 stacks)', () {
      final s = battle(c, {Slot.fl: hero('loki')}, [enemy('mummy')]);
      final ev = run(s, 300);
      final b = basicsBy(ev, 'p0');
      expect(b.length, greaterThanOrEqualTo(4));
      expect(b.first.hits.single.amount, dmgTo(c, actor(s, 'e0'), 100));
      expect(statusesIn(ev, 'atk_down', target: 'e0').first.ticks, ticks(6));
      final st = actor(
        s,
        'e0',
      ).statuses.singleWhere((x) => x.kind == 'debuff' && x.stat == 'atk');
      expect(st.pct, closeTo(0.05, 1e-9));
      expect(st.stacks, 3);
    });

    test('passive Shapeshifter: 15% dodge', () {
      final s = battle(c, {
        Slot.fl: hero('loki', atk: 1, hp: 100000000),
      }, front3);
      final hits = run(
        s,
        2400,
      ).whereType<Hit>().where((h) => h.target == 'p0' && !h.dot).toList();
      expect(hits.length, greaterThan(100));
      final rate = hits.where((h) => h.dodged).length / hits.length;
      expect(rate, inInclusiveRange(0.08, 0.24));
    });

    test('ultimate Mischief: 200% all; −25% ATK and −20% DEF for 5 s', () {
      final s = battle(
        c,
        {Slot.fl: hero('loki')},
        [
          enemy('mummy'),
          enemy('mummy', pos: 2),
          enemy('serpent_priest', row: 'back'),
        ],
      );
      final ev = castUlt(s, Slot.fl);
      for (final id in ['e0', 'e1', 'e3']) {
        expect(
          hitsIn(ev, src: 'p0', target: id).single.amount,
          dmgTo(c, actor(s, id), 200),
        );
        expect(statusesIn(ev, 'atk_down', target: id).single.ticks, ticks(5));
        expect(statusesIn(ev, 'def_down', target: id).single.ticks, ticks(5));
        final a = actor(s, id);
        double pct(String stat) =>
            a.statuses.firstWhere((x) => x.stat == stat).pct;
        expect(pct('atk'), closeTo(0.25, 1e-9));
        expect(pct('def'), closeTo(0.20, 1e-9));
      }
    });
  });

  group('ymir', () {
    test('basic: 110% to the whole front row', () {
      final s = battle(
        c,
        {Slot.fl: hero('ymir')},
        [enemy('mummy'), enemy('mummy', pos: 2), enemy('mummy', row: 'back')],
      );
      final u = basicsBy(run(s, 40), 'p0').first;
      expect(u.hits.map((h) => h.target).toSet(), {'e0', 'e1'});
      for (final h in u.hits) {
        expect(h.amount, dmgTo(c, actor(s, h.target), 110));
      }
    });

    test('passive Primordial Frost: attackers lose 5% SPD for 4 s '
        '(max 4 stacks)', () {
      final s = battle(c, {Slot.fl: hero('ymir', atk: 1)}, [enemy('mummy')]);
      final ev = run(s, 300);
      expect(hitsIn(ev, src: 'e0', target: 'p0').length, greaterThan(5));
      expect(statusesIn(ev, 'slow', target: 'e0').first.ticks, ticks(4));
      final st = actor(
        s,
        'e0',
      ).statuses.singleWhere((x) => x.kind == 'debuff' && x.stat == 'spd');
      expect(st.pct, closeTo(0.05, 1e-9));
      expect(st.stacks, 4);
    });

    test("ultimate Rime-Giant's Wrath: taunt 5 s, self-shield 30%; "
        '200% all and freeze 1.5 s', () {
      final s = battle(
        c,
        {Slot.fl: hero('ymir')},
        [enemy('mummy'), enemy('mummy', pos: 2), enemy('mummy', row: 'back')],
      );
      final ev = castUlt(s, Slot.fl);
      expect(statusesIn(ev, 'taunt', target: 'p0').single.ticks, ticks(5));
      expect(shieldsIn(ev, target: 'p0').single.amount, kHp * 30 ~/ 100);
      for (final id in ['e0', 'e1', 'e3']) {
        expect(
          hitsIn(ev, src: 'p0', target: id).single.amount,
          dmgTo(c, actor(s, id), 200),
        );
        expect(statusesIn(ev, 'freeze', target: id).single.ticks, ticks(1.5));
      }
    });
  });
}

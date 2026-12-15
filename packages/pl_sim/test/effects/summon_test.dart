// C3 §6.2 `summon`: Tiamat's Mother of Monsters: every 15 s a Chaos Spawn
// ally with 20% of Tiamat's HP and ATK, lasting 10 s, max 1 (combat §9.4).
// It attacks every 1.6 s for 80% of its ATK, is targetable as front row and
// doesn't count toward wipes.
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  late Skill rule;
  late Effect e;
  late BattleSim s;
  late List<SimEvent> ev;
  setUp(() {
    rule = passiveWith(c, 'tiamat', EffectType.summon);
    e = rule.effects.single;
    s = sim(c, {
      Slot.fl: unit('hoplite', hp: 100000000, atk: 1, energyGain: noUlt),
      Slot.bl: unit('tiamat', hp: 10000, atk: 1000, energyGain: noUlt),
    }, stage([enemy('minotaur')], d: 0));
    // D 0 so the Minotaur's hits can't cut a Spawn's 10 s short.
    actor(s, 'e0').hp = 1000000000; // outlive two summons
    ev = runUntil(s, (x) => false, maxTicks: ticks(rule.trigger!.s! * 2 + 2));
  });

  test('spawns every 15 s with 20% of Tiamat\'s HP and ATK', () {
    final spawns = ev.whereType<Spawn>().where((x) => x.unit == 'm').toList();
    expect(spawns.length, 2);
    expect(spawns.first.tick, ticks(rule.trigger!.s!) - 1);
    expect(spawns[1].tick - spawns[0].tick, ticks(rule.trigger!.s!));
    final m = actor(s, 'm');
    expect(m.baseMaxHp, (10000 * e.statPct! / 100).floor());
    expect(m.baseAtk, (1000 * e.statPct! / 100).floor());
  });

  test('lasts 10 s', () {
    final spawn = ev.whereType<Spawn>().firstWhere((x) => x.unit == 'm');
    final gone = ev.whereType<Death>().firstWhere((x) => x.unit == 'm');
    expect(gone.tick - spawn.tick, ticks(e.s!));
  });

  test('attacks every 1.6 s for 80% of its ATK', () {
    final md = c.units.minions[e.unit]!;
    final spawn = ev.whereType<Spawn>().firstWhere((x) => x.unit == 'm');
    final gone = ev.whereType<Death>().firstWhere((x) => x.unit == 'm');
    final mine = hits(
      ev,
      src: 'm',
    ).where((h) => h.tick > spawn.tick && h.tick <= gone.tick).toList();
    expect(mine.length, greaterThanOrEqualTo(5));
    for (final h in mine) {
      expect(
        h.amount,
        expectedDamage(
          c,
          atk: (1000 * e.statPct! / 100).floor(),
          pct: md.basicPct,
          def: actor(s, 'e0').baseDef,
          elem: elementMult(c, md.element, actor(s, 'e0').element),
        ),
      );
    }
    for (var i = 1; i < mine.length; i++) {
      expect(mine[i].tick - mine[i - 1].tick, ticks(md.attackIntervalS));
    }
  });

  test('enemies can target it as a front-row unit', () {
    final s2 = sim(c, {
      Slot.bl: unit('tiamat', hp: 100000000, atk: 1, energyGain: noUlt),
    }, stage([for (var p = 1; p <= 3; p++) enemy('minotaur', pos: p)], d: 150));
    final ev2 = runUntil(s2, (x) => false, maxTicks: ticks(26));
    expect(ev2.whereType<Spawn>().where((x) => x.unit == 'm'), isNotEmpty);
    // Grunts hit only the front row; the Spawn is the only front-row target.
    expect(hits(ev2, tgt: 'm'), isNotEmpty);
    final spawn = ev2.whereType<Spawn>().first.tick;
    expect(
      hits(ev2, tgt: 'p2').where((h) => h.tick > spawn && h.source != 'e0'),
      isNotEmpty,
      reason: 'with the Spawn gone, the back row is hit again',
    );
  });

  test('does not count toward a wipe', () {
    final s2 = sim(c, {
      Slot.bl: unit('tiamat', hp: 100, atk: 1, energyGain: noUlt),
    }, stage([enemy('satyr_piper', row: 'back')], d: 150));
    runUntil(s2, (x) => x.state == SimState.wiped, maxTicks: ticks(60));
    expect(s2.state, SimState.wiped);
  });
}

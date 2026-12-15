// C3 §6.2 `spawn`: a boss mechanic adds enemies to free slots. Tiamat spawns
// 2 Chaos Monsters every 20 s; Kronos summons 2 Titan Elites at 50% HP, once
// (combat §11.5).
import 'dart:math' as math;

import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  test('Chaos Rises: 2 Chaos Monsters every 20 s, in free slots', () {
    final m = mechanic(c, 'tiamat_boss', 'chaos_rises');
    final e = m.effects.single;
    final s = sim(c, {
      Slot.fl: unit('sigurd', hp: 1000000000, atk: 1, energyGain: noUlt),
    }, stage([boss('tiamat_boss')], chapter: 4));
    final ev = runUntil(s, (x) => false, maxTicks: ticks(m.everyS!) + 2);
    final fire = ev.whereType<MechanicFire>().firstWhere(
      (x) => x.mechanicId == 'chaos_rises',
    );
    final sp = ev.whereType<Spawn>().where((x) => x.tick == fire.tick).toList();
    expect(sp.length, e.n);
    expect(sp.every((x) => x.id == e.enemy), isTrue);
    // The boss holds front pos 2 (e1): the spawns take front pos 1 and 3.
    expect(sp.map((x) => x.unit).toSet(), {'e0', 'e2'});
  });

  test('Kronos: 2 Titan Elites when HP drops below 50%, only once', () {
    final m = mechanic(c, 'kronos_boss', 'titans');
    final e = m.effects.single;
    final s = sim(c, {
      Slot.fl: unit('sigurd', hp: 1000000000, atk: 50, energyGain: noUlt),
    }, stage([boss('kronos_boss')]));
    final k = actor(s, 'e1');
    k.hp = (k.baseMaxHp * m.atHpBelow!).floor() + 1;
    final ev = runUntil(s, (x) => false, maxTicks: ticks(30));
    final sp = ev.whereType<Spawn>().toList();
    expect(sp.length, e.n);
    expect(sp.every((x) => x.id == e.enemy), isTrue);
    for (final x in sp) {
      final t = actor(s, x.unit);
      expect(t.elite, isTrue);
      final arch = c.enemies.archetypes[c.enemyById[e.enemy]!.archetype]!;
      expect(t.baseMaxHp, (arch.hp * c.enemies.elite.hpMult).floor());
    }
    expect(
      ev.whereType<MechanicFire>().where((x) => x.mechanicId == 'titans'),
      hasLength(1),
    );
    expect(k.hp, lessThan(k.baseMaxHp * m.atHpBelow!));
    expect(math.max(0, k.hp), greaterThan(0));
  });
}

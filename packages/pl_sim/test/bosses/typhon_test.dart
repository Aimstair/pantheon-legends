// C7 §3 boss mechanics: Typhon, Raid I (combat §11.5). Fixed D 80. Storm
// Front every 15 s: 100% ATK to all allies and stuns a random unit 1 s.
import 'dart:math' as math;

import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '../support.dart';
import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  test('data matches combat §11.5', () {
    final b = c.bossById['typhon']!;
    expect(b.kind, 'raid');
    expect(b.d, 80);
    expect(b.hpMult, 999);
    final m = mechanic(c, 'typhon', 'storm_front');
    expect(m.everyS, 15);
    expect(m.warnS, 2);
    final dmg = m.effects.firstWhere((e) => e.type == EffectType.damage);
    expect(dmg.target, 'ally.all');
    expect(dmg.pct, 100);
    final stun = m.effects.firstWhere((e) => e.type == EffectType.stun);
    expect(stun.target, 'ally.random');
    expect(stun.s, 1);
  });

  test('Storm Front fires every 15 s with a 2 s warning', () {
    final s = raid(c, 'typhon', dummySquad('ishtar'));
    expectTimed(
      runTo(s, ticks(89)),
      'storm_front',
      everyS: 15,
      warnS: 2,
      minFires: 5,
    );
  });

  test('100% ATK to all allies and a 1 s stun on one random unit', () {
    // Ishtar (divine) is neutral against Typhon (storm); DEF 0. (Perseus would
    // block the stun with his passive.)
    final s = raid(c, 'typhon', dummySquad('ishtar'));
    final ty = bossOf(s);
    final atk =
        (c.enemies.archetypes['grunt']!.atk *
                c.bosses.template.atkXGrunt *
                (1 + (c.bossById['typhon']!.statTweak['atk'] ?? 0)) *
                math.pow(c.constants.enemyGrowth, 80))
            .floor();
    expect(ty.baseAtk, atk);
    final ev = runTo(s, ticks(89));
    final stunned = <String>{};
    for (final f in fires(ev, 'storm_front')) {
      final hits = ev
          .whereType<Hit>()
          .where((h) => h.source == ty.id && h.tick == f.tick && !h.dot)
          .toList();
      expect(hits.map((h) => h.target).toSet(), {'p0', 'p1', 'p2', 'p3'});
      expect(hits.map((h) => h.amount), everyElement(atk));
      final st = ev
          .whereType<StatusApplied>()
          .where((e) => e.status == 'stun' && e.tick == f.tick)
          .toList();
      expect(st, hasLength(1));
      expect(st.single.ticks, ticks(1));
      stunned.add(st.single.target);
    }
    expect(stunned.length, greaterThan(1), reason: 'random target');
  });
}

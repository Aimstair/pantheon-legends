// C3 §6.2 `every_n`: an inner effect on every n-th action. Linden Shield
// (every 4th hit taken is reduced by 40%) and Mjölnir's Return (every 3rd
// basic attack hits twice), combat §9.2.
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  test('Linden Shield: every 4th hit taken is reduced by 40%', () {
    final e = passiveEffect(c, 'shieldmaiden', EffectType.everyN);
    expect(e.action, 'hit_taken');
    final s = sim(c, {
      Slot.fl: unit('shieldmaiden', atk: 1, energyGain: noUlt),
    }, stage([enemy('minotaur')], d: 100));
    final ev = runUntil(s, (x) => false, maxTicks: ticks(30));
    final taken = hits(ev, src: 'e0', tgt: 'p0').toList();
    expect(taken.length, greaterThanOrEqualTo(e.n! * 2));
    final e0 = actor(s, 'e0');
    final p0 = actor(s, 'p0');
    for (var i = 0; i < taken.length; i++) {
      final nth = (i + 1) % e.n! == 0;
      expect(
        taken[i].amount,
        dmg(c, e0, p0, 100, taken: nth ? e.effect!.pct! / 100 : 0),
        reason: 'hit ${i + 1}',
      );
    }
  });

  test('Mjölnir\'s Return: the n-th, 2n-th ... basic attacks hit twice', () {
    final e = passiveEffect(c, 'thor', EffectType.everyN);
    expect(e.action, 'basic_attack');
    final s = sim(c, {
      Slot.fl: unit('thor', atk: 200, energyGain: noUlt),
    }, stage([enemy('minotaur')], d: 150));
    final ev = runUntil(s, (x) => false, maxTicks: ticks(15));
    final perAttack = <int>[];
    var lastTick = -1;
    for (final a in ev.whereType<Attack>()) {
      if (a.actor != 'p0' || a.kind != AttackKind.basic) continue;
      if (a.tick == lastTick) {
        perAttack[perAttack.length - 1]++;
      } else {
        perAttack.add(1);
        lastTick = a.tick;
      }
    }
    expect(perAttack.length, greaterThanOrEqualTo(e.n! * 2));
    for (var i = 0; i < perAttack.length; i++) {
      final nth = (i + 1) % e.n! == 0;
      expect(perAttack[i], nth ? e.effect!.n : 1, reason: 'basic ${i + 1}');
    }
  });
}

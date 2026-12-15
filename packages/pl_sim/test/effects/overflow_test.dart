// C3 §6.2 `overflow`: Perseus's Wings of Hermes: 360% to the lowest-HP enemy;
// if it falls, 50% of the damage dealt carries to the next lowest-HP enemy
// (combat §9.5, condition `target_dies`).
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  List<WaveSlot> wave() => [
    enemy('harpy'), // HP 300: the lowest
    enemy('minotaur', pos: 2), // HP 400: next lowest
    enemy('cyclops', pos: 3), // HP 900
  ];

  test('a kill carries 50% of the damage to the next lowest-HP enemy', () {
    final main = ultEffect(c, 'perseus', EffectType.damage);
    final over = ultEffect(c, 'perseus', EffectType.overflow);
    final s = sim(c, {
      Slot.fl: unit('perseus', energyGain: noUlt),
    }, stage(wave(), startEnergy: {'perseus': 100}));
    final harpy = actor(s, 'e0');
    final hpBefore = harpy.hp;
    final raw = dmg(c, actor(s, 'p0'), harpy, main.pct!);
    expect(raw, greaterThan(hpBefore)); // the setup kills the Harpy

    final ev = step(s);
    final ult = hits(ev, src: 'p0').toList();
    expect(ult.first.target, 'e0');
    expect(harpy.alive, isFalse);
    final carried = ult.where((h) => h.target != 'e0').toList();
    expect(carried.length, 1);
    expect(carried.single.target, 'e1');
    // "Damage dealt" is at least the HP the Harpy lost and at most the full
    // hit; 50% of either bounds the carried amount.
    expect(
      carried.single.amount,
      inInclusiveRange(
        (hpBefore * over.pct! / 100).floor(),
        (raw * over.pct! / 100).floor(),
      ),
    );
  });

  test('no carry when the target survives', () {
    final s = sim(c, {
      Slot.fl: unit('perseus', energyGain: noUlt),
    }, stage(wave(), d: 150, startEnergy: {'perseus': 100}));
    final ev = step(s);
    expect(actor(s, 'e0').alive, isTrue);
    expect(hits(ev, src: 'p0').map((h) => h.target).toSet(), {'e0'});
  });
}

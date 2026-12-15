// C3 §6.2 `survive_lethal`: the Oracle's Foresight: the first lethal hit on
// any ally each run leaves them at 1 HP (combat §9.4).
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  test('the first lethal hit leaves the ally at 1 HP; the next one kills', () {
    final e = passiveEffect(c, 'priestess_oracle', EffectType.surviveLethal);
    final s = sim(c, {
      Slot.fl: unit('sigurd', hp: 1000, atk: 1, energyGain: noUlt),
      Slot.bl: unit(
        'priestess_oracle',
        hp: 100000000,
        atk: 1,
        energyGain: noUlt,
      ),
    }, stage([enemy('cyclops')], d: 40));
    final p0 = actor(s, 'p0');
    var saved = 0;
    for (var i = 0; i < ticks(60) && p0.alive; i++) {
      final hpBefore = p0.hp;
      final ev = step(s);
      final taken = hits(ev, tgt: 'p0').toList();
      if (taken.isNotEmpty && p0.alive && p0.hp == e.hp) {
        // The hit was lethal: it took exactly the HP above 1.
        expect(taken.last.amount, hpBefore - e.hp!.toInt());
        saved++;
      }
    }
    expect(saved, 1);
    expect(p0.alive, isFalse); // once per run
  });
}

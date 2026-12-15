// C3 §6.2 `energy_set`: Kronos's Scythe of Ages sets the ally with the least
// Energy to 50 (combat §9.1).
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  test('the ally with the least Energy is set to 50', () {
    final e = ultEffect(c, 'kronos', EffectType.energySet);
    final s = sim(
      c,
      {
        Slot.fl: unit('kronos', energyGain: noUlt),
        Slot.fr: unit('sigurd', energyGain: noUlt),
        Slot.bl: unit('hoplite', energyGain: noUlt),
      },
      stage(
        [enemy('minotaur')],
        d: 150,
        startEnergy: {'kronos': 100, 'sigurd': 10, 'hoplite': 40},
      ),
    );
    step(s);
    expect(actor(s, 'p1').energy, e.n! * 100); // set to 50, not +50
    expect(actor(s, 'p2').energy, 4000); // untouched
  });
}

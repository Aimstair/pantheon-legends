// C3 §6.2 `energy_start`: Energy at the start of a run. Oracle's Sight starts
// its holder at 50 Energy; Attunement never scales `energy_start` (C2 §6.3,
// combat §8.2).
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  Effect e() => c.blessingById['oracles_sight']!.effects.firstWhere(
    (x) => x.type == EffectType.energyStart,
  );

  test('Oracle\'s Sight starts its holder at 50 Energy, unscaled', () {
    final s = sim(c, {
      Slot.fl: unit(
        'sigurd',
        energyGain: noUlt,
        blessing: 'oracles_sight',
        blessingScale: 1.4,
      ),
      Slot.fr: unit('sigurd', energyGain: noUlt),
    }, stage([enemy('minotaur')]));
    expect(actor(s, 'p0').energy, e().n! * 100);
    expect(actor(s, 'p1').energy, 0);
  });

  test('it applies once per run, not again at the next wave', () {
    final s = sim(c, {
      Slot.fl: unit(
        'sigurd',
        atk: 100000,
        energyGain: noUlt,
        blessing: 'oracles_sight',
      ),
    }, stage([enemy('minotaur')], waves: 2));
    runUntil(s, (x) => x.waveIndex == 1);
    step(s);
    expect(s.waveIndex, 1);
    final p0 = actor(s, 'p0');
    expect(p0.energy, lessThan(e().n! * 100 + 100)); // no second +50
    expect(p0.energy, greaterThanOrEqualTo(e().n! * 100));
  });
}

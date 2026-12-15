// C3 §6.2 `slow`: −X% SPD; bosses get 50% shorter slows (combat §6). SPD
// changes the next attack interval (combat §3.1).
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  test('Scythe of Ages: slow 30% for 4 s; bosses 2 s', () {
    final e = ultEffect(c, 'kronos', EffectType.slow);
    final s = sim(
      c,
      {Slot.fl: unit('kronos', energyGain: noUlt)},
      stage(
        [enemy('minotaur'), boss('medusa')],
        d: 150,
        startEnergy: {'kronos': 100},
      ),
    );
    final sl = applied(step(s), 'slow').toList();
    expect(sl.map((x) => x.target).toSet(), {'e0', 'e1'});
    final half = (ticks(e.s!) * c.constants.bossControlDurationMult).round();
    for (final x in sl) {
      expect(x.ticks, x.target == 'e1' ? half : ticks(e.s!));
    }
  });

  test('a slowed enemy attacks at its slowed interval', () {
    final e = ultEffect(c, 'kronos', EffectType.slow);
    final s = sim(c, {
      Slot.fl: unit('kronos', hp: 100000000, atk: 1, energyGain: noUlt),
    }, stage([enemy('minotaur')], d: 150, startEnergy: {'kronos': 100}));
    final ev = runTo(s, ticks(e.s!));
    final at = ev
        .whereType<Attack>()
        .where((a) => a.actor == 'e0')
        .map((a) => a.tick)
        .toList();
    expect(at.length, greaterThanOrEqualTo(2));
    // Minotaur SPD (Grunt 90 × its own Q57 tweak) × (1 − 0.30);
    // interval = 1.6 s × 100 / SPD.
    final spd =
        c.enemies.archetypes['grunt']!.spd *
        (1 + (c.enemyById['minotaur']!.statTweak['spd'] ?? 0)) *
        (1 - e.pct! / 100);
    final interval = c.constants.attackIntervalBaseS * 20 * 100 / spd;
    expect(at[1] - at[0], closeTo(interval, 1));
  });
}

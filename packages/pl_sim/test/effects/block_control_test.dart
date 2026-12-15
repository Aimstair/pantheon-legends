// C3 §6.2 `block_control`: Perseus's Mirrored Shield: the first stun, freeze
// or petrify on Perseus each wave is blocked (combat §9.5); the rest of the
// squad is still hit.
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  test('the first Stone Gaze is blocked for Perseus only; the next lands', () {
    final e = passiveEffect(c, 'perseus', EffectType.blockControl);
    expect(e.statuses, contains('petrify'));
    final gaze = mechanic(c, 'medusa', 'stone_gaze');
    final s = sim(c, {
      Slot.fl: unit('perseus', hp: 100000000, atk: 1, energyGain: noUlt),
      Slot.fr: unit('sigurd', hp: 100000000, atk: 1, energyGain: noUlt),
    }, stage([boss('medusa')]));
    final ev = runUntil(s, (x) => false, maxTicks: ticks(gaze.everyS! * 2) + 2);
    final fires = ev
        .whereType<MechanicFire>()
        .where((m) => m.mechanicId == gaze.id)
        .toList();
    expect(fires.length, 2);
    final onPerseus = applied(ev, 'petrify', tgt: 'p0').toList();
    final onSigurd = applied(ev, 'petrify', tgt: 'p1').toList();
    expect(onSigurd.map((x) => x.tick), [fires[0].tick, fires[1].tick]);
    expect(onPerseus.map((x) => x.tick), [fires[1].tick]);
  });

  test('the block comes back each wave', () {
    final s = sim(c, {
      Slot.fl: unit('perseus', hp: 100000000, atk: 100000, energyGain: noUlt),
    }, stage([enemy('minotaur')], waves: 2));
    final p0 = actor(s, 'p0');
    runUntil(s, (x) => x.waveIndex == 1);
    step(s);
    expect(
      p0.blockControlLeft,
      passiveEffect(c, 'perseus', EffectType.blockControl).n,
    );
  });
}

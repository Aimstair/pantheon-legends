// C3 §6.2 `immune`: Heracles, Ascended's Apotheosis: immune to stun
// (combat §9.1). Other controls still apply.
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  test('Bull of Heaven\'s Charge stuns the front row except Heracles', () {
    final e = passiveEffect(c, 'heracles_ascended', EffectType.immune);
    expect(e.statuses, ['stun']);
    final charge = mechanic(c, 'bull_heaven', 'charge');
    final s = sim(c, {
      Slot.fl: unit(
        'heracles_ascended',
        hp: 1000000000,
        atk: 1,
        energyGain: noUlt,
      ),
      Slot.fr: unit('sigurd', hp: 1000000000, atk: 1, energyGain: noUlt),
    }, raid('bull_heaven'));
    final ev = runUntil(s, (x) => false, maxTicks: ticks(charge.everyS!) + 2);
    expect(ev.whereType<MechanicFire>(), isNotEmpty);
    expect(applied(ev, 'stun', tgt: 'p1'), isNotEmpty);
    expect(applied(ev, 'stun', tgt: 'p0'), isEmpty);
  });

  test('immune to stun is not immune to petrify', () {
    final s = sim(c, {
      Slot.fl: unit(
        'heracles_ascended',
        hp: 1000000000,
        atk: 1,
        energyGain: noUlt,
      ),
    }, stage([boss('medusa')]));
    final ev = runUntil(s, (x) => false, maxTicks: ticks(13));
    expect(applied(ev, 'petrify', tgt: 'p0'), isNotEmpty);
  });
}

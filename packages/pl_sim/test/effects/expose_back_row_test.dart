// C3 §6.2 `expose_back_row`: Bull of Heaven's Charge: the back row becomes
// targetable as front row for 4 s (combat §11.5).
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  test('the Bull hits the back row only while it is exposed', () {
    final m = mechanic(c, 'bull_heaven', 'charge');
    final e = m.effects.firstWhere((x) => x.type == EffectType.exposeBackRow);
    final s2 = sim(c, {
      for (final slot in [Slot.fl, Slot.fr, Slot.bl, Slot.br])
        slot: unit('sigurd', hp: 1000000000, atk: 1, energyGain: noUlt),
    }, raid('bull_heaven'));
    final all = runAll(s2);
    final fires = all
        .whereType<MechanicFire>()
        .where((x) => x.mechanicId == m.id)
        .map((x) => x.tick)
        .toList();
    expect(fires.length, greaterThanOrEqualTo(5));
    bool exposed(int t) => fires.any((f) => t >= f && t < f + ticks(e.s!));
    final back = hits(
      all,
      src: 'e1',
      dot: false,
    ).where((h) => h.target == 'p2' || h.target == 'p3').toList();
    expect(back, isNotEmpty);
    expect(back.every((h) => exposed(h.tick)), isTrue);
  });
}

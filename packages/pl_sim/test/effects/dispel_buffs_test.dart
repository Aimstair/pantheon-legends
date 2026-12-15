// C3 §6.2 `dispel_buffs`: Apep's Swallow the Light: 600% to the highest-ATK
// enemy, removing its buffs (combat §9.3).
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  test('removes buffs only: the target keeps its debuffs', () {
    final s = sim(
      c,
      {
        Slot.fl: unit('apep', atk: 100, energyGain: noUlt),
        Slot.fr: unit('loki', atk: 1, energyGain: noUlt),
      },
      stage([enemy('minotaur')], d: 150, startEnergy: {'apep': 100}),
      auto: false,
    );
    final e0 = actor(s, 'e0');
    runUntil(s, (x) => e0.hasStatus('debuff'), maxTicks: ticks(3));
    expect(e0.hasStatus('debuff'), isTrue); // Loki's ATK down
    s.tapUltimate(Slot.fl);
    final ev = step(s);
    expect(ev.whereType<UltCast>().single.unit, 'p0');
    expect(e0.hasStatus('debuff'), isTrue);
  });

  test(
    'removes the buffs of the highest-ATK enemy',
    () {},
    skip:
        'DOC QUESTION: no enemy in the content gets a removable buff; is '
        'Fenrir\'s enrage (a boss `passive_stat`) a buff Apep removes?',
  );
}

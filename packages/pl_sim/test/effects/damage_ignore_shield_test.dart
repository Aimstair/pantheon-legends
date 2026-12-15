// C3 §6.2 `damage_ignore_shield`: damage that skips shields and goes straight
// to HP. Gilgamesh's Fall of Humbaba: 420% to the front enemy, ignoring
// shields (combat §9.4).
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  test('Fall of Humbaba goes through a Guard shield to HP', () {
    final e = ultEffect(c, 'gilgamesh', EffectType.damageIgnoreShield);
    // An Elite with Guard shields itself for 20% of max HP every 10 s.
    final s = sim(
      c,
      {Slot.fl: unit('gilgamesh', atk: 100, energyGain: noUlt)},
      stage(
        [enemy('minotaur', elite: true, skill: 'guard')],
        d: 100,
        startEnergy: {'gilgamesh': 100},
      ),
      auto: false,
    );
    final e0 = actor(s, 'e0');
    runUntil(s, (x) => e0.shieldTotal > 0, maxTicks: ticks(12));
    final shieldBefore = e0.shieldTotal;
    final hpBefore = e0.hp;
    expect(shieldBefore, greaterThan(0));

    s.tapUltimate(Slot.fl);
    final ev = step(s);
    expect(ev.whereType<UltCast>().single.unit, 'p0');
    final ult = hits(ev, src: 'p0').first;
    final expected = dmg(c, actor(s, 'p0'), e0, e.pct!);
    expect(ult.target, 'e0');
    expect(ult.shieldAbsorbed, 0);
    expect(ult.amount, expected);
    expect(e0.shieldTotal, shieldBefore);
    expect(e0.hp, hpBefore - expected);
  });
}

// C3 §6.2 `heal_from_damage`: Anubis's Judgment: allies split a heal equal to
// 30% of the damage dealt (combat §9.3, target `ally.all_split`).
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  test('allies split 30% of the ultimate\'s damage dealt', () {
    final e = ultEffect(c, 'anubis', EffectType.healFromDamage);
    final lifesteal = passiveEffect(c, 'anubis', EffectType.passiveStat);
    expect(lifesteal.stat, 'lifesteal');
    final s = sim(
      c,
      {
        Slot.fl: unit('anubis', hp: 20000, atk: 1000, energyGain: noUlt),
        Slot.fr: unit('sigurd', hp: 20000, atk: 1, energyGain: noUlt),
      },
      stage(
        [enemy('cyclops'), enemy('cyclops', pos: 2)],
        d: 120,
        startEnergy: {'anubis': 100},
      ),
      auto: false,
    );
    runTo(s, ticks(10));
    final p0 = actor(s, 'p0');
    final p1 = actor(s, 'p1');
    final miss0 = s.maxHpOf(p0) - p0.hp;
    final miss1 = s.maxHpOf(p1) - p1.hp;
    s.tapUltimate(Slot.fl);
    final ev = step(s);
    expect(ev.whereType<UltCast>().single.unit, 'p0');

    final ultHit = hits(ev, src: 'p0').first;
    final dealt = ultHit.amount + ultHit.shieldAbsorbed;
    final each = (dealt * e.pct! / 100 / 2).floor();
    int capped(int v, int missing) => v < missing ? v : missing;

    // Anubis's own 6% lifesteal lands first, on the hit itself.
    final ls = capped((dealt * lifesteal.pct! / 100).floor(), miss0);
    final toP0 = ev
        .whereType<Heal>()
        .where((h) => h.source == 'p0' && h.target == 'p0')
        .map((h) => h.amount)
        .toList();
    final toP1 = ev
        .whereType<Heal>()
        .where((h) => h.source == 'p0' && h.target == 'p1')
        .map((h) => h.amount)
        .toList();
    expect(toP1.first, capped(each, miss1));
    expect(toP0, contains(capped(each, miss0 - ls)));
  });
}

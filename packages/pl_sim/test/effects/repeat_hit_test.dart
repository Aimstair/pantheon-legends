// C3 §6.2 `repeat_hit`: Thor's Mjölnir's Return: every 3rd basic attack hits
// twice (combat §9.2). The cadence (`every_n`) is in every_n_test.dart; this
// file checks the extra hit itself.
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  test('the repeated basic hits the same target for the same amount', () {
    final rep = passiveEffect(c, 'thor', EffectType.everyN).effect!;
    expect(rep.type, EffectType.repeatHit);
    final pct = basicEffect(c, 'thor', EffectType.damage).pct!;
    final s = sim(c, {
      Slot.fl: unit('thor', atk: 200, energyGain: noUlt),
    }, stage([enemy('minotaur')], d: 150));
    final ev = runUntil(s, (x) => false, maxTicks: ticks(10));
    final basics = ev
        .whereType<Attack>()
        .where((a) => a.actor == 'p0' && a.kind == AttackKind.basic)
        .toList();
    final byTick = <int, List<Attack>>{};
    for (final a in basics) {
      (byTick[a.tick] ??= []).add(a);
    }
    final doubles = byTick.values.where((l) => l.length > 1).toList();
    expect(doubles, isNotEmpty);
    for (final d in doubles) {
      expect(d.length, rep.n);
      expect(d.map((a) => a.targets.single).toSet().length, 1);
      final hs = hits(ev, src: 'p0').where((h) => h.tick == d.first.tick);
      expect(hs.length, rep.n);
      for (final h in hs) {
        expect(h.amount, dmg(c, actor(s, 'p0'), actor(s, 'e0'), pct));
      }
    }
  });
}

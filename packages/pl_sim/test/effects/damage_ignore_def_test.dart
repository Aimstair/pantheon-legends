// C3 §6.2 `damage_ignore_def`: damage that ignores `ignore`% of the target's
// DEF. Sigurd's Gram: 350% to the highest-HP enemy, ignoring 30% of its DEF
// (combat §9.2).
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  test('Gram hits the highest-HP enemy with 30% of its DEF ignored', () {
    final e = ultEffect(c, 'sigurd', EffectType.damageIgnoreDef);
    final s = sim(
      c,
      {Slot.fl: unit('sigurd', energyGain: noUlt)},
      stage(
        [enemy('minotaur'), enemy('cyclops', pos: 2)],
        d: 120,
        startEnergy: {'sigurd': 100},
      ),
    );
    final ev = step(s);
    final h = hits(ev, src: 'p0').single;
    expect(h.target, 'e1'); // Cyclops (Brute) has the most HP
    final tgt = actor(s, 'e1');
    final def = tgt.baseDef * (1 - e.ignore! / 100);
    expect(h.amount, dmg(c, actor(s, 'p0'), tgt, e.pct!, def: def));
    expect(h.amount, greaterThan(dmg(c, actor(s, 'p0'), tgt, e.pct!)));
  });

  test('ignoring DEF stacks with Dragon\'s Blood on an Elite', () {
    final e = ultEffect(c, 'sigurd', EffectType.damageIgnoreDef);
    final bonus = passiveEffect(c, 'sigurd', EffectType.passiveStat).pct!;
    final s = sim(
      c,
      {Slot.fl: unit('sigurd', energyGain: noUlt)},
      stage(
        [enemy('minotaur', elite: true)],
        d: 120,
        startEnergy: {'sigurd': 100},
      ),
    );
    final h = hits(step(s), src: 'p0').single;
    final tgt = actor(s, 'e0');
    expect(
      h.amount,
      dmg(
        c,
        actor(s, 'p0'),
        tgt,
        e.pct!,
        def: tgt.baseDef * (1 - e.ignore! / 100),
        bonus: bonus / 100,
      ),
    );
  });
}

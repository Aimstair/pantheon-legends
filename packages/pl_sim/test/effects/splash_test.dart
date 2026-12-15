// C3 §6.2 `splash`: Heracles, Ascended: 450% to the front enemy, plus 50%
// splash to adjacent enemies (combat §9.1). Adjacency (C2 §4.2): same-row
// neighbours (pos ± 1) plus the slot with the same pos in the other row.
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  List<Hit> splashHits(BattleSim s, List<SimEvent> ev) {
    final all = hits(ev, src: 'p0').toList();
    // The first hit is the 450% on the front enemy; the rest are splash.
    return all.sublist(1);
  }

  test('splash hits the enemies adjacent to the front enemy (E1)', () {
    final e = ultEffect(c, 'heracles_ascended', EffectType.splash);
    final s = sim(
      c,
      {Slot.fl: unit('heracles_ascended', energyGain: noUlt)},
      stage(
        [
          for (var p = 1; p <= 3; p++) enemy('minotaur', pos: p),
          enemy('minotaur', row: 'back', pos: 1),
          enemy('minotaur', row: 'back', pos: 2),
        ],
        d: 150,
        startEnergy: {'heracles_ascended': 100},
      ),
    );
    final ev = step(s);
    expect(hits(ev, src: 'p0').first.target, 'e0');
    final splash = splashHits(s, ev);
    expect(splash.map((h) => h.target).toSet(), {'e1', 'e3'});
    for (final h in splash) {
      expect(h.amount, dmg(c, actor(s, 'p0'), actor(s, h.target), e.pct!));
    }
  });

  test('splash follows the front enemy when it is not at pos 1', () {
    // Front enemy = front pos 2 (e1); its neighbours are e2 (front pos 3)
    // and e4 (back pos 2). Back pos 1 (e3) is not adjacent to it.
    final s = sim(
      c,
      {Slot.fl: unit('heracles_ascended', energyGain: noUlt)},
      stage(
        [
          enemy('minotaur', pos: 2),
          enemy('minotaur', pos: 3),
          enemy('minotaur', row: 'back', pos: 1),
          enemy('minotaur', row: 'back', pos: 2),
        ],
        d: 150,
        startEnergy: {'heracles_ascended': 100},
      ),
    );
    final ev = step(s);
    expect(hits(ev, src: 'p0').first.target, 'e1');
    expect(splashHits(s, ev).map((h) => h.target).toSet(), {'e2', 'e4'});
  });
}

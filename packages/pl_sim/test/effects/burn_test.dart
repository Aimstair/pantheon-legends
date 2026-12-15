// C3 §6.2 `burn` (combat §6): X% of the caster's ATK as damage each second
// for the duration; up to 3 stacks from different casters. Damage over time
// never crits and isn't dodged (combat §3.2).
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  // Solar Flare burns all enemies; e3 (back row) is never hit by Ra's
  // front-target basics, so its burn comes from the ultimate alone.
  BattleSim solarFlare() => sim(
    c,
    {Slot.fl: unit('ra', atk: 1000, hp: 100000000, energyGain: noUlt)},
    stage(
      [enemy('cyclops'), enemy('satyr_piper', row: 'back')],
      d: 150,
      startEnergy: {'ra': 100},
    ),
  );

  test('each tick deals pct of the caster\'s ATK, ignoring DEF', () {
    final e = ultEffect(c, 'ra', EffectType.burn);
    final s = solarFlare();
    final ev = runTo(s, ticks(e.s!) + 5);
    expect(applied(ev, 'burn', tgt: 'e3').single.ticks, ticks(e.s!));
    final dots = hits(ev, src: 'p0', tgt: 'e3', dot: true).toList();
    expect(dots, isNotEmpty);
    for (final h in dots) {
      expect(h.amount, (1000 * e.pct! / 100).floor());
      expect(h.crit, isFalse);
    }
    // One tick per second from application.
    for (var i = 0; i < dots.length; i++) {
      expect(dots[i].tick, ticks(i + 1));
    }
  });

  test('a burn of s seconds ticks s times', () {
    final e = ultEffect(c, 'ra', EffectType.burn);
    final s = solarFlare();
    final ev = runTo(s, ticks(e.s!) + 5);
    expect(hits(ev, src: 'p0', tgt: 'e3', dot: true).length, e.s);
  });

  test('up to 3 burns from different casters; a 4th is refused', () {
    final max = c.combat.statuses['burn']!.maxStacks!;
    final s = sim(c, {
      for (final slot in [Slot.fl, Slot.fr, Slot.bl, Slot.br])
        slot: unit('ra', atk: 100, hp: 100000000, energyGain: noUlt),
    }, stage([enemy('cyclops')], d: 150));
    final e0 = actor(s, 'e0');
    var most = 0;
    for (var i = 0; i < ticks(10); i++) {
      step(s);
      final n = statusCount(e0, 'burn');
      expect(n, lessThanOrEqualTo(max));
      if (n > most) most = n;
    }
    expect(most, max);
  });

  test('the same caster refreshes its burn instead of stacking', () {
    final s = sim(c, {
      Slot.fl: unit('ra', atk: 100, hp: 100000000, energyGain: noUlt),
    }, stage([enemy('cyclops')], d: 150));
    final e0 = actor(s, 'e0');
    var seen = false;
    for (var i = 0; i < ticks(10); i++) {
      step(s);
      expect(statusCount(e0, 'burn'), lessThanOrEqualTo(1));
      seen |= statusCount(e0, 'burn') == 1;
    }
    expect(seen, isTrue);
  });

  test('Sun-Blessed Medjay: every enemy hit by the Volley burns', () {
    final s = sim(
      c,
      {Slot.fl: unit('medjay_sunblessed', energyGain: noUlt)},
      stage(
        [for (var p = 1; p <= 3; p++) enemy('minotaur', pos: p)],
        d: 150,
        startEnergy: {'medjay_sunblessed': 100},
      ),
    );
    final ev = step(s);
    final hit = hits(ev, src: 'p0').map((h) => h.target).toSet();
    expect(applied(ev, 'burn').map((b) => b.target).toSet(), hit);
  });
}

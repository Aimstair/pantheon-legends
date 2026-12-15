// C3 §6.2 `taunt`: forces enemy single-target attacks onto the taunter; the
// latest taunt wins (combat §4.2, §6). Pulling attacks is in engine_test.dart.
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  test('taunt lasts its stated duration', () {
    final e = ultEffect(c, 'hoplite', EffectType.taunt);
    final s = sim(c, {
      Slot.fl: unit('hoplite', energyGain: noUlt),
    }, stage([enemy('minotaur')], startEnergy: {'hoplite': 100}));
    final t = applied(step(s), 'taunt').single;
    expect(t.target, 'p0');
    expect(t.ticks, ticks(e.s!));
  });

  test('taunt duration bonus (Aegis-born) lengthens taunts', () {
    final e = ultEffect(c, 'hoplite', EffectType.taunt);
    final s = sim(c, {
      Slot.fl: unit(
        'hoplite',
        energyGain: noUlt,
        bonus: {'taunt_duration': 0.15},
      ),
    }, stage([enemy('minotaur')], startEnergy: {'hoplite': 100}));
    final t = applied(step(s), 'taunt').single;
    expect(t.ticks, (ticks(e.s!) * 1.15).round());
  });

  test('with two taunters the most recent taunt wins', () {
    final s = sim(
      c,
      {
        Slot.fl: unit('hoplite', hp: 10000000, atk: 1, energyGain: noUlt),
        Slot.fr: unit('enkidu', hp: 10000000, atk: 1, energyGain: noUlt),
      },
      stage(
        [
          enemy('satyr_piper', row: 'back', pos: 1),
          enemy('satyr_piper', row: 'back', pos: 2),
        ],
        d: 20,
        startEnergy: {'hoplite': 100, 'enkidu': 100},
      ),
      auto: false,
    );
    s.tapUltimate(Slot.fl);
    final ev = step(s, 10);
    s.tapUltimate(Slot.fr);
    ev.addAll(runUntil(s, (x) => false, maxTicks: ticks(4)));
    final second = applied(ev, 'taunt', tgt: 'p1').single;
    final first = applied(ev, 'taunt', tgt: 'p0').single;
    // Both taunts overlap; while the second lasts every enemy hit goes to it.
    expect(first.tick + first.ticks, greaterThan(second.tick));
    final during = ev.whereType<Hit>().where(
      (h) =>
          h.source.startsWith('e') &&
          h.tick > second.tick &&
          h.tick < second.tick + second.ticks,
    );
    expect(during, isNotEmpty);
    expect(during.every((h) => h.target == 'p1'), isTrue);
  });
}

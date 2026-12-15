// C3 §6.2 `silence`: no Energy gain (combat §6); on an enemy it pauses its
// timed mechanics' charge (C3 §6.4). Blocking our Energy is in
// engine_test.dart.
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  test('Spell of the Book: silence 3 s, bosses 1 s (`boss_s`)', () {
    final e = ultEffect(c, 'setne', EffectType.silence);
    final s = sim(
      c,
      {Slot.fl: unit('setne', energyGain: noUlt)},
      stage(
        [enemy('minotaur'), boss('medusa')],
        d: 100,
        startEnergy: {'setne': 100},
      ),
    );
    final si = applied(step(s), 'silence').toList();
    expect(si.map((x) => x.target).toSet(), {'e0', 'e1'});
    for (final x in si) {
      expect(x.ticks, ticks(x.target == 'e1' ? e.bossS! : e.s!));
    }
  });

  test('silence on a boss pauses its mechanic charge', () {
    final e = ultEffect(c, 'setne', EffectType.silence);
    int gazeTick(String unitId, Map<String, num> start) {
      final s = sim(c, {
        Slot.fl: unit(unitId, hp: 100000000, atk: 1, energyGain: noUlt),
      }, stage([boss('medusa')], startEnergy: start));
      final ev = runUntil(s, (x) => false, maxTicks: ticks(15));
      return ev
          .whereType<MechanicFire>()
          .firstWhere((m) => m.mechanicId == 'stone_gaze')
          .tick;
    }

    final plain = gazeTick('setne', const {});
    final silenced = gazeTick('setne', const {'setne': 100});
    expect(silenced - plain, ticks(e.bossS!));
  });

  test('Prophecy of Ragnarök silences only the Marked enemy', () {
    final e = ultEffect(c, 'volva', EffectType.silence);
    final s = sim(
      c,
      {Slot.fl: unit('volva', energyGain: noUlt)},
      stage(
        [enemy('minotaur'), enemy('cyclops', pos: 2)],
        d: 100,
        startEnergy: {'volva': 100},
      ),
    );
    final ev = step(s);
    final marked = applied(ev, 'mark').single.target;
    final si = applied(ev, 'silence').single;
    expect(si.target, marked);
    expect(si.ticks, ticks(e.s!));
  });
}

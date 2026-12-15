// C3 §6.2 `energy`: a flat Energy grant (or loss) to the targets. Odysseus's
// +30 to all allies, the Völva's +25, Odin's Ravens (+25 to the ally with the
// least), Blessed Aim (+3 on a crit) and Kronos's Devour Time (−30).
// Odysseus's run-start +20 and the event-based gains are in engine_test.dart.
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  test('Gambit of the Horse: allies +30 Energy', () {
    final run = passiveEffect(c, 'odysseus', EffectType.energy).n!;
    final e = ultEffect(c, 'odysseus', EffectType.energy);
    final s = sim(c, {
      Slot.fl: unit('odysseus', energyGain: noUlt),
      Slot.fr: unit('sigurd', energyGain: noUlt),
    }, stage([enemy('minotaur')], d: 100, startEnergy: {'odysseus': 100}));
    step(s);
    expect(actor(s, 'p1').energy, (run + e.n!) * 100);
  });

  test('Prophecy of Ragnarök: allies +25 Energy', () {
    final e = ultEffect(c, 'volva', EffectType.energy);
    final s = sim(c, {
      Slot.fl: unit('volva', energyGain: noUlt),
      Slot.fr: unit('sigurd', energyGain: noUlt),
      Slot.bl: unit('sigurd', energyGain: noUlt),
    }, stage([enemy('minotaur')], d: 100, startEnergy: {'volva': 100}));
    step(s);
    expect(actor(s, 'p1').energy, e.n! * 100);
    expect(actor(s, 'p2').energy, e.n! * 100);
  });

  test('Odin\'s Ravens: +25 Energy to the ally with the least', () {
    final e = c.petById['ravens']!.active.single;
    final s = sim(
      c,
      {
        Slot.fl: unit('sigurd', atk: 1, energyGain: noUlt),
        Slot.fr: unit('hoplite', atk: 1, energyGain: noUlt),
      },
      stage(
        [enemy('minotaur')],
        d: 100,
        startEnergy: {'sigurd': 50, 'hoplite': 10},
      ),
      pet: const PetSnapshot(petId: 'ravens'),
    );
    runTo(s, ticks(c.pets.rules.firstCastS) + 2);
    expect(actor(s, 'p1').energy, (10 + e.n!) * 100);
    expect(actor(s, 'p0').energy, 5000);
  });

  test('Blessed Aim: each crit gives +3 Energy', () {
    final e = c.unitById['medjay_sunblessed']!.skills.passives
        .firstWhere((p) => p.trigger?.on == 'crit')
        .effects
        .single;
    final s = sim(c, {
      Slot.fl: unit(
        'medjay_sunblessed',
        crit: 1.0,
        critDmg: 1.5,
        energyGain: 1.0,
      ),
    }, stage([enemy('minotaur')], d: 150));
    final ev = runTo(s, ticks(4));
    var prev = 0;
    final deltas = <int>[];
    for (final x in ev.whereType<EnergyChanged>().where(
      (x) => x.unit == 'p0',
    )) {
      deltas.add(x.value - prev);
      prev = x.value;
    }
    expect(deltas.where((d) => d == e.n).length, greaterThanOrEqualTo(2));
  });

  test('Devour Time: all allies lose 30 Energy', () {
    final e = mechanicEffect(
      c,
      'kronos_boss',
      'devour_time',
      EffectType.energy,
    );
    final s = sim(c, {
      Slot.fl: unit('sigurd', hp: 100000000, atk: 1, energyGain: noUlt),
      Slot.bl: unit('sigurd', hp: 100000000, atk: 1, energyGain: noUlt),
    }, stage([boss('kronos_boss')], startEnergy: {'sigurd': 80}));
    final ev = runUntil(
      s,
      (x) => false,
      maxTicks: ticks(mechanic(c, 'kronos_boss', 'devour_time').everyS!) + 2,
    );
    final fire = ev.whereType<MechanicFire>().firstWhere(
      (m) => m.mechanicId == 'devour_time',
    );
    final drop = ev.whereType<EnergyChanged>().where(
      (x) => x.tick == fire.tick,
    );
    expect(drop.map((x) => x.unit).toSet(), {'p0', 'p2'});
    for (final x in drop) {
      expect(x.value, 80 + e.n!);
    }
  });
}

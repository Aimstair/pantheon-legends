// C3 §6.2 `shield`: combat §3.3. shield = floor(source max HP × pct ×
// (1 + shield given) × (1 + shields received)); lasts 6 s unless stated.
// Shields absorbing before HP is in engine_test.dart.
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  Map<Slot, UnitSnapshot> squad(String caster, {Map<String, double>? bonus}) =>
      {
        Slot.fl: unit(
          caster,
          hp: 40000,
          atk: 1,
          energyGain: noUlt,
          bonus: bonus ?? const {},
        ),
        Slot.fr: unit('sigurd', hp: 50000, atk: 1, energyGain: noUlt),
        Slot.bl: unit('sigurd', hp: 60000, atk: 1, energyGain: noUlt),
      };

  test('Shield Wall: the front row gets 15% of the Hoplite\'s max HP', () {
    final e = ultEffect(c, 'hoplite', EffectType.shield);
    final s = sim(
      c,
      squad('hoplite'),
      stage([enemy('minotaur')], startEnergy: {'hoplite': 100}),
    );
    final got = step(s).whereType<ShieldGained>().toList();
    expect(got.map((g) => g.target).toSet(), {'p0', 'p1'});
    for (final g in got) {
      expect(g.amount, (40000 * e.pct! / 100).floor());
    }
  });

  test('a shield lasts 6 s (shield_default_s) when no duration is stated', () {
    final s = sim(
      c,
      squad('hoplite'),
      stage([enemy('minotaur')], startEnergy: {'hoplite': 100}),
    );
    final last = ticks(c.constants.shieldDefaultS);
    runTo(s, last - 5);
    expect(actor(s, 'p1').shieldTotal, greaterThan(0));
    runTo(s, last + 5);
    expect(actor(s, 'p1').shieldTotal, 0);
  });

  test('shield given bonus (Warden / Aegis-born) raises shields given', () {
    final e = ultEffect(c, 'hoplite', EffectType.shield);
    final s = sim(
      c,
      squad('hoplite', bonus: {'shield_given': 0.15}),
      stage([enemy('minotaur')], startEnergy: {'hoplite': 100}),
    );
    final got = step(s).whereType<ShieldGained>();
    for (final g in got) {
      expect(g.amount, (40000 * e.pct! / 100 * 1.15).floor());
    }
  });

  test('Fifty Names: shields on allies are 20% stronger', () {
    final e = ultEffect(c, 'marduk', EffectType.shield);
    final recv = passiveEffect(c, 'marduk', EffectType.passiveStat);
    expect(recv.stat, 'shield_received');
    final s = sim(
      c,
      squad('marduk'),
      stage([enemy('minotaur')], startEnergy: {'marduk': 100}),
    );
    final got = step(s).whereType<ShieldGained>().toList();
    expect(got.map((g) => g.target).toSet(), {'p0', 'p1', 'p2'});
    for (final g in got) {
      expect(g.amount, (40000 * e.pct! / 100 * (1 + recv.pct! / 100)).floor());
    }
  });

  test('Sacred Scarab: `target.max_hp` sizes each shield by its holder', () {
    final e = c.petById['scarab']!.active.single;
    final s = sim(
      c,
      squad('sigurd'),
      stage([enemy('minotaur')]),
      pet: const PetSnapshot(petId: 'scarab'),
    );
    final ev = runTo(s, ticks(c.pets.rules.firstCastS) + 2);
    final got = ev.whereType<ShieldGained>().toList();
    expect(got.map((g) => g.target).toSet(), {'p0', 'p1'});
    for (final g in got) {
      final t = actor(s, g.target);
      expect(g.amount, (s.maxHpOf(t) * e.pct! / 100).floor());
    }
  });
}

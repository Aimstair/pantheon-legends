// C3 §6.2 `multi_hit`: n separate hits, each on a random living enemy.
// Medjay's Volley (5 arrows of 90%), the Captain's 7 arrows, and Cerberus Pup
// (3 bites of 80% from the squad's average ATK, combat §10).
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  test('Volley: n hits of pct each; an ultimate is never dodged', () {
    final e = ultEffect(c, 'medjay', EffectType.multiHit);
    // Harpy (Skirmisher) has 10% dodge.
    final s = sim(c, {
      Slot.fl: unit('medjay', energyGain: noUlt),
    }, stage([enemy('harpy')], d: 120, startEnergy: {'medjay': 100}));
    final ev = step(s);
    final volley = hits(ev, src: 'p0', includeDodged: true).toList();
    expect(volley.length, e.n);
    expect(volley.any((h) => h.dodged), isFalse);
    for (final h in volley) {
      expect(h.amount, dmg(c, actor(s, 'p0'), actor(s, 'e0'), e.pct!));
    }
  });

  test('Medjay Captain: 7 arrows spread over living enemies', () {
    final e = ultEffect(c, 'medjay_captain', EffectType.multiHit);
    final s = sim(
      c,
      {Slot.fl: unit('medjay_captain', energyGain: noUlt)},
      stage(
        [for (var p = 1; p <= 3; p++) enemy('minotaur', pos: p)],
        d: 120,
        startEnergy: {'medjay_captain': 100},
      ),
    );
    final volley = hits(step(s), src: 'p0').toList();
    expect(volley.length, e.n);
    expect(volley.every((h) => {'e0', 'e1', 'e2'}.contains(h.target)), isTrue);
  });

  test('Cerberus Pup: 3 bites of 80% of the squad average ATK', () {
    final e = c.petById['cerberus']!.active.single;
    final s = sim(
      c,
      {
        Slot.fl: unit('sigurd', atk: 1000, energyGain: noUlt),
        Slot.fr: unit('hoplite', atk: 500, energyGain: noUlt),
      },
      stage([enemy('cyclops')], d: 150),
      pet: const PetSnapshot(petId: 'cerberus'),
    );
    final ev = runTo(s, ticks(c.pets.rules.firstCastS) + 2);
    final bites = hits(ev, src: 'pet').toList();
    expect(bites.length, e.n);
    final tgt = actor(s, 'e0');
    final pet = c.petById['cerberus']!;
    for (final h in bites) {
      expect(
        h.amount,
        expectedDamage(
          c,
          atk: (1000 + 500) ~/ 2,
          pct: e.pct!,
          def: tgt.baseDef,
          elem: elementMult(c, pet.element, tgt.element),
        ),
      );
      expect(h.crit, isFalse);
    }
  });
}

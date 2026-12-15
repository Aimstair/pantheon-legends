// C3 §6.2 `damage`: % of ATK through the damage pipeline (combat §3.2) on
// the stated target (C3 §6.3, combat §4.3). The basic pipeline maths is in
// engine_test.dart; this file covers targets, area hits, skill levels and the
// side flip for enemy effects.
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  test('`front`: the front-row enemy with the lowest pos', () {
    // No enemy at front pos 1: the front enemy is front pos 2 (e1), even
    // though a back-row enemy sits at pos 1.
    final s = sim(
      c,
      {Slot.fl: unit('hoplite', energyGain: noUlt)},
      stage([
        enemy('minotaur', row: 'back', pos: 1),
        enemy('minotaur', pos: 3),
        enemy('minotaur', pos: 2),
      ], d: 100),
    );
    final ev = runTo(s, 40);
    final h = hits(ev, src: 'p0', dot: false).first;
    expect(h.target, 'e1');
    final pct = basicEffect(c, 'hoplite', EffectType.damage).pct!;
    expect(h.amount, dmg(c, actor(s, 'p0'), actor(s, 'e1'), pct));
  });

  test('`lowest_hp`: Medjay basic hits the enemy with the lowest HP', () {
    final s = sim(
      c,
      {Slot.fl: unit('medjay', energyGain: noUlt)},
      stage([
        enemy('minotaur'),
        enemy('cyclops', pos: 2),
        enemy('harpy', pos: 3),
      ], d: 100),
    );
    final ev = runTo(s, 40);
    final first = hits(ev, src: 'p0', includeDodged: true).first;
    expect(first.target, 'e2'); // Harpy: Skirmisher HP 300 < 400 < 900
  });

  test('`highest_atk`: Odysseus basic hits the enemy with the highest ATK', () {
    final s = sim(
      c,
      {Slot.fl: unit('odysseus', energyGain: noUlt)},
      stage([
        enemy('minotaur'),
        enemy('cyclops', pos: 2),
        enemy('satyr_piper', row: 'back'),
      ], d: 100),
    );
    // Odysseus's Cunning gives +20 Energy at run start; it can't cast.
    final ev = runTo(s, 40);
    expect(hits(ev, src: 'p0').first.target, 'e1'); // Brute ATK 50
  });

  test('`all`: Ishtar ultimate hits every living enemy for its pct', () {
    final s = sim(
      c,
      {Slot.fl: unit('ishtar', energyGain: noUlt)},
      stage(
        [
          enemy('minotaur'),
          enemy('cyclops', pos: 2),
          enemy('satyr_piper', row: 'back'),
        ],
        d: 100,
        startEnergy: {'ishtar': 100},
      ),
    );
    final ev = step(s);
    expect(ev.whereType<UltCast>().single.unit, 'p0');
    final pct = ultEffect(c, 'ishtar', EffectType.damage).pct!;
    final ult = hits(ev, src: 'p0').toList();
    expect(ult.map((h) => h.target).toSet(), {'e0', 'e1', 'e3'});
    for (final h in ult) {
      expect(h.amount, dmg(c, actor(s, 'p0'), actor(s, h.target), pct));
    }
  });

  test('skill level scales ultimate pct by +10% per level (C2 §6.3)', () {
    final s = sim(c, {
      Slot.fl: unit('ishtar', energyGain: noUlt, ultLevel: 3),
    }, stage([enemy('minotaur')], d: 100, startEnergy: {'ishtar': 100}));
    final ev = step(s);
    final pct =
        ultEffect(c, 'ishtar', EffectType.damage).pct! *
        (1 + c.constants.skillLevelBonusPerLevel * 2);
    expect(
      hits(ev, src: 'p0').single.amount,
      dmg(c, actor(s, 'p0'), actor(s, 'e0'), pct),
    );
  });

  test('`random_n`: Valkyrie ultimate hits n different enemies', () {
    final n = ultEffect(c, 'valkyrie', EffectType.damage).n!;
    final s = sim(
      c,
      {Slot.fl: unit('valkyrie', energyGain: noUlt)},
      stage(
        [
          for (var p = 1; p <= 3; p++) enemy('minotaur', pos: p),
          enemy('satyr_piper', row: 'back'),
        ],
        d: 100,
        startEnergy: {'valkyrie': 100},
      ),
    );
    // A support healer waits up to 5 s (combat §3.5).
    final ev = runUntil(s, (x) => false, maxTicks: ticks(6));
    final cast = ev.whereType<UltCast>().first.tick;
    final ult = ev.whereType<Attack>().firstWhere(
      (a) => a.actor == 'p0' && a.kind == AttackKind.ult && a.tick == cast,
    );
    expect(ult.targets.length, n);
    expect(ult.targets.toSet().length, n);
  });

  test('enemy `ally.front_row` hits the player front row (side flip)', () {
    // Brute every 4th attack: 70% to the whole front row (enemies.json).
    final every = c.enemies.archetypes['brute']!.everyN!;
    final s = sim(c, {
      Slot.fl: unit('hoplite', energyGain: noUlt, atk: 1),
      Slot.fr: unit('hoplite', energyGain: noUlt, atk: 1),
      Slot.bl: unit('hoplite', energyGain: noUlt, atk: 1),
    }, stage([enemy('cyclops')], d: 20));
    final ev = runUntil(s, (x) => false, maxTicks: ticks(12));
    final big = ev.whereType<Attack>().firstWhere(
      (a) => a.skillId == 'cyclops.every_n',
    );
    final atTick = hits(ev, src: 'e0').where((h) => h.tick == big.tick);
    expect(atTick.map((h) => h.target).toSet(), {'p0', 'p1'});
    final e0 = actor(s, 'e0');
    for (final h in atTick) {
      expect(h.amount, dmg(c, e0, actor(s, h.target), every.effect.pct!));
    }
  });
}

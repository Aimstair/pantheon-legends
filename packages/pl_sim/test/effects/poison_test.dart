// C3 §6.2 `poison` (combat §6): X% of the caster's ATK each second, ramping
// +10% each second it stays; one stack per caster, refreshing the duration.
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  test('Apep\'s poison: pct of ATK, +10% for each second it stays', () {
    final e = basicEffect(c, 'apep', EffectType.poison);
    final ramp = c.combat.statuses['poison']!.rampPerS!;
    final s = sim(c, {
      Slot.fl: unit('apep', atk: 1000, hp: 100000000, energyGain: noUlt),
    }, stage([enemy('cyclops')], d: 150));
    final ev = runTo(s, ticks(5));
    final dots = hits(ev, src: 'p0', dot: true).toList();
    expect(dots.length, greaterThanOrEqualTo(3));
    for (var k = 0; k < 3; k++) {
      expect(dots[k].amount, (e.pct! / 100 * 1000 * (1 + ramp * k)).floor());
      expect(dots[k].crit, isFalse);
    }
  });

  test('one poison per caster: a new hit refreshes it', () {
    final s = sim(c, {
      Slot.fl: unit('apep', atk: 100, hp: 100000000, energyGain: noUlt),
    }, stage([enemy('cyclops')], d: 150));
    final e0 = actor(s, 'e0');
    var seen = false;
    for (var i = 0; i < ticks(12); i++) {
      step(s);
      expect(statusCount(e0, 'poison'), lessThanOrEqualTo(1));
      seen |= statusCount(e0, 'poison') == 1;
    }
    expect(seen, isTrue);
  });

  test('Serpent Priest basics poison the player for 3% of its ATK', () {
    final e = c.enemyById['serpent_priest']!.basicEffects!.single;
    final s = sim(c, {
      Slot.fl: unit('sigurd', hp: 100000000, atk: 1, energyGain: noUlt),
    }, stage([enemy('serpent_priest', row: 'back')], d: 80, chapter: 3));
    final ev = runTo(s, ticks(4));
    expect(applied(ev, 'poison', tgt: 'p0').first.ticks, ticks(e.s!));
    final first = hits(ev, src: 'e3', tgt: 'p0', dot: true).first;
    expect(first.amount, (actor(s, 'e3').baseAtk * e.pct! / 100).floor());
  });

  test('Venom Elite: its basic attacks poison the target', () {
    final e = c.enemies.eliteSkills['venom']!.single;
    final s = sim(c, {
      Slot.fl: unit('sigurd', hp: 100000000, atk: 1, energyGain: noUlt),
    }, stage([enemy('minotaur', elite: true, skill: 'venom')], d: 40));
    final ev = runTo(s, ticks(3));
    final hit = hits(ev, src: 'e0', tgt: 'p0', dot: false).first;
    final p = applied(ev, 'poison', tgt: 'p0').first;
    expect(p.tick, hit.tick);
    expect(p.ticks, ticks(e.s!));
  });
}

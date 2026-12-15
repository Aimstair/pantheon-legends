// C3 §6.2 `passive_stat`: an always-on stat bonus, optionally conditional
// (§6.1) or stacking for the run (`scope: run`). Dragon's Blood (+15% damage
// to Elites and bosses), Aegis (back row takes 10% less damage), Twelve Labors
// (+2% ATK per kill, max 12) and Devourer of Time (enemies charge 20% slower,
// bosses 10%).
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  test('Dragon\'s Blood: +15% damage to an Elite, none to a regular', () {
    final e = passiveEffect(c, 'sigurd', EffectType.passiveStat);
    final pct = basicEffect(c, 'sigurd', EffectType.damage).pct!;
    int firstHit(bool elite) {
      final s = sim(c, {
        Slot.fl: unit('sigurd', energyGain: noUlt),
      }, stage([enemy('minotaur', elite: elite)], d: 120));
      // 2 s: the first attack can wait up to 1.6 s (jitter, Q57).
      return hits(runTo(s, ticks(2)), src: 'p0').first.amount;
    }

    final s = sim(c, {
      Slot.fl: unit('sigurd', energyGain: noUlt),
    }, stage([enemy('minotaur')], d: 120));
    final p0 = actor(s, 'p0');
    final e0 = actor(s, 'e0');
    expect(firstHit(false), dmg(c, p0, e0, pct));
    expect(firstHit(true), dmg(c, p0, e0, pct, bonus: e.pct! / 100));
  });

  test('Aegis: back-row allies take 10% less damage', () {
    final e = passiveEffect(c, 'athena', EffectType.passiveStat);
    final s = sim(c, {
      Slot.fl: unit('athena', hp: 100000000, atk: 1, energyGain: noUlt),
      Slot.bl: unit('sigurd', hp: 100000000, atk: 1, energyGain: noUlt),
    }, stage([enemy('satyr_piper', row: 'back')], d: 100));
    final ev = runUntil(s, (x) => false, maxTicks: ticks(40));
    final e3 = actor(s, 'e3');
    final back = hits(ev, src: 'e3', tgt: 'p2').toList();
    final front = hits(ev, src: 'e3', tgt: 'p0').toList();
    expect(back, isNotEmpty);
    expect(front, isNotEmpty);
    for (final h in back) {
      expect(h.amount, dmg(c, e3, actor(s, 'p2'), 100, taken: e.pct! / 100));
    }
    for (final h in front) {
      expect(h.amount, dmg(c, e3, actor(s, 'p0'), 100));
    }
  });

  test('Twelve Labors: +2% ATK per kill for the run, max 12 stacks', () {
    final rule = passiveWith(c, 'heracles', EffectType.passiveStat);
    final e = rule.effects.single;
    final s = sim(
      c,
      {Slot.fl: unit('heracles', atk: 5000, energyGain: noUlt)},
      stage([for (var p = 1; p <= 3; p++) enemy('minotaur', pos: p)], waves: 6),
    );
    final h = actor(s, 'p0');
    var kills = 0;
    while (s.result == null && s.tick < ticks(600)) {
      final ev = step(s);
      kills += ev
          .whereType<Death>()
          .where((d) => d.unit.startsWith('e'))
          .length;
      expect(h.runStacks[rule.id] ?? 0, kills.clamp(0, e.maxStacks!));
    }
    expect(kills, greaterThan(e.maxStacks!));
    expect(h.runStacks[rule.id], e.maxStacks);
  });

  group('Devourer of Time slows enemy mechanic charge', () {
    Effect rate() => c.unitById['kronos']!.skills.passives
        .expand((p) => p.effects)
        .firstWhere((x) => x.stat == 'enemy_charge_rate');

    int fireTick(WaveSlot slot, String unitId, bool Function(SimEvent) is_) {
      final s = sim(c, {
        Slot.fl: unit(unitId, hp: 100000000, atk: 1, energyGain: noUlt),
      }, stage([slot]));
      final ev = runUntil(s, (x) => false, maxTicks: ticks(20));
      return ev.firstWhere(is_).tick;
    }

    test('bosses charge 10% slower (`boss_pct`)', () {
      final m = mechanic(c, 'medusa', 'stone_gaze');
      bool gaze(SimEvent x) => x is MechanicFire && x.mechanicId == m.id;
      final plain = fireTick(boss('medusa'), 'sigurd', gaze);
      final slowed = fireTick(boss('medusa'), 'kronos', gaze);
      final interval = ticks(m.everyS!);
      expect(plain, interval - 1);
      final r = 1 + rate().bossPct! / 100;
      expect(slowed, (interval / r).ceil() - 1);
    });

    test('Elites charge 20% slower (Guard every 10 s)', () {
      final guard = c.enemies.eliteSkills['guard']!.single;
      bool shield(SimEvent x) => x is ShieldGained && x.target == 'e0';
      final slot = enemy('minotaur', elite: true, skill: 'guard');
      final plain = fireTick(slot, 'sigurd', shield);
      final slowed = fireTick(slot, 'kronos', shield);
      final interval = ticks(guard.s!);
      expect(plain, interval - 1);
      final r = 1 + rate().pct! / 100;
      expect(slowed, (interval / r).ceil() - 1);
    });
  });
}

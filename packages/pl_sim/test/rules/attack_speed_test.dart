// Attack speed spread (owner Q57, 2026-12-14): the engine builds each enemy
// and boss from its own `stat_tweak` (SPD traded against ATK), and first
// attacks spread over the data's jitter range (combat §3.1).
import 'dart:math' as math;

import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '../effects/_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  Map<Slot, UnitSnapshot> squad() => {
    Slot.fl: unit('hoplite', hp: 100000000, atk: 1, energyGain: noUlt),
  };

  test('every enemy type gets its own SPD and the traded ATK', () {
    const d = 40.0;
    final growth = math.pow(c.constants.enemyGrowth, d);
    for (final e in c.enemies.enemies) {
      final s = sim(c, squad(), stage([enemy(e.id)], d: d));
      final a = s.enemies.single;
      final arch = c.enemies.archetypes[e.archetype]!;
      final elite = (e.elite ?? false) ? c.enemies.elite.atkMult : 1;
      expect(
        a.baseSpd,
        closeTo(arch.spd * (1 + (e.statTweak['spd'] ?? 0)), 1e-9),
        reason: e.id,
      );
      expect(
        a.baseAtk,
        (arch.atk * (1 + (e.statTweak['atk'] ?? 0)) * growth * elite).floor(),
        reason: e.id,
      );
    }
  });

  test('every story boss gets its own SPD and the traded ATK', () {
    final t = c.bosses.template;
    final grunt = c.enemies.archetypes['grunt']!;
    final spds = <double>{};
    for (final b in c.bosses.bosses.where((b) => b.kind == 'story')) {
      final s = sim(c, squad(), stage([boss(b.id)], chapter: b.chapter!));
      final a = s.enemies.single;
      expect(
        a.baseSpd,
        closeTo(t.spd * (1 + (b.statTweak['spd'] ?? 0)), 1e-9),
        reason: b.id,
      );
      expect(
        a.baseAtk,
        (grunt.atk * t.atkXGrunt * (1 + (b.statTweak['atk'] ?? 0))).floor(),
        reason: b.id,
      );
      spds.add(a.baseSpd);
    }
    expect(spds.length, 8, reason: 'no two story bosses share an SPD');
  });

  test('first attacks spread across the whole jitter range, seeded', () {
    final j = c.constants.firstAttackJitterS;
    // 6 units and enemies per seed; collect each one's first attack time.
    final firsts = <double>[];
    for (var seed = 1; seed <= 20; seed++) {
      final s = sim(
        c,
        {
          Slot.fl: unit('hoplite', hp: 100000000, energyGain: noUlt),
          Slot.fr: unit('sigurd', hp: 100000000, energyGain: noUlt),
          Slot.bl: unit('zeus', hp: 100000000, energyGain: noUlt),
        },
        stage([
          enemy('minotaur'),
          enemy('harpy', pos: 2),
          enemy('satyr_piper', row: 'back'),
        ], d: 0),
        seed: seed,
      );
      for (final a in s.enemies) {
        a.hp = 1000000000;
      }
      final ev = runTo(s, ticks(j.last + 0.1));
      final seen = <String>{};
      for (final x in ev.whereType<Attack>()) {
        if (seen.add(x.actor)) firsts.add(x.tick / ticks(1));
      }
    }
    expect(firsts.length, greaterThan(100));
    expect(firsts.every((t) => t >= j.first && t <= j.last + 0.05), isTrue);
    // Spread out: some open in the first quarter, some in the last.
    final span = j.last - j.first;
    expect(firsts.where((t) => t < j.first + span / 4), isNotEmpty);
    expect(firsts.where((t) => t > j.last - span / 4), isNotEmpty);
  });
}

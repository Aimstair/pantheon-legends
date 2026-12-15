// Stat pipeline, combat §2. T-STAT-1 is the worked example in combat §2.4.
import 'dart:io';

import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';
import 'package:test/test.dart';

Future<Content> _load() {
  var dir = Directory.current.absolute;
  while (!File('${dir.path}/planning/README.md').existsSync()) {
    if (dir.parent.path == dir.path) throw StateError('planning/ not found');
    dir = dir.parent;
  }
  return Content.load(
    (name) => File('${dir.path}/planning/data/$name').readAsString(),
  );
}

void main() {
  late Content c;
  late StatPipeline p;
  setUpAll(() async {
    c = await _load();
    p = StatPipeline(c);
  });

  test('T-STAT-1 Zeus L80 3★, no gear: 8,506 HP / 1,515 ATK / 482 DEF', () {
    final zeus = p.compute(c.unit('zeus'), level: 80, ascension: 3);
    // The milestone check asks for the stats to be printed.
    print('T-STAT-1 Zeus L80 3★: $zeus');
    expect(zeus.hp, 8506);
    expect(zeus.atk, 1515);
    expect(zeus.def, 482);
    expect(zeus.spd, 95);
    expect(zeus.crit, closeTo(0.08, 1e-12));
    expect(zeus.critDmg, closeTo(1.5, 1e-12));
    expect(zeus.energyGain, closeTo(1.15, 1e-12));
  });

  test('T-STAT-1 base column: template × tweak × 2.0 × 5.74', () {
    final b = p.base(c.unit('zeus'), level: 80);
    expect(b[Stat.hp], closeTo(7088.9, 1e-6));
    expect(b[Stat.atk], closeTo(1262.8, 1e-6));
    expect(b[Stat.def], closeTo(401.8, 1e-6));
  });

  test('T-STAT-1 shiny column: × 1.20 more → 10,208 / 1,818 / 578', () {
    final s = p.compute(c.unit('zeus'), level: 80, ascension: 3, shiny: true);
    expect([s.hp, s.atk, s.def], [10208, 1818, 578]);
    expect(s.spd, 95, reason: 'shiny scales HP, ATK and DEF only');
  });

  test('hybrids blend 60% primary + 40% secondary for every stat', () {
    // Heracles: Striker/Guardian, T3 (×1.4), HP tweak +10%.
    final h = p.compute(c.unit('heracles'), level: 1, ascension: 0);
    expect(h.hp, 1386); // (700×0.6 + 1200×0.4) × 1.1 × 1.4
    expect(h.atk, 134); // (120×0.6 + 60×0.4) × 1.4 = 134.4
    expect(h.spd, closeTo(102, 1e-9)); // 110×0.6 + 90×0.4
    expect(h.crit, closeTo(0.11, 1e-12)); // 0.15×0.6 + 0.05×0.4
  });

  test('crit_points tweaks add flat CRIT points (Medjay +5)', () {
    final m = p.compute(c.unit('medjay'), level: 1, ascension: 0);
    expect(m.crit, closeTo(0.20, 1e-12));
  });

  test('bonuses pool: two +10% give +20%, not +21%', () {
    const ten = StatModifiers(bonusPool: {Stat.atk: 0.10});
    final z = p.compute(
      c.unit('zeus'),
      level: 80,
      ascension: 3,
      modifiers: ten + ten,
    );
    expect(z.atk, 1818); // 1515.36 × 1.20 = 1818.4
  });

  test('flat additions come after the pool; CRIT is capped', () {
    final z = p.compute(
      c.unit('zeus'),
      level: 80,
      ascension: 3,
      modifiers: const StatModifiers(
        bonusPool: {Stat.crit: 1.0},
        flat: {Stat.crit: 0.95, Stat.dodge: 0.9},
      ),
    );
    expect(z.crit, c.constants.caps.crit);
    expect(z.dodge, c.constants.caps.dodge);
    final small = p.compute(
      c.unit('zeus'),
      level: 80,
      ascension: 3,
      modifiers: const StatModifiers(
        bonusPool: {Stat.crit: 0.5},
        flat: {Stat.crit: 0.05},
      ),
    );
    expect(small.crit, closeTo(0.08 * 1.5 + 0.05, 1e-12));
  });

  test('level and Ascension outside their ranges are refused', () {
    final zeus = c.unit('zeus');
    expect(() => p.compute(zeus, level: 0, ascension: 0), throwsRangeError);
    expect(() => p.compute(zeus, level: 81, ascension: 0), throwsRangeError);
    expect(() => p.compute(zeus, level: 1, ascension: 6), throwsRangeError);
  });

  test('every unit computes at its level cap and 5★', () {
    for (final u in c.units.units) {
      final cap = c.constants.tiers[u.tier]!.levelCap;
      final s = p.compute(u, level: cap, ascension: 5);
      expect(s.hp, greaterThan(0), reason: u.id);
      expect(s.atk, greaterThan(0), reason: u.id);
    }
  });

  test('numbers come from data: a Remote Config tier override moves stats', () {
    // Proves the pipeline reads combat.json rather than constants in code.
    final c2 = Content.parse(
      c.toJson(),
      overrides: PathOverrides({'combat.constants.tiers.4.mult': 1.0}),
    );
    final z = StatPipeline(c2)
        .compute(c2.unit('zeus'), level: 80, ascension: 3);
    expect(z.hp, 4253); // half of 8,506.68, rounded down
  });
}

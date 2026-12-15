// Attack speed spread (owner decision Q57, planning/handoff-check.md §3,
// 2026-12-14): every unit has its own SPD, traded against ATK so basic-attack
// damage per second stays what it was, and against Energy gain so Energy per
// second from basic hits (combat §3.4: Energy per attack landed) stays too.
// Enemy types and bosses get their own SPD, traded against ATK the same way.
import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';
import 'package:test/test.dart';

import 'support.dart';

/// Each unit's §9 SPD / ATK / Energy-gain tweaks before Q57 (data_version
/// 1.0.0 as approved 2026-12-13). The reference the DPS check compares with.
const _before = <String, ({double spd, double atk, double energyGain})>{
  'anubis': (spd: 0, atk: 0.1, energyGain: 0),
  'apep': (spd: 0, atk: 0.15, energyGain: 0),
  'athena': (spd: 0, atk: 0.1, energyGain: 0),
  'enkidu': (spd: 0, atk: 0.1, energyGain: 0),
  'gilgamesh': (spd: 0, atk: 0, energyGain: 0),
  'gilgamesh_king': (spd: 0, atk: 0, energyGain: 0),
  'heracles': (spd: 0, atk: 0, energyGain: 0),
  'heracles_ascended': (spd: 0, atk: 0, energyGain: 0),
  'hoplite': (spd: 0, atk: 0, energyGain: 0),
  'hoplite_champion': (spd: 0, atk: 0, energyGain: 0),
  'hoplite_colossus': (spd: 0, atk: 0, energyGain: 0),
  'ishtar': (spd: 0, atk: 0, energyGain: 0),
  'kronos': (spd: 0, atk: 0, energyGain: 0),
  'loki': (spd: 0.1, atk: 0, energyGain: 0),
  'marduk': (spd: 0, atk: 0, energyGain: 0),
  'medjay': (spd: 0, atk: 0, energyGain: 0),
  'medjay_captain': (spd: 0, atk: 0, energyGain: 0),
  'medjay_sunblessed': (spd: 0, atk: 0, energyGain: 0),
  'odysseus': (spd: 0.1, atk: 0, energyGain: 0),
  'perseus': (spd: 0.1, atk: 0, energyGain: 0),
  'perseus_slayer': (spd: 0.1, atk: 0, energyGain: 0),
  'priestess': (spd: 0, atk: 0, energyGain: 0),
  'priestess_high': (spd: 0, atk: 0, energyGain: 0),
  'priestess_oracle': (spd: 0, atk: 0, energyGain: 0),
  'ra': (spd: 0, atk: 0.05, energyGain: 0),
  'setne': (spd: 0, atk: 0, energyGain: 0.1),
  'shieldmaiden': (spd: 0, atk: 0, energyGain: 0),
  'shieldmaiden_jarl': (spd: 0, atk: 0, energyGain: 0),
  'shieldmaiden_warlord': (spd: 0, atk: 0, energyGain: 0),
  'sigurd': (spd: 0, atk: 0.05, energyGain: 0),
  'sphinx': (spd: 0, atk: 0, energyGain: 0),
  'sphinx_great': (spd: 0, atk: 0, energyGain: 0),
  'thor': (spd: 0, atk: 0.1, energyGain: 0),
  'tiamat': (spd: 0, atk: 0.05, energyGain: 0),
  'valkyrie': (spd: 0.1, atk: 0, energyGain: 0),
  'valkyrie_queen': (spd: 0.1, atk: 0, energyGain: 0),
  'volva': (spd: 0, atk: 0, energyGain: 0.1),
  'ymir': (spd: 0, atk: 0, energyGain: 0),
  'zeus': (spd: 0, atk: 0.1, energyGain: 0),
};

void main() {
  late Content c;
  late StatPipeline p;
  setUpAll(() async {
    c = await content();
    p = StatPipeline(c);
  });

  double spdOf(UnitDef u) => p.compute(u, level: 1, ascension: 0).spd;

  test('no two units share an SPD (same level, any tier)', () {
    final seen = <double, String>{};
    for (final u in c.units.units) {
      final s = spdOf(u);
      final key = (s * 1000).roundToDouble();
      expect(
        seen.containsKey(key),
        isFalse,
        reason: '${u.id} and ${seen[key]} both have SPD $s',
      );
      seen[key] = u.id;
    }
    expect(seen.length, c.units.units.length);
  });

  test('every tier and every evolution line has distinct SPDs', () {
    final groups = <String, List<UnitDef>>{};
    for (final u in c.units.units) {
      groups.putIfAbsent('tier ${u.tier}', () => []).add(u);
      if (u.line != null) groups.putIfAbsent('line ${u.line}', () => []).add(u);
    }
    for (final g in groups.entries) {
      final spds = g.value.map(spdOf).map((s) => s.toStringAsFixed(3));
      expect(spds.toSet().length, g.value.length, reason: g.key);
    }
  });

  test('SPD spreads wide enough that intervals visibly differ (70–140)', () {
    final spds = c.units.units.map(spdOf).toList()..sort();
    expect(spds.first, lessThanOrEqualTo(75));
    expect(spds.last, greaterThanOrEqualTo(135));
  });

  test(
    "basic-attack DPS (ATK × SPD) within 1% of each unit's pre-Q57 value",
    () {
      expect(_before.keys.toSet(), c.units.units.map((u) => u.id).toSet());
      for (final u in c.units.units) {
        final was = _before[u.id]!;
        final t = p.template(u);
        final tier = c.constants.tiers[u.tier]!.mult;
        final oldAtk = t[Stat.atk] * (1 + was.atk) * tier;
        final oldSpd = t[Stat.spd] * (1 + was.spd);
        final b = p.base(u, level: 1);
        final ratio = b[Stat.atk] * b[Stat.spd] / (oldAtk * oldSpd);
        expect(ratio, closeTo(1, 0.01), reason: u.id);
      }
    },
  );

  test("Energy per second from basic hits within 1% of pre-Q57 (§3.4)", () {
    for (final u in c.units.units) {
      final was = _before[u.id]!;
      final t = p.template(u);
      final oldRate =
          t[Stat.energyGain] *
          (1 + was.energyGain) *
          t[Stat.spd] *
          (1 + was.spd);
      final b = p.base(u, level: 1);
      expect(
        b[Stat.energyGain] * b[Stat.spd] / oldRate,
        closeTo(1, 0.01),
        reason: u.id,
      );
    }
  });

  test('a unit made faster hits lighter, one made slower hits harder', () {
    for (final u in c.units.units) {
      final was = _before[u.id]!;
      final t = p.template(u);
      final b = p.base(u, level: 1);
      final tier = c.constants.tiers[u.tier]!.mult;
      final dSpd = b[Stat.spd] / (t[Stat.spd] * (1 + was.spd)) - 1;
      final dAtk = b[Stat.atk] / (t[Stat.atk] * (1 + was.atk) * tier) - 1;
      if (dSpd.abs() < 1e-9) {
        expect(dAtk.abs(), lessThan(1e-9), reason: u.id);
      } else {
        expect(dAtk.sign, -dSpd.sign, reason: u.id);
      }
    }
  });

  group('enemies', () {
    double spd(EnemyDef e) =>
        c.enemies.archetypes[e.archetype]!.spd *
        (1 + (e.statTweak['spd'] ?? 0));
    double atk(EnemyDef e) =>
        c.enemies.archetypes[e.archetype]!.atk *
        (1 + (e.statTweak['atk'] ?? 0));

    test('enemy types of one archetype have their own SPD', () {
      final byArch = <String, List<EnemyDef>>{};
      for (final e in c.enemies.enemies) {
        byArch.putIfAbsent(e.archetype, () => []).add(e);
      }
      for (final g in byArch.entries) {
        final spds = g.value.map(spd).toSet();
        expect(spds.length, greaterThan(1), reason: g.key);
        expect(spds.length, g.value.length, reason: '${g.key}: a shared SPD');
      }
    });

    test('each enemy keeps its archetype DPS (ATK × SPD within 1%)', () {
      for (final e in c.enemies.enemies) {
        final a = c.enemies.archetypes[e.archetype]!;
        expect(
          atk(e) * spd(e) / (a.atk * a.spd),
          closeTo(1, 0.01),
          reason: e.id,
        );
      }
    });

    test('every boss has its own SPD and keeps the template DPS', () {
      final t = c.bosses.template;
      final spds = <double>{};
      for (final b in c.bosses.bosses) {
        final s = t.spd * (1 + (b.statTweak['spd'] ?? 0));
        final atkMult = 1 + (b.statTweak['atk'] ?? 0);
        expect(spds.add(s), isTrue, reason: '${b.id} shares SPD $s');
        expect(atkMult * s / t.spd, closeTo(1, 0.01), reason: b.id);
      }
    });
  });

  test('first attacks spread over one base interval (0–1.6 s, Q57)', () {
    final j = c.constants.firstAttackJitterS;
    expect(j.first, 0);
    expect(j.last, c.constants.attackIntervalBaseS);
  });
}

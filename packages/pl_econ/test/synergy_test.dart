// Synergy stat bonuses (combat §5.1, §5.2) as SquadBuilder computes them.
// The 3- and 4-unit passives run in the engine and are tested in pl_sim.
import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import 'support.dart';

void main() {
  late Content c;
  late SquadBuilder b;
  setUpAll(() async {
    c = await content();
    b = SquadBuilder(c);
  });

  List<UnitDef> of(String pantheon, {String? role}) => c.units.units
      .where(
        (u) =>
            u.pantheon == pantheon &&
            u.event == null &&
            u.season == null &&
            (role == null || u.roles.first == role),
      )
      .toList();

  /// [n] units of [pantheon] plus fillers from other pantheons, all of one
  /// role so Balanced Court stays off.
  List<UnitDef> squadOf(String pantheon, int n) {
    final role = of(pantheon).first.roles.first;
    final mine = of(pantheon, role: role);
    final pool = [...mine, ...of(pantheon)];
    final picked = <UnitDef>[];
    for (final u in pool) {
      if (picked.length == n) break;
      if (!picked.contains(u)) picked.add(u);
    }
    final others = c.units.units
        .where(
          (u) =>
              u.pantheon != pantheon &&
              u.event == null &&
              u.season == null &&
              u.roles.first == role,
        )
        .toList();
    // Fillers from distinct other pantheons, one each, so none reaches 2.
    final seen = <String>{};
    for (final u in others) {
      if (picked.length == 4) break;
      if (seen.add(u.pantheon)) picked.add(u);
    }
    expect(picked.length, 4, reason: 'could not build a $pantheon squad');
    return picked;
  }

  test('Greek ATK +8% / +15% / +25% at 2 / 3 / 4', () {
    for (final (n, pct) in [(1, 0.0), (2, 0.08), (3, 0.15), (4, 0.25)]) {
      final sq = squadOf('greek', n);
      final s = b.synergyFor(sq.first, sq);
      expect(s.pool[Stat.atk] ?? 0, closeTo(pct, 1e-9), reason: '$n Greek');
    }
  });

  test('Norse HP +8% / +15% / +25% at 2 / 3 / 4', () {
    for (final (n, pct) in [(2, 0.08), (3, 0.15), (4, 0.25)]) {
      final sq = squadOf('norse', n);
      final s = b.synergyFor(sq.first, sq);
      expect(s.pool[Stat.hp] ?? 0, closeTo(pct, 1e-9), reason: '$n Norse');
    }
  });

  test('Egyptian lifesteal 3% / 5% / 8% at 2 / 3 / 4', () {
    for (final (n, pct) in [(2, 0.03), (3, 0.05), (4, 0.08)]) {
      final sq = squadOf('egyptian', n);
      final s = b.synergyFor(sq.first, sq);
      expect(s.extra['lifesteal'] ?? 0, closeTo(pct, 1e-9), reason: '$n');
    }
  });

  test('Tablet of Destinies follows the primary role (8% / 15% / 25%)', () {
    final meso = of('mesopotamian');
    expect(meso.length, greaterThanOrEqualTo(2));
    final sq = squadOf('mesopotamian', 2);
    for (final u in sq.where((u) => u.pantheon == 'mesopotamian')) {
      final s = b.synergyFor(u, sq);
      switch (u.roles.first) {
        case 'striker' || 'mystic':
          expect(s.pool[Stat.atk], closeTo(0.08, 1e-9));
          expect(s.pool[Stat.hp], isNull);
        case 'guardian':
          expect(s.pool[Stat.hp], closeTo(0.08, 1e-9));
          expect(s.pool[Stat.def], closeTo(0.08, 1e-9));
        case 'support':
          expect(s.extra['healing'], closeTo(0.08, 1e-9));
          expect(s.extra['shield_given'], closeTo(0.08, 1e-9));
      }
    }
  });

  test('Balanced Court: one of each primary role gives +10% HP/ATK/DEF', () {
    UnitDef firstWithPrimary(String role) => c.units.units.firstWhere(
      (u) => u.roles.first == role && u.event == null && u.season == null,
    );
    final sq = [
      for (final r in ['striker', 'mystic', 'guardian', 'support'])
        firstWithPrimary(r),
    ];
    final pantheons = sq.map((u) => u.pantheon).toList();
    final s = b.synergyFor(sq.first, sq);
    // Remove any pantheon part so only the Court's +10% is checked.
    double court(Stat st) {
      var v = s.pool[st] ?? 0;
      final counts = <String, int>{};
      for (final p in pantheons) {
        counts[p] = (counts[p] ?? 0) + 1;
      }
      counts.forEach((p, n) {
        final def = c.synergies.pantheon[p]!;
        if (n >= 2 && def.stat == (st == Stat.atk ? 'atk' : 'hp')) {
          v -= (def.pct[n] ?? 0) / 100;
        }
      });
      return v;
    }

    expect(court(Stat.def), closeTo(0.10, 1e-9));
    expect(court(Stat.atk), closeTo(0.10, 1e-9));
  });

  test('a hybrid counts as its primary role for Balanced Court', () {
    final hybrid = c.units.units.firstWhere(
      (u) => u.roles.length >= 2 && u.event == null && u.season == null,
    );
    final secondary = hybrid.roles[1];
    // Squad covers every role except the hybrid's secondary, which only the
    // hybrid has: the Court must stay off.
    final need = {'striker', 'mystic', 'guardian', 'support'}
      ..remove(hybrid.roles.first)
      ..remove(secondary);
    final sq = [
      hybrid,
      for (final r in need)
        c.units.units.firstWhere(
          (u) => u.roles.length == 1 && u.roles.first == r && u.event == null,
        ),
    ];
    while (sq.length < 4) {
      sq.add(
        c.units.units.firstWhere(
          (u) =>
              u.roles.length == 1 &&
              u.roles.first == hybrid.roles.first &&
              !sq.contains(u),
        ),
      );
    }
    final primaries = sq.map((u) => u.roles.first).toSet();
    expect(primaries.contains(secondary), isFalse);
    final s = b.synergyFor(sq.first, sq);
    // DEF only comes from the Court or a Mesopotamian Guardian Tablet.
    final mesoGuardians = sq.where((u) => u.pantheon == 'mesopotamian').length;
    if (mesoGuardians < 2) expect(s.pool[Stat.def], isNull);
  });

  test('helper and pet never count toward synergies', () {
    final greek = of('greek');
    final sq = squadOf('greek', 1);
    final squad = b.build({
      for (var i = 0; i < 4; i++) Slot.values[i]: UnitBuild(sq[i].id),
    }, helper: UnitBuild(greek.firstWhere((u) => u != sq.first).id));
    final alone = b.snapshot(UnitBuild(sq.first.id), squad: sq);
    expect(squad.units[Slot.values[0]]!.atk, alone.atk);
  });
}

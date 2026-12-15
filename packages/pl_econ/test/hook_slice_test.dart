// ftue §3.1 scripted x10 and GDD §9.9 Equip Best.
import 'dart:io';

import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

String _dataDir() {
  var d = Directory.current;
  for (var i = 0; i < 6; i++) {
    final p = Directory('${d.path}/planning/data');
    if (p.existsSync()) return p.path;
    d = d.parent;
  }
  throw StateError('planning/data not found');
}

void main() {
  late Content c;
  setUpAll(() async {
    c = await Content.load((f) => File('${_dataDir()}/$f').readAsString());
  });

  test('scripted x10: 1 Demigod, 9 T1/T2, all 4 roles, no shinies', () {
    for (var seed = 1; seed <= 200; seed++) {
      final r = Rng.fromInt(seed);
      final out = tutorialX10(
        c,
        r.nextDouble,
        pantheons: c.gacha.pools.hookSlice.pantheons.toSet(),
      );
      expect(out.length, 10);
      final demi = out.where((x) => x.tier == 3).toList();
      expect(demi.length, 1);
      expect(c.gacha.pools.tutorialDemigods, contains(demi.single.unitId));
      expect(out.where((x) => x.tier != 3).every((x) => x.tier <= 2), isTrue);
      expect(out.any((x) => x.shiny), isFalse);
      final roles = out.map((x) => c.unitById[x.unitId]!.roles.first).toSet();
      expect(roles, containsAll(['guardian', 'striker', 'mystic', 'support']));
      expect(
        out.every(
          (x) => c.gacha.pools.hookSlice.pantheons.contains(
            c.unitById[x.unitId]!.pantheon,
          ),
        ),
        isTrue,
      );
    }
  });

  test('Equip Best picks the 4 highest-Power units, Guardians in front', () {
    final owned = [
      const UnitBuild('hoplite', level: 1),
      const UnitBuild('hoplite', level: 20),
      const UnitBuild('heracles', level: 10),
      const UnitBuild('medjay', level: 5),
      const UnitBuild('priestess', level: 5),
      const UnitBuild('shieldmaiden', level: 1),
    ];
    final s = equipBest(c, owned);
    expect(s.length, 4);
    expect(s.values.map((u) => u.unitId).toSet().length, 4);
    expect(s[Slot.fl]!.unitId, isIn(['hoplite', 'shieldmaiden']));
    expect(s.values.firstWhere((u) => u.unitId == 'hoplite').level, 20);
    final p = PowerCalc(c);
    final b = SquadBuilder(c);
    final left = owned.where(
      (u) => !s.values.map((x) => x.unitId).contains(u.unitId),
    );
    final minIn = s.values
        .map((u) => p.unit(b.snapshot(u, inSquad: false)))
        .reduce((a, b) => a < b ? a : b);
    for (final u in left) {
      expect(p.unit(b.snapshot(u, inSquad: false)), lessThanOrEqualTo(minIn));
    }
  });
}

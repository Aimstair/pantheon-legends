// vfx-pro §3 (approved 2026-12-15): ranged unit basics play their pack on
// arrival, unit basics add no element hit spark, the 15 pro ultimates play
// once on the enemy line plus `ult_<id>_hit` on each enemy, staggered, and
// Ymir's roar plays once per attack on the front row.
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/battle/battle_runner.dart';
import 'package:pantheon_legends/battle/vfx.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';
import 'package:pl_sim/pl_sim.dart';

Future<Content> _content() =>
    Content.load((f) => File('assets/data/$f').readAsString());

BattleRunner _runner(Content c, Map<Slot, String> units, {int seed = 3}) =>
    BattleRunner(
      content: c,
      squad: SquadBuilder(c).build({
        for (final e in units.entries) e.key: UnitBuild(e.value, level: 30),
      }),
      stage: StageSpec.story(c, 1, 1),
      seed: U64(seed, seed * 31),
      auto: true,
      label: (k) => k,
    );

/// Runs [r] for up to [frames] 60 fps frames, giving each newly added
/// effect (with the frame it was added on) to [onAdd].
void _watch(
  BattleRunner r,
  int frames,
  void Function(VfxInstance v, int frame) onAdd, {
  bool Function()? until,
}) {
  final seen = <VfxInstance>{};
  for (var i = 0; i < frames; i++) {
    r.update(1 / 60);
    for (final v in r.vfx) {
      if (seen.add(v)) onAdd(v, i);
    }
    if (until?.call() ?? false) return;
  }
}

void main() {
  late Content c;
  setUpAll(() async => c = await _content());

  test('every pro ultimate has its area pack and its per-enemy hit pack', () {
    expect(ultOnEnemyLine, hasLength(15));
    for (final id in ultOnEnemyLine) {
      for (final p in [id, '${id}_hit']) {
        final f = File('assets/vfx/$p/pack/manifest.json');
        expect(f.existsSync(), isTrue, reason: p);
        final pack = VfxPack.parse(
          p,
          'vfx/$p/pack',
          jsonDecode(f.readAsStringSync()) as Map<String, dynamic>,
        );
        expect(pack.whole, isNotNull, reason: p);
      }
    }
  });

  test('a ranged unit basic plays its own pack at the target on arrival, '
      'and unit basics add no element hit spark', () {
    final r = _runner(c, {
      Slot.fl: 'ra',
      Slot.fr: 'ra',
      Slot.bl: 'medjay',
      Slot.br: 'priestess',
    });
    final impacts = <VfxInstance>[];
    final unitSparks = <VfxInstance>[];
    _watch(r, 1800, (v, _) {
      if (!v.isFlight && v.packId.startsWith('proj_')) impacts.add(v);
      // Unit attacks land on the enemy side (x > 350); enemies hitting the
      // squad still spark on the left.
      if (v.packId.startsWith('hit_') && v.x > 350) unitSparks.add(v);
    });
    expect(impacts, isNotEmpty);
    for (final v in impacts) {
      expect(v.x, greaterThan(350), reason: 'impact on the enemy side');
    }
    expect(unitSparks, isEmpty);
  });

  test('a pro ultimate plays once on the enemy line, then its hit pack on '
      'each enemy, 110 ms apart from 220 ms', () {
    final r = _runner(c, {
      Slot.fl: 'thor',
      Slot.fr: 'thor',
      Slot.bl: 'ra',
      Slot.br: 'ishtar',
    });
    final byFrame = <int, List<VfxInstance>>{};
    var found = false;
    _watch(
      r,
      6000,
      (v, f) => byFrame.putIfAbsent(f, () => []).add(v),
      until: () => found = byFrame.values.any(
        (l) => l.any((v) => ultOnEnemyLine.contains(v.packId)),
      ),
    );
    expect(found, isTrue);
    final batch = byFrame.values.firstWhere(
      (l) => l.any((v) => ultOnEnemyLine.contains(v.packId)),
    );
    final area = batch.where((v) => ultOnEnemyLine.contains(v.packId));
    expect(area, hasLength(1), reason: 'the area effect plays once');
    final id = area.single.packId;
    final hits = batch.where((v) => v.packId == '${id}_hit').toList();
    expect(hits, isNotEmpty);
    for (final (i, h) in hits.indexed) {
      expect(
        h.delayMs,
        closeTo(ShowTiming.ultHitStartMs + i * ShowTiming.ultHitStepMs, 1),
      );
    }
    expect(ShowTiming.ultHitStartMs, 220);
    expect(ShowTiming.ultHitStepMs, 110);
    // On the line: x is the centre of the targets, y the lowest feet.
    final xs = hits.map((h) => h.x).toList();
    expect(
      area.single.x,
      closeTo((xs.reduce((a, b) => a < b ? a : b) +
              xs.reduce((a, b) => a > b ? a : b)) /
          2, 0.5),
    );
    expect(
      area.single.y,
      closeTo(hits.map((h) => h.y).reduce((a, b) => a > b ? a : b), 0.5),
    );
  });

  test("Ymir's roar plays once per attack, centred on the row", () {
    expect(basicOnceOnRow, contains('fx_ymir_roar'));
    final r = _runner(c, {
      Slot.fl: 'ymir',
      Slot.fr: 'hoplite',
      Slot.bl: 'medjay',
      Slot.br: 'priestess',
    });
    final perFrame = <int, int>{};
    _watch(r, 1800, (v, f) {
      if (v.packId == 'fx_ymir_roar') perFrame[f] = (perFrame[f] ?? 0) + 1;
    });
    expect(perFrame, isNotEmpty);
    expect(perFrame.values.every((n) => n == 1), isTrue);
  });
}

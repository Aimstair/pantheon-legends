// Q59 reflow checks for Summon (03), the
// summon results (04, 33), the one-by-one reveal (32) and the cutscene
// (handoff-check Q59): each screen lays out on the 960-wide grid at every
// height from 432 (20:9) to 720 (4:3) with no overflow or exception, every
// key element fully on the grid and the key elements not overlapping each
// other. Renders at 432 go to test/goldens/out/<name>_432_render.png
// (git-ignored) for review.
@Tags(['golden'])
library;

import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/app.dart';
import 'package:pantheon_legends/core/boot.dart';
import 'package:pantheon_legends/save/player_save.dart';
import 'package:pantheon_legends/state/game.dart';
import 'package:pantheon_legends/ui/kit.dart';
import 'package:pantheon_legends/ui/summon_cutscene.dart';
import 'package:pantheon_legends/ui/summon_reveal.dart';
import 'package:pantheon_legends/ui/summon_screen.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';

import 'goldens/golden_kit.dart' show loadGoldenFonts;

/// The phones: label, physical size, density (960 logical wide on each).
const sizes = [
  ('432', Size(2400, 1080), 2.5), // 20:9 Galaxy A73, ×2.5
  ('443', Size(2340, 1080), 2.4375), // 19.5:9
  ('540', Size(1920, 1080), 2.0), // 16:9, the mockups
  ('720', Size(1920, 1440), 2.0), // 4:3 tablet
];

/// Pumps [child] on the phone, decodes every image, and checks the grid,
/// that [keys] lie on it and that none of [apart] overlap. Writes the
/// render to `test/goldens/out/[name]_[label]_render.png` at 432.
Future<void> checkReflow(
  WidgetTester tester,
  Widget child, {
  required String name,
  required String label,
  required Size px,
  required double dpr,
  required List<String> keys,
  List<String> apart = const [],
  Future<void> Function()? before,
}) async {
  tester.view.physicalSize = px;
  tester.view.devicePixelRatio = dpr;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  final key = GlobalKey();
  await tester.pumpWidget(RepaintBoundary(key: key, child: child));
  if (before != null) await before();
  for (var round = 0; round < 3; round++) {
    await tester.runAsync(() async {
      for (final e in find.byType(Image).evaluate()) {
        await precacheImage((e.widget as Image).image, e);
      }
      await Future<void>.delayed(const Duration(milliseconds: 100));
    });
    await tester.pump(const Duration(milliseconds: 100));
  }
  expect(tester.takeException(), isNull);
  final grid = UiGrid.of(tester.element(find.byKey(ValueKey(keys.first))));
  final logical = px / dpr;
  expect(grid.width, closeTo(960, 1e-6));
  expect(grid.height, closeTo(logical.height / grid.scale, 1e-6));
  final screen = (Offset.zero & logical).inflate(0.5);
  final rects = <String, Rect>{};
  for (final k in {...keys, ...apart}) {
    final f = find.byKey(ValueKey(k));
    expect(f, findsWidgets, reason: '$k missing at $label');
    final r = tester.getRect(f.first);
    rects[k] = r;
    expect(
      screen.contains(r.topLeft) && screen.contains(r.bottomRight),
      isTrue,
      reason:
          '$k at $r is off the ${logical.width}×${logical.height} '
          'screen at $label',
    );
  }
  for (var i = 0; i < apart.length; i++) {
    for (var j = i + 1; j < apart.length; j++) {
      final a = rects[apart[i]]!, b = rects[apart[j]]!;
      final o = a.intersect(b);
      expect(
        o.width <= 0.5 || o.height <= 0.5,
        isTrue,
        reason: '${apart[i]} $a overlaps ${apart[j]} $b at $label',
      );
    }
  }
  if (label == '432') {
    final boundary =
        key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final shot = (await tester.runAsync(
      () => boundary.toImage(pixelRatio: dpr),
    ))!;
    final png = (await tester.runAsync(
      () => shot.toByteData(format: ui.ImageByteFormat.png),
    ))!;
    final out = Directory('test/goldens/out')..createSync(recursive: true);
    File('${out.path}/${name}_${label}_render.png')
        .writeAsBytesSync(png.buffer.asUint8List());
  }
}

void main() {
  late Content content;
  late Strings t;

  setUpAll(() async {
    content = await Content.load((f) => File('assets/data/$f').readAsString());
    t = await Strings.load();
    await loadGoldenFonts();
  });

  Widget app(GameModel g, Widget home) => ProviderScope(
    overrides: [
      gameProvider.overrideWithValue(g),
      stringsProvider.overrideWithValue(t),
    ],
    child: PantheonLegendsApp(home: home),
  );

  for (final (label, px, dpr) in sizes) {
    // Squad (05) and Unit detail (06) moved to the tall stage (revised Q59,
    // owner 2026-12-15): tall_squad_unit_test.dart checks them.

    testWidgets('Summon reflows to the 960 × $label grid', (tester) async {
      final g = GameModel(
        content: content,
        store: MemorySaveStore(),
        save: PlayerSave()
          ..tutorial = TutorialStep.done
          ..summonerLevel = Unlocks(content).levelFor('summon_x100')!
          ..pity = content.gacha.pity.at - 412
          ..offerings = 1200000
          ..essence = 3200,
        random: math.Random(3),
      );
      await checkReflow(
        tester,
        app(g, const SummonScreen()),
        name: 'summon_03',
        label: label,
        px: px,
        dpr: dpr,
        keys: const [
          'summon_stage',
          'summon_x1',
          'summon_x10',
          'summon_x100',
          'summon_auto',
          'summon_odds',
          'summon_pity',
          'summon_zeus',
          'summon_ribbon',
        ],
        apart: const [
          'summon_ribbon',
          'summon_pity',
          'summon_odds',
          'summon_x10',
        ],
      );
      // The units stand inside the stage window.
      final stage = tester.getRect(find.byKey(const ValueKey('summon_stage')));
      final zeus = tester.getRect(find.byKey(const ValueKey('summon_zeus')));
      expect(zeus.bottom <= stage.bottom + 0.5, isTrue);
    });

    SummonResult pull(String id, {bool shiny = false, String? action}) {
      final tier = content.unitById[id]!.tier;
      return SummonResult(
        unitId: id,
        tier: tier,
        shiny: shiny,
        byPity: false,
        essence: content.gacha.essence[tier] ?? 0,
        autoAction: action,
      );
    }

    Widget bare(Widget child) => MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(backgroundColor: Colors.black, body: child),
    );

    testWidgets('x10 results reflow to the 960 × $label grid', (tester) async {
      final pulls = SummonPull.of(
        [
          pull('heracles'),
          pull('sigurd'),
          pull('enkidu'),
          pull('odysseus', action: 'fed'),
          pull('hoplite', action: 'fed'),
          pull('hoplite', action: 'fed'),
          pull('shieldmaiden', action: 'released'),
          pull('medjay', action: 'released'),
          pull('priestess', action: 'released'),
          pull('shieldmaiden', action: 'released'),
        ],
        {'odysseus', 'hoplite', 'shieldmaiden', 'medjay', 'priestess'},
      );
      await checkReflow(
        tester,
        bare(
          SummonResultsView(
            pulls: pulls,
            t: t,
            againCost: content.gacha.price.offeringsPerSummon * 10,
            onAgain: () {},
            onDone: () {},
          ),
        ),
        name: 'summon_04',
        label: label,
        px: px,
        dpr: dpr,
        keys: const [
          'results_summary',
          'summon_again',
          'summon_done',
          'tile_heracles',
          'tile_priestess',
        ],
        apart: const ['tile_priestess', 'results_summary', 'summon_again'],
      );
    });

    testWidgets('x100 results reflow to the 960 × $label grid', (tester) async {
      final res = [
        pull('zeus'),
        pull('shieldmaiden', shiny: true),
        for (var i = 0; i < 49; i++) pull('hoplite', action: 'fed'),
        for (var i = 0; i < 49; i++) pull('medjay', action: 'released'),
      ];
      await checkReflow(
        tester,
        bare(
          SummonResultsView(
            pulls: SummonPull.of(res, {'shieldmaiden', 'hoplite', 'medjay'}),
            t: t,
            againCost: content.gacha.price.offeringsPerSummon * 100,
            onAgain: () {},
            onDone: () {},
          ),
        ),
        name: 'summon_33',
        label: label,
        px: px,
        dpr: dpr,
        keys: const [
          'results_list',
          'results_summary',
          'summon_again',
          'summon_done',
        ],
        apart: const ['results_list', 'results_summary', 'summon_again'],
      );
    });

    // The one-by-one reveal (mockup 32) moved to the tall stage after the
    // round 2 phone check (its art snapped to ×3 on the 960 × 432 grid and
    // ran off screen): r2_portrait_tiles_test checks it on both phones.

    testWidgets('cutscene plate fits the 960 × $label grid', (tester) async {
      await checkReflow(
        tester,
        bare(
          SummonCutscene(
            unit: content.unitById['zeus']!,
            shiny: false,
            t: t,
            skipAfterS: content.gacha.cutscenes.skipAfterS,
            onDone: () {},
          ),
        ),
        name: 'summon_cutscene',
        label: label,
        px: px,
        dpr: dpr,
        keys: const ['cutscene_plate'],
        before: () async {
          for (var i = 0; i < 80; i++) {
            await tester.pump(const Duration(milliseconds: 100));
          }
        },
      );
    });
  }
}

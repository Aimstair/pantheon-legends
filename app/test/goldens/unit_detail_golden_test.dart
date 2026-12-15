// Golden check for Unit detail against the approved mockup 06 (C7 §7; E1 M5
// check).
//
// Mockup 06 is 1920 × 1080 (the 960 × 540 grid at 2×). It shows Zeus with
// systems that come in later milestones (equipped gear, a Blessing, skill
// level 3) and sample numbers, so the check compares the pieces the hook
// slice draws, region by region: each region of the render is searched
// ±8 px against the mockup for its best alignment, and must sit within 2 px
// of the mockup's position with a mean colour difference under the
// tolerance. A render and a CSV report are written to test/goldens/out/.
@Tags(['golden'])
library;

import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/app.dart';
import 'package:pantheon_legends/core/boot.dart';
import 'package:pantheon_legends/save/player_save.dart';
import 'package:pantheon_legends/state/game.dart';
import 'package:pantheon_legends/ui/unit_detail_screen.dart';
import 'package:pl_content/pl_content.dart';

/// A region of mockup 06 at 1920 × 1080, by what it shows.
class Region {
  const Region(this.name, this.x, this.y, this.w, this.h, [this.maxDiff]);
  final String name;
  final int x, y, w, h;

  /// Overrides [maxMeanDiff] where the content is sample state.
  final double? maxDiff;
}

/// Pieces the hook slice draws (ui-spec §6.5). Crops leave out the mockup's
/// sample numbers where possible. The header bar belongs to ScreenFrame and
/// is checked with the screens that own it.
const regions = [
  Region('stats panel top', 16, 152, 500, 30),
  Region('stats panel bottom', 16, 990, 500, 74),
  Region('stat row HP label', 56, 236, 150, 60),
  Region('stat row ATK label', 56, 298, 150, 60),
  Region('stat row DEF label', 56, 360, 150, 60),
  Region('stat row frame right end', 440, 360, 36, 60),
  Region('level up button', 56, 828, 204, 72),
  Region('max button', 272, 828, 204, 72),
  Region('shrine frame top', 520, 152, 880, 30),
  // The shown form lifts 2 units with a gold glow since owner Q64 (round 2,
  // 2026-12-15): r2_portrait_tiles_test checks it.
  Region('form shiny', 804, 192, 192, 64),
  Region('form skins', 1008, 192, 192, 64),
  Region('element icon', 568, 276, 60, 60),
  Region('element badge', 564, 348, 112, 48),
  Region('role badge', 564, 404, 124, 48),
  Region('tier badge', 1260, 272, 84, 48),
  Region('zeus on the shrine', 760, 260, 384, 384, spriteDiff),
  Region('pedestal', 768, 636, 360, 72),
  Region('arm gear slot', 1252, 580, 104, 104),
  Region('below panel top', 520, 764, 880, 40),
  Region('below panel bottom', 520, 1030, 880, 34),
  Region('ascension stars', 560, 832, 96, 22),
  // 'add to squad button': the Q70 standard button size (owner
  // 2026-12-15), not the mockup's, so it is not compared.
  Region('ascend button', 928, 936, 208, 88),
  Region('evolve button', 1152, 936, 208, 88),
  Region('skills panel top', 1416, 152, 500, 30),
  Region('ultimate title', 1456, 240, 300, 32),
  Region('enhance button', 1456, 408, 220, 64),
  Region('skills divider', 1456, 720, 420, 12),
  Region('lore title', 1456, 748, 80, 30),
  Region('skills panel bottom', 1416, 990, 500, 74),
];

/// The sprite crop includes the temple backdrop around Zeus.
const spriteDiff = 48.0;

/// Largest allowed offset from the mockup (px at 2×).
const maxShift = 2;

/// Mean absolute channel difference allowed in a region (0–255) once aligned.
const maxMeanDiff = 32.0;

class Rgba {
  Rgba(this.w, this.h, this.data);
  final int w, h;
  final Uint8List data;
  int at(int x, int y, int c) => data[(y * w + x) * 4 + c];
}

Future<Rgba> _decodeFile(String path) async {
  final bytes = File(path).readAsBytesSync();
  final codec = await ui.instantiateImageCodec(bytes);
  final frame = await codec.getNextFrame();
  return _rgba(frame.image);
}

Future<Rgba> _rgba(ui.Image img) async {
  final bd = await img.toByteData(format: ui.ImageByteFormat.rawRgba);
  return Rgba(img.width, img.height, bd!.buffer.asUint8List());
}

/// Mean colour difference of [r] in [a] shifted by (dx, dy) against [b].
double _diff(Rgba a, Rgba b, Region r, int dx, int dy) {
  var sum = 0.0;
  var n = 0;
  for (var y = r.y; y < r.y + r.h; y += 2) {
    for (var x = r.x; x < r.x + r.w; x += 2) {
      final ax = x + dx, ay = y + dy;
      if (ax < 0 || ay < 0 || ax >= a.w || ay >= a.h) continue;
      if (x >= b.w || y >= b.h) continue;
      for (var c = 0; c < 3; c++) {
        sum += (a.at(ax, ay, c) - b.at(x, y, c)).abs();
      }
      n += 3;
    }
  }
  return n == 0 ? 255 : sum / n;
}

({int dx, int dy, double diff}) _align(Rgba render, Rgba mock, Region r) {
  var best = (dx: 0, dy: 0, diff: double.infinity);
  for (var dy = -8; dy <= 8; dy++) {
    for (var dx = -8; dx <= 8; dx++) {
      final d = _diff(render, mock, r, dx, dy);
      if (d < best.diff) best = (dx: dx, dy: dy, diff: d);
    }
  }
  return best;
}

Future<void> _loadFonts() async {
  for (final (family, files) in [
    ('PixelifySans', ['assets/fonts/PixelifySans.ttf']),
    (
      'Silkscreen',
      [
        'assets/fonts/Silkscreen-Regular.ttf',
        'assets/fonts/Silkscreen-Bold.ttf',
      ],
    ),
  ]) {
    final loader = FontLoader(family);
    for (final f in files) {
      loader.addFont(
        Future.value(ByteData.sublistView(File(f).readAsBytesSync())),
      );
    }
    await loader.load();
  }
}

void main() {
  late Content content;
  late Strings t;

  setUpAll(() async {
    content = await Content.load((f) => File('assets/data/$f').readAsString());
    t = await Strings.load();
    await _loadFonts();
  });

  testWidgets('Unit detail matches mockup 06 (hook-slice pieces)', (
    tester,
  ) async {
    // A 1080p phone at density 2: 960 × 540 logical, the UI grid at ×1
    // logical = ×2 physical, captured at pixel ratio 2 like the mockup.
    tester.view.devicePixelRatio = 2;
    tester.view.physicalSize = const Size(1920, 1080);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.binding.setSurfaceSize(const Size(960, 540));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    // The mockup's sample state: Zeus Lv 32 at 2★ (a God: no evolution
    // line), 12.4K Offerings, 86.1K Gold, and enough XP scrolls that Level
    // up is live as drawn.
    final save = PlayerSave()
      ..tutorial = TutorialStep.done
      ..summonerLevel = 23
      ..offerings = 12400
      ..gold = 86100
      ..xpScrolls = 4200
      ..nextIid = 2;
    save.roster.add(OwnedUnit(iid: 1, unitId: 'zeus', level: 32, stars: 2));
    final g = GameModel(
      content: content,
      store: MemorySaveStore(),
      save: save,
      random: math.Random(3),
    );

    final key = GlobalKey();
    await tester.pumpWidget(
      RepaintBoundary(
        key: key,
        child: ProviderScope(
          overrides: [
            gameProvider.overrideWithValue(g),
            stringsProvider.overrideWithValue(t),
          ],
          child: const PantheonLegendsApp(home: UnitDetailScreen(iid: 1)),
        ),
      ),
    );
    for (var round = 0; round < 3; round++) {
      await tester.runAsync(() async {
        for (final e in find.byType(Image).evaluate()) {
          final w = e.widget as Image;
          await precacheImage(w.image, e);
        }
        await Future<void>.delayed(const Duration(milliseconds: 200));
      });
      await tester.pump(const Duration(milliseconds: 50));
    }
    expect(tester.takeException(), isNull);

    final boundary =
        key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final shot = (await tester.runAsync(
      () => boundary.toImage(pixelRatio: 2),
    ))!;
    final render = (await tester.runAsync(() => _rgba(shot)))!;
    final mock = (await tester.runAsync(
      () => _decodeFile('../planning/screens/06-unit-detail.png'),
    ))!;
    expect(render.w, mock.w);
    expect(render.h, mock.h);

    final report = StringBuffer('region,dx,dy,mean_diff,ok\n');
    final failures = <String>[];
    for (final r in regions) {
      final a = _align(render, mock, r);
      final ok =
          a.dx.abs() <= maxShift &&
          a.dy.abs() <= maxShift &&
          a.diff <= (r.maxDiff ?? maxMeanDiff);
      report.writeln(
        '${r.name},${a.dx},${a.dy},${a.diff.toStringAsFixed(1)},$ok',
      );
      if (!ok) {
        failures.add(
          '${r.name} (shift ${a.dx},${a.dy} diff ${a.diff.toStringAsFixed(1)})',
        );
      }
    }
    final out = Directory('test/goldens/out')..createSync(recursive: true);
    File('${out.path}/unit_detail_06_report.csv').writeAsStringSync('$report');
    final png = (await tester.runAsync(
      () => shot.toByteData(format: ui.ImageByteFormat.png),
    ))!;
    File('${out.path}/unit_detail_06_render.png')
        .writeAsBytesSync(png.buffer.asUint8List());
    // ignore: avoid_print
    print(report);
    expect(failures, isEmpty, reason: 'regions off the mockup: $failures');
  });
}

// Golden check for Modes (Story tab) against the approved mockup 07 (C7 §7;
// M5 check).
//
// Mockup 07 is 1920 × 1080 (the 960 × 540 grid at 2×). Its chapter thumbnails,
// lock icons and later chapters use art the app does not have yet (M5
// report), so the check compares the frames and controls region by region: each region of the render is searched ±8 px against the mockup for
// its best alignment, and must sit within 2 px of the mockup's position with
// a mean colour difference under the tolerance. A side-by-side sheet is
// written to test/goldens/out/ for review.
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
import 'package:pantheon_legends/ui/modes_screen.dart';
import 'package:pl_content/pl_content.dart';

/// A region of mockup 07 at 1920 × 1080, by what it shows.
class Region {
  const Region(this.name, this.x, this.y, this.w, this.h, [this.maxDiff]);
  final String name;
  final int x, y, w, h;

  /// Overrides [maxMeanDiff] where the content is sample state.
  final double? maxDiff;
}

/// Grid positions from screens/src/07-modes.html, doubled.
const regions = [
  Region('tab story (on)', 32, 140, 192, 60),
  Region('tab infinite', 232, 140, 192, 60),
  Region('tab legends', 432, 140, 192, 60),
  Region('chapters column top', 16, 208, 440, 24),
  Region('chapter 1 card frame top', 56, 248, 360, 12),
  Region('acts column top', 468, 208, 660, 24),
  Region('act row 1 frame left', 508, 284, 40, 68),
  Region('act row 3 frame left', 508, 432, 40, 68),
  Region('act row 6 frame left', 508, 654, 40, 68),
  Region('detail column top', 1140, 208, 768, 24),
  // 'enemies box top': bigger enemy / reward tiles in sideways rows since owner Q71 (owner
  // 2026-12-15), not the mockup's, so it is not compared.
  // 'rewards box top': bigger enemy / reward tiles in sideways rows since owner Q71 (owner
  // 2026-12-15), not the mockup's, so it is not compared.
  // 'fight button': the Q70 standard button size (owner
  // 2026-12-15), not the mockup's, so it is not compared.
];

/// Largest allowed offset from the mockup (px at 2×).
const maxShift = 2;

/// Mean absolute channel difference allowed in a region (0–255) once aligned.
/// Regions include battle background around round pieces and live numbers.
const maxMeanDiff = 48.0;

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

  testWidgets('Modes Story tab matches mockup 07 (frames and controls)', (
    tester,
  ) async {
    // A 1080-px phone at density 2 (960 × 540 logical, UI ×1 logical = ×2
    // physical), captured at 2×. ScreenFrame puts UiStage in a Scaffold body,
    // whose loose constraints stop UiStage's FittedBox from scaling on a
    // 1920 × 1080 logical surface (M5 report), so the density-2 setup is used.
    await tester.binding.setSurfaceSize(const Size(960, 540));
    tester.view.devicePixelRatio = 2;
    tester.view.physicalSize = const Size(1920, 1080);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    // The mockup's sample state: Othrys Acts 1-2 cleared, Act 3 next.
    final save = PlayerSave()
      ..tutorial = TutorialStep.done
      ..chapter = 1
      ..act = 3
      ..clearedChapter = 1
      ..clearedAct = 2;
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
          child: const PantheonLegendsApp(home: ModesScreen()),
        ),
      ),
    );
    // Decode every image on screen.
    for (var round = 0; round < 3; round++) {
      await tester.runAsync(() async {
        for (final e in find.byType(Image).evaluate()) {
          final w = e.widget as Image;
          await precacheImage(w.image, e);
        }
        await Future<void>.delayed(const Duration(milliseconds: 300));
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
      () => _decodeFile('../planning/screens/07-modes.png'),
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
    File('${out.path}/modes_07_report.csv').writeAsStringSync('$report');
    final png = (await tester.runAsync(
      () => shot.toByteData(format: ui.ImageByteFormat.png),
    ))!;
    File('${out.path}/modes_07_render.png')
        .writeAsBytesSync(png.buffer.asUint8List());
    // ignore: avoid_print
    print(report);
    expect(failures, isEmpty, reason: 'regions off the mockup: $failures');
  });
}

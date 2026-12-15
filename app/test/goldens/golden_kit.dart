// Shared region check for the M5 golden tests (C7 §7), the method of
// home_golden_test.dart and summon_golden_test.dart: the screen renders at
// 960 × 540 logical on a density-2 surface and is captured at 2× (1920 ×
// 1080, the mockups' size). Each region of the render is searched ±8 px
// against the mockup for its best alignment, and must sit within 2 px of the
// mockup's position with a mean colour difference under the tolerance. The
// render and a CSV report go to test/goldens/out/ (git-ignored).
library;

import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// A region of a mockup at 1920 × 1080, by what it shows.
class Region {
  const Region(this.name, this.x, this.y, this.w, this.h, [this.maxDiff]);
  final String name;
  final int x, y, w, h;

  /// Overrides [maxMeanDiff] where the content is sample state or art.
  final double? maxDiff;
}

/// Largest allowed offset from the mockup (px at 2×).
const maxShift = 2;

/// Mean absolute channel difference allowed in a region (0–255) once aligned.
const maxMeanDiff = 48.0;

/// Regions over background art or the mockup's placeholder art.
const artDiff = 64.0;

class Rgba {
  Rgba(this.w, this.h, this.data);
  final int w, h;
  final Uint8List data;
  int at(int x, int y, int c) => data[(y * w + x) * 4 + c];
}

Future<Rgba> _rgba(ui.Image img) async {
  final bd = await img.toByteData(format: ui.ImageByteFormat.rawRgba);
  return Rgba(img.width, img.height, bd!.buffer.asUint8List());
}

/// Decodes a mockup; the 960 × 540 stills (27, 28) are doubled with nearest
/// sampling so every mockup is compared on the 1920 × 1080 grid.
Future<Rgba> _decodeMock(String path) async {
  final codec = await ui.instantiateImageCodec(File(path).readAsBytesSync());
  final m = await _rgba((await codec.getNextFrame()).image);
  if (m.w != 960) return m;
  final out = Uint8List(1920 * 1080 * 4);
  for (var y = 0; y < 1080; y++) {
    for (var x = 0; x < 1920; x++) {
      final s = ((y >> 1) * m.w + (x >> 1)) * 4;
      final d = (y * 1920 + x) * 4;
      for (var c = 0; c < 4; c++) {
        out[d + c] = m.data[s + c];
      }
    }
  }
  return Rgba(1920, 1080, out);
}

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

/// Offsets within ±8, nearest first, so a flat region (equal difference at
/// every offset) reports no shift.
final List<(int, int)> _offsets = [
  for (var dy = -8; dy <= 8; dy++)
    for (var dx = -8; dx <= 8; dx++) (dx, dy),
]..sort((a, b) => (a.$1.abs() + a.$2.abs()).compareTo(b.$1.abs() + b.$2.abs()));

({int dx, int dy, double diff}) _align(Rgba render, Rgba mock, Region r) {
  var best = (dx: 0, dy: 0, diff: double.infinity);
  for (final (dx, dy) in _offsets) {
    final d = _diff(render, mock, r, dx, dy);
    if (d < best.diff - 1e-9) best = (dx: dx, dy: dy, diff: d);
  }
  return best;
}

Future<void> loadGoldenFonts() async {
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

/// A bare black app around [child] (no providers).
Widget bareApp(Widget child) => MaterialApp(
  debugShowCheckedModeBanner: false,
  home: Scaffold(backgroundColor: Colors.black, body: child),
);

/// Pumps [child] on the 1920 × 1080 phone (960 × 540 at density 2), decodes
/// every image on screen, runs [before] (to open a modal or set a frame),
/// compares [regions] with `planning/screens/[mockup]` and writes the render
/// and a CSV report as `test/goldens/out/[out]_*`.
Future<void> checkGolden(
  WidgetTester tester,
  Widget child,
  String mockup,
  String out,
  List<Region> regions, {
  Duration settle = const Duration(milliseconds: 400),
  Future<void> Function()? before,
}) async {
  await tester.binding.setSurfaceSize(const Size(960, 540));
  tester.view.devicePixelRatio = 2;
  tester.view.physicalSize = const Size(1920, 1080);
  addTearDown(tester.view.resetDevicePixelRatio);
  addTearDown(tester.view.resetPhysicalSize);
  final key = GlobalKey();
  await tester.pumpWidget(RepaintBoundary(key: key, child: child));
  if (before != null) await before();
  for (var round = 0; round < 3; round++) {
    await tester.runAsync(() async {
      for (final e in find.byType(Image).evaluate()) {
        await precacheImage((e.widget as Image).image, e);
      }
      await Future<void>.delayed(const Duration(milliseconds: 200));
    });
    await tester.pump(settle);
  }
  expect(tester.takeException(), isNull);
  final boundary =
      key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  final shot = (await tester.runAsync(() => boundary.toImage(pixelRatio: 2)))!;
  final render = (await tester.runAsync(() => _rgba(shot)))!;
  final mock = (await tester.runAsync(
    () => _decodeMock('../planning/screens/$mockup'),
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
  final dir = Directory('test/goldens/out')..createSync(recursive: true);
  File('${dir.path}/${out}_report.csv').writeAsStringSync('$report');
  final png = (await tester.runAsync(
    () => shot.toByteData(format: ui.ImageByteFormat.png),
  ))!;
  File('${dir.path}/${out}_render.png')
      .writeAsBytesSync(png.buffer.asUint8List());
  // ignore: avoid_print
  print('$out\n$report');
  expect(failures, isEmpty, reason: 'regions off the mockup: $failures');
}

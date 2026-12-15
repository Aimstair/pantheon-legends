// Golden check for Home against the approved mockup 01 (C7 §7; M4 check).
//
// Mockup 01 is 1920 × 1080 (the 960 × 540 grid at 2×). Its offer ribbon,
// Mail coin and helper need the cloud, so the render turns on the owner's
// PREVIEW_ALL switch to show every HUD piece the mockup draws. The check
// compares them region by region: each region of the render is searched ±8 px against the mockup for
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
import 'package:pantheon_legends/ui/home_screen.dart';
import 'package:pantheon_legends/ui/preview_all.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';

/// A region of mockup 01 at 1920 × 1080, by what it shows.
class Region {
  const Region(this.name, this.x, this.y, this.w, this.h, [this.maxDiff]);
  final String name;
  final int x, y, w, h;

  /// Overrides [maxMeanDiff] where the content is sample state.
  final double? maxDiff;
}

/// HUD pieces in the hook slice (ui-spec §3). Text that depends on the
/// mockup's sample numbers is left out of the crop where possible.
const regions = [
  Region('pediment frame', 660, 6, 600, 40),
  Region('wave panel frame', 664, 80, 592, 110),
  // The frame's end caps only: the mockup's sample Ichor (120) changes the
  // centred row's width, and the hook slice has no Ichor yet.
  Region('currency tablet left cap', 1338, 16, 40, 64),
  Region('currency tablet right cap', 1860, 16, 40, 64),
  Region('nav modes coin', 1770, 208, 120, 112),
  Region('nav modes label', 1764, 322, 128, 36),
  Region('nav squad coin', 1770, 380, 120, 112),
  Region('nav squad label', 1764, 494, 128, 36),
  Region('nav bag coin', 1770, 552, 120, 112),
  Region('nav bag label', 1764, 666, 128, 36),
  Region('pause button', 28, 236, 88, 88),
  Region('speed button', 28, 336, 88, 88),
  Region('auto button', 28, 436, 88, 88),
  Region('pet coin', 168, 916, 88, 88),
  Region('pet plaque', 156, 1008, 112, 36),
  // Inside the 72 px medallions (grid x 259/359/459, y 431), clear of the
  // background corners: the battle floor differs from the mockup's sample.
  Region('medallion 2 ring', 538, 882, 104, 104, ringDiff),
  Region('medallion 3 ring', 738, 882, 104, 104, ringDiff),
  Region('medallion 4 ring', 938, 882, 104, 104, ringDiff),
  Region('medallion 2 plaque', 498, 1004, 184, 60),
  Region('medallion 4 plaque', 898, 1004, 184, 60),
  Region('summon portal', 1640, 800, 210, 210),
  // The x124 badge's red plate and ink edge (its number is sample state).
  Region('summon badge', 1800, 808, 80, 36),
  // The offline chest and its timer plaque (2h 10m stored, as the mockup).
  Region('offline chest', 1352, 908, 88, 88, ringDiff),
  Region('chest timer plaque', 1330, 1008, 132, 40),
  Region('summon plaque', 1632, 1014, 228, 54),
  // Shortcut coins (ui-spec §3.1). Pass and Quests are cropped clear of the
  // mockup's sample red dot and count badge.
  Region('events coin', 1452, 96, 80, 80),
  Region('mail coin', 1544, 96, 80, 80),
  Region('pass coin', 1636, 116, 60, 60),
  Region('quests coin', 1728, 120, 56, 56),
  Region('shop coin', 1820, 96, 80, 80),
  // Left column Social coin and plaque (ui-spec §3.3).
  Region('social coin', 12, 552, 120, 112),
  Region('social label', 6, 664, 132, 40),
  // Chat coin (ui-spec §3.4), clear of the sample unread badge.
  Region('chat coin', 24, 976, 64, 68),
  // Helper medallion and plaque (ui-spec §3.4).
  Region('helper medallion', 1132, 876, 128, 128, ringDiff),
  Region('helper plaque', 1122, 1012, 148, 36),
  // The offer ribbon's left end (its star and timer text differ: the star
  // art is 9 px, and timers use the two-unit format, ui-spec §5.12).
  Region('offer ribbon end', 168, 120, 20, 40),
];

/// Ring interiors: the mockup's Energy fills are sample values and its
/// portraits are face crops made for the mockup (screens/src/img/p_*.png);
/// the game draws live Energy over its tile art. Position stays strict.
const ringDiff = 64.0;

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

  testWidgets('Home matches mockup 01 (every HUD piece)', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1920, 1080));
    PreviewAll.debugSwitch.value = true;
    addTearDown(() => PreviewAll.debugSwitch.value = false);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetDevicePixelRatio);

    // The mockup's sample state: Othrys Act 3, level 23, 2x, Auto on.
    final save = PlayerSave()
      ..tutorial = TutorialStep.done
      ..chapter = 1
      ..act = 3
      ..clearedChapter = 1
      ..clearedAct = 2
      ..summonerLevel = 23
      ..speed = 2
      ..autoNext = true
      ..offerings = content.gacha.price.offeringsPerSummon * 10;
    final g = GameModel(
      content: content,
      store: MemorySaveStore(),
      save: save,
      random: math.Random(3),
    );
    // The mockup's squad: Zeus 32, Hoplite, Heracles 30, Odysseus 28. The
    // mockup's "Hoplite 35" is past the Mortal cap in combat.json (30), so
    // Hoplite uses the cap (same two-digit width).
    for (final (i, (slot, id, lv)) in const [
      (Slot.fl, 'zeus', 32),
      (Slot.fr, 'hoplite', 30),
      (Slot.bl, 'heracles', 30),
      (Slot.br, 'odysseus', 28),
    ].indexed) {
      g.s.roster.add(OwnedUnit(iid: i + 1, unitId: id, level: lv));
      g.s.squad[slot] = i + 1;
    }
    g.s.nextIid = 5;
    g.s.offerings = 12400;
    g.s.gold = 86100;

    final key = GlobalKey();
    await tester.pumpWidget(
      RepaintBoundary(
        key: key,
        child: ProviderScope(
          overrides: [
            gameProvider.overrideWithValue(g),
            stringsProvider.overrideWithValue(t),
          ],
          child: const PantheonLegendsApp(home: HomeScreen()),
        ),
      ),
    );
    // Decode every image on screen, then let the battle settle a moment.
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
    // The mockup's offline chest: 2h 10m stored (ui-spec §3.4).
    g.markSeen(DateTime.now().subtract(const Duration(hours: 2, minutes: 10)));
    await tester.runAsync(() async {
      await tester.pump();
      for (final e in find.byType(Image).evaluate()) {
        final w = e.widget as Image;
        await precacheImage(w.image, e);
      }
    });
    await tester.pump(const Duration(milliseconds: 50));

    final boundary =
        key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final shot = (await tester.runAsync(() => boundary.toImage()))!;
    final render = (await tester.runAsync(() => _rgba(shot)))!;
    final mock = (await tester.runAsync(
      () => _decodeFile('../planning/screens/01-home.png'),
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
    File('${out.path}/home_01_report.csv').writeAsStringSync('$report');
    final png = (await tester.runAsync(
      () => shot.toByteData(format: ui.ImageByteFormat.png),
    ))!;
    File('${out.path}/home_01_render.png')
        .writeAsBytesSync(png.buffer.asUint8List());
    // ignore: avoid_print
    print(report);
    expect(failures, isEmpty, reason: 'regions off the mockup: $failures');
    // Stop the battle loop before the test ends.
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(SimState.values, isNotEmpty);
  });
}

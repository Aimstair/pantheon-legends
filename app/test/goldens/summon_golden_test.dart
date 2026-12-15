// Golden checks for the Summon flow against the approved mockups (C7 §7;
// M5 check): 03 Summon, 04 x10 results, 32 one-by-one reveal and 33 x100
// results, each in the state its mockup shows.
//
// Same method as home_golden_test.dart: each region of the render is
// searched ±8 px against the mockup (1920 × 1080, the 960 × 540 grid at 2×)
// for its best alignment, and must sit within 2 px of the mockup's position
// with a mean colour difference under the tolerance. Regions skip text the
// strings file words differently from the mockup's sample copy (see the
// notes by each list). Renders and CSV reports go to test/goldens/out/.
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
import 'package:pantheon_legends/ui/summon_reveal.dart';
import 'package:pantheon_legends/ui/summon_screen.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';

class Region {
  const Region(this.name, this.x, this.y, this.w, this.h, [this.maxDiff]);
  final String name;
  final int x, y, w, h;
  final double? maxDiff;
}

const maxShift = 2;
const maxMeanDiff = 48.0;

/// Regions over the dimmed world background or the mockup's placeholder
/// art (`screens/src/img/*`, a different crop or pose of the same unit).
const artDiff = 64.0;

class Rgba {
  Rgba(this.w, this.h, this.data);
  final int w, h;
  final Uint8List data;
  int at(int x, int y, int c) => data[(y * w + x) * 4 + c];
}

Future<Rgba> _decodeFile(String path) async {
  final codec = await ui.instantiateImageCodec(File(path).readAsBytesSync());
  return _rgba((await codec.getNextFrame()).image);
}

Future<Rgba> _rgba(ui.Image img) async {
  final bd = await img.toByteData(format: ui.ImageByteFormat.rawRgba);
  return Rgba(img.width, img.height, bd!.buffer.asUint8List());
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

  /// Pumps [child], decodes every image on screen, compares [regions] with
  /// the mockup and writes the render and a CSV report.
  Future<void> check(
    WidgetTester tester,
    Widget child,
    String mockup,
    String out,
    List<Region> regions, {
    Duration settle = const Duration(milliseconds: 400),
  }) async {
    // The phone the mockups are drawn for: 1920 × 1080 px at density 2,
    // so the 960 × 540 grid scales by ×2 (like modes_golden_test).
    await tester.binding.setSurfaceSize(const Size(960, 540));
    tester.view.devicePixelRatio = 2;
    tester.view.physicalSize = const Size(1920, 1080);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    final key = GlobalKey();
    await tester.pumpWidget(RepaintBoundary(key: key, child: child));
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
    final shot = (await tester.runAsync(
      () => boundary.toImage(pixelRatio: 2),
    ))!;
    final render = (await tester.runAsync(() => _rgba(shot)))!;
    final mock = (await tester.runAsync(
      () => _decodeFile('../planning/screens/$mockup'),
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

  Widget bare(Widget child) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(backgroundColor: Colors.black, body: child),
  );

  testWidgets('Summon matches mockup 03', (tester) async {
    // The mockup's state: Standard Temple, 412 pulls to the God guarantee,
    // x100 unlocked (Summoner level 3+), Altar and Featured Shrine locked.
    final g = GameModel(
      content: content,
      store: MemorySaveStore(),
      save: PlayerSave()
        ..tutorial = TutorialStep.done
        ..summonerLevel = g3Level(content)
        ..pity = content.gacha.pity.at - 412
        ..offerings = 1200000
        ..essence = 3200,
      random: math.Random(3),
    );
    // Header, banner subtitles and the odds / pity wording differ from the
    // mockup's sample copy (strings.md wins), so those are left out; the
    // Auto button is inactive in this slice.
    await check(
      tester,
      ProviderScope(
        overrides: [
          gameProvider.overrideWithValue(g),
          stringsProvider.overrideWithValue(t),
        ],
        child: const PantheonLegendsApp(home: SummonScreen()),
      ),
      '03-summon.png',
      'summon_03',
      const [
        Region('left panel top', 16, 152, 540, 40),
        Region('left panel bottom', 16, 940, 540, 52),
        Region('standard row right cap', 440, 236, 76, 120),
        Region('featured row right cap', 440, 372, 76, 120),
        Region('altar row right cap', 440, 508, 76, 120),
        Region('right panel bottom', 580, 930, 1324, 62),
        Region('banner ribbon', 984, 200, 520, 68),
        Region('odds coin', 1792, 196, 64, 64),
        Region('pity bar left cap', 884, 684, 40, 44),
        Region('pity bar right cap', 1564, 684, 40, 44),
        Region('zeus', 1068, 300, 384, 384, artDiff),
        // 'summon x1 button': the Q70 standard button size (owner
        // 2026-12-15), not the mockup's, so it is not compared.
        // 'summon x10 button': the Q70 standard button size (owner
        // 2026-12-15), not the mockup's, so it is not compared.
        // 'summon x100 button': the Q70 standard button size (owner
        // 2026-12-15), not the mockup's, so it is not compared.
      ],
    );
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('x10 results match mockup 04', (tester) async {
    // The mockup's pulls: Heracles, Sigurd and Enkidu new; Odysseus and two
    // Hoplites fed to Ascension; four Mortal copies released.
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
    final regions = <Region>[
      // Ribbon caps: the ribbon reads summon.results.title (mockup: the
      // sample "Summon x10").
      const Region('ribbon left cap', 700, 60, 60, 68),
      const Region('ribbon right cap', 1160, 60, 60, 68),
      // The result tiles and their names are the roster card size since
      // owner Q61 (round 2, 2026-12-15), not the mockup's 72 px tiles:
      // r2_portrait_tiles_test checks them.
      // Summary wording comes from strings.md; Again adds the Offerings
      // icon (CLAUDE.md rule 6), so only the frames are compared there.
      const Region('summary left cap', 460, 824, 60, 68),
      const Region('summary right cap', 1400, 824, 60, 68),
      // 'again button left cap': the Q70 standard button size (owner
      // 2026-12-15), not the mockup's, so it is not compared.
      // 'done button': the Q70 standard button size (owner
      // 2026-12-15), not the mockup's, so it is not compared.
    ];
    await check(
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
      '04-summon-results.png',
      'summon_04',
      regions,
    );
  });

  testWidgets('one-by-one reveal matches mockup 32', (tester) async {
    // The mockup's state: pull 4 of 10, Sigurd (Hero), new, pass not owned.
    final pulls = SummonPull.of([
      pull('hoplite'),
      pull('medjay'),
      pull('priestess'),
      pull('sigurd'),
      for (var i = 0; i < 6; i++) pull('hoplite'),
    ], {});
    await check(
      tester,
      bare(
        SummonReveal(
          pulls: pulls,
          content: content,
          t: t,
          initialIndex: 3,
          onFinished: () {},
        ),
      ),
      '32-summon-reveal.png',
      'summon_32',
      const [
        Region('counter plaque', 840, 60, 240, 48),
        Region('card frame left edge', 660, 160, 40, 720),
        Region('card frame right edge', 1220, 180, 40, 700),
        Region('card frame bottom', 660, 852, 600, 40),
        Region('sigurd sprite', 704, 152, 512, 480, artDiff),
        Region('stars', 860, 648, 200, 40),
        Region('name plate', 700, 704, 520, 148),
        Region('new badge', 1148, 124, 104, 48),
        Region('tap for next', 840, 936, 240, 40),
        Region('skip pass button', 1580, 40, 300, 92),
      ],
    );
  });

  testWidgets('x100 results match mockup 33', (tester) async {
    // The mockup's 100 pulls (screens/src/build_results100.py, in its
    // sorted order): Zeus, Heracles and Setne new, a shiny Shieldmaiden,
    // the rest fed to Ascension or released.
    final res = <SummonResult>[
      pull('zeus'),
      pull('heracles'),
      pull('setne'),
      pull('shieldmaiden', shiny: true),
      pull('sphinx', action: 'fed'),
      for (final (id, n) in const [
        ('enkidu', 2),
        ('odysseus', 4),
        ('setne', 2),
        ('sigurd', 4),
      ])
        for (var i = 0; i < n; i++) pull(id, action: 'fed'),
      for (final id in const [
        'enkidu',
        'enkidu',
        'odysseus',
        'odysseus',
        'setne',
        'sigurd',
      ])
        pull(id, action: 'released'),
      for (final (id, n) in const [
        ('hoplite', 8),
        ('medjay', 2),
        ('priestess', 8),
        ('shieldmaiden', 6),
      ])
        for (var i = 0; i < n; i++) pull(id, action: 'fed'),
      for (final (id, n) in const [
        ('hoplite', 12),
        ('medjay', 17),
        ('priestess', 11),
        ('shieldmaiden', 13),
      ])
        for (var i = 0; i < n; i++) pull(id, action: 'released'),
    ];
    expect(res, hasLength(100));
    final pulls = SummonPull.of(res, {
      'shieldmaiden',
      'sphinx',
      'enkidu',
      'odysseus',
      'sigurd',
      'hoplite',
      'medjay',
      'priestess',
    });
    final regions = <Region>[
      const Region('ribbon left cap', 700, 32, 60, 68),
      const Region('ribbon right cap', 1160, 32, 60, 68),
      // The x100 tiles are the roster card size since owner Q61 (round 2,
      // 2026-12-15), in taller rows: r2_portrait_tiles_test checks them.
      const Region('summary left cap', 460, 868, 60, 68),
      const Region('summary right cap', 1400, 868, 60, 68),
      // 'done button': the Q70 standard button size (owner
      // 2026-12-15), not the mockup's, so it is not compared.
      const Region('scrollbar', 1880, 120, 20, 736),
    ];
    await check(
      tester,
      bare(
        SummonResultsView(
          pulls: pulls,
          t: t,
          againCost: content.gacha.price.offeringsPerSummon * 100,
          onAgain: () {},
          onDone: () {},
        ),
      ),
      '33-summon-results-x100.png',
      'summon_33',
      regions,
    );
  });
}

/// A Summoner level with x100 open and the Altar still locked (mockup 03).
int g3Level(Content content) => Unlocks(content).levelFor('summon_x100')!;

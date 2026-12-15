// The ultimate moment (owner, handoff-check Q63): every ultimate pauses the
// battle, dims all but the caster, then the Living Frieze shows (mockup 09);
// a newer ultimate flings the old banner so banners never stack; the name
// and caption sit exactly centred in the banner's text band, at both stage
// sizes and with the small-text step. Runner rules (pause length, sim
// unchanged, dim and step) are in battle_view_test.dart.
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/battle/battle_game.dart';
import 'package:pantheon_legends/battle/battle_runner.dart';
import 'package:pantheon_legends/core/boot.dart';
import 'package:pantheon_legends/ui/kit.dart';
import 'package:pantheon_legends/ui/ult_overlay.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart' show SquadBuilder, UnitBuild;
import 'package:pl_sim/pl_sim.dart';

import 'goldens/golden_kit.dart' show loadGoldenFonts;

Future<void> _settle(WidgetTester tester) async {
  for (var round = 0; round < 2; round++) {
    await tester.runAsync(() async {
      for (final e in find.byType(Image).evaluate()) {
        await precacheImage((e.widget as Image).image, e);
      }
      await Future<void>.delayed(const Duration(milliseconds: 200));
    });
    await tester.pump(const Duration(milliseconds: 100));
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

  BattleRunner runner() => BattleRunner(
    content: content,
    squad: SquadBuilder(content).build({
      Slot.fl: const UnitBuild('zeus', level: 32),
      Slot.fr: const UnitBuild('hoplite', level: 30),
    }),
    stage: StageSpec.story(content, 1, 3),
    seed: U64(3, 93),
    auto: false,
  );

  UltShow showOf(String unitId) {
    final def = content.unitById[unitId]!;
    return UltShow(
      casterId: 'p0',
      unitId: unitId,
      tier: def.tier,
      pantheon: def.pantheon,
      skillNameKey: def.skills.ultimate.nameKey,
      manual: true,
      chainLink: 1,
    )..ageMs = ShowTiming.showMs / 2;
  }

  Future<GlobalKey> pumpTall(
    WidgetTester tester,
    BattleRunner r,
    Size px,
    double dpr,
  ) async {
    tester.view.physicalSize = px;
    tester.view.devicePixelRatio = dpr;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final key = GlobalKey();
    await tester.pumpWidget(
      RepaintBoundary(
        key: key,
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          home: Scaffold(
            backgroundColor: const Color(0xFF3A2E5A),
            body: UiStage.tall(
              gridBuilder: (context, g) => UltOverlay(
                runner: r,
                game: BattleGame(background: 'bg_othrys_a'),
                t: t,
                width: g.width,
                uiScale: g.scale,
              ),
            ),
          ),
        ),
      ),
    );
    await _settle(tester);
    return key;
  }

  const sizes = {
    '20x9': (Size(2400, 1080), 2.625),
    '16x9': (Size(1920, 1080), 2.0),
  };

  for (final MapEntry(key: label, value: (px, dpr)) in sizes.entries) {
    // Zeus (mockup 09), long captions, and one unit of each other
    // pantheon: each frieze art has its own band.
    for (final id in [
      'zeus',
      'heracles',
      'kronos',
      'odysseus',
      'medjay',
      'shieldmaiden',
      'priestess',
    ]) {
      testWidgets('banner name and caption are centred in the text band '
          '($id, $label)', (tester) async {
        final r = runner()..shows.add(showOf(id));
        final key = await pumpTall(tester, r, px, dpr);
        expect(tester.takeException(), isNull);
        final grid = UiGrid.of(
          tester.element(find.byKey(const ValueKey('frieze-0'))),
        );
        final u = grid.scale;
        if (label == '20x9') expect(grid.smallTextStep, isTrue);
        final band = tester.getRect(find.byKey(const ValueKey('frieze-band')));
        final name = tester.getRect(find.byKey(const ValueKey('frieze-name')));
        final cap = tester.getRect(
          find.byKey(const ValueKey('frieze-caption')),
        );
        // The band is this pantheon's open field (k = 1 on the tall stage
        // of a 1080-px-tall phone); the art keeps its own height.
        final art = UltOverlay.friezeFor(content.unitById[id]!.pantheon);
        expect(band.width / u, closeTo(art.band.width, 0.01));
        expect(band.height / u, closeTo(art.band.height, 0.01));
        expect(
          tester.getRect(find.byKey(const ValueKey('frieze-0'))).height / u,
          closeTo(art.height, 0.01),
        );
        for (final line in [name, cap]) {
          expect(
            line.width,
            lessThanOrEqualTo(band.width - 2 * UltOverlay.bandPadX * u + 0.01),
          );
          expect(
            (line.center.dx - band.center.dx).abs() / u,
            lessThanOrEqualTo(1),
            reason: 'horizontally centred',
          );
        }
        // Equal padding above the name and below the caption.
        final above = name.top - band.top;
        final below = band.bottom - cap.bottom;
        expect(above, greaterThanOrEqualTo(-0.01));
        expect(below, greaterThanOrEqualTo(-0.01));
        expect((above - below).abs() / u, lessThanOrEqualTo(1));
        // The caption takes the small-text step on 20:9 (10 → 13).
        final capText = tester.widget<Text>(
          find.descendant(
            of: find.byKey(const ValueKey('frieze-caption')),
            matching: find.byType(Text),
          ),
        );
        expect(capText.style!.fontSize, label == '20x9' ? 13 : 10);
        if (id == 'zeus' || id == 'medjay') {
          // The drawn lettering too: render at 1 px per unit (the frieze at
          // 1 px per art pixel, k = 1) and take every band pixel that
          // differs from the frieze art as ink.
          final img = await _render(
            tester,
            key,
            dpr,
            label != '20x9'
                ? null
                : id == 'zeus'
                ? 'ult_09_r2_render'
                : 'ult_egyptian_r2_render',
          );
          final frieze =
              tester.getRect(find.byKey(const ValueKey('frieze-0'))).topLeft /
              u;
          final ink = await _inkBounds(tester, img, art, frieze);
          final b = art.band.shift(frieze);
          expect((ink.center.dx - b.center.dx).abs(), lessThanOrEqualTo(1));
          // The name's drop shadow hangs 3 units under it and the
          // caption's 1 (mockup 09), so the ink sits at most that half
          // lower than the centred line boxes.
          expect(ink.center.dy - b.center.dy, inInclusiveRange(-1, 2));
          expect(ink.top, greaterThanOrEqualTo(b.top));
          expect(ink.bottom, lessThanOrEqualTo(b.bottom));
          expect(ink.left, greaterThanOrEqualTo(b.left + 2));
          expect(ink.right, lessThanOrEqualTo(b.right - 2));
        }
      });
    }
  }

  testWidgets('phone check (Galaxy A73): Medjay Archer\'s Volley caption '
      'is painted inside the Egyptian band, centred, shrunk only to fit', (
    tester,
  ) async {
    final r = runner()..shows.add(showOf('medjay'));
    await pumpTall(tester, r, const Size(2400, 1080), 2.625);
    expect(tester.takeException(), isNull);
    final u = UiGrid.of(tester.element(find.byKey(const ValueKey('frieze-0'))))
        .scale;
    final band = tester.getRect(find.byKey(const ValueKey('frieze-band')));
    final para = find.descendant(
      of: find.byKey(const ValueKey('frieze-caption')),
      matching: find.byType(RichText),
    );
    final text = (tester.widget<RichText>(para).text).toPlainText();
    expect(text, 'MEDJAY ARCHER · MORTAL · A RANDOM ENEMY');
    // Painted extent: the paragraph's box through every transform (the
    // fit-to-band scale included).
    final p = tester.renderObject<RenderParagraph>(para);
    final painted = MatrixUtils.transformRect(
      p.getTransformTo(null),
      Offset.zero & p.size,
    );
    expect(band.inflate(0.01).contains(painted.topLeft), isTrue);
    expect(band.inflate(0.01).contains(painted.bottomRight), isTrue);
    // Inside the scarab ornament (art column 373) and above the bottom
    // border (row 79).
    final frieze = tester.getRect(find.byKey(const ValueKey('frieze-0')));
    expect((painted.right - frieze.left) / u, lessThanOrEqualTo(373));
    expect((painted.bottom - frieze.top) / u, lessThanOrEqualTo(79));
    // At the stepped 13 it is wider than the Egyptian band (263 less the
    // 4-unit margin each side), so it shrinks, and only just enough to fit.
    final natural = p.getMaxIntrinsicWidth(double.infinity) + 0.5;
    expect(natural, greaterThan(band.width / u));
    expect(painted.width, closeTo(band.width - 2 * UltOverlay.bandPadX * u, u));
    expect(painted.left - band.left, greaterThanOrEqualTo(4 * u - 0.01));
    expect(band.right - painted.right, greaterThanOrEqualTo(4 * u - 0.01));
    expect(
      ((painted.center.dx - band.center.dx) / u).abs(),
      lessThanOrEqualTo(1),
    );
    final name = tester.getRect(find.byKey(const ValueKey('frieze-name')));
    final cap = tester.getRect(find.byKey(const ValueKey('frieze-caption')));
    expect(
      ((name.top - band.top) - (band.bottom - cap.bottom)).abs() / u,
      lessThanOrEqualTo(1),
    );
  });

  test('Flutter adds letter spacing after the last glyph too (the band '
      'line puts the same space before the first)', () {
    double w(double ls) {
      final p = TextPainter(
        text: TextSpan(
          text: 'AEGIS STORM',
          style: TextStyle(
            fontFamily: 'PixelifySans',
            fontSize: 22,
            letterSpacing: ls,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      return p.width;
    }

    expect(w(1) - w(0), closeTo('AEGIS STORM'.length * 1.0, 0.01));
  });

  testWidgets('no banner while the pause holds; it shows when the skill '
      'fires', (tester) async {
    final s = showOf('zeus')
      ..ageMs = 0
      ..freezeMs = ShowTiming.ultPauseMs
      ..freezeAgeMs = 100;
    final r = runner()..shows.add(s);
    await pumpTall(tester, r, sizes['16x9']!.$1, 2);
    expect(find.byKey(const ValueKey('frieze-0')), findsNothing);
    s.freezeAgeMs = s.freezeMs;
    await tester.pumpWidget(Container());
    await pumpTall(tester, r, sizes['16x9']!.$1, 2);
    expect(find.byKey(const ValueKey('frieze-0')), findsOneWidget);
  });

  testWidgets('a second ultimate flings the first banner off screen; only '
      'one banner after the fling', (tester) async {
    final old = showOf('zeus');
    final r = runner()..shows.add(old);
    await pumpTall(tester, r, sizes['20x9']!.$1, 2.625);
    final at = tester.getRect(find.byKey(const ValueKey('frieze-0')));
    // The new ultimate (past its pause) and the old banner on its way out.
    old.flungMs = ShowTiming.flingMs / 2;
    final next = showOf('heracles')..ageMs = ShowTiming.slideMs;
    r.shows.add(next);
    final key = await pumpTall(tester, r, sizes['20x9']!.$1, 2.625);
    final out = find.byKey(const ValueKey('frieze-flung-0'));
    expect(out, findsOneWidget);
    expect(find.byKey(const ValueKey('frieze-0')), findsOneWidget);
    final mid = tester.getTopLeft(out);
    expect(mid.dx, greaterThan(at.left));
    expect(mid.dy, lessThan(at.top));
    await _render(tester, key, 2.625, 'ult_fling_r2_render');
    // The fling ends after 0.2 s of battle time; the runner drops it.
    r.update(ShowTiming.flingMs / 1000);
    await pumpTall(tester, r, sizes['20x9']!.$1, 2.625);
    expect(out, findsNothing);
    expect(r.shows, [next]);
    expect(find.byKey(const ValueKey('frieze-0')), findsOneWidget);
    final banners = find.byWidgetPredicate(
      (w) =>
          w.key is ValueKey<String> &&
          ((w.key! as ValueKey<String>).value.startsWith('frieze-0') ||
              (w.key! as ValueKey<String>).value.startsWith('frieze-flung')),
    );
    expect(banners, findsOneWidget);
  });
}

/// Renders [key] at 1 px per UI unit (pixel ratio dpr / 2 on these
/// 1080-px-tall screens) and, when [name] is set, writes it to
/// test/goldens/out.
Future<(Uint8List, int)> _render(
  WidgetTester tester,
  GlobalKey key,
  double dpr,
  String? name,
) async {
  final boundary =
      key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  final shot = (await tester.runAsync(
    () => boundary.toImage(pixelRatio: dpr / 2),
  ))!;
  if (name != null) {
    final png = (await tester.runAsync(
      () => shot.toByteData(format: ui.ImageByteFormat.png),
    ))!;
    final out = Directory('test/goldens/out')..createSync(recursive: true);
    File('${out.path}/$name.png').writeAsBytesSync(png.buffer.asUint8List());
  }
  final raw = (await tester.runAsync(
    () => shot.toByteData(format: ui.ImageByteFormat.rawRgba),
  ))!;
  return (raw.buffer.asUint8List(), shot.width);
}

/// Bounds of the banner's lettering: the pixels inside [art]'s band that
/// differ from the frieze art drawn at [origin] (1 px per art pixel).
Future<Rect> _inkBounds(
  WidgetTester tester,
  (Uint8List, int) img,
  FriezeArt art,
  Offset origin,
) async {
  final (px, w) = img;
  final ref = (await tester.runAsync(() async {
    final codec = await ui.instantiateImageCodec(
      File(art.path).readAsBytesSync(),
    );
    final frame = await codec.getNextFrame();
    final data = await frame.image.toByteData(
      format: ui.ImageByteFormat.rawRgba,
    );
    return (data!.buffer.asUint8List(), frame.image.width);
  }))!;
  final (apx, aw) = ref;
  final ox = origin.dx.round(), oy = origin.dy.round();
  final r = art.band;
  var l = double.infinity, t = double.infinity, rr = -1.0, b = -1.0;
  for (var y = r.top.toInt(); y < r.bottom.toInt(); y++) {
    for (var x = r.left.toInt(); x < r.right.toInt(); x++) {
      final i = ((y + oy) * w + x + ox) * 4;
      final j = (y * aw + x) * 4;
      final d =
          (px[i] - apx[j]).abs() +
          (px[i + 1] - apx[j + 1]).abs() +
          (px[i + 2] - apx[j + 2]).abs();
      if (d < 40) continue;
      l = math.min(l, x + origin.dx);
      t = math.min(t, y + origin.dy);
      rr = math.max(rr, x + 1 + origin.dx);
      b = math.max(b, y + 1 + origin.dy);
    }
  }
  return Rect.fromLTRB(l, t, rr, b);
}

// Round 3 (owner, handoff-check Q71 and Q70): the Newcomer's Offer.
// * The God portrait shows at its final size from the first frame: the
//   modal's own 0.9 → 1.0 open scale is the only change while it opens
//   (it used to open at two-thirds size on a 20:9 phone and then jump).
// * Every tile with a name in strings has it under the tile, centred.
// * The short second row of tiles is centred under the first.
// * The Buy button is the Q70 standard size.
// Checked on the owner's phone (2400 × 1080, dpr 2.625) and on 16:9
// (1920 × 1080, dpr 2), in the popup (mockup 08) and the Shop's panel (35).
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/app.dart';
import 'package:pantheon_legends/core/boot.dart';
import 'package:pantheon_legends/preview/shop_preview.dart';
import 'package:pantheon_legends/save/player_save.dart';
import 'package:pantheon_legends/state/game.dart';
import 'package:pantheon_legends/ui/kit.dart';
import 'package:pantheon_legends/ui/pixel_image.dart';
import 'package:pantheon_legends/ui/shop_offer_modal.dart';
import 'package:pantheon_legends/ui/shop_screen.dart';
import 'package:pantheon_legends/ui/store_kit.dart';
import 'package:pl_content/pl_content.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'goldens/golden_kit.dart' show loadGoldenFonts;

void main() {
  late Content content;
  late Strings t;

  setUpAll(() async {
    content = await Content.load((f) => File('assets/data/$f').readAsString());
    t = await Strings.load();
    await loadGoldenFonts();
  });
  setUp(() => SharedPreferences.setMockInitialValues({}));

  GameModel newGame() => GameModel(
    content: content,
    store: MemorySaveStore(),
    save: PlayerSave()..tutorial = TutorialStep.done,
    random: math.Random(1),
  );

  Finder key(String k) => find.byKey(ValueKey(k));

  Future<void> pump(
    WidgetTester tester,
    Widget home,
    Size px,
    double dpr,
  ) async {
    tester.view.physicalSize = px;
    tester.view.devicePixelRatio = dpr;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      RepaintBoundary(
        key: const ValueKey('shot'),
        child: ProviderScope(
          overrides: [
            gameProvider.overrideWithValue(newGame()),
            stringsProvider.overrideWithValue(t),
          ],
          child: PantheonLegendsApp(home: home),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));
  }

  Future<void> loadArt(WidgetTester tester) async {
    for (var round = 0; round < 2; round++) {
      await tester.runAsync(() async {
        for (final e in find.byType(Image).evaluate()) {
          await precacheImage((e.widget as Image).image, e);
        }
        await Future<void>.delayed(const Duration(milliseconds: 100));
      });
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  Future<void> writeRender(WidgetTester tester, String name, double dpr) async {
    final ro = tester.renderObject(key('shot')) as RenderRepaintBoundary;
    final shot = (await tester.runAsync(() => ro.toImage(pixelRatio: dpr)))!;
    final png = (await tester.runAsync(
      () => shot.toByteData(format: ui.ImageByteFormat.png),
    ))!;
    final out = Directory('test/goldens/out')..createSync(recursive: true);
    File('${out.path}/${name}_r3_render.png')
        .writeAsBytesSync(png.buffer.asUint8List());
  }

  final offer = () => ShopPreview(content).newcomer!;
  List<Grant> tileGrants() =>
      offer().grants.where((g) => g.item != 'unit_choice').toList();

  /// Names, centring and the second row, for the popup or the Shop panel.
  void checkTiles(WidgetTester tester) {
    final grants = tileGrants();
    expect(grants, hasLength(5));
    Rect tile(Grant g) => tester.getRect(key('shop.newcomer.tile.${g.item}'));
    final rects = [for (final g in grants) tile(g)];
    // Rows: 3 then 2, the second centred under the first.
    final row1 = rects.sublist(0, 3), row2 = rects.sublist(3);
    for (final r in row1) {
      expect(r.top, closeTo(row1.first.top, 0.01));
    }
    expect(row2[0].top, closeTo(row2[1].top, 0.01));
    expect(row2[0].top, greaterThan(row1.first.bottom));
    final mid1 = (row1.first.center.dx + row1.last.center.dx) / 2;
    final mid2 = (row2.first.center.dx + row2.last.center.dx) / 2;
    expect(mid2, closeTo(mid1, 0.01), reason: 'second row not centred');
    expect(mid2, closeTo(row1[1].center.dx, 0.01));
    // Same pitch in both rows.
    expect(
      row2[1].left - row2[0].left,
      closeTo(row1[1].left - row1[0].left, 0.01),
    );

    // Each tile's name (where strings has one) under it, centred on it.
    for (final (i, g) in grants.indexed) {
      final name = newcomerTileName(t, g, rewardLook(g));
      final names = find.descendant(
        of: key('shop.newcomer.tile.${g.item}'),
        matching: find.byType(PixText),
      );
      if (name == null) {
        expect(names, findsNothing, reason: '${g.item} has no name string');
        continue;
      }
      final label = find.descendant(
        of: key('shop.newcomer.tile.${g.item}'),
        matching: find.byWidgetPredicate((w) => w is PixText && w.text == name),
      );
      expect(label, findsOneWidget, reason: '${g.item}: "$name"');
      final r = tester.getRect(label);
      expect(r.top, greaterThanOrEqualTo(rects[i].bottom - 0.01));
      expect(r.center.dx, closeTo(rects[i].center.dx, 0.6));
    }
    // XP Scrolls, Gold and Ore have item names in strings.json.
    for (final k in ['item.xp_scroll', 'item.gold', 'item.ore']) {
      expect(find.text(t(k)), findsWidgets, reason: k);
    }
  }

  for (final (label, px, dpr) in const [
    ('2400', Size(2400, 1080), 2.625), // Galaxy A73
    ('1920', Size(1920, 1080), 2.0), // 16:9
  ]) {
    group('popup at $label px', () {
      Widget opener() => Builder(
        builder: (context) => Center(
          child: GestureDetector(
            key: const ValueKey('open'),
            behavior: HitTestBehavior.opaque,
            onTap: () => openNewcomerOffer(context),
            child: const SizedBox(width: 100, height: 100),
          ),
        ),
      );

      /// Opens the popup with every image already decoded (as on a second
      /// open on the phone), and returns after the first frame.
      Future<void> openFirstFrame(WidgetTester tester) async {
        await pump(tester, opener(), px, dpr);
        final ctx = tester.element(key('open'));
        final p = ShopPreview(content);
        await tester.runAsync(() async {
          for (final id in p.fanGods) {
            await precacheImage(AssetImage(Kit.built('tile_${id}_72')), ctx);
          }
        });
        await tester.tap(key('open'));
        await tester.pump();
      }

      testWidgets('the God portrait is its final size from the first frame', (
        tester,
      ) async {
        await openFirstFrame(tester);
        final god = find.descendant(
          of: key('shop.newcomer.god'),
          matching: find.byWidgetPredicate((w) => w is RawImage),
        );
        expect(god, findsOneWidget, reason: 'portrait drawn on frame 1');
        RenderImage ro() => tester.renderObject<RenderImage>(god);
        final card = key('offer.card');

        // Frame 1: the modal is still scaling in (0.9).
        final w0 = tester.getRect(card).width;
        final drawn0 = _drawnWidth(ro());
        final box0 = ro().size;
        await tester.pump(const Duration(milliseconds: 300));
        await tester.pump();
        final w1 = tester.getRect(card).width;
        expect(w0 / w1, closeTo(0.9, 0.001), reason: 'frame 1 is mid-open');
        final drawn1 = _drawnWidth(ro());
        // The same size in the card's own units on the first frame as once
        // settled: only the card's scale moves it.
        expect(ro().size, box0);
        expect(drawn0, closeTo(drawn1, 1e-6));
        if (label == '2400') {
          // A ×2.5 stage: the art snaps to ×3, on frame 1 too (it used to
          // snap to ×2 while the 0.9 scale ran).
          expect(ro(), isA<RenderPixelImage>());
          final grid = UiGrid.of(tester.element(card));
          expect(drawn1 * grid.physicalScale, closeTo(72 * 3, 1e-6));
        }
        await tester.pumpWidget(const SizedBox());
        await tester.pump(const Duration(seconds: 2));
      });

      testWidgets('tile names, centred second row, standard Buy', (
        tester,
      ) async {
        await pump(tester, opener(), px, dpr);
        await tester.tap(key('open'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
        await tester.pump();
        await loadArt(tester);
        expect(tester.takeException(), isNull);
        checkTiles(tester);
        final card = tester.getRect(key('offer.card'));
        // Tiles and their names stay inside the card, clear of Buy.
        final buy = key('offer.price.${offer().id}');
        final b = tester.getRect(buy);
        final grid = UiGrid.of(tester.element(buy));
        final std = KitButton.stdSize(grid);
        expect(b.width, closeTo(std.width * grid.scale, 0.01));
        expect(b.height, closeTo(std.height * grid.scale, 0.01));
        // On the card's centre line.
        expect(b.center.dx, closeTo(card.center.dx, grid.scale));
        for (final e
            in find.byWidgetPredicate((w) => w is PixText).evaluate()) {
          final r = tester.getRect(find.byWidget(e.widget).first);
          if (r.top > card.top + 80 * grid.scale && r.bottom < b.top) {
            expect(card.contains(r.center), isTrue);
          }
        }
        if (label == '2400') await writeRender(tester, 'shop_offer_08', dpr);
        await tester.pumpWidget(const SizedBox());
        await tester.pump(const Duration(seconds: 2));
      });
    });

    testWidgets('Shop Newcomer panel at $label px: names and centred row', (
      tester,
    ) async {
      await pump(tester, const ShopScreen(), px, dpr);
      await tester.pump(const Duration(milliseconds: 300));
      await loadArt(tester);
      expect(tester.takeException(), isNull);
      checkTiles(tester);
      final buy = key('shop.price.${offer().id}');
      final grid = UiGrid.of(tester.element(buy));
      final std = KitButton.stdSize(grid);
      final b = tester.getRect(buy);
      expect(b.width, closeTo(std.width * grid.scale, 0.01));
      expect(b.height, closeTo(std.height * grid.scale, 0.01));
      final feat = tester.getRect(key('shop.featured'));
      expect(feat.contains(b.topLeft) && feat.contains(b.bottomRight), isTrue);
      for (final g in tileGrants()) {
        expect(
          tester
              .getRect(key('shop.newcomer.tile.${g.item}'))
              .overlaps(b.deflate(0.5)),
          isFalse,
        );
      }
      if (label == '2400') await writeRender(tester, 'shop_35', dpr);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 2));
    });
  }

  testWidgets('the art transform skips only filtered scales above the marker', (
    tester,
  ) async {
    Widget scaled(Widget child) => Transform.scale(
      scale: 0.5,
      filterQuality: FilterQuality.none,
      child: child,
    );
    const probe = SizedBox(key: ValueKey('probe'), width: 10, height: 10);
    double artScale() =>
        pixelArtTransform(tester.renderObject(key('probe'))).storage[0];
    double paintScale() =>
        tester.renderObject(key('probe')).getTransformTo(null).storage[0];
    // No marker: the plain paint transform.
    await tester.pumpWidget(Center(child: scaled(probe)));
    expect(paintScale(), closeTo(0.5, 1e-9));
    expect(artScale(), closeTo(0.5, 1e-9));
    // Above the marker (the modal's open scale): left out.
    await tester.pumpWidget(
      Center(child: scaled(const PixelSettledScale(child: probe))),
    );
    expect(paintScale(), closeTo(0.5, 1e-9));
    expect(artScale(), closeTo(1.0, 1e-9));
    // Below the marker (a screen's own ×0.5): still counts.
    await tester.pumpWidget(
      Center(child: PixelSettledScale(child: scaled(probe))),
    );
    expect(artScale(), closeTo(0.5, 1e-9));
    // An unfiltered scale above the marker paints scaled, so it counts.
    await tester.pumpWidget(
      Center(
        child: Transform.scale(
          scale: 0.5,
          child: const PixelSettledScale(child: probe),
        ),
      ),
    );
    expect(artScale(), closeTo(0.5, 1e-9));
  });
}

/// The width a kit image is drawn at, in its own local units: the snapped
/// picture's destination for a [RenderPixelImage] (when it snaps), else its
/// box.
double _drawnWidth(RenderImage ro) {
  double? w;
  final canvas = _DstCanvas((r) => w = r.width);
  final ctx = _Ctx(canvas, ro.paintBounds);
  ro.paint(ctx, Offset.zero);
  return w ?? ro.size.width;
}

class _Ctx extends PaintingContext {
  _Ctx(this._canvas, Rect bounds) : super(ContainerLayer(), bounds);
  final Canvas _canvas;
  @override
  Canvas get canvas => _canvas;
}

/// A canvas that reports the destination of each drawImageRect.
class _DstCanvas implements Canvas {
  _DstCanvas(this.onDst);
  final void Function(Rect) onDst;

  @override
  void drawImageRect(ui.Image image, Rect src, Rect dst, Paint paint) =>
      onDst(dst);

  @override
  void drawImageNine(ui.Image image, Rect center, Rect dst, Paint paint) =>
      onDst(dst);

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

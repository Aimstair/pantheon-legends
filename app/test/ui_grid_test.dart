// The Q59 UI scale model (handoff-check Q59, ui-spec §2.1) and whole-number
// pixel art at a non-integer stage scale (CLAUDE.md rule 8).
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/ui/kit.dart';
import 'package:pantheon_legends/ui/pixel_image.dart';

/// A [w] × [h] image whose pixel (x, y) has colour [at].
Future<ui.Image> _image(int w, int h, Color Function(int x, int y) at) {
  final rec = ui.PictureRecorder();
  final c = Canvas(rec);
  for (var y = 0; y < h; y++) {
    for (var x = 0; x < w; x++) {
      c.drawRect(
        Rect.fromLTWH(x.toDouble(), y.toDouble(), 1, 1),
        Paint()..color = at(x, y),
      );
    }
  }
  return rec.endRecording().toImage(w, h);
}

const _a = Color(0xFFFF0000);
const _b = Color(0xFF0000FF);
const _c = Color(0xFF00FF00);

class _Shot {
  _Shot(this.w, this.h, this.px);
  final int w, h;
  final Uint8List px;
  int rgba(int x, int y) {
    final i = (y * w + x) * 4;
    return (px[i] << 24) | (px[i + 1] << 16) | (px[i + 2] << 8) | px[i + 3];
  }

  bool opaque(int x, int y) => px[(y * w + x) * 4 + 3] > 0;

  /// Bounding box of the opaque pixels.
  Rect bounds() {
    var l = w, t = h, r = -1, b = -1;
    for (var y = 0; y < h; y++) {
      for (var x = 0; x < w; x++) {
        if (!opaque(x, y)) continue;
        if (x < l) l = x;
        if (y < t) t = y;
        if (x > r) r = x;
        if (y > b) b = y;
      }
    }
    if (r < 0) return Rect.zero;
    return Rect.fromLTRB(l.toDouble(), t.toDouble(), r + 1.0, b + 1.0);
  }

  /// Lengths of the runs of equal colour along row [y] from [x0] to [x1].
  List<int> runs(int y, int x0, int x1) {
    final out = <int>[];
    var n = 0;
    int? last;
    for (var x = x0; x < x1; x++) {
      final v = rgba(x, y);
      if (v == last) {
        n++;
      } else {
        if (last != null) out.add(n);
        last = v;
        n = 1;
      }
    }
    if (last != null) out.add(n);
    return out;
  }
}

/// Puts [child] at grid (20, 20) on a [stage] of a phone [px] at density
/// [dpr], and returns the physical screen.
Future<_Shot> _shoot(
  WidgetTester tester,
  Size px,
  double dpr,
  Widget child,
) async {
  tester.view.physicalSize = px;
  tester.view.devicePixelRatio = dpr;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  final key = GlobalKey();
  await tester.pumpWidget(
    RepaintBoundary(
      key: key,
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: MediaQuery(
          data: MediaQueryData(size: px / dpr, devicePixelRatio: dpr),
          child: UiStage.grid(
            gridBuilder: (_, _) =>
                Stack(children: [Positioned(left: 20, top: 20, child: child)]),
          ),
        ),
      ),
    ),
  );
  final b = key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  final shot = (await tester.runAsync(() async {
    final img = await b.toImage(pixelRatio: dpr);
    final bd = await img.toByteData(format: ui.ImageByteFormat.rawRgba);
    return _Shot(img.width, img.height, bd!.buffer.asUint8List());
  }))!;
  return shot;
}

Widget _raw(
  ui.Image img,
  double w,
  double h, {
  EdgeInsets? slice,
  double dpr = 1,
}) => SizedBox(
  width: w,
  height: h,
  child: PixelRawImage.from(
    RawImage(
      image: img,
      width: w,
      height: h,
      fit: BoxFit.fill,
      filterQuality: FilterQuality.none,
      isAntiAlias: false,
    ),
    slice: slice,
    dpr: dpr,
  ),
);

void main() {
  group('UiGrid.fit (Q59 scale model)', () {
    test('20:9 2400 × 1080 at density 2.625: 960 × 432, ×2.5 physical', () {
      const dpr = 2.625;
      final g = UiGrid.fit(const Size(2400 / dpr, 1080 / dpr), dpr);
      expect(g.width, closeTo(960, 1e-9));
      expect(g.height, closeTo(432, 1e-9));
      expect(g.physicalScale, closeTo(2.5, 1e-9));
      expect(g.short, isTrue);
      expect(g.shortBy, closeTo(108, 1e-9));
      expect(g.fromBottom(508), closeTo(400, 1e-9));
      expect(g.middle(276), closeTo(222, 1e-9));
    });

    test('20:9 2400 × 1080 at density 3: the same grid', () {
      final g = UiGrid.fit(const Size(800, 360), 3);
      expect(g.width, closeTo(960, 1e-9));
      expect(g.height, closeTo(432, 1e-9));
      expect(g.physicalScale, closeTo(2.5, 1e-9));
    });

    test('16:9 1920 × 1080: 960 × 540 at ×2, unchanged', () {
      final g = UiGrid.fit(const Size(960, 540), 2);
      expect(g.width, 960);
      expect(g.height, closeTo(540, 1e-9));
      expect(g.physicalScale, closeTo(2, 1e-9));
      expect(g.short, isFalse);
      expect(g.shortBy, 0);
    });

    test('19.5:9 2340 × 1080: 960 wide, about 443 tall', () {
      final g = UiGrid.fit(const Size(2340 / 3, 1080 / 3), 3);
      expect(g.width, closeTo(960, 1e-9));
      expect(g.height, closeTo(443.08, 0.01));
    });

    test('4:3 tablet 2048 × 1536: 960 wide, 720 tall', () {
      final g = UiGrid.fit(const Size(1024, 768), 2);
      expect(g.width, 960);
      expect(g.height, closeTo(720, 1e-9));
      expect(g.short, isFalse);
    });
  });

  group('snapArtScale (nearest whole number, ties upward)', () {
    test('snaps', () {
      expect(snapArtScale(2), 2);
      expect(snapArtScale(2.5), 3);
      expect(snapArtScale(2.49), 2);
      expect(snapArtScale(1.25), 1);
      expect(snapArtScale(1.5), 2);
      expect(snapArtScale(3.2), 3);
      expect(snapArtScale(0.8), 0.8); // below ×1: left as is
    });
  });

  testWidgets('UiStage.grid gives builders the grid and UiGrid.of', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(2400, 1080);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    UiGrid? got, viaOf;
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(
          size: Size(2400 / 2.625, 1080 / 2.625),
          devicePixelRatio: 2.625,
        ),
        child: UiStage.grid(
          gridBuilder: (context, g) {
            got = g;
            return Builder(
              builder: (c) {
                viaOf = UiGrid.of(c);
                return const SizedBox.expand(key: ValueKey('fill'));
              },
            );
          },
        ),
      ),
    );
    expect(got!.width, closeTo(960, 1e-9));
    expect(got!.height, closeTo(432, 1e-9));
    expect(viaOf, got);
    // The grid fills the whole screen (no letterbox).
    final r = tester.getRect(find.byKey(const ValueKey('fill')));
    expect(r.width, closeTo(2400 / 2.625, 1e-6));
    expect(r.height, closeTo(1080 / 2.625, 1e-6));
  });

  testWidgets('legacy UiStage is unchanged: 540 tall at a whole scale', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(2400, 1080);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    double? width;
    UiGrid? g;
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(
          size: Size(2400 / 2.625, 1080 / 2.625),
          devicePixelRatio: 2.625,
        ),
        child: UiStage(
          builder: (c, w) {
            width = w;
            g = UiGrid.of(c);
            return const SizedBox.expand();
          },
        ),
      ),
    );
    expect(width, closeTo(1200, 1e-9));
    expect(g!.height, 540);
    expect(g!.physicalScale, closeTo(2, 1e-9));
  });

  group('pixel art at ×2.5 (20:9)', () {
    const phone = Size(2400, 1080);
    const dpr = 2.625;

    testWidgets('a 32 px icon in a 16-unit box is drawn at ×1 (32 px), '
        'never 40', (tester) async {
      final img = (await tester.runAsync(
        () => _image(32, 32, (x, y) => (x + y).isEven ? _a : _b),
      ))!;
      final s = await _shoot(tester, phone, dpr, _raw(img, 16, 16, dpr: dpr));
      final r = s.bounds();
      expect(r.width, 32);
      expect(r.height, 32);
      // Centred in its 40 px box at physical (50, 50).
      expect(r.left, 54);
      expect(r.top, 54);
      // Every art pixel is one physical pixel.
      final y = r.top.toInt() + 5;
      expect(s.runs(y, r.left.toInt(), r.right.toInt()).toSet(), {1});
    });

    testWidgets('a 64 px picture in a 64-unit box snaps up to ×3 (192 px)', (
      tester,
    ) async {
      final img = (await tester.runAsync(
        () => _image(64, 64, (x, y) => x.isEven ? _a : _b),
      ))!;
      final s = await _shoot(tester, phone, dpr, _raw(img, 64, 64, dpr: dpr));
      final r = s.bounds();
      expect(r.width, 192);
      expect(r.height, 192);
      // Centred on the 160 px box at (50, 50): 16 px past each side.
      expect(r.left, 34);
      final y = r.top.toInt() + 7;
      expect(s.runs(y, r.left.toInt(), r.right.toInt()).toSet(), {3});
    });

    testWidgets('a 9-slice frame keeps ×3 corners and fills its box exactly', (
      tester,
    ) async {
      // 12 × 12, insets 4: the top-left corner is red with a blue first
      // pixel, edges green, centre blue.
      final img = (await tester.runAsync(
        () => _image(12, 12, (x, y) {
          if (x == 0 && y == 0) return _b;
          if (x < 4 && y < 4) return _a;
          if (x >= 4 && x < 8 && y >= 4 && y < 8) return _b;
          return _c;
        }),
      ))!;
      final s = await _shoot(
        tester,
        phone,
        dpr,
        _raw(img, 40, 24, slice: const EdgeInsets.all(4), dpr: dpr),
      );
      final r = s.bounds();
      // The box: 40 × 24 units at ×2.5 = 100 × 60 px, from (50, 50).
      expect(r, const Rect.fromLTWH(50, 50, 100, 60));
      // Corner art at ×3: the blue pixel is 3 × 3, the red corner 12 × 12.
      expect(s.runs(50, 50, 62), [3, 9]);
      expect(s.runs(53, 50, 64), [12, 2]);
      expect(s.rgba(52, 52), s.rgba(50, 50));
      expect(s.rgba(53, 53) == s.rgba(50, 50), isFalse);
    });

    testWidgets('at ×2 (16:9) a frame draws exactly as the plain image', (
      tester,
    ) async {
      final img = (await tester.runAsync(
        () => _image(12, 12, (x, y) => (x + y).isEven ? _a : _c),
      ))!;
      final s = await _shoot(
        tester,
        const Size(1920, 1080),
        2,
        _raw(img, 12, 12, slice: const EdgeInsets.all(4), dpr: 2),
      );
      final r = s.bounds();
      expect(r, const Rect.fromLTWH(40, 40, 24, 24));
      expect(s.runs(41, 40, 64).toSet(), {2});
    });
  });

  testWidgets('Kit snaps a real 32 px icon in a 16-unit box at ×2.5', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(2400, 1080);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    const kit = Kit('assets/icons/ui_squad.png', width: 16, height: 16);
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(
          size: Size(2400 / 2.625, 1080 / 2.625),
          devicePixelRatio: 2.625,
        ),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: UiStage.grid(
            gridBuilder: (_, _) => const Stack(
              children: [Positioned(left: 20, top: 20, child: kit)],
            ),
          ),
        ),
      ),
    );
    await tester.runAsync(() async {
      for (final e in find.byType(Image).evaluate()) {
        await precacheImage((e.widget as Image).image, e);
      }
    });
    await tester.pump();
    final ro = tester.renderObject<RenderPixelImage>(
      find.byType(PixelRawImage),
    );
    expect(ro.image!.width, 32);
    expect(ro.slice, isNull); // an icon is a picture
    // The box asks for 40 / 32 = 1.25 physical px per art px → ×1.
    final k = ro.getTransformTo(null).storage[0] * 2.625;
    expect(k * 16 / 32, closeTo(1.25, 1e-9));
    expect(snapArtScale(k * 16 / 32), 1);
    expect(
      PixelLayout.picture(
        const Size(32, 32),
        const Offset(50, 50),
        const Offset(90, 90),
        1.25,
      ),
      const Rect.fromLTWH(54, 54, 32, 32),
    );
  });

  test(
    'kit pieces: sized built pieces are 9-slice frames, the rest pictures',
    () {
      expect(
        kitSliceFor(Kit.built('btn_gold_120x44'), 120, 44),
        const EdgeInsets.all(10),
      );
      expect(
        kitSliceFor(Kit.built('pnl_662x420'), 662, 420),
        const EdgeInsets.all(28),
      );
      expect(
        kitSliceFor(Kit.built('plq_66x20'), 66, 20),
        const EdgeInsets.all(4),
      );
      expect(
        kitSliceFor(Kit.built('row_400x40'), 400, 40),
        const EdgeInsets.all(3),
      );
      expect(kitSliceFor(Kit.built('nav_modes'), 60, 60), isNull);
      expect(kitSliceFor(Kit.built('tile_zeus_72'), 72, 72), isNull);
      expect(kitSliceFor('assets/icons/ui_squad.png', 32, 32), isNull);
    },
  );
}

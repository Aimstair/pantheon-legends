import 'package:flutter/widgets.dart';

import 'kit.dart';
import 'pixel_image.dart';

/// A kit frame bitmap ([baseWidth] × [baseHeight]) drawn in a [width] ×
/// [height] box for screens that reflow to the Q59 grid height (432–720).
/// At its own size it is the plain [Kit]. Otherwise it is 9-sliced
/// ([kitSliceFor]): on a fractional stage [Kit] slices it itself; on a
/// whole-number stage the corners and edges stay 1:1 and only the flat runs
/// stretch, so nothing is scaled unevenly (rule 8).
class SlicedPanel extends StatelessWidget {
  const SlicedPanel(
    this.path, {
    super.key,
    required this.baseWidth,
    required this.baseHeight,
    required this.width,
    required this.height,
  });

  final String path;
  final double baseWidth, baseHeight, width, height;

  @override
  Widget build(BuildContext context) {
    if ((width - baseWidth).abs() < 1e-6 &&
        (height - baseHeight).abs() < 1e-6) {
      return Kit(path, width: width, height: height);
    }
    final grid = UiGrid.maybeOf(context);
    final ps = grid?.physicalScale ?? 1;
    if ((ps - ps.roundToDouble()).abs() > 1e-6) {
      return Kit(path, width: width, height: height);
    }
    final e = kitSliceFor(path, baseWidth.round(), baseHeight.round())!;
    return Image.asset(
      path,
      width: width,
      height: height,
      centerSlice: Rect.fromLTRB(
        e.left,
        e.top,
        baseWidth - e.right,
        baseHeight - e.bottom,
      ),
      filterQuality: FilterQuality.none,
      isAntiAlias: false,
      gaplessPlayback: true,
      excludeFromSemantics: true,
    );
  }
}

/// The size, in UI units, to draw a picture [artPx] art pixels across so it
/// lands on a whole number of physical pixels per art pixel nearest to
/// [want] units (ties up, [snapArtScale]); with [atMost], the largest whole
/// scale that still fits in [want]. Callers place the picture at exactly
/// this size, so it never overhangs its box.
double artBox(UiGrid grid, int artPx, double want, {bool atMost = false}) {
  final ps = grid.physicalScale;
  final t = ps * want / artPx;
  var k = snapArtScale(t);
  if (atMost && k > t + 1e-6 && k >= 2) k -= 1;
  return artPx * k / ps;
}

/// A marble-gold panel bitmap drawn wider than it was built, for full
/// screens whose content stretches on wider phones (ui-spec §5.1 "Wider
/// phones: content stretches to the full width").
///
/// The panels are fixed bitmaps (planning/screens/src/make_ui.py `frame`):
/// rim, a 10-unit meander tile repeated from x 6 while a whole tile fits
/// before `width - 16`, plain fill after the last tile, then the stud and
/// rim in the last 8 columns. The wider panel is assembled from pieces of
/// the same bitmap at 1:1 — the left part up to the last meander tile, more
/// whole meander tiles, the plain column repeated, and the last 8 columns —
/// so it is exactly the panel the builder makes at that width, and nothing
/// is scaled (rule 8). At its own width it is the plain [Kit].
class WidePanel extends StatelessWidget {
  const WidePanel(
    this.path, {
    super.key,
    required this.baseWidth,
    required this.height,
    required this.width,
  });

  /// The bitmap (e.g. `Kit.built('pnl_662x420')`).
  final String path;

  /// The bitmap's own width and height in UI units.
  final double baseWidth;
  final double height;

  /// The width to draw, whole UI units, at least [baseWidth].
  final double width;

  static const _tile = 10;
  static const _start = 6;
  static const _end = 8;

  /// Whole meander tiles the builder fits in a panel [w] wide.
  static int tiles(int w) {
    final room = w - _start - 16;
    return room <= 0 ? 0 : (room + _tile - 1) ~/ _tile;
  }

  @override
  Widget build(BuildContext context) {
    final w0 = baseWidth.round();
    final w1 = width.round();
    if (w1 <= w0) {
      return Kit(path, width: baseWidth, height: height);
    }
    final n0 = tiles(w0);
    final meanderEnd = _start + _tile * n0;
    final extra = tiles(w1) - n0;
    final pieces = <Widget>[
      _piece(0, 0, meanderEnd),
      for (var j = 0; j < extra; j++)
        _piece(meanderEnd - _tile, meanderEnd + _tile * j, _tile),
      for (var x = meanderEnd + _tile * extra; x < w1 - _end; x++)
        _piece(w0 - 5, x, 1),
      _piece(w0 - _end, w1 - _end, _end),
    ];
    return SizedBox(
      width: w1.toDouble(),
      height: height,
      child: Stack(clipBehavior: Clip.hardEdge, children: pieces),
    );
  }

  /// Columns [src, src + len) of the bitmap drawn at x [dst].
  Widget _piece(int src, int dst, int len) => Positioned(
    left: dst.toDouble(),
    top: 0,
    width: len.toDouble(),
    height: height,
    child: ClipRect(
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          Positioned(
            left: -src.toDouble(),
            top: 0,
            width: baseWidth,
            height: height,
            child: Kit(path),
          ),
        ],
      ),
    ),
  );
}

/// Background art covering a [boxW] × [boxH] window at whole-number scale,
/// cropped, never stretched: drawn [artW] × [artH] at ([left], [top]) as on
/// the 960 grid while that covers the window, slid left as far as needed
/// when the window is wider, and drawn at the next whole multiple of
/// [unitW] × [unitH] (the art's size per device-pixel step on the ×2 grid)
/// once even that falls short. Use it inside a clip of the window's size.
Widget coverArt(
  String path, {
  required double boxW,
  required double boxH,
  required double left,
  required double top,
  double artW = 1200,
  double artH = 540,
  double unitW = 400,
  double unitH = 180,
  Key? key,
}) {
  var w = artW, h = artH, l = left, tp = top;
  while (w < boxW || h < boxH) {
    final k = (w / unitW).round() + 1;
    final nw = unitW * k, nh = unitH * k;
    // Keep the same point of the art at the window's corner.
    l = l * nw / w;
    tp = tp * nh / h;
    w = nw;
    h = nh;
  }
  l = l.clamp(boxW - w, 0).roundToDouble();
  tp = tp.clamp(boxH - h, 0).roundToDouble();
  return Positioned(
    key: key,
    left: l,
    top: tp,
    child: Kit(path, width: w, height: h),
  );
}

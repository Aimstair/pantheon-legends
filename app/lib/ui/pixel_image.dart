// Pixel-perfect drawing of kit art at any stage scale (CLAUDE.md rule 8;
// handoff-check Q59).
//
// The UI grid is 960 units wide on every phone of 16:9 or wider, so a unit is
// a non-integer number of physical pixels on most phones (2.5 on a 20:9
// 2400 × 1080 phone). Art drawn straight at that scale would get uneven
// pixels (2, 3, 2, 3 …). Instead every kit image is drawn at a whole number
// of physical pixels per art pixel:
//
// * pictures (icons, coins, portraits, medallions, tiles): the scale the box
//   asks for is snapped to the nearest whole number, ties upward (2.5 → 3,
//   1.25 → 1), and the art is centred in its box at that size; it may hang
//   past its box a little or leave a margin;
// * frames (the kit's 9-sliced `_<w>x<h>` pieces: panels, plaques, buttons,
//   rows): corners and edges are drawn at the snapped whole scale and the
//   edge and centre runs are tiled (or centre-cropped) to fill the box
//   exactly, so frames stay crisp at any box size.
//
// When the box already asks for a whole scale (×2 on a 16:9 1080p phone,
// the mockups' scale) the art is drawn exactly as before.
library;

import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// The whole-number art scale for a box that asks for [t] physical pixels
/// per art pixel: the nearest whole number, ties upward (Q59: the owner wants
/// bigger). Below 1 (a screen too small for 1:1) the scale is left as is.
double snapArtScale(double t) {
  if (t < 1) return t;
  return (t + 0.5 + 1e-9).floorToDouble();
}

/// 9-slice insets, in art pixels, of a kit piece, or null for a picture.
///
/// Only the built kit's box-sized pieces (`assets/ui/built/<name>_<w>x<h>`,
/// 9-sliced by `planning/screens/src/apply_kit.py` and the builders) are
/// frames. The insets follow apply_kit.py's `fit()`; pieces it doesn't name
/// get a generic inset of a quarter of their short side (2–12).
EdgeInsets? kitSliceFor(String path, int w, int h) {
  if (!path.contains('/ui/built/')) return null;
  final name = path.split('/').last.replaceAll('.png', '');
  if (!RegExp(r'_\d+x\d+').hasMatch(name)) return null;
  EdgeInsets all(double v) => EdgeInsets.all(v);
  EdgeInsets? e;
  if (RegExp(
    r'^(box|frow|qrow|mrow|crow|hcard|row|stat|pstat|hstage|mopen|tip|bonus|'
    r'day|plink|chc|set_row|pskill|srow)_',
  ).hasMatch(name)) {
    e = all(3); // apply_kit plate(): ink, bronze, highlight / shade
  } else if (RegExp(r'^(pnl|mod|side|hdr|det|fgt|unl|help|prof|inv|age|col)_')
      .hasMatch(name)) {
    e = all(math.min(w, h) >= 70 ? 28 : 14);
  } else if (RegExp(r'^plq_\d').hasMatch(name) || name.startsWith('plq_lv')) {
    e = h >= 36
        ? const EdgeInsets.fromLTRB(14, 8, 14, 8)
        : all(4); // navy tablet / slim navy
  } else if (name.startsWith('plq_summon')) {
    e = all(4);
  } else if (name.startsWith('btn_')) {
    e = all(10);
  } else if (name.startsWith('tablet_')) {
    e = const EdgeInsets.fromLTRB(14, 8, 14, 8);
  } else {
    e = all((math.min(w, h) ~/ 4).clamp(2, 12).toDouble());
  }
  // Leave at least one art pixel of run in each direction.
  double fitPair(double a, double b, int size, bool first) {
    if (a + b <= size - 1) return first ? a : b;
    final half = ((size - 1) / 2).floorToDouble();
    return math.max(0, half);
  }

  return EdgeInsets.fromLTRB(
    fitPair(e.left, e.right, w, true),
    fitPair(e.top, e.bottom, h, true),
    fitPair(e.left, e.right, w, false),
    fitPair(e.top, e.bottom, h, false),
  );
}

/// One run of a 9-slice along an axis: art [src, src + n) drawn from
/// physical [dst] onward at the art scale, clipped to [clip0, clip1).
typedef _Seg = ({int src, int n, double dst});

/// Where the art goes, in physical pixels. Exposed for tests.
@visibleForTesting
abstract final class PixelLayout {
  /// The physical rect a picture [img] (art px) takes in the box from
  /// [box0] to [box1] (physical px) whose fit asks for [t] physical px per
  /// art px; null when [t] is already whole or below 1 (draw as is).
  static Rect? picture(Size img, Offset box0, Offset box1, double t) {
    final s = snapArtScale(t);
    if (t < 1 || (s - t).abs() < 1e-6) return null;
    final w = img.width * s, h = img.height * s;
    final c = (box0 + box1) / 2;
    final l = (c.dx - w / 2 + 0.5).floorToDouble();
    final tp = (c.dy - h / 2 + 0.5).floorToDouble();
    return Rect.fromLTWH(l, tp, w, h);
  }

  /// The art scale of a 9-slice frame whose box asks for [t] physical px
  /// per art px, shrunk so the corners fit a [boxW] × [boxH] (physical) box.
  /// 0 when even ×1 corners don't fit.
  static double nineScale(
    double t,
    EdgeInsets slice,
    double boxW,
    double boxH,
  ) {
    var s = snapArtScale(t);
    if (s < 1) s = 1;
    final lr = slice.left + slice.right, tb = slice.top + slice.bottom;
    while (s > 1 && (lr * s > boxW + 1e-6 || tb * s > boxH + 1e-6)) {
      s -= 1;
    }
    if (lr * s > boxW + 1e-6 || tb * s > boxH + 1e-6) return 0;
    return s;
  }
}

/// The three parts of a 9-slice along one axis: lists of drawn segments and
/// the physical clip range each part fills.
List<(List<_Seg>, double, double)> _axis(
  int size,
  double a,
  double b,
  double d0,
  double d1,
  double s,
) {
  final ia = a.round(), ib = b.round();
  final c0 = d0 + ia * s, c1 = d1 - ib * s;
  final n = size - ia - ib;
  final mid = <_Seg>[];
  final len = c1 - c0;
  if (n > 0 && len > 0) {
    if (n * s >= len) {
      // One copy, centred and cropped at both ends.
      mid.add((src: ia, n: n, dst: c0 + ((len - n * s) / 2).floorToDouble()));
    } else {
      // Tile an even run (the kit's edges and centres repeat a 2 px strip).
      final p = n >= 2 ? n - n % 2 : n;
      for (var x = c0; x < c1; x += p * s) {
        mid.add((src: ia, n: p, dst: x));
      }
    }
  }
  return [
    ([(src: 0, n: ia, dst: d0)], d0, c0),
    (mid, c0, c1),
    ([(src: size - ib, n: ib, dst: c1)], c1, d1),
  ];
}

/// Marks a subtree whose kit art keeps its settled size while an ancestor
/// scale animates it (round 3, handoff-check Q71: the Newcomer's Offer God
/// portrait opened small and then grew).
///
/// A modal opens with `Transform.scale(0.9 → 1.0, filterQuality: none)`
/// (`ModalScale` in transitions.dart). With a filter quality the transform
/// is an image-filter layer: the card is painted at its settled scale and
/// the finished picture is then scaled. [RenderPixelImage] read the 0.9 from
/// its paint transform, so a portrait that asks for ×2.5 physical (snapped
/// to ×3) asked for ×2.25 during the open, snapped to ×2, and was scaled
/// down again by the layer: two-thirds of its size until the last frame,
/// when it jumped to full size. Under this marker, scale-only transforms
/// *above* it that paint through an image filter are left out of the art
/// scale, so each picture is drawn at its final whole scale and only the
/// card's own open animation scales it.
class PixelSettledScale extends SingleChildRenderObjectWidget {
  const PixelSettledScale({super.key, super.child});

  @override
  RenderObject createRenderObject(BuildContext context) =>
      RenderPixelSettledScale();
}

/// The render object of [PixelSettledScale]: a plain proxy box that
/// [RenderPixelImage] looks for among its ancestors.
class RenderPixelSettledScale extends RenderProxyBox {}

/// The paint transform [o] uses to pick its art scale: [o]'s transform to
/// the screen, except that under a [RenderPixelSettledScale] the scale-only
/// image-filter transforms above the marker are skipped (see
/// [PixelSettledScale]).
@visibleForTesting
Matrix4 pixelArtTransform(RenderObject o) {
  // The filtered scale-only transforms above the nearest marker, each with
  // the child it transforms, lowest first.
  final skip = <(RenderTransform, RenderObject)>[];
  var marked = false;
  RenderObject child = o;
  for (var p = o.parent; p != null; child = p, p = p.parent) {
    if (!marked) {
      marked = child is RenderPixelSettledScale;
      if (!marked) continue;
    }
    if (p is RenderTransform && p.filterQuality != null) {
      final t = Matrix4.identity();
      p.applyPaintTransform(child as RenderBox, t);
      final s = t.storage;
      // Scale and translation only: skip it (the layer scales the picture).
      if (s[1].abs() < 1e-9 && s[4].abs() < 1e-9) skip.add((p, child));
    }
  }
  if (skip.isEmpty) return o.getTransformTo(null);
  // Chain the segments between the skipped transforms; each skipped one
  // maps its child's space to its own as the identity.
  var m = Matrix4.identity();
  RenderObject from = o;
  for (final (r, c) in skip) {
    m = from.getTransformTo(c)..multiply(m);
    from = r;
  }
  return from.getTransformTo(null)..multiply(m);
}

/// A [RawImage] that draws pixel art at whole-number physical scales (see
/// the library comment). Built by `Kit` from the image it loads.
class PixelRawImage extends RawImage {
  PixelRawImage.from(RawImage raw, {super.key, this.slice, this.dpr = 1})
    : super(
        image: raw.image,
        debugImageLabel: raw.debugImageLabel,
        width: raw.width,
        height: raw.height,
        scale: raw.scale,
        color: raw.color,
        opacity: raw.opacity,
        colorBlendMode: raw.colorBlendMode,
        fit: raw.fit,
        alignment: raw.alignment,
        repeat: raw.repeat,
        centerSlice: raw.centerSlice,
        matchTextDirection: raw.matchTextDirection,
        invertColors: raw.invertColors,
        isAntiAlias: raw.isAntiAlias,
        filterQuality: raw.filterQuality,
      );

  /// 9-slice insets in art px; null draws a picture.
  final EdgeInsets? slice;

  /// Physical pixels per logical pixel.
  final double dpr;

  @override
  RenderImage createRenderObject(BuildContext context) => RenderPixelImage(
    image: image?.clone(),
    debugImageLabel: debugImageLabel,
    width: width,
    height: height,
    scale: scale,
    color: color,
    opacity: opacity,
    colorBlendMode: colorBlendMode,
    fit: fit,
    alignment: alignment,
    repeat: repeat,
    centerSlice: centerSlice,
    matchTextDirection: matchTextDirection,
    textDirection: matchTextDirection || alignment is! Alignment
        ? Directionality.of(context)
        : null,
    invertColors: invertColors,
    isAntiAlias: isAntiAlias,
    filterQuality: filterQuality,
    slice: slice,
    dpr: dpr,
  );

  @override
  void updateRenderObject(BuildContext context, RenderImage renderObject) {
    super.updateRenderObject(context, renderObject);
    (renderObject as RenderPixelImage)
      ..slice = slice
      ..dpr = dpr;
  }
}

/// The render object of [PixelRawImage].
class RenderPixelImage extends RenderImage {
  RenderPixelImage({
    super.image,
    super.debugImageLabel,
    super.width,
    super.height,
    super.scale,
    super.color,
    super.opacity,
    super.colorBlendMode,
    super.fit,
    super.alignment,
    super.repeat,
    super.centerSlice,
    super.matchTextDirection,
    super.textDirection,
    super.invertColors,
    super.isAntiAlias,
    super.filterQuality,
    EdgeInsets? slice,
    double dpr = 1,
  }) : _slice = slice, // ignore: prefer_initializing_formals
       _dpr = dpr; // ignore: prefer_initializing_formals

  EdgeInsets? _slice;
  EdgeInsets? get slice => _slice;
  set slice(EdgeInsets? v) {
    if (v == _slice) return;
    _slice = v;
    markNeedsPaint();
  }

  double _dpr;
  double get dpr => _dpr;
  set dpr(double v) {
    if (v == _dpr) return;
    _dpr = v;
    markNeedsPaint();
  }

  static final Paint _paint = Paint()
    ..filterQuality = FilterQuality.none
    ..isAntiAlias = false;

  @override
  void paint(PaintingContext context, Offset offset) {
    final img = image;
    if (img == null) return;
    if (!_paintPixels(context.canvas, offset, img)) {
      super.paint(context, offset);
    }
  }

  /// Draws [img] at a whole art scale; false to fall back to the plain draw.
  bool _paintPixels(Canvas canvas, Offset offset, ui.Image img) {
    if (opacity != null ||
        color != null ||
        centerSlice != null ||
        repeat != ImageRepeat.noRepeat ||
        invertColors ||
        size.isEmpty) {
      return false;
    }
    final m = pixelArtTransform(this).storage;
    // Scale and translation only (no rotation or skew).
    if (m[1].abs() > 1e-9 || m[4].abs() > 1e-9) return false;
    final k = m[0] * dpr; // physical px per local px
    if (k <= 0 || (m[5] * dpr - k).abs() > 1e-6 * k) return false;
    final ox = m[12] * dpr, oy = m[13] * dpr; // physical origin of (0, 0)
    final iw = img.width, ih = img.height;
    // Physical → canvas.
    Rect toCanvas(Rect p) => Rect.fromLTRB(
      offset.dx + (p.left - ox) / k,
      offset.dy + (p.top - oy) / k,
      offset.dx + (p.right - ox) / k,
      offset.dy + (p.bottom - oy) / k,
    );

    final sl = slice;
    if (sl == null) {
      // A picture: the fit's destination, snapped to a whole art scale.
      final fitted = applyBoxFit(
        fit ?? BoxFit.scaleDown,
        Size(iw / scale, ih / scale),
        size,
      ).destination;
      final tx = fitted.width * k / iw, ty = fitted.height * k / ih;
      if ((tx - ty).abs() > 0.02 * math.max(tx, ty)) return false; // stretched
      final r = PixelLayout.picture(
        Size(iw.toDouble(), ih.toDouble()),
        Offset(ox, oy),
        Offset(ox + size.width * k, oy + size.height * k),
        (tx + ty) / 2,
      );
      if (r == null) return false;
      canvas.drawImageRect(
        img,
        Rect.fromLTWH(0, 0, iw.toDouble(), ih.toDouble()),
        toCanvas(r),
        _paint,
      );
      return true;
    }

    // A 9-slice frame: the art is 1 art px per local unit, so the box asks
    // for k physical px per art px.
    final bx0 = ox.roundToDouble(), by0 = oy.roundToDouble();
    final bx1 = (ox + size.width * k).roundToDouble();
    final by1 = (oy + size.height * k).roundToDouble();
    final s = PixelLayout.nineScale(k / scale, sl, bx1 - bx0, by1 - by0);
    if (s == 0) return false;
    // Already whole and the box is the image's size: the plain draw is the
    // same picture (and keeps the 16:9 goldens byte-identical).
    if ((s - k / scale).abs() < 1e-6 &&
        ((bx1 - bx0) - iw * s).abs() < 1e-6 &&
        ((by1 - by0) - ih * s).abs() < 1e-6) {
      return false;
    }
    final xs = _axis(iw, sl.left, sl.right, bx0, bx1, s);
    final ys = _axis(ih, sl.top, sl.bottom, by0, by1, s);
    for (final (xsegs, cx0, cx1) in xs) {
      if (cx1 <= cx0) continue;
      for (final (ysegs, cy0, cy1) in ys) {
        if (cy1 <= cy0) continue;
        canvas.save();
        canvas.clipRect(
          toCanvas(Rect.fromLTRB(cx0, cy0, cx1, cy1)),
          doAntiAlias: false,
        );
        for (final x in xsegs) {
          if (x.n <= 0) continue;
          for (final y in ysegs) {
            if (y.n <= 0) continue;
            canvas.drawImageRect(
              img,
              Rect.fromLTWH(
                x.src.toDouble(),
                y.src.toDouble(),
                x.n.toDouble(),
                y.n.toDouble(),
              ),
              toCanvas(Rect.fromLTWH(x.dst, y.dst, x.n * s, y.n * s)),
              _paint,
            );
          }
        }
        canvas.restore();
      }
    }
    return true;
  }
}

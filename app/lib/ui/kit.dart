import 'dart:math' as math;

import '../audio/audio_service.dart';

import 'package:flutter/material.dart';

import '../core/boot.dart';
import '../core/haptics.dart';
import 'pixel_image.dart';
import 'wide_panel.dart';

/// The UI grid a stage lays its screen out on (ui-spec §2.1, handoff-check
/// Q59), in UI units.
///
/// On every screen of 16:9 or wider the grid is 960 units wide and
/// 960 ÷ aspect tall: 540 on 16:9, 432 on 20:9, about 443 on 19.5:9, so the
/// whole UI grows with the screen (×2.5 physical on a 2400 × 1080 phone)
/// instead of stretching. Narrower screens (tablets, 16:10) keep 960 wide
/// and grow taller instead (720 on 4:3), so no screen ever lays out
/// narrower than its mockup. The scale is continuous; pixel
/// art snaps itself to whole physical scales when drawn (`Kit`).
@immutable
class UiGrid {
  const UiGrid({
    required this.width,
    required this.height,
    required this.scale,
    this.dpr = 1,
    this.smallTextStep = false,
  });

  /// The Q59-revised grid for screens that keep their full 540-tall mockup
  /// layout (owner 2026-12-15): 540 units tall at the screen's height scale
  /// (×2 physical on a 1080-px-tall phone), and 540 × aspect wide (1200 on
  /// 20:9, never under 960). The mockup's 960 layout sits centred in it
  /// ([sideInset]); HUD items pin to the real edges and backgrounds fill the
  /// width. On phones wider than 16:9 small text takes the ui-spec §9
  /// Large-text step ([smallTextStep]) so it stays readable.
  factory UiGrid.fitTall(Size logical, double dpr) {
    if (logical.isEmpty) {
      return UiGrid(
        width: UiStage.gridW,
        height: UiStage.gridH,
        scale: 1,
        dpr: dpr,
      );
    }
    final scale = math.min(
      logical.height / UiStage.gridH,
      logical.width / UiStage.gridW,
    );
    final w = logical.width / scale;
    return UiGrid(
      width: w,
      height: logical.height / scale,
      scale: scale,
      dpr: dpr,
      smallTextStep: w > UiStage.gridW + 1,
    );
  }

  /// The grid for a [logical] screen at [dpr] physical px per logical px.
  factory UiGrid.fit(Size logical, double dpr) {
    if (logical.isEmpty) {
      return UiGrid(
        width: UiStage.gridW,
        height: UiStage.gridH,
        scale: 1,
        dpr: dpr,
      );
    }
    // Q59: always 960 wide; the height follows the aspect (432 on 20:9,
    // 540 on 16:9, 720 on 4:3). Screens anchor bands top and bottom.
    final scale = logical.width / UiStage.gridW;
    return UiGrid(
      width: UiStage.gridW,
      height: logical.height / scale,
      scale: scale,
      dpr: dpr,
    );
  }

  /// 16:9: at or above it the grid is 960 wide.
  static const wideAspect = 16 / 9;

  /// Grid width and height, in UI units.
  final double width;
  final double height;

  /// Logical px per UI unit.
  final double scale;

  /// Physical px per logical px.
  final double dpr;

  /// Small text (micro 10–11 and labels 12–13) takes one ui-spec §9 Large-text
  /// step: 11 → 13, 12–13 → 16. Set on tall-stage grids wider than 16:9.
  final bool smallTextStep;

  /// The font size to draw a mockup [size] at on this grid.
  double textSize(double size) {
    // Badge counts (Silkscreen 8) stay as drawn: they live in fixed pills.
    if (!smallTextStep || size < 10) return size;
    if (size <= 11) return 13;
    if (size <= 13) return 16;
    return size;
  }

  /// Units each side of the centred 960-wide mockup layout (0 on 16:9).
  double get sideInset => math.max(0, (width - UiStage.gridW) / 2);

  /// Physical px per UI unit (2 on a 16:9 1080p phone, 2.5 on 20:9).
  double get physicalScale => scale * dpr;

  /// Shorter than the mockups' 540 (a phone wider than 16:9): the screen
  /// must reflow to fit (Q59).
  bool get short => height < UiStage.gridH - 1e-6;

  /// Units the grid is short of 540 (0 on 16:9 and narrower).
  double get shortBy => math.max(0, UiStage.gridH - height);

  /// A mockup y (on the 540 grid) for an item anchored to the bottom band:
  /// it keeps its distance from the bottom edge.
  double fromBottom(double y) => y - shortBy;

  /// A mockup y for an item centred between the bands: it moves half way.
  double middle(double y) => y - shortBy / 2;

  /// The grid of the nearest [UiStage], or null outside one.
  static UiGrid? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_UiGridScope>()?.grid;

  /// The grid of the nearest [UiStage].
  static UiGrid of(BuildContext context) => maybeOf(context)!;

  @override
  bool operator ==(Object other) =>
      other is UiGrid &&
      other.width == width &&
      other.height == height &&
      other.scale == scale &&
      other.dpr == dpr &&
      other.smallTextStep == smallTextStep;

  @override
  int get hashCode => Object.hash(width, height, scale, dpr, smallTextStep);

  @override
  String toString() =>
      'UiGrid(${width.toStringAsFixed(1)} × ${height.toStringAsFixed(1)}, '
      '×${physicalScale.toStringAsFixed(3)} physical)';
}

class _UiGridScope extends InheritedWidget {
  const _UiGridScope({required this.grid, required super.child});
  final UiGrid grid;

  @override
  bool updateShouldNotify(_UiGridScope old) => old.grid != grid;
}

/// Lays a screen out on the UI grid (ui-spec §2.1). Children are positioned
/// in UI-grid units. Left-anchored items use `left`, right-anchored items
/// use `right` (anchors, ui-spec §2.1).
///
/// Two models while screens move over (Q59):
/// * [UiStage.grid] (the new model): the grid is [UiGrid.fit] — 960 wide
///   on phones of 16:9 or wider, 432–540 tall — and fills the screen. The
///   builder gets the [UiGrid] (also `UiGrid.of(context)` below the stage);
///   bottom bands anchor with [UiGrid.fromBottom], and [UiGrid.short] says
///   the screen must reflow.
/// * [UiStage.new] (legacy, unchanged): a 540-tall grid at a whole-number
///   scale (×2 on a 1080p phone) centred vertically, wider on wide phones;
///   the builder gets its width. Screens not yet reflowed for 432–540 keep
///   this until they are, so none breaks before its reflow.
class UiStage extends StatelessWidget {
  /// Legacy stage: 540 tall, whole-number scale, width grows.
  const UiStage({super.key, required this.builder})
    : gridBuilder = null,
      tall = false;

  /// The Q59 stage: 960 wide (on 16:9 and wider), height 432–540.
  const UiStage.grid({super.key, required this.gridBuilder})
    : builder = null,
      tall = false;

  /// The revised-Q59 stage for screens that keep their full mockup layout:
  /// 540 tall, width grows ([UiGrid.fitTall]).
  const UiStage.tall({super.key, required this.gridBuilder})
    : builder = null,
      tall = true;

  final Widget Function(BuildContext context, double width)? builder;
  final Widget Function(BuildContext context, UiGrid grid)? gridBuilder;

  /// Lays out on [UiGrid.fitTall] instead of [UiGrid.fit].
  final bool tall;

  static const gridH = 540.0;
  static const gridW = 960.0;

  /// Tests only: lay legacy stages out on the Q59 grid too (their builder
  /// gets the grid width; the content box is the grid's 432–540 height), to
  /// find the screens that still need their reflow.
  @visibleForTesting
  static bool debugForceGrid = false;

  /// Legacy model: logical pixels per UI unit. The whole-number step is
  /// taken in *physical* pixels (×2 on a 1080-px-tall phone whatever its
  /// density), then divided by [dpr] back into logical pixels. Screens too
  /// small for ×1 scale down smoothly.
  static double scaleFor(Size s, double dpr) {
    final raw = math.min(s.height * dpr / gridH, s.width * dpr / gridW);
    final phys = raw >= 1 ? raw.floorToDouble() : raw;
    return phys / dpr;
  }

  @override
  Widget build(BuildContext context) {
    final dpr = MediaQuery.devicePixelRatioOf(context);
    return LayoutBuilder(
      builder: (context, c) {
        final size = Size(c.maxWidth, c.maxHeight);
        final double u, w, h, top, contentH;
        var smallStep = false;
        final gb = gridBuilder;
        if (gb != null || debugForceGrid) {
          final g = tall ? UiGrid.fitTall(size, dpr) : UiGrid.fit(size, dpr);
          smallStep = g.smallTextStep;
          u = g.scale;
          w = g.width;
          h = g.height;
          top = 0;
          contentH = h;
        } else {
          u = scaleFor(size, dpr);
          w = size.width / u;
          h = size.height / u;
          top = (h - gridH) / 2;
          contentH = gridH;
        }
        final grid = UiGrid(
          width: w,
          height: contentH,
          scale: u,
          dpr: dpr,
          smallTextStep: smallStep,
        );
        // FittedBox scales by exactly `u` (w × h has the screen's aspect) and,
        // unlike a bare Transform, hit-tests the whole scaled area.
        // Fill the given box even under loose constraints (a Scaffold body),
        // or FittedBox would shrink to its child and never scale.
        return SizedBox(
          width: size.width,
          height: size.height,
          child: ClipRect(
            child: FittedBox(
              fit: BoxFit.fill,
              alignment: Alignment.topLeft,
              child: SizedBox(
                width: w,
                height: h,
                child: Padding(
                  padding: EdgeInsets.only(top: top),
                  child: SizedBox(
                    width: w,
                    height: contentH,
                    child: _UiGridScope(
                      grid: grid,
                      child: Builder(
                        builder: (context) => gb != null
                            ? gb(context, grid)
                            : builder!(context, w),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// A kit image drawn at its UI-grid size with no smoothing (rule 8). On a
/// stage whose unit is a fractional number of physical pixels (Q59: ×2.5 on
/// a 20:9 phone) it draws at a whole number of physical pixels per art
/// pixel (see `pixel_image.dart`): pictures snap to the nearest whole scale
/// (ties upward) centred in the box; the kit's 9-sliced `_<w>x<h>` frames
/// keep whole-scale corners and edges and fill the box exactly. On a
/// whole-number stage (×2 on 16:9) it draws as a plain image.
class Kit extends StatelessWidget {
  const Kit(
    this.path, {
    super.key,
    this.width,
    this.height,
    this.fit = BoxFit.fill,
    this.slice,
  });

  final String path;
  final double? width;
  final double? height;
  final BoxFit fit;

  /// 9-slice insets in art px; null picks them from the asset name
  /// ([kitSliceFor]), which leaves pictures unsliced.
  final EdgeInsets? slice;

  static String built(String name) => 'assets/ui/built/$name.png';

  @override
  Widget build(BuildContext context) {
    // Snap only on a stage whose unit is a fractional number of physical
    // pixels (Q59: ×2.5 on 20:9). On a whole-number stage (×2 on 16:9, the
    // mockups' scale) art draws exactly as it always has.
    final grid = UiGrid.maybeOf(context);
    final snap =
        grid != null &&
        (grid.physicalScale - grid.physicalScale.roundToDouble()).abs() > 1e-6;
    final dpr = grid?.dpr ?? 1;
    return Image.asset(
      path,
      width: width,
      height: height,
      fit: fit,
      filterQuality: FilterQuality.none,
      isAntiAlias: false,
      gaplessPlayback: true,
      excludeFromSemantics: true,
      errorBuilder: (_, _, _) => SizedBox(width: width, height: height),
      frameBuilder: (context, child, frame, sync) {
        if (!snap || child is! RawImage) return child;
        final img = child.image;
        return PixelRawImage.from(
          child,
          dpr: dpr,
          slice:
              slice ??
              (img == null ? null : kitSliceFor(path, img.width, img.height)),
        );
      },
    );
  }
}

// PL-49 master palette (style guide §3): outline, white text, UI gold g3,
// light text n6, leaf greens for HP.
const ink = Color(0xFF0D0B14);
const textLight = Color(0xFFDCD6E4);
const leaf2 = Color(0xFF5AA848);
const leaf3 = Color(0xFFA8DC6A);
const goldDone = Color(0xFFD4A02A);
const navy2 = Color(0xFF3A3350);
const flame1 = Color(0xFFA3261E);

/// Short unit name for plaques: `unit.<id>.short` when strings.md has one.
String unitShortName(Strings t, String id) =>
    t.has('unit.$id.short') ? t('unit.$id.short') : t('unit.$id.name');
const cream = Color(0xFFFFFFFF);
const gold = Color(0xFFF2D065);

List<Shadow> _outline(Color c) => [
  for (final o in const [
    Offset(1, 0),
    Offset(-1, 0),
    Offset(0, 1),
    Offset(0, -1),
  ])
    Shadow(color: c, offset: o),
];

const _evenLeading = TextHeightBehavior(
  applyHeightToFirstAscent: false,
  applyHeightToLastDescent: false,
  leadingDistribution: TextLeadingDistribution.even,
);

/// Pixelify Sans 600, uppercase, 1 px ink outline (ui-spec §2.1). Every
/// run of digits is set in Silkscreen, as the mockups' `.N` spans do. Dark
/// labels on gold and grey sub-lines carry no outline in the mockups: ink
/// text drops it by default, and [outline] overrides.
class PixText extends StatelessWidget {
  const PixText(
    this.text, {
    super.key,
    this.size = 13,
    this.color = cream,
    this.align = TextAlign.center,
    this.upper = true,
    this.maxLines,
    this.outline,
  });

  final String text;
  final double size;
  final Color color;
  final TextAlign align;
  final bool upper;
  final int? maxLines;
  final bool? outline;

  static final _digits = RegExp(r'\d+');

  @override
  Widget build(BuildContext context) {
    final s = upper ? text.toUpperCase() : text;
    // Q65: an ink label on a gold or wooden button face turns cream with
    // the ink outline.
    final onGold = color == ink && GoldFace.of(context);
    final c = onGold ? cream : color;
    final style = TextStyle(
      fontFamily: 'PixelifySans',
      fontWeight: FontWeight.w600,
      fontSize: UiGrid.maybeOf(context)?.textSize(size) ?? size,
      height: 1.0,
      color: c,
      shadows: (onGold || (outline ?? color != ink)) ? _outline(ink) : null,
    );
    if (!_digits.hasMatch(s)) {
      return Text(
        s,
        textAlign: align,
        maxLines: maxLines,
        textHeightBehavior: _evenLeading,
        style: style,
      );
    }
    const num = TextStyle(
      fontFamily: 'Silkscreen',
      fontWeight: FontWeight.w400,
    );
    final spans = <TextSpan>[];
    var at = 0;
    for (final m in _digits.allMatches(s)) {
      if (m.start > at) spans.add(TextSpan(text: s.substring(at, m.start)));
      spans.add(TextSpan(text: m[0], style: num));
      at = m.end;
    }
    if (at < s.length) spans.add(TextSpan(text: s.substring(at)));
    return Text.rich(
      TextSpan(children: spans),
      textAlign: align,
      maxLines: maxLines,
      textHeightBehavior: _evenLeading,
      style: style,
    );
  }
}

/// Silkscreen for every number (ui-spec §2.1); lifted 1 unit (§2.3).
class NumText extends StatelessWidget {
  const NumText(
    this.text, {
    super.key,
    this.size = 16,
    this.color = cream,
    this.bold = false,
  });

  final String text;
  final double size;
  final Color color;

  /// Silkscreen Bold, used for the 8 px numbers (mockup `.n8`).
  final bool bold;

  @override
  Widget build(BuildContext context) => Transform.translate(
    offset: const Offset(0, -1),
    child: Text(
      text,
      textHeightBehavior: _evenLeading,
      style: TextStyle(
        fontFamily: 'Silkscreen',
        fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
        fontSize: UiGrid.maybeOf(context)?.textSize(size) ?? size,
        height: 1.0,
        // Q65: ink numbers on a gold or wooden button face turn cream.
        color: color == ink && GoldFace.of(context) ? cream : color,
        shadows: _outline(ink),
      ),
    ),
  );
}

/// Marks a gold or wooden button face (Q65, owner 2026-12-15): the gold
/// `btn_gold_*` buttons (brown wood face, gold rim) and the selected gold
/// `tab_on_*` tabs. [PixText] and [NumText] asked for in ink below it draw
/// cream-white with the 1 px ink outline instead (supersedes ui-spec §2.1
/// dark labels on gold). [Framed] adds it for those images by itself.
class GoldFace extends InheritedWidget {
  const GoldFace({super.key, required super.child});

  /// Whether [context] sits on a gold or wooden button face.
  static bool of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<GoldFace>() != null;

  /// Whether the kit [image] is a gold or wooden button face.
  static bool isFace(String image) {
    final name = image.split('/').last;
    return name.startsWith('btn_gold_') || name.startsWith('tab_on_');
  }

  @override
  bool updateShouldNotify(GoldFace oldWidget) => false;
}

/// The plain text style every screen starts from: the kit font, cream, and
/// no decoration. Text inserted in an [Overlay] (toasts, reward flights) has
/// no Material above it and would otherwise inherit the app's fallback
/// style, a yellow double underline.
const kitBaseTextStyle = TextStyle(
  fontFamily: 'PixelifySans',
  color: cream,
  decoration: TextDecoration.none,
);

/// Wraps [child] in [kitBaseTextStyle] (see there).
Widget kitTextScope(Widget child) =>
    DefaultTextStyle(style: kitBaseTextStyle, child: child);

/// A vertically scrolling, clipped area with the kit's bottom fade and a
/// gold scrollbar ([barWidth] wide on the right edge, its thumb following
/// the scroll) once [contentH] is taller than the area. [child] is laid out
/// [contentH] tall at the area's width.
class KitScrollArea extends StatefulWidget {
  const KitScrollArea({
    super.key,
    required this.contentH,
    required this.child,
    this.fade = const Color(0xFF1F1A2E),
    this.barWidth = 4,
    this.scrollKey,
  });

  final double contentH;
  final Widget child;

  /// The panel fill the bottom fade blends into.
  final Color fade;
  final double barWidth;

  /// Key of the inner scroll view (tests drag it).
  final Key? scrollKey;

  /// Scrollbar track and thumb (PL-49 n1 and g2, as Bag and Squad).
  static const track = Color(0xFF2A2440);
  static const thumb = Color(0xFFD4A02A);

  @override
  State<KitScrollArea> createState() => _KitScrollAreaState();
}

class _KitScrollAreaState extends State<KitScrollArea> {
  final _c = ScrollController();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final h = box.maxHeight;
      final over = widget.contentH > h + 0.5;
      return Stack(
        children: [
          Positioned.fill(
            child: ClipRect(
              child: SingleChildScrollView(
                key: widget.scrollKey,
                controller: _c,
                physics: over
                    ? const ClampingScrollPhysics()
                    : const NeverScrollableScrollPhysics(),
                child: SizedBox(
                  width: box.maxWidth,
                  height: widget.contentH,
                  child: widget.child,
                ),
              ),
            ),
          ),
          if (over) ...[
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: 26,
              child: IgnorePointer(
                child: AnimatedBuilder(
                  animation: _c,
                  builder: (_, _) {
                    final atEnd =
                        _c.hasClients && _c.offset >= widget.contentH - h - 0.5;
                    return atEnd
                        ? const SizedBox.shrink()
                        : DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  widget.fade.withValues(alpha: 0),
                                  widget.fade.withValues(alpha: 0.95),
                                ],
                              ),
                            ),
                          );
                  },
                ),
              ),
            ),
            Positioned(
              key: const ValueKey('kit_scroll.bar'),
              right: 0,
              top: 0,
              width: widget.barWidth,
              height: h,
              child: IgnorePointer(
                child: AnimatedBuilder(
                  animation: _c,
                  builder: (_, _) {
                    final thumbH = (h * h / widget.contentH).roundToDouble();
                    final max = widget.contentH - h;
                    final f = _c.hasClients && max > 0
                        ? (_c.offset / max).clamp(0.0, 1.0)
                        : 0.0;
                    return ColoredBox(
                      color: KitScrollArea.track,
                      child: Stack(
                        children: [
                          Positioned(
                            left: 0,
                            right: 0,
                            top: ((h - thumbH) * f).roundToDouble(),
                            height: thumbH,
                            child: const ColoredBox(
                              key: ValueKey('kit_scroll.thumb'),
                              color: KitScrollArea.thumb,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ],
      );
    },
  );
}

/// A frame with content centred exactly inside it (ui-spec §2.3).
class Framed extends StatelessWidget {
  const Framed({
    super.key,
    required this.image,
    required this.width,
    required this.height,
    this.child,
    this.lip = 0,
    this.artSize,
  });

  final String image;
  final double width;
  final double height;
  final Widget? child;

  /// The [image]'s own size when it differs from the box: the frame is then
  /// 9-sliced to the box ([SlicedPanel]; Q70 standard buttons).
  final Size? artSize;

  /// Buttons centre on the face above their dark lip.
  final double lip;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: width,
    height: height,
    child: Stack(
      children: [
        Positioned.fill(
          child: artSize == null
              ? Kit(image)
              : SlicedPanel(
                  image,
                  baseWidth: artSize!.width,
                  baseHeight: artSize!.height,
                  width: width,
                  height: height,
                ),
        ),
        if (child != null)
          Positioned(
            left: 1,
            right: 1,
            top: 1,
            bottom: 1 + lip,
            child: Center(
              child: GoldFace.isFace(image) ? GoldFace(child: child!) : child,
            ),
          ),
      ],
    ),
  );
}

/// Kit button: gold main action, navy secondary (ui-spec §3 frame levels).
///
/// Pressed state (ui-spec §5.1 "pressed (2 frames, 1 px down)", style
/// guide: buttons have a 2-frame pressed state): while a finger is down the
/// face drops [pressDepth] UI unit into its lip (whole units, so whole
/// pixels; the art is never rescaled), and a quick tap still shows it for
/// at least [pressFrames] frames. Disabled buttons don't press.
///
/// [insufficient]: a disabled cost button the player can't afford. A tap
/// on it shakes it 2 units (ui-spec §8 "Error / not enough") and plays
/// `ui_insufficient`, without pressing or calling anything.
class KitButton extends StatefulWidget {
  const KitButton({
    super.key,
    required this.color,
    required this.width,
    required this.height,
    required this.child,
    this.onTap,
    this.insufficient = false,
  }) : std = false,
       wide = false;

  /// The Q70 standard action button (owner 2026-12-15): [stdW] × [stdH]
  /// tall-stage units — the Squad screen's Swap in / Upgrade / Equip Best —
  /// drawn at the same *physical* size on every stage ([stdSize]; 112 × 35.2
  /// units on the grid stage of a 20:9 phone, 140 × 44 on 16:9). [wide] is
  /// the [stdWideW] variant for labels that don't fit. [child] is laid out
  /// in tall-stage units (labels at [stdLabel]) and scaled with the button,
  /// shrunk further only if it would overflow the face. The frame is the
  /// colour's nearest built `btn_` art ([stdArt]), 9-sliced to the box.
  const KitButton.std({
    super.key,
    required this.color,
    required this.child,
    this.onTap,
    this.insufficient = false,
    this.wide = false,
  }) : width = 0,
       height = 0,
       std = true;

  final String color; // gold, navy, green, violet, red, stone
  final double width;
  final double height;
  final Widget child;
  final VoidCallback? onTap;
  final bool insufficient;

  /// Sized by [stdSize] at build time ([KitButton.std]).
  final bool std;

  /// The [stdWideW] standard variant.
  final bool wide;

  /// Q70 standard button, in tall-stage units (Squad: 140 × 44).
  static const stdW = 140.0;
  static const stdH = 44.0;

  /// Q70 wide variant for two-word labels, in tall-stage units.
  static const stdWideW = 170.0;

  /// The standard label size, in tall-stage units (Squad's 15).
  static const stdLabel = 15.0;

  /// How much smaller one tall-stage unit is on [g]'s stage, so a standard
  /// button is the same physical size everywhere: 1 on the tall stage and on
  /// 16:9, 0.8 on the grid stage of a 20:9 phone (×2 tall vs ×2.5 grid).
  static double stdFactor(UiGrid g) {
    final screen = Size(g.width * g.scale, g.height * g.scale);
    if (screen.isEmpty || g.scale <= 0) return 1;
    return UiGrid.fitTall(screen, g.dpr).scale / g.scale;
  }

  /// The Q70 standard button size on [g]'s stage, in its UI units.
  static Size stdSize(UiGrid g, {bool wide = false}) {
    final f = stdFactor(g);
    return Size((wide ? stdWideW : stdW) * f, stdH * f);
  }

  /// The built art a standard button of [color] is 9-sliced from (`btn_`
  /// sizes that exist in assets/ui/built), and its size.
  static (String, Size) stdArt(String color, {bool wide = false}) {
    final (w, h) = switch ((color, wide)) {
      ('gold' || 'navy', false) => (140, 44),
      ('gold' || 'navy' || 'green', true) => (170, 44),
      ('green' || 'violet', false) => (150, 44),
      ('violet', true) => (160, 44),
      ('stone', false) => (140, 40),
      ('stone', true) => (150, 46),
      ('red', false) => (120, 40),
      ('red', true) => (220, 48),
      _ => (140, 44),
    };
    return (
      Kit.built('btn_${color}_${w}x$h'),
      Size(w.toDouble(), h.toDouble()),
    );
  }

  /// How far the face drops while pressed, in UI units.
  static const pressDepth = 1.0;

  /// The least number of frames a press shows (ui-spec §5.1).
  static const pressFrames = 2;

  @override
  State<KitButton> createState() => _KitButtonState();
}

class _KitButtonState extends State<KitButton> {
  final _shake = GlobalKey<ShakeState>();
  bool _down = false;
  bool _shown = false;
  int _shownFrames = 0;
  bool _releaseQueued = false;

  bool get _enabled => widget.onTap != null;

  void _press() {
    if (!_enabled) return;
    _releaseQueued = false;
    _shownFrames = 0;
    setState(() {
      _down = true;
      _shown = true;
    });
    _countFrame();
  }

  /// Counts the frames the pressed face has been on screen.
  void _countFrame() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_shown) return;
      _shownFrames++;
      if (_shownFrames < KitButton.pressFrames) {
        WidgetsBinding.instance.scheduleFrame();
        _countFrame();
      } else if (_releaseQueued) {
        _releaseQueued = false;
        setState(() => _shown = false);
      }
    });
  }

  void _release() {
    if (!_down) return;
    _down = false;
    if (_shownFrames >= KitButton.pressFrames) {
      setState(() => _shown = false);
    } else {
      _releaseQueued = true;
      WidgetsBinding.instance.scheduleFrame();
    }
  }

  void _denied() {
    AudioService.instance.ui.insufficient();
    Haptics.instance.play(HapticEvent.error);
    _shake.currentState?.shake();
  }

  @override
  Widget build(BuildContext context) {
    final enabled = _enabled;
    final grid = widget.std ? UiGrid.maybeOf(context) : null;
    final f = grid == null ? 1.0 : KitButton.stdFactor(grid);
    final w = widget.std
        ? (widget.wide ? KitButton.stdWideW : KitButton.stdW) * f
        : widget.width;
    final h = widget.std ? KitButton.stdH * f : widget.height;
    final Widget face;
    if (widget.std) {
      final (art, artSize) = KitButton.stdArt(widget.color, wide: widget.wide);
      // The label is laid out on the tall-stage face and scaled by f with
      // the button (Q70), shrinking only if it would overflow.
      final innerW = (w - 2) / f, innerH = (h - 2 - 3) / f;
      face = Framed(
        image: art,
        artSize: artSize,
        width: w,
        height: h,
        lip: 3,
        child: SizedBox(
          width: w - 2,
          height: h - 5,
          child: FittedBox(
            fit: BoxFit.fill,
            child: SizedBox(
              width: innerW,
              height: innerH,
              // 10 a side: clear of the frame's sliced border (10 px art
              // insets), so long labels keep a gap to the rim.
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Center(
                  child: FittedBox(fit: BoxFit.scaleDown, child: widget.child),
                ),
              ),
            ),
          ),
        ),
      );
    } else {
      face = Framed(
        image: Kit.built('btn_${widget.color}_${w.round()}x${h.round()}'),
        width: w,
        height: h,
        lip: 3,
        child: widget.child,
      );
    }
    return GestureDetector(
      onTapDown: enabled ? (_) => _press() : null,
      onTapUp: enabled ? (_) => _release() : null,
      onTapCancel: enabled ? _release : null,
      onTap: enabled
          ? () {
              AudioService.instance.ui.tap();
              widget.onTap!();
            }
          : widget.insufficient
          ? _denied
          : null,
      child: Shake(
        key: _shake,
        child: Opacity(
          opacity: enabled ? 1 : 0.55,
          // The face drops into its lip: the bottom row it pushes past the
          // frame is clipped, so the button keeps its size.
          child: SizedBox(
            width: w,
            height: h,
            child: ClipRect(
              child: Transform.translate(
                key: const ValueKey('kit_button.face'),
                offset: Offset(0, _shown ? KitButton.pressDepth : 0),
                child: face,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The "not enough" shake (ui-spec §8: "2 px shake of the button"): the
/// child steps ±[amplitude] UI units sideways, in whole units, then
/// settles at 0. Call [ShakeState.shake] through a `GlobalKey<ShakeState>`.
class Shake extends StatefulWidget {
  const Shake({super.key, required this.child});

  final Widget child;

  /// Sideways travel, in UI units.
  static const amplitude = 2.0;

  /// The whole shake.
  static const duration = Duration(milliseconds: 240);

  /// The steps, each held an equal share of [duration] (pixel art moves in
  /// whole steps, not a smooth sine).
  static const steps = [2.0, -2.0, 2.0, -2.0, 1.0, 0.0];

  /// The offset at progress [t] (0..1); exactly 0 at rest.
  static double offsetAt(double t) {
    if (t <= 0 || t >= 1) return 0;
    return steps[(t * steps.length).floor().clamp(0, steps.length - 1)];
  }

  @override
  State<Shake> createState() => ShakeState();
}

class ShakeState extends State<Shake> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: Shake.duration,
  );

  /// Starts (or restarts) the shake.
  void shake() => _c.forward(from: 0);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _c,
    builder: (_, child) => Transform.translate(
      offset: Offset(_c.isAnimating ? Shake.offsetAt(_c.value) : 0, 0),
      child: child,
    ),
    child: widget.child,
  );
}

/// A round coin with a name plaque under it (Home nav, ui-spec §3.2).
class NavCoin extends StatelessWidget {
  const NavCoin({
    super.key,
    required this.image,
    required this.label,
    this.onTap,
    this.size = 60,
  });

  final String image;
  final String label;
  final VoidCallback? onTap;
  final double size;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: SizedBox(
      width: 66,
      height: size + 16,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Positioned(
            top: 0,
            child: Kit(image, width: size, height: size),
          ),
          // The plaque overlaps the coin's bottom rim by 4 (mockup 01:
          // coin y 104, plaque y 160).
          Positioned(
            top: size - 4,
            child: Framed(
              image: Kit.built('plq_66x20'),
              width: 66,
              height: 20,
              child: PixText(label, size: 11),
            ),
          ),
        ],
      ),
    ),
  );
}

/// Shows a top-centre toast for 2 s (ui-spec §2.2 layer 6), on the Q59
/// UI grid: 96 below the top edge at every height (the top band). The entry
/// carries its own [kitTextScope]: an overlay has no Material above it, so
/// its text would otherwise be underlined.
void showToast(BuildContext context, String text) {
  final overlay = Overlay.of(context);
  late OverlayEntry e;
  e = OverlayEntry(
    builder: (_) => Positioned.fill(
      key: const ValueKey('kit_toast'),
      child: IgnorePointer(
        child: kitTextScope(
          UiStage.grid(
            gridBuilder: (_, _) => Stack(
              children: [
                Positioned(
                  top: 96,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xE01A1226),
                        border: Border.all(color: const Color(0xFFB98B3E)),
                      ),
                      child: PixText(text, size: 13, upper: false),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
  overlay.insert(e);
  Future.delayed(const Duration(seconds: 2), e.remove);
}

/// Pythia's hint bubble (ui-spec §5.8, ftue §2), laid out as mockup 02
/// (screens/src/02-tutorial-hint.html): the 330 × 70 bubble holds only the
/// line (ink, 14 px, centred, 20 px lines); Pythia's portrait stands just
/// left of it and her name plaque ([name], `ftue.pythia.name`) under the
/// portrait. Both sit outside the bubble's box, so callers keep placing the
/// bubble itself.
class HintBubble extends StatelessWidget {
  const HintBubble({super.key, required this.text, this.name});

  final String text;

  /// Pythia's name for the plaque; no plaque when null.
  final String? name;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 330,
    height: 70,
    child: Stack(
      clipBehavior: Clip.none,
      children: [
        // The mockup's 72 px box at (-78, -8); the 64 px portrait stays 1:1
        // on the same centre (rule 8).
        const Positioned(
          left: -74,
          top: -4,
          child: Kit(
            'assets/units/npc_pythia_portrait.png',
            width: 64,
            height: 64,
          ),
        ),
        if (name != null)
          Positioned(
            left: -86,
            top: 64,
            child: Framed(
              image: Kit.built('plq_88x22'),
              width: 88,
              height: 22,
              child: PixText(name!, size: 11, color: gold),
            ),
          ),
        Positioned.fill(child: Kit(Kit.built('bubble_330x70'))),
        Positioned.fill(
          child: Center(
            child: Text(
              text,
              textAlign: TextAlign.center,
              maxLines: 3,
              style: const TextStyle(
                fontFamily: 'PixelifySans',
                fontWeight: FontWeight.w600,
                fontSize: 14,
                height: 20 / 14,
                letterSpacing: 0.5,
                color: ink,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

/// A pulsing ring that points at a target during a tutorial step.
class Pulse extends StatefulWidget {
  const Pulse({super.key, required this.child, this.on = true});
  final Widget child;
  final bool on;

  @override
  State<Pulse> createState() => _PulseState();
}

class _PulseState extends State<Pulse> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.on) return widget.child;
    return AnimatedBuilder(
      animation: _c,
      builder: (_, child) {
        final t = math.sin(_c.value * math.pi * 2) * 0.5 + 0.5;
        return DecoratedBox(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: gold.withValues(alpha: 0.25 + 0.45 * t),
                blurRadius: 10 + 10 * t,
              ),
            ],
          ),
          child: child,
        );
      },
      child: widget.child,
    );
  }
}

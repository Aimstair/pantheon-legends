import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import '../core/boot.dart';
import 'kit.dart';

/// Where boot is: the phase label (null before strings.json is loaded) and
/// the share of the bar that phase may fill to (ui-spec §6.1 step 5).
typedef BootPhase = ({String? label, double limit});

/// The art's frame rate for the boot loops (ui-spec §6.1: 12 fps preview).
const bootFps = 12;

/// The tip line under the bar changes every 2 s while loading runs long.
const bootTipEvery = Duration(seconds: 2);

/// Number of `tip.N` strings (tip.1, tip.2, …) in [t].
int bootTipCount(Strings t) {
  var n = 0;
  while (t.has('tip.${n + 1}')) {
    n++;
  }
  return n;
}

/// The tip line (`boot.tip` with `tip.N`); [n] wraps over the tips.
String bootTipLine(Strings t, int n) {
  final count = bootTipCount(t);
  if (count == 0) return '';
  return t('boot.tip', {'tip': t('tip.${(n - 1) % count + 1}')});
}

/// A y of the launch screens' bottom band (mockups 27 and 29, 540 grid) on
/// [g] (Q59): it keeps its distance from the bottom edge on shorter grids;
/// taller grids centre the whole 540 picture.
double bootBottomY(UiGrid g, double y) => y - g.shortBy + bootCentre(g);

/// How far the 540 picture moves down on a grid taller than 540.
double bootCentre(UiGrid g) => ((g.height - UiStage.gridH) / 2)
    .clamp(0.0, double.infinity)
    .floorToDouble();

/// The stacked logo's top on [g]: y 96 on 540, rising with a third of the
/// shortfall (y 60 on 432) so it keeps clear of the bottom band.
double bootLogoY(UiGrid g) =>
    (96 - g.shortBy / 3).roundToDouble() + bootCentre(g);

/// Boot (ui-spec §6.1, mockup 27): background, stacked logo, the phase
/// label, the loading bar and the tip line while the content and the save
/// load. The bar never moves backwards and eases toward the current
/// phase's limit.
class BootScreen extends StatefulWidget {
  const BootScreen({super.key, this.phase, this.strings, this.tip});

  final ValueListenable<BootPhase>? phase;

  /// Strings for the tip line. When null, the screen loads strings.json
  /// itself once the phase has a label (the label means it is readable).
  final Strings? strings;

  /// First `tip.N` shown; null picks one at random (tests pin it).
  final int? tip;

  @override
  State<BootScreen> createState() => _BootScreenState();
}

class _BootScreenState extends State<BootScreen>
    with SingleTickerProviderStateMixin {
  late final Ticker _ticker = createTicker(_tick);
  Duration _last = Duration.zero;
  Duration _now = Duration.zero;
  double _fill = 0;
  Strings? _strings;
  bool _loading = false;
  late final int _tip0 = widget.tip ?? 1 + math.Random().nextInt(1 << 16);

  BootPhase get _phase => widget.phase?.value ?? (label: null, limit: 0.9);

  void _tick(Duration now) {
    final dt = (now - _last).inMicroseconds / 1e6;
    _last = now;
    final frame = (now.inMicroseconds * bootFps / 1e6).floor();
    final changed = frame != (_now.inMicroseconds * bootFps / 1e6).floor();
    _now = now;
    final target = _phase.limit;
    _maybeLoadStrings();
    if (_fill < target) {
      // Ease toward the limit: fast at first, slowing as it nears (never
      // stopping dead, never going back).
      setState(() => _fill += (target - _fill) * (1 - 1 / (1 + 3 * dt)));
    } else if (changed) {
      setState(() {}); // the lightning line jitters at the art's rate
    }
  }

  void _maybeLoadStrings() {
    if (_strings != null || _loading || _phase.label == null) return;
    _loading = true;
    Strings.load().then((s) {
      if (mounted) setState(() => _strings = s);
    });
  }

  @override
  void initState() {
    super.initState();
    _strings = widget.strings;
    _ticker.start();
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final label = _phase.label;
    final t = _strings;
    final frame = (_now.inMicroseconds * bootFps / 1e6).floor();
    final tipN = _tip0 + _now.inMilliseconds ~/ bootTipEvery.inMilliseconds;
    return Stack(
      fit: StackFit.expand,
      children: [
        BootBackdrop(elapsed: _now),
        UiStage.grid(
          gridBuilder: (context, grid) => Stack(
            children: [
              Positioned.fill(child: BootScene(elapsed: _now)),
              // Phase label, mixed case, centred 14 above the bar.
              if (label != null)
                Positioned(
                  key: const ValueKey('boot.label'),
                  left: 0,
                  right: 0,
                  top: bootBottomY(grid, 375 - 14 - 14),
                  height: 14,
                  child: Center(
                    child: PixText(
                      label,
                      size: 11,
                      upper: false,
                      color: textLight,
                    ),
                  ),
                ),
              // Bar 376 × 34 centred at y 392 (ui-spec §6.1).
              Positioned(
                key: const ValueKey('boot.bar'),
                top: bootBottomY(grid, 375),
                left: (grid.width - BootBar.width) / 2,
                child: BootBar(fill: _fill, frame: frame),
              ),
              // Tip line (gold), centred 64 below the bar.
              if (t != null && label != null)
                Positioned(
                  key: const ValueKey('boot.tip'),
                  left: 0,
                  right: 0,
                  top: bootBottomY(grid, 446),
                  height: 20,
                  child: Center(
                    child: DefaultTextStyle.merge(
                      style: const TextStyle(letterSpacing: 0.5),
                      child: PixText(
                        bootTipLine(t, tipN),
                        size: 12,
                        upper: false,
                        color: gold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// The loading bar (ui-spec §6.1, still 27): 2 ink, a thin gold frame (light
/// top, mid sides, dark bottom), the navy trough, and the deep-blue fill
/// with its light top and dark bottom rows, a jittering ice-blue lightning
/// line and a white spark at the leading edge.
class BootBar extends StatelessWidget {
  const BootBar({super.key, required this.fill, this.frame = 0});

  static const width = 376.0;
  static const height = 34.0;

  /// 0..1.
  final double fill;

  /// Art frame (12 fps) for the lightning jitter.
  final int frame;

  static const _g1 = Color(0xFF9A6A1C);
  static const _g2 = Color(0xFFD4A02A);
  static const _g3 = Color(0xFFF2D065);
  static const _n1 = Color(0xFF1F1A2E);

  @override
  Widget build(BuildContext context) => SizedBox(
    width: width,
    height: height,
    // Containers, not DecoratedBoxes: a Container insets its child by the
    // border, so the fill stays inside the frame.
    child: Container(
      decoration: BoxDecoration(
        color: _n1,
        border: Border.all(color: ink, width: 2),
      ),
      child: Container(
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(color: _g3, width: 2),
            left: BorderSide(color: _g2, width: 2),
            right: BorderSide(color: _g2, width: 2),
            bottom: BorderSide(color: _g1, width: 2),
          ),
        ),
        child: Align(
          alignment: Alignment.centerLeft,
          // heightFactor 1: a bare box under the loose constraints of
          // Align would be 0 tall and never show.
          child: FractionallySizedBox(
            widthFactor: fill.clamp(0.0, 1.0),
            heightFactor: 1,
            child: CustomPaint(painter: _BoltFillPainter(frame)),
          ),
        ),
      ),
    ),
  );
}

class _BoltFillPainter extends CustomPainter {
  _BoltFillPainter(this.frame);
  final int frame;

  static const _fill = Color(0xFF2A4FB8);
  static const _top = Color(0xFF5C86E8);
  static const _bottom = Color(0xFF142A6B);
  static const _ice = Color(0xFFBFE8FF);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width.floorToDouble();
    final h = size.height;
    if (w <= 0) return;
    Paint p(Color c) => Paint()
      ..color = c
      ..isAntiAlias = false;
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h), p(_fill));
    canvas.drawRect(Rect.fromLTWH(0, 0, w, 2), p(_top));
    canvas.drawRect(Rect.fromLTWH(0, h - 2, w, 2), p(_bottom));
    // The lightning line: 2-unit runs that step up or down 2 at random,
    // re-rolled every art frame.
    final rnd = math.Random(frame);
    final lo = 4.0;
    final hi = h - 8;
    var y = ((h - 2) / 2 / 2).floorToDouble() * 2;
    for (var x = 0.0; x < w - 2; x += 4) {
      final step = (rnd.nextInt(3) - 1) * 2.0;
      final ny = (y + step).clamp(lo, hi);
      final top = math.min(y, ny);
      canvas.drawRect(
        Rect.fromLTWH(x, top, math.min(4, w - 2 - x), 2 + (ny - y).abs()),
        p(_ice),
      );
      y = ny;
    }
    // Leading edge: a white 2-unit spark line, with a flicker pixel beside it.
    canvas.drawRect(Rect.fromLTWH(w - 2, 0, 2, h), p(Colors.white));
    if (frame.isEven) {
      canvas.drawRect(Rect.fromLTWH(w - 4, y, 2, 2), p(Colors.white));
    }
  }

  @override
  bool shouldRepaint(_BoltFillPainter old) => old.frame != frame;
}

/// The boot picture (mockups 27 and 29) over [BootBackdrop]: the stacked
/// logo with its light sweep. The title screen reuses it so the hand-off is
/// the same picture with the bar replaced by "Tap to start" (ui-spec §6.1).
class BootScene extends StatelessWidget {
  const BootScene({super.key, this.elapsed = Duration.zero});

  /// Time since the screen opened, for the logo's light sweep.
  final Duration elapsed;

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      // Stacked logo ×3 (131 × 39 art), centred, top at y 96 (ui-spec §6.1;
      // higher on shorter grids, Q59).
      Positioned(
        key: const ValueKey('boot.logo'),
        top: bootLogoY(
          UiGrid.maybeOf(context) ??
              const UiGrid(width: 960, height: 540, scale: 1),
        ),
        left: 0,
        right: 0,
        child: Center(child: LogoSweep(frame: logoSweepFrame(elapsed))),
      ),
    ],
  );
}

/// Frames of the logo's light sweep (ui-spec §6.1: every 2 s, 8 frames).
const logoSweepFrames = 8;
const logoSweepEvery = Duration(seconds: 2);

/// The sweep frame at [elapsed] (0..7), or null between sweeps.
int? logoSweepFrame(Duration elapsed) {
  final inCycle = elapsed.inMicroseconds % logoSweepEvery.inMicroseconds;
  final f = (inCycle * bootFps / 1e6).floor();
  return f < logoSweepFrames ? f : null;
}

/// The stacked logo with a diagonal light band at sweep [frame] (none when
/// null). The band is drawn only over the logo's own pixels.
class LogoSweep extends StatelessWidget {
  const LogoSweep({super.key, this.frame});

  final int? frame;

  static const w = 393.0;
  static const h = 117.0;

  @override
  Widget build(BuildContext context) {
    const logo = Kit('assets/brand/logo_stacked_1x.png', width: w, height: h);
    final f = frame;
    if (f == null) return logo;
    return ShaderMask(
      blendMode: BlendMode.srcATop,
      shaderCallback: (rect) {
        // A 30-unit band leaning 45°, crossing the logo in 8 steps.
        final travel = rect.width + rect.height + 60;
        final x0 = -rect.height - 30 + travel * f / (logoSweepFrames - 1);
        const band = Color(0x80FFFFFF);
        return LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: const [
            Color(0x00FFFFFF),
            Color(0x00FFFFFF),
            band,
            band,
            Color(0x00FFFFFF),
            Color(0x00FFFFFF),
          ],
          stops: [
            0,
            ((x0) / travel).clamp(0.0, 1.0),
            ((x0) / travel).clamp(0.0, 1.0),
            ((x0 + 30) / travel).clamp(0.0, 1.0),
            ((x0 + 30) / travel).clamp(0.0, 1.0),
            1,
          ],
        ).createShader(
          Rect.fromLTWH(rect.left - rect.height, rect.top, travel, travel),
        );
      },
      child: logo,
    );
  }
}

/// World pixels the boot background pans right, at most (ui-spec §6.1).
const bootPanMax = 40.0;

/// World pixels per art frame of the pan (0.5 per frame).
const bootPanStep = 0.5;

/// The world x at the left edge of the 960 grid when the pan starts: the
/// crop of still 27.
const bootPanStart = 6.0;

/// Pan offset in world pixels at [elapsed].
double bootPan(Duration elapsed) => math.min(
  bootPanMax,
  (elapsed.inMicroseconds * bootFps / 1e6).floor() * bootPanStep,
);

/// The darker stepped band behind the bar (still 27): extra ink by UI row,
/// from each row down to the next step. The last step runs to the bottom.
const bootBandSteps = <(double y, double alpha)>[
  (376, 0.09),
  (400, 0.17),
  (428, 0.23),
];

/// The boot background, drawn full screen behind the 960 × 540 stage so no
/// band shows on screens of another shape: Othrys (800 × 360 world px) at a
/// whole number of physical pixels per world pixel (×3 on a 1080p phone,
/// rule 8), cropped as still 27 and panning slowly right, with the 43 %
/// navy dim and the darker stepped band behind the bar (ui-spec §6.1).
class BootBackdrop extends StatelessWidget {
  const BootBackdrop({super.key, this.elapsed = Duration.zero});

  final Duration elapsed;

  static const worldW = 800.0;
  static const worldH = 360.0;

  /// Physical pixels per world pixel for a screen [size] at [dpr]: the
  /// grid's 1.5 UI units per world pixel (Q59: the grid is 960 wide) rounded
  /// to a whole number, raised until the background covers the screen.
  static int physPerWorld(Size size, double dpr) {
    final u = UiGrid.fit(size, dpr).scale;
    var k = math.max(1, (1.5 * u * dpr).round());
    while (worldH * k < size.height * dpr || worldW * k < size.width * dpr) {
      k++;
    }
    return k;
  }

  @override
  Widget build(BuildContext context) {
    final dpr = MediaQuery.devicePixelRatioOf(context);
    return LayoutBuilder(
      builder: (context, c) {
        final size = Size(c.maxWidth, c.maxHeight);
        // The Q59 grid the launch screens lay out on (960 wide).
        final grid = UiGrid.fit(size, dpr);
        final u = grid.scale;
        final k = physPerWorld(size, dpr);
        final s = k / dpr; // logical px per world px
        double snap(double v) => (v * dpr).roundToDouble() / dpr;
        final imgW = worldW * s;
        final imgH = worldH * s;
        final pan = bootPanStart + bootPan(elapsed);
        var left = math.min(0.0, -pan * s);
        left = math.max(left, size.width - imgW);
        // Centred vertically when it is taller than the screen (still 27
        // fills a 16:9 screen exactly).
        final top = math.min(0.0, ((size.height - imgH) / 2));
        // The band follows the bar (bottom band, [bootBottomY]).
        final band = <Widget>[
          for (final (i, (y, a)) in bootBandSteps.indexed)
            Positioned(
              left: 0,
              right: 0,
              top: snap(bootBottomY(grid, y) * u),
              bottom: i == bootBandSteps.length - 1
                  ? 0
                  : size.height -
                        snap(bootBottomY(grid, bootBandSteps[i + 1].$1) * u),
              child: ColoredBox(color: ink.withValues(alpha: a)),
            ),
        ];
        return ClipRect(
          child: Stack(
            children: [
              Positioned(
                left: snap(left),
                top: snap(top),
                child: Kit(
                  'assets/backgrounds/bg_othrys_a.png',
                  width: imgW,
                  height: imgH,
                ),
              ),
              const Positioned.fill(
                child: ColoredBox(color: Color(0x6E1F1A2E)),
              ),
              ...band,
            ],
          ),
        );
      },
    );
  }
}

/// Between-area loading (ui-spec §6.1, mockup 28): navy, the monogram ×2
/// 24/20 from the bottom-right corner and "Loading…" (mixed case) to its
/// left.
class AreaLoading extends StatelessWidget {
  const AreaLoading({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: const Color(0xFF1F1A2E),
    child: UiStage.grid(
      gridBuilder: (context, grid) => Stack(
        children: [
          Positioned(
            right: 24,
            bottom: 20,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                PixText(label, size: 11, upper: false, color: textLight),
                const SizedBox(width: 12),
                const Kit(
                  'assets/brand/logo_monogram_1x.png',
                  width: 52,
                  height: 52,
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'kit.dart';
import 'settings_screen.dart' show DisplaySettings;

/// Ultimate medallion (ui-spec §3.4): thin gold rim, a 7 px Energy band
/// filling clockwise from 12 o'clock, the round portrait; at 100 Energy the
/// band turns gold, the medallion glows and a red "TAP!" tab sits above it.
class UltMedallion extends StatefulWidget {
  const UltMedallion({
    super.key,
    required this.unitId,
    required this.shiny,
    required this.label,
    this.level,
    required this.energy,
    required this.hp,
    required this.dead,
    required this.tapLabel,
    required this.onTap,
    this.highlight = false,
  });

  final String? unitId;
  final bool shiny;
  final String label;

  /// Unit level, drawn in gold Silkscreen after the name.
  final String? level;
  final double energy; // 0..1
  final double hp; // 0..1
  final bool dead;
  final String tapLabel;
  final VoidCallback onTap;
  final bool highlight;

  @override
  State<UltMedallion> createState() => _UltMedallionState();
}

/// Room above the medallion for the "TAP!" tab, inside the widget so the
/// tab itself takes taps.
const tabRoom = 16.0;

/// Ready sparkles (ui-spec §3.4): `star_on` (9 px, drawn 1:1) at four
/// points round the 72 px medallion, from mockup 01 (stars at (148, 436),
/// (230, 448), (222, 494), (150, 488) round the medallion at (159, 431); the
/// 7 px ones keep their centre at 9 px). Offsets from the medallion's
/// top-left.
const sparkleOffsets = [
  Offset(-11, 5),
  Offset(70, 16),
  Offset(63, 63),
  Offset(-10, 56),
];

/// Medallion motion (ui-spec §8, §3.4): a white flash on the ultimate tap
/// and one soft bounce the moment Energy fills.
abstract final class MedallionMotion {
  static const flashMs = 200;
  static const bounceMs = 300;

  /// Peak white over the portrait on the tap; Reduce flashing keeps 30%
  /// of it (ui-spec §9).
  static const flashPeak = 0.8;
  static const reducedFlash = 0.3;

  /// The bounce lifts the medallion up to 4 px, in whole pixels.
  static const bounceLift = 4.0;

  /// Lift at bounce progress [v] (0..1): up and back down once.
  static double liftAt(double v) => v <= 0 || v >= 1
      ? 0
      : (bounceLift * math.sin(math.pi * v)).roundToDouble();
}

class _UltMedallionState extends State<UltMedallion>
    with TickerProviderStateMixin {
  late final AnimationController _glow = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  )..repeat();
  late final AnimationController _flash = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: MedallionMotion.flashMs),
  );
  late final AnimationController _bounce = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: MedallionMotion.bounceMs),
  );

  bool _ready(UltMedallion w) => w.energy >= 1 && !w.dead && w.unitId != null;

  @override
  void didUpdateWidget(UltMedallion old) {
    super.didUpdateWidget(old);
    // One soft bounce the moment it fills (ui-spec §3.4).
    if (_ready(widget) && !_ready(old)) _bounce.forward(from: 0);
  }

  @override
  void dispose() {
    _glow.dispose();
    _flash.dispose();
    _bounce.dispose();
    super.dispose();
  }

  void _tap() {
    _flash.forward(from: 0); // ui-spec §8: medallion flash on the tap
    widget.onTap();
  }

  @override
  Widget build(BuildContext context) {
    final ready = _ready(widget);
    final id = widget.unitId;
    final flashK = DisplaySettings.instance.value.reduceFlashing
        ? MedallionMotion.reducedFlash
        : 1.0;
    return GestureDetector(
      onTap: ready ? _tap : null,
      child: SizedBox(
        width: 92,
        height: 108 + tabRoom,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.topCenter,
          children: [
            Positioned(
              top: tabRoom,
              child: AnimatedBuilder(
                animation: _bounce,
                builder: (_, child) => Transform.translate(
                  key: const ValueKey('med-bounce'),
                  offset: Offset(
                    0,
                    _bounce.isAnimating
                        ? -MedallionMotion.liftAt(_bounce.value)
                        : 0,
                  ),
                  child: child,
                ),
                child: AnimatedBuilder(
                  animation: _glow,
                  builder: (_, child) {
                    final t = math.sin(_glow.value * math.pi * 2) * 0.5 + 0.5;
                    return Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: ready
                            ? [
                                BoxShadow(
                                  color: const Color(0xFFFFB43C)
                                      .withValues(alpha: 0.4 + 0.4 * t),
                                  blurRadius: 10 + 8 * t,
                                ),
                              ]
                            : null,
                      ),
                      child: child,
                    );
                  },
                  child: CustomPaint(
                    painter: _RingPainter(widget.energy.clamp(0, 1), ready),
                    child: Padding(
                      padding: const EdgeInsets.all(_RingPainter.ringInset),
                      child: ClipOval(
                        child: id == null
                            ? const ColoredBox(color: Color(0xFF241C38))
                            : ColorFiltered(
                                colorFilter: widget.dead
                                    ? const ColorFilter.matrix([
                                        0.3,
                                        0.3,
                                        0.3,
                                        0,
                                        0,
                                        0.3,
                                        0.3,
                                        0.3,
                                        0,
                                        0,
                                        0.3,
                                        0.3,
                                        0.3,
                                        0,
                                        0,
                                        0,
                                        0,
                                        0,
                                        1,
                                        0,
                                      ])
                                    : const ColorFilter.mode(
                                        Colors.transparent,
                                        BlendMode.dst,
                                      ),
                                child: Kit(
                                  Kit.built('tile_${id}_72'),
                                  width: 46,
                                  height: 46,
                                  fit: BoxFit.cover,
                                ),
                              ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            // The tap flash: white over the medallion, fading out.
            Positioned(
              top: tabRoom,
              child: IgnorePointer(
                child: AnimatedBuilder(
                  animation: _flash,
                  builder: (_, _) {
                    final a = _flash.isAnimating
                        ? (1 - _flash.value) *
                              MedallionMotion.flashPeak *
                              flashK
                        : 0.0;
                    return Container(
                      key: a > 0 ? const ValueKey('med-flash') : null,
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: cream.withValues(alpha: a),
                      ),
                    );
                  },
                ),
              ),
            ),
            if (ready)
              for (final (i, o) in sparkleOffsets.indexed)
                Positioned(
                  key: ValueKey('sparkle$i'),
                  left: 10 + o.dx,
                  top: tabRoom + o.dy,
                  child: AnimatedBuilder(
                    animation: _glow,
                    builder: (_, child) {
                      // Each star twinkles on its own phase of the glow loop.
                      final t = math.sin((_glow.value + i / 4) * math.pi * 2);
                      return Opacity(
                        opacity: 0.6 + 0.35 * t.abs(),
                        child: child,
                      );
                    },
                    child: Kit(Kit.built('star_on'), width: 9, height: 9),
                  ),
                ),
            if (ready)
              Positioned(
                top: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFC8352A),
                    border: Border.all(color: const Color(0xFFFFD25A)),
                    boxShadow: widget.highlight
                        ? const [BoxShadow(color: gold, blurRadius: 10)]
                        : null,
                  ),
                  child: PixText(widget.tapLabel, size: 11),
                ),
              ),
            // 92 × 30 plaque 71 below the medallion top: name, gold level,
            // and a 66 × 5 HP bar, centred as a column with a 4 px gap
            // (mockup 01 source).
            Positioned(
              top: tabRoom + 71,
              child: SizedBox(
                width: 92,
                height: 30,
                child: Stack(
                  children: [
                    Positioned.fill(child: Kit(Kit.built('plq_92x30'))),
                    Positioned.fill(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Long names shrink to stay 4 clear of the rim;
                          // the level keeps its size beside them (with the
                          // wide-phone text step a long name would otherwise
                          // squeeze the level number too).
                          SizedBox(
                            width: 84,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Flexible(
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: PixText(
                                      widget.label,
                                      size: 10,
                                      maxLines: 1,
                                    ),
                                  ),
                                ),
                                if (widget.level != null) ...[
                                  const SizedBox(width: 4),
                                  NumText(
                                    widget.level!,
                                    size: 8,
                                    color: gold,
                                    bold: true,
                                  ),
                                ],
                              ],
                            ),
                          ),
                          const SizedBox(height: 4),
                          Container(
                            width: 66,
                            height: 7,
                            color: ink,
                            padding: const EdgeInsets.all(1),
                            alignment: Alignment.centerLeft,
                            child: FractionallySizedBox(
                              widthFactor: widget.unitId == null
                                  ? 0
                                  : widget.hp.clamp(0, 1),
                              child: Container(
                                decoration: const BoxDecoration(
                                  color: leaf2,
                                  border: Border(
                                    top: BorderSide(color: leaf3, width: 2),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter(this.energy, this.ready);
  final double energy;
  final bool ready;

  /// Ring layers from the outside in, matching the mockup art
  /// (`med2_*.png`, 72 px): 2 ink, 3 gold (light on the top half), a 5 px
  /// Energy band (dark track; fill with a 1 px light edge), 3 ink, then the
  /// 46 px portrait.
  static const ringInset = 13.0;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width / 2;
    Paint fill(Color color) => Paint()
      ..color = color
      ..isAntiAlias = false;
    canvas.drawCircle(c, r, fill(ink));
    canvas.drawCircle(c, r - 2, fill(gold));
    canvas.drawArc(
      Rect.fromCircle(center: c, radius: r - 2),
      math.pi,
      math.pi,
      true,
      fill(const Color(0xFFFFF2B3)),
    );
    canvas.drawCircle(c, r - 5, fill(const Color(0xFF1F1A2E)));
    if (energy > 0) {
      final sweep = math.pi * 2 * energy;
      canvas.drawArc(
        Rect.fromCircle(center: c, radius: r - 5),
        -math.pi / 2,
        sweep,
        true,
        fill(ready ? const Color(0xFFFFF2B3) : const Color(0xFFBFE8FF)),
      );
      canvas.drawArc(
        Rect.fromCircle(center: c, radius: r - 6),
        -math.pi / 2,
        sweep,
        true,
        fill(ready ? gold : const Color(0xFF6FB2E0)),
      );
    }
    canvas.drawCircle(c, r - 10, fill(ink));
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.energy != energy || old.ready != ready;
}

import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'kit.dart';
import 'settings_screen.dart';

/// A one-shot burst of the kit's four-point star (`star_on`, 9 × 9, drawn
/// 1:1 on whole UI units, rule 8) around a point: the "sparkles" of the
/// unlock moment (ui-spec §8, style guide §5 sparkle overlay). Each star
/// pops in at its own time and twinkles on 100 ms frames, then the burst
/// clears, so the settled frame is empty.
///
/// Display settings (ui-spec §8, §9; style guide §5): Reduce flashing
/// halves the stars and stops the twinkle (they hold steady); Battery saver
/// halves the stars.
class SparkleBurst extends StatefulWidget {
  const SparkleBurst({
    super.key,
    this.count = 8,
    this.radius = 56,
    this.delay = Duration.zero,
    this.seed = 7,
  });

  /// Stars at full settings.
  final int count;

  /// How far from the centre the stars land, in UI units.
  final double radius;

  /// Wait before the first star.
  final Duration delay;

  /// Fixes the star layout (deterministic for goldens and tests).
  final int seed;

  /// The burst after [delay].
  static const duration = Duration(milliseconds: 900);

  /// Twinkle frame (style guide §5 sparkle overlay: 100 ms frames).
  static const frameMs = 100;

  /// Star art size in UI units.
  static const starSize = 9.0;

  /// Stars drawn for [count] under [d].
  static int countFor(int count, DisplaySettings d) {
    var n = count;
    if (d.batterySaver) n = (n / 2).ceil();
    if (d.reduceFlashing) n = (n / 2).ceil();
    return n;
  }

  @override
  State<SparkleBurst> createState() => _SparkleBurstState();
}

class _Star {
  const _Star(this.dx, this.dy, this.start, this.life, this.phase);
  final double dx;
  final double dy;
  final double start; // 0..1 of the burst
  final double life; // 0..1 of the burst
  final int phase;
}

class _SparkleBurstState extends State<SparkleBurst>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: widget.delay + SparkleBurst.duration,
  )..forward();

  late final List<_Star> _stars = _layout(widget.count);

  List<_Star> _layout(int n) {
    final r = math.Random(widget.seed);
    return [
      for (var i = 0; i < n; i++)
        () {
          final a = (i / n) * math.pi * 2 + r.nextDouble() * 0.6;
          final d = widget.radius * (0.55 + 0.45 * r.nextDouble());
          return _Star(
            (math.cos(a) * d).roundToDouble(),
            (math.sin(a) * d).roundToDouble(),
            0.5 * i / n,
            0.4 + 0.1 * r.nextDouble(),
            r.nextInt(2),
          );
        }(),
    ];
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<DisplaySettings>(
    valueListenable: DisplaySettings.instance,
    builder: (context, d, _) {
      final n = SparkleBurst.countFor(widget.count, d);
      final twinkle = !d.reduceFlashing;
      return AnimatedBuilder(
        animation: _c,
        builder: (context, _) {
          final total = _c.duration!.inMicroseconds;
          final now = _c.value * total;
          final t =
              (now - widget.delay.inMicroseconds) /
              SparkleBurst.duration.inMicroseconds;
          const half = SparkleBurst.starSize / 2;
          final shown = <Widget>[];
          if (t > 0 && t < 1) {
            // Spread the shown stars over the whole layout.
            for (var k = 0; k < n; k++) {
              final s = _stars[(k * _stars.length) ~/ n];
              final local = t - s.start;
              if (local < 0 || local > s.life) continue;
              final frame =
                  (local * SparkleBurst.duration.inMilliseconds) ~/
                  SparkleBurst.frameMs;
              if (twinkle && (frame + s.phase).isOdd) continue;
              shown.add(
                Positioned(
                  key: ValueKey('sparkle.$k'),
                  left: s.dx - half.floorToDouble(),
                  top: s.dy - half.floorToDouble(),
                  child: Kit(
                    Kit.built('star_on'),
                    width: SparkleBurst.starSize,
                    height: SparkleBurst.starSize,
                  ),
                ),
              );
            }
          }
          return SizedBox(
            width: 0,
            height: 0,
            child: Stack(clipBehavior: Clip.none, children: shown),
          );
        },
      );
    },
  );
}

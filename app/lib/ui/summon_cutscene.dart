import 'dart:math' as math;

import 'package:flame/cache.dart';
import 'package:flutter/material.dart';
import 'package:pl_content/pl_content.dart';

import '../audio/audio_service.dart';
import '../battle/vfx.dart';
import '../core/boot.dart';
import '../core/haptics.dart';
import 'kit.dart';

/// The summon haptic for a revealed pull (art/audio.md §7): Demigod, God
/// and Primordial by tier; a shiny below Demigod gets the shiny tick. A
/// shiny Demigod or better keeps its tier's (stronger) pulse: only one
/// haptic plays per 100 ms. [primordialTier] is the top tier in
/// gacha.json `tier_rates`.
void playSummonHaptic(
  int tier, {
  required int primordialTier,
  bool shiny = false,
}) {
  final e = tier >= primordialTier
      ? HapticEvent.summonPrimordial
      : tier == primordialTier - 1
      ? HapticEvent.summonGod
      : tier == primordialTier - 2
      ? HapticEvent.summonDemigod
      : shiny
      ? HapticEvent.summonShiny
      : null;
  if (e != null) Haptics.instance.play(e);
}

/// Rare-pull cutscene for a God or Primordial (GDD §6 summons, ui-spec §6.6
/// "Rare-pull cutscenes"). Built from the unit's 256 px showcase, its realm
/// background (`cutscene.bg`) and its signature effect pack
/// (`cutscene.signature_vfx`); the light effects are drawn by the engine.
///
/// Taps: nothing for the first `skipAfterS` seconds (gacha.json
/// `cutscenes.skip_after_s`), then a tap jumps to the name plate; a tap on
/// the name plate continues ([onDone]). Runs at normal speed (outside battle).
class SummonCutscene extends StatefulWidget {
  const SummonCutscene({
    super.key,
    required this.unit,
    required this.shiny,
    required this.t,
    required this.skipAfterS,
    required this.onDone,
  });

  final UnitDef unit;
  final bool shiny;
  final Strings t;
  final double skipAfterS;
  final VoidCallback onDone;

  /// Seconds to the name plate (ui-spec §6.6: God about 6 s, Primordial
  /// about 8 s at 20 fps).
  static const godToPlate = 6.0;
  static const primordialToPlate = 8.0;

  /// The plate slides up 150 px over 5 frames; letters stamp one every
  /// 2 frames, then the stars pop one every 2 frames (ui-spec §6.6).
  static const frame = 0.05;
  static const plateSlide = 150.0;

  @override
  State<SummonCutscene> createState() => SummonCutsceneState();
}

class SummonCutsceneState extends State<SummonCutscene>
    with SingleTickerProviderStateMixin {
  late final bool primordial =
      (widget.unit.cutscene?.template ?? '') == 'primordial' ||
      widget.unit.tier >= 5;
  late final double toPlate = primordial
      ? SummonCutscene.primordialToPlate
      : SummonCutscene.godToPlate;
  late final String name = widget.t(widget.unit.nameKey).toUpperCase();
  late final int stars = primordial ? 5 : 4;

  /// Plate in (5 frames), name letters, then stars, 2 frames each.
  late final double plateAnim =
      SummonCutscene.frame * (5 + 2 * name.length + 2 * stars);
  late final double total = toPlate + plateAnim;

  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: (total * 1000).round()),
  )..forward();

  late final VfxLibrary _vfx = VfxLibrary(Images(prefix: 'assets/'));

  double get seconds => _c.value * total;

  /// The first flash (frame 0, in the true tier's colour, GDD §6 honesty):
  /// the cue sheet starts here (`summon_god` / `summon_primordial` and the
  /// Primordial's silent black frames follow its timings, art/audio.md
  /// §5.1), and the God / Primordial haptic plays.
  @override
  void initState() {
    super.initState();
    // Only with the engine up: the sheet schedules its stingers on timers.
    final audio = AudioService.instance;
    if (audio.ready) {
      audio.ui.playCutscene(
        primordial: primordial,
        shiny: widget.shiny,
        element: widget.unit.element,
        nameLength: name.length,
        stars: stars,
      );
    }
    Haptics.instance.play(
      primordial ? HapticEvent.summonPrimordial : HapticEvent.summonGod,
    );
  }

  /// True once the name plate is up (by time or by a skip tap).
  bool get atPlate => seconds >= toPlate;

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  void _tap() {
    if (atPlate) {
      widget.onDone();
    } else if (seconds >= widget.skipAfterS) {
      _c.value = 1;
    }
  }

  String get _showcase {
    final a = widget.unit.art;
    final p = widget.shiny ? (a.shinyShowcase ?? a.showcase) : a.showcase;
    return 'assets/${p ?? 'units/unit_${widget.unit.id}_256.png'}';
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _tap,
      child: ColoredBox(
        color: ink,
        // Q59 grid, 960 wide and 432–720 tall. The cutscene is composed on
        // a 960 × 540 stage centred on the grid (54 units off the top and
        // bottom of a 432 grid, where the plate still ends 14 above the
        // bottom edge); flashes fill the whole screen and "Tap" keeps to
        // the top-right corner.
        child: UiStage.grid(
          gridBuilder: (context, grid) => AnimatedBuilder(
            animation: _c,
            builder: (context, _) => _frame(grid, seconds),
          ),
        ),
      ),
    );
  }

  Widget _frame(UiGrid grid, double s) {
    final w = grid.width;
    final oy = (grid.height - 540) / 2;
    final cut = widget.unit.cutscene;
    final tierColor = primordial ? _violet : gold;
    // Beats (GDD §6): God — rune circle, orb, beam, signature, eye cut-in,
    // impact reveal, plate. Primordial — drain, heartbeats, signature with
    // cracks, shatter, eyes, crescent split, reveal, slam, plate.
    final sig = primordial ? (1.6, 4.4) : (3.0, 4.4);
    final eyes = primordial ? (4.9, 5.7) : (4.4, 5.2);
    final reveal = primordial ? 5.7 : 5.2;
    final shown = s >= reveal;
    final bgOn = (s >= sig.$1 && s < sig.$2 && !primordial) || shown;
    final bob = math.sin(s * math.pi) * 3;
    final pop = shown ? _ease(((s - reveal) / 0.3).clamp(0.0, 1.0)) : 0.0;
    final scale = 1.3 - 0.3 * pop;
    final top = primordial ? -8.0 : -24.0;
    final colour = primordial ? ((s - reveal) / 0.7).clamp(0.0, 1.0) : 1.0;
    final stage = Stack(
      clipBehavior: Clip.none,
      children: [
        if (bgOn && cut != null)
          Positioned(
            left: (w - 1200) / 2,
            top: 0,
            child: Opacity(
              opacity: shown ? colour : 0.8,
              child: Kit(
                'assets/backgrounds/${cut.bg}.png',
                width: 1200,
                height: 540,
              ),
            ),
          ),
        Positioned.fill(
          child: CustomPaint(
            painter: _CutscenePainter(
              s: s,
              w: w,
              primordial: primordial,
              tierColor: tierColor,
              sig: sig,
              reveal: reveal,
              vfx: _vfx,
              sigPack: cut?.signatureVfx,
              shiny: widget.shiny && shown,
            ),
          ),
        ),
        if (s >= eyes.$1 && s < eyes.$2 && cut?.eyeBand != null)
          _eyeBand(w, s - eyes.$1, cut!.eyeBand!),
        if (shown)
          Positioned(
            left: (w - 512) / 2,
            top: top + bob,
            child: Transform.scale(
              scale: scale,
              filterQuality: FilterQuality.none,
              child: Kit(_showcase, width: 512, height: 512),
            ),
          ),
        if (primordial && s >= 6.6 && s < toPlate) _slam(w, s - 6.6),
        if (atPlate) ..._plate(w, s - toPlate),
      ],
    );
    return Stack(
      clipBehavior: Clip.hardEdge,
      children: [
        Positioned(
          key: const ValueKey('cutscene_stage'),
          left: 0,
          top: oy,
          width: w,
          height: 540,
          child: stage,
        ),
        if (s < 0.15 || (shown && s - reveal < 0.15))
          Positioned.fill(
            child: ColoredBox(
              color: (s < 0.15 ? tierColor : cream).withValues(alpha: 0.8),
            ),
          ),
        if (s >= widget.skipAfterS && (s * 2).floor().isEven)
          Positioned(
            right: 20,
            top: 20,
            child: PixText(widget.t('summon.cut.tap'), size: 13),
          ),
      ],
    );
  }

  /// Eye cut-in: a band of the showcase (`cutscene.eye_band`, 256 px space)
  /// at ×4 slides in across the frozen frame.
  Widget _eyeBand(double w, double s, List<int> band) {
    const k = 4.0;
    final bw = (band[2] - band[0]) * k;
    final bh = (band[3] - band[1]) * k;
    final slide = (1 - (s / 0.2).clamp(0.0, 1.0)) * w;
    return Positioned(
      left: 0,
      top: 220 - bh / 2,
      width: w,
      height: bh,
      child: ClipRect(
        child: Stack(
          clipBehavior: Clip.hardEdge,
          children: [
            const Positioned.fill(child: ColoredBox(color: ink)),
            Positioned(
              left: (w - bw) / 2 - band[0] * k + slide,
              top: -band[1] * k,
              child: Kit(_showcase, width: 256 * k, height: 256 * k),
            ),
          ],
        ),
      ),
    );
  }

  Widget _slam(double w, double s) => Positioned(
    left: 0,
    width: w,
    top: 240,
    child: Center(
      child: Transform.scale(
        scale: 1 + 0.6 * (1 - (s / 0.15).clamp(0.0, 1.0)),
        child: PixText(
          widget.t('summon.cut.primordial'),
          size: 48,
          color: _violet,
        ),
      ),
    ),
  );

  /// Name plate (ui-spec §6.6): 520 × 112, centred at y 416, sliding up
  /// 150 px over 5 frames; tier at +24, name at +56, title at +88; stars on
  /// the top edge.
  List<Widget> _plate(double w, double s) {
    const f = SummonCutscene.frame;
    final slide =
        (1 - (s / (5 * f)).clamp(0.0, 1.0)) * SummonCutscene.plateSlide;
    final top = 416 - 56 + slide;
    final letters = ((s - 5 * f) / (2 * f)).floor().clamp(0, name.length);
    final shown = ((s - 5 * f - 2 * f * name.length) / (2 * f)).floor().clamp(
      0,
      stars,
    );
    final t = widget.t;
    final tier = [
      t(primordial ? 'summon.cut.primordial' : 'summon.cut.god'),
      if (widget.shiny) t('summon.cut.shiny'),
    ].join(' · ');
    final tierColor = widget.shiny
        ? _ice
        : primordial
        ? _violet
        : gold;
    Widget line(double y, double h, Widget child) => Positioned(
      left: (w - 520) / 2,
      width: 520,
      top: top + y - h / 2,
      height: h,
      child: Center(child: child),
    );
    const star = 36.0; // star_on is 9 px: ×4 (whole-number scaling)
    final starsW = stars * star + (stars - 1) * 4;
    return [
      Positioned(
        key: const ValueKey('cutscene_plate'),
        left: (w - 520) / 2,
        top: top,
        child: Container(
          width: 520,
          height: 112,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: [0.5, 0.5],
              colors: [Color(0xFF1B2350), Color(0xFF151A3C)],
            ),
            border: Border.all(color: ink, width: 2),
          ),
          foregroundDecoration: BoxDecoration(
            border: Border.all(color: const Color(0xFFD4A02A), width: 4),
          ),
        ),
      ),
      line(24, 20, PixText(tier, size: 16, color: tierColor)),
      line(56, 36, NumText(name.substring(0, letters), size: 32, bold: true)),
      line(
        88,
        20,
        PixText(t('unit.${widget.unit.id}.title'), size: 16, upper: false),
      ),
      for (var i = 0; i < shown; i++)
        Positioned(
          left: (w - starsW) / 2 + i * (star + 4),
          top: top - star / 2,
          child: Kit(Kit.built('star_on'), width: star, height: star),
        ),
    ];
  }
}

const _violet = Color(0xFFC98CE8);
const _ice = Color(0xFFBFE8FF);

double _ease(double p) => 1 - math.pow(1 - p, 3).toDouble();

/// Light effects drawn by the engine (no generated art), no smoothing.
class _CutscenePainter extends CustomPainter {
  _CutscenePainter({
    required this.s,
    required this.w,
    required this.primordial,
    required this.tierColor,
    required this.sig,
    required this.reveal,
    required this.vfx,
    required this.sigPack,
    required this.shiny,
  });

  final double s;
  final double w;
  final bool primordial;
  final Color tierColor;
  final (double, double) sig;
  final double reveal;
  final VfxLibrary vfx;
  final String? sigPack;
  final bool shiny;

  Paint _p(Color c, {double stroke = 0}) => Paint()
    ..color = c
    ..isAntiAlias = false
    ..style = stroke > 0 ? PaintingStyle.stroke : PaintingStyle.fill
    ..strokeWidth = stroke;

  @override
  void paint(Canvas canvas, Size size) {
    final cx = w / 2;
    if (primordial) {
      _primordial(canvas, cx);
    } else {
      _god(canvas, cx);
    }
    if (s >= sig.$1 && s < sig.$2) _signature(canvas, cx);
    if (s >= reveal && s < reveal + 0.6) {
      // Shockwave ring at the impact reveal.
      final p = (s - reveal) / 0.6;
      canvas.drawCircle(
        Offset(cx, 300),
        60 + 400 * p,
        _p(cream.withValues(alpha: 1 - p), stroke: 4),
      );
    }
    if (shiny) _glints(canvas, cx);
  }

  void _god(Canvas canvas, double cx) {
    const floor = 420.0;
    if (s < 1.0) {
      // Rune circle draws itself; gold motes spiral in.
      final p = s / 1.0;
      final rect = Rect.fromCenter(
        center: Offset(cx, floor),
        width: 360,
        height: 90,
      );
      canvas.drawArc(
        rect,
        -math.pi / 2,
        2 * math.pi * p,
        false,
        _p(tierColor, stroke: 3),
      );
      canvas.drawArc(
        rect.deflate(16),
        math.pi / 2,
        2 * math.pi * p,
        false,
        _p(tierColor.withValues(alpha: 0.6), stroke: 2),
      );
      for (var i = 0; i < 16; i++) {
        final a = i / 16 * 2 * math.pi + s * 4;
        final r = 220 * (1 - p) + 20;
        canvas.drawRect(
          Rect.fromCenter(
            center: Offset(
              cx + math.cos(a) * r,
              floor - 60 + math.sin(a) * r * 0.4,
            ),
            width: 4,
            height: 4,
          ),
          _p(tierColor),
        );
      }
    } else if (s < 2.0) {
      // Orb gathers power under focus lines.
      final p = (s - 1.0) / 1.0;
      final shake = math.sin(s * 80) * 3 * p;
      final c = Offset(cx + shake, floor - 40);
      for (var i = 0; i < 24; i++) {
        final a = i / 24 * 2 * math.pi;
        canvas.drawLine(
          c + Offset(math.cos(a), math.sin(a)) * 600,
          c + Offset(math.cos(a), math.sin(a)) * (260 - 120 * p),
          _p(cream.withValues(alpha: 0.35), stroke: 2),
        );
      }
      canvas.drawCircle(c, 12 + 30 * p, _p(tierColor));
      canvas.drawCircle(c, 6 + 16 * p, _p(cream));
    } else if (s < 3.0) {
      // A living beam of light launches skyward; white floods down.
      final p = (s - 2.0) / 0.8;
      final topY = floor - (floor + 20) * p.clamp(0.0, 1.0);
      for (final (half, c) in [
        (36.0, tierColor),
        (22.0, const Color(0xFFFFF2B3)),
        (10.0, cream),
      ]) {
        final wave = math.sin(s * 30) * 4;
        canvas.drawRect(
          Rect.fromLTRB(cx - half - wave, topY, cx + half + wave, floor),
          _p(c),
        );
      }
      for (var i = 0; i < 6; i++) {
        final y = floor - ((s * 900 + i * 90) % (floor - topY + 1));
        canvas.drawRect(
          Rect.fromCenter(center: Offset(cx, y), width: 110, height: 6),
          _p(cream.withValues(alpha: 0.7), stroke: 2),
        );
      }
      if (s > 2.8) {
        final f = (s - 2.8) / 0.2;
        canvas.drawRect(Rect.fromLTWH(0, 0, w, 540 * f), _p(cream));
      }
    }
  }

  void _primordial(Canvas canvas, double cx) {
    if (s < 1.6) {
      // Colour drains, then two silent violet heartbeats.
      for (final at in const [0.8, 1.3]) {
        final p = (s - at) / 0.3;
        if (p >= 0 && p <= 1) {
          canvas.drawCircle(
            Offset(cx, 270),
            80 + 220 * p,
            _p(tierColor.withValues(alpha: 0.5 * (1 - p)), stroke: 12),
          );
        }
      }
    } else if (s < 4.4) {
      // Violet void behind the signature; the glass cracks in three bursts.
      canvas.drawRect(
        Rect.fromLTWH(0, 0, w, 540),
        _p(const Color(0xFF2A1240).withValues(alpha: 0.7)),
      );
      final rnd = math.Random(7);
      for (final at in const [3.4, 3.7, 4.0]) {
        if (s < at) break;
        for (var i = 0; i < 6; i++) {
          final a = rnd.nextDouble() * 2 * math.pi;
          final r = 120 + rnd.nextDouble() * 260;
          canvas.drawLine(
            Offset(cx, 270),
            Offset(cx + math.cos(a) * r, 270 + math.sin(a) * r),
            _p(tierColor, stroke: 2),
          );
        }
      }
    } else if (s < 4.9) {
      // The frame shatters into shards over the void.
      final p = (s - 4.4) / 0.5;
      final rnd = math.Random(11);
      for (var i = 0; i < 28; i++) {
        final a = rnd.nextDouble() * 2 * math.pi;
        final r = 40 + p * (300 + rnd.nextDouble() * 300);
        final c = Offset(cx + math.cos(a) * r, 270 + math.sin(a) * r);
        final path = Path()
          ..moveTo(c.dx, c.dy - 10)
          ..lineTo(c.dx + 12, c.dy + 8)
          ..lineTo(c.dx - 10, c.dy + 6)
          ..close();
        canvas.drawPath(path, _p(tierColor.withValues(alpha: 1 - p)));
      }
    } else if (s >= 5.7 && s < 6.4) {
      // A gold-and-violet crescent sweeps across and splits the screen.
      final p = (s - 5.7) / 0.7;
      final r = Rect.fromCenter(
        center: Offset(cx, 270),
        width: 900,
        height: 600,
      );
      canvas.drawArc(
        r,
        math.pi * 0.9,
        math.pi * 1.2 * p,
        false,
        _p(const Color(0xFFF2D065), stroke: 10),
      );
      canvas.drawArc(
        r.deflate(14),
        math.pi * 0.9,
        math.pi * 1.2 * p,
        false,
        _p(tierColor, stroke: 6),
      );
    }
  }

  /// The unit's own ultimate effect, ×1.5 (world grid on the UI grid),
  /// looping in its realm.
  void _signature(Canvas canvas, double cx) {
    final id = sigPack;
    if (id == null) return;
    final clip = vfx.pack(id)?.whole;
    if (clip == null) return;
    final ms = (s - sig.$1) * 1000;
    final frame = clip.durationMs > 0
        ? (ms % clip.durationMs) ~/ math.max(1, clip.frameMs)
        : 0;
    canvas.save();
    canvas.translate(cx, 470);
    canvas.scale(1.5);
    vfx.draw(canvas, clip, frame, 0, 0, paint: _p(cream));
    canvas.restore();
  }

  /// Shiny glimmer: four-point glints along the outline (GDD §6 shiny).
  void _glints(Canvas canvas, double cx) {
    const colours = [
      cream,
      Color(0xFFBFE8FF),
      Color(0xFFFFB3D9),
      Color(0xFFF2D065),
      Color(0xFFA8F0D0),
    ];
    final rnd = math.Random(3);
    for (var i = 0; i < 24; i++) {
      final a = rnd.nextDouble() * 2 * math.pi;
      final c = Offset(
        cx + math.cos(a) * (150 + rnd.nextDouble() * 60),
        250 + math.sin(a) * (180 + rnd.nextDouble() * 40),
      );
      final k = 3 + 5 * (0.5 + 0.5 * math.sin(s * 6 + i));
      final paint = _p(colours[i % colours.length]);
      canvas.drawRect(
        Rect.fromCenter(center: c, width: 2, height: k * 2),
        paint,
      );
      canvas.drawRect(
        Rect.fromCenter(center: c, width: k * 2, height: 2),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_CutscenePainter old) => old.s != s;
}

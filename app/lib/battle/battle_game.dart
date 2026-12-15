import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flame/cache.dart';
import 'package:flame/game.dart';
import 'package:flutter/painting.dart';
import 'package:pl_sim/pl_sim.dart';

import '../ui/kit.dart' show UiGrid, UiStage;
import '../ui/pixel_image.dart' show snapArtScale;
import '../ui/settings_screen.dart' show DamageNumbers, DisplaySettings;
import 'battle_runner.dart';
import 'motion.dart';
import 'vfx.dart';

/// Damage numbers and labels on the UI grid (ui-spec §3.5, mockup 01): the
/// world runs at a different scale, so they are drawn in UI units over it.
/// Silkscreen 16, crits 1.5× (24), a full 1-unit ink outline; they start
/// [gapUi] above the HP bar and rise [riseUi] while they fade.
abstract final class FloatStyle {
  static const numberUi = 16.0;
  static const critScale = 1.5;

  /// Buff / debuff labels (Pixelify, the old 8 world px = 12 UI units).
  static const labelUi = 12.0;
  static const riseUi = 12.0;

  /// From the HP bar top to the number's bottom (mockup 01: "612" and
  /// "2.5K" end about 20 units above their bars).
  static const gapUi = 20.0;

  /// The outline: 1 UI unit in the four directions (mockup `.ol`).
  static const outlineUi = 1.0;

  static double sizeOf(String kind) => switch (kind) {
    'crit' => numberUi * critScale,
    'buff' || 'debuff' => labelUi,
    _ => numberUi,
  };

  /// Whole UI units risen at [progress] (0..1).
  static double riseAt(double progress) =>
      (riseUi * progress.clamp(0.0, 1.0)).floorToDouble();

  /// Labels sit one number height above the numbers.
  static double gapOf(String kind) =>
      kind == 'buff' || kind == 'debuff' ? gapUi + numberUi : gapUi;

  /// Each step of a cluster sits one number (plus 2 units) higher.
  static double stackLift(String kind, int stack) => stack * (sizeOf(kind) + 2);

  /// Settings → Display → Damage numbers (ui-spec §3.5 "Off by setting",
  /// §6.14): On, Crits only or Off. Labels aren't damage numbers and stay.
  static bool shows(String kind, DamageNumbers setting) {
    if (kind == 'buff' || kind == 'debuff') return true;
    return switch (setting) {
      DamageNumbers.on => true,
      DamageNumbers.critsOnly => kind == 'crit',
      DamageNumbers.off => false,
    };
  }

  /// Number colours (style §9: white, gold crits, green heals, ice-blue
  /// shields; PL-49).
  static Color colorOf(String kind) => switch (kind) {
    'crit' => const Color(0xFFF2D065),
    'heal' => const Color(0xFF6BE36B),
    'shield' => const Color(0xFFBFE8FF),
    'dodge' => const Color(0xFFB8B8C8),
    'buff' => const Color(0xFFFFD25A),
    'debuff' => const Color(0xFFE05050),
    _ => const Color(0xFFFFFFFF),
  };
}

/// Shiny sparkles in battle (style §6): small four-point stars drifting up
/// around the sprite and twinkling, about one every 0.4 s, half behind and
/// half in front of it. Battery saver and reduce flashing halve them
/// (ui-spec §8; style §6), and reduce flashing stops the twinkle.
abstract final class ShinySparkle {
  static const everyMs = 400.0;
  static const lifeMs = 2000.0; // 5 alive at once (style §6: 4–6)
  static const risePx = 12.0;
  static const twinkleMs = 100.0;

  static double periodOf({required bool fewer}) =>
      fewer ? everyMs * 2 : everyMs;

  /// Sparkles alive at [viewMs].
  static int aliveAt(double viewMs, {required bool fewer}) {
    final p = periodOf(fewer: fewer);
    final last = (viewMs / p).floor();
    var n = 0;
    for (var i = last; i >= 0 && viewMs - i * p <= lifeMs; i--) {
      n++;
    }
    return n;
  }
}

/// The battle view (C1 §6): a 640 × 360 pixel-art world drawn at a whole-
/// number scale (style guide §2; CLAUDE.md rule 8). Extra width shows more
/// background. Static sprites with lunge, recoil, hit flash and death fade;
/// VFX packs at their anchors; status overlays; the ultimate's focus dim.
class BattleGame extends Game {
  BattleGame({required this.background, Images? images})
    : _images = images ?? Images(prefix: 'assets/') {
    vfxLib = VfxLibrary(_images);
  }

  static const worldW = 640.0;
  static const worldH = 360.0;

  /// UI-grid units per world pixel (540 / 360).
  static const uiPerWorld = UiStage.gridH / worldH;

  /// Contact shadow under every fighter: 68 × 9 UI units (ui-spec §3.5,
  /// mockup 01 `.gshadow`), ink at 50%.
  static const shadowUiW = 68.0;
  static const shadowUiH = 9.0;
  static const shadowColor = Color(0x800D0B14);

  String background;
  BattleRunner? runner;

  final Images _images;
  late final VfxLibrary vfxLib;
  final Map<String, ui.Image?> _cache = {};
  final Set<String> _loading = {};

  final Paint _px = Paint()..filterQuality = FilterQuality.none;

  /// Frames rendered and their total time, for the 60 fps check (M4).
  int frames = 0;
  double frameSeconds = 0;

  /// Device pixels per logical pixel; set by the host widget.
  double dpr = 1;

  /// Whole-number world scale in *physical* pixels (style guide §2: ×3 on a
  /// 1080-px-tall phone, ×2 on 720), whatever the screen density.
  ///
  /// The product is rounded before the floor: the logical height is the
  /// physical height divided by [dpr] (in single precision in Flame), so
  /// 1080 / 2.625 × 2.625 comes back as 1079.9999 and a plain floor gave
  /// ×2 on a 2400 × 1080 phone at density 2.625 (Galaxy A73).
  static int physicalScale(double logicalHeight, double dpr) => math.max(
    1,
    ((logicalHeight * dpr).roundToDouble() / worldH + 1e-9).floor(),
  );

  /// World pixels visible across the screen: 640 on 16:9, up to 800 on
  /// 20:9 (style guide §2); wider screens show the menu colour at the sides.
  static double viewWidth(Size logical, double dpr) =>
      logical.width * dpr / physicalScale(logical.height, dpr);

  /// Logical pixels per world pixel.
  double get scale => physicalScale(size.y, dpr) / dpr;

  /// Top-left of the 640 × 360 safe area in world units, snapped to whole
  /// physical pixels so sprites stay crisp.
  Offset get _origin {
    final kp = physicalScale(size.y, dpr).toDouble();
    final k = scale;
    double snap(double v) => (v * kp).roundToDouble() / kp;
    return Offset(
      snap((size.x / k - worldW) / 2),
      snap((size.y / k - worldH) / 2),
    );
  }

  /// Screen position of a world point (for HUD pieces placed over units).
  Offset worldToScreen(double x, double y) {
    final k = scale;
    final o = _origin;
    return Offset((x + o.dx) * k, (y + o.dy) * k);
  }

  ui.Image? _img(String path) {
    if (_cache.containsKey(path)) return _cache[path];
    if (_loading.add(path)) {
      _images
          .load(path)
          .then<void>(
            (i) => _cache[path] = i,
            onError: (Object _) => _cache[path] = null,
          );
    }
    return null;
  }

  static String spriteFor(Actor a) {
    switch (a.kind) {
      case ActorKind.unit:
      case ActorKind.helper:
        final shiny = a.snap?.shiny ?? false;
        return 'units/unit_${a.defId}${shiny ? '_shiny' : ''}.png';
      case ActorKind.boss:
        return 'bosses/boss_${a.defId.replaceAll('_boss', '')}.png';
      case ActorKind.minion:
        return 'enemies/enemy_chaos_monster.png';
      case ActorKind.enemy:
        return 'enemies/enemy_${a.defId}.png';
    }
  }

  /// Build with `--dart-define=PL_FPS_LOG=true` to print frame rate every
  /// 5 s (M4 performance check). Off in every normal build.
  static const _fpsLog = bool.fromEnvironment('PL_FPS_LOG');
  double _logT = 0;
  int _logFrames = 0;
  double _worstDt = 0;

  @override
  void update(double dt) {
    frames++;
    frameSeconds += dt;
    if (_fpsLog) {
      // Tap every ultimate as soon as it fills, so the check covers hit-stop,
      // the focus dim, friezes and ultimate effects.
      final sim = runner?.sim;
      if (sim != null) {
        for (final a in sim.squadUnits) {
          final slot = a.slot;
          if (slot != null && a.alive && a.energy >= 10000) {
            sim.tapUltimate(slot);
          }
        }
      }
      _logT += dt;
      _logFrames++;
      _worstDt = math.max(_worstDt, dt);
      if (_logT >= 5) {
        final r = runner;
        // ignore: avoid_print
        print(
          '[PL_FPS] ${(_logFrames / _logT).toStringAsFixed(1)} fps, '
          'worst ${(_worstDt * 1000).toStringAsFixed(1)} ms, '
          'vfx ${r?.vfx.length ?? 0}, shows ${r?.shows.length ?? 0}',
        );
        _logT = 0;
        _logFrames = 0;
        _worstDt = 0;
      }
    }
    runner?.update(dt);
  }

  @override
  void render(Canvas canvas) {
    final k = scale;
    final viewW = size.x / k;
    final viewH = size.y / k;
    final ox = _origin.dx;
    final oy = _origin.dy;
    final ds = DisplaySettings.instance.value;
    canvas.save();
    canvas.scale(k);
    canvas.translate(ox, oy);
    final screen = Rect.fromLTWH(-ox, -oy, viewW, viewH);
    final r = runner;
    // Crit camera shake: whole world pixels (style §5.1, C1 §6).
    if (r != null) {
      final (sx, sy) = r.shakeOffset(
        batterySaver: ds.batterySaver,
        reduceFlashing: ds.reduceFlashing,
      );
      if (sx != 0 || sy != 0) canvas.translate(sx, sy);
    }

    // Background: 800 × 360, centred on the 640 safe area.
    final bg = _img('backgrounds/$background.png');
    if (bg != null) {
      canvas.drawImage(bg, Offset((worldW - bg.width) / 2, 0), _px);
    } else {
      canvas.drawRect(screen, Paint()..color = const Color(0xFF1B1530));
    }

    if (r != null) {
      final dim = r.focusDim;
      final lit = dim > 0 ? r.lit : const <String>{};
      if (dim > 0) {
        canvas.drawRect(screen, Paint()..color = Color.fromRGBO(0, 0, 0, dim));
      }
      // Apep's Eclipse darkens the whole screen (vfx-list §6).
      if (r.sim.squadUnits.any((p) => p.hasStatus('darkness'))) {
        canvas.drawRect(screen, Paint()..color = const Color(0x66000000));
      }
      // The gold shaft falls on the caster (GDD §4.8); reduce flashing
      // softens it (ui-spec §9).
      for (final s in r.shows) {
        if (!s.spotlight) continue;
        final c = r.actor(s.casterId);
        if (c != null) _drawShaft(canvas, c, s.ageMs, ds.reduceFlashing);
      }
      final actors = <Actor>[
        ...r.sim.players.where(
          (a) => r.shownAlive(a) || a.kind == ActorKind.unit,
        ),
        if (r.sim.minion case final m? when r.shownAlive(m)) m,
        ...r.sim.enemies.where(
          (a) => r.shownAlive(a) || r.dying.containsKey(a.id),
        ),
      ]..sort((a, b) => a.y.compareTo(b.y));
      // Effect layers (style §5.2), depth-sorted with the fighters (owner
      // 2026-12-15): an effect's `behind` clip sits just under the fighters
      // on its feet line and its `front` clip just over them, so fighters
      // standing in front still cover it. Flights stay over everything.
      for (final (_, draw) in depthOrder(
        actors: [
          for (final a in actors)
            (
              a.y,
              () => _drawActor(
                canvas,
                r,
                a,
                dim > 0 && !lit.contains(a.id) ? dim : 0,
                ds,
              ),
            ),
        ],
        effects: [
          for (final v in [...r.vfx])
            if (!v.isFlight) (v.y, v),
        ],
        drawEffect: (v, over) => _drawVfxOne(canvas, r, v, over: over),
      )) {
        draw();
      }
      _drawVfx(canvas, r, over: true, ds: ds, flightsOnly: true);
      for (final a in actors) {
        if (a.alive) _drawIcons(canvas, r, a);
      }
      if (r.shows.any((s) => s.cracks)) _drawCracks(canvas, screen);
    }
    canvas.restore();
    if (r != null) {
      // HUD text over the world is laid out on Home's UI grid (the revised
      // Q59 tall stage: 540 tall, ×2 physical on a 1080-px-tall phone, 1200
      // wide on 20:9), so it matches the HUD around it. The world (×3) and
      // this grid agree: 360 world px = 540 units, 800 world px = 1200.
      final grid = UiGrid.fitTall(Size(size.x, size.y), dpr);
      final u = grid.scale;
      for (final f in r.floats) {
        if (FloatStyle.shows(f.kind, ds.damageNumbers)) {
          _drawFloat(canvas, r, f, u);
        }
      }
      final b = r.bossBanner;
      if (b != null) {
        _drawBossBanner(
          canvas,
          b,
          u,
          ds.reduceFlashing,
          bannerTopFor(grid.physicalScale),
        );
      }
    }
  }

  // ------------------------------------------------------------ actors

  final Paint _sprite = Paint()..filterQuality = FilterQuality.none;
  final Paint _overlayPaint = Paint()..filterQuality = FilterQuality.none;

  /// Pure-white silhouettes (style §5.1 "sprite drawn in #ffffff"), full
  /// and at the reduce-flashing strength (ui-spec §9).
  static const _white = ColorFilter.mode(Color(0xFFFFFFFF), BlendMode.srcIn);
  static const _whiteSoft = ColorFilter.mode(
    Color.fromRGBO(255, 255, 255, Motion.reducedFlash),
    BlendMode.srcIn,
  );

  static bool _still(Actor a) =>
      !a.alive ||
      a.hasStatus('petrify') ||
      a.hasStatus('freeze') ||
      a.hasStatus('stun');

  void _blit(Canvas canvas, ui.Image img, Rect dst, Paint p) =>
      canvas.drawImageRect(
        img,
        Rect.fromLTWH(0, 0, img.width.toDouble(), img.height.toDouble()),
        dst,
        p,
      );

  void _drawActor(
    Canvas canvas,
    BattleRunner r,
    Actor a,
    double dim,
    DisplaySettings ds,
  ) {
    final img = _img(spriteFor(a));
    final isPlayer = a.side == Side.player;
    // Through an ultimate pause fighters keep their look from before the
    // skill (Q63).
    final alive = r.shownAlive(a);
    final dead = !alive;
    final f = r.fx[a.id];
    // A new wave can reuse a fallen enemy's id: only the dead dissolve.
    final dyingMs = alive ? null : r.dying[a.id];
    // Engine motion (style §5.1): attack move + knockback, idle bob.
    // The ultimate caster's step forward in the pause (Q63); the caster
    // bobs on its own clock, at full pace through the slow motion (Q72).
    final offX = (f?.offsetX ?? 0) + (a.alive ? r.stepOf(a) : 0);
    final bob = _still(a)
        ? 0.0
        : Motion.bob(r.clockOf(a.id), Motion.phaseOf(a.id), boss: a.isBossLike);
    final w = img?.width.toDouble() ?? 64;
    final h = img?.height.toDouble() ?? 64;
    final x = (a.x + offX - w / 2).roundToDouble();
    // Fallen allies fade to grey and kneel (vfx-list §5).
    final kneel = dead && dyingMs == null ? 6.0 : 0.0;
    final y = (a.y - h + 8 + kneel + bob).roundToDouble();
    final alpha = dyingMs == null ? 1.0 : Motion.deathAlpha(dyingMs);
    if (alpha <= 0) return;
    // Contact shadow on the feet row (the sprites' feet sit 4 px above
    // their bottom edge, as in mockup 01); it stays on the ground.
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(
          (a.x + offX).roundToDouble(),
          (a.y + 8 - 4).roundToDouble() - 0.5,
        ),
        width: shadowUiW / uiPerWorld,
        height: shadowUiH / uiPerWorld,
      ),
      Paint()..color = shadowColor.withValues(alpha: 0.5 * alpha),
    );
    final shiny = a.snap?.shiny ?? false;
    final fewer = ds.batterySaver || ds.reduceFlashing;
    if (shiny && !dead) {
      _drawSparkles(
        canvas,
        r,
        a,
        x,
        y,
        w,
        h,
        behind: true,
        ds: ds,
        fewer: fewer,
      );
    }
    if (img != null) {
      // The 1-frame arrival squash: 2 px wider and shorter, feet planted,
      // whole pixels with nearest-neighbour (style §5.1).
      final sq = f != null && f.squashing ? Motion.squashPx : 0.0;
      final dst = Rect.fromLTWH(x - sq / 2, y + sq, w + sq, h - sq);
      final petrified = a.hasStatus('petrify');
      final glow = dead ? 0.0 : r.glowOf(a.id);
      if (glow > 0) {
        // It pulses at full pace through the slow motion (Q72).
        _drawGlow(
          canvas,
          img,
          dst,
          glow * alpha * r.glowPulse,
          ds.reduceFlashing,
        );
      }
      _sprite
        ..colorFilter = (dead && dyingMs == null) || petrified
            ? const ColorFilter.matrix(_grey)
            : null
        ..color = Color.fromRGBO(
          255,
          255,
          255,
          dead && dyingMs == null ? 0.6 : alpha,
        );
      _blit(canvas, img, dst, _sprite);
      final ultFlash = (r.flash[a.id] ?? 0) > 0;
      if ((f != null && f.flashing) || (!dead && ultFlash)) {
        _overlayPaint
          ..colorFilter = ds.reduceFlashing ? _whiteSoft : _white
          ..color = Color.fromRGBO(255, 255, 255, alpha);
        _blit(canvas, img, dst, _overlayPaint);
      }
      if (dim > 0) {
        _overlayPaint
          ..colorFilter = ColorFilter.mode(
            Color.fromRGBO(0, 0, 0, dim),
            BlendMode.srcATop,
          )
          ..color = const Color(0xFFFFFFFF);
        _blit(canvas, img, dst, _overlayPaint);
      }
    } else {
      canvas.drawRect(
        Rect.fromLTWH(a.x - 12.0, a.y - 40.0, 24, 40),
        Paint()
          ..color = isPlayer
              ? const Color(0xFF4A78D0)
              : const Color(0xFFB04040),
      );
    }
    if (shiny && !dead) {
      _drawSparkles(
        canvas,
        r,
        a,
        x,
        y,
        w,
        h,
        behind: false,
        ds: ds,
        fewer: fewer,
      );
    }
    if (dead) return;
    // HP bar: on the fighter's home spot, so it doesn't bob or dash.
    final max = r.sim.maxHpOf(a);
    final frac = max <= 0 ? 0.0 : (r.shownHp(a) / max).clamp(0.0, 1.0);
    final top = _barTop(a, (a.y - h + 8).roundToDouble());
    const bw = 34.0;
    final bx = (a.x - bw / 2).roundToDouble();
    canvas.drawRect(
      Rect.fromLTWH(bx - 1, top - 1, bw + 2, 5),
      Paint()..color = const Color(0xFF14101E),
    );
    canvas.drawRect(
      Rect.fromLTWH(bx, top, (bw * frac).roundToDouble(), 3),
      Paint()
        ..color = isPlayer ? const Color(0xFF5BD15B) : const Color(0xFFD94040),
    );
    if (a.shieldTotal > 0) {
      canvas.drawRect(
        Rect.fromLTWH(bx, top + 3, bw, 1),
        Paint()..color = const Color(0xFFE8E8F0),
      );
    }
  }

  /// The ultimate caster's glow (Q63): a gold rim one and two whole world
  /// pixels round the sprite's silhouette, behind it; reduce flashing
  /// softens it to 30% (ui-spec §9).
  static const glowColor = Color(0xFFFFD66E);
  final Paint _glowPaint = Paint()..filterQuality = FilterQuality.none;

  void _drawGlow(
    Canvas canvas,
    ui.Image img,
    Rect dst,
    double strength,
    bool reduce,
  ) {
    final s = strength * (reduce ? Motion.reducedFlash : 1.0);
    for (final (d, a) in const [(2.0, 0.45), (1.0, 1.0)]) {
      _glowPaint.colorFilter = ColorFilter.mode(
        glowColor.withValues(alpha: s * a),
        BlendMode.srcIn,
      );
      for (final o in [
        Offset(d, 0),
        Offset(-d, 0),
        Offset(0, d),
        Offset(0, -d),
      ]) {
        _blit(canvas, img, dst.shift(o), _glowPaint);
      }
    }
  }

  final Paint _sparkWhite = Paint()..color = const Color(0xFFFFFFFF);
  final Paint _sparkGold = Paint()..color = const Color(0xFFF2D065);
  final Paint _sparkIce = Paint()..color = const Color(0xFFBFE8FF);

  /// See [ShinySparkle]. Positions come from the sparkle's index and the
  /// actor's id, so nothing is stored or allocated per frame.
  void _drawSparkles(
    Canvas canvas,
    BattleRunner r,
    Actor a,
    double x,
    double y,
    double w,
    double h, {
    required bool behind,
    required DisplaySettings ds,
    required bool fewer,
  }) {
    final p = ShinySparkle.periodOf(fewer: fewer);
    // The fighter's own clock: an ultimate caster's sparkles keep full pace
    // through the slow motion (Q72).
    final t = r.clockOf(a.id) + Motion.phaseOf(a.id) * p;
    final last = (t / p).floor();
    for (var i = last; i >= 0; i--) {
      final age = t - i * p;
      if (age > ShinySparkle.lifeMs) break;
      if (i.isEven != behind) continue;
      final h1 = (i * 2654435761 + a.id.length * 97) & 0xffff;
      final sx = (x + 6 + (h1 % 1000) / 1000 * (w - 12)).roundToDouble();
      final sy0 = y + h * 0.25 + ((h1 >> 4) % 1000) / 1000 * h * 0.6;
      final sy = (sy0 - age / ShinySparkle.lifeMs * ShinySparkle.risePx)
          .roundToDouble();
      final big = !ds.reduceFlashing && (age ~/ ShinySparkle.twinkleMs).isEven;
      final arm = big ? 2.0 : 1.0;
      canvas.drawRect(Rect.fromLTWH(sx - arm, sy, arm, 1), _sparkGold);
      canvas.drawRect(Rect.fromLTWH(sx + 1, sy, arm, 1), _sparkGold);
      canvas.drawRect(Rect.fromLTWH(sx, sy - arm, 1, arm), _sparkIce);
      canvas.drawRect(Rect.fromLTWH(sx, sy + 1, 1, arm), _sparkIce);
      canvas.drawRect(Rect.fromLTWH(sx, sy, 1, 1), _sparkWhite);
    }
  }

  double _barTop(Actor a, double spriteY) => spriteY + (a.isBossLike ? 4 : 18);

  static const _grey = <double>[
    0.30, 0.59, 0.11, 0, 0, //
    0.30, 0.59, 0.11, 0, 0, //
    0.30, 0.59, 0.11, 0, 0, //
    0, 0, 0, 1, 0,
  ];

  /// Status icons centred above the HP bar, 2 px apart, newest on the right,
  /// bobbing 2 px on a 1 s cycle at battle speed (status_icons/README).
  void _drawIcons(Canvas canvas, BattleRunner r, Actor a) {
    final icons = <(String, int)>[]; // path, frames
    final seen = <String>{};
    for (final s in a.statuses) {
      final icon = switch (s.kind) {
        'stun' || 'freeze' || 'petrify' || 'death_roll' => 'icon_stun_8f',
        'silence' => 'icon_silence',
        'slow' => 'icon_slow',
        'buff' => 'icon_buff',
        'debuff' => s.stat == 'spd' ? 'icon_slow' : 'icon_debuff',
        _ => null,
      };
      if (icon != null && seen.add(icon)) {
        icons.add((icon, icon == 'icon_stun_8f' ? 8 : 1));
      }
    }
    if (icons.isEmpty) return;
    final img0 = _img(spriteFor(a));
    final h = img0?.height.toDouble() ?? 64;
    final spriteY = (a.y - h + 8).roundToDouble();
    final top = _barTop(a, spriteY);
    final bob = (math.sin(r.viewMs / 1000 * 2 * math.pi) > 0 ? -2.0 : 0.0);
    final sizes = <(ui.Image, int, double, double)>[];
    var total = 0.0;
    for (final (name, n) in icons) {
      final img = _img('vfx/status_icons/$name.png');
      if (img == null) continue;
      final fw = img.width / n;
      final fh = img.height.toDouble();
      // The stun stars strip is drawn at half size to sit over the bar.
      final dw = n > 1 ? fw / 2 : fw;
      final dh = n > 1 ? fh / 2 : fh;
      sizes.add((img, n, dw, dh));
      total += dw;
    }
    total += 2 * math.max(0, sizes.length - 1);
    var x = (a.x - total / 2).roundToDouble();
    for (final (img, n, dw, dh) in sizes) {
      final fw = img.width / n;
      final frame = n > 1 ? (r.viewMs ~/ 90) % n : 0;
      canvas.drawImageRect(
        img,
        Rect.fromLTWH(frame * fw, 0, fw, img.height.toDouble()),
        Rect.fromLTWH(x, top - 3 - dh + bob, dw, dh),
        _px,
      );
      x += dw + 2;
    }
  }

  // ------------------------------------------------------------ effects

  /// Projectile trail: a few whole-pixel specks behind it, fading
  /// (vfx-list §3); battery saver halves them (ui-spec §8).
  static const trailSpecks = 4;
  static const trailStepMs = 18.0;
  final Paint _trail = Paint();

  /// One effect layer: [over] false draws each pack's `behind` clip under
  /// the fighters; true draws `front` (or `whole`) and flights over them
  /// (style §5.2, packs' behind / front clips).
  /// Draw order for one frame: fighters by feet y, each effect's behind
  /// clip half a pixel above its feet line (under a fighter standing on
  /// it) and its front clip half a pixel below (over that fighter, under
  /// anyone further forward). Stable for ties.
  static List<(double, void Function())> depthOrder({
    required List<(double, void Function())> actors,
    required List<(double, VfxInstance)> effects,
    required void Function(VfxInstance v, bool over) drawEffect,
  }) {
    final list = <(double, int, void Function())>[
      for (final (i, (y, f)) in actors.indexed) (y, i, f),
      for (final (i, (y, v)) in effects.indexed) ...[
        (y - 0.5, actors.length + 2 * i, () => drawEffect(v, false)),
        (y + 0.5, actors.length + 2 * i + 1, () => drawEffect(v, true)),
      ],
    ]..sort((a, b) {
        final c = a.$1.compareTo(b.$1);
        return c != 0 ? c : a.$2.compareTo(b.$2);
      });
    return [for (final (y, _, f) in list) (y, f)];
  }

  void _drawVfx(
    Canvas canvas,
    BattleRunner r, {
    required bool over,
    required DisplaySettings ds,
    bool flightsOnly = false,
  }) {
    for (final v in [...r.vfx]) {
      if (v.delayMs > 0) continue;
      final pack = vfxLib.pack(v.packId);
      if (pack == null) continue;
      if (flightsOnly && !v.isFlight) continue;
      if (v.isFlight) {
        if (!over) continue;
        final clip = pack.projectile;
        if (clip == null) {
          r.finished(v);
          continue;
        }
        final t = (v.ageMs / v.flightMs).clamp(0.0, 1.0);
        final dx = v.toX! - v.x;
        final dy = v.toY! - v.y;
        final trail = v.trail;
        if (trail != null) {
          final n = ds.batterySaver ? trailSpecks ~/ 2 : trailSpecks;
          for (var i = 1; i <= n; i++) {
            final ti = (v.ageMs - i * trailStepMs) / v.flightMs;
            if (ti < 0) break;
            final s = i <= 1 ? 3.0 : (i <= 2 ? 2.0 : 1.0);
            _trail.color = trail.withValues(alpha: 0.7 * (1 - i / (n + 1)));
            canvas.drawRect(
              Rect.fromLTWH(
                (v.x + dx * ti - s / 2).roundToDouble(),
                (v.y + dy * ti - s / 2).roundToDouble(),
                s,
                s,
              ),
              _trail,
            );
          }
        }
        final angle = math.atan2(dy, dx);
        vfxLib.draw(
          canvas,
          clip,
          clip.cycleFrame(v.ageMs),
          v.x + dx * t,
          v.y + dy * t,
          paint: _px,
          angle: v.flipX ? angle - math.pi : angle,
          flipX: v.flipX,
        );
        continue;
      }
      _drawVfxOne(canvas, r, v, over: over);
    }
  }

  /// One placed (non-flight) effect's [over] or behind clip.
  void _drawVfxOne(
    Canvas canvas,
    BattleRunner r,
    VfxInstance v, {
    required bool over,
  }) {
    if (v.delayMs > 0) return;
    final pack = vfxLib.pack(v.packId);
    if (pack == null) return;
    final looping = v.loopWhile != null;
    final clip = over ? pack.over : pack.behind;
    if (over && clip == null) {
      r.finished(v);
      return;
    }
    if (clip == null || (!over && pack.over == pack.whole)) return;
    final int? f = looping
        ? (v.ageMs ~/ math.max(1, clip.frameMs)) % math.max(1, clip.frames)
        : clip.layerFrame(v.ageMs);
    if (over && !looping && v.ageMs >= pack.endMs) {
      r.finished(v);
      return;
    }
    if (f == null) return;
    vfxLib.draw(canvas, clip, f, v.x, v.y, paint: _px, flipX: v.flipX);
  }

  /// "the spotlight fades over 0.6 s" (style §5.1, Ultimate).
  static const shaftFadeMs = 600.0;

  /// Light-shaft strength at [ageMs] into the show; reduce flashing softens
  /// it to 30% (ui-spec §9).
  static double shaftAlpha(double ageMs, {bool reduce = false}) =>
      (1 - ageMs / shaftFadeMs).clamp(0.0, 1.0) *
      0.55 *
      (reduce ? Motion.reducedFlash : 1.0);

  void _drawShaft(Canvas canvas, Actor c, double ageMs, bool reduce) {
    final a = shaftAlpha(ageMs, reduce: reduce);
    final x = c.x.roundToDouble();
    canvas.drawRect(
      Rect.fromLTWH(x - 18, -40, 36, c.y + 48),
      Paint()..color = Color.fromRGBO(255, 214, 110, a * 0.6),
    );
    canvas.drawRect(
      Rect.fromLTWH(x - 8, -40, 16, c.y + 48),
      Paint()..color = Color.fromRGBO(255, 240, 190, a),
    );
  }

  /// Primordial ultimates crack the screen edges (GDD §4.8).
  void _drawCracks(Canvas canvas, Rect s) {
    final p = Paint()
      ..color = const Color(0xCCF6E7C1)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;
    final dark = Paint()
      ..color = const Color(0xCC1A1226)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    for (final path in _crackPaths(s)) {
      canvas.drawPath(path, dark);
      canvas.drawPath(path, p);
    }
  }

  static List<Path> _crackPaths(Rect s) {
    Path zig(Offset from, List<Offset> steps) {
      final p = Path()..moveTo(from.dx, from.dy);
      var cur = from;
      for (final d in steps) {
        cur += d;
        p.lineTo(cur.dx.roundToDouble(), cur.dy.roundToDouble());
      }
      return p;
    }

    return [
      zig(s.topLeft, const [Offset(14, 10), Offset(6, 18), Offset(16, 8)]),
      zig(s.topRight, const [Offset(-12, 12), Offset(-8, 16), Offset(-18, 6)]),
      zig(s.bottomLeft, const [
        Offset(12, -14),
        Offset(10, -6),
        Offset(6, -18),
      ]),
      zig(s.bottomRight, const [
        Offset(-16, -8),
        Offset(-6, -16),
        Offset(-14, -10),
      ]),
    ];
  }

  /// Top of an actor's sprite (alive pose).
  double _spriteTop(Actor a) {
    final h = _img(spriteFor(a))?.height.toDouble() ?? 64;
    return (a.y - h + 8).roundToDouble();
  }

  /// A damage number or label, in UI units over the world (see
  /// [FloatStyle]); snapped to whole physical pixels.
  void _drawFloat(Canvas canvas, BattleRunner r, FloatText f, double u) {
    final id = f.actorId;
    final a = id == null ? null : r.actor(id);
    if (a != null && a.alive) {
      f.anchorX = a.x;
      f.anchorY = _barTop(a, _spriteTop(a));
    }
    f.anchorX ??= f.x;
    f.anchorY ??= f.y;
    final color = f.color ?? FloatStyle.colorOf(f.kind);
    final fade = 1 - f.progress;
    final edge = const Color(0xFF0D0B14).withValues(alpha: fade);
    final o = FloatStyle.outlineUi * u;
    final label = f.isLabel;
    final tp = TextPainter(
      text: TextSpan(
        text: label ? f.text.toUpperCase() : f.text,
        style: TextStyle(
          fontFamily: label ? 'PixelifySans' : 'Silkscreen',
          fontWeight: label ? FontWeight.w600 : FontWeight.normal,
          // The pop (Q49) steps the font size in whole physical pixels, so
          // the text is re-rasterised crisp, never bitmap-scaled.
          fontSize:
              (FloatStyle.sizeOf(f.kind) * f.scale * u * dpr).roundToDouble() /
              dpr,
          height: 1,
          color: color.withValues(alpha: fade),
          shadows: [
            for (final d in [
              Offset(o, 0),
              Offset(-o, 0),
              Offset(0, o),
              Offset(0, -o),
            ])
              Shadow(color: edge, offset: d),
          ],
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    final at = worldToScreen(f.anchorX!, f.anchorY!);
    double snap(double v) => (v * dpr).roundToDouble() / dpr;
    final lift =
        FloatStyle.gapOf(f.kind) +
        FloatStyle.stackLift(f.kind, f.stack) +
        FloatStyle.riseAt(f.progress);
    tp.paint(
      canvas,
      Offset(snap(at.dx - tp.width / 2), snap(at.dy - lift * u - tp.height)),
    );
  }

  /// Boss banner, centre x on the UI grid, just under the Living Frieze's
  /// sky band (ui-spec §3.5: frieze at y 112–174): while warning, the
  /// strings §9.6 text on a dark plate with a blinking red rim (C2 §7
  /// MechanicWarn); when the move fires, a red banner (style §5.1 "Boss
  /// skill … with a red banner") for the show time, sliding in and out.
  static const bannerTopUi = 182.0;
  static const bannerHUi = 30.0;
  static const bannerPadUi = 14.0;
  static const bannerBlinkMs = 250.0;

  /// The banner's top on a grid of [physicalScale] px per unit: the frieze
  /// art (98 tall) draws at a whole physical scale, so it is 98 × k units
  /// tall (k 1.2 on 20:9); the banner keeps its place under it.
  static double bannerTopFor(double physicalScale) {
    final k = snapArtScale(physicalScale) / physicalScale;
    return (bannerTopUi + 98 * (k - 1)).roundToDouble();
  }

  void _drawBossBanner(
    Canvas canvas,
    BossBanner b,
    double u,
    bool reduce,
    double topUi,
  ) {
    final text = b.text;
    if (text == null || text.contains('{')) return; // needs a count we lack
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          fontFamily: 'PixelifySans',
          fontWeight: FontWeight.w600,
          fontSize: (FloatStyle.numberUi * u * dpr).roundToDouble() / dpr,
          height: 1,
          color: b.fired ? const Color(0xFFFFFFFF) : const Color(0xFFFF9A3C),
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    double snap(double v) => (v * dpr).roundToDouble() / dpr;
    final w = tp.width + 2 * bannerPadUi * u;
    final hh = bannerHUi * u;
    var top = topUi * u;
    if (b.fired) {
      // Slide down in, then up out (ShowTiming.slideMs).
      final inT = (b.ageMs / ShowTiming.slideMs).clamp(0.0, 1.0);
      final outT = ((ShowTiming.showMs - b.ageMs) / ShowTiming.slideMs).clamp(
        0.0,
        1.0,
      );
      top -= (1 - math.min(inT, outT)) * (hh + topUi * u);
    }
    final rect = Rect.fromLTWH(
      snap(size.x / 2 - w / 2),
      snap(top),
      snap(w),
      snap(hh),
    );
    final blinkOn = reduce || (b.ageMs ~/ bannerBlinkMs).isEven;
    canvas.drawRect(
      rect,
      Paint()
        ..color = b.fired ? const Color(0xFFA3261E) : const Color(0xE61F1A2E),
    );
    canvas.drawRect(
      rect.deflate(u / 2),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = u
        ..color = b.fired
            ? const Color(0xFF5C1414)
            : (blinkOn ? const Color(0xFFE0502A) : const Color(0xFF5C1414)),
    );
    tp.paint(
      canvas,
      Offset(
        snap(rect.center.dx - tp.width / 2),
        snap(rect.center.dy - tp.height / 2),
      ),
    );
  }
}

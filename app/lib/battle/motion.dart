import 'dart:math' as math;

/// Engine motion for the static sprites (style guide §5.1; GDD §12; C1 §6).
/// Units aren't frame-animated: the view fakes motion with whole-pixel
/// offsets. Everything here is presentation timing at 1x battle speed; the
/// runner feeds it battle-time ms, so 2x / 3x speed it up (vfx-list §0).
/// None of it reaches the simulation (C2 §2).
abstract final class Motion {
  /// "Dash to 24 px from the target in 120 ms" (style §5.1, Melee attack).
  static const dashGapPx = 24.0;
  static const dashMs = 120.0;

  /// "1-frame squash" on arrival: one 60 fps frame at 1x.
  static const squashMs = 1000.0 / 60;

  /// The squash, in whole sprite pixels (wider and shorter, feet planted).
  static const squashPx = 2.0;

  /// "slide back in 200 ms (ease)".
  static const returnMs = 200.0;

  /// "Lunge 8 px forward" (style §5.1, Ranged attack). The doc gives no
  /// lunge timing; it reuses the melee out / back timings so both read alike.
  static const lungePx = 8.0;

  /// "Bob 2 px up and down over 1.2 s … Bosses: 3 px over 2 s" (Idle).
  static const bobPx = 2.0;
  static const bobMs = 1200.0;
  static const bossBobPx = 3.0;
  static const bossBobMs = 2000.0;

  /// "60 ms white flash (sprite drawn in #ffffff), 4 px knockback" (Hit).
  static const flashMs = 60.0;
  static const knockbackPx = 4.0;

  /// Knockback out (with the flash) and its ease back; the doc gives only
  /// the distance.
  static const knockOutMs = 60.0;
  static const knockBackMs = 120.0;

  /// "3 white flashes over 300 ms, then a dissolve … over 400 ms" (Death).
  static const deathFlashes = 3;
  static const deathFlashMs = 300.0;
  static const dissolveMs = 400.0;
  static const deathMs = deathFlashMs + dissolveMs;

  /// "a 2 px screen shake for 120 ms" (Critical hit).
  static const shakePx = 2.0;
  static const shakeMs = 120.0;

  /// One shake step: the 120 ms run through 4 whole-pixel positions.
  static const shakeStepMs = 30.0;

  /// "Reduce flashing: ultimate flash at 30% strength" (ui-spec §9); the
  /// same strength for every white flash.
  static const reducedFlash = 0.30;

  /// Anticipation: a short pull-back away from the target before every
  /// dash or lunge. Q49 (owner 2026-12-14).
  static const anticipationMs = 60.0;
  static const anticipationPx = 3.0;

  /// Local hit-pause: the attacker's and target's poses hold on contact,
  /// 50 ms on a normal hit, 80 ms on a crit; the battle clock runs on.
  /// Q49 (owner 2026-12-14).
  static const hitPauseMs = 50.0;
  static const critPauseMs = 80.0;

  /// From the attack starting to the strike making contact.
  static const contactMs = anticipationMs + dashMs;

  /// The ultimate pause (owner, handoff-check Q63): the caster steps a few
  /// pixels forward over the start of the pause, eased in and out (Q72: no
  /// snap), and back after the skill fires over [returnMs].
  static const ultStepPx = 4.0;
  static const ultStepMs = 140.0;

  /// The caster's step (whole px, unsigned) [freezeAgeMs] into the pause,
  /// or [afterMs] after it ended.
  static double ultStep({required double freezeAgeMs, double afterMs = 0}) {
    if (afterMs <= 0) {
      final t = (freezeAgeMs / ultStepMs).clamp(0.0, 1.0);
      return (ultStepPx * _easeInOut(t)).roundToDouble();
    }
    if (afterMs >= returnMs) return 0;
    return (ultStepPx * (1 - _easeInOut(afterMs / returnMs))).roundToDouble();
  }

  /// The ultimate slow motion (owner, handoff-check Q72, refining Q63's
  /// hard stop, which read as lag): battle time eases down to
  /// [ultSlowScale] over [ultSlowInMs], holds, and eases back to full
  /// speed over [ultSlowOutMs]; the skill fires as the ease back starts.
  /// The scale never reaches 0, so nothing on screen ever stops.
  static const ultSlowScale = 0.1;
  static const ultSlowInMs = 80.0;
  static const ultSlowOutMs = 120.0;

  /// The ease back's length in a slow motion of [totalMs] (at most half).
  static double ultSlowOut(double totalMs) =>
      math.min(ultSlowOutMs, totalMs / 2);

  /// Where in a slow motion of [totalMs] the skill fires: the ease back's
  /// start.
  static double ultFireAt(double totalMs) => totalMs - ultSlowOut(totalMs);

  /// Battle-time scale [posMs] into a slow motion of [totalMs], easing down
  /// from [from] (1, or the scale a newer ultimate cut in at, so it never
  /// jumps): monotonic down, a hold at [ultSlowScale], monotonic up to 1.
  /// Smooth-stepped, so the speed changes without a visible kink.
  static double ultTimeScale(double posMs, double totalMs, {double from = 1}) {
    if (posMs >= totalMs) return 1;
    final top = math.max(from, ultSlowScale);
    final out = ultSlowOut(totalMs);
    final down = math.min(ultSlowInMs, totalMs - out);
    if (posMs < 0) return top;
    if (posMs < down) {
      return top - (top - ultSlowScale) * _smooth(posMs / down);
    }
    final up = totalMs - out;
    if (posMs < up) return ultSlowScale;
    return ultSlowScale + (1 - ultSlowScale) * _smooth((posMs - up) / out);
  }

  /// Smoothstep (0..1, clamped): eases the slow motion, the ultimate's
  /// glow and its dim in and out.
  static double smooth(double t) {
    final x = t.clamp(0.0, 1.0);
    return x * x * (3 - 2 * x);
  }

  static double _smooth(double t) => smooth(t);

  static double _easeOut(double t) => 1 - (1 - t) * (1 - t);
  static double _easeInOut(double t) =>
      t < 0.5 ? 2 * t * t : 1 - math.pow(-2 * t + 2, 2) / 2;

  /// Melee dash offset (world px along x, signed) at [ageMs] into the
  /// attack: out to [dist] by [dashMs], back to 0 by [dashMs] + [returnMs].
  /// [ageMs] < 0 means no dash. Whole pixels.
  static double dash(double ageMs, double dist) {
    if (ageMs < 0) return 0;
    if (ageMs < dashMs) {
      return (dist * _easeOut(ageMs / dashMs)).roundToDouble();
    }
    final back = ageMs - dashMs;
    if (back < returnMs) {
      return (dist * (1 - _easeInOut(back / returnMs))).roundToDouble();
    }
    return 0;
  }

  /// The arrival squash is on for one frame after the dash lands.
  static bool squash(double ageMs) =>
      ageMs >= dashMs && ageMs < dashMs + squashMs;

  /// Ranged lunge: [lungePx] forward and back, eased (not an on/off jump).
  static double lunge(double ageMs) => dash(ageMs, lungePx);

  /// Total time an attack moves the attacker.
  static const attackMs = anticipationMs + dashMs + returnMs;

  /// The whole attack move at [ageMs]: the anticipation pull-back (away
  /// from [forward], ±1), then the dash to [dist] (melee) or the
  /// [lungePx] lunge (ranged), then the slide back. Whole pixels.
  static double attack(
    double ageMs, {
    required double forward,
    required bool melee,
    double dist = 0,
  }) {
    if (ageMs < 0) return 0;
    final pull = -forward * anticipationPx;
    if (ageMs < anticipationMs) {
      return (pull * _easeOut(ageMs / anticipationMs)).roundToDouble();
    }
    final a = ageMs - anticipationMs;
    final to = melee ? dist : forward * lungePx;
    if (a < dashMs) {
      return (pull + (to - pull) * _easeOut(a / dashMs)).roundToDouble();
    }
    return dash(a, to);
  }

  /// Knockback away from the attacker, in whole px (0 → [knockbackPx] → 0).
  static double knockback(double ageMs) {
    if (ageMs < 0) return 0;
    if (ageMs < knockOutMs) {
      return (knockbackPx * _easeOut(ageMs / knockOutMs)).roundToDouble();
    }
    final back = ageMs - knockOutMs;
    if (back < knockBackMs) {
      return (knockbackPx * (1 - _easeInOut(back / knockBackMs)))
          .roundToDouble();
    }
    return 0;
  }

  static const hitMs = knockOutMs + knockBackMs;

  /// The hit flash is on for the first [flashMs].
  static bool flash(double ageMs) => ageMs >= 0 && ageMs < flashMs;

  /// Strength of a white flash (1, or 30% with reduce flashing).
  static double flashStrength({required bool reduceFlashing}) =>
      reduceFlashing ? reducedFlash : 1.0;

  /// Death: white on for the first half of each of 3 slots in 300 ms.
  static bool deathFlash(double ageMs) {
    if (ageMs < 0 || ageMs >= deathFlashMs) return false;
    final slot = deathFlashMs / deathFlashes;
    return (ageMs % slot) < slot / 2;
  }

  /// Sprite opacity while dying: 1 through the flashes, then a 400 ms
  /// dissolve in 4 hard steps (pixel art has no soft fades), then 0.
  static double deathAlpha(double ageMs) {
    if (ageMs < deathFlashMs) return 1;
    final t = (ageMs - deathFlashMs) / dissolveMs;
    if (t >= 1) return 0;
    return 1 - ((t * 4).floor() + 1) / 5;
  }

  /// Phase (0..1) for an actor's idle bob, stable for its id so units
  /// don't move in sync.
  static double phaseOf(String id) {
    var h = 17;
    for (final c in id.codeUnits) {
      h = (h * 31 + c) & 0x7fffffff;
    }
    return (h % 997) / 997;
  }

  /// Idle bob (world px, ≤ 0 = up) at [viewMs]: 0 → −px → 0 over the
  /// period, offset by [phase]. Whole pixels.
  static double bob(double viewMs, double phase, {bool boss = false}) {
    final px = boss ? bossBobPx : bobPx;
    final period = boss ? bossBobMs : bobMs;
    final a = 2 * math.pi * (viewMs / period + phase);
    return -(px * (1 - math.cos(a)) / 2).roundToDouble();
  }

  static const _shake = [(1, 0), (-1, 0), (0, 1), (0, -1)];

  /// Camera shake (C1 §6 CameraShake) in whole world px at [ageMs] after a
  /// crit; (0, 0) when off. Battery saver and reduce flashing turn it off
  /// (ui-spec §8, §9).
  static (double, double) shake(
    double ageMs, {
    bool batterySaver = false,
    bool reduceFlashing = false,
  }) {
    if (batterySaver || reduceFlashing) return (0, 0);
    if (ageMs < 0 || ageMs >= shakeMs) return (0, 0);
    final (x, y) = _shake[(ageMs ~/ shakeStepMs) % _shake.length];
    return (x * shakePx, y * shakePx);
  }
}

/// View-only motion state of one fighter (allocated once per actor).
class ActorFx {
  /// Battle ms since the current attack started (−1 = none).
  double attackAgeMs = -1;

  /// Signed dash distance for melee (ignored for a ranged lunge).
  double dashDist = 0;
  bool melee = true;

  /// +1 for the squad (attacks to the right), −1 for enemies.
  double forward = 1;

  /// Battle ms since the last hit landed (−1 = none) and its direction
  /// (+1 pushes right, −1 left). The flash runs on its own clock so a
  /// hit-pause never lengthens it past 60 ms.
  double hitAgeMs = -1;
  double flashAgeMs = -1;
  double hitDir = 0;

  /// Local hit-pause left (battle ms): the pose holds. Q49.
  double holdMs = 0;

  /// Battle ms since death (−1 = alive).
  double deathAgeMs = -1;

  void step(double ms) {
    if (flashAgeMs >= 0) {
      flashAgeMs += ms;
      if (flashAgeMs > Motion.flashMs) flashAgeMs = -1;
    }
    if (deathAgeMs >= 0 && deathAgeMs < 1e6) deathAgeMs += ms;
    var left = ms;
    if (holdMs > 0) {
      final used = math.min(holdMs, left);
      holdMs -= used;
      left -= used;
      if (left <= 0) return;
    }
    if (attackAgeMs >= 0) {
      attackAgeMs += left;
      if (attackAgeMs > Motion.attackMs) attackAgeMs = -1;
    }
    if (hitAgeMs >= 0) {
      hitAgeMs += left;
      if (hitAgeMs > Motion.hitMs) hitAgeMs = -1;
    }
  }

  /// Starts an attack move (anticipation, dash or lunge, return).
  void startAttack({required bool melee, double dist = 0}) {
    this.melee = melee;
    dashDist = dist;
    attackAgeMs = 0;
  }

  /// A hit landed from the [dir] side, with an optional local pause.
  void hit(double dir, {double pauseMs = 0}) {
    hitAgeMs = 0;
    flashAgeMs = 0;
    hitDir = dir;
    holdMs = math.max(holdMs, pauseMs);
  }

  /// Horizontal offset (whole world px) from the attack and knockback.
  double get offsetX =>
      Motion.attack(
        attackAgeMs,
        forward: forward,
        melee: melee,
        dist: dashDist,
      ) +
      Motion.knockback(hitAgeMs) * hitDir;

  bool get squashing =>
      melee && Motion.squash(attackAgeMs - Motion.anticipationMs);
  bool get flashing =>
      Motion.flash(flashAgeMs) || Motion.deathFlash(deathAgeMs);
}

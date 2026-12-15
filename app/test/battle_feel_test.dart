// Battle feel (style guide §5.1–5.2, vfx-list §0–§6, ui-spec §3.5 / §8 / §9,
// C2 §2 / §7, Q49): engine motion, contact timing, effects layering, boss
// banners and damage numbers. All presentation only.
import 'dart:convert';
import 'dart:io';
import 'dart:ui' show Color;

import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/battle/battle_game.dart';
import 'package:pantheon_legends/battle/battle_runner.dart';
import 'package:pantheon_legends/battle/motion.dart';
import 'package:pantheon_legends/battle/vfx.dart';
import 'package:pantheon_legends/ui/settings_screen.dart' show DamageNumbers;
import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';
import 'package:pl_sim/pl_sim.dart';

Future<Content> _content() =>
    Content.load((f) => File('assets/data/$f').readAsString());

SquadSnapshot _squad(Content c, {int level = 20}) => SquadBuilder(c).build({
  Slot.fl: UnitBuild('zeus', level: level),
  Slot.fr: UnitBuild('hoplite', level: level),
  Slot.bl: UnitBuild('medjay', level: level),
  Slot.br: UnitBuild('priestess', level: level),
});

BattleRunner _runner(
  Content c, {
  StageSpec? stage,
  int seed = 3,
  int lv = 20,
}) => BattleRunner(
  content: c,
  squad: _squad(c, level: lv),
  stage: stage ?? StageSpec.story(c, 1, 1),
  seed: U64(seed, seed * 31),
  auto: true,
  label: (k) => 'L:$k',
);

VfxPack _pack(String id) => VfxPack.parse(
  id,
  'vfx/$id/pack',
  jsonDecode(File('assets/vfx/$id/pack/manifest.json').readAsStringSync())
      as Map<String, dynamic>,
);

void main() {
  late Content c;
  setUpAll(() async => c = await _content());

  group('melee dash and ranged lunge (style §5.1)', () {
    test('dash reaches 24 px short of the target at 120 ms, back by 320', () {
      const dist = 100.0;
      expect(Motion.dash(0, dist), 0);
      expect(Motion.dash(Motion.dashMs, dist), dist);
      expect(Motion.dash(60, dist), inExclusiveRange(0, dist));
      expect(Motion.dash(Motion.dashMs + 100, dist), inExclusiveRange(0, dist));
      expect(Motion.dash(Motion.dashMs + Motion.returnMs, dist), 0);
      expect(Motion.dashMs + Motion.returnMs, 320);
      // Whole pixels all the way.
      for (var t = 0.0; t < 340; t += 7) {
        final v = Motion.dash(t, 77);
        expect(v, v.roundToDouble());
      }
    });

    test('the squash lasts one frame on arrival', () {
      expect(Motion.squash(Motion.dashMs - 1), isFalse);
      expect(Motion.squash(Motion.dashMs), isTrue);
      expect(Motion.squash(Motion.dashMs + Motion.squashMs), isFalse);
    });

    test('anticipation pulls back 3 px, then the strike lands (Q49)', () {
      const t = Motion.anticipationMs;
      final pull = Motion.attack(t - 1, forward: 1, melee: true, dist: 90);
      expect(pull, lessThan(0));
      expect(pull, greaterThanOrEqualTo(-Motion.anticipationPx));
      expect(
        Motion.attack(Motion.contactMs, forward: 1, melee: true, dist: 90),
        90,
      );
      expect(
        Motion.attack(Motion.attackMs, forward: 1, melee: true, dist: 90),
        0,
      );
    });

    test('a ranged lunge eases out to 8 px and back (no on/off jump)', () {
      final seen = <double>{};
      for (var t = 0.0; t <= Motion.attackMs; t += 5) {
        seen.add(Motion.attack(t, forward: -1, melee: false));
      }
      expect(seen, contains(-Motion.lungePx));
      expect(seen.length, greaterThan(4)); // in-between steps, not a jump
      expect(Motion.attack(Motion.attackMs, forward: -1, melee: false), 0);
    });
  });

  group('idle bob (style §5.1)', () {
    test('2 px over 1.2 s; bosses 3 px over 2 s; whole pixels', () {
      for (final boss in [false, true]) {
        final px = boss ? Motion.bossBobPx : Motion.bobPx;
        final period = boss ? Motion.bossBobMs : Motion.bobMs;
        var lo = 0.0, hi = -99.0;
        for (var t = 0.0; t < period; t += 10) {
          final v = Motion.bob(t, 0.3, boss: boss);
          expect(v, v.roundToDouble());
          // Periodic (rounding at a half-pixel edge may differ by 1 px).
          expect(
            (v - Motion.bob(t + period, 0.3, boss: boss)).abs(),
            lessThanOrEqualTo(1),
          );
          lo = v < lo ? v : lo;
          hi = v > hi ? v : hi;
        }
        expect(lo, -px);
        expect(hi, 0);
      }
    });

    test('each fighter bobs out of phase', () {
      final phases = {
        for (final id in ['p0', 'p1', 'p2', 'p3', 'e0', 'e1'])
          Motion.phaseOf(id),
      };
      expect(phases.length, 6);
      expect(phases.every((p) => p >= 0 && p < 1), isTrue);
    });
  });

  group('hit, death and shake timelines (style §5.1, ui-spec §9)', () {
    test('hit: 60 ms white flash, 4 px knockback that eases back', () {
      expect(Motion.flash(0), isTrue);
      expect(Motion.flash(59), isTrue);
      expect(Motion.flash(60), isFalse);
      expect(Motion.knockback(Motion.knockOutMs), Motion.knockbackPx);
      expect(Motion.knockback(Motion.hitMs), 0);
      expect(Motion.flashStrength(reduceFlashing: true), 0.3);
      expect(Motion.flashStrength(reduceFlashing: false), 1.0);
    });

    test('death: 3 flashes in 300 ms, then a 400 ms dissolve', () {
      var edges = 0;
      var was = false;
      for (var t = 0.0; t < 300; t += 1) {
        final on = Motion.deathFlash(t);
        if (on && !was) edges++;
        was = on;
      }
      expect(edges, Motion.deathFlashes);
      expect(Motion.deathFlash(300), isFalse);
      expect(Motion.deathAlpha(299), 1);
      expect(Motion.deathAlpha(400), lessThan(1));
      expect(Motion.deathAlpha(650), lessThan(Motion.deathAlpha(400)));
      expect(Motion.deathAlpha(700), 0);
    });

    test('crit shake: 2 px for 120 ms; off with battery saver or reduce '
        'flashing', () {
      final (x, y) = Motion.shake(10);
      expect(x.abs() + y.abs(), Motion.shakePx);
      expect(Motion.shake(120), (0.0, 0.0));
      expect(Motion.shake(10, batterySaver: true), (0.0, 0.0));
      expect(Motion.shake(10, reduceFlashing: true), (0.0, 0.0));
    });

    test('only crits start the shake', () {
      final r = _runner(c, seed: 5);
      var lastCritMs = -1e9;
      r.onEvents = (ev) {
        if (ev.any((e) => e is Hit && e.crit && !e.dot && !e.dodged)) {
          lastCritMs = r.viewMs;
        }
      };
      var shakes = 0;
      var prev = -1.0;
      for (var i = 0; i < 6000 && r.sim.result == null; i++) {
        r.update(1 / 60);
        final s = r.shakeAgeMs;
        if (s >= 0 && (prev < 0 || s < prev)) {
          shakes++;
          // A crit was dealt shortly before (its contact delay, at most
          // anticipation + dash or anticipation + flight, plus a frame).
          expect(r.viewMs - lastCritMs, lessThan(500));
        }
        prev = s;
      }
      expect(shakes, greaterThan(0));
    });

    test('a hit-pause holds the pose locally, not the battle clock (Q49)', () {
      final f = ActorFx()..hit(1, pauseMs: Motion.critPauseMs);
      f.step(Motion.critPauseMs - 10);
      expect(f.hitAgeMs, 0); // pose held
      expect(f.flashing, isFalse); // the 60 ms flash ran on
      f.step(20);
      expect(f.hitAgeMs, closeTo(10, 1e-9));
    });
  });

  group('contact timing (style §5.1, vfx-list §3)', () {
    test('a melee hit is queued until the dash arrives', () {
      final r = _runner(c, seed: 7);
      String? target;
      var floatsAtSwing = 0;
      r.onEvents = (ev) {
        if (target != null) return;
        for (final e in ev) {
          final a = e is Attack ? r.actor(e.actor) : null;
          if (e is Attack &&
              e.kind == AttackKind.basic &&
              a?.defId == 'hoplite' &&
              e.targets.isNotEmpty &&
              ev.any((h) => h is Hit && h.source == e.actor && !h.dot)) {
            target = e.targets.first;
            floatsAtSwing = r.floats.where((f) => f.actorId == target).length;
            expect(r.queuedHits, greaterThan(0));
          }
        }
      };
      for (var i = 0; i < 6000 && target == null; i++) {
        r.update(1 / 60);
      }
      expect(target, isNotNull);
      // Before contact: nothing shown on the target yet.
      r.update(Motion.contactMs / 2000);
      expect(r.floats.where((f) => f.actorId == target).length, floatsAtSwing);
      // After contact (anticipation + 120 ms): the number is up.
      for (var i = 0; i < 20; i++) {
        r.update(1 / 60);
      }
      expect(
        r.floats.where((f) => f.actorId == target).length,
        greaterThan(floatsAtSwing),
      );
    });

    test('projectiles cycle their frames in flight even when loop: false', () {
      final clip = _pack('proj_zeus_bolt').projectile!;
      expect(clip.loop, isFalse);
      expect(clip.cycleFrame(0), 0);
      expect(clip.cycleFrame(clip.frameMs.toDouble()), 1);
      expect(clip.cycleFrame(clip.frames * clip.frameMs.toDouble()), 0);
    });

    test('ranged basics fly a projectile with an element-colour trail', () {
      final r = _runner(c);
      VfxInstance? seen;
      for (var i = 0; i < 3000 && seen == null; i++) {
        r.update(1 / 60);
        seen = r.vfx.where((v) => v.isFlight).firstOrNull;
      }
      expect(seen, isNotNull);
      expect(seen!.trail, isNotNull);
      expect(elementColor.values, contains(seen.trail));
    });
  });

  group('effect layers (style §5.2)', () {
    test('packs with behind/front draw behind under, front over', () {
      final p = _pack('boss_bull_paw');
      expect(p.behind, isNotNull);
      expect(p.over!.name, 'front');
      final h = _pack('hit_flame');
      expect(h.behind, isNull);
      expect(h.over, same(h.whole));
    });

    test('clips keep their place on the shared timeline (start_frame)', () {
      final p = _pack('boss_apep_eclipse');
      final b = p.behind!;
      expect(b.startFrame, greaterThan(0));
      expect(b.layerFrame(0), isNull);
      expect(b.layerFrame(b.startFrame * b.frameMs.toDouble()), 0);
      expect(p.endMs, greaterThanOrEqualTo(p.over!.endMs));
    });
  });

  group('damage numbers (ui-spec §3.5, Q49)', () {
    test('On / Crits only / Off; labels always show', () {
      expect(FloatStyle.shows('dmg', DamageNumbers.on), isTrue);
      expect(FloatStyle.shows('dmg', DamageNumbers.critsOnly), isFalse);
      expect(FloatStyle.shows('crit', DamageNumbers.critsOnly), isTrue);
      expect(FloatStyle.shows('crit', DamageNumbers.off), isFalse);
      expect(FloatStyle.shows('heal', DamageNumbers.off), isFalse);
      expect(FloatStyle.shows('buff', DamageNumbers.off), isTrue);
    });

    test('shield-absorbed damage is ice-blue', () {
      expect(FloatStyle.colorOf('shield'), const Color(0xFFBFE8FF));
    });

    test('numbers pop from 1.4× to 1.0 in 100 ms, then rise 600 ms', () {
      final f = FloatText(0, 0, '12', 'dmg');
      expect(f.scale, 1.4);
      f.age = 0.05;
      expect(f.scale, inExclusiveRange(1.0, 1.4));
      expect(f.scale * 10, (f.scale * 10).roundToDouble()); // stepped
      f.age = 0.1;
      expect(f.scale, 1.0);
      expect(f.progress, 0);
      expect(f.life, closeTo(0.7, 1e-9));
      final l = FloatText(0, 0, 'ATK', 'buff');
      expect(l.scale, 1.0);
      expect(l.life, closeTo(0.8, 1e-9));
    });

    test('a burst of numbers on one fighter stacks upward', () {
      final r = _runner(c, seed: 9);
      var maxStack = 0;
      for (var i = 0; i < 8000 && r.sim.result == null; i++) {
        r.update(1 / 60);
        for (final f in r.floats) {
          if (f.stack > maxStack) maxStack = f.stack;
        }
      }
      expect(maxStack, greaterThan(0));
      expect(FloatStyle.stackLift('dmg', 2), 2 * (FloatStyle.numberUi + 2));
    });
  });

  test('the light shaft fades over 0.6 s; reduce flashing softens it', () {
    expect(BattleGame.shaftAlpha(0), greaterThan(0));
    expect(BattleGame.shaftAlpha(599), greaterThan(0));
    expect(BattleGame.shaftAlpha(600), 0);
    expect(
      BattleGame.shaftAlpha(0, reduce: true),
      closeTo(BattleGame.shaftAlpha(0) * 0.3, 1e-9),
    );
  });

  group('shiny sparkles (style §6)', () {
    test('about one every 0.4 s, 4–6 alive; halved with battery saver', () {
      final n = ShinySparkle.aliveAt(10000, fewer: false);
      expect(n, inInclusiveRange(4, 6));
      final half = ShinySparkle.aliveAt(10000, fewer: true);
      expect(half, lessThan(n));
      expect(half, greaterThanOrEqualTo(n ~/ 2));
    });
  });

  test('boss warning: banner text, ground markers, then the red banner', () {
    // The first Story act with a boss that warns.
    StageSpec? stage;
    for (final a in c.waves.acts.where((a) => a.chapter == 1)) {
      final s = StageSpec.story(c, 1, a.act);
      final warns = s.waves.any(
        (w) => w.slots.any(
          (sl) =>
              sl.boss != null &&
              (c.bossById[sl.boss]?.mechanics.any((m) => m.warnKey != null) ??
                  false),
        ),
      );
      if (warns) {
        stage = s;
        break;
      }
    }
    expect(stage, isNotNull);
    final r = _runner(c, stage: stage, lv: 30, seed: 2);
    var sawWarn = false, sawFire = false, sawMarker = false;
    for (var i = 0; i < 60000 && r.sim.result == null && !sawFire; i++) {
      r.update(1 / 60);
      if (r.sim.state == SimState.wiped) break;
      final b = r.bossBanner;
      if (b != null && !b.fired) {
        sawWarn = true;
        expect(b.warnKey, isNotNull);
        expect(b.text, 'L:${b.warnKey}');
        if (r.vfx.any((v) => v.packId == 'fx_warn_marker')) sawMarker = true;
      }
      if (b != null && b.fired) sawFire = true;
    }
    expect(sawWarn, isTrue);
    expect(sawFire, isTrue);
    // Kronos's Devour Time (ally.all) marks every ally; markers are only
    // skipped for random targets.
    expect(sawMarker || r.bossBanner?.mechanicId == 'death_roll', isTrue);
  });

  test('the renderer never changes the result (C2 §2)', () {
    final r = _runner(c, seed: 13);
    for (var i = 0; i < 400000 && r.sim.result == null; i++) {
      r.update(1 / 60);
      if (r.sim.state == SimState.wiped) r.sim.endRun();
    }
    final bare = BattleSim(
      content: c,
      squad: _squad(c),
      stage: StageSpec.story(c, 1, 1),
      seed: U64(13, 13 * 31),
      auto: true,
    );
    for (var i = 0; i < 400000 && bare.result == null; i++) {
      bare.advance(const Duration(milliseconds: 50));
      if (bare.state == SimState.wiped) bare.endRun();
    }
    final a = r.sim.result!, b = bare.result!;
    expect(a.outcome, b.outcome);
    expect(a.ticks, b.ticks);
    expect(a.kills, b.kills);
  });
}

// M4 battle view rules (C1 §6, C2 §2, combat §3.5, GDD §4.8, vfx-list).
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/painting.dart' show Size;
import 'package:pantheon_legends/battle/battle_game.dart';
import 'package:pantheon_legends/battle/battle_runner.dart';
import 'package:pantheon_legends/battle/motion.dart';
import 'package:pantheon_legends/ui/settings_screen.dart'
    show Cutins, DisplaySettings;
import 'package:pantheon_legends/ui/kit.dart' show UiStage;
import 'package:pantheon_legends/battle/vfx.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';
import 'package:pl_sim/pl_sim.dart';

Future<Content> _content() =>
    Content.load((f) => File('assets/data/$f').readAsString());

/// Zeus (God) front left with three Mortals, on Story 1-1, manual mode.
BattleRunner _runner(Content c, {bool auto = false, int seed = 3}) {
  final b = SquadBuilder(c);
  final squad = b.build({
    Slot.fl: const UnitBuild('zeus', level: 20),
    Slot.fr: const UnitBuild('hoplite', level: 20),
    Slot.bl: const UnitBuild('medjay', level: 20),
    Slot.br: const UnitBuild('priestess', level: 20),
  });
  return BattleRunner(
    content: c,
    squad: squad,
    stage: StageSpec.story(c, 1, 1),
    seed: U64(seed, seed * 31),
    auto: auto,
    label: (k) => 'L:$k',
  );
}

/// A one-wave stage holding Act 1-5's boss wave.
StageSpec _bossStage(Content c) {
  final act = c.waves.acts.firstWhere((a) => a.chapter == 1 && a.act == 5);
  final w = act.waves.firstWhere((w) => w.slots.any((s) => s.boss != null));
  return StageSpec(
    id: 'test_boss',
    mode: StageMode.story,
    chapter: 1,
    waves: [w],
  );
}

/// Steps until Zeus has a full bar, then taps him.
void _fillAndTap(BattleRunner r) {
  for (var i = 0; i < 20000; i++) {
    final z = r.sim.squadUnits.firstWhere((a) => a.slot == Slot.fl);
    if (z.energy >= 10000) break;
    r.update(1 / 60);
  }
  r.sim.tapUltimate(Slot.fl);
}

void main() {
  late Content c;
  setUpAll(() async => c = await _content());

  group('ultimate pause (handoff-check Q63; combat §3.5)', () {
    /// Steps until the cast is presented (the pause starts).
    UltShow untilCast(BattleRunner r) {
      for (var i = 0; i < 20000 && r.shows.isEmpty; i++) {
        r.update(1 / 60);
      }
      return r.shows.last;
    }

    test('every ultimate slows the battle 0.4 s at 1x (Q72): the sim waits '
        'and the view crawls until the skill fires as time eases back', () {
      final r = _runner(c);
      _fillAndTap(r);
      final s = untilCast(r);
      // A God's 0.3 s hit-stop is under the 0.4 s pause, which wins.
      expect(c.combat.constants.hitStopS['4']! * 1000, lessThan(400));
      expect(s.freezeMs, ShowTiming.ultPauseMs);
      expect(r.hitStopMs, closeTo(ShowTiming.ultPauseMs, 1e-6));
      expect(r.ultPaused, isTrue);
      final tick = r.sim.tick;
      // The skill hasn't fired yet: its hits wait, and the fighters keep
      // their look from before it (the sim has already hit).
      expect(s.targets, isEmpty);
      expect(r.sim.enemies.any((e) => r.shownHp(e) > e.hp), isTrue);
      for (final e in r.sim.enemies) {
        expect(r.shownHp(e), greaterThanOrEqualTo(e.hp));
      }
      // Up to the fire point (where the ease back starts): the sim waits,
      // the view keeps moving every frame, but slowly.
      final fireFrames = (s.fireAtMs / (1000 / 60)).floor();
      for (var i = 0; i < fireFrames; i++) {
        final view = r.viewMs;
        r.update(1 / 60);
        expect(r.viewMs, greaterThan(view), reason: 'never a dead stop');
        expect(r.sim.tick, tick);
        expect(s.frozen, isTrue);
        expect(s.targets, isEmpty);
      }
      expect(r.timeScale, Motion.ultSlowScale);
      // The next frame crosses it: the skill fires, in slow time still.
      r.update(1 / 60);
      expect(s.frozen, isFalse);
      expect(s.targets, isNotEmpty);
      expect(r.ultPaused, isTrue);
      expect(r.timeScale, lessThan(0.5));
      for (final e in r.sim.enemies) {
        expect(r.shownHp(e), e.hp);
        expect(r.shownAlive(e), e.alive);
      }
      // Through the ease back the sim runs again (slowly), then the slow
      // motion ends at full speed.
      for (var i = 0; i < 10; i++) {
        r.update(1 / 60);
      }
      expect(r.ultPaused, isFalse);
      expect(r.timeScale, 1);
      for (var i = 0; i < 3; i++) {
        r.update(1 / 60);
      }
      expect(r.sim.tick, greaterThan(tick));
    });

    test('the time-scale curve eases down then up, never reaching 0 and '
        'never jumping (Q72)', () {
      for (final total in [
        ShowTiming.ultPauseMs,
        ShowTiming.ultPauseShortMs,
        c.combat.constants.hitStopS['5']! * 1000,
      ]) {
        final fire = Motion.ultFireAt(total);
        var prev = Motion.ultTimeScale(0, total);
        expect(prev, 1);
        var rising = false;
        for (var p = 0.5; p <= total + 0.5; p += 0.5) {
          final v = Motion.ultTimeScale(p, total);
          expect(v, greaterThanOrEqualTo(Motion.ultSlowScale - 1e-12));
          expect(v, greaterThan(0), reason: 'never a hard 0');
          expect((v - prev).abs(), lessThan(0.02), reason: 'no jump at $p');
          if (v > prev + 1e-12) rising = true;
          if (rising) {
            expect(v, greaterThanOrEqualTo(prev - 1e-12), reason: 'up only');
          } else {
            expect(v, lessThanOrEqualTo(prev + 1e-12), reason: 'down only');
          }
          // It reaches the hold before the skill fires, and climbs after.
          if (p <= fire && p >= Motion.ultSlowInMs) {
            expect(v, closeTo(Motion.ultSlowScale, 1e-12));
          }
          prev = v;
        }
        expect(prev, 1);
      }
      // Cutting into another ultimate's ease back: it eases down from the
      // scale it found, never up to 1 first.
      expect(Motion.ultTimeScale(0, 400, from: 0.4), 0.4);
      expect(Motion.ultTimeScale(40, 400, from: 0.4), lessThan(0.4));
    });

    test('frame by frame the runner\'s scale goes down then up, never 0, '
        'never a hard stop on the first frame; a frame never jumps (Q72)', () {
      for (final speed in [1, 2]) {
        final r = _runner(c)..speed = speed;
        _fillAndTap(r);
        final s = untilCast(r);
        final scales = <double>[];
        final views = <double>[];
        while (r.ultPaused) {
          final v = r.viewMs;
          r.update(1 / 60);
          scales.add(r.timeScale);
          views.add(r.viewMs - v);
        }
        expect(scales.first, greaterThan(0.5), reason: 'eases in, no stop');
        expect(scales.last, 1);
        expect(scales.every((v) => v > 0), isTrue);
        final low = scales.indexOf(scales.reduce(math.min));
        for (var i = 1; i < scales.length; i++) {
          if (i <= low) {
            expect(scales[i], lessThanOrEqualTo(scales[i - 1] + 1e-12));
          } else {
            expect(scales[i], greaterThanOrEqualTo(scales[i - 1] - 1e-12));
          }
        }
        // The view always moves, at most a full frame's battle time.
        for (final d in views) {
          expect(d, greaterThan(0));
          expect(d, lessThanOrEqualTo(1000 / 60 * speed + 1e-9));
        }
        // Same budget as Q63: about 0.4 s real at 1x, halved at 2x.
        expect(
          scales.length,
          inInclusiveRange(
            (s.freezeMs / speed / (1000 / 60)).floor(),
            (s.freezeMs / speed / (1000 / 60)).ceil() + 1,
          ),
        );
      }
    });

    test('through the slow motion the caster stays alive: glow, step, '
        'pulse and idle bob animate at full pace; others move slowly', () {
      final r = _runner(c);
      _fillAndTap(r);
      final s = untilCast(r);
      final zeus = r.actor(s.casterId)!;
      final other = r.sim.enemies.first;
      final glows = <double>[];
      final steps = <double>[];
      final pulses = <double>[];
      final casterClock = <double>[];
      final otherClock = <double>[];
      while (true) {
        r.update(1 / 60);
        if (!s.frozen) break;
        glows.add(r.glowOf(zeus.id));
        steps.add(r.stepOf(zeus));
        pulses.add(r.glowPulse);
        casterClock.add(r.clockOf(zeus.id));
        otherClock.add(r.clockOf(other.id));
      }
      // Glow and step ease in: several distinct steps, not one snap.
      expect(glows.toSet().length, greaterThan(3));
      expect(glows.first, lessThan(0.2));
      expect(glows.last, 1);
      for (var i = 1; i < glows.length; i++) {
        expect(glows[i], greaterThanOrEqualTo(glows[i - 1]));
        expect(glows[i] - glows[i - 1], lessThan(0.35), reason: 'no snap');
      }
      expect(steps.first, lessThan(Motion.ultStepPx));
      expect(steps.toSet().length, greaterThan(2));
      expect(steps.last, Motion.ultStepPx);
      for (var i = 1; i < steps.length; i++) {
        expect(steps[i] - steps[i - 1], lessThanOrEqualTo(2));
      }
      // The pulse and the caster's own clock run at full pace; the rest of
      // the battle crawls but never stops.
      expect(pulses.toSet().length, greaterThan(3));
      final frames = casterClock.length - 1;
      expect(
        casterClock.last - casterClock.first,
        closeTo(frames * 1000 / 60, 1e-6),
      );
      final slow = otherClock.last - otherClock.first;
      expect(slow, greaterThan(0));
      expect(slow, lessThan((casterClock.last - casterClock.first) / 3));
      // The dim eases in, too.
      expect(r.focusDim, closeTo(ShowTiming.dim, 1e-9));
      // After the slow motion the caster's clock keeps its lead (no jump
      // back): it moves one frame like everyone else.
      while (r.ultPaused) {
        r.update(1 / 60);
      }
      final a = r.clockOf(zeus.id), b = r.clockOf(other.id);
      r.update(1 / 60);
      expect(r.clockOf(zeus.id) - a, closeTo(r.clockOf(other.id) - b, 1e-9));
    });

    test('the held hits and deaths are released at the start of the ease '
        'back, all together in slow time (Q72)', () {
      final r = _runner(c);
      _fillAndTap(r);
      final s = untilCast(r);
      final hpBefore = {for (final e in r.sim.enemies) e.id: r.shownHp(e)};
      while (true) {
        r.update(1 / 60);
        if (!s.frozen) break;
        for (final e in r.sim.enemies) {
          expect(r.shownHp(e), hpBefore[e.id], reason: 'held until it fires');
        }
      }
      // Fired on the frame the curve reached its ease back.
      expect(s.freezeAgeMs, greaterThanOrEqualTo(s.fireAtMs));
      expect(s.freezeAgeMs, lessThan(s.fireAtMs + 1000 / 60 + 1e-9));
      expect(r.timeScale, lessThan(0.5));
      // The ultimate's numbers pop in, and play out in slow time: still
      // young a few frames on.
      final hits = [
        for (final f in r.floats)
          if (s.targets.contains(f.actorId)) f,
      ];
      expect(hits, isNotEmpty);
      for (var i = 0; i < 3; i++) {
        r.update(1 / 60);
      }
      for (final f in hits) {
        expect(f.age, lessThan(3 / 60));
      }
    });

    test('a Primordial\'s longer hit-stop (0.5 s) still wins', () {
      final squad = SquadBuilder(c).build({
        Slot.fl: const UnitBuild('kronos', level: 20),
        Slot.fr: const UnitBuild('hoplite', level: 20),
      });
      final r = BattleRunner(
        content: c,
        squad: squad,
        stage: StageSpec.story(c, 1, 1),
        seed: U64(3, 93),
        auto: false,
      );
      _fillAndTap(r);
      final s = untilCast(r);
      final primordial = c.combat.constants.hitStopS['5']! * 1000;
      expect(primordial, greaterThan(ShowTiming.ultPauseMs));
      expect(s.freezeMs, primordial);
    });

    test('battle speed divides the pause (2x halves it)', () {
      final r = _runner(c)..speed = 2;
      _fillAndTap(r);
      untilCast(r);
      expect(r.hitStopMs, closeTo(ShowTiming.ultPauseMs / 2, 1e-6));
    });

    test('an auto-cast ultimate pauses too (Q63)', () {
      final r = _runner(c, auto: true);
      final s = untilCast(r);
      expect(s.manual, isFalse);
      expect(r.hitStopMs, closeTo(ShowTiming.ultPauseMs, 1e-6));
    });

    test('Cut-ins Off: a shorter highlight without the banner', () {
      DisplaySettings.instance.value = const DisplaySettings(
        cutins: Cutins.off,
      );
      addTearDown(
        () => DisplaySettings.instance.value = const DisplaySettings(),
      );
      final r = _runner(c);
      _fillAndTap(r);
      final s = untilCast(r);
      expect(s.banner, isFalse);
      // The God's 0.3 s hit-stop is longer than the short pause.
      expect(
        s.freezeMs,
        math.max(
          ShowTiming.ultPauseShortMs,
          c.combat.constants.hitStopS['4']! * 1000,
        ),
      );
      // After the pause the dim only fades out (0.2 s), no 1.5 s banner.
      for (var i = 0; i < 20 + 15; i++) {
        r.update(1 / 60);
      }
      expect(r.shows, isEmpty);
      expect(r.focusDim, 0);
    });

    test('in the pause everything but the caster dims; the caster glows '
        'and steps forward', () {
      final r = _runner(c);
      _fillAndTap(r);
      final s = untilCast(r);
      final zeus = r.actor(s.casterId)!;
      for (var i = 0; i < 9; i++) {
        r.update(1 / 60); // 150 ms: in fully
      }
      expect(s.frozen, isTrue);
      expect(r.focusDim, closeTo(ShowTiming.dim, 1e-9));
      expect(r.lit, {s.casterId});
      expect(r.glowOf(s.casterId), 1);
      expect(r.stepOf(zeus), Motion.ultStepPx);
      // Nobody else glows or steps.
      for (final a in [...r.sim.players, ...r.sim.enemies]) {
        if (a.id == zeus.id) continue;
        expect(r.glowOf(a.id), 0);
        expect(r.stepOf(a), 0);
      }
      // After the skill fires the targets are lit too; the step goes back.
      for (var i = 0; i < 30; i++) {
        r.update(1 / 60);
      }
      expect(r.lit, containsAll({s.casterId, ...s.targets}));
      expect(r.stepOf(zeus), 0);
    });

    test('a second ultimate flings the first banner; the chain counts on', () {
      // A boss wave at level 1, so Zeus's ultimate doesn't clear it (a
      // new wave ends the chain).
      final r = BattleRunner(
        content: c,
        squad: SquadBuilder(c).build({
          Slot.fl: const UnitBuild('zeus', level: 1),
          Slot.fr: const UnitBuild('hoplite', level: 1),
        }),
        stage: _bossStage(c),
        seed: U64(3, 93),
        auto: false,
      );
      r.update(1 / 60);
      r.sim.squadUnits.firstWhere((a) => a.slot == Slot.fl).energy = 10000;
      r.sim.tapUltimate(Slot.fl);
      final first = untilCast(r);
      final wave = r.sim.waveIndex;
      for (var i = 0; i < 30; i++) {
        r.update(1 / 60); // pause over, banner showing
      }
      expect(first.frozen, isFalse);
      expect(first.flung, isFalse);
      final hop = r.sim.squadUnits.firstWhere((a) => a.slot == Slot.fr);
      hop.energy = 10000;
      r.sim.tapUltimate(Slot.fr);
      for (var i = 0; i < 20000 && r.shows.length < 2; i++) {
        r.update(1 / 60);
      }
      final second = r.shows.last;
      expect(second.casterId, hop.id);
      expect(first.flung, isTrue);
      expect(r.shows.where((s) => !s.flung), [second]);
      expect(r.sim.waveIndex, wave);
      expect(second.chainLink, 2);
      expect(r.chain, 2);
      // The fling takes 0.2 s, inside the new pause; then it is gone.
      for (var i = 0; i < 14; i++) {
        r.update(1 / 60);
      }
      expect(r.shows, [second]);
    });
  });

  test('the pause never changes the simulation: tick and HP match a bare '
      'sim fed the same taps (C2 §2)', () {
    final r = _runner(c, seed: 11);
    final squad = SquadBuilder(c).build({
      Slot.fl: const UnitBuild('zeus', level: 20),
      Slot.fr: const UnitBuild('hoplite', level: 20),
      Slot.bl: const UnitBuild('medjay', level: 20),
      Slot.br: const UnitBuild('priestess', level: 20),
    });
    final bare = BattleSim(
      content: c,
      squad: squad,
      stage: StageSpec.story(c, 1, 1),
      seed: U64(11, 11 * 31),
      auto: false,
    );
    var paused = false;
    for (var i = 0; i < 6000 && r.sim.result == null; i++) {
      final z = r.sim.squadUnits.firstWhere((a) => a.slot == Slot.fl);
      if (z.alive && z.energy >= 10000) r.sim.tapUltimate(Slot.fl);
      r.update(1 / 60);
      if (r.ultPaused) paused = true;
      if (r.sim.state == SimState.wiped) break;
    }
    expect(paused, isTrue, reason: 'the run had an ultimate pause');
    // Replay the runner's taps at their ticks on a bare simulation.
    final taps = List.of(r.sim.inputLog);
    while (bare.tick < r.sim.tick) {
      while (taps.isNotEmpty && taps.first.$1 <= bare.tick) {
        bare.tapUltimate(taps.removeAt(0).$2);
      }
      bare.advance(const Duration(milliseconds: BattleSim.tickMs));
    }
    expect(bare.tick, r.sim.tick);
    expect(bare.inputLog, r.sim.inputLog);
    List<int> hp(BattleSim s) => [
      for (final a in [...s.players, ...s.enemies]) a.hp,
    ];
    expect(hp(bare), hp(r.sim));
  });

  test('hit-stop and battle speed never change the result (C2 §2)', () {
    RunResult run(int speed) {
      final r = _runner(c, seed: 11)..speed = speed;
      var tapped = false;
      for (var i = 0; i < 200000 && r.sim.result == null; i++) {
        // Tap Zeus at the same simulation tick in both runs.
        if (!tapped && r.sim.tick >= 400) {
          r.sim.tapUltimate(Slot.fl);
          tapped = true;
        }
        r.update(1 / 60);
        if (r.sim.state == SimState.wiped) r.sim.endRun();
      }
      return r.sim.result!;
    }

    final a = run(1);
    final b = run(3);
    expect(b.outcome, a.outcome);
    expect(b.ticks, a.ticks);
    expect(b.kills, a.kills);
  });

  group('ultimate show (GDD §4.8)', () {
    test('Gods get the Living Frieze and the focus dim; caster stays lit', () {
      final r = _runner(c);
      _fillAndTap(r);
      while (r.shows.isEmpty) {
        r.update(1 / 60);
      }
      final s = r.shows.single;
      expect(s.stoneReveal, isTrue);
      expect(s.spotlight, isTrue);
      expect(s.skillNameKey, 'skill.zeus.ult.name');
      // Let the hit-stop pass: the dim is at full strength mid-show.
      for (var i = 0; i < 30; i++) {
        r.update(1 / 60);
      }
      expect(r.focusDim, closeTo(ShowTiming.dim, 1e-9));
      expect(r.lit, contains(s.casterId));
      expect(s.targets, isNotEmpty);
      // The show ends after about 1.5 s of battle time.
      for (var i = 0; i < 120; i++) {
        r.update(1 / 60);
      }
      expect(r.shows, isEmpty);
      expect(r.focusDim, 0);
    });

    test('everything in battle speeds up: the show is half as long at 2x', () {
      final r = _runner(c)..speed = 2;
      _fillAndTap(r);
      while (r.shows.isEmpty) {
        r.update(1 / 60);
      }
      // The 0.2 s pause (0.4 s at 1x), then 0.83 s real = 1.67 s battle.
      for (var i = 0; i < 12 + 50; i++) {
        r.update(1 / 60);
      }
      expect(r.shows, isEmpty);
    });

    test('the ultimate plays its own effect from the data', () {
      final r = _runner(c);
      _fillAndTap(r);
      for (var i = 0; i < 60; i++) {
        r.update(1 / 60);
      }
      final pack = c.unit('zeus').skills.ultimate.vfx;
      expect(r.vfx.map((v) => v.packId), contains(pack));
    });
  });

  test('basic attacks: projectiles fly, then the element spark plays', () {
    final r = _runner(c, auto: true);
    var sawFlight = false;
    var sawSpark = false;
    for (var i = 0; i < 3000 && !(sawFlight && sawSpark); i++) {
      r.update(1 / 60);
      for (final v in r.vfx) {
        if (v.isFlight && v.packId == c.unit('zeus').skills.basic.vfx) {
          sawFlight = true;
        }
        if (v.packId == 'hit_${c.unit('zeus').element}') sawSpark = true;
      }
    }
    expect(sawFlight, isTrue);
    expect(sawSpark, isTrue);
  });

  test('buff and debuff labels come from strings.md (status.*)', () {
    final r = _runner(c, auto: true);
    for (var i = 0; i < 20000; i++) {
      r.update(1 / 60);
      if (r.floats.any((f) => f.kind == 'buff' || f.kind == 'debuff')) break;
      if (r.sim.result != null) break;
    }
    final labels = r.floats.where(
      (f) => f.kind == 'buff' || f.kind == 'debuff',
    );
    if (labels.isNotEmpty) {
      expect(labels.first.text, startsWith('L:status.'));
    }
  });

  group('screen scaling (style guide §2, ui-spec §2.1)', () {
    test(
      'a 2400 × 1080 phone at density 2.625 runs the world at ×3, 800 wide',
      () {
        const dpr = 2.625;
        const logical = Size(2400 / dpr, 1080 / dpr);
        expect(BattleGame.physicalScale(logical.height, dpr), 3);
        expect(BattleGame.viewWidth(logical, dpr), closeTo(800, 1e-9));
      },
    );

    test('720-px-tall screens run at ×2; 16:9 shows the 640 safe area', () {
      expect(BattleGame.physicalScale(720 / 2, 2), 2);
      expect(
        BattleGame.viewWidth(const Size(1280 / 2, 720 / 2), 2),
        closeTo(640, 1e-9),
      );
    });

    test('the UI grid steps in physical pixels: ×2 on 1080 at any density', () {
      for (final dpr in [1.0, 2.0, 2.625, 3.0]) {
        final u = UiStage.scaleFor(Size(2400 / dpr, 1080 / dpr), dpr);
        expect(u * dpr, closeTo(2, 1e-9), reason: 'dpr $dpr');
      }
    });
  });

  group('VFX packs (C1 §6)', () {
    Map<String, dynamic> manifest(String id) =>
        jsonDecode(File('assets/vfx/$id/pack/manifest.json').readAsStringSync())
            as Map<String, dynamic>;

    test('every skill and boss effect named in the data has a pack', () {
      final ids = <String>{
        for (final u in c.units.units) ...[
          ?u.skills.basic.vfx,
          ?u.skills.ultimate.vfx,
          for (final p in u.skills.passives) ?p.vfx,
        ],
        for (final b in c.bosses.bosses)
          for (final m in b.mechanics) ?m.vfx,
        ...statusOverlay.values,
        'st_shield',
        'st_slow',
        'st_petrify',
        'fx_boss_glow',
        'fx_death_enemy',
        'fx_revive',
        for (final e in ['flame', 'tide', 'storm', 'divine', 'abyss']) 'hit_$e',
      };
      final missing = [
        for (final id in ids)
          if (!File('assets/vfx/$id/pack/manifest.json').existsSync() &&
              !File('assets/vfx/$id/$id.json').existsSync())
            id,
      ];
      expect(missing, isEmpty);
    });

    test('a pack parses: frames, sheet grid, anchor offset, timing', () {
      final p = VfxPack.parse(
        'hit_flame',
        'vfx/hit_flame/pack',
        manifest('hit_flame'),
      );
      final clip = p.whole!;
      expect(clip.frames, greaterThan(0));
      expect(clip.frameMs, manifest('hit_flame')['frame_ms']);
      expect(clip.sheets.first.columns, greaterThan(0));
      expect(clip.frameAt(0), 0);
      expect(clip.frameAt(clip.durationMs.toDouble()), isNull);
    });

    test('looping overlays wrap; projectiles use part-projectile', () {
      final burn = VfxPack.parse(
        'st_burn',
        'vfx/st_burn/pack',
        manifest('st_burn'),
      );
      final w = burn.whole!;
      expect(w.loop, isTrue);
      expect(w.frameAt(w.durationMs + 1.0), isNotNull);
      final bolt = VfxPack.parse(
        'proj_zeus_bolt',
        'vfx/proj_zeus_bolt/pack',
        manifest('proj_zeus_bolt'),
      );
      expect(bolt.projectile!.name, 'part-projectile');
    });

    test('the warm-up list covers the squad and every pack in it exists', () {
      final r = _runner(c);
      final ids = r.warmList();
      expect(ids, contains(c.unit('zeus').skills.ultimate.vfx));
      expect(ids, contains(c.unit('zeus').skills.basic.vfx));
      for (final id in ids) {
        final found = [
          for (final (dir, file) in VfxLibrary.layouts(id))
            if (File('assets/$dir/$file').existsSync()) '$dir/$file',
        ];
        expect(found, hasLength(1), reason: id);
      }
    });

    test('a pro projectile (proj_arrow) flies 2 frames and lands its own '
        'impact at the feet (vfx-pro §2)', () {
      final j = jsonDecode(
        File('assets/vfx/proj_arrow/pack/manifest.json').readAsStringSync(),
      ) as Map<String, dynamic>;
      final p = VfxPack.parse('proj_arrow', 'vfx/proj_arrow/pack', j);
      expect(p.clips['part-projectile']!.frames, 2);
      expect(p.whole, isNotNull);
      expect(j['anchor']['kind'], 'feet');
    });
  });
}

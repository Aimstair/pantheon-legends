import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/audio/audio_backend.dart';
import 'package:pantheon_legends/audio/audio_data.dart';
import 'package:pantheon_legends/audio/audio_rules.dart';
import 'package:pantheon_legends/audio/fake_audio_backend.dart';
import 'package:pantheon_legends/audio/sfx_manager.dart';

import 'helpers.dart';

void main() {
  late ManualClock clock;
  late FakeAudioBackend backend;

  Future<SfxManager> make(List<SfxDef> defs, {int seed = 1}) async {
    final m = SfxManager(
      backend: backend,
      manifest: manifestOf(defs),
      random: math.Random(seed),
      nowMs: clock.nowMs,
      schedule: clock.schedule,
    );
    await m.preload();
    return m;
  }

  setUp(() {
    clock = ManualClock();
    backend = FakeAudioBackend();
  });

  test('plays a loaded sound at the effects volume', () async {
    final m = await make([def('ui_tap')]);
    m.setVolume(0.5);
    final r = m.play('ui_tap')!;
    expect(r.played, isTrue);
    expect(backend.playedAssets, ['assets/audio/sfx/ui_tap.ogg']);
    expect(backend.started.single.volume, closeTo(0.5, 1e-9));
  });

  test('unknown ids and mute are dropped', () async {
    final m = await make([def('a')]);
    expect(m.play('nope')!.dropped, SfxDrop.unknown);
    m.setMuted(true);
    expect(m.play('a')!.dropped, SfxDrop.muted);
    expect(backend.started, isEmpty);
  });

  test('muting stops what is playing', () async {
    final m = await make([def('a', seconds: 5)]);
    m.play('a');
    m.setMuted(true);
    expect(backend.playing, isEmpty);
    expect(m.active, isEmpty);
  });

  test('retrigger gap: a repeat inside retrigger_ms is dropped', () async {
    final m = await make([def('hit', retriggerMs: 40, maxInstances: 3)]);
    expect(m.play('hit')!.played, isTrue);
    clock.advance(39);
    expect(m.play('hit')!.dropped, SfxDrop.retrigger);
    clock.advance(1);
    expect(m.play('hit')!.played, isTrue);
  });

  test('max_instances: a further copy is dropped until one ends', () async {
    final m = await make([def('hit', maxInstances: 2, seconds: 0.5)]);
    expect(m.play('hit')!.played, isTrue);
    expect(m.play('hit')!.played, isTrue);
    expect(m.play('hit')!.dropped, SfxDrop.maxInstances);
    clock.advance(500);
    expect(m.play('hit')!.played, isTrue);
  });

  test('a voice the engine finished frees its copy', () async {
    final m = await make([def('a', maxInstances: 1, seconds: 10)]);
    final r = m.play('a')!;
    expect(m.play('a')!.dropped, SfxDrop.maxInstances);
    backend.end(r.sound!.voice!);
    expect(m.play('a')!.played, isTrue);
  });

  group('global cap of ${AudioRules.globalCap}', () {
    List<SfxDef> defs() => [
      for (var i = 0; i < 20; i++) def('p4_$i', priority: 4, seconds: 10),
      for (var i = 0; i < 20; i++) def('p3_$i', priority: 3, seconds: 10),
      for (var i = 0; i < 20; i++) def('p0_$i', priority: 0, seconds: 10),
      def('p2', priority: 2, seconds: 10),
    ];

    test('replaces the oldest sound of the lowest priority below', () async {
      final m = await make(defs());
      for (var i = 0; i < 7; i++) {
        m.play('p3_$i');
        clock.advance(1);
      }
      for (var i = 0; i < 7; i++) {
        m.play('p4_$i');
        clock.advance(1);
      }
      expect(m.active.length, AudioRules.globalCap);
      final r = m.play('p2')!;
      expect(r.played, isTrue);
      // Lowest priority is 4; the oldest of those is p4_0 (not p3_0).
      expect(r.evicted!.id, 'p4_0');
      expect(m.active.length, AudioRules.globalCap);
      final firstP4 = backend.started.firstWhere(
        (v) => v.asset.endsWith('p4_0.ogg'),
      );
      expect(firstP4.stopped, isTrue);
    });

    test('drops a sound when nothing below its priority plays', () async {
      final m = await make(defs());
      for (var i = 0; i < AudioRules.globalCap; i++) {
        m.play('p0_$i');
      }
      expect(m.play('p2')!.dropped, SfxDrop.globalCap);
    });

    test('equal priority is never replaced', () async {
      final m = await make(defs());
      for (var i = 0; i < AudioRules.globalCap; i++) {
        m.play('p3_$i');
      }
      expect(m.play('p3_19')!.dropped, SfxDrop.globalCap);
    });
  });

  test(
    'battle speed thins priority-4 sounds: 1 in 2 at 2x, 1 in 3 at 3x',
    () async {
      final m = await make([
        def('swing', priority: 4, maxInstances: 99, seconds: 0.01),
        def('hit', priority: 3, maxInstances: 99, seconds: 0.01),
      ]);
      int played(String id, int n) {
        var c = 0;
        for (var i = 0; i < n; i++) {
          if (m.play(id)!.played) c++;
          clock.advance(100);
        }
        return c;
      }

      m.battleSpeed = 1;
      expect(played('swing', 12), 12);
      m.battleSpeed = 2;
      expect(played('swing', 12), 6);
      m.battleSpeed = 3;
      expect(played('swing', 12), 4);
      // Priority 3 and up always play.
      expect(played('hit', 12), 12);
    },
  );

  test('battle speed never pitches sounds up', () async {
    final m = await make([def('swing', priority: 4)]);
    m.battleSpeed = 3;
    m.play('swing');
    expect(backend.started.single.speed, 1.0);
  });

  test('variation: random file, never the same twice in a row', () async {
    final files = [for (var i = 1; i <= 3; i++) 'assets/audio/sfx/h_$i.ogg'];
    final m = await make([
      def('h', files: files, maxInstances: 99, seconds: 0.01),
    ], seed: 7);
    for (var i = 0; i < 60; i++) {
      m.play('h');
      clock.advance(50);
    }
    final seq = backend.playedAssets;
    expect(seq.length, 60);
    for (var i = 1; i < seq.length; i++) {
      expect(seq[i], isNot(seq[i - 1]));
    }
    expect(seq.toSet(), files.toSet());
  });

  test('pitch and gain jitter stay inside the manifest ranges', () async {
    final m = await make([
      def(
        'h',
        maxInstances: 99,
        seconds: 0.01,
        pitchJitter: 0.03,
        gainJitterDb: 1.5,
      ),
    ]);
    for (var i = 0; i < 100; i++) {
      m.play('h');
      clock.advance(50);
    }
    final speeds = backend.started.map((v) => v.speed);
    final vols = backend.started.map((v) => v.volume);
    expect(speeds.every((s) => s >= 0.97 && s <= 1.03), isTrue);
    expect(speeds.toSet().length, greaterThan(10));
    expect(
      vols.every(
        (v) => v >= dbToGain(-1.5) - 1e-9 && v <= dbToGain(1.5) + 1e-9,
      ),
      isTrue,
    );
  });

  test('sounds without jitter play at exactly the base level', () async {
    final m = await make([def('ui', seconds: 0.01)]);
    m.play('ui');
    expect(backend.started.single.speed, 1.0);
    expect(backend.started.single.volume, 1.0);
  });

  test('gainDb adds to the level', () async {
    final m = await make([def('a')]);
    m.play('a', gainDb: -6);
    expect(backend.started.single.volume, closeTo(dbToGain(-6), 1e-9));
  });

  test('ultimate freeze ducks priority 3–4 by 6 dB for 0.5 s', () async {
    final m = await make([
      def('swing', priority: 4, seconds: 5),
      def('hit', priority: 3, seconds: 5),
      def('crit', priority: 2, seconds: 5),
    ]);
    final swing = m.play('swing')!.sound!;
    m.play('crit');
    m.duckUlt();
    expect(m.ultDucked, isTrue);
    final swingVoice = backend.voices[swing.voice]!;
    expect(swingVoice.volume, closeTo(dbToGain(-6), 1e-9));
    m.play('hit');
    final hitVoice = backend.started.last;
    expect(hitVoice.volume, closeTo(dbToGain(-6), 1e-9));
    final critVoice = backend.started[1];
    expect(critVoice.volume, 1.0);
    clock.advance(AudioRules.ultDuckMs);
    expect(m.ultDucked, isFalse);
    expect(swingVoice.volume, 1.0);
  });

  test('a panel over the battle ducks battle sounds only', () async {
    final m = await make([def('hit', seconds: 5), def('ui', seconds: 5)]);
    m.setOverlayDuck(true);
    m.play('hit', battle: true);
    m.play('ui');
    expect(backend.started[0].volume, closeTo(dbToGain(-6), 1e-9));
    expect(backend.started[1].volume, 1.0);
    m.setOverlayDuck(false);
    expect(backend.started[0].volume, 1.0);
  });

  test('a delayed sound is decided when it fires', () async {
    final m = await make([def('a', maxInstances: 1, seconds: 0.3)]);
    m.play('a');
    expect(m.play('a', delay: const Duration(milliseconds: 500)), isNull);
    expect(backend.started.length, 1);
    clock.advance(500);
    // The first copy ended at 300 ms, so the delayed one fits.
    expect(backend.started.length, 2);
  });

  test('force skips the copy limit and retrigger gap, not the cap', () async {
    final m = await make([def('t', maxInstances: 1, retriggerMs: 60)]);
    m.play('t');
    expect(m.play('t')!.played, isFalse);
    expect(m.play('t', force: true)!.played, isTrue);
  });

  test('stopId stops every copy, with a fade', () async {
    final m = await make([def('hold', seconds: 5)]);
    m.play('hold');
    m.stopId('hold', fade: const Duration(milliseconds: 80));
    expect(
      backend.started.single.fadeOutTime,
      const Duration(milliseconds: 80),
    );
    expect(m.active, isEmpty);
  });

  test('a sound that is not preloaded loads, then plays', () async {
    final m = SfxManager(
      backend: backend,
      manifest: manifestOf([def('late')]),
      nowMs: clock.nowMs,
      schedule: clock.schedule,
    );
    expect(m.play('late')!.played, isTrue);
    expect(backend.started, isEmpty);
    await flush();
    expect(backend.playedAssets, ['assets/audio/sfx/late.ogg']);
  });

  test('a file that fails to load is skipped quietly', () async {
    backend.failLoad = {'assets/audio/sfx/bad.ogg'};
    final m = await make([def('bad')]);
    m.play('bad');
    await flush();
    expect(backend.started, isEmpty);
  });
}

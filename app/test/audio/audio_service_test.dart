import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/audio/audio_service.dart';
import 'package:pantheon_legends/audio/audio_settings.dart';
import 'package:pantheon_legends/audio/fake_audio_backend.dart';
import 'package:pantheon_legends/audio/music_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers.dart';

class _FakeFocus implements AudioFocus {
  void Function(bool)? onPause;
  bool? mix;

  @override
  Future<void> start({
    required bool mixWithOthers,
    required void Function(bool pause) onPause,
  }) async {
    mix = mixWithOthers;
    this.onPause = onPause;
  }

  @override
  Future<void> setMixWithOthers(bool m) async => mix = m;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FakeAudioBackend backend;
  late ManualClock clock;
  late _FakeFocus focus;

  AudioService make({bool web = false}) => AudioService(
    backend: () => backend,
    focus: focus,
    schedule: clock.schedule,
    nowMs: clock.nowMs,
    web: web,
  );

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    backend = FakeAudioBackend();
    clock = ManualClock();
    focus = _FakeFocus();
  });

  test('starts lazily, once, and loads the manifests', () async {
    final a = make();
    expect(a.ready, isFalse);
    expect(backend.initCalls, 0);
    final ok = await Future.wait([a.ensureStarted(), a.ensureStarted()]);
    expect(ok, [true, true]);
    expect(backend.initCalls, 1);
    expect(a.ready, isTrue);
    expect(a.sfx!.manifest.contains('ui_tap'), isTrue);
    expect(a.skills.ultimates, isNotEmpty);
    await flush();
    expect(backend.loaded, isNotEmpty); // preloading effects
  });

  test('fails soft when the engine cannot start', () async {
    backend = FakeAudioBackend(failInit: true);
    final a = make();
    expect(await a.ensureStarted(), isFalse);
    expect(a.ready, isFalse);
    expect(a.failed, isTrue);
    expect(() {
      a.ui.tap();
      a.playMusic(const TitleMusic());
    }, returnsNormally);
    expect(backend.started, isEmpty);
  });

  test('web waits for a user gesture before starting', () async {
    final a = make(web: true);
    expect(await a.ensureStarted(), isFalse);
    expect(backend.initCalls, 0);
    a.playMusic(const TitleMusic()); // queued
    expect(await a.unlockFromGesture(), isTrue);
    await flush();
    expect(backend.playedAssets, contains('assets/audio/music/main_theme.ogg'));
  });

  test('music asked for before start plays once audio is up', () async {
    final a = make();
    a.playMusic(const RealmMusic(1));
    await a.ensureStarted();
    await flush();
    expect(a.music!.current, 'othrys_battle_loop');
  });

  test('settings apply and persist in their own keys', () async {
    final a = make();
    await a.ensureStarted();
    await a.updateSettings(
      const AudioSettings().copyWith(
        music: 0.3,
        effects: 0.6,
        otherAppsMusic: true,
      ),
    );
    expect(a.sfx!.volume, 0.6);
    expect(a.music!.volume, 0.3);
    expect(a.music!.silenced, isTrue); // other apps' music: ours is silent
    expect(focus.mix, isTrue);
    final p = await SharedPreferences.getInstance();
    expect(p.getDouble(AudioSettingsStore.kMusic), 0.3);
    expect(p.getBool(AudioSettingsStore.kOtherApps), isTrue);

    await a.updateSettings(a.settings.copyWith(muteAll: true));
    expect(a.sfx!.muted, isTrue);
    expect(await const AudioSettingsStore().load(), a.settings);
  });

  test('default settings: music 70 %, effects 100 %', () async {
    final s = await const AudioSettingsStore().load();
    expect(s.music, 0.7);
    expect(s.effects, 1.0);
    expect(s.effectiveMusic, 0.7);
    expect(s.copyWith(muteAll: true).effectiveEffects, 0);
  });

  test('background and audio focus pause everything', () async {
    final a = make();
    await a.ensureStarted();
    await a.music!.play(const RealmMusic(1));
    await flush();
    final loop = backend.started.firstWhere(
      (v) => v.asset.endsWith('othrys_battle_loop.ogg'),
    );
    a.didChangeAppLifecycleState(AppLifecycleState.paused);
    expect(loop.paused, isTrue);
    a.didChangeAppLifecycleState(AppLifecycleState.resumed);
    expect(loop.paused, isFalse);
    focus.onPause!(true); // phone call
    expect(loop.paused, isTrue);
    focus.onPause!(false);
    expect(loop.paused, isFalse);
  });

  test('UI sounds play once started', () async {
    final a = make();
    await a.ensureStarted();
    await a.sfx!.preload(['ui_tap']);
    a.ui.tap();
    expect(backend.playedAssets, contains('assets/audio/sfx/ui_tap.ogg'));
  });
}

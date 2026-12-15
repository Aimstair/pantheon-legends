import 'dart:async';

import 'package:audio_session/audio_session.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../battle/battle_runner.dart';
import 'audio_backend.dart';
import 'audio_data.dart';
import 'audio_settings.dart';
import 'battle_sfx.dart';
import 'music_manager.dart';
import 'sfx_manager.dart';
import 'soloud_backend.dart';
import 'ui_sounds.dart';

/// Audio focus (art/audio.md §3.2: another app's music or a phone call
/// pauses ours). A seam so tests run without the platform plugin.
abstract interface class AudioFocus {
  /// Starts listening; [onPause] is called with true when we must pause.
  Future<void> start({
    required bool mixWithOthers,
    required void Function(bool pause) onPause,
  });

  Future<void> setMixWithOthers(bool mix);
}

/// [AudioFocus] through the `audio_session` package.
class SessionAudioFocus implements AudioFocus {
  AudioSession? _session;
  StreamSubscription<AudioInterruptionEvent>? _sub;
  StreamSubscription<void>? _noisy;

  @override
  Future<void> start({
    required bool mixWithOthers,
    required void Function(bool pause) onPause,
  }) async {
    final s = await AudioSession.instance;
    _session = s;
    await s.configure(const AudioSessionConfiguration.music());
    _sub = s.interruptionEventStream.listen((e) {
      if (e.type == AudioInterruptionType.duck) return; // the OS ducks us
      onPause(e.begin);
    });
    // Headphones unplugged: pause, resume on the next app resume.
    _noisy = s.becomingNoisyEventStream.listen((_) => onPause(true));
    await setMixWithOthers(mixWithOthers);
  }

  @override
  Future<void> setMixWithOthers(bool mix) async {
    // "Let other apps' music play": don't take focus, so their music keeps
    // playing and our effects mix in.
    await _session?.setActive(!mix);
  }

  Future<void> dispose() async {
    await _sub?.cancel();
    await _noisy?.cancel();
  }
}

/// The app's audio: one lazily started engine with the music and sound
/// managers on top (art/audio.md §9).
///
/// - Nothing starts until [ensureStarted]; on mobile [attach] starts it
///   during the splash, on web it waits for the first tap (browsers block
///   audio before a user gesture).
/// - Fails soft: if the engine can't start, every call is a no-op.
/// - Music asked for before the engine is up plays once it is.
class AudioService with WidgetsBindingObserver {
  AudioService({
    AudioBackend Function()? backend,
    this._bundle,
    this._store = const AudioSettingsStore(),
    this._focus,
    Schedule? schedule,
    NowMs? nowMs,
    bool? web,
  }) : _makeBackend = backend ?? SoloudBackend.new,
       _schedule = schedule ?? timerSchedule,
       _now = nowMs ?? stopwatchNowMs,
       _web = web ?? kIsWeb;

  /// The app-wide instance.
  static final AudioService instance = AudioService(focus: SessionAudioFocus());

  final AudioBackend Function() _makeBackend;
  final AssetBundle? _bundle;
  final AudioSettingsStore _store;
  final AudioFocus? _focus;
  final Schedule _schedule;
  final NowMs _now;
  final bool _web;

  AudioBackend? _backend;
  SfxManager? _sfx;
  MusicManager? _music;
  SkillSoundMap _skills = const SkillSoundMap();
  Future<bool>? _starting;
  bool _failed = false;
  bool _attached = false;
  bool _gesture = false;
  bool _lifecyclePaused = false;
  bool _focusPaused = false;
  MusicContext? _pendingMusic;
  AudioSettings _settings = const AudioSettings();
  late final UiSounds ui = UiSounds(
    sfx: () => _sfx,
    music: () => _music,
    schedule: _schedule,
  );

  bool get ready => _sfx != null;
  bool get failed => _failed;
  SfxManager? get sfx => _sfx;
  MusicManager? get music => _music;
  AudioSettings get settings => _settings;
  SkillSoundMap get skills => _skills;

  AssetBundle get _assets => _bundle ?? rootBundle;

  /// Hooks the app lifecycle and loads the settings; on mobile starts the
  /// engine now (during the splash), on web on the first tap.
  Future<void> attach() async {
    if (_attached) return;
    _attached = true;
    try {
      WidgetsBinding.instance.addObserver(this);
    } catch (_) {}
    _settings = await _store.load();
    if (_web && !_gesture) {
      try {
        GestureBinding.instance.pointerRouter.addGlobalRoute(_onPointer);
      } catch (_) {}
    } else {
      unawaited(ensureStarted());
    }
  }

  void _onPointer(PointerEvent e) {
    if (e is PointerUpEvent || e is PointerDownEvent) {
      GestureBinding.instance.pointerRouter.removeGlobalRoute(_onPointer);
      unlockFromGesture();
    }
  }

  /// Whether [attach] ran (the app does at startup; tests don't).
  bool get attached => _attached;

  /// Call from a user gesture (web needs one before audio may start).
  Future<bool> unlockFromGesture() {
    _gesture = true;
    return ensureStarted();
  }

  /// Starts the engine once. Returns false (and stays quiet) if audio
  /// can't start, or on web before a user gesture.
  Future<bool> ensureStarted() {
    if (ready) return Future.value(true);
    if (_web && !_gesture) return Future.value(false);
    if (_failed) return Future.value(false);
    return _starting ??= _start();
  }

  Future<bool> _start() async {
    try {
      final b = _makeBackend();
      await b.init();
      _backend = b;
      final manifest = await SfxManifest.load(_assets);
      final catalog = await MusicCatalog.load(_assets);
      try {
        _skills = await SkillSoundMap.load(_assets);
      } catch (e) {
        debugPrint('audio: no skill sound map: $e');
      }
      final sfx = SfxManager(
        backend: b,
        manifest: manifest,
        nowMs: _now,
        schedule: _schedule,
      );
      final music = MusicManager(
        backend: b,
        catalog: catalog,
        schedule: _schedule,
      );
      _sfx = sfx;
      _music = music;
      _apply(_settings);
      unawaited(_startFocus());
      final pending = _pendingMusic;
      _pendingMusic = null;
      if (pending != null) unawaited(music.play(pending));
      // §9: preload every install-pack effect; decode the stingers.
      unawaited(sfx.preload());
      unawaited(music.preloadStings());
      return true;
    } catch (e) {
      debugPrint('audio: could not start, continuing silent: $e');
      _failed = true;
      _starting = null;
      return false;
    }
  }

  Future<void> _startFocus() async {
    final f = _focus;
    if (f == null) return;
    try {
      await f.start(
        mixWithOthers: _settings.otherAppsMusic,
        onPause: (p) {
          _focusPaused = p;
          _pauseAll(_lifecyclePaused || _focusPaused);
        },
      );
    } catch (e) {
      debugPrint('audio: no audio focus: $e');
    }
  }

  // ------------------------------------------------------------ settings

  /// Applies and saves new settings (Settings → Sound).
  Future<void> updateSettings(AudioSettings s) async {
    final mixChanged = s.otherAppsMusic != _settings.otherAppsMusic;
    _settings = s;
    _apply(s);
    if (mixChanged) {
      try {
        await _focus?.setMixWithOthers(s.otherAppsMusic);
      } catch (_) {}
    }
    await _store.save(s);
  }

  void _apply(AudioSettings s) {
    _sfx
      ?..setVolume(s.effects)
      ..setMuted(s.muteAll);
    _music
      ?..setVolume(s.music)
      ..setSilenced(s.muteAll || s.otherAppsMusic);
  }

  // ------------------------------------------------------------ music

  /// Switches the music to [c] (or queues it until the engine is up).
  void playMusic(MusicContext c) {
    final m = _music;
    if (m == null) {
      _pendingMusic = c;
      return;
    }
    unawaited(m.play(c));
  }

  // ------------------------------------------------------------ battle

  /// Battle sounds for a runner: call `onEvents` from the runner's
  /// `onEvents` callback.
  BattleSfx battle(BattleRunner runner) => BattleSfx.forRunner(
    runner,
    skills: () => _skills,
    sfx: () => _sfx,
    music: () => _music,
  );

  // ------------------------------------------------------------ lifecycle

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // §3.2: in background pause all audio; resume on return.
    _lifecyclePaused = state != AppLifecycleState.resumed;
    if (state == AppLifecycleState.resumed) _focusPaused = false;
    _pauseAll(_lifecyclePaused || _focusPaused);
  }

  void _pauseAll(bool paused) {
    _music?.pauseAll(paused);
    _sfx?.pauseAll(paused);
  }

  Future<void> dispose() async {
    try {
      WidgetsBinding.instance.removeObserver(this);
    } catch (_) {}
    _sfx?.stopAll();
    await _music?.stopMain();
    _backend?.dispose();
    _backend = null;
    _sfx = null;
    _music = null;
    _starting = null;
  }
}

/// Riverpod access to the app's [AudioService].
final audioProvider = Provider<AudioService>((ref) => AudioService.instance);

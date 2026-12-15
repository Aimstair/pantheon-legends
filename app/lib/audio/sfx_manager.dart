import 'dart:math' as math;

import 'package:flutter/foundation.dart';

import 'audio_backend.dart';
import 'audio_data.dart';
import 'audio_rules.dart';

/// Why a sound did not play.
enum SfxDrop {
  unknown,
  muted,
  retrigger,
  speedThinned,
  maxInstances,
  globalCap,
  notReady,
}

/// A sound the manager started (or is starting while its file loads).
class ActiveSfx {
  ActiveSfx._(this.def, this.startMs, this.durationMs, this.battle, this.gain);

  final SfxDef def;
  final int startMs;
  final double durationMs;

  /// Battle sounds duck under a panel opened over the battle (§5 Ducking).
  final bool battle;

  /// Linear gain before the effects slider and ducks.
  final double gain;

  int? voice;
  bool stopped = false;

  String get id => def.id;
  int get priority => def.priority;
}

/// The result of [SfxManager.play].
class SfxResult {
  const SfxResult.played(ActiveSfx this.sound, {this.evicted}) : dropped = null;
  const SfxResult.dropped(SfxDrop this.dropped) : sound = null, evicted = null;

  final ActiveSfx? sound;
  final ActiveSfx? evicted;
  final SfxDrop? dropped;

  bool get played => sound != null;
}

/// The priority-aware sound manager of art/audio.md §5. The engine's own
/// voice cap keeps the loudest voices, so importance lives here:
///
/// - global cap of 14; a new sound over the cap replaces the oldest sound of
///   the lowest priority below its own, otherwise it is dropped;
/// - `max_instances` copies per sound (a further copy is dropped);
/// - `retrigger_ms` gap (a repeat inside the gap is dropped);
/// - random file, never the same twice in a row, with `pitch_jitter` and
///   `gain_jitter_db`;
/// - at 2x / 3x battle speed priority-4 sounds play 1 in 2 / 1 in 3;
/// - ducks: ultimate freeze (priority 3–4, -6 dB), panel over battle
///   (battle sounds, -6 dB).
class SfxManager {
  SfxManager({
    required this.backend,
    required this.manifest,
    math.Random? random,
    NowMs? nowMs,
    Schedule? schedule,
  }) : _random = random ?? math.Random(),
       _now = nowMs ?? stopwatchNowMs,
       _schedule = schedule ?? timerSchedule;

  final AudioBackend backend;
  final SfxManifest manifest;
  final math.Random _random;
  final NowMs _now;
  final Schedule _schedule;

  final Map<String, Object> _sources = {};
  final Map<String, Future<Object?>> _loading = {};
  final List<ActiveSfx> _active = [];
  final Map<String, int> _lastStart = {};
  final Map<String, String> _lastFile = {};
  int _thinCounter = 0;

  double _volume = AudioRules.defaultEffectsVolume;
  bool _muted = false;

  /// Battle speed (1, 2, 3). Only thins priority-4 sounds; never pitches.
  int battleSpeed = 1;

  bool _ultDuck = false;
  int _ultDuckToken = 0;
  bool _overlayDuck = false;

  double get volume => _volume;
  bool get muted => _muted;
  bool get ultDucked => _ultDuck;
  bool get overlayDucked => _overlayDuck;

  /// Sounds still sounding, oldest first.
  List<ActiveSfx> get active {
    _prune();
    return List.unmodifiable(_active);
  }

  // ------------------------------------------------------------ loading

  /// Loads sounds ahead of time (§9: preload all install-pack effects).
  Future<void> preload([Iterable<String>? ids]) async {
    final files = <String>{
      for (final id in ids ?? manifest.sounds.keys) ...?manifest[id]?.files,
    };
    await Future.wait(files.map(_load));
  }

  Future<Object?> _load(String file) {
    final have = _sources[file];
    if (have != null) return Future.value(have);
    return _loading[file] ??= backend
        .load(file)
        .then<Object?>((s) {
          _sources[file] = s;
          return s;
        })
        .catchError((Object e) {
          debugPrint('audio: could not load $file: $e');
          return null;
        })
        // A block body: returning the removed future would await itself.
        .whenComplete(() {
          _loading.remove(file);
        });
  }

  // ------------------------------------------------------------ settings

  void setVolume(double v) {
    _volume = v.clamp(0.0, 1.0);
    _refreshVolumes();
  }

  void setMuted(bool m) {
    _muted = m;
    if (m) stopAll();
  }

  /// Ultimate freeze duck for [duration] (§5 Ducking).
  void duckUlt([
    Duration duration = const Duration(milliseconds: AudioRules.ultDuckMs),
  ]) {
    _ultDuck = true;
    final token = ++_ultDuckToken;
    _refreshVolumes();
    _schedule(duration, () {
      if (token != _ultDuckToken) return;
      _ultDuck = false;
      _refreshVolumes();
    });
  }

  /// A panel or modal is open over a running battle (§5 Ducking).
  void setOverlayDuck(bool on) {
    if (_overlayDuck == on) return;
    _overlayDuck = on;
    _refreshVolumes();
  }

  double _duckGain(SfxDef def, bool battle) {
    var db = 0.0;
    if (_ultDuck && def.priority >= AudioRules.ultDuckMinPriority) {
      db += AudioRules.ultDuckDb;
    }
    if (_overlayDuck && battle) db += AudioRules.overlayDuckDb;
    return dbToGain(db);
  }

  double _voiceVolume(ActiveSfx s) =>
      s.gain * _volume * _duckGain(s.def, s.battle);

  void _refreshVolumes() {
    _prune();
    for (final s in _active) {
      final v = s.voice;
      if (v != null) {
        backend.fade(
          v,
          _voiceVolume(s),
          const Duration(milliseconds: AudioRules.smoothMs),
        );
      }
    }
  }

  // ------------------------------------------------------------ playing

  /// Plays [id], now or after [delay] (decided when it fires).
  ///
  /// [gainDb] adds to the sound's level (cue sheets). [battle] marks battle
  /// sounds for the panel duck. [force] skips the copy limit and retrigger
  /// gap (scripted cue sheets that stack copies on purpose); the global cap
  /// still applies.
  SfxResult? play(
    String id, {
    double gainDb = 0,
    Duration delay = Duration.zero,
    bool battle = false,
    bool force = false,
    void Function(SfxResult r)? onPlayed,
  }) {
    if (delay > Duration.zero) {
      _schedule(delay, () {
        final r = _playNow(id, gainDb, battle, force);
        onPlayed?.call(r);
      });
      return null;
    }
    final r = _playNow(id, gainDb, battle, force);
    onPlayed?.call(r);
    return r;
  }

  SfxResult _playNow(String id, double gainDb, bool battle, bool force) {
    final def = manifest[id];
    if (def == null) {
      debugPrint('audio: unknown sound $id');
      return const SfxResult.dropped(SfxDrop.unknown);
    }
    if (_muted || _volume <= 0) return const SfxResult.dropped(SfxDrop.muted);
    final now = _now();
    _prune();

    if (!force) {
      final last = _lastStart[id];
      if (def.retriggerMs > 0 && last != null && now - last < def.retriggerMs) {
        return const SfxResult.dropped(SfxDrop.retrigger);
      }
    }
    if (def.priority >= AudioRules.thinnedPriority && battleSpeed > 1) {
      final keep = _thinCounter % battleSpeed == 0;
      _thinCounter++;
      if (!keep) return const SfxResult.dropped(SfxDrop.speedThinned);
    }
    if (!force) {
      final copies = _active.where((s) => s.id == id).length;
      if (copies >= def.maxInstances) {
        return const SfxResult.dropped(SfxDrop.maxInstances);
      }
    }
    ActiveSfx? evicted;
    if (_active.length >= AudioRules.globalCap) {
      evicted = _victimFor(def.priority);
      if (evicted == null) return const SfxResult.dropped(SfxDrop.globalCap);
      _stop(evicted, Duration.zero);
    }

    // Variation (§5): random file, never the same twice in a row.
    final file = _pickFile(def);
    var speed = 1.0;
    var jitterDb = 0.0;
    if (def.pitchJitter > 0) {
      speed += (_random.nextDouble() * 2 - 1) * def.pitchJitter;
    }
    if (def.gainJitterDb > 0) {
      jitterDb = (_random.nextDouble() * 2 - 1) * def.gainJitterDb;
    }
    final s = ActiveSfx._(
      def,
      now,
      def.seconds * 1000 / speed,
      battle,
      dbToGain(gainDb + jitterDb),
    );
    _active.add(s);
    _lastStart[id] = now;

    final src = _sources[file];
    if (src != null) {
      _start(s, src, speed);
    } else {
      _load(file).then((src) {
        if (src != null && !s.stopped) _start(s, src, speed);
      });
    }
    return SfxResult.played(s, evicted: evicted);
  }

  void _start(ActiveSfx s, Object src, double speed) {
    final v = backend.play(src, volume: _voiceVolume(s), speed: speed);
    if (v < 0) {
      s.stopped = true;
      return;
    }
    s.voice = v;
  }

  String _pickFile(SfxDef def) {
    if (def.files.length == 1) return def.files.first;
    final last = _lastFile[def.id];
    final choices = [
      for (final f in def.files)
        if (f != last) f,
    ];
    final f = choices[_random.nextInt(choices.length)];
    _lastFile[def.id] = f;
    return f;
  }

  /// The oldest sound of the lowest priority below [priority], if any.
  ActiveSfx? _victimFor(int priority) {
    ActiveSfx? best;
    for (final s in _active) {
      if (s.priority <= priority) continue;
      if (best == null || s.priority > best.priority) best = s;
      // Same priority: _active is oldest-first, keep the first found.
    }
    return best;
  }

  void _prune() {
    final now = _now();
    _active.removeWhere((s) {
      if (s.stopped) return true;
      if (now - s.startMs >= s.durationMs) return true;
      final v = s.voice;
      return v != null && !backend.isPlaying(v);
    });
  }

  // ------------------------------------------------------------ stopping

  /// Stops one sound, with an optional fade.
  void stop(ActiveSfx s, {Duration fade = Duration.zero}) {
    _stop(s, fade);
    _active.remove(s);
  }

  void _stop(ActiveSfx s, Duration fade) {
    s.stopped = true;
    _active.remove(s);
    final v = s.voice;
    if (v == null) return;
    if (fade > Duration.zero) {
      backend.fadeOutAndStop(v, fade);
    } else {
      backend.stop(v);
    }
  }

  /// Stops every copy of [id] (e.g. `ui_confirm_hold` on release).
  void stopId(String id, {Duration fade = Duration.zero}) {
    for (final s in [..._active.where((s) => s.id == id)]) {
      _stop(s, fade);
    }
  }

  void stopAll() {
    for (final s in [..._active]) {
      _stop(s, Duration.zero);
    }
  }

  void pauseAll(bool paused) {
    _prune();
    for (final s in _active) {
      final v = s.voice;
      if (v != null) backend.setPaused(v, paused);
    }
  }
}

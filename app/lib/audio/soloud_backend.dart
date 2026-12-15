import 'package:flutter/foundation.dart';
import 'package:flutter_soloud/flutter_soloud.dart';

import 'audio_backend.dart';

/// The real engine: flutter_soloud (art/audio.md §9; not flame_audio or
/// audioplayers). Every call is wrapped so a broken device never crashes the
/// game; it just goes quiet.
class SoloudBackend implements AudioBackend {
  SoLoud get _s => SoLoud.instance;

  /// Room for the 14 managed effects plus music, stingers and fades.
  static const _maxVoices = 32;

  @override
  Future<void> init() async {
    if (!_s.isInitialized) {
      await _s.init();
    }
    try {
      _s.setMaxActiveVoiceCount(_maxVoices);
    } catch (e) {
      debugPrint('audio: voice count not set: $e');
    }
  }

  @override
  Future<Object> load(String assetKey, {bool stream = false}) {
    // Web has no disk streaming; music is small enough to decode in memory.
    final mode = stream && !kIsWeb ? LoadMode.disk : LoadMode.memory;
    return _s.loadAsset(assetKey, mode: mode);
  }

  @override
  int play(
    Object source, {
    double volume = 1,
    double speed = 1,
    bool loop = false,
    Duration loopStart = Duration.zero,
  }) {
    try {
      final h = _s.play(
        source as AudioSource,
        volume: volume,
        looping: loop,
        loopingStartAt: loopStart,
      );
      if (speed != 1) _s.setRelativePlaySpeed(h, speed);
      return h.id;
    } catch (e) {
      debugPrint('audio: play failed: $e');
      return -1;
    }
  }

  SoundHandle? _h(int voice) => voice < 0 ? null : SoundHandle(voice);

  void _guard(void Function() fn) {
    try {
      fn();
    } catch (e) {
      debugPrint('audio: $e');
    }
  }

  @override
  void stop(int voice) {
    final h = _h(voice);
    if (h != null) _guard(() => _s.stop(h));
  }

  @override
  void fade(int voice, double to, Duration time) {
    final h = _h(voice);
    if (h == null) return;
    _guard(() {
      if (time <= Duration.zero) {
        _s.setVolume(h, to);
      } else {
        _s.fadeVolume(h, to, time);
      }
    });
  }

  @override
  void fadeOutAndStop(int voice, Duration time) {
    final h = _h(voice);
    if (h == null) return;
    _guard(() {
      if (time <= Duration.zero) {
        _s.stop(h);
        return;
      }
      _s.fadeVolume(h, 0, time);
      _s.scheduleStop(h, time);
    });
  }

  @override
  void setVolume(int voice, double volume) {
    final h = _h(voice);
    if (h != null) _guard(() => _s.setVolume(h, volume));
  }

  @override
  void seek(int voice, Duration position) {
    final h = _h(voice);
    if (h != null) _guard(() => _s.seek(h, position));
  }

  @override
  void setPaused(int voice, bool paused) {
    final h = _h(voice);
    if (h != null) _guard(() => _s.setPause(h, paused));
  }

  @override
  bool isPlaying(int voice) {
    final h = _h(voice);
    if (h == null) return false;
    try {
      return _s.getIsValidVoiceHandle(h);
    } catch (_) {
      return false;
    }
  }

  @override
  void setLowPass(Object source, int voice, double? hz) {
    // Per-sound filters are not supported on web (flutter_soloud docs).
    if (kIsWeb) return;
    final h = _h(voice);
    if (h == null) return;
    _guard(() {
      final f = (source as AudioSource).filters.biquadResonantFilter;
      if (hz == null) {
        if (f.isActive) f.wet(soundHandle: h).value = 0;
        return;
      }
      if (!f.isActive) f.activate();
      f.wet(soundHandle: h).value = 1;
      f.frequency(soundHandle: h).value = hz;
    });
  }

  @override
  void dispose() => _guard(_s.deinit);
}

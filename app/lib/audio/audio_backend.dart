import 'dart:async';
import 'dart:math' as math;

/// Schedules [fn] after [delay] (real time). Tests swap in a manual clock.
typedef Schedule = void Function(Duration delay, void Function() fn);

/// The default [Schedule]: a plain [Timer].
void timerSchedule(Duration delay, void Function() fn) {
  if (delay <= Duration.zero) {
    fn();
  } else {
    Timer(delay, fn);
  }
}

/// Milliseconds on a monotonic clock. Tests swap in a manual clock.
typedef NowMs = int Function();

final Stopwatch _clock = Stopwatch()..start();

/// The default [NowMs].
int stopwatchNowMs() => _clock.elapsedMilliseconds;

/// Converts decibels to a linear gain (-120 dB and below is silence).
double dbToGain(double db) => db <= -120 ? 0 : math.pow(10, db / 20).toDouble();

/// The thin engine layer under the music and sound managers (art/audio.md
/// §9). The real one is flutter_soloud; tests use [FakeAudioBackend].
///
/// Voices are plain ints. A voice that has finished or was stopped is no
/// longer [isPlaying]; calls on it are ignored.
abstract interface class AudioBackend {
  /// Starts the engine. Throws if audio can't start.
  Future<void> init();

  /// Loads an asset (`assets/audio/...`). [stream] keeps long music on disk.
  Future<Object> load(String assetKey, {bool stream = false});

  /// Starts a voice. [loopStart] is where a looping voice jumps back to.
  int play(
    Object source, {
    double volume = 1,
    double speed = 1,
    bool loop = false,
    Duration loopStart = Duration.zero,
  });

  void stop(int voice);

  /// Fades the voice's volume to [to] over [time].
  void fade(int voice, double to, Duration time);

  /// Fades to silence over [time], then stops.
  void fadeOutAndStop(int voice, Duration time);

  void setVolume(int voice, double volume);

  void seek(int voice, Duration position);

  void setPaused(int voice, bool paused);

  bool isPlaying(int voice);

  /// Low-passes the voice at [hz] (null removes the filter). Best effort:
  /// backends without per-voice filters (web) ignore it.
  void setLowPass(Object source, int voice, double? hz);

  void dispose();
}

import 'audio_backend.dart';

/// One voice started on a [FakeAudioBackend].
class FakeVoice {
  FakeVoice(
    this.id,
    this.asset,
    this.volume,
    this.speed,
    this.loop,
    this.loopStart,
  );

  final int id;
  final String asset;
  double volume;
  final double speed;
  final bool loop;
  final Duration loopStart;
  bool stopped = false;
  bool paused = false;
  bool ended = false;
  Duration? seekedTo;
  double? lowPassHz;

  /// Every fade: (target volume, time).
  final List<(double, Duration)> fades = [];

  /// Set when stopped through [AudioBackend.fadeOutAndStop].
  Duration? fadeOutTime;

  bool get playing => !stopped && !ended;
}

/// An in-memory [AudioBackend] for tests and headless runs: records every
/// call, plays nothing.
class FakeAudioBackend implements AudioBackend {
  FakeAudioBackend({this.failInit = false, this.failLoad = const {}});

  /// Makes [init] throw, to test the fail-soft path.
  bool failInit;

  /// Assets whose load throws.
  Set<String> failLoad;

  bool initialised = false;
  bool disposed = false;
  int initCalls = 0;
  final List<String> loaded = [];
  final Map<int, FakeVoice> voices = {};
  int _next = 1;

  /// Voices in start order.
  List<FakeVoice> get started => voices.values.toList();

  /// Voices still playing.
  List<FakeVoice> get playing => [
    for (final v in voices.values)
      if (v.playing) v,
  ];

  /// Assets of every voice started, in order.
  List<String> get playedAssets => [for (final v in voices.values) v.asset];

  /// Marks a voice as finished on its own.
  void end(int voice) => voices[voice]?.ended = true;

  @override
  Future<void> init() async {
    initCalls++;
    if (failInit) throw StateError('fake audio init failure');
    initialised = true;
  }

  @override
  Future<Object> load(String assetKey, {bool stream = false}) async {
    if (failLoad.contains(assetKey)) {
      throw StateError('fake load failure: $assetKey');
    }
    loaded.add(assetKey);
    return assetKey;
  }

  @override
  int play(
    Object source, {
    double volume = 1,
    double speed = 1,
    bool loop = false,
    Duration loopStart = Duration.zero,
  }) {
    final id = _next++;
    voices[id] = FakeVoice(
      id,
      source as String,
      volume,
      speed,
      loop,
      loopStart,
    );
    return id;
  }

  @override
  void stop(int voice) => voices[voice]?.stopped = true;

  @override
  void fade(int voice, double to, Duration time) {
    final v = voices[voice];
    if (v == null || !v.playing) return;
    v
      ..fades.add((to, time))
      ..volume = to;
  }

  @override
  void fadeOutAndStop(int voice, Duration time) {
    final v = voices[voice];
    if (v == null || !v.playing) return;
    v
      ..fades.add((0, time))
      ..volume = 0
      ..fadeOutTime = time
      ..stopped = true;
  }

  @override
  void setVolume(int voice, double volume) => voices[voice]?.volume = volume;

  @override
  void seek(int voice, Duration position) => voices[voice]?.seekedTo = position;

  @override
  void setPaused(int voice, bool paused) => voices[voice]?.paused = paused;

  @override
  bool isPlaying(int voice) => voices[voice]?.playing ?? false;

  @override
  void setLowPass(Object source, int voice, double? hz) =>
      voices[voice]?.lowPassHz = hz;

  @override
  void dispose() => disposed = true;
}

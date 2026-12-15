import 'dart:async';

import 'package:flutter/foundation.dart';

import 'audio_backend.dart';
import 'audio_data.dart';
import 'audio_rules.dart';

/// Where the player is, for picking the music (art/audio.md §3 "Plays").
sealed class MusicContext {
  const MusicContext();
}

/// Title screen ("Tap to start"), tutorial cold open, credits.
class TitleMusic extends MusicContext {
  const TitleMusic();
}

/// Story, Infinite, Legend Stages and the live Home battle of a chapter.
class RealmMusic extends MusicContext {
  const RealmMusic(this.chapter);
  final int chapter;
}

/// A raid, by its boss id in data/bosses.json.
class RaidMusic extends MusicContext {
  const RaidMusic(this.bossId);
  final String bossId;
}

/// Summon screen (Standard Temple, Featured Shrine, Altar tabs).
class SummonMusic extends MusicContext {
  const SummonMusic();
}

/// A comic panel; the panel data names its cue.
class ComicMusic extends MusicContext {
  const ComicMusic(this.cue);
  final String cue;
}

/// No music (e.g. a screen that wants silence).
class NoMusic extends MusicContext {
  const NoMusic();
}

/// Picks the cue for a context. [available] says whether a cue's pack is
/// downloaded; a missing pack plays `othrys_battle_loop` (§3 Packs).
String? selectMusic(MusicContext c, {bool Function(String cue)? available}) {
  bool ok(String id) => available?.call(id) ?? true;
  String orOthrys(String? id) => id != null && ok(id) ? id : MusicIds.othrys;
  return switch (c) {
    TitleMusic() => MusicIds.mainTheme,
    RealmMusic(:final chapter) => orOthrys(MusicIds.realmByChapter[chapter]),
    RaidMusic(:final bossId) => orOthrys(MusicIds.raidByBoss[bossId]),
    SummonMusic() => MusicIds.summonAltar,
    ComicMusic(:final cue) =>
      cue == MusicIds.comicTale || cue == MusicIds.comicDread ? cue : null,
    NoMusic() => null,
  };
}

/// Summon reveal tiers (GDD tiers 1–5).
enum SummonTier { mortal, hero, demigod, god, primordial }

class _Voice {
  _Voice(this.cue, this.voice, this.source);
  final MusicCue cue;
  final int voice;
  final Object source;
}

/// Music playback per art/audio.md §3: gapless loops with loop points,
/// crossfades between modes, boss and result transitions, summon ducks and
/// stingers, the ultimate-freeze duck. Battle speed never changes music.
class MusicManager {
  MusicManager({
    required this.backend,
    required this.catalog,
    Schedule? schedule,
    this.available,
  }) : _schedule = schedule ?? timerSchedule;

  final AudioBackend backend;
  final MusicCatalog catalog;
  final Schedule _schedule;

  /// Whether a cue's asset pack is ready (null = all ready).
  final bool Function(String cue)? available;

  final Map<String, Object> _sources = {};
  _Voice? _main;
  String? _requested;

  /// The realm loop to return to after a boss.
  String? _realmCue;
  bool _inBoss = false;

  /// Active ducks by name, in dB (the deepest one wins).
  final Map<String, double> _ducks = {};
  final List<_Voice> _stings = [];
  final List<_Voice> _revealStings = [];
  int _generation = 0;
  int _duckToken = 0;

  double _volume = AudioRules.defaultMusicVolume;
  bool _silenced = false;

  /// The cue playing (or starting).
  String? get current => _requested;
  bool get inBoss => _inBoss;
  double get volume => _volume;
  bool get silenced => _silenced;

  /// Current duck in dB (0 = none).
  double get duckDb => _ducks.values.fold(0.0, (a, b) => b < a ? b : a);

  // ------------------------------------------------------------ volume

  double get _master => _silenced ? 0 : _volume;
  double get _mainVolume => _master * dbToGain(duckDb);

  void setVolume(double v) {
    _volume = v.clamp(0.0, 1.0);
    _applyMain(const Duration(milliseconds: AudioRules.smoothMs));
  }

  /// Mute all, or "Let other apps' music play" (§8): our music stays silent.
  void setSilenced(bool s) {
    _silenced = s;
    _applyMain(const Duration(milliseconds: AudioRules.smoothMs));
    for (final v in [..._stings, ..._revealStings]) {
      backend.setVolume(v.voice, _master);
    }
  }

  void _applyMain(Duration time) {
    final m = _main;
    if (m != null) backend.fade(m.voice, _mainVolume, time);
  }

  void _duck(String name, double db, Duration time) {
    _ducks[name] = db;
    _applyMain(time);
  }

  void _unduck(String name, Duration time) {
    if (_ducks.remove(name) != null) _applyMain(time);
  }

  // ------------------------------------------------------------ loading

  Future<Object?> _source(MusicCue cue) async {
    final have = _sources[cue.id];
    if (have != null) return have;
    try {
      // Loops are streamed; stingers are tiny and decoded (§9 Loading).
      final s = await backend.load(cue.file, stream: cue.loop);
      _sources[cue.id] = s;
      return s;
    } catch (e) {
      debugPrint('audio: could not load ${cue.file}: $e');
      return null;
    }
  }

  /// Decodes the stingers ahead of time so they start on the beat.
  Future<void> preloadStings() async {
    for (final c in catalog.cues.values.where((c) => !c.loop)) {
      if (c.id == MusicIds.mainTheme) continue;
      await _source(c);
    }
  }

  // ------------------------------------------------------------ main track

  /// Switches to the music of [c] with the standard crossfade (§3.2).
  Future<void> play(MusicContext c) {
    final id = selectMusic(c, available: available);
    if (id == null) {
      return stopMain(const Duration(milliseconds: AudioRules.modeCrossfadeMs));
    }
    _inBoss = false;
    _ducks.remove('boss');
    if (c is RealmMusic) _realmCue = id;
    final fade = c is ComicMusic
        ? AudioRules.comicCrossfadeMs
        : AudioRules.modeCrossfadeMs;
    return playCue(id, crossfade: Duration(milliseconds: fade));
  }

  /// Plays a cue as the main track. Same cue again is a no-op. Loops start
  /// at 0 (the intro plays once per entry) unless [fromLoopStart].
  Future<void> playCue(
    String id, {
    Duration crossfade = const Duration(
      milliseconds: AudioRules.modeCrossfadeMs,
    ),
    bool fromLoopStart = false,
  }) async {
    if (_requested == id && _main != null) return;
    final cue = catalog[id];
    if (cue == null) {
      debugPrint('audio: unknown music $id');
      return;
    }
    _requested = id;
    final gen = ++_generation;
    final src = await _source(cue);
    if (src == null || gen != _generation) return;

    final old = _main;
    if (old != null) backend.fadeOutAndStop(old.voice, crossfade);
    final startVol = old == null || crossfade <= Duration.zero
        ? _mainVolume
        : 0.0;
    final v = backend.play(
      src,
      volume: startVol,
      loop: cue.loop,
      loopStart: cue.loop ? cue.loopStart : Duration.zero,
    );
    if (fromLoopStart && cue.loop) backend.seek(v, cue.loopStart);
    _main = _Voice(cue, v, src);
    if (startVol != _mainVolume) backend.fade(v, _mainVolume, crossfade);
  }

  Future<void> stopMain([Duration fade = Duration.zero]) async {
    ++_generation;
    _requested = null;
    final m = _main;
    _main = null;
    if (m == null) return;
    if (fade > Duration.zero) {
      backend.fadeOutAndStop(m.voice, fade);
    } else {
      backend.stop(m.voice);
    }
  }

  // ------------------------------------------------------------ stingers

  /// Plays a one-shot cue over the main track. [duckDb] ducks the main
  /// track while it plays and returns it over [returnTime].
  Future<int?> playSting(
    String id, {
    double? duckDb,
    Duration returnTime = const Duration(
      milliseconds: AudioRules.resultReturnMs,
    ),
    bool reveal = false,
  }) async {
    final cue = catalog[id];
    if (cue == null) {
      debugPrint('audio: unknown sting $id');
      return null;
    }
    if (duckDb != null) {
      final token = ++_duckToken;
      _duck('sting', duckDb, const Duration(milliseconds: AudioRules.smoothMs));
      _schedule(cue.length, () {
        if (token == _duckToken) _unduck('sting', returnTime);
      });
    }
    final src = await _source(cue);
    if (src == null) return null;
    final v = backend.play(src, volume: _master);
    final voice = _Voice(cue, v, src);
    (reveal ? _revealStings : _stings).add(voice);
    _schedule(cue.length, () {
      _stings.remove(voice);
      _revealStings.remove(voice);
    });
    return v;
  }

  // ------------------------------------------------------------ battle

  /// Boss wave (§3.2): `sting_boss_appears`, the loop ducks to silence over
  /// 0.5 s, then `story_boss_theme` starts from 0 once the sting has played.
  Future<void> enterBoss() async {
    if (_inBoss) return;
    _inBoss = true;
    final cur = _requested;
    if (cur != null && cur != MusicIds.storyBoss) _realmCue = cur;
    final gen = ++_generation;
    _duck('boss', -120, const Duration(milliseconds: AudioRules.bossDuckMs));
    final sting = catalog[MusicIds.stingBossAppears];
    unawaited(playSting(MusicIds.stingBossAppears));
    _schedule(sting?.length ?? Duration.zero, () {
      if (gen != _generation || !_inBoss) return;
      _ducks.remove('boss');
      playCue(MusicIds.storyBoss, crossfade: Duration.zero);
    });
  }

  /// After the boss: 1.0 s crossfade back to the realm loop from its
  /// `loop_start` (§3.2).
  Future<void> exitBoss() async {
    if (!_inBoss) return;
    _inBoss = false;
    _ducks.remove('boss');
    final realm = _realmCue;
    if (realm == null) {
      await stopMain(
        const Duration(milliseconds: AudioRules.bossReturnCrossfadeMs),
      );
      return;
    }
    await playCue(
      realm,
      crossfade: const Duration(milliseconds: AudioRules.bossReturnCrossfadeMs),
      fromLoopStart: true,
    );
  }

  /// Result screens (§3.2): the loop ducks 10 dB under the sting, then
  /// returns over 1 s.
  Future<void> resultSting({required bool win}) => playSting(
    win ? MusicIds.stingActClear : MusicIds.stingDefeat,
    duckDb: AudioRules.resultDuckDb,
  );

  /// Ultimate freeze (§5 Ducking): music ducks 6 dB and is low-passed at
  /// 1.2 kHz for 0.5 s.
  void ultFreeze([
    Duration d = const Duration(milliseconds: AudioRules.ultDuckMs),
  ]) {
    final m = _main;
    _duck('ult', AudioRules.ultDuckDb, const Duration(milliseconds: 50));
    if (m != null) {
      backend.setLowPass(m.source, m.voice, AudioRules.ultLowPassHz);
    }
    _schedule(d, () {
      _unduck('ult', const Duration(milliseconds: AudioRules.smoothMs));
      final now = _main;
      if (now != null) backend.setLowPass(now.source, now.voice, null);
    });
  }

  // ------------------------------------------------------------ summon

  /// A reveal starts (§3.2): the altar ducks 12 dB; God and Primordial
  /// cutscenes duck it to silence over the first 0.6 s (§5.1).
  void summonRevealDuck(SummonTier tier) {
    if (tier.index >= SummonTier.god.index) {
      _duck(
        'reveal',
        -120,
        const Duration(milliseconds: AudioRules.cutsceneBedOutMs),
      );
    } else {
      _duck(
        'reveal',
        AudioRules.revealDuckDb,
        const Duration(milliseconds: AudioRules.smoothMs),
      );
    }
  }

  /// The reveal is over: the altar comes back.
  void summonRevealEnd() => _unduck(
    'reveal',
    const Duration(milliseconds: AudioRules.resultReturnMs),
  );

  /// `bed_in` (§5.1): the altar fades back in from its loop start over 0.8 s.
  void bedIn() {
    _ducks.remove('reveal');
    final m = _main;
    if (m == null || m.cue.id != MusicIds.summonAltar) return;
    backend
      ..seek(m.voice, m.cue.loopStart)
      ..setVolume(m.voice, 0)
      ..fade(
        m.voice,
        _mainVolume,
        const Duration(milliseconds: AudioRules.bedInMs),
      );
  }

  /// One-by-one summons: a new card's stinger fades the previous one out
  /// over 0.15 s first, so fast tapping never stacks them (§5 Summon).
  Future<void> revealSting(String id, {bool replace = true}) async {
    if (replace) fadeRevealStings();
    await playSting(id, reveal: true);
  }

  void fadeRevealStings() {
    for (final v in _revealStings) {
      backend.fadeOutAndStop(
        v.voice,
        const Duration(milliseconds: AudioRules.stingerReplaceFadeMs),
      );
    }
    _revealStings.clear();
  }

  // ------------------------------------------------------------ app state

  void pauseAll(bool paused) {
    final m = _main;
    if (m != null) backend.setPaused(m.voice, paused);
    for (final v in [..._stings, ..._revealStings]) {
      backend.setPaused(v.voice, paused);
    }
  }
}

import 'package:shared_preferences/shared_preferences.dart';

import 'audio_rules.dart';

/// Settings → Sound (art/audio.md §8). Stored locally in their own
/// shared_preferences keys (not in PlayerSave); cloud sync is a later
/// milestone.
class AudioSettings {
  const AudioSettings({
    this.music = AudioRules.defaultMusicVolume,
    this.effects = AudioRules.defaultEffectsVolume,
    this.muteAll = false,
    this.otherAppsMusic = false,
    this.mono = false,
  });

  /// Music slider 0–1 (default 70 %).
  final double music;

  /// Effects slider 0–1 (default 100 %).
  final double effects;
  final bool muteAll;

  /// "Let other apps' music play": our music stays silent and effects mix
  /// with the other app.
  final bool otherAppsMusic;

  /// "Mono audio" (stored; see the open question in the M5 report).
  final bool mono;

  /// What the music actually plays at.
  double get effectiveMusic => muteAll || otherAppsMusic ? 0 : music;

  /// What the effects actually play at.
  double get effectiveEffects => muteAll ? 0 : effects;

  AudioSettings copyWith({
    double? music,
    double? effects,
    bool? muteAll,
    bool? otherAppsMusic,
    bool? mono,
  }) => AudioSettings(
    music: (music ?? this.music).clamp(0.0, 1.0),
    effects: (effects ?? this.effects).clamp(0.0, 1.0),
    muteAll: muteAll ?? this.muteAll,
    otherAppsMusic: otherAppsMusic ?? this.otherAppsMusic,
    mono: mono ?? this.mono,
  );

  @override
  bool operator ==(Object other) =>
      other is AudioSettings &&
      other.music == music &&
      other.effects == effects &&
      other.muteAll == muteAll &&
      other.otherAppsMusic == otherAppsMusic &&
      other.mono == mono;

  @override
  int get hashCode =>
      Object.hash(music, effects, muteAll, otherAppsMusic, mono);
}

/// Loads and saves [AudioSettings].
class AudioSettingsStore {
  const AudioSettingsStore();

  static const kMusic = 'audio.music';
  static const kEffects = 'audio.effects';
  static const kMuteAll = 'audio.mute_all';
  static const kOtherApps = 'audio.other_apps_music';
  static const kMono = 'audio.mono';

  Future<AudioSettings> load() async {
    try {
      final p = await SharedPreferences.getInstance();
      const d = AudioSettings();
      return AudioSettings(
        music: (p.getDouble(kMusic) ?? d.music).clamp(0.0, 1.0),
        effects: (p.getDouble(kEffects) ?? d.effects).clamp(0.0, 1.0),
        muteAll: p.getBool(kMuteAll) ?? d.muteAll,
        otherAppsMusic: p.getBool(kOtherApps) ?? d.otherAppsMusic,
        mono: p.getBool(kMono) ?? d.mono,
      );
    } catch (_) {
      return const AudioSettings();
    }
  }

  Future<void> save(AudioSettings s) async {
    try {
      final p = await SharedPreferences.getInstance();
      await p.setDouble(kMusic, s.music);
      await p.setDouble(kEffects, s.effects);
      await p.setBool(kMuteAll, s.muteAll);
      await p.setBool(kOtherApps, s.otherAppsMusic);
      await p.setBool(kMono, s.mono);
    } catch (_) {
      // Settings are a nicety; never crash over them.
    }
  }
}

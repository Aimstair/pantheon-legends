/// The sound system's fixed behaviour from art/audio.md (§3.2, §5, §6).
/// These are mixing rules from the approved audio doc, not balance numbers:
/// per-sound numbers (priority, copies, retrigger gap, jitter) come from
/// `sfx_manifest.json`, and loop points from each music cue's JSON.
abstract final class AudioRules {
  // ---- §5 sound manager
  /// Global cap: sounds at once.
  static const globalCap = 14;

  /// Priority classes (lower number = more important).
  static const priorityBoss = 0;
  static const prioritySignature = 1;
  static const priorityOutcome = 2;
  static const priorityHit = 3;
  static const prioritySwing = 4;

  /// Priority-4 sounds at 2x play 1 in 2, at 3x 1 in 3.
  static const thinnedPriority = 4;

  /// Ducking: ultimate freeze ducks music and priority 3–4 effects by 6 dB
  /// and low-passes the music at 1.2 kHz for 0.5 s.
  static const ultDuckDb = -6.0;
  static const ultDuckMs = 500;
  static const ultLowPassHz = 1200.0;
  static const ultDuckMinPriority = 3;

  /// A panel or modal over a running battle ducks battle effects by 6 dB.
  static const overlayDuckDb = -6.0;

  /// One-by-one summons: the next tap fades the previous stinger over 0.15 s.
  static const stingerReplaceFadeMs = 150;

  /// "cut after" in the cutscene cue sheets stops with a 0.08 s fade.
  static const cueCutFadeMs = 80;

  // ---- §3.2 music switching
  static const modeCrossfadeMs = 800;
  static const bossDuckMs = 500;
  static const bossReturnCrossfadeMs = 1000;
  static const resultDuckDb = -10.0;
  static const resultReturnMs = 1000;
  static const revealDuckDb = -12.0;
  static const comicCrossfadeMs = 600;

  /// §5.1: the altar bed fades out over the first 0.6 s of a rare cutscene,
  /// and `bed_in` fades it back in from its loop start over 0.8 s.
  static const cutsceneBedOutMs = 600;
  static const bedInMs = 800;

  // ---- §6 default sliders
  static const defaultMusicVolume = 0.70;
  static const defaultEffectsVolume = 1.00;

  /// Short fades used when a volume or duck changes so it never clicks.
  static const smoothMs = 100;
}

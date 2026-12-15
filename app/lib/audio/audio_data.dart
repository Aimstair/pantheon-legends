import 'dart:convert';

import 'package:flutter/services.dart';

/// One sound from `assets/audio/sfx/sfx_manifest.json` (art/audio.md §4).
class SfxDef {
  const SfxDef({
    required this.id,
    required this.files,
    required this.mixClass,
    required this.priority,
    required this.maxInstances,
    required this.retriggerMs,
    required this.seconds,
    required this.pitchJitter,
    required this.gainJitterDb,
  });

  factory SfxDef.fromJson(String id, Map<String, dynamic> j) => SfxDef(
    id: id,
    files: [for (final f in j['files'] as List<dynamic>) f as String],
    mixClass: j['mix_class'] as String,
    priority: (j['priority'] as num).toInt(),
    maxInstances: (j['max_instances'] as num).toInt(),
    retriggerMs: (j['retrigger_ms'] as num).toInt(),
    seconds: (j['seconds'] as num).toDouble(),
    pitchJitter: (j['pitch_jitter'] as num? ?? 0).toDouble(),
    gainJitterDb: (j['gain_jitter_db'] as num? ?? 0).toDouble(),
  );

  final String id;
  final List<String> files;

  /// ui · reward · combat · signature.
  final String mixClass;

  /// 0 boss/raid … 4 basic swings (lower = more important).
  final int priority;
  final int maxInstances;
  final int retriggerMs;
  final double seconds;

  /// ± fraction of playback speed (0.03 = ±3 %).
  final double pitchJitter;

  /// ± dB.
  final double gainJitterDb;
}

/// The whole SFX manifest.
class SfxManifest {
  SfxManifest(this.sounds);

  factory SfxManifest.fromJson(Map<String, dynamic> j) {
    final s = j['sounds'] as Map<String, dynamic>;
    return SfxManifest({
      for (final e in s.entries)
        e.key: SfxDef.fromJson(e.key, e.value as Map<String, dynamic>),
    });
  }

  static const path = 'assets/audio/sfx/sfx_manifest.json';

  static Future<SfxManifest> load(AssetBundle bundle) async =>
      SfxManifest.fromJson(
        jsonDecode(await bundle.loadString(path)) as Map<String, dynamic>,
      );

  final Map<String, SfxDef> sounds;

  SfxDef? operator [](String id) => sounds[id];
  bool contains(String id) => sounds.containsKey(id);
}

/// `assets/audio/sfx/skill_sound_map.json` (art/audio.md §5.2): skill id →
/// signature layer(s).
class SkillSoundMap {
  const SkillSoundMap({
    this.ultimates = const {},
    this.passives = const {},
    this.pets = const {},
    this.bosses = const {},
    this.elites = const {},
  });

  factory SkillSoundMap.fromJson(Map<String, dynamic> j) {
    Map<String, List<String>> sec(String k) {
      final m = j[k] as Map<String, dynamic>? ?? const {};
      return {
        for (final e in m.entries)
          e.key: e.value is List
              ? [for (final v in e.value as List<dynamic>) v as String]
              : [e.value as String],
      };
    }

    return SkillSoundMap(
      ultimates: sec('ultimates'),
      passives: sec('passives'),
      pets: sec('pets'),
      bosses: sec('bosses'),
      elites: sec('elites'),
    );
  }

  static const path = 'assets/audio/sfx/skill_sound_map.json';

  static Future<SkillSoundMap> load(AssetBundle bundle) async =>
      SkillSoundMap.fromJson(
        jsonDecode(await bundle.loadString(path)) as Map<String, dynamic>,
      );

  /// Ultimate skill id (`zeus.ult`) → layers.
  final Map<String, List<String>> ultimates;

  /// Passive skill id (`thor.mjolnir`) → layers.
  final Map<String, List<String>> passives;

  /// Pet id → layers.
  final Map<String, List<String>> pets;

  /// `<boss id>.<mechanic id>` → layers.
  final Map<String, List<String>> bosses;

  /// Elite modifier id → layers.
  final Map<String, List<String>> elites;

  Iterable<String> get allIds => [
    for (final m in [ultimates, passives, pets, bosses, elites])
      for (final l in m.values) ...l,
  ];
}

/// A music cue and its JSON sidecar (art/audio.md §3, §3.1).
class MusicCue {
  const MusicCue({
    required this.id,
    required this.file,
    required this.loop,
    required this.seconds,
    this.loopStartFrame = 0,
    this.loopEndFrame = 0,
    this.sampleRate = 44100,
  });

  factory MusicCue.fromJson(String id, Map<String, dynamic> j) => MusicCue(
    id: id,
    file: j['file'] as String,
    loop: j['kind'] == 'loop',
    seconds: (j['seconds'] as num).toDouble(),
    loopStartFrame: (j['loop_start'] as num? ?? 0).toInt(),
    loopEndFrame: (j['loop_end'] as num? ?? 0).toInt(),
    sampleRate: (j['sample_rate'] as num? ?? 44100).toInt(),
  );

  final String id;
  final String file;

  /// `loop` cues loop; `once` cues (themes, stingers) play once.
  final bool loop;
  final double seconds;

  /// Sample frames (§3.1: play from 0, at loop_end jump to loop_start).
  final int loopStartFrame;
  final int loopEndFrame;
  final int sampleRate;

  /// Loop start as time: `loop_start / sample_rate`.
  Duration get loopStart =>
      Duration(microseconds: (loopStartFrame * 1e6 / sampleRate).round());

  Duration get length => Duration(microseconds: (seconds * 1e6).round());
}

/// The 25 music cues of art/audio.md §3.
abstract final class MusicIds {
  static const mainTheme = 'main_theme';
  static const othrys = 'othrys_battle_loop';
  static const ginnungagap = 'ginnungagap_battle_loop';
  static const amduat = 'amduat_battle_loop';
  static const apsu = 'apsu_battle_loop';
  static const storyBoss = 'story_boss_theme';
  static const raidEtna = 'raid_etna_typhon';
  static const raidUruk = 'raid_uruk_bull';
  static const summonAltar = 'summon_altar';
  static const comicTale = 'comic_tale';
  static const comicDread = 'comic_dread';
  static const stingActClear = 'sting_act_clear';
  static const stingDefeat = 'sting_defeat';
  static const stingBossAppears = 'sting_boss_appears';
  static const stingRealmUnlock = 'sting_realm_unlock';
  static const stingOfflineRewards = 'sting_offline_rewards';
  static const stingChainFinisher = 'sting_chain_finisher';
  static const stingFriezeGod = 'sting_frieze_god';
  static const stingFriezePrimordial = 'sting_frieze_primordial';
  static const summonMortal = 'summon_mortal';
  static const summonHero = 'summon_hero';
  static const summonDemigod = 'summon_demigod';
  static const summonGod = 'summon_god';
  static const summonPrimordial = 'summon_primordial';
  static const summonShiny = 'summon_shiny';

  static const all = [
    mainTheme,
    othrys,
    ginnungagap,
    amduat,
    apsu,
    storyBoss,
    raidEtna,
    raidUruk,
    summonAltar,
    comicTale,
    comicDread,
    stingActClear,
    stingDefeat,
    stingBossAppears,
    stingRealmUnlock,
    stingOfflineRewards,
    stingChainFinisher,
    stingFriezeGod,
    stingFriezePrimordial,
    summonMortal,
    summonHero,
    summonDemigod,
    summonGod,
    summonPrimordial,
    summonShiny,
  ];

  /// Chapter → realm loop (§3: Ch 1 Othrys … Ch 4 Apsû).
  static const realmByChapter = {1: othrys, 2: ginnungagap, 3: amduat, 4: apsu};

  /// Raid boss id (data/bosses.json) → raid theme.
  static const raidByBoss = {'typhon': raidEtna, 'bull_heaven': raidUruk};

  /// Cues outside the install pack (§3 Packs).
  static const notInInstallPack = {
    ginnungagap,
    amduat,
    apsu,
    raidEtna,
    raidUruk,
  };
}

/// All music cue sidecars.
class MusicCatalog {
  MusicCatalog(this.cues);

  static String jsonPath(String id) => 'assets/audio/music/$id.json';

  static Future<MusicCatalog> load(AssetBundle bundle) async {
    final cues = <String, MusicCue>{};
    for (final id in MusicIds.all) {
      try {
        final j = jsonDecode(await bundle.loadString(jsonPath(id)));
        cues[id] = MusicCue.fromJson(id, j as Map<String, dynamic>);
      } catch (_) {
        // A missing pack cue: the manager falls back to Othrys (§3 Packs).
      }
    }
    return MusicCatalog(cues);
  }

  final Map<String, MusicCue> cues;

  MusicCue? operator [](String id) => cues[id];
}

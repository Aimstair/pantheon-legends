import 'dart:convert';

import 'modes_progress.dart';
import 'summon_settings.dart';

import 'package:pl_sim/pl_sim.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// One owned unit copy.
class OwnedUnit {
  OwnedUnit({
    required this.iid,
    required this.unitId,
    this.level = 1,
    this.stars = 0,
    this.shiny = false,
    this.isNew = true,
  });

  final int iid;
  final String unitId;
  int level;
  int stars;
  final bool shiny;
  bool isNew;

  Map<String, Object> toJson() => {
    'iid': iid,
    'unit': unitId,
    'level': level,
    'stars': stars,
    'shiny': shiny,
    'new': isNew,
  };

  factory OwnedUnit.fromJson(Map<String, dynamic> j) => OwnedUnit(
    iid: j['iid'] as int,
    unitId: j['unit'] as String,
    level: j['level'] as int,
    stars: j['stars'] as int,
    shiny: j['shiny'] as bool,
    isNew: (j['new'] as bool?) ?? false,
  );
}

/// Tutorial checkpoints (ftue §3): T1 age, T2–T2c cold open and panels,
/// T3–T4a summon and squad, T5–T6 battle and first clear, T7 level up.
/// T8 runs when T7 finishes. Saved by name, so older saves keep their step.
enum TutorialStep {
  age,
  coldOpen,
  summon,
  x10,
  results,
  equipBest,
  fight,
  battle,
  levelUp,
  done,
}

/// The local-only save (C4 §3, hook slice). Schema 1.
class PlayerSave {
  PlayerSave();

  static const schema = 1;

  TutorialStep tutorial = TutorialStep.age;

  /// T1 birth year (GDD §14): sets the ad mode and chat for under-13s.
  int? birthYear;

  /// Last time the game was open (ms since epoch), for the offline chest.
  int lastSeenMs = 0;

  /// The offline chest has been introduced (first claim asks for
  /// notifications, GDD §9.7).
  bool offlineClaimed = false;

  /// Systems whose unlock card has been shown (ftue §4, one at a time).
  final Set<String> seenUnlocks = {};
  int offerings = 0;
  int gold = 0;
  int xpScrolls = 0;
  int essence = 0;
  int ore = 0;

  /// Infinite and Legend progress (holds Eternal Dust too).
  ModesProgress modes = ModesProgress();

  /// Evolution materials by item key (pl_econ EvoItem: `sigil.<myth>`,
  /// `crest.<line>`, `dust`, `core`).
  final Map<String, int> items = {};

  /// Auto-release, cutscene and Summon Skip settings.
  SummonSettings summonSettings = SummonSettings();
  int pity = 0;
  int summonerLevel = 1;
  int summonerXp = 0;
  int nextIid = 1;
  final List<OwnedUnit> roster = [];
  final Map<Slot, int> squad = {};

  /// Next Story act to play, and the highest cleared (0 = none).
  int chapter = 1;
  int act = 1;
  int clearedChapter = 0;
  int clearedAct = 0;
  bool autoNext = false;
  int speed = 1;
  int offeringsToday = 0;
  String offeringsDay = '';
  int runIndex = 0;

  OwnedUnit? unitByIid(int iid) {
    for (final u in roster) {
      if (u.iid == iid) return u;
    }
    return null;
  }

  int chaptersCleared() =>
      clearedAct >= 10 ? clearedChapter : clearedChapter - 1;

  Map<String, Object> toJson() => {
    'schema': schema,
    'tutorial': tutorial.name,
    'offerings': offerings,
    'gold': gold,
    'xpScrolls': xpScrolls,
    'essence': essence,
    'ore': ore,
    'modes': modes.toJson(),
    'items': Map.of(items),
    'summonSettings': summonSettings.toJson(),
    'pity': pity,
    'summonerLevel': summonerLevel,
    'summonerXp': summonerXp,
    'nextIid': nextIid,
    'roster': [for (final u in roster) u.toJson()],
    'squad': {for (final e in squad.entries) e.key.name: e.value},
    'chapter': chapter,
    'act': act,
    'clearedChapter': clearedChapter,
    'clearedAct': clearedAct,
    'autoNext': autoNext,
    'speed': speed,
    'offeringsToday': offeringsToday,
    'offeringsDay': offeringsDay,
    'runIndex': runIndex,
    'birthYear': ?birthYear,
    'lastSeenMs': lastSeenMs,
    'offlineClaimed': offlineClaimed,
    'seenUnlocks': seenUnlocks.toList(),
  };

  factory PlayerSave.fromJson(Map<String, dynamic> j) {
    final s = PlayerSave()
      ..tutorial = TutorialStep.values.byName(j['tutorial'] as String)
      ..offerings = j['offerings'] as int
      ..gold = j['gold'] as int
      ..xpScrolls = j['xpScrolls'] as int
      ..essence = j['essence'] as int
      ..ore = (j['ore'] as int?) ?? 0
      ..modes = ModesProgress.fromJson(j['modes'] as Map<String, dynamic>?)
      ..summonSettings = SummonSettings.fromJson(
        j['summonSettings'] as Map<String, dynamic>?,
      )
      ..pity = j['pity'] as int
      ..summonerLevel = j['summonerLevel'] as int
      ..summonerXp = j['summonerXp'] as int
      ..nextIid = j['nextIid'] as int
      ..chapter = j['chapter'] as int
      ..act = j['act'] as int
      ..clearedChapter = j['clearedChapter'] as int
      ..clearedAct = j['clearedAct'] as int
      ..autoNext = j['autoNext'] as bool
      ..speed = j['speed'] as int
      ..offeringsToday = j['offeringsToday'] as int
      ..offeringsDay = j['offeringsDay'] as String
      ..runIndex = (j['runIndex'] as int?) ?? 0
      ..birthYear = j['birthYear'] as int?
      ..lastSeenMs = (j['lastSeenMs'] as int?) ?? 0
      ..offlineClaimed = (j['offlineClaimed'] as bool?) ?? false;
    s.seenUnlocks.addAll(((j['seenUnlocks'] as List?) ?? const []).cast());
    s.items.addAll({
      for (final e in ((j['items'] as Map?) ?? const {}).entries)
        '${e.key}': (e.value as num).toInt(),
    });
    for (final u in j['roster'] as List) {
      s.roster.add(OwnedUnit.fromJson(u as Map<String, dynamic>));
    }
    (j['squad'] as Map<String, dynamic>).forEach(
      (k, v) => s.squad[Slot.values.byName(k)] = v as int,
    );
    return s;
  }
}

/// Save storage interface; the hook slice keeps one JSON document locally.
abstract class SaveStore {
  Future<PlayerSave?> load();
  Future<void> save(PlayerSave s);
}

class LocalSaveStore implements SaveStore {
  static const _key = 'pl_save_v1';

  @override
  Future<PlayerSave?> load() async {
    final p = await SharedPreferences.getInstance();
    final raw = p.getString(_key);
    if (raw == null) return null;
    try {
      final j = jsonDecode(raw) as Map<String, dynamic>;
      if (j['schema'] != PlayerSave.schema) return null; // cache is disposable
      return PlayerSave.fromJson(j);
    } on Object {
      return null;
    }
  }

  @override
  Future<void> save(PlayerSave s) async {
    final p = await SharedPreferences.getInstance();
    await p.setString(_key, jsonEncode(s.toJson()));
  }
}

/// In-memory store for tests.
class MemorySaveStore implements SaveStore {
  String? raw;
  @override
  Future<PlayerSave?> load() async => raw == null
      ? null
      : PlayerSave.fromJson(jsonDecode(raw!) as Map<String, dynamic>);
  @override
  Future<void> save(PlayerSave s) async => raw = jsonEncode(s.toJson());
}

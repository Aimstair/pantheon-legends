/// What auto-release does with a new copy of one tier (GDD §6.4).
enum AutoReleaseMode {
  off,

  /// Release to Essence.
  release,

  /// Feed to Ascension (up to max stars, then the overflow is released).
  feed,
}

/// Rare-pull cutscene setting (GDD §6.1; gacha.cutscenes.setting).
enum CutsceneMode { always, newUnitsOnly }

/// Summon settings kept in the save (GDD §6.1, §6.4; ui-spec §6.6).
class SummonSettings {
  SummonSettings();

  /// Per tier (gacha.auto_release.tiers: Mortal to God). A missing tier is
  /// Off (gacha.auto_release.default_on is false).
  final Map<int, AutoReleaseMode> autoRelease = {};

  /// Tiers whose Include shinies switch is on (default off: shiny copies
  /// are always kept).
  final Set<int> includeShinies = {};

  CutsceneMode cutscenes = CutsceneMode.always;

  /// Summon Skip on / off. It only matters while the season pass is
  /// active (default On, ui-spec §6.6).
  bool summonSkip = true;

  AutoReleaseMode modeFor(int tier) => autoRelease[tier] ?? AutoReleaseMode.off;

  Map<String, Object> toJson() => {
    'autoRelease': {
      for (final e in autoRelease.entries) '${e.key}': e.value.name,
    },
    'includeShinies': includeShinies.toList()..sort(),
    'cutscenes': cutscenes.name,
    'summonSkip': summonSkip,
  };

  factory SummonSettings.fromJson(Map<String, dynamic>? j) {
    final s = SummonSettings();
    if (j == null) return s;
    final ar = (j['autoRelease'] as Map?) ?? const {};
    for (final e in ar.entries) {
      final mode = AutoReleaseMode.values.asNameMap()['${e.value}'];
      final tier = int.tryParse('${e.key}');
      if (mode != null && tier != null) s.autoRelease[tier] = mode;
    }
    s.includeShinies.addAll(
      ((j['includeShinies'] as List?) ?? const []).map(
        (e) => (e as num).toInt(),
      ),
    );
    s.cutscenes =
        CutsceneMode.values.asNameMap()['${j['cutscenes']}'] ??
        CutsceneMode.always;
    s.summonSkip = (j['summonSkip'] as bool?) ?? true;
    return s;
  }
}

// Infinite and Legend progress (E1 M5), saved inside PlayerSave as `modes`.

/// Infinite and Legend progress. Saved inside PlayerSave as `modes`.
class ModesProgress {
  ModesProgress();

  /// Best wave cleared per chapter's Infinite (GDD §9.3).
  final Map<int, int> infiniteBest = {};

  /// Infinite runs that have ended (ftue §4: Legend Stages follow the first).
  int infiniteRunsEnded = 0;

  /// A session started while Infinite was already open (ftue §4).
  bool sessionSinceInfinite = false;

  /// Legend Stage ids cleared at least once.
  final Set<String> legendCleared = {};

  /// Attempts used today per line, and the UTC day they belong to.
  final Map<String, int> legendAttempts = {};
  String attemptsDay = '';

  /// Materials the hook-slice save has no field for yet.
  final Map<String, int> crests = {};
  int dust = 0;
  final Map<String, int> relics = {};
  int fateThreads = 0;

  /// Capped repeat Dust and Relics earned today (economy §6.2, §7).
  int dustToday = 0;
  final Map<String, int> relicsToday = {};

  /// Farmed Myth Sigils earned today per myth, and boosted Story replays
  /// used today (economy §6.2).
  final Map<String, int> sigilsToday = {};
  int boostedReplaysToday = 0;
  String capsDay = '';

  Map<String, Object> toJson() => {
    'infiniteBest': {for (final e in infiniteBest.entries) '${e.key}': e.value},
    'infiniteRunsEnded': infiniteRunsEnded,
    'sessionSinceInfinite': sessionSinceInfinite,
    'legendCleared': legendCleared.toList()..sort(),
    'legendAttempts': Map.of(legendAttempts),
    'attemptsDay': attemptsDay,
    'crests': Map.of(crests),
    'dust': dust,
    'relics': Map.of(relics),
    'fateThreads': fateThreads,
    'dustToday': dustToday,
    'relicsToday': Map.of(relicsToday),
    'sigilsToday': Map.of(sigilsToday),
    'boostedReplaysToday': boostedReplaysToday,
    'capsDay': capsDay,
  };

  factory ModesProgress.fromJson(Map<String, dynamic>? j) {
    final p = ModesProgress();
    if (j == null) return p;
    Map<String, int> ints(Object? o) => {
      for (final e in ((o as Map?) ?? const {}).entries)
        '${e.key}': (e.value as num).toInt(),
    };
    p.infiniteBest.addAll({
      for (final e in ints(j['infiniteBest']).entries)
        int.parse(e.key): e.value,
    });
    p
      ..infiniteRunsEnded = (j['infiniteRunsEnded'] as num?)?.toInt() ?? 0
      ..sessionSinceInfinite = j['sessionSinceInfinite'] as bool? ?? false
      ..attemptsDay = j['attemptsDay'] as String? ?? ''
      ..dust = (j['dust'] as num?)?.toInt() ?? 0
      ..fateThreads = (j['fateThreads'] as num?)?.toInt() ?? 0
      ..dustToday = (j['dustToday'] as num?)?.toInt() ?? 0
      ..boostedReplaysToday = (j['boostedReplaysToday'] as num?)?.toInt() ?? 0
      ..capsDay = j['capsDay'] as String? ?? '';
    p.legendCleared.addAll([
      for (final s in (j['legendCleared'] as List?) ?? const []) '$s',
    ]);
    p.legendAttempts.addAll(ints(j['legendAttempts']));
    p.crests.addAll(ints(j['crests']));
    p.relics.addAll(ints(j['relics']));
    p.relicsToday.addAll(ints(j['relicsToday']));
    p.sigilsToday.addAll(ints(j['sigilsToday']));
    return p;
  }
}

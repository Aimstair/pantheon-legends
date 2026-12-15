// System unlocks from unlocks.json (GDD §7.2, economy §5.3, T-LEVEL-2).
import 'package:pl_content/pl_content.dart';

/// Where the player is, as the unlock rules read it.
class UnlockState {
  const UnlockState({
    this.summonerLevel = 1,
    this.chaptersCleared = 0,
    this.chapterReached = 1,
    this.clearedActs = const {},
  });
  final int summonerLevel;

  /// Highest chapter fully cleared.
  final int chaptersCleared;

  /// Highest chapter the player has entered.
  final int chapterReached;

  /// Cleared Story acts as (chapter, act).
  final Set<(int, int)> clearedActs;
}

class Unlocks {
  Unlocks(this.content);
  final Content content;

  SystemUnlock? _entry(String system) {
    for (final u in content.unlocks.unlocks) {
      if (u.system == system) return u;
    }
    return null;
  }

  /// The Summoner level a system needs, if it is level-gated.
  int? levelFor(String system) => _entry(system)?.at.level;

  /// Whether [system] is open. Unknown systems are closed.
  bool isUnlocked(String system, UnlockState s) {
    final e = _entry(system);
    if (e == null) return false;
    return _met(e.at, s);
  }

  bool _met(UnlockRule r, UnlockState s) {
    if (r.tutorial) return true;
    if (r.level != null && s.summonerLevel < r.level!) return false;
    if (r.chapterCleared != null && s.chaptersCleared < r.chapterCleared!) {
      return false;
    }
    if (r.chapterReached != null && s.chapterReached < r.chapterReached!) {
      return false;
    }
    if (r.chapter != null && r.act != null) {
      if (!s.clearedActs.contains((r.chapter!, r.act!))) return false;
    }
    // Account-age and Google-link gates belong to the server (M6); until
    // then such systems stay closed.
    if (r.accountAgeDays != null || r.googleLinked != null) return false;
    return r.level != null ||
        r.chapterCleared != null ||
        r.chapterReached != null ||
        (r.chapter != null && r.act != null);
  }

  /// Level-gated systems that open on a level-up from [from] to [to], in
  /// data order: two due together are introduced one after another
  /// (T-LEVEL-2).
  List<String> newOnLevelUp(int from, int to) => [
    for (final u in content.unlocks.unlocks)
      if (u.at.level != null && u.at.level! > from && u.at.level! <= to)
        u.system,
  ];
}

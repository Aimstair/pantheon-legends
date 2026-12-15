import 'package:pl_econ/pl_econ.dart';

import '../save/player_save.dart';
import 'game.dart';

/// E1 M5 ships evolution T1 → T2 only ("Unit detail (06, evolution T1→T2
/// only)"). A build-scope limit, not a balance number.
const sliceMaxEvolveTier = 2;

/// Unit-detail rules over [GameModel] (Level up, Max, Evolution, Ascension
/// display). Rules come from pl_econ and the data files.
extension UnitOps on GameModel {
  EvolutionRules get evolutionRules => EvolutionRules(content);

  /// Owned evolution materials by item key (not Gold, see [evoWallet]).
  Map<String, int> get materials {
    // Dust and Crests earned in Infinite, Legend Stages and the offline
    // chest land in ModesProgress; fold them into the saved items map.
    final m = s.modes;
    if (m.dust > 0) {
      s.items[EvoItem.dust] = (s.items[EvoItem.dust] ?? 0) + m.dust;
      m.dust = 0;
    }
    for (final e in m.crests.entries) {
      final k = EvoItem.crest(e.key);
      s.items[k] = (s.items[k] ?? 0) + e.value;
    }
    m.crests.clear();
    return s.items;
  }

  /// Everything an evolution can spend, Gold included.
  Map<String, int> get evoWallet => {...materials, EvoItem.gold: s.gold};

  int itemCount(String key) =>
      key == EvoItem.gold ? s.gold : (materials[key] ?? 0);

  // ------------------------------------------------------------ levels

  /// XP Scrolls and Gold for the next level (economy §4).
  ({int scrolls, int gold}) levelCost(OwnedUnit u) {
    final xp = rewards.xpToNext(u.level);
    return (
      scrolls: (xp / content.economy.xpGold.xpScroll).ceil(),
      gold: rewards.goldToNext(u.level),
    );
  }

  /// Levels up while the unit is below its cap and the cost is affordable.
  /// Returns the levels gained.
  int levelUpMax(OwnedUnit u) {
    var n = 0;
    while (canLevelUp(u)) {
      levelUp(u);
      n++;
    }
    return n;
  }

  // ------------------------------------------------------------ evolution

  /// Checks [u] against its next evolution step (GDD §5.5).
  EvolveCheck evolveCheck(OwnedUnit u) => evolutionRules.check(
    unitId: u.unitId,
    level: u.level,
    ascension: u.stars,
    systemUnlocked: unlocked('evolution'),
    have: evoWallet,
    maxToTier: sliceMaxEvolveTier,
  );

  /// Evolves [u] into its next form: pays the cost and replaces the roster
  /// entry with the evolved unit under the same instance id, keeping level,
  /// stars and shiny (carry-over, GDD §5.5). Squad slots point at the id,
  /// so the evolved unit stays in its slot. Returns null when blocked.
  OwnedUnit? evolve(OwnedUnit u) {
    final k = evolveCheck(u);
    if (!k.ok) return null;
    final after = evolutionRules.pay(k, evoWallet);
    s.gold = after.remove(EvoItem.gold)!;
    materials
      ..clear()
      ..addAll(after);
    final next = OwnedUnit(
      iid: u.iid,
      unitId: k.step!.to,
      level: u.level,
      stars: u.stars,
      shiny: u.shiny,
      isNew: false,
    );
    final i = s.roster.indexWhere((r) => r.iid == u.iid);
    s.roster[i] = next;
    commit();
    return next;
  }

  // ------------------------------------------------------------ ascension

  /// Spare copies for Ascension: other copies of the same line (an
  /// evolution line counts as one unit, GDD §7.3).
  int ascensionCopies(OwnedUnit u) {
    String lineOf(String id) => content.unitById[id]!.line ?? id;
    final line = lineOf(u.unitId);
    return s.roster
        .where((r) => r.iid != u.iid && lineOf(r.unitId) == line)
        .length;
  }

  /// Copies the next star needs (gacha.ascension_copies), null at max.
  int? ascensionNeed(OwnedUnit u) => content.gacha.ascensionCopies[u.stars + 1];

  /// Maximum Ascension stars (the highest key in gacha.ascension_copies).
  int get maxStars =>
      content.gacha.ascensionCopies.keys.reduce((a, b) => a > b ? a : b);
}

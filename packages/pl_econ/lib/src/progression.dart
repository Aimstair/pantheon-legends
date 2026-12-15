// Unit progression: Ascension by sacrifice (GDD §7.3), evolution (GDD §5.5,
// economy §6.1), Divine Essence and the Altar of Creation (GDD §6.3).
// Every number comes from gacha.json and evolutions.json.
import 'package:meta/meta.dart';
import 'package:pl_content/pl_content.dart';

/// A unit as the progression rules see it.
@immutable
class ProgUnit {
  const ProgUnit({
    required this.unitId,
    this.level = 1,
    this.stars = 0,
    this.shiny = false,
    this.locked = false,
    this.support = false,
  });
  final String unitId;
  final int level;
  final int stars;
  final bool shiny;
  final bool locked;
  final bool support;
}

/// Why an action is refused. `null` from a check means allowed.
enum ProgRefusal {
  maxStars,
  notSameLine,
  sameCopy,
  fodderLocked,
  fodderSupport,
  shinyNeedsConfirm,
  noEvolution,
  notAtLevelCap,
  notEnoughStars,
  notEnoughMaterials,
  altarLocked,
  notEligible,
  notEnoughEssence,
}

/// Materials a player holds, keyed like evolution costs.
@immutable
class Materials {
  const Materials({
    this.gold = 0,
    this.sigils = const {},
    this.crests = const {},
    this.dust = 0,
    this.cores = 0,
    this.eventRelics = const {},
  });
  final int gold;

  /// By myth (`greek`, `norse`, ...).
  final Map<String, int> sigils;

  /// By evolution line.
  final Map<String, int> crests;
  final int dust;
  final int cores;

  /// By event id.
  final Map<String, int> eventRelics;
}

class Progression {
  Progression(this.content);
  final Content content;

  GachaFile get _g => content.gacha;

  int get maxStars => _g.ascensionCopies.length;

  // ---------------------------------------------------------------- Ascension

  /// The evolution line a unit belongs to (itself when it has none).
  String lineOf(String unitId) => content.unit(unitId).line ?? unitId;

  /// Copies needed for the next star.
  int copiesForNextStar(int stars) => _g.ascensionCopies[stars + 1] ?? 0;

  /// GDD §7.3: same unit (an evolution line counts as one), not locked, not
  /// the Support; a shiny fodder needs a second confirmation.
  ProgRefusal? checkAscend(
    ProgUnit target,
    ProgUnit fodder, {
    bool shinyConfirmed = false,
    bool sameInstance = false,
  }) {
    if (sameInstance) return ProgRefusal.sameCopy;
    if (target.stars >= maxStars) return ProgRefusal.maxStars;
    if (lineOf(target.unitId) != lineOf(fodder.unitId)) {
      return ProgRefusal.notSameLine;
    }
    if (fodder.locked) return ProgRefusal.fodderLocked;
    if (fodder.support) return ProgRefusal.fodderSupport;
    if (fodder.shiny && !shinyConfirmed) return ProgRefusal.shinyNeedsConfirm;
    return null;
  }

  // ---------------------------------------------------------------- evolution

  Evolution? nextEvolution(String unitId) {
    for (final e in content.evolutions.evolutions) {
      if (e.from == unitId) return e;
    }
    return null;
  }

  int levelCap(String unitId) =>
      content.constants.tiers[content.unit(unitId).tier]!.levelCap;

  /// GDD §5.5: at the tier level cap, at least the required stars, and the
  /// materials and Gold.
  ProgRefusal? checkEvolve(ProgUnit u, Materials m) {
    final e = nextEvolution(u.unitId);
    if (e == null) return ProgRefusal.noEvolution;
    if (e.requires.atLevelCap && u.level < levelCap(u.unitId)) {
      return ProgRefusal.notAtLevelCap;
    }
    if (u.stars < e.requires.minAscension) return ProgRefusal.notEnoughStars;
    if (!canPay(e.cost, m)) return ProgRefusal.notEnoughMaterials;
    return null;
  }

  bool canPay(EvolutionCost c, Materials m) {
    if ((c.gold ?? 0) > m.gold) return false;
    if ((c.sigils ?? 0) > (m.sigils[c.sigilMyth] ?? 0)) return false;
    if ((c.crests ?? 0) > (m.crests[c.crestLine] ?? 0)) return false;
    if ((c.dust ?? 0) > m.dust) return false;
    if ((c.cores ?? 0) > m.cores) return false;
    if ((c.eventRelics ?? 0) > (m.eventRelics[c.event] ?? 0)) return false;
    return true;
  }

  /// The evolved unit keeps level, stars and shininess (GDD §5.5).
  ProgUnit evolve(ProgUnit u) {
    final e = nextEvolution(u.unitId)!;
    return ProgUnit(
      unitId: e.to,
      level: u.level,
      stars: u.stars,
      shiny: u.shiny,
      locked: u.locked,
      support: u.support,
    );
  }

  Materials pay(EvolutionCost c, Materials m) {
    Map<String, int> minus(Map<String, int> x, String? k, int? v) =>
        k == null || v == null ? x : ({...x}..[k] = (x[k] ?? 0) - v);
    return Materials(
      gold: m.gold - (c.gold ?? 0),
      sigils: minus(m.sigils, c.sigilMyth, c.sigils),
      crests: minus(m.crests, c.crestLine, c.crests),
      dust: m.dust - (c.dust ?? 0),
      cores: m.cores - (c.cores ?? 0),
      eventRelics: minus(m.eventRelics, c.event, c.eventRelics),
    );
  }

  // ---------------------------------------------------------------- Essence and Altar

  /// Divine Essence one summon of [tier] gives.
  int essenceForTier(int tier) => _g.essence[tier] ?? 0;

  /// Essence for releasing one copy of [unitId] (same as its summon value).
  int essenceForRelease(String unitId) =>
      essenceForTier(content.unit(unitId).tier);

  int get _godTier => _g.pity.tier;
  int get _primordialTier => _g.tierRates.keys.reduce((a, b) => a > b ? a : b);

  /// Essence the Altar charges for [unitId], or null if it can't be crafted
  /// (only Gods and Primordials).
  int? altarCost(String unitId) {
    final t = content.unit(unitId).tier;
    if (t == _godTier) return _g.altar.god;
    if (t == _primordialTier) return _g.altar.primordial;
    return null;
  }

  /// GDD §6.3: unlocked by Summoner level; the unit must have been seen in
  /// battle or in the player's pool ([seen]).
  ProgRefusal? checkAltar(
    String unitId, {
    required int summonerLevel,
    required int essence,
    required Set<String> seen,
  }) {
    final need = _g.altar.unlock.level;
    if (need != null && summonerLevel < need) return ProgRefusal.altarLocked;
    final cost = altarCost(unitId);
    if (cost == null || !seen.contains(unitId)) return ProgRefusal.notEligible;
    if (essence < cost) return ProgRefusal.notEnoughEssence;
    return null;
  }

  /// A crafted unit is never shiny (gacha.json `altar.never_shiny`).
  ProgUnit craft(String unitId) => ProgUnit(unitId: unitId);
}

// Evolution (GDD §5.5, economy §6.1): which step a unit can take next, what
// it costs and why it is blocked. Every number comes from evolutions.json
// and combat.json (tier level caps).
import 'package:meta/meta.dart';
import 'package:pl_content/pl_content.dart';

/// Inventory keys for the materials an evolution spends (items.json ids;
/// Sigils are per myth, Crests per line, Event Relics per event).
abstract final class EvoItem {
  static const gold = 'gold';
  static const dust = 'dust';
  static const core = 'core';
  static String sigil(String myth) => 'sigil.$myth';
  static String crest(String line) => 'crest.$line';
  static String eventRelic(String event) => 'event_relic.$event';
}

/// Why an evolution can't happen right now, in checklist order.
enum EvolveBlock {
  /// The unit has no next form (Gods, Primordials, Heroes at launch, or
  /// the end of its line).
  noLine,

  /// The Evolution system is still locked (unlocks.json `evolution`).
  locked,

  /// The step lies outside the build's scope (E1 M5: T1 → T2 only).
  outOfScope,

  /// Below the tier's level cap (`requires.at_level_cap`).
  belowLevelCap,

  /// Fewer Ascension stars than `requires.min_ascension`.
  belowAscension,

  /// Not enough of at least one material or Gold.
  materials,
}

/// The result of checking one unit against its next evolution step.
@immutable
class EvolveCheck {
  const EvolveCheck({
    required this.step,
    required this.blocks,
    required this.cost,
    required this.missing,
    required this.levelCap,
  });

  /// The next step, or null when the unit has no line.
  final Evolution? step;
  final List<EvolveBlock> blocks;

  /// Item key → amount, in the order the checklist shows them.
  final Map<String, int> cost;

  /// Item key → amount still needed (only items short).
  final Map<String, int> missing;

  /// The current tier's level cap.
  final int levelCap;

  bool get ok => blocks.isEmpty;
}

class EvolutionRules {
  EvolutionRules(this.content);

  final Content content;

  /// The step that starts from [unitId], if any.
  Evolution? stepFrom(String unitId) {
    for (final e in content.evolutions.evolutions) {
      if (e.from == unitId) return e;
    }
    return null;
  }

  int levelCapOf(String unitId) =>
      content.constants.tiers[content.unitById[unitId]!.tier]!.levelCap;

  /// What [step] costs: Sigils, Crests, Eternal Dust, Divine Cores, Event
  /// Relics, then Gold. Absent or zero amounts are not part of the cost.
  Map<String, int> costOf(Evolution step) {
    final c = step.cost;
    final out = <String, int>{};
    void add(String key, int? n) {
      if (n != null && n > 0) out[key] = n;
    }

    if (c.sigilMyth != null) add(EvoItem.sigil(c.sigilMyth!), c.sigils);
    if (c.crestLine != null) add(EvoItem.crest(c.crestLine!), c.crests);
    add(EvoItem.dust, c.dust);
    add(EvoItem.core, c.cores);
    if (c.event != null) add(EvoItem.eventRelic(c.event!), c.eventRelics);
    add(EvoItem.gold, c.gold);
    return out;
  }

  /// Checks a unit (by id, level and Ascension stars) against its next step.
  ///
  /// [have] maps item keys ([EvoItem]) to owned amounts. [systemUnlocked]
  /// is the `evolution` unlock. [maxToTier] limits the steps a build
  /// offers (null = every step in the data).
  EvolveCheck check({
    required String unitId,
    required int level,
    required int ascension,
    required bool systemUnlocked,
    required Map<String, int> have,
    int? maxToTier,
  }) {
    final cap = levelCapOf(unitId);
    final step = stepFrom(unitId);
    if (step == null) {
      return EvolveCheck(
        step: null,
        blocks: const [EvolveBlock.noLine],
        cost: const {},
        missing: const {},
        levelCap: cap,
      );
    }
    final cost = costOf(step);
    final missing = <String, int>{
      for (final e in cost.entries)
        if ((have[e.key] ?? 0) < e.value) e.key: e.value - (have[e.key] ?? 0),
    };
    final blocks = <EvolveBlock>[
      if (!systemUnlocked) EvolveBlock.locked,
      if (maxToTier != null && step.toTier > maxToTier) EvolveBlock.outOfScope,
      if (step.requires.atLevelCap && level < cap) EvolveBlock.belowLevelCap,
      if (ascension < step.requires.minAscension) EvolveBlock.belowAscension,
      if (missing.isNotEmpty) EvolveBlock.materials,
    ];
    return EvolveCheck(
      step: step,
      blocks: blocks,
      cost: cost,
      missing: missing,
      levelCap: cap,
    );
  }

  /// Applies a passing check: returns the new wallet with the cost taken
  /// out. Throws if the check did not pass. The unit keeps its level,
  /// stars, shiny, gear, Blessing and skill levels (GDD §5.5 carry-over);
  /// the caller swaps its unit id to `check.step!.to`.
  Map<String, int> pay(EvolveCheck check, Map<String, int> have) {
    if (!check.ok) {
      throw StateError('evolution blocked: ${check.blocks}');
    }
    return {
      ...have,
      for (final e in check.cost.entries) e.key: (have[e.key] ?? 0) - e.value,
    };
  }
}

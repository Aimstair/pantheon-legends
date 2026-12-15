// Evolution rule (GDD §5.5, economy §6.1): next step, cost from
// evolutions.json, requirement checks and carry-over payment.
import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';
import 'package:test/test.dart';

import 'support.dart';

void main() {
  late Content c;
  late EvolutionRules r;
  late Evolution step;
  late int cap;
  late Map<String, int> enough;

  setUpAll(() async {
    c = await content();
    r = EvolutionRules(c);
    step = c.evolutions.evolutions.firstWhere((e) => e.from == 'hoplite');
    cap = c.constants.tiers[c.unitById['hoplite']!.tier]!.levelCap;
    enough = r.costOf(step);
  });

  EvolveCheck check({
    String unitId = 'hoplite',
    int? level,
    int? stars,
    bool unlocked = true,
    Map<String, int>? have,
    int? maxToTier,
  }) => r.check(
    unitId: unitId,
    level: level ?? cap,
    ascension: stars ?? step.requires.minAscension,
    systemUnlocked: unlocked,
    have: have ?? enough,
    maxToTier: maxToTier,
  );

  test('the Hoplite line steps T1 → T2 into the Spartan Champion', () {
    expect(r.stepFrom('hoplite')!.to, 'hoplite_champion');
    expect(c.unitById[step.to]!.tier, step.toTier);
    expect(c.unitById[step.to]!.evolvedFrom, 'hoplite');
  });

  test('cost is read from evolutions.json, keyed by myth and line', () {
    final cost = r.costOf(step);
    expect(cost[EvoItem.sigil(step.cost.sigilMyth!)], step.cost.sigils);
    expect(cost[EvoItem.crest(step.cost.crestLine!)], step.cost.crests);
    expect(cost[EvoItem.dust], step.cost.dust);
    expect(cost[EvoItem.gold], step.cost.gold);
    // Zero Divine Cores for a Mortal step: not part of the cost.
    expect(cost.containsKey(EvoItem.core), isFalse);
  });

  test('passes at the level cap, minimum stars and full materials', () {
    final k = check();
    expect(k.ok, isTrue);
    expect(k.blocks, isEmpty);
    expect(k.missing, isEmpty);
    expect(k.levelCap, cap);
  });

  test('Gods and Primordials have no line', () {
    for (final u in c.units.units.where((u) => u.tier >= 4 && !u.evolved)) {
      if (r.stepFrom(u.id) != null) continue; // Demigod lines end at T4
      expect(check(unitId: u.id, have: const {}).blocks, [
        EvolveBlock.noLine,
      ], reason: u.id);
    }
    expect(check(unitId: 'zeus').blocks, [EvolveBlock.noLine]);
  });

  test('locked until the evolution unlock', () {
    expect(check(unlocked: false).blocks, [EvolveBlock.locked]);
  });

  test('needs the tier level cap', () {
    expect(check(level: cap - 1).blocks, [EvolveBlock.belowLevelCap]);
  });

  test('needs the minimum Ascension stars', () {
    expect(check(stars: step.requires.minAscension - 1).blocks, [
      EvolveBlock.belowAscension,
    ]);
  });

  test('lists each short material with the amount still needed', () {
    final crest = EvoItem.crest(step.cost.crestLine!);
    final have = {...enough, crest: step.cost.crests! - 2, EvoItem.gold: 0};
    final k = check(have: have);
    expect(k.blocks, [EvolveBlock.materials]);
    expect(k.missing, {crest: 2, EvoItem.gold: step.cost.gold});
  });

  test('every block is reported at once, in checklist order', () {
    final k = check(unlocked: false, level: 1, stars: 0, have: const {});
    expect(k.blocks, [
      EvolveBlock.locked,
      EvolveBlock.belowLevelCap,
      EvolveBlock.belowAscension,
      EvolveBlock.materials,
    ]);
  });

  test('a scope limit blocks steps past the allowed tier', () {
    final second = r.stepFrom('hoplite_champion')!;
    final cap2 =
        c.constants.tiers[c.unitById['hoplite_champion']!.tier]!.levelCap;
    final k = r.check(
      unitId: 'hoplite_champion',
      level: cap2,
      ascension: second.requires.minAscension,
      systemUnlocked: true,
      have: r.costOf(second),
      maxToTier: step.toTier,
    );
    expect(k.blocks, [EvolveBlock.outOfScope]);
    expect(check(maxToTier: step.toTier).ok, isTrue);
  });

  test('pay takes exactly the cost and keeps other items', () {
    final have = {...enough, EvoItem.gold: step.cost.gold! + 7, 'ore': 3};
    final after = r.pay(check(have: have), have);
    expect(after[EvoItem.gold], 7);
    expect(after[EvoItem.crest(step.cost.crestLine!)], 0);
    expect(after['ore'], 3);
  });

  test('pay refuses a blocked check', () {
    expect(() => r.pay(check(level: 1), enough), throwsStateError);
  });
}

// Hook-slice rules: the scripted tutorial x10 (ftue §3.1) and Equip Best
// (GDD §9.9).
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';

import 'power.dart';
import 'squad.dart';
import 'summon.dart';

/// ftue §3.1: exactly one Demigod from the tutorial list, nine T1/T2 units
/// re-rolled until all four primary roles appear, no T4/T5, no shinies.
/// The caller adds 10 to God pity.
List<SummonResult> tutorialX10(
  Content content,
  double Function() random, {
  Set<String>? pantheons,
}) {
  final g = content.gacha;
  final roller = SummonRoller(content, random: random, pantheons: pantheons);
  final demigods = g.pools.tutorialDemigods;
  final demigod =
      demigods[(random() * demigods.length).floor().clamp(
        0,
        demigods.length - 1,
      )];
  final low = [...roller.poolFor(1), ...roller.poolFor(2)];
  final rates = g.tierRates;
  const roles = {'guardian', 'striker', 'mystic', 'support'};
  for (var attempt = 0; attempt < 10000; attempt++) {
    final picks = <String>[];
    for (var i = 0; i < 9; i++) {
      // Tier 1 or 2 in their relative proportion, then equal share.
      final t1 = rates[1]! / (rates[1]! + rates[2]!);
      final tier = random() < t1 ? 1 : 2;
      final pool = roller.poolFor(tier);
      picks.add(
        pool[(random() * pool.length).floor().clamp(0, pool.length - 1)],
      );
    }
    final all = [...picks, demigod];
    final have = all.map((id) => content.unitById[id]!.roles.first).toSet();
    if (!roles.every(have.contains)) continue;
    // The Demigod takes a random place among the ten.
    final at = (random() * 10).floor().clamp(0, 9);
    final ids = [...picks]..insert(at, demigod);
    return [
      for (final id in ids)
        SummonResult(
          unitId: id,
          tier: content.unitById[id]!.tier,
          shiny: false,
          byPity: false,
          essence: g.essence[content.unitById[id]!.tier] ?? 0,
        ),
    ];
  }
  throw StateError(
    'tutorial x10: no roll covers all roles (pool ${low.length})',
  );
}

/// Equip Best for the squad (GDD §9.9): the four highest-Power units, by
/// stats only. Placement: Guardians fill the front row first, then by Power
/// (see handoff-check §3 Q11).
Map<Slot, UnitBuild> equipBest(Content content, List<UnitBuild> owned) {
  final b = SquadBuilder(content);
  final p = PowerCalc(content);
  // One copy per unit id: the strongest.
  final best = <String, (UnitBuild, double)>{};
  for (final u in owned) {
    final power = p.unit(b.snapshot(u, inSquad: false));
    final cur = best[u.unitId];
    if (cur == null || power > cur.$2) best[u.unitId] = (u, power);
  }
  final ranked = best.values.toList()..sort((a, b) => b.$2.compareTo(a.$2));
  final top = ranked.take(4).toList();
  bool guardian((UnitBuild, double) x) =>
      content.unitById[x.$1.unitId]!.roles.first == 'guardian';
  final front = [...top.where(guardian), ...top.where((x) => !guardian(x))];
  const order = [Slot.fl, Slot.fr, Slot.bl, Slot.br];
  return {for (var i = 0; i < front.length; i++) order[i]: front[i].$1};
}

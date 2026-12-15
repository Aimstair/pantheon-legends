/// The fixed run set for the cross-platform determinism check (C7 §3:
/// "1,000 seeds on VM and web (dart2js) identical"). No dart:io here, so the
/// browser test and the VM hybrid both import it.
library;

import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';

const seedCount = 1000;

UnitSnapshot _u(String id, int hp, int atk, int def, double crit) =>
    UnitSnapshot(
      unitId: id,
      hp: hp,
      atk: atk,
      def: def,
      spd: 100,
      crit: crit,
      critDmg: 1.5,
      energyGain: 1.0,
      dodge: 0,
    );

/// A mixed squad (Striker, Guardian, Caster, Healer) so crits, dodges,
/// statuses and ultimates all draw on the RNG.
SquadSnapshot referenceSquad() => SquadSnapshot(
  units: {
    Slot.fl: _u('heracles', 6000, 300, 120, 0.2),
    Slot.fr: _u('athena', 9000, 250, 300, 0.05),
    Slot.bl: _u('zeus', 4000, 400, 80, 0.15),
    Slot.br: _u('priestess', 4000, 200, 60, 0.05),
  },
);

/// One line per seed: outcome, waves, ticks, kills and per-unit damage.
String describe(RunResult r) {
  final dmg = r.damageByUnit.entries.toList()
    ..sort((a, b) => a.key.toString().compareTo(b.key.toString()));
  final kills = r.kills.entries.toList()
    ..sort((a, b) => a.key.compareTo(b.key));
  return '${r.outcome.name}|${r.wavesCleared}|${r.ticks}|'
      '${kills.map((e) => '${e.key}=${e.value}').join(',')}|'
      '${dmg.map((e) => '${e.key}=${e.value}').join(',')}';
}

/// Runs every seed on Story 1-1 and returns one description per seed.
List<String> runAllSeeds(Content c) {
  final stage = StageSpec.story(c, 1, 1);
  final squad = referenceSquad();
  return [
    for (var seed = 1; seed <= seedCount; seed++)
      describe(
        BattleSim(
          content: c,
          squad: squad,
          stage: stage,
          seed: U64(seed * 7919, seed),
        ).runToEnd(),
      ),
  ];
}

import 'dart:io';

import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';
import 'package:pl_sim/pl_sim.dart';

Future<void> main(List<String> args) async {
  final content = await Content.load(
    (f) => File('../../planning/data/$f').readAsString(),
  );
  final b = SquadBuilder(content);
  final ids = content.units.units.map((u) => u.id).toList();
  final cap = {
    for (final t in content.constants.tiers.entries) t.key: t.value.levelCap,
  };
  var n = 0;
  for (var i = 0; i < ids.length; i += 4) {
    final pick = [for (var k = 0; k < 4; k++) ids[(i + k) % ids.length]];
    final blessings = [
      'voice_gods',
      'oracles_sight',
      'battle_priest',
      'chosen_fates',
    ];
    final squad = b.build(
      {
        for (var k = 0; k < 4; k++)
          Slot.values[k]: UnitBuild(
            pick[k],
            level: cap[content.unitById[pick[k]]!.tier]!,
            ascension: 5,
            blessingId: blessings[k],
          ),
      },
      helper: const UnitBuild('valkyrie', level: 60),
      pet: const PetSnapshot(petId: 'cerberus', level: 30),
    );
    for (final (ch, act) in [
      (1, 5),
      (1, 10),
      (2, 5),
      (2, 10),
      (3, 5),
      (3, 10),
      (4, 5),
      (4, 10),
    ]) {
      final sim = BattleSim(
        content: content,
        squad: squad,
        stage: StageSpec.story(content, ch, act),
        seed: U64(0, i + act),
      );
      var manual = 0;
      while (sim.result == null && sim.tick < 20 * 60 * 30) {
        if (sim.state == SimState.wiped) {
          sim.revive();
          if (sim.result == null && sim.state == SimState.wiped) break;
        }
        sim.advance(const Duration(milliseconds: 50));
        if (sim.tick % 37 == 0) {
          sim.tapUltimate(Slot.values[manual++ % 4]);
        }
        if (sim.state == SimState.wiped && sim.tick > 20 * 60 * 25) {
          sim.endRun();
        }
      }
      n++;
      stdout.writeln(
        '${pick.join(",")} ch$ch-$act: ${sim.result?.outcome.name ?? sim.state.name} waves ${sim.result?.wavesCleared ?? sim.waveIndex} t=${sim.tick ~/ 20}s',
      );
    }
  }
  print('ran $n battles');
}

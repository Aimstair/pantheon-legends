import 'dart:io';

import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';
import 'package:pl_sim/pl_sim.dart';

Future<void> main(List<String> args) async {
  final dir = '../../planning/data';
  final content = await Content.load((f) => File('$dir/$f').readAsString());
  final b = SquadBuilder(content);
  final lvl = args.isNotEmpty ? int.parse(args[0]) : 1;
  final act = args.length > 1 ? int.parse(args[1]) : 1;
  final squad = b.build({
    Slot.fl: UnitBuild('hoplite', level: lvl),
    Slot.fr: UnitBuild('shieldmaiden', level: lvl),
    Slot.bl: UnitBuild('medjay', level: lvl),
    Slot.br: UnitBuild('priestess', level: lvl),
  });
  for (var seed = 1; seed <= 5; seed++) {
    final sim = BattleSim(
      content: content,
      squad: squad,
      stage: StageSpec.story(content, 1, act),
      seed: U64(0, seed),
    );
    final sw = Stopwatch()..start();
    final r = sim.runToEnd();
    print(
      'seed $seed: $r  ${(r.ticks / 20).toStringAsFixed(1)}s sim, ${sw.elapsedMilliseconds}ms',
    );
  }
}

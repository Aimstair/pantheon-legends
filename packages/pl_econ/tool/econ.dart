// Prints XP and squad level at each chapter start for the reference players.
// Run from packages/pl_econ: dart run tool/econ.dart
import 'dart:io';

import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';

Future<void> main() async {
  final c = await Content.load(
    (f) => File('../../planning/data/$f').readAsString(),
  );
  final sim = EconomySim(c);
  for (final p in [
    ReferencePlayer.casual,
    ReferencePlayer.engaged,
    ReferencePlayer.heavy,
  ]) {
    final days = sim.run(p, 45);
    final line = StringBuffer('${p.name}:');
    for (var ch = 0; ch < p.chapterClearDays.length; ch++) {
      final d = p.chapterClearDays[ch];
      if (d > days.length) break;
      final xp = days[d - 1].xpTotal;
      line.write(
        '  end ch${ch + 1} (day $d) ${(xp / 1e6).toStringAsFixed(2)}M XP '
        'lvl ${sim.levelForXp(xp / 4)}',
      );
    }
    print(line);
  }
}

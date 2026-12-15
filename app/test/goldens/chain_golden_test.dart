// Golden check for the Pantheon Chain counter against mockup 09 (C7 §7).
// Method and tolerances: golden_kit.dart. The counter renders over black,
// the mockup draws it over the sky, so the lines are compared with the art
// tolerance; their place is held to the usual 2 px.
@Tags(['golden'])
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/battle/battle_game.dart';
import 'package:pantheon_legends/battle/battle_runner.dart';
import 'package:pantheon_legends/core/boot.dart';
import 'package:pantheon_legends/ui/kit.dart';
import 'package:pantheon_legends/ui/ult_overlay.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';
import 'package:pl_sim/pl_sim.dart';

import 'golden_kit.dart';

void main() {
  late Content c;
  late Strings t;

  setUpAll(() async {
    c = await Content.load((f) => File('assets/data/$f').readAsString());
    t = await Strings.load();
    await loadGoldenFonts();
  });

  testWidgets('Chain counter matches mockup 09', (tester) async {
    final squad = SquadBuilder(c)
        .build({Slot.fl: const UnitBuild('zeus', level: 32)});
    final runner = BattleRunner(
      content: c,
      squad: squad,
      stage: StageSpec.story(c, 1, 3),
      seed: U64(3, 93),
    )..chain = 2;
    final game = BattleGame(background: 'assets/backgrounds/bg_othrys_a.png');
    await checkGolden(
      tester,
      bareApp(
        UiStage(
          builder: (context, w) => UltOverlay(
            runner: runner,
            game: game,
            t: t,
            width: w,
            uiScale: 1,
          ),
        ),
      ),
      '09-ultimate-cutin.png',
      'chain_09',
      const [
        Region('chain count line', 1400, 236, 150, 34, 96),
        Region('chain prompt line', 1400, 270, 240, 26, 96),
      ],
    );
  });
}

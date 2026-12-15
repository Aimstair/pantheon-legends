// Golden check for the God ultimate's Living Frieze against the approved
// mockup 09 (C7 §7; M5 check). Method and tolerances: golden_kit.dart.
//
// The overlay renders over black (the mockup draws it over a running
// battle), so only regions inside the frieze art are compared. The bust at
// the frieze's left end is left out: the mockup scales the 128 px sprite to
// 112, the build keeps it at 1:1 (rule 8). The chain counter is left out:
// the mockup sets it on two lines ("CHAIN x2" / "+20% · tap another!"),
// ui-spec §4 and strings.md give one line, home.chain "Chain x{n} · +{pct}%".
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

  testWidgets('Ultimate frieze matches mockup 09', (tester) async {
    final squad = SquadBuilder(c).build({
      Slot.fl: const UnitBuild('zeus', level: 32),
      Slot.fr: const UnitBuild('hoplite', level: 30),
      Slot.bl: const UnitBuild('heracles', level: 30),
      Slot.br: const UnitBuild('odysseus', level: 28),
    });
    final runner = BattleRunner(
      content: c,
      squad: squad,
      stage: StageSpec.story(c, 1, 3),
      seed: U64(3, 93),
    );
    final zeus = c.unitById['zeus']!;
    // A stable frame mid-show: slid in and fully coloured.
    runner.shows.add(
      UltShow(
        casterId: 'none',
        unitId: 'zeus',
        tier: zeus.tier,
        pantheon: 'greek',
        skillNameKey: 'skill.${zeus.skills.ultimate.id}.name',
        manual: true,
        chainLink: 1,
      )..ageMs = ShowTiming.showMs / 2,
    );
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
      'ult_09',
      const [
        Region('greek key band', 760, 256, 520, 48),
        Region('frieze right scroll', 1290, 256, 64, 150),
        Region('frieze bottom edge', 760, 396, 520, 20),
        Region('ultimate name', 840, 314, 340, 52),
        // The caption is left out: Aegis Storm's data target is a chain
        // ("each enemy in the chain"), the mockup says "all enemies".
      ],
    );
  });
}

// Golden check for the Squad screen against the approved mockup 05 (C7 §7;
// M5 check). Method and tolerances: golden_kit.dart.
@Tags(['golden'])
library;

import 'dart:io';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/app.dart';
import 'package:pantheon_legends/core/boot.dart';
import 'package:pantheon_legends/save/player_save.dart';
import 'package:pantheon_legends/state/game.dart';
import 'package:pantheon_legends/ui/squad_screen.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';

import 'golden_kit.dart';

void main() {
  late Content content;
  late Strings t;

  setUpAll(() async {
    content = await Content.load((f) => File('assets/data/$f').readAsString());
    t = await Strings.load();
    await loadGoldenFonts();
  });

  testWidgets('Squad matches mockup 05', (tester) async {
    final g = GameModel(
      content: content,
      store: MemorySaveStore(),
      save: PlayerSave()..tutorial = TutorialStep.done,
      random: math.Random(3),
    );
    // The mockup's roster: squad Zeus 32, Heracles 30, Odysseus 28 and the
    // Hoplite (35 in the mockup; the Mortal cap is 30), then the bench.
    const roster = [
      ('zeus', 32, 2, Slot.bl),
      ('heracles', 30, 1, Slot.br),
      ('odysseus', 28, 1, Slot.fl),
      ('hoplite', 30, 3, Slot.fr),
      ('athena', 41, 1, null),
      ('valkyrie', 22, 1, null),
      ('sigurd', 19, 1, null),
      ('enkidu', 17, 2, null),
      ('shieldmaiden', 40, 4, null),
      ('medjay', 33, 2, null),
      ('priestess', 12, 1, null),
      ('kronos', 1, 1, null),
      ('sphinx', 9, 1, null),
      ('setne', 14, 1, null),
    ];
    for (final (i, (id, lv, stars, slot)) in roster.indexed) {
      g.s.roster.add(
        OwnedUnit(iid: i + 1, unitId: id, level: lv, stars: stars),
      );
      if (slot != null) g.s.squad[slot] = i + 1;
    }
    g.s.nextIid = roster.length + 1;
    await checkGolden(
      tester,
      ProviderScope(
        overrides: [
          gameProvider.overrideWithValue(g),
          stringsProvider.overrideWithValue(t),
        ],
        child: const PantheonLegendsApp(home: SquadScreen()),
      ),
      '05-squad.png',
      'squad_05',
      const [
        // Frieze panel corners (the battlefield behind is the mockup's
        // 1.2× background; the build draws it at 2×, rule 8).
        Region('frieze top left', 16, 152, 40, 24),
        Region('frieze bottom left', 16, 856, 40, 40),
        Region('frieze bottom right', 1864, 856, 40, 40),
        Region('ledge', 1560, 384, 300, 52),
        Region('slot label back l', 292, 394, 320, 32),
        Region('slot label back r', 592, 394, 320, 32),
        Region('slot label front l', 892, 394, 320, 32),
        Region('equip best', 1576, 192, 280, 88),
        // Roster panel and controls.
        Region('roster top left', 16, 468, 60, 60),
        Region('roster bottom left', 16, 1004, 60, 60),
        Region('roster top right', 1156, 468, 60, 60),
        Region('search plaque', 56, 508, 260, 56),
        Region('filter role frame', 332, 508, 24, 56),
        Region('filter sort frame', 1052, 508, 24, 56),
        // Zeus is the selected card: it lifts 2 units since owner Q64
        // (round 2, 2026-12-15), so its check is no longer compared.
        Region('card zeus name', 44, 744, 152, 28),
        Region('card heracles name', 208, 744, 152, 28),
        Region('card odysseus name', 372, 744, 152, 28),
        Region('card athena name', 700, 744, 152, 28),
        Region('scrollbar', 1180, 576, 16, 120),
        // Detail scroll.
        Region('scroll roller', 1216, 456, 704, 28),
        Region('scroll bottom left', 1232, 1000, 60, 60),
        Region('scroll bottom right', 1844, 1000, 60, 60),
        Region('detail name', 1504, 516, 140, 48),
        Region('detail tier line', 1504, 566, 300, 28),
        // Level only: the cap comes from the data (God 80, mockup 40).
        Region('detail level', 1504, 604, 110, 40),
        Region('detail stars', 1504, 648, 112, 24),
        // Stat values come from the sim (mockup HP 12.5K, ATK 2.3K, PWR
        // 18.4K); the ATK line also reads "Power" (common.power) not PWR.
        Region('detail hp label', 1504, 686, 40, 32),
        Region('divider', 1268, 772, 600, 8),
        // Swap in is left out: it is disabled on a squad member here, the
        // mockup shows it lit for Zeus (in the squad).
        Region('upgrade', 1572, 912, 280, 88),
      ],
    );
  });
}

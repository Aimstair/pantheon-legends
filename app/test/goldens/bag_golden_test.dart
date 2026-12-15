// Golden check for the Bag's Inventory tab against the approved mockup 26
// (C7 §7; M5 check). Method and tolerances: golden_kit.dart.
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
import 'package:pantheon_legends/ui/bag_screen.dart';
import 'package:pl_content/pl_content.dart';

import 'golden_kit.dart';

void main() {
  late Content content;
  late Strings t;

  setUpAll(() async {
    content = await Content.load((f) => File('assets/data/$f').readAsString());
    t = await Strings.load();
    await loadGoldenFonts();
  });

  testWidgets('Bag inventory matches mockup 26', (tester) async {
    // The mockup's counts for the items the build tracks: Eternal Dust 20,
    // Ore 4.0K, Greek Sigils 124, XP Scrolls 312. Its crests, Fate Threads
    // and Ambrosia are not in this save, so only the first tile (Eternal
    // Dust, rarest with a count in both) is compared in the grid.
    final g = GameModel(
      content: content,
      store: MemorySaveStore(),
      save: PlayerSave()
        ..tutorial = TutorialStep.done
        ..ore = 4000
        ..xpScrolls = 312,
      random: math.Random(3),
    );
    g.s.items['dust'] = 20;
    g.s.items['sigil.greek'] = 124;
    await checkGolden(
      tester,
      ProviderScope(
        overrides: [
          gameProvider.overrideWithValue(g),
          stringsProvider.overrideWithValue(t),
        ],
        child: const PantheonLegendsApp(home: BagScreen()),
      ),
      '26-inventory.png',
      'bag_26',
      const [
        Region('inventory frame top left', 32, 224, 80, 60),
        Region('inventory frame top right', 1072, 224, 80, 60),
        Region('inventory frame bottom left', 32, 1004, 80, 60),
        Region('inventory frame bottom right', 1072, 1004, 80, 60),
        Region('search field', 80, 288, 488, 56),
        // The mockup's sort label ends in "▾" (not in strings.md); caps.
        Region('sort left cap', 584, 288, 24, 56),
        Region('sort right cap', 800, 288, 24, 56),
        Region('hide empty switch', 852, 292, 88, 48),
        Region('hide empty label', 944, 288, 160, 56),
        Region('chip all', 76, 360, 174, 60),
        Region('chip upgrade', 246, 360, 174, 60),
        Region('chip evolution', 416, 360, 174, 60),
        Region('chip sigils', 586, 360, 174, 60),
        Region('chip tickets', 756, 360, 174, 60),
        Region('chip event', 926, 360, 174, 60),
        // The item tiles are the roster card size since owner Q61 (round 2,
        // 2026-12-15), not the mockup's larger tiles: r2_portrait_tiles_test
        // checks them.
        Region('source panel top left', 1168, 224, 60, 60),
        Region('source panel top right', 1828, 224, 60, 60),
        Region('source panel bottom left', 1168, 1004, 60, 60),
        Region('source panel bottom right', 1828, 1004, 60, 60),
      ],
    );
  });
}

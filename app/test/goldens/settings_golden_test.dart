// Golden check for Settings, Display section, against the approved mockup
// 21 (C7 §7). Method and tolerances: golden_kit.dart.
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
import 'package:pantheon_legends/ui/settings_screen.dart';
import 'package:pl_content/pl_content.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'golden_kit.dart';

void main() {
  late Content content;
  late Strings t;

  setUpAll(() async {
    content = await Content.load((f) => File('assets/data/$f').readAsString());
    t = await Strings.load();
    await loadGoldenFonts();
  });

  testWidgets('Settings Display matches mockup 21', (tester) async {
    // The mockup's sample state: Large text on, the rest at their
    // defaults. Its seventh row (Clip-mode guide, on) waits for clip mode;
    // the build's seventh row is Show tips (on), so that toggle matches.
    SharedPreferences.setMockInitialValues({DisplaySettings.kLargeText: true});
    DisplaySettings.reset();
    final g = GameModel(
      content: content,
      store: MemorySaveStore(),
      save: PlayerSave()..tutorial = TutorialStep.done,
      random: math.Random(3),
    );
    await checkGolden(
      tester,
      ProviderScope(
        overrides: [
          gameProvider.overrideWithValue(g),
          stringsProvider.overrideWithValue(t),
        ],
        child: const PantheonLegendsApp(
          home: SettingsScreen(initialSection: SettingsSection.display),
        ),
      ),
      '21-settings.png',
      'settings_21',
      const [
        Region('nav sound', 60, 180, 384, 84),
        Region('nav display (selected)', 60, 280, 384, 84),
        Region('nav notifications', 60, 380, 384, 84),
        Region('nav privacy', 60, 580, 384, 84),
        Region('nav delete account', 60, 880, 384, 84),
        Region('section title', 520, 176, 200, 40),
        Region('row 1 large text', 540, 252, 400, 72),
        Region('row 1 toggle on', 1736, 260, 96, 52),
        Region('row 2 toggle off', 1736, 356, 96, 52),
        Region('row 3 damage segments', 1196, 448, 636, 60),
        Region('row 4 cut-in segments', 1196, 544, 636, 60),
        Region('row 5 left-handed', 540, 636, 400, 72),
        Region('row 6 battery saver', 540, 732, 400, 72),
        Region('row 7 toggle on', 1736, 836, 96, 52),
      ],
    );
  });
}

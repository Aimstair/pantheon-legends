// Golden checks for the launch screens against the approved mockups (C7 §7;
// M5 check): 27 boot, 28 between-area loading, 29 title and 20 age.
// Method and tolerances: golden_kit.dart. Mockups 27 and 28 are 960 × 540
// stills; golden_kit doubles them to the 1920 × 1080 grid.
@Tags(['golden'])
library;

import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/app.dart';
import 'package:pantheon_legends/core/boot.dart';
import 'package:pantheon_legends/save/player_save.dart';
import 'package:pantheon_legends/state/game.dart';
import 'package:pantheon_legends/ui/age_screen.dart';
import 'package:pantheon_legends/ui/boot_screen.dart';
import 'package:pantheon_legends/ui/title_screen.dart';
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

  Widget app(Widget home, {TutorialStep step = TutorialStep.done}) {
    final g = GameModel(
      content: content,
      store: MemorySaveStore(),
      save: PlayerSave()..tutorial = step,
      random: math.Random(3),
    );
    return ProviderScope(
      overrides: [
        gameProvider.overrideWithValue(g),
        stringsProvider.overrideWithValue(t),
      ],
      child: PantheonLegendsApp(home: home),
    );
  }

  testWidgets('Boot matches mockup 27', (tester) async {
    final phase = ValueNotifier<BootPhase>((
      label: t('boot.loading'),
      limit: 0.9,
    ));
    // Only the logo is compared: the background pans (ui-spec §6.1), so its
    // crop differs from the still. The loading bar is
    // left out: ui-spec §6.1 puts it at 376 × 34 centred at y 392 (the
    // build follows the text), while still 27 draws it 368 × 26 centred at
    // y 409 with the label and tip spaced to match (doc conflict, reported).
    // The tip line (boot.tip + tip.N) sits under the bar at y 446 like
    // the Title screen's; its spacing follows the spec bar, so it is not
    // compared either.
    await checkGolden(
      tester,
      bareApp(BootScreen(phase: phase, strings: t, tip: 1)),
      '27-boot.png',
      'boot_27',
      const [
        Region('logo pantheon', 580, 196, 760, 120, artDiff),
        Region('logo legends', 700, 330, 520, 100, artDiff),
      ],
    );
  });

  testWidgets('Area loading matches mockup 28', (tester) async {
    await checkGolden(
      tester,
      bareApp(AreaLoading(label: t('boot.loading'))),
      '28-area-loading.png',
      'loading_28',
      const [
        // The label is left out: the mockup reads "Loading…" in mixed
        // case, the build in capitals (boot_test.dart expects capitals).
        Region('monogram', 1764, 932, 112, 112),
        Region('navy field', 200, 200, 800, 400),
      ],
    );
  });

  testWidgets('Title matches mockup 29', (tester) async {
    // Three settle rounds of 400 ms put the 1.2 s pulse back at full
    // opacity, the mockup's frame. The tip is pinned to tip.1, the mockup's.
    await checkGolden(
      tester,
      app(const TitleScreen(version: '1.0.0', tip: 1)),
      '29-title.png',
      'title_29',
      const [
        Region('logo pantheon', 580, 196, 760, 120, artDiff),
        Region('logo legends', 700, 330, 520, 100, artDiff),
        Region('tap to start', 780, 760, 360, 64),
        Region('tip', 640, 892, 640, 40),
        // Button frames only: the mockup's icons (scroll, social, repeat)
        // are not in the app's icon set, and Notices has no unread dot.
        Region('notices frame left', 32, 928, 16, 96),
        Region('account frame', 160, 928, 96, 16),
        Region('account frame bottom', 160, 1006, 96, 16),
        Region('repair frame', 288, 928, 96, 16),
        Region('notices label', 16, 1028, 128, 32),
        Region('account label', 144, 1028, 128, 32),
        Region('repair label', 272, 1028, 128, 32),
        // The version line is left out: the mockup's player ID is sample
        // data and this build has no player ID before sign-in (M6).
      ],
    );
  });

  testWidgets('Age matches mockup 20', (tester) async {
    // The wheel lists years from today; pinned to 2026, the mockup's year
    // (2008-2011 around the blank row).
    await checkGolden(
      tester,
      app(AgeScreen(now: DateTime(2026, 6)), step: TutorialStep.age),
      '20-age.png',
      'age_20',
      const [
        Region('title', 660, 248, 760, 60),
        Region('body', 552, 316, 816, 56),
        Region('panel top left', 520, 220, 120, 60),
        Region('panel top right', 1280, 220, 120, 60),
        Region('panel bottom left', 520, 872, 120, 60),
        Region('panel bottom right', 1280, 872, 120, 60),
        // The year rows are left out: the mockup's blank row sits between
        // 2009 and 2010, the build's between this year - 51 and - 50; the
        // docs give no position (question reported).
        Region('wheel frame left', 756, 400, 24, 340),
        Region('wheel frame right', 1140, 400, 24, 340),
        Region('wheel select band', 760, 532, 400, 72),
        Region('continue button', 760, 752, 400, 96),
        Region('continue hint', 700, 856, 520, 28),
      ],
    );
  });
}

// Golden renders for the preview-data screens against their mockups (C7
// §7): Social 18, Bag › Pets 25, login rewards 13, update required 30 and
// update available 31. Method and tolerances: golden_kit.dart. Regions are
// frames and fixed labels; sample data (names, counts) and the mockups'
// page background (`bg_page.png`, Q45) are left out.
@Tags(['golden'])
library;

import 'dart:async';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/app.dart';
import 'package:pantheon_legends/core/boot.dart';
import 'package:pantheon_legends/save/player_save.dart';
import 'package:pantheon_legends/state/game.dart';
import 'package:pantheon_legends/ui/bag_screen.dart';
import 'package:pantheon_legends/ui/login_screen.dart';
import 'package:pantheon_legends/ui/social_screen.dart';
import 'package:pantheon_legends/ui/title_screen.dart';
import 'package:pantheon_legends/ui/update_modals.dart';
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

  Widget app(Widget home) {
    final g = GameModel(
      content: content,
      store: MemorySaveStore(),
      save: PlayerSave()..tutorial = TutorialStep.done,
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

  testWidgets('Social matches mockup 18', (tester) async {
    await checkGolden(
      tester,
      app(const SocialScreen()),
      '18-social.png',
      'social_18',
      const [
        Region('tab friends', 32, 144, 304, 60),
        Region('tab requests frame', 344, 150, 40, 54),
        Region('left panel top left', 32, 224, 60, 60),
        Region('left panel bottom left', 32, 996, 60, 60),
        Region('code box frame', 64, 296, 24, 80),
        Region('copy button', 132, 392, 232, 80),
        Region('invite button', 308, 392, 232, 80),
        Region('divider', 64, 568, 476, 8),
        Region('stat friends label', 64, 600, 200, 56),
        Region('stat fp label', 64, 668, 260, 56),
        // 'shop button': the Q70 standard button size (owner
        // 2026-12-15), not the mockup's, so it is not compared.
        Region('list panel top left', 588, 224, 60, 60),
        Region('list panel bottom right', 1820, 996, 60, 60),
        Region('row 1 frame left', 620, 300, 24, 132),
        Region('row 1 avatar', 640, 316, 100, 100, artDiff),
        Region('row 1 dm', 1600, 326, 112, 80),
        Region('row 1 remove', 1724, 326, 112, 80),
        Region('row 2 support box', 1320, 474, 260, 80, artDiff),
      ],
    );
  });

  testWidgets('Bag › Pets matches mockup 25', (tester) async {
    await checkGolden(
      tester,
      app(const BagScreen(tab: BagTab.pets)),
      '25-pets.png',
      'pets_25',
      const [
        Region('tab pets', 32, 144, 280, 60),
        Region('tab codex', 608, 144, 280, 60),
        Region('grid frame top left', 32, 224, 60, 60),
        Region('grid frame bottom left', 32, 1004, 60, 60),
        Region('search field', 80, 288, 488, 56),
        Region('chip all', 80, 364, 164, 52),
        Region('chip flame', 250, 364, 164, 52),
        Region('chip abyss', 930, 364, 164, 52),
        // Pet tiles are the roster card size since owner Q61 (round 2,
        // 2026-12-15): r2_portrait_tiles_test checks them.
        // 'egg odds button': the Q70 standard button size (owner
        // 2026-12-15), not the mockup's, so it is not compared.
        // 'sell button': the Q70 standard button size (owner
        // 2026-12-15), not the mockup's, so it is not compared.
        Region('detail panel top left', 1168, 224, 60, 60),
        Region('detail panel bottom right', 1828, 1004, 60, 60),
        Region('detail portrait', 1432, 256, 192, 192, artDiff),
        Region('detail name', 1380, 470, 300, 50),
        Region('skill row active frame', 1200, 572, 24, 104),
        Region('skill row passive frame', 1200, 688, 24, 104),
        // 'equip button': the Q70 standard button size (owner
        // 2026-12-15), not the mockup's, so it is not compared.
        // 'ascend button': the Q70 standard button size (owner
        // 2026-12-15), not the mockup's, so it is not compared.
        // 'lock button': the Q70 standard button size (owner
        // 2026-12-15), not the mockup's, so it is not compared.
      ],
    );
  });

  /// [open] shows a modal over [home]; the golden compares the modal.
  Future<void> modal(
    WidgetTester tester,
    Widget home,
    String mockup,
    String out,
    List<Region> regions,
    void Function(BuildContext ctx) open,
  ) => checkGolden(
    tester,
    app(home),
    mockup,
    out,
    regions,
    before: () async {
      open(tester.element(find.byType(Scaffold).first));
      await tester.pump(const Duration(milliseconds: 300));
    },
  );

  testWidgets('Login rewards match mockup 13', (tester) async {
    await modal(
      tester,
      const Scaffold(backgroundColor: Color(0xFF151A33)),
      '13-login.png',
      'login_13',
      const [
        Region('modal top left', 200, 280, 60, 60),
        Region('modal bottom right', 1660, 740, 60, 60),
        Region('title ribbon left', 580, 196, 60, 92),
        Region('day 1 card', 248, 332, 188, 120, artDiff),
        Region('day 3 card', 656, 332, 188, 120, artDiff),
        Region('day 4 card', 860, 332, 188, 120, artDiff),
        Region('day 7 card', 1472, 332, 188, 120, artDiff),
        Region('day 4 amount', 900, 500, 110, 40),
        Region('day 4 label', 880, 536, 150, 30),
        // 'claim button': the Q70 standard button size (owner
        // 2026-12-15), not the mockup's, so it is not compared.
      ],
      (ctx) =>
          unawaited(showLoginRewards(ctx, t: t, content: content, today: 3)),
    );
  });

  const updateRegions = [
    Region('card top left', 500, 310, 60, 60),
    Region('card bottom right', 1360, 690, 60, 60),
    Region('title ribbon', 620, 266, 680, 92),
  ];

  testWidgets('Update required matches mockup 30', (tester) async {
    await modal(
      tester,
      const TitleScreen(version: '1.0.0', tip: 1),
      '30-update-required.png',
      'update_30',
      [
        ...updateRegions,
        const Region('body', 560, 380, 800, 112),
        // 'update button': the Q70 standard button size (owner
        // 2026-12-15), not the mockup's, so it is not compared.
      ],
      (ctx) => unawaited(
        showUpdateRequired(
          ctx,
          t: t,
          current: '1.0.0',
          required: '1.1.0',
          onExit: () {},
        ),
      ),
    );
  });

  testWidgets('Update available matches mockup 31', (tester) async {
    await modal(
      tester,
      const TitleScreen(version: '1.0.0', tip: 1),
      '31-update-available.png',
      'update_31',
      [
        ...updateRegions,
        const Region('body', 560, 380, 800, 112),
        const Region('later button', 608, 596, 300, 96),
        // 'update button': the Q70 standard button size (owner
        // 2026-12-15), not the mockup's, so it is not compared.
      ],
      (ctx) => unawaited(
        showUpdateAvailable(ctx, t: t, current: '1.0.0', latest: '1.1.0'),
      ),
    );
  });
}

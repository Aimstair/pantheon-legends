// Golden checks for the store screens against the approved mockups (C7 §7):
// 35 Shop, 41 Shop Offerings, 08 Newcomer's Offer popup, 16 Pilgrimage
// Pass and 17 Event. They run on local preview data (the cloud, M6, isn't
// approved). Method and tolerances: golden_kit.dart.
//
// Regions with text the build can't show yet (strings missing from
// strings.md, handoff-check Q55) or that differ by design (tab names, the
// largest-two-units timer) are left out.
@Tags(['golden'])
library;

import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/app.dart';
import 'package:pantheon_legends/core/boot.dart';
import 'package:pantheon_legends/preview/shop_preview.dart';
import 'package:pantheon_legends/save/player_save.dart';
import 'package:pantheon_legends/state/game.dart';
import 'package:pantheon_legends/ui/event_screen.dart';
import 'package:pantheon_legends/ui/pass_screen.dart';
import 'package:pantheon_legends/ui/shop_offer_modal.dart';
import 'package:pantheon_legends/ui/shop_screen.dart';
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

  testWidgets('Shop matches mockup 35', (tester) async {
    await checkGolden(
      tester,
      app(const ShopScreen()),
      '35-shop.png',
      'shop_35',
      const [
        Region('tab offers', 32, 148, 220, 60),
        Region('tab offerings', 260, 148, 220, 60),
        Region('tab ichor', 944, 148, 220, 60),
        Region('featured frame top left', 32, 232, 60, 60),
        Region('featured frame top right', 1132, 232, 60, 60),
        Region('featured frame bottom left', 32, 972, 60, 60),
        Region('featured frame bottom right', 1132, 972, 60, 60),
        Region('newcomer ribbon', 232, 212, 760, 92),
        Region('reward tile xp', 568, 400, 128, 128),
        Region('reward tile gold', 768, 400, 128, 128),
        Region('reward tile ore', 968, 400, 128, 128),
        // The Buy button is the Q70 standard size (owner 2026-12-15), not
        // the mockup's 220 x 60, so it is not compared.
        Region('card 1 frame top left', 1224, 232, 60, 60),
        Region('card 1 frame bottom right', 1828, 420, 60, 60),
        Region('card 2 frame top left', 1224, 496, 60, 60),
        Region('card 3 frame bottom right', 1828, 948, 60, 60),
      ],
    );
  });

  testWidgets('Shop Offerings matches mockup 41', (tester) async {
    await checkGolden(
      tester,
      app(const ShopScreen(initialTab: ShopTab.offerings)),
      '41-shop-offerings.png',
      'shop_offerings_41',
      const [
        Region('tab offers', 32, 148, 220, 60),
        Region('tab offerings', 260, 148, 220, 60),
        Region('tab ichor', 944, 148, 220, 60),
        Region('pack 1 frame top left', 32, 232, 60, 60),
        Region('pack 2 frame top right', 1828, 232, 60, 60),
        Region('pack 3 frame bottom left', 32, 908, 60, 60),
        Region('pack 4 frame bottom right', 1828, 908, 60, 60),
        // 'pack 1 price': the Q70 standard button size (owner
        // 2026-12-15), not the mockup's, so it is not compared.
        // 'pack 2 price': the Q70 standard button size (owner
        // 2026-12-15), not the mockup's, so it is not compared.
        // 'pack 3 price': the Q70 standard button size (owner
        // 2026-12-15), not the mockup's, so it is not compared.
        // 'pack 4 price': the Q70 standard button size (owner
        // 2026-12-15), not the mockup's, so it is not compared.
        // The bonus ribbon is drawn flat (the mockup stretches the title
        // ribbon to 96 x 30, not a whole-number scale, rule 8).
        Region('pack 1 amount', 384, 300, 220, 60),
        // The footer note is centred exactly (rule 6); the mockup's sits
        // 1.5 px left, so it is not compared.
      ],
    );
  });

  testWidgets("Newcomer's Offer matches mockup 08", (tester) async {
    final p = ShopPreview(content);
    await checkGolden(
      tester,
      bareApp(NewcomerOfferCard(t: t, preview: p, offer: p.newcomer!)),
      '08-shop-offer.png',
      'shop_offer_08',
      const [
        Region('card top left', 340, 172, 60, 60),
        Region('card bottom left', 340, 952, 60, 60),
        Region('card bottom right', 1520, 952, 60, 60),
        Region('ribbon', 580, 144, 760, 92),
        Region('reward tile xp', 932, 356, 128, 128),
        Region('reward tile gold', 1140, 356, 128, 128),
        Region('reward tile ore', 1348, 356, 128, 128),
        // The Buy button is the Q70 standard size (owner 2026-12-15), not
        // the mockup's 220 x 60, so it is not compared.
        Region('later', 340, 928, 1240, 36),
      ],
    );
  });

  testWidgets('Pass matches mockup 16', (tester) async {
    await checkGolden(
      tester,
      app(const PassScreen()),
      '16-pass.png',
      'pass_16',
      const [
        Region('band left', 32, 144, 60, 120),
        Region('band right', 1828, 144, 60, 120),
        Region('season', 56, 160, 220, 40),
        Region('tier box', 500, 156, 140, 96),
        // 'quests button': the Q70 standard button size (owner
        // 2026-12-15), not the mockup's, so it is not compared.
        Region('free label', 32, 300, 176, 240),
        Region('paid label', 32, 556, 176, 240),
        Region('tier 10 free', 260, 372, 112, 112),
        Region('tier 11 free', 444, 372, 112, 112),
        Region('tier 12 claim', 600, 496, 168, 60),
        Region('tier 50 label', 1600, 300, 240, 44),
        Region('season unit', 1648, 360, 144, 144),
        Region('season unit shiny', 1648, 616, 144, 144),
        Region('perks band left', 32, 828, 60, 220),
        Region('unlock button', 1416, 880, 440, 120),
      ],
    );
  });

  testWidgets('Event matches mockup 17', (tester) async {
    await checkGolden(
      tester,
      app(const EventScreen()),
      '17-event.png',
      'event_17',
      const [
        Region('tab story', 32, 352, 244, 60),
        Region('tab milestones', 284, 352, 244, 60),
        Region('tab shop', 536, 352, 244, 60),
        Region('unit card top left', 32, 428, 60, 60),
        Region('unit card bottom right', 512, 1000, 60, 60),
        Region('perseus', 206, 460, 192, 192),
        Region('earnable', 156, 668, 292, 48),
        Region('perseus name', 32, 732, 540, 44),
        // 'view details button': the Q70 standard button size (owner
        // 2026-12-15), not the mockup's, so it is not compared.
        Region('track top left', 588, 428, 60, 60),
        Region('track bottom right', 1828, 1000, 60, 60),
        Region('milestones title', 620, 452, 200, 36),
        // 'play button': the Q70 standard button size (owner
        // 2026-12-15), not the mockup's, so it is not compared.
      ],
    );
  });
}

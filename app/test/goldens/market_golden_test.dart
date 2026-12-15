// Golden checks for the Marketplace screens against the approved mockups
// 36–40 (C7 §7). Method and tolerances: golden_kit.dart. The screens run on
// the local preview data (lib/preview/market_preview.dart), so regions are
// the frames, tabs, buttons and fixed labels; prices, counts and sample
// listings that differ from the mockups' sample state are left out.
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
import 'package:pantheon_legends/ui/market_listings_screen.dart';
import 'package:pantheon_legends/ui/market_screen.dart';
import 'package:pantheon_legends/ui/market_sell_screen.dart';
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
      save: PlayerSave()
        ..tutorial = TutorialStep.done
        ..offerings = 1200000
        ..gold = 86100,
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

  const header = [
    Region('back coin', 24, 20, 88, 88),
    Region('currency tablet left cap', 1336, 32, 40, 64),
    Region('currency tablet right cap', 1860, 32, 40, 64),
  ];

  testWidgets('Browse matches mockup 36', (tester) async {
    await checkGolden(
      tester,
      app(const MarketScreen()),
      '36-market-browse.png',
      'market_36',
      const [
        ...header,
        Region('title', 132, 40, 310, 52),
        Region('tab units', 32, 144, 240, 60),
        Region('tab gear', 280, 144, 240, 60),
        Region('tab materials', 528, 144, 240, 60),
        Region('tab cosmetics', 776, 144, 240, 60),
        Region('my listings', 1352, 144, 264, 60),
        Region('sell', 1624, 144, 264, 60),
        Region('panel top left', 32, 216, 60, 60),
        Region('panel top right', 1828, 216, 60, 60),
        Region('panel bottom left', 32, 996, 60, 60),
        Region('panel bottom right', 1828, 996, 60, 60),
        Region('search', 64, 248, 440, 56),
        Region('filter myth left cap', 524, 248, 24, 56),
        Region('filter role right cap', 1272, 248, 24, 56),
        Region('card 1 frame left', 64, 324, 24, 192),
      ],
    );
  });

  testWidgets('Item detail matches mockup 37', (tester) async {
    await checkGolden(
      tester,
      app(const MarketScreen()),
      '37-market-item.png',
      'market_37',
      const [
        Region('card top left', 200, 100, 60, 60),
        Region('card top right', 1660, 100, 60, 60),
        Region('card bottom left', 200, 920, 60, 60),
        Region('card bottom right', 1660, 920, 60, 60),
        Region('close', 1624, 124, 80, 72),
        Region('showcase', 248, 152, 560, 600, artDiff),
        // The mockup sets the digits in the number font; compare the prefix.
        Region('arrives as', 856, 152, 200, 40),
        Region('last 7 days', 856, 388, 300, 36),
        Region('price line frame left', 856, 432, 40, 192),
        Region('price label', 856, 676, 240, 96),
        Region('buy', 856, 792, 800, 92),
        Region('relist note', 240, 808, 560, 64),
      ],
      before: () async {
        await tester.tap(find.byKey(const ValueKey('market.card.l_zeus1100')));
        await tester.pump(const Duration(milliseconds: 300));
      },
    );
  });

  testWidgets('Sell matches mockup 38', (tester) async {
    await checkGolden(
      tester,
      app(const MarketSellScreen()),
      '38-market-sell.png',
      'market_38',
      const [
        ...header,
        Region('left panel top left', 32, 144, 60, 60),
        Region('left panel top right', 1012, 144, 60, 60),
        Region('left panel bottom left', 32, 996, 60, 60),
        Region('left panel bottom right', 1012, 996, 60, 60),
        Region('right panel top left', 1104, 144, 60, 60),
        Region('right panel top right', 1828, 144, 60, 60),
        Region('right panel bottom left', 1104, 996, 60, 60),
        Region('right panel bottom right', 1828, 996, 60, 60),
        Region('pick an item', 68, 172, 200, 40),
        Region('chip units', 72, 232, 232, 52),
        Region('chip gear', 308, 232, 232, 52),
        Region('chip materials', 544, 232, 232, 52),
        Region('chip cosmetics', 780, 232, 232, 52),
        // The selected tile lifts 2 units with a gold glow since owner Q64
        // (round 2, 2026-12-15): r2_portrait_tiles_test checks it.
        Region('selected tile label', 80, 464, 216, 64),
        Region('your price', 1140, 356, 180, 36),
        Region('price field left', 1144, 396, 40, 80),
        Region('fee row left', 1144, 580, 40, 60),
        Region('list button left', 1144, 836, 40, 92),
        Region('list button right', 1808, 836, 40, 92),
        Region('runs line', 1280, 788, 440, 32),
        Region('real money line', 1300, 960, 400, 40),
      ],
    );
  });

  testWidgets('Sell confirm matches mockup 39', (tester) async {
    await checkGolden(
      tester,
      app(const MarketSellScreen()),
      '39-market-sell-confirm.png',
      'market_39',
      const [
        Region('card top left', 400, 140, 60, 60),
        Region('card top right', 1460, 140, 60, 60),
        Region('card bottom left', 400, 880, 60, 60),
        Region('card bottom right', 1460, 880, 60, 60),
        Region('body', 440, 236, 1040, 32),
        Region('row level label', 460, 292, 240, 60),
        Region('row ascension label', 460, 360, 240, 60),
        Region('row skills label', 460, 496, 240, 60),
        Region('row blessing label', 460, 564, 240, 60),
        Region('gear line', 680, 644, 560, 36),
        // 'cancel': the Q70 standard button size (owner
        // 2026-12-15), not the mockup's, so it is not compared.
        // 'tap again': the Q70 standard button size (owner
        // 2026-12-15), not the mockup's, so it is not compared.
      ],
      before: () async {
        await tester.tap(find.byKey(const ValueKey('market.sell.list')));
        await tester.pump(const Duration(milliseconds: 300));
      },
    );
  });

  testWidgets('My listings matches mockup 40', (tester) async {
    await checkGolden(
      tester,
      app(const MarketListingsScreen()),
      '40-market-listings.png',
      'market_40',
      const [
        ...header,
        Region('title', 132, 40, 280, 52),
        Region('tab active', 32, 144, 280, 60),
        Region('tab history', 320, 144, 280, 60),
        Region('active panel top left', 32, 216, 60, 60),
        Region('active panel top right', 1828, 216, 60, 60),
        Region('active panel bottom left', 32, 656, 60, 60),
        Region('active panel bottom right', 1828, 656, 60, 60),
        Region('row 1 tile', 72, 250, 140, 130),
        Region('row 1 cancel', 1464, 278, 360, 80),
        Region('row 2 cancel', 1464, 430, 360, 80),
        Region('row 3 cancel', 1464, 582, 360, 80),
        Region('recent', 60, 720, 200, 36),
        Region('cancel note', 1560, 720, 330, 36),
        Region('history panel top left', 32, 764, 60, 60),
        Region('history panel top right', 1828, 764, 60, 60),
        Region('row sold status', 568, 784, 180, 80),
        Region('row 1 open mail', 1592, 794, 240, 60),
        Region('row 3 view', 1592, 970, 240, 60),
      ],
    );
  });
}

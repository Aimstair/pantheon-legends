import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/app.dart';
import 'package:pantheon_legends/core/boot.dart';
import 'package:pantheon_legends/preview/market_preview.dart';
import 'package:pantheon_legends/save/player_save.dart';
import 'package:pantheon_legends/state/game.dart';
import 'package:pantheon_legends/ui/kit.dart';
import 'package:pantheon_legends/ui/market_item_modal.dart';
import 'package:pantheon_legends/ui/market_listings_screen.dart';
import 'package:pantheon_legends/ui/market_screen.dart';
import 'package:pantheon_legends/ui/market_sell_screen.dart';
import 'package:pl_content/pl_content.dart';

import 'goldens/golden_kit.dart' show loadGoldenFonts;

/// Marketplace screens 36–40 (ui-spec §6.18, GDD §9.11) on local preview
/// data: layout at 16:9 and 20:9, Browse filters and sort, item detail,
/// the sell flow to its final confirm, the offline toast on every server
/// action (and no save change), and fees and caps from market.json.
void main() {
  late Content content;
  late Strings t;

  setUpAll(() async {
    content = await Content.load((f) => File('assets/data/$f').readAsString());
    t = await Strings.load();
    await loadGoldenFonts();
  });

  GameModel newGame() => GameModel(
    content: content,
    store: MemorySaveStore(),
    save: PlayerSave()
      ..tutorial = TutorialStep.done
      ..offerings = 1200000
      ..gold = 86100,
    random: math.Random(1),
  );

  /// Pumps [home] on a [px] × 1080 phone at density 2 (grid [px] / 2 wide).
  Future<GameModel> pump(
    WidgetTester tester,
    Widget home, {
    double px = 1920,
    MarketPreview Function(MarketPreview)? preview,
  }) async {
    tester.view.devicePixelRatio = 2;
    tester.view.physicalSize = Size(px, 1080);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    final g = newGame();
    // A fresh tree, so no screen state carries over between pumps.
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          gameProvider.overrideWithValue(g),
          stringsProvider.overrideWithValue(t),
          if (preview != null)
            marketPreviewProvider.overrideWithValue(
              preview(buildMarketPreview(content)),
            ),
        ],
        child: PantheonLegendsApp(home: home),
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));
    return g;
  }

  /// Lets the 2 s toast and any open animation finish.
  Future<void> settle(WidgetTester tester) async {
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump(const Duration(seconds: 3));
  }

  String saveJson(GameModel g) => jsonEncode(g.s.toJson());

  Finder key(String k) => find.byKey(ValueKey(k));

  // ---------------------------------------------------------------- rules

  group('rules from market.json', () {
    test('fee, tax and what the seller receives', () {
      final m = content.market;
      expect(feeRate(m, pass: false), m.fee.base);
      expect(feeRate(m, pass: true), m.fee.pass);
      expect(taxRate(m, pass: false), m.tax.base);
      expect(taxRate(m, pass: true), m.tax.pass);
      const price = 1100000;
      final fee = (price * m.fee.pass).round();
      final tax = (price * m.tax.pass).round();
      expect(listingFee(m, price, pass: true), fee);
      expect(saleTax(m, price, pass: true), tax);
      expect(sellerReceives(m, price, pass: true), price - fee - tax);
      expect(saleMail(m, price, pass: true), price - tax);
      expect(listingCap(m, pass: false), m.listings.base);
      expect(listingCap(m, pass: true), m.listings.pass);
    });

    test('price band: open in the first week, then ±band of the average', () {
      final m = content.market;
      final open = priceBand(m, average: 1000000, openDaysLeft: 3, sales: 99);
      expect(open.open, isTrue);
      expect(open.min, m.pricing.floor);
      expect(open.max, m.pricing.ceiling);
      final few = priceBand(
        m,
        average: 1000000,
        openDaysLeft: 0,
        sales: m.pricing.minSalesToCap - 1,
      );
      expect(few.open, isTrue);
      final b = priceBand(m, average: 1000000, openDaysLeft: 0, sales: 99);
      expect(b.open, isFalse);
      expect(b.min, (1000000 * (1 - m.pricing.bandPct / 100)).round());
      expect(b.max, (1000000 * (1 + m.pricing.bandPct / 100)).round());
    });

    test('tradability: shiny Gods yes; non-shiny, below God, bound no', () {
      expect(tradeBlock(content, const MarketItem.unit('zeus')), isNull);
      expect(
        tradeBlock(content, const MarketItem.unit('zeus', shiny: false)),
        'market.sell.not_shiny',
      );
      expect(
        tradeBlock(content, const MarketItem.unit('heracles')),
        'market.sell.below_god',
      );
      expect(
        tradeBlock(content, const MarketItem.unit('heracles_ascended')),
        isNull,
      );
      // The shiny season unit is paid-track: bound in blocked regions.
      expect(tradeBlock(content, const MarketItem.unit('volva')), isNull);
      for (final r in content.market.regionBlockPaidItems) {
        expect(
          tradeBlock(content, const MarketItem.unit('volva'), region: r),
          'market.sell.region',
        );
        expect(
          tradeBlock(content, const MarketItem.unit('zeus'), region: r),
          isNull,
        );
      }
      expect(tradeBlock(content, const MarketItem.material('core')), isNull);
      expect(
        tradeBlock(content, const MarketItem.material('crest.hoplite')),
        isNull,
      );
      expect(
        tradeBlock(content, const MarketItem.material('dust')),
        marketBoundKey,
      );
      expect(
        tradeBlock(content, const MarketItem.gear('titanbane', 'head')),
        isNull,
      );
    });

    test('preview listings are all tradable and use existing art', () {
      final p = buildMarketPreview(content);
      for (final l in p.listings) {
        expect(tradeBlock(content, l.item), isNull, reason: l.id);
        expect(l.price, greaterThanOrEqualTo(content.market.pricing.floor));
        expect(l.left.inHours, lessThanOrEqualTo(content.market.listingHours));
      }
      expect(marketRound(1234567), 1230000);
      expect(marketRound(985432), 985000);
    });
  });

  // -------------------------------------------------------------- layout

  for (final px in const [1920.0, 2400.0]) {
    final label = px == 1920 ? '960 × 540' : '960 × 432 (20:9)';
    testWidgets('every Marketplace screen renders at $label', (tester) async {
      await pump(tester, const MarketScreen(), px: px);
      expect(tester.takeException(), isNull);
      for (final tab in MarketTab.values) {
        await tester.tap(key('market.tab.${tab.name}'));
        await tester.pump();
        expect(tester.takeException(), isNull);
      }
      await tester.tap(key('market.tab.units'));
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('market.card.l_zeus1100')));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.byType(MarketItemModal), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.tap(key('market.item.close'));
      await tester.pump(const Duration(milliseconds: 300));

      await pump(tester, const MarketSellScreen(), px: px);
      for (final tab in MarketTab.values) {
        await tester.tap(key('market.sell.tab.${tab.name}'));
        await tester.pump();
        expect(tester.takeException(), isNull);
      }
      await tester.tap(key('market.sell.tab.units'));
      await tester.pump();
      await tester.tap(key('market.sell.list'));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.byType(MarketResetModal), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.tap(key('market.reset.cancel'));
      await tester.pump(const Duration(milliseconds: 300));

      await pump(tester, const MarketListingsScreen(), px: px);
      expect(tester.takeException(), isNull);
      await tester.tap(key('market.mine.tab.history'));
      await tester.pump();
      expect(tester.takeException(), isNull);
      await settle(tester);
    });
  }

  testWidgets('a 20:9 phone scales the 960 grid up (Q59), buttons keep '
      'the right margin', (tester) async {
    // 2400 × 1080 at density 2: 1200 × 540 logical, the grid 960 × 432 at
    // 1.25 logical px per unit.
    await pump(tester, const MarketScreen(), px: 2400);
    final sell = tester.getRect(key('market.sell'));
    expect(sell.right, (960 - 16) * 1.25);
    final mine = tester.getRect(key('market.my_listings'));
    expect(mine.left, 676 * 1.25);
  });

  // -------------------------------------------------------------- browse

  testWidgets('Browse: tabs, filters, sort and search on preview data', (
    tester,
  ) async {
    await pump(tester, const MarketScreen());
    final p = buildMarketPreview(content);
    final st = tester.state<MarketScreenState>(find.byType(MarketScreen));
    int units() =>
        p.listings.where((l) => l.item.tab == MarketTab.units).length;
    expect(st.shown(p).length, units());
    expect(find.text(t('market.count', {'n': units()})), findsOneWidget);

    // Sort: price up by default, then down, then newest.
    List<int> prices() => [for (final l in st.shown(p)) l.price];
    expect(prices(), [...prices()]..sort());
    await tester.tap(key('market.filter.sort'));
    await tester.pump();
    expect(prices(), [...prices()]..sort((a, b) => b.compareTo(a)));
    await tester.tap(key('market.filter.sort'));
    await tester.pump();
    final ago = [for (final l in st.shown(p)) l.listedAgo];
    expect(ago, [...ago]..sort());

    // Tier: God, then Primordial.
    await tester.tap(key('market.filter.tier'));
    await tester.pump();
    for (final l in st.shown(p)) {
      final d = content.unitById[l.item.id]!;
      expect(d.tier == 4 || d.tradableWhen == 'shiny_paid', isTrue);
    }
    await tester.tap(key('market.filter.tier'));
    await tester.pump();
    final prim = st.shown(p);
    expect(prim, isNotEmpty);
    for (final l in prim) {
      expect(content.unitById[l.item.id]!.tier, 5);
    }
    expect(find.text(t('market.count', {'n': prim.length})), findsOneWidget);
    await tester.tap(key('market.filter.tier'));
    await tester.pump();

    // Myth: the first myth only.
    await tester.tap(key('market.filter.myth'));
    await tester.pump();
    final myth = content.unitById[st.shown(p).first.item.id]!.pantheon;
    for (final l in st.shown(p)) {
      expect(content.unitById[l.item.id]!.pantheon, myth);
    }
    expect(st.shown(p).length, lessThan(units()));

    // Element and role narrow too.
    await tester.tap(key('market.filter.element'));
    await tester.pump();
    await tester.tap(key('market.filter.role'));
    await tester.pump();
    expect(tester.takeException(), isNull);

    // Search by name.
    await pump(tester, const MarketScreen());
    await tester.enterText(key('market.search'), t('unit.zeus.name'));
    await tester.pump();
    final st2 = tester.state<MarketScreenState>(find.byType(MarketScreen));
    expect(st2.shown(p), isNotEmpty);
    for (final l in st2.shown(p)) {
      expect(l.item.id, 'zeus');
    }

    // Gear tab: set filter.
    await tester.tap(key('market.tab.gear'));
    await tester.enterText(key('market.search'), '');
    await tester.pump();
    final gear = st2.shown(p);
    expect(gear.every((l) => l.item.kind == MarketKind.gear), isTrue);
    await tester.tap(key('market.filter.set'));
    await tester.pump();
    final set = content.gear.sets.keys.first;
    expect(st2.shown(p).every((l) => l.item.gearSet == set), isTrue);
    await tester.tap(key('market.filter.slot'));
    await tester.pump();
    final slot = content.gear.slots.keys.first;
    expect(st2.shown(p).every((l) => l.item.gearSlot == slot), isTrue);
    await settle(tester);
  });

  // --------------------------------------------------------- item detail

  testWidgets('item detail: stats, band from market.json, Buy is offline', (
    tester,
  ) async {
    final g = await pump(tester, const MarketScreen());
    final before = saveJson(g);
    final p = buildMarketPreview(content);
    final l = p.listings.firstWhere((l) => l.id == 'l_zeus1100');
    await tester.tap(key('market.card.${l.id}'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text(t('market.arrives_as')), findsOneWidget);
    final b = priceBand(
      content.market,
      average: l.average,
      openDaysLeft: 0,
      sales: l.sales,
    );
    expect(
      find.text(
        t('market.band', {
          'min': fmtNum(b.min),
          'max': fmtNum(b.max),
          'pct': content.market.pricing.bandPct,
        }),
      ),
      findsOneWidget,
    );
    expect(find.text(t('market.relist_hold')), findsOneWidget);
    // Q65: the gold Buy button's label is cream, not ink.
    final buy = tester.widget<Text>(
      find.descendant(of: key('market.buy'), matching: find.byType(Text)),
    );
    expect(buy.style!.color, cream);
    await tester.tap(key('market.buy'));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text(t('state.offline')), findsOneWidget);
    expect(saveJson(g), before);
    await settle(tester);
  });

  testWidgets('open pricing shows its days left', (tester) async {
    await pump(tester, const MarketScreen());
    final l = buildMarketPreview(content).listings
        .firstWhere((l) => l.item.id == 'volva');
    await tester.tap(key('market.card.${l.id}'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(
      find.text(t('market.band_open', {'days': l.openDaysLeft})),
      findsOneWidget,
    );
    await settle(tester);
  });

  // ---------------------------------------------------------------- sell

  testWidgets('sell flow: pick, price, fees, reset warning, offline', (
    tester,
  ) async {
    final g = await pump(tester, const MarketSellScreen());
    final before = saveJson(g);
    final m = content.market;
    // Bound units show their reason.
    expect(find.text(t('market.sell.not_shiny')), findsWidgets);
    expect(find.text(t('market.sell.below_god')), findsWidgets);
    // Fee and tax at the pass rate, from market.json.
    expect(
      find.text(t('market.sell.fee', {'pct': pctOf(m.fee.pass.toDouble())})),
      findsOneWidget,
    );
    expect(
      find.text(t('market.sell.tax', {'pct': pctOf(m.tax.pass.toDouble())})),
      findsOneWidget,
    );
    expect(find.text(t('market.sell.pass_rate')), findsNWidgets(2));
    expect(key('market.pass_badge'), findsOneWidget);
    expect(find.text(t('market.sell.resets')), findsOneWidget);
    // Thor's band from its average.
    final thor = buildMarketPreview(content).inventory.first;
    final b = priceBand(m, average: thor.average, openDaysLeft: 0, sales: 99);
    expect(
      find.text(
        t('market.sell.allowed', {
          'min': fmtNum(b.min),
          'max': fmtNum(b.max),
          'avg': fmtNum(thor.average!),
        }),
      ),
      findsOneWidget,
    );
    // Drag the slider to the top of the band.
    final slider = tester.getRect(key('market.sell.slider'));
    await tester.tapAt(Offset(slider.right - 1, slider.center.dy));
    await tester.pump();
    final top = b.max;
    expect(
      find.text(
        t('market.sell.list', {
          'price': fmtNum(marketRound(top)),
        }).toUpperCase(),
      ),
      findsOneWidget,
    );
    // List → the reset warning → Tap again to list → offline toast.
    await tester.tap(key('market.sell.list'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text(t('market.reset.body')), findsOneWidget);
    expect(
      find.text(t('market.reset.gear', {'n': thor.gearCount})),
      findsOneWidget,
    );
    final fee = listingFee(m, marketRound(top), pass: true);
    expect(
      find.text(t('market.reset.fee', {'fee': fmtNum(fee)})),
      findsOneWidget,
    );
    await tester.tap(key('market.reset.confirm'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(MarketResetModal), findsNothing);
    expect(find.text(t('state.offline')), findsOneWidget);
    expect(saveJson(g), before);
    await settle(tester);

    // Materials list straight away (no reset), and bound ones are locked.
    await tester.tap(key('market.sell.tab.materials'));
    await tester.pump();
    expect(find.text(t('market.sell.resets')), findsNothing);
    await tester.tap(key('market.sell.list'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(MarketResetModal), findsNothing);
    expect(find.text(t('state.offline')), findsOneWidget);
    expect(saveJson(g), before);
    await settle(tester);
  });

  testWidgets('at the listing cap List is disabled; without the pass a note', (
    tester,
  ) async {
    final m = content.market;
    final cap = listingCap(m, pass: false);
    await pump(
      tester,
      const MarketSellScreen(),
      preview: (p) =>
          p.copyWith(hasPass: false, mine: p.mine.take(cap).toList()),
    );
    expect(
      find.text(
        t('market.sell.cap_full', {'n': cap, 'max': cap}).toUpperCase(),
      ),
      findsOneWidget,
    );
    expect(key('market.sell.upsell'), findsOneWidget);
    expect(find.text(t('market.sell.pass_rate')), findsNothing);
    expect(
      find.text(t('market.sell.fee', {'pct': pctOf(m.fee.base.toDouble())})),
      findsOneWidget,
    );
    expect(key('market.pass_badge'), findsNothing);
    final btn = tester.widget<KitButton>(key('market.sell.list'));
    expect(btn.onTap, isNull);
    await settle(tester);
  });

  testWidgets('region-bound paid items show the region reason', (tester) async {
    await pump(
      tester,
      const MarketSellScreen(),
      preview: (p) =>
          p.copyWith(region: content.market.regionBlockPaidItems.first),
    );
    expect(find.text(t('market.sell.region')), findsOneWidget);
    await settle(tester);
  });

  // -------------------------------------------------------- my listings

  testWidgets('My listings: Cancel and Open mail are offline', (tester) async {
    final g = await pump(tester, const MarketListingsScreen());
    final before = saveJson(g);
    final p = buildMarketPreview(content);
    expect(
      find.text(
        t('market.mine.caps', {'n': p.mine.length, 'm': p.purchasesToday}),
      ),
      findsOneWidget,
    );
    expect(find.text(t('market.mine.cancel_note')), findsOneWidget);
    final sold = p.history.firstWhere((h) => h.status == HistoryStatus.sold);
    expect(
      find.text(
        t('market.mine.got', {
          'price': fmtNum(saleMail(content.market, sold.price, pass: true)),
        }),
      ),
      findsOneWidget,
    );
    for (final k in ['market.mine.cancel.0', 'market.mine.mail.0']) {
      await tester.tap(key(k));
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text(t('state.offline')), findsWidgets);
      expect(saveJson(g), before);
      await settle(tester);
    }
  });

  testWidgets('Browse opens My listings and Sell', (tester) async {
    await pump(tester, const MarketScreen());
    await tester.tap(key('market.my_listings'));
    await tester.pumpAndSettle();
    expect(find.byType(MarketListingsScreen), findsOneWidget);
    await tester.tap(key('market.back').last);
    await tester.pumpAndSettle();
    await tester.tap(key('market.sell'));
    await tester.pumpAndSettle();
    expect(find.byType(MarketSellScreen), findsOneWidget);
    await settle(tester);
  });

  testWidgets('openMarket pushes Browse on the asked tab', (tester) async {
    await pump(
      tester,
      Builder(
        builder: (context) => GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => openMarket(context, tab: MarketTab.gear),
          child: const SizedBox.expand(),
        ),
      ),
    );
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    final st = tester.state<MarketScreenState>(find.byType(MarketScreen));
    final p = buildMarketPreview(content);
    expect(st.shown(p).every((l) => l.item.kind == MarketKind.gear), isTrue);
    await settle(tester);
  });
}

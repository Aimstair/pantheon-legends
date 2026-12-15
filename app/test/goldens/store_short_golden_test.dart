// The store and Marketplace screens on the Q59 grid (handoff-check Q59):
// 960 units wide, 432 (20:9, Galaxy A73) to 720 (4:3) tall. Each screen
// must lay out with no overflow, its key pieces on the screen, the
// contained ones inside their frames and the neighbours clear of each
// other. The 432 renders go to test/goldens/out/<name>_432_render.png
// (git-ignored) for review against the mockups; the 540 layouts are the
// mockups' (store_golden_test.dart, market_golden_test.dart).
@Tags(['golden'])
library;

import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/app.dart';
import 'package:pantheon_legends/core/boot.dart';
import 'package:pantheon_legends/preview/shop_preview.dart';
import 'package:pantheon_legends/save/player_save.dart';
import 'package:pantheon_legends/state/game.dart';
import 'package:pantheon_legends/ui/kit.dart';
import 'package:pantheon_legends/ui/market_listings_screen.dart';
import 'package:pantheon_legends/ui/market_screen.dart';
import 'package:pantheon_legends/ui/market_sell_screen.dart';
import 'package:pantheon_legends/ui/shop_offer_modal.dart';
import 'package:pantheon_legends/ui/shop_screen.dart';
import 'package:pl_content/pl_content.dart';

import 'golden_kit.dart' show loadGoldenFonts;

/// What a screen must satisfy: [on] keys lie on the screen, each
/// `(inner, outer)` of [inside] lies inside its frame, each pair of [apart]
/// doesn't overlap.
typedef Checks = ({
  List<String> on,
  List<(String, String)> inside,
  List<(String, String)> apart,
});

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
    random: math.Random(3),
  );

  Widget app(GameModel g, Widget home) => ProviderScope(
    overrides: [
      gameProvider.overrideWithValue(g),
      stringsProvider.overrideWithValue(t),
    ],
    child: PantheonLegendsApp(home: home),
  );

  Future<void> loadArt(WidgetTester tester) async {
    for (var round = 0; round < 2; round++) {
      await tester.runAsync(() async {
        for (final e in find.byType(Image).evaluate()) {
          await precacheImage((e.widget as Image).image, e);
        }
        await Future<void>.delayed(const Duration(milliseconds: 100));
      });
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  Finder key(String k) => find.byKey(ValueKey(k));

  /// The screens: a name, how to open it, and its checks.
  final screens =
      <
        (
          String,
          Widget Function(GameModel),
          Future<void> Function(WidgetTester)?,
          Checks Function(),
        )
      >[
        (
          'shop_35',
          (g) => const ShopScreen(),
          null,
          () {
            final offer = ShopPreview(content).newcomer!;
            final tiles = [
              for (final gr in offer.grants)
                if (gr.item != 'unit_choice') 'shop.newcomer.tile.${gr.item}',
            ];
            final price = 'shop.price.${offer.id}';
            return (
              on: ['shop.tab.offers', 'shop.featured', 'shop.cards', price],
              inside: [
                for (final k in [...tiles, price, 'shop.newcomer.ends'])
                  (k, 'shop.featured'),
              ],
              apart: [
                for (final k in tiles) (k, price),
                ('shop.featured', 'shop.cards'),
              ],
            );
          },
        ),
        (
          'shop_offerings_41',
          (g) => const ShopScreen(initialTab: ShopTab.offerings),
          null,
          () => (
            on: ['shop.packs', 'shop.offerings.note'],
            inside: const [],
            apart: [('shop.packs', 'shop.offerings.note')],
          ),
        ),
        (
          'shop_cosmetics',
          (g) => const ShopScreen(initialTab: ShopTab.cosmetics),
          null,
          () => (on: ['shop.packs'], inside: const [], apart: const []),
        ),
        (
          'shop_offer_08',
          (g) {
            final p = ShopPreview(content);
            return NewcomerOfferCard(t: t, preview: p, offer: p.newcomer!);
          },
          null,
          () {
            final offer = ShopPreview(content).newcomer!;
            final tiles = [
              for (final gr in offer.grants)
                if (gr.item != 'unit_choice') 'shop.newcomer.tile.${gr.item}',
            ];
            final price = 'offer.price.${offer.id}';
            return (
              on: ['offer.card', 'offer.back', price, 'offer.later'],
              inside: [
                for (final k in [...tiles, price, 'offer.later', 'offer.ends'])
                  (k, 'offer.card'),
              ],
              apart: [
                for (final k in tiles) (k, price),
                (price, 'offer.later'),
              ],
            );
          },
        ),
        // Pass (16) and Event (17) moved to the tall stage (Q59 revised):
        // tall_pass_event_panels_test.dart.
        (
          'market_36',
          (g) => const MarketScreen(),
          null,
          () => (
            on: ['market.grid', 'market.sell', 'market.my_listings'],
            inside: const [],
            apart: [('market.filter.sort', 'market.grid')],
          ),
        ),
        (
          'market_item_37',
          (g) => const MarketScreen(),
          (tester) async {
            await tester.tap(key('market.card.l_zeus1100'));
            await tester.pump(const Duration(milliseconds: 300));
          },
          () => (
            on: ['market.buy', 'market.item.close', 'market.item.band'],
            inside: const [],
            apart: [('market.item.band', 'market.buy')],
          ),
        ),
        (
          'market_sell_38',
          (g) => const MarketSellScreen(),
          null,
          () => (
            on: [
              'market.sell.list',
              'market.sell.price',
              'market.sell.slider',
              'market.sell.receive',
              'market.sell.active',
            ],
            inside: const [],
            apart: [
              ('market.sell.price', 'market.sell.slider'),
              ('market.sell.slider', 'market.sell.fee'),
              ('market.sell.receive', 'market.sell.list'),
            ],
          ),
        ),
        (
          'market_reset_39',
          (g) => const MarketSellScreen(),
          (tester) async {
            await tester.tap(key('market.sell.list'));
            await tester.pump(const Duration(milliseconds: 300));
          },
          () => (
            on: [
              'market.reset.cancel',
              'market.reset.confirm',
              'market.reset.fee',
            ],
            inside: const [],
            apart: [('market.reset.confirm', 'market.reset.fee')],
          ),
        ),
        (
          'market_listings_40',
          (g) => const MarketListingsScreen(),
          null,
          () => (
            on: [
              'market.mine.active_rows',
              'market.mine.recent_rows',
              'market.mine.caps',
            ],
            inside: const [],
            apart: [('market.mine.active_rows', 'market.mine.recent_rows')],
          ),
        ),
      ];

  for (final (label, px, dpr, gridH) in const [
    ('432', Size(2400, 1080), 2.5, 432.0), // 20:9, Galaxy A73
    ('443', Size(2340, 1080), 2.4375, 443.0769), // 19.5:9
    ('540', Size(1920, 1080), 2.0, 540.0), // 16:9, the mockups
    ('720', Size(1920, 1440), 2.0, 720.0), // 4:3 tablet
  ]) {
    for (final (name, home, open, checks) in screens) {
      testWidgets('$name fits a 960 × $label grid (Q59)', (tester) async {
        tester.view.physicalSize = px;
        tester.view.devicePixelRatio = dpr;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        final g = newGame();
        final boundary = GlobalKey();
        await tester.pumpWidget(
          RepaintBoundary(key: boundary, child: app(g, home(g))),
        );
        await tester.pump(const Duration(milliseconds: 300));
        if (open != null) await open(tester);
        await loadArt(tester);
        expect(tester.takeException(), isNull);

        final screen = Offset.zero & (px / dpr);
        final c = checks();
        Rect at(String k) {
          final f = key(k);
          expect(f, findsOneWidget, reason: k);
          return tester.getRect(f.last);
        }

        final grid = UiGrid.of(tester.element(key(c.on.first)));
        expect(grid.width, closeTo(960, 1e-6));
        expect(grid.height, closeTo(gridH, 1e-3));
        final eps = 0.5;
        for (final k in c.on) {
          final r = at(k);
          expect(
            screen.inflate(eps).contains(r.topLeft) &&
                screen.inflate(eps).contains(r.bottomRight),
            isTrue,
            reason: '$k at $r is off the ${screen.size} screen',
          );
        }
        for (final (a, b) in c.inside) {
          final ra = at(a), rb = at(b).inflate(eps);
          expect(
            rb.contains(ra.topLeft) && rb.contains(ra.bottomRight),
            isTrue,
            reason: '$a at $ra is not inside $b at $rb',
          );
        }
        for (final (a, b) in c.apart) {
          final ra = at(a).deflate(eps), rb = at(b).deflate(eps);
          expect(
            ra.overlaps(rb),
            isFalse,
            reason: '$a at $ra overlaps $b at $rb',
          );
        }

        if (label == '432') {
          final ro =
              boundary.currentContext!.findRenderObject()!
                  as RenderRepaintBoundary;
          final shot = (await tester.runAsync(
            () => ro.toImage(pixelRatio: dpr),
          ))!;
          final png = (await tester.runAsync(
            () => shot.toByteData(format: ui.ImageByteFormat.png),
          ))!;
          final out = Directory('test/goldens/out')
            ..createSync(recursive: true);
          File('${out.path}/${name}_432_render.png')
              .writeAsBytesSync(png.buffer.asUint8List());
        }
        // Let toasts and timers finish.
        await tester.pumpWidget(const SizedBox());
        await tester.pump(const Duration(seconds: 3));
      });
    }
  }
}

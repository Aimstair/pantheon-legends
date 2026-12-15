import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/app.dart';
import 'package:pantheon_legends/core/boot.dart';
import 'package:pantheon_legends/preview/event_preview.dart';
import 'package:pantheon_legends/preview/pass_preview.dart';
import 'package:pantheon_legends/preview/shop_preview.dart';
import 'package:pantheon_legends/save/player_save.dart';
import 'package:pantheon_legends/state/game.dart';
import 'package:pantheon_legends/ui/event_screen.dart';
import 'package:pantheon_legends/ui/pass_screen.dart';
import 'package:pantheon_legends/ui/shop_offer_modal.dart';
import 'package:pantheon_legends/ui/shop_screen.dart';
import 'package:pantheon_legends/ui/store_kit.dart';
import 'package:pl_content/pl_content.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'goldens/golden_kit.dart' show loadGoldenFonts;

/// Shop (ui-spec §6.11, mockups 35 / 41), Newcomer's Offer popup (08),
/// Pilgrimage Pass (§6.10, 16) and Event (§6.7, 17) on local preview data
/// (the cloud, M6, isn't approved): they render on 16:9 and 20:9 without
/// overflow, show only what the data defines (C5 §2), and every purchase,
/// claim and unlock shows the offline toast and leaves the save untouched.
void main() {
  late Content content;
  late Strings t;

  setUpAll(() async {
    content = await Content.load((f) => File('assets/data/$f').readAsString());
    t = await Strings.load();
    await loadGoldenFonts();
  });
  setUp(() => SharedPreferences.setMockInitialValues({}));

  GameModel newGame() => GameModel(
    content: content,
    store: MemorySaveStore(),
    save: PlayerSave()
      ..tutorial = TutorialStep.done
      ..offerings = 12400
      ..essence = 860
      ..xpScrolls = 120,
    random: math.Random(1),
  );

  /// Pumps [home] on a [px]-wide, 1080-tall surface (960 or 1200 grid).
  Future<GameModel> pump(
    WidgetTester tester,
    Widget home, {
    double px = 1920,
  }) async {
    await tester.binding.setSurfaceSize(Size(px, 1080));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final g = newGame();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          gameProvider.overrideWithValue(g),
          stringsProvider.overrideWithValue(t),
        ],
        child: PantheonLegendsApp(home: home),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));
    return g;
  }

  String saveJson(GameModel g) => jsonEncode(g.s.toJson());

  /// Taps [f], expects the offline toast, then lets the toast go.
  Future<void> expectOffline(WidgetTester tester, Finder f) async {
    expect(f, findsOneWidget);
    await tester.ensureVisible(f);
    await tester.pump();
    await tester.tap(f);
    await tester.pump(const Duration(milliseconds: 50));
    expect(find.text(t('state.offline')), findsWidgets);
    await tester.pump(const Duration(seconds: 3));
  }

  Set<String> keysWith(String prefix) => {
    for (final e
        in find
            .byWidgetPredicate(
              (w) =>
                  w.key is ValueKey<String> &&
                  (w.key! as ValueKey<String>).value.startsWith(prefix),
            )
            .evaluate())
      (e.widget.key! as ValueKey<String>).value.substring(prefix.length),
  };

  group('preview data', () {
    test('Offerings packs come from shop.json with their bonus', () {
      final p = ShopPreview(content);
      final packs = p.offeringPacks;
      expect(packs.map((x) => x.id), [
        'pl_offerings_20k',
        'pl_offerings_110k',
        'pl_offerings_240k',
        'pl_offerings_500k',
      ]);
      expect(packs.map((x) => ShopPreview.bonusPct(packs, x)), [
        null,
        10,
        20,
        25,
      ]);
      expect(p.summons(20000), 200);
      expect(ShopPreview.price(packs.first), r'$0.99');
      expect(ShopPreview(content, offeringPacksOn: false).offeringPacks, []);
    });

    test('the Newcomer offer is the timed once-per-account product', () {
      final p = ShopPreview(content);
      expect(p.newcomer?.id, 'pl_newcomer');
      expect(p.newcomerActive, isTrue);
      expect(
        ShopPreview(content, newcomerLeft: Duration.zero).newcomerActive,
        isFalse,
      );
      expect(p.fanGods, hasLength(3));
    });

    test('timers show their largest two units (ui-spec §5.12)', () {
      expect(fmtTimer(const Duration(hours: 71, minutes: 58)), '2d 23h');
      expect(fmtTimer(const Duration(hours: 6, minutes: 12)), '6h 12m');
      expect(fmtTimer(const Duration(seconds: 45)), '45s');
      expect(fmtTimer(const Duration(seconds: -5)), '0s');
    });

    test('pass tiers and XP come from the data', () {
      final p = PassPreview(content);
      expect(p.tiers, hasLength(content.economy.passXp.tiers));
      expect(p.perTier, content.economy.passXp.perTier);
      expect(p.product?.id, 'pl_pass_s1');
      expect(p.seasonDef?.unit, 'volva');
    });
  });

  group('Shop', () {
    for (final px in [1920.0, 2400.0]) {
      testWidgets('every tab renders without overflow at $px px', (
        tester,
      ) async {
        await pump(tester, const ShopScreen(), px: px);
        for (final tab in ShopTab.values) {
          await tester.tap(find.byKey(ValueKey('shop.tab.${tab.name}')));
          await tester.pump(const Duration(milliseconds: 100));
          expect(tester.takeException(), isNull, reason: tab.name);
        }
      });
    }

    testWidgets('Offers: the Newcomer offer, then the three product cards', (
      tester,
    ) async {
      await pump(tester, const ShopScreen());
      expect(find.text(t('shop.newcomer.title').toUpperCase()), findsOneWidget);
      expect(find.byKey(const ValueKey('shop.newcomer.ends')), findsOneWidget);
      final offer = ShopPreview(content).newcomer!;
      expect(keysWith('shop.newcomer.tile.'), {
        for (final g in offer.grants)
          if (g.item != 'unit_choice') g.item,
      });
      expect(keysWith('shop.card.'), {
        'pl_supporter',
        'pl_ad_free',
        'pl_pass_s1',
      });
    });

    testWidgets('only shop.json products appear, on every tab', (tester) async {
      await pump(tester, const ShopScreen());
      final ids = {for (final p in content.shop.products) p.id};
      final seen = <String>{};
      for (final tab in ShopTab.values) {
        await tester.tap(find.byKey(ValueKey('shop.tab.${tab.name}')));
        await tester.pump(const Duration(milliseconds: 100));
        final shown = keysWith('shop.price.');
        expect(shown, isNotEmpty, reason: tab.name);
        expect(ids.containsAll(shown), isTrue, reason: '$tab: $shown');
        seen.addAll(shown);
      }
      // Pass-only skins (no product) never show a price.
      expect(seen.any((id) => id.contains('loki')), isFalse);
      // Every sellable product has a place in the shop.
      expect(seen, ids);
    });

    testWidgets('Offerings: four packs, bonus ribbons, the cap note', (
      tester,
    ) async {
      await pump(tester, const ShopScreen(initialTab: ShopTab.offerings));
      expect(keysWith('shop.card.'), {
        'pl_offerings_20k',
        'pl_offerings_110k',
        'pl_offerings_240k',
        'pl_offerings_500k',
      });
      expect(keysWith('shop.bonus.'), {
        'pl_offerings_110k',
        'pl_offerings_240k',
        'pl_offerings_500k',
      });
      expect(find.text(t('shop.offerings.note')), findsOneWidget);
    });

    testWidgets('the region switch hides the Offerings tab', (tester) async {
      await pump(
        tester,
        ShopScreen(
          initialTab: ShopTab.offerings,
          preview: ShopPreview(content, offeringPacksOn: false),
        ),
      );
      expect(find.byKey(const ValueKey('shop.tab.offerings')), findsNothing);
      expect(find.byKey(const ValueKey('shop.tab.offers')), findsOneWidget);
      expect(
        keysWith('shop.card.').any((id) => id.contains('offerings')),
        isFalse,
      );
    });

    testWidgets('purchases show the offline toast and keep the save', (
      tester,
    ) async {
      final g = await pump(tester, const ShopScreen());
      final before = saveJson(g);
      await expectOffline(
        tester,
        find.byKey(const ValueKey('shop.price.pl_newcomer')),
      );
      await expectOffline(
        tester,
        find.byKey(const ValueKey('shop.price.pl_supporter')),
      );
      for (final (tab, id) in [
        (ShopTab.offerings, 'pl_offerings_500k'),
        (ShopTab.passes, 'pl_ad_free'),
        (ShopTab.cosmetics, 'pl_skin_zeus_storm_tyrant'),
        (ShopTab.ichor, 'pl_ichor_60'),
      ]) {
        await tester.tap(find.byKey(ValueKey('shop.tab.${tab.name}')));
        await tester.pump(const Duration(milliseconds: 100));
        await expectOffline(tester, find.byKey(ValueKey('shop.price.$id')));
      }
      await tester.tap(find.byKey(const ValueKey('shop.tab.cosmetics')));
      await tester.pump(const Duration(milliseconds: 100));
      await expectOffline(
        tester,
        find.byKey(const ValueKey('shop.ichor.pl_skin_zeus_storm_tyrant')),
      );
      expect(saveJson(g), before);
    });

    testWidgets('the offer counts down and leaves when it ends', (
      tester,
    ) async {
      await pump(
        tester,
        ShopScreen(
          preview: ShopPreview(
            content,
            newcomerLeft: const Duration(seconds: 3),
          ),
        ),
      );
      expect(find.byKey(const ValueKey('shop.newcomer.ends')), findsOneWidget);
      expect(find.text('3s'), findsOneWidget);
      await tester.pump(const Duration(seconds: 1));
      expect(find.text('2s'), findsOneWidget);
      await tester.pump(const Duration(seconds: 3));
      expect(find.byKey(const ValueKey('shop.newcomer.ends')), findsNothing);
      // The featured slot shows the season pass instead (ui-spec §6.11).
      expect(
        find.byKey(const ValueKey('shop.price.pl_pass_s1')),
        findsNWidgets(2),
      );
    });
  });

  group("Newcomer's Offer popup", () {
    Widget opener() => Builder(
      builder: (context) => Center(
        child: GestureDetector(
          key: const ValueKey('open'),
          behavior: HitTestBehavior.opaque,
          onTap: () => openNewcomerOffer(context),
          child: const SizedBox(width: 100, height: 100),
        ),
      ),
    );

    for (final px in [1920.0, 2400.0]) {
      testWidgets('opens, buys offline, closes with Later at $px px', (
        tester,
      ) async {
        final g = await pump(tester, opener(), px: px);
        final before = saveJson(g);
        await tester.tap(find.byKey(const ValueKey('open')));
        await tester.pump(const Duration(milliseconds: 200));
        expect(find.byKey(const ValueKey('offer.card')), findsOneWidget);
        expect(tester.takeException(), isNull);
        expect(keysWith('shop.newcomer.tile.'), hasLength(5));
        await expectOffline(
          tester,
          find.byKey(const ValueKey('offer.price.pl_newcomer')),
        );
        expect(saveJson(g), before);
        await tester.tap(find.byKey(const ValueKey('offer.later')));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
        await tester.pump();
        expect(find.byKey(const ValueKey('offer.card')), findsNothing);
      });
    }

    testWidgets('the back coin closes it; an ended offer never opens', (
      tester,
    ) async {
      await pump(tester, opener());
      await tester.tap(find.byKey(const ValueKey('open')));
      await tester.pump(const Duration(milliseconds: 200));
      await tester.tap(find.byKey(const ValueKey('offer.back')));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.byKey(const ValueKey('offer.card')), findsNothing);

      final ctx = tester.element(find.byKey(const ValueKey('open')));
      openNewcomerOffer(
        ctx,
        preview: ShopPreview(content, newcomerLeft: Duration.zero),
      );
      await tester.pump(const Duration(milliseconds: 200));
      expect(find.byKey(const ValueKey('offer.card')), findsNothing);
    });
  });

  group('Pilgrimage Pass', () {
    for (final px in [1920.0, 2400.0]) {
      testWidgets('renders without overflow at $px px', (tester) async {
        await pump(tester, const PassScreen(), px: px);
        expect(tester.takeException(), isNull);
        expect(find.byKey(const ValueKey('pass.band')), findsOneWidget);
        expect(find.byKey(const ValueKey('pass.tier')), findsOneWidget);
        expect(find.byKey(const ValueKey('pass.season_unit')), findsOneWidget);
        expect(
          find.byKey(const ValueKey('pass.season_unit_shiny')),
          findsOneWidget,
        );
        expect(
          find.byKey(const ValueKey('pass.price.pl_pass_s1')),
          findsOneWidget,
        );
      });
    }

    testWidgets('opens on the current tier with the claimed ticks', (
      tester,
    ) async {
      await pump(tester, const PassScreen());
      // Tier 12 is claimable; 10 and 11 are claimed and on screen.
      expect(find.byKey(const ValueKey('pass.claim.12')), findsOneWidget);
      expect(find.byKey(const ValueKey('pass.claimed.11')), findsOneWidget);
      expect(find.byKey(const ValueKey('pass.claim.13')), findsNothing);
      final r = tester.getRect(find.byKey(const ValueKey('pass.free.10')));
      final track = tester.getRect(find.byKey(const ValueKey('pass.track')));
      // Tier 10 sits in the first column, 10 units inside the window.
      expect(r.left - track.left, closeTo(track.width / 640 * 10, 0.5));
      // Every tier of rewards.json is on the track.
      expect(
        keysWith('pass.free.'),
        hasLength(PassPreview(content).tiers.length),
      );
    });

    testWidgets('claims, Unlock and Quests show the offline toast', (
      tester,
    ) async {
      final g = await pump(tester, const PassScreen());
      final before = saveJson(g);
      await expectOffline(tester, find.byKey(const ValueKey('pass.claim.12')));
      await expectOffline(
        tester,
        find.byKey(const ValueKey('pass.price.pl_pass_s1')),
      );
      await expectOffline(tester, find.byKey(const ValueKey('pass.quests')));
      expect(saveJson(g), before);
    });

    testWidgets('a bought pass hides the price and lights the paid track', (
      tester,
    ) async {
      await pump(
        tester,
        PassScreen(preview: PassPreview(content, paidOwned: true)),
      );
      expect(find.byKey(const ValueKey('pass.price.pl_pass_s1')), findsNothing);
      expect(tester.takeException(), isNull);
    });
  });

  group('Event', () {
    for (final px in [1920.0, 2400.0]) {
      testWidgets('every tab renders without overflow at $px px', (
        tester,
      ) async {
        await pump(tester, const EventScreen(), px: px);
        expect(find.byKey(const ValueKey('event.banner')), findsOneWidget);
        expect(find.byKey(const ValueKey('event.earnable')), findsOneWidget);
        for (final tab in EventTab.values) {
          await tester.tap(find.byKey(ValueKey('event.tab.${tab.name}')));
          await tester.pump(const Duration(milliseconds: 100));
          expect(tester.takeException(), isNull, reason: tab.name);
        }
      });
    }

    testWidgets('milestones: claimed ticks and reached claims', (tester) async {
      await pump(tester, const EventScreen());
      final p = EventPreview(content);
      expect(keysWith('event.milestone.'), hasLength(p.milestones.length));
      expect(keysWith('event.claimed.'), {'0', '1', '2'});
      expect(keysWith('event.claim.'), isEmpty);
    });

    testWidgets('claims, shop and Play event show the offline toast', (
      tester,
    ) async {
      final g = await pump(tester, const EventScreen());
      final before = saveJson(g);
      await expectOffline(tester, find.byKey(const ValueKey('event.play')));
      await expectOffline(tester, find.byKey(const ValueKey('event.details')));
      await tester.tap(find.byKey(const ValueKey('event.tab.shop')));
      await tester.pump(const Duration(milliseconds: 100));
      expect(
        keysWith('event.shop.'),
        hasLength(EventPreview(content).shop.length),
      );
      await expectOffline(tester, find.byKey(const ValueKey('event.buy.0')));
      await tester.tap(find.byKey(const ValueKey('event.tab.story')));
      await tester.pump(const Duration(milliseconds: 100));
      expect(keysWith('event.stage.'), hasLength(EventPreview(content).stages));
      await expectOffline(tester, find.byKey(const ValueKey('event.play')));
      expect(saveJson(g), before);
    });
  });

  testWidgets('open functions push the screens', (tester) async {
    late BuildContext ctx;
    await pump(
      tester,
      Builder(
        builder: (c) {
          ctx = c;
          return const SizedBox();
        },
      ),
    );
    openShop(ctx, tab: ShopTab.ichor);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(ShopScreen), findsOneWidget);
    expect(
      keysWith('shop.card.').every((id) => id.startsWith('pl_ichor')),
      isTrue,
    );
    Navigator.of(ctx).pop();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump();
    openPass(ctx);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(PassScreen), findsOneWidget);
    Navigator.of(ctx).pop();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump();
    openEvent(ctx, tab: EventTab.shop);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(EventScreen), findsOneWidget);
    expect(keysWith('event.shop.'), isNotEmpty);
  });
}

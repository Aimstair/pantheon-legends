import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/app.dart';
import 'package:pantheon_legends/core/boot.dart';
import 'package:pantheon_legends/preview/pets_preview.dart';
import 'package:pantheon_legends/preview/social_preview.dart';
import 'package:pantheon_legends/save/player_save.dart';
import 'package:pantheon_legends/state/game.dart';
import 'package:pantheon_legends/ui/bag_pets_tab.dart';
import 'package:pantheon_legends/ui/bag_screen.dart';
import 'package:pantheon_legends/ui/kit.dart';
import 'package:pantheon_legends/ui/login_screen.dart';
import 'package:pantheon_legends/ui/social_screen.dart';
import 'package:pantheon_legends/ui/transitions.dart';
import 'package:pantheon_legends/ui/update_modals.dart';
import 'package:pl_content/pl_content.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'goldens/golden_kit.dart' show loadGoldenFonts;

/// The screens that run on local preview data until the cloud (M6): Social
/// (§6.12), Bag › Pets and Codex (§6.4), login rewards (§6.17), the account
/// link prompt and the update modals (§6.1). Each renders on a 16:9 and a
/// 20:9 phone without overflow, shows its key parts, and every
/// server-owned action shows the offline toast without touching the save
/// (C4, ui-spec §5.10).
void main() {
  late Content content;
  late Strings t;

  setUpAll(() async {
    content = await Content.load((f) => File('assets/data/$f').readAsString());
    t = await Strings.load();
    await loadGoldenFonts();
  });
  setUp(() => SharedPreferences.setMockInitialValues({}));

  GameModel model() => GameModel(
    content: content,
    store: MemorySaveStore(),
    save: PlayerSave()
      ..tutorial = TutorialStep.done
      ..roster.addAll([
        OwnedUnit(iid: 1, unitId: 'zeus', level: 32),
        OwnedUnit(iid: 2, unitId: 'hoplite', level: 35),
      ]),
    random: math.Random(1),
  );

  String saved(GameModel g) => jsonEncode(g.s.toJson());

  /// Runs a route or modal transition (transitions.dart: 120 ms modals,
  /// 180 ms screens) to its end: one frame to start it, then past it.
  Future<void> settle(WidgetTester tester) async {
    await tester.pump();
    await tester.pump(screenSlideDuration + modalOpenDuration);
  }

  /// Pumps [home] on a [px] × 1080 phone (a 960- or 1200-unit grid).
  Future<void> pump(
    WidgetTester tester,
    GameModel g,
    Widget home, {
    double px = 1920,
  }) async {
    await tester.binding.setSurfaceSize(Size(px, 1080));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          gameProvider.overrideWithValue(g),
          stringsProvider.overrideWithValue(t),
        ],
        child: PantheonLegendsApp(home: home),
      ),
    );
    await settle(tester);
  }

  /// Taps [key] and expects the offline toast, then lets it time out.
  Future<void> expectOffline(WidgetTester tester, String key) async {
    await tester.tap(find.byKey(ValueKey(key)));
    await tester.pump(const Duration(milliseconds: 50));
    expect(
      find.text(t('state.offline')),
      findsOneWidget,
      reason: '$key shows the offline toast',
    );
    await tester.pump(const Duration(milliseconds: 2100));
    expect(find.text(t('state.offline')), findsNothing);
  }

  Finder text(String s) => find.text(s.toUpperCase());

  for (final px in [1920.0, 2400.0]) {
    final grid = px / 2;

    group('on a ${grid.round()}-unit grid', () {
      testWidgets('Social: tabs, friend code, friends, offline actions', (
        tester,
      ) async {
        final g = model();
        final before = saved(g);
        await pump(tester, g, const SocialScreen(), px: px);
        expect(tester.takeException(), isNull);
        expect(text(t('social.title')), findsOneWidget);
        for (final k in [
          'social.tab.friends',
          'social.tab.requests',
          'social.tab.recommended',
          'social.tab.support',
        ]) {
          expect(text(t(k)), findsWidgets);
        }
        expect(find.text(socialPreview.friendCode), findsOneWidget);
        expect(find.text('Nyx_Wanderer'), findsOneWidget);
        // Q59: the grid is 960 wide on every phone, so the list keeps the
        // mockup's width and right margin instead of stretching.
        final list = tester.getRect(find.byKey(const ValueKey('social.list')));
        expect(list.right * 960 / px, closeTo(960 - 16, 1));

        for (final k in ['social.invite', 'social.dm.0', 'social.remove.0']) {
          await expectOffline(tester, k);
        }
        await tester.tap(find.byKey(const ValueKey('social.tab.1')));
        await tester.pump();
        expect(find.text('StormCaller'), findsOneWidget);
        await expectOffline(tester, 'social.accept.0');
        await expectOffline(tester, 'social.decline.0');
        await tester.tap(find.byKey(const ValueKey('social.tab.2')));
        await tester.pump();
        await expectOffline(tester, 'social.add.0');
        await tester.tap(find.byKey(const ValueKey('social.tab.3')));
        await tester.pump();
        await expectOffline(tester, 'social.support.1');
        // The Friendship shop button opens the shop tab; buying toasts.
        await tester.tap(find.byKey(const ValueKey('social.shop')));
        await tester.pump();
        expect(find.byKey(const ValueKey('social.buy.0')), findsOneWidget);
        await expectOffline(tester, 'social.buy.0');
        expect(tester.takeException(), isNull);
        expect(saved(g), before);
        expect((g.store as MemorySaveStore).raw, isNull);
      });

      testWidgets('Bag › Pets: grid, detail, filters, offline actions', (
        tester,
      ) async {
        final g = model();
        final before = saved(g);
        await pump(tester, g, const BagScreen(tab: BagTab.pets), px: px);
        expect(tester.takeException(), isNull);
        expect(text(t('unlock.pets')), findsOneWidget);
        expect(
          find.text(
            t('pets.count', {
              'n': previewPets.length,
              'cap': content.pets.rules.storageSlots,
            }),
          ),
          findsOneWidget,
        );
        for (final p in previewPets.take(6)) {
          expect(find.byKey(ValueKey('pets.tile.${p.iid}')), findsOneWidget);
        }
        expect(
          find.descendant(
            of: find.byKey(const ValueKey('pets.detail.name')),
            matching: find.byType(Text),
          ),
          findsOneWidget,
        );
        expect(find.text(t('pet.pegasus.name').toUpperCase()), findsWidgets);
        // The Active line carries the cooldown from pets.json.
        expect(
          find.text(t('pets.active', {'s': '${content.pets.rules.cooldownS}'})),
          findsOneWidget,
        );
        // Element chip filters the grid.
        await tester.tap(find.byKey(const ValueKey('pets.chip.flame')));
        await tester.pump();
        for (final p in previewPets) {
          final flame = content.petById[p.petId]!.element == 'flame';
          expect(
            find.byKey(ValueKey('pets.tile.${p.iid}')),
            flame ? findsOneWidget : findsNothing,
          );
        }
        await tester.tap(find.byKey(const ValueKey('pets.chip.all')));
        await tester.pump();
        // Sort cycles Rarest → Level.
        await tester.tap(find.byKey(const ValueKey('pets.sort')));
        await tester.pump();
        expect(
          find.text(t('pets.sort', {'by': t('pets.sort.level')})),
          findsOneWidget,
        );
        // Picking a tile fills the detail panel.
        await tester.tap(find.byKey(const ValueKey('pets.tile.10')));
        await tester.pump();
        expect(find.text(t('pet.ravens.name').toUpperCase()), findsWidgets);
        for (final k in [
          'pets.equip',
          'pets.ascend',
          'pets.lock',
          'pets.hatch',
          'pets.sell',
          'pets.egg_odds',
        ]) {
          await expectOffline(tester, k);
        }
        // No Beast Spirit: Level up is the insufficient cost button.
        await tester.tap(find.byKey(const ValueKey('pets.level_up')));
        await settle(tester);
        expect(find.text(t('state.offline')), findsNothing);
        expect(tester.takeException(), isNull);
        expect(saved(g), before);
        expect((g.store as MemorySaveStore).raw, isNull);
      });

      testWidgets('Bag tabs: Inventory and Codex', (tester) async {
        final g = model();
        await pump(tester, g, const BagScreen(), px: px);
        expect(tester.takeException(), isNull);
        expect(find.byKey(const ValueKey('bag.inventory')), findsOneWidget);
        expect(find.byKey(const ValueKey('bag.tab.0')), findsOneWidget);
        await tester.tap(find.byKey(const ValueKey('bag.tab.2')));
        await tester.pump();
        expect(tester.takeException(), isNull);
        expect(find.byKey(const ValueKey('codex.panel')), findsOneWidget);
        expect(find.byKey(const ValueKey('codex.zeus')), findsOneWidget);
        // Roster-size cards (Q61) set names in capitals, as the Squad's.
        expect(
          find.text(unitShortName(t, 'zeus').toUpperCase()),
          findsOneWidget,
        );
        await tester.tap(find.byKey(const ValueKey('bag.tab.0')));
        await tester.pump();
        expect(find.byKey(const ValueKey('pets.grid')), findsOneWidget);
        await tester.tap(find.byKey(const ValueKey('bag.tab.1')));
        await tester.pump();
        expect(find.byKey(const ValueKey('bag.inventory')), findsOneWidget);
      });

      /// Pumps an empty page and opens a modal on it with [open].
      Future<BuildContext> host(WidgetTester tester, GameModel g) async {
        late BuildContext ctx;
        await pump(
          tester,
          g,
          Scaffold(
            body: Builder(
              builder: (c) {
                ctx = c;
                return const SizedBox.expand();
              },
            ),
          ),
          px: px,
        );
        return ctx;
      }

      testWidgets('Login rewards: 7 days from rewards.json, Claim offline', (
        tester,
      ) async {
        final g = model();
        final before = saved(g);
        final ctx = await host(tester, g);
        unawaited(showLoginRewards(ctx, t: t, content: content, today: 3));
        await settle(tester);
        expect(tester.takeException(), isNull);
        expect(text(t('login.title')), findsOneWidget);
        for (final d in content.rewards.login.days) {
          expect(find.byKey(ValueKey('login.day.${d.day}')), findsOneWidget);
          expect(find.text(fmtNum(d.rewards.first.n!)), findsWidgets);
        }
        expect(
          text('${t('common.claim')} ${t('login.day', {'n': 3})}'),
          findsOneWidget,
        );
        await expectOffline(tester, 'login.claim');
        expect(saved(g), before);
        // A tap outside closes it.
        await tester.tapAt(const Offset(10, 10));
        await settle(tester);
        expect(text(t('login.title')), findsNothing);
      });

      testWidgets('Account link: never asks for credentials, Link offline', (
        tester,
      ) async {
        final g = model();
        final before = saved(g);
        final ctx = await host(tester, g);
        unawaited(showAccountLink(ctx, t: t));
        await settle(tester);
        expect(tester.takeException(), isNull);
        expect(text(t('profile.guest')), findsOneWidget);
        expect(find.byType(TextField), findsNothing);
        expect(find.byType(EditableText), findsNothing);
        await expectOffline(tester, 'account.link');
        expect(saved(g), before);
        await tester.tap(find.byKey(const ValueKey('account.later')));
        await settle(tester);
        expect(text(t('profile.guest')), findsNothing);
      });

      testWidgets('Update required: no close, Back exits, Update offline', (
        tester,
      ) async {
        final g = model();
        final ctx = await host(tester, g);
        var exited = 0;
        unawaited(
          showUpdateRequired(
            ctx,
            t: t,
            current: '1.0.0',
            required: '1.1.0',
            onExit: () => exited++,
          ),
        );
        await settle(tester);
        expect(tester.takeException(), isNull);
        expect(text(t('update.required.title')), findsOneWidget);
        expect(
          find.text(
            t('update.required.versions', {
              'current': '1.0.0',
              'required': '1.1.0',
            }),
          ),
          findsOneWidget,
        );
        expect(find.byKey(const ValueKey('update.later')), findsNothing);
        await expectOffline(tester, 'update.go');
        // Back does not close it; it exits the app.
        await tester.binding.handlePopRoute();
        await settle(tester);
        expect(text(t('update.required.title')), findsOneWidget);
        expect(exited, 1);
      });

      testWidgets('Update available: Later closes, Update offline', (
        tester,
      ) async {
        final g = model();
        final ctx = await host(tester, g);
        bool? result;
        unawaited(
          showUpdateAvailable(
            ctx,
            t: t,
            current: '1.0.0',
            latest: '1.1.0',
          ).then((r) => result = r),
        );
        await settle(tester);
        expect(tester.takeException(), isNull);
        expect(text(t('update.available.title')), findsOneWidget);
        await expectOffline(tester, 'update.go');
        expect(text(t('update.available.title')), findsOneWidget);
        await tester.tap(find.byKey(const ValueKey('update.later')));
        await settle(tester);
        expect(text(t('update.available.title')), findsNothing);
        expect(result, isFalse);
      });
    });
  }

  test('petEffectText builds pet skills from pets.json', () {
    final pegasus = content.petById['pegasus']!;
    final passive = petEffectText(t, [pegasus.passive]);
    expect(passive, contains('${pegasus.passive.pct}%'));
    expect(petEffectText(t, pegasus.active), contains(t('tgt.ally.lowest_hp')));
  });

  test('fmtHours: largest two units', () {
    expect(fmtHours(3), '3h');
    expect(fmtHours(24), '1d');
    expect(fmtHours(52), '2d 4h');
  });
}

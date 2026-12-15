// Home HUD navigation (ui-spec §3.1–§3.4, §4, §7; mockup 01): every Home
// button opens its screen, locked buttons show their lock and unlock toast,
// and the owner's PREVIEW_ALL switch unlocks every button and the debug
// Screens list.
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
import 'package:pantheon_legends/ui/chat_panel.dart';
import 'package:pantheon_legends/ui/event_screen.dart';
import 'package:pantheon_legends/ui/helper_picker.dart';
import 'package:pantheon_legends/ui/home_screen.dart';
import 'package:pantheon_legends/ui/mail_panel.dart';
import 'package:pantheon_legends/ui/modes_screen.dart';
import 'package:pantheon_legends/ui/market_screen.dart';
import 'package:pantheon_legends/ui/pass_screen.dart';
import 'package:pantheon_legends/ui/preview_all.dart';
import 'package:pantheon_legends/ui/profile_modal.dart';
import 'package:pantheon_legends/ui/quests_panel.dart';
import 'package:pantheon_legends/ui/shop_offer_modal.dart';
import 'package:pantheon_legends/ui/shop_screen.dart';
import 'package:pantheon_legends/ui/social_screen.dart';
import 'package:pantheon_legends/ui/squad_screen.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart' show Slot;
import 'package:shared_preferences/shared_preferences.dart';

import 'goldens/golden_kit.dart' show loadGoldenFonts;

void main() {
  late Content content;
  late Strings t;

  setUpAll(() async {
    content = await Content.load((f) => File('assets/data/$f').readAsString());
    t = await Strings.load();
    await loadGoldenFonts();
  });
  setUp(() => SharedPreferences.setMockInitialValues({}));

  tearDown(() => PreviewAll.debugSwitch.value = false);

  Future<GameModel> pumpHome(WidgetTester tester, {int level = 23}) async {
    await tester.binding.setSurfaceSize(const Size(1920, 1080));
    final g = GameModel(
      content: content,
      store: MemorySaveStore(),
      save: PlayerSave()
        ..tutorial = TutorialStep.done
        ..clearedChapter = 1
        ..clearedAct = 2
        ..act = 3
        ..summonerLevel = level,
      random: math.Random(3),
    );
    for (final (i, (slot, id)) in const [
      (Slot.fl, 'zeus'),
      (Slot.fr, 'hoplite'),
      (Slot.bl, 'heracles'),
      (Slot.br, 'odysseus'),
    ].indexed) {
      g.s.roster.add(OwnedUnit(iid: i + 1, unitId: id, level: 20));
      g.s.squad[slot] = i + 1;
    }
    g.s.nextIid = 5;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          gameProvider.overrideWithValue(g),
          stringsProvider.overrideWithValue(t),
        ],
        child: const PantheonLegendsApp(home: HomeScreen()),
      ),
    );
    await tester.pump();
    return g;
  }

  /// Full screens and side panels slide 180 ms; modals scale 120 ms.
  Future<void> settle(WidgetTester tester) async {
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pump(const Duration(milliseconds: 200));
  }

  Finder key(String k) => find.byKey(ValueKey(k));

  group('locked states (PREVIEW_ALL off)', () {
    testWidgets('level 23: shortcut coins that are open show; Events (Lv 40) '
        'and Mail (no message yet) stay hidden; no offer or helper', (
      tester,
    ) async {
      await pumpHome(tester);
      expect(PreviewAll.on, isFalse);
      expect(key('home-coin-pass'), findsOneWidget);
      expect(key('home-coin-quests'), findsOneWidget);
      expect(key('home-coin-shop'), findsOneWidget);
      expect(key('home-coin-events'), findsNothing);
      expect(key('home-coin-mail'), findsNothing);
      expect(key('home-social'), findsOneWidget);
      expect(key('home-social-lock'), findsNothing);
      expect(key('home-chat'), findsOneWidget);
      expect(key('home-offer'), findsNothing);
      expect(key('home-helper'), findsNothing);
    });

    testWidgets('level 1: no shortcut coins or chat; Social shows its lock '
        'and the unlock toast; the pet coin shows its unlock toast', (
      tester,
    ) async {
      final g = await pumpHome(tester, level: 1);
      for (final id in ['events', 'mail', 'pass', 'quests', 'shop']) {
        expect(key('home-coin-$id'), findsNothing);
      }
      expect(key('home-chat'), findsNothing);
      expect(key('home-social-lock'), findsOneWidget);

      await tester.tap(key('home-social'));
      await tester.pump();
      expect(
        find.text(t('state.locked_level', {'n': g.unlockLevel('social')!})),
        findsOneWidget,
      );
      expect(find.byType(SocialScreen), findsNothing);

      await tester.tap(key('home-pet'));
      await tester.pump();
      expect(find.textContaining(t('chapter.3.short')), findsOneWidget);
      expect(find.byType(BagScreen), findsNothing);
      await tester.pump(const Duration(seconds: 3)); // toasts expire
    });
  });

  group('Home buttons open their screens (ui-spec §3, §4)', () {
    final cases = <(String, String, Finder Function())>[
      ('avatar → Profile', 'home-profile', () => find.byType(ProfileCard)),
      ('Power → Squad', 'home-power', () => find.byType(SquadScreen)),
      ('Pass coin', 'home-coin-pass', () => find.byType(PassScreen)),
      ('Quests coin', 'home-coin-quests', () => find.byType(QuestsPanel)),
      ('Shop coin', 'home-coin-shop', () => find.byType(ShopScreen)),
      ('Social coin', 'home-social', () => find.byType(SocialScreen)),
      ('Chat coin', 'home-chat', () => find.byType(ChatPanel)),
    ];
    for (final (name, k, screen) in cases) {
      testWidgets(name, (tester) async {
        await pumpHome(tester);
        await tester.tap(key(k));
        await settle(tester);
        expect(screen(), findsOneWidget);
      });
    }
  });

  group('PREVIEW_ALL on (owner review)', () {
    testWidgets('every HUD button shows, unlocked', (tester) async {
      PreviewAll.debugSwitch.value = true;
      await pumpHome(tester, level: 1);
      expect(PreviewAll.on, isTrue);
      for (final id in ['events', 'mail', 'pass', 'quests', 'shop']) {
        expect(key('home-coin-$id'), findsOneWidget);
      }
      expect(key('home-offer'), findsOneWidget);
      expect(key('home-helper'), findsOneWidget);
      expect(key('home-chat'), findsOneWidget);
      expect(key('home-social-lock'), findsNothing);
    });

    final cases = <(String, String, Finder Function())>[
      ('Events coin', 'home-coin-events', () => find.byType(EventScreen)),
      ('Mail coin', 'home-coin-mail', () => find.byType(MailPanel)),
      ('offer ribbon', 'home-offer', () => find.byType(NewcomerOfferCard)),
      ('helper', 'home-helper', () => find.byType(HelperPickerCard)),
      ('pet coin → Bag › Pets', 'home-pet', () => find.byType(BagScreen)),
      ('Social (locked level)', 'home-social', () => find.byType(SocialScreen)),
    ];
    for (final (name, k, screen) in cases) {
      testWidgets(name, (tester) async {
        PreviewAll.debugSwitch.value = true;
        await pumpHome(tester, level: 1);
        await tester.tap(key(k));
        await settle(tester);
        expect(screen(), findsOneWidget);
        if (k == 'home-pet') {
          final bag = tester.widget<BagScreen>(find.byType(BagScreen));
          expect(bag.tab, BagTab.pets);
        }
      });
    }

    testWidgets('long-press Pause opens the Screens list, which opens '
        'screens with no Home entry (Marketplace)', (tester) async {
      await pumpHome(tester);
      await tester.longPress(key('home-pause'));
      await settle(tester);
      expect(key('preview.screens'), findsOneWidget);
      // The debug switch lives in the list (debug builds).
      await tester.tap(key('preview.switch'));
      await tester.pump();
      expect(PreviewAll.on, isTrue);

      final market = key('preview.Marketplace: units');
      await tester.scrollUntilVisible(
        market,
        200,
        scrollable: find
            .descendant(
              of: key('preview.screens'),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      await tester.tap(market);
      await settle(tester);
      expect(find.byType(MarketScreen), findsOneWidget);
    });
  });

  test('quest Go jumps to the place for every quest event', () {
    final events = <String>{
      for (final q in content.rewards.quests.daily.pool) q.event,
      for (final q in content.rewards.quests.weekly.pool) q.event,
      for (final a in content.rewards.achievements) a.event,
    };
    expect(questGoPlace('summon'), QuestGoPlace.summon);
    expect(questGoPlace('unit_level_up'), QuestGoPlace.squad);
    expect(questGoPlace('legend_cleared'), QuestGoPlace.modes);
    expect(questGoPlace('pet_hatched'), QuestGoPlace.pets);
    expect(questGoPlace('fp_sent'), QuestGoPlace.social);
    expect(questGoPlace('offline_claimed'), QuestGoPlace.offline);
    expect(questGoPlace('story_act_cleared'), QuestGoPlace.battle);
    // Every event the data uses maps somewhere without throwing.
    for (final e in events) {
      expect(QuestGoPlace.values, contains(questGoPlace(e)));
    }
  });

  group('Modes → Helper picker → battle (ui-spec §4)', () {
    Future<void> fightAct(WidgetTester tester) async {
      await tester.tap(find.byKey(const ValueKey('modes_act_1_2')));
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('modes_fight')));
      await settle(tester);
    }

    testWidgets('helpers unlocked: the picker comes before the act; '
        '"No helper" starts it, closing goes back to Modes', (tester) async {
      final g = await pumpHome(tester);
      expect(g.unlocked('helper'), isTrue);
      await tester.tap(find.byKey(const ValueKey('home-nav-modes')));
      await settle(tester);
      expect(find.byType(ModesScreen), findsOneWidget);
      await fightAct(tester);
      expect(find.byType(HelperPickerCard), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('helper.close')));
      await settle(tester);
      expect(find.byType(HelperPickerCard), findsNothing);
      expect(find.byType(ModesScreen), findsOneWidget);

      await fightAct(tester);
      await tester.tap(find.byKey(const ValueKey('helper.none')));
      await settle(tester);
      expect(find.byType(HelperPickerCard), findsNothing);
      expect(find.byType(ModesScreen), findsNothing);
      expect((g.s.chapter, g.s.act), (1, 2));
    });

    testWidgets('helpers locked: Fight starts the act straight away', (
      tester,
    ) async {
      final g = await pumpHome(tester, level: 1);
      await tester.tap(find.byKey(const ValueKey('home-nav-modes')));
      await settle(tester);
      await fightAct(tester);
      expect(find.byType(HelperPickerCard), findsNothing);
      expect(find.byType(ModesScreen), findsNothing);
      expect((g.s.chapter, g.s.act), (1, 2));
    });
  });
}

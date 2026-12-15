import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/app.dart';
import 'package:pantheon_legends/core/boot.dart';
import 'package:pantheon_legends/save/player_save.dart';
import 'package:pantheon_legends/state/game.dart';
import 'package:pantheon_legends/ui/home_screen.dart';
import 'package:pantheon_legends/ui/squad_screen.dart';
import 'package:pantheon_legends/ui/summon_screen.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart' show Slot;

void main() {
  late Content content;
  late Strings t;

  setUpAll(() async {
    content = await Content.load((f) => File('assets/data/$f').readAsString());
    t = await Strings.load();
  });

  Future<GameModel> pumpApp(
    WidgetTester tester,
    Widget home, {
    PlayerSave? save,
  }) async {
    await tester.binding.setSurfaceSize(const Size(1920, 1080));
    final g = GameModel(
      content: content,
      store: MemorySaveStore(),
      save: save ?? PlayerSave(),
      random: math.Random(3),
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          gameProvider.overrideWithValue(g),
          stringsProvider.overrideWithValue(t),
        ],
        child: PantheonLegendsApp(home: home),
      ),
    );
    await tester.pump();
    return g;
  }

  testWidgets('Summon: tutorial x10 reveals one by one, then results', (
    tester,
  ) async {
    final save = PlayerSave()
      ..tutorial = TutorialStep.x10
      ..offerings = content.gacha.price.offeringsPerSummon * 10;
    final g = await pumpApp(tester, const SummonScreen(), save: save);

    expect(find.text(t('summon.x10').toUpperCase()), findsOneWidget);
    expect(find.text(t('ftue.summon.x10')), findsOneWidget);
    await tester.tap(find.text(t('summon.x10').toUpperCase()));
    await tester.pump();

    expect(g.s.roster, hasLength(10));
    for (var i = 0; i < 10; i++) {
      expect(
        find.text(t('summon.reveal.counter', {'n': i + 1, 'total': 10})),
        findsOneWidget,
      );
      await tester.tap(find.text(t('summon.reveal.tap').toUpperCase()));
      await tester.pump();
    }
    expect(find.text(t('summon.results.title').toUpperCase()), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Squad: Equip Best fills four slots and enables Fight', (
    tester,
  ) async {
    final save = PlayerSave()..tutorial = TutorialStep.equipBest;
    final g = await pumpApp(tester, const SquadScreen(), save: save);
    g.s.offerings = g.summonPrice * 10;
    g.tutorialSummon();
    g.s.tutorial = TutorialStep.equipBest;
    await tester.pump();

    await tester.tap(find.text(t('squad.equip_best').toUpperCase()));
    await tester.pump();
    expect(g.s.squad, hasLength(4));
    expect(g.s.tutorial, TutorialStep.fight);
    expect(find.text(t('ftue.squad.rows')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'Home: after the cold open, the x10 Offerings and the Summon hint (T3)',
    (tester) async {
      final g = await pumpApp(
        tester,
        const HomeScreen(),
        save: PlayerSave()..tutorial = TutorialStep.summon,
      );
      await tester.pump(const Duration(milliseconds: 100));
      expect(g.s.tutorial, TutorialStep.x10);
      expect(g.s.offerings, g.summonPrice * content.gacha.price.buttons[1]);
      expect(find.text(t('ftue.summon.open')), findsOneWidget);
      expect(find.text(t('home.nav.summon').toUpperCase()), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('Home: tapping a ready God shows the Living Frieze (GDD §4.8)', (
    tester,
  ) async {
    final save = PlayerSave()..tutorial = TutorialStep.done;
    final g = await pumpApp(tester, const SizedBox(), save: save);
    g.s.roster.add(OwnedUnit(iid: 1, unitId: 'zeus', level: 20));
    g.s.squad[Slot.fl] = 1;
    g.s.nextIid = 2;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          gameProvider.overrideWithValue(g),
          stringsProvider.overrideWithValue(t),
        ],
        child: const PantheonLegendsApp(home: HomeScreen()),
      ),
    );
    final tap = find.text(t('home.tap_ult').toUpperCase());
    for (var i = 0; i < 600 && tap.evaluate().isEmpty; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(tap, findsOneWidget, reason: 'Zeus never filled his Energy');
    await tester.tap(tap);
    // The ultimate pause (0.4 s, handoff-check Q63) comes first, then the
    // banner.
    for (var i = 0; i < 9; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(find.text(t('skill.zeus.ult.name').toUpperCase()), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Home: a squad runs Act 1-1 in the battle view', (tester) async {
    final save = PlayerSave()
      ..tutorial = TutorialStep.done
      ..offerings = content.gacha.price.offeringsPerSummon * 10;
    final g = await pumpApp(tester, const SizedBox(), save: save);
    g.summon(10);
    g.equipBestSquad();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          gameProvider.overrideWithValue(g),
          stringsProvider.overrideWithValue(t),
        ],
        child: const PantheonLegendsApp(home: HomeScreen()),
      ),
    );
    for (var i = 0; i < 60; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(
      find.text(
        t('home.wave', {'wave': 1, 'total': g.currentStage().waves.length}),
      ),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });
}

import 'dart:convert';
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
import 'package:pantheon_legends/ui/cold_open_screen.dart';
import 'package:pantheon_legends/ui/comic_screen.dart';
import 'package:pantheon_legends/ui/home_screen.dart';
import 'package:pantheon_legends/ui/title_screen.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';

/// ftue §3 T0–T2c and T6–T8: title, age, cold open, prologue panels, and
/// the end of the tutorial.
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

  group('save', () {
    test('a new save starts at the age screen (T1)', () {
      expect(PlayerSave().tutorial, TutorialStep.age);
    });

    test('birth year, last seen and the offline flag round-trip', () {
      final s = PlayerSave()
        ..birthYear = 2001
        ..lastSeenMs = 12345
        ..offlineClaimed = true;
      final back = PlayerSave.fromJson(
        jsonDecode(jsonEncode(s.toJson())) as Map<String, dynamic>,
      );
      expect(back.birthYear, 2001);
      expect(back.lastSeenMs, 12345);
      expect(back.offlineClaimed, isTrue);
    });

    test('older saves (no new fields, old step names) still load', () {
      final j = PlayerSave().toJson()
        ..remove('birthYear')
        ..remove('lastSeenMs')
        ..remove('offlineClaimed')
        ..['tutorial'] = 'battle';
      final back = PlayerSave.fromJson(
        jsonDecode(jsonEncode(j)) as Map<String, dynamic>,
      );
      expect(back.tutorial, TutorialStep.battle);
      expect(back.birthYear, isNull);
      expect(back.lastSeenMs, 0);
    });
  });

  group('game model', () {
    GameModel model([PlayerSave? s]) => GameModel(
      content: content,
      store: MemorySaveStore(),
      save: s ?? PlayerSave(),
      random: math.Random(1),
    );

    test('the age answer moves on to the cold open', () {
      final g = model()..setBirthYear(2000);
      expect(g.s.birthYear, 2000);
      expect(g.s.tutorial, TutorialStep.coldOpen);
    });

    test('under 13 by birth year; unknown counts as under 13', () {
      final now = DateTime(2026, 12, 14);
      expect(model().isUnder13(now), isTrue);
      expect((model()..s.birthYear = 2014).isUnder13(now), isTrue);
      expect((model()..s.birthYear = 2013).isUnder13(now), isFalse);
    });

    test('finishing the cold open goes to T3; the tutorial end turns on '
        'Auto-Next (T8)', () {
      final g = model(PlayerSave()..tutorial = TutorialStep.coldOpen)
        ..finishColdOpen();
      expect(g.s.tutorial, TutorialStep.summon);
      g
        ..s.tutorial = TutorialStep.levelUp
        ..finishTutorial();
      expect(g.s.tutorial, TutorialStep.done);
      expect(g.s.autoNext, isTrue);
    });
  });

  group('title', () {
    test('first launch → age, cold open replays, later → Home', () {
      expect(TitleScreen.nextFor(TutorialStep.age), isA<AgeScreen>());
      expect(TitleScreen.nextFor(TutorialStep.coldOpen), isA<ColdOpenScreen>());
      expect(TitleScreen.nextFor(TutorialStep.summon), isA<HomeScreen>());
      expect(TitleScreen.nextFor(TutorialStep.done), isA<HomeScreen>());
    });

    testWidgets('shows Tap to start, a tip and the corner buttons', (
      tester,
    ) async {
      await pumpApp(tester, const TitleScreen(version: '0.1.0'));
      expect(find.text(t('boot.tap_start').toUpperCase()), findsOneWidget);
      expect(find.textContaining(t('boot.tip', {'tip': ''})), findsOneWidget);
      for (final k in ['boot.notices', 'boot.account', 'boot.repair']) {
        expect(find.text(t(k)), findsOneWidget);
      }
      expect(tester.takeException(), isNull);
    });

    testWidgets('a tap on a new save opens the age screen', (tester) async {
      await pumpApp(tester, const TitleScreen());
      await tester.tap(find.text(t('boot.tap_start').toUpperCase()));
      await tester.pumpAndSettle();
      expect(find.byType(AgeScreen), findsOneWidget);
    });
  });

  group('age (T1)', () {
    testWidgets('the wheel starts blank and Continue waits for a year', (
      tester,
    ) async {
      final g = await pumpApp(tester, AgeScreen(now: DateTime(2026, 12, 14)));
      expect(find.text(t('age.placeholder')), findsOneWidget);
      expect(find.text(t('age.continue_hint')), findsOneWidget);

      await tester.tap(find.text(t('age.continue').toUpperCase()));
      await tester.pump();
      expect(g.s.birthYear, isNull, reason: 'disabled until a year is picked');

      // One row down from the blank row is the 50-years-ago year.
      await tester.drag(
        find.byKey(const ValueKey('age.wheel')),
        const Offset(0, -66),
      );
      await tester.pumpAndSettle();
      expect(find.text(t('age.continue_hint')), findsNothing);
      await tester.tap(find.text(t('age.continue').toUpperCase()));
      await tester.pump();
      expect(g.s.birthYear, isNotNull);
      expect(g.s.tutorial, TutorialStep.coldOpen);
    });
  });

  group('cold open (T2)', () {
    test('the squad and rules come from stages.tutorial.cold_open', () {
      final co = content.stages.tutorial.coldOpen;
      final sq = coldOpenSquad(content);
      expect(sq.units, hasLength(co.squad.units.length));
      final stage = StageSpec.coldOpen(content);
      expect(stage.rules.alliesInvulnerable, co.rules.alliesInvulnerable);
      expect(stage.waves, hasLength(co.waves.length));
    });

    test('the allies cannot lose and the waves end in a win', () {
      final sim = BattleSim(
        content: content,
        squad: coldOpenSquad(content),
        stage: StageSpec.coldOpen(content),
        seed: battleSeed('local', 'tutorial', 'cold_open', 0),
        auto: false,
      );
      for (var i = 0; i < 4000 && sim.result == null; i++) {
        sim.advance(const Duration(milliseconds: 50));
        if (i % 20 == 0) {
          for (final a in sim.squadUnits) {
            if (a.energy >= 10000 && a.slot != null) sim.tapUltimate(a.slot!);
          }
        }
        expect(sim.squadUnits.every((a) => a.alive), isTrue);
      }
      expect(sim.result?.outcome, RunOutcome.win);
    });

    test('the Tiamat timeline: dim, shake, rise, flash, then the panels', () {
      final steps = content.stages.tutorial.coldOpen.tiamatRise;
      expect(RiseState.at(steps, 0).dim, 0);
      final mid = RiseState.at(steps, 1.0);
      expect(mid.dim, greaterThan(0));
      expect(mid.shakePx, greaterThan(0));
      expect(mid.bossRise, isNotNull);
      final flashAt = (steps.firstWhere((s) => s['do'] == 'flash')['t'] as num)
          .toDouble();
      expect(RiseState.at(steps, flashAt).flash, closeTo(1, 1e-9));
      expect(RiseState.at(steps, flashAt - 0.01).done, isFalse);
      final goAt = (steps.firstWhere((s) => s['do'] == 'go')['t'] as num)
          .toDouble();
      expect(RiseState.at(steps, goAt).done, isTrue);
    });

    testWidgets('Zeus prompt, tap, Tiamat, three panels, then Home (T3)', (
      tester,
    ) async {
      final g = await pumpApp(
        tester,
        const ColdOpenScreen(),
        save: PlayerSave()..tutorial = TutorialStep.coldOpen,
      );
      final hint = find.text(t('ftue.coldopen.tap_ult'));
      for (var i = 0; i < 1200 && hint.evaluate().isEmpty; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(hint, findsOneWidget, reason: 'T2a prompt in wave 2');
      await tester.tap(find.text(t('home.tap_ult').toUpperCase()));
      await tester.pump();
      expect(hint, findsNothing);

      final panel = find.text(t('panel.prologue.01.caption'));
      for (var i = 0; i < 2400 && panel.evaluate().isEmpty; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(panel, findsOneWidget, reason: 'T2c panels after Tiamat');
      expect(g.s.tutorial, TutorialStep.coldOpen, reason: 'replays until T2c');
      await tester.pump(const Duration(seconds: 1)); // fade in
      for (var i = 0; i < 3; i++) {
        expect(find.text('${i + 1} / 3'), findsOneWidget, reason: 'panel $i');
        await tester.tapAt(tester.getCenter(find.byType(ComicScreen)));
        await tester.pump(const Duration(milliseconds: 600));
      }
      await tester.pump(const Duration(seconds: 1));
      expect(
        g.s.tutorial.index,
        greaterThanOrEqualTo(TutorialStep.summon.index),
      );
      expect(find.byType(HomeScreen), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  group('comics', () {
    testWidgets('tapping advances the panels, then calls done', (tester) async {
      var done = 0;
      await pumpApp(
        tester,
        ComicScreen(
          panels: const ['panel.prologue.01', 'panel.prologue.02'],
          onDone: (_) => done++,
        ),
      );
      expect(find.text('1 / 2'), findsOneWidget);
      await tester.tapAt(tester.getCenter(find.byType(ComicScreen)));
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('2 / 2'), findsOneWidget);
      await tester.tapAt(tester.getCenter(find.byType(ComicScreen)));
      await tester.pump();
      expect(done, 1);
    });

    test('every cold-open panel has art and a caption or speech line', () {
      final go = content.stages.tutorial.coldOpen.tiamatRise.firstWhere(
        (s) => s['do'] == 'go',
      );
      for (final id in (go['panels'] as List).cast<String>()) {
        final art = ComicScreen.artFor(id).replaceFirst('assets/', '');
        expect(
          File('../planning/assets/$art').existsSync(),
          isTrue,
          reason: art,
        );
        expect(t.has('$id.caption') || t.has('$id.speech'), isTrue);
      }
    });
  });
}

// M5 Modes: Story / Infinite / Legends tabs (ui-spec §6.2) and the local
// Infinite and Legend rules over the save (GDD §9.2–§9.3, ftue §4).
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/app.dart';
import 'package:pantheon_legends/core/boot.dart';
import 'package:pantheon_legends/save/player_save.dart';
import 'package:pantheon_legends/state/game.dart';
import 'package:pantheon_legends/state/game_modes.dart';
import 'package:pantheon_legends/ui/modes_screen.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';

void main() {
  late Content content;
  late Strings t;

  setUpAll(() async {
    content = await Content.load((f) => File('assets/data/$f').readAsString());
    t = await Strings.load();
  });

  PlayerSave save({bool othrysCleared = false}) => PlayerSave()
    ..tutorial = TutorialStep.done
    ..chapter = othrysCleared ? 2 : 1
    ..act = othrysCleared ? 1 : 3
    ..clearedChapter = 1
    ..clearedAct = othrysCleared ? 10 : 2;

  GameModel model(PlayerSave s) => GameModel(
    content: content,
    store: MemorySaveStore(),
    save: s,
    random: math.Random(3),
  );

  RunResult result({
    required RunOutcome outcome,
    required int waves,
    Map<String, int> kills = const {'regular': 0, 'elite': 0, 'boss': 0},
  }) => RunResult(
    outcome: outcome,
    wavesCleared: waves,
    ticks: 100,
    damageByUnit: const {},
    kills: kills,
    revivesUsed: 0,
  );

  final day1 = DateTime.utc(2026, 12, 14, 10);
  final day2 = DateTime.utc(2026, 12, 15, 10);

  group('gates', () {
    test('Infinite and Legends stay locked until Othrys is cleared', () {
      final g = model(save());
      final p = ModesProgress();
      expect(g.infiniteOpen(1), isFalse);
      expect(g.legendUnlocked(1), isFalse);
      expect(g.startInfinite(1), isNull);
      expect(g.startLegend(p, 'legend_thermopylae_1', now: day1), isNull);
    });

    test('Othrys clear opens Infinite at once; Legends after the first '
        'Infinite run ends (ftue §4)', () {
      final g = model(save(othrysCleared: true));
      final p = ModesProgress();
      expect(g.infiniteOpen(1), isTrue);
      expect(g.legendUnlocked(1), isTrue);
      expect(g.legendOpen(p, 1), isFalse);
      g.payInfiniteRun(
        p,
        1,
        result(outcome: RunOutcome.wipe, waves: 3),
        now: day1,
      );
      expect(g.legendOpen(p, 1), isTrue);
    });

    test('…or at the next session after Infinite opened', () {
      final g = model(save(othrysCleared: true));
      final p = ModesProgress();
      g.modesSessionStart(p);
      expect(g.legendOpen(p, 1), isTrue);
      final locked = model(save());
      final q = ModesProgress();
      locked.modesSessionStart(q);
      expect(q.sessionSinceInfinite, isFalse);
    });

    test('a line opens stage by stage', () {
      final g = model(save(othrysCleared: true));
      final p = ModesProgress()..sessionSinceInfinite = true;
      final st = g.modeRewards.legendStagesOf(1);
      expect(g.legendStageOpen(p, st[0]), isTrue);
      expect(g.legendStageOpen(p, st[1]), isFalse);
      expect(g.legendStageOpen(p, st[5]), isTrue); // Nemea 1
      p.legendCleared.add(st[0].id);
      expect(g.legendStageOpen(p, st[1]), isTrue);
    });
  });

  group('Infinite pay', () {
    test('per-wave Offerings, Gold, XP Scrolls; best wave; milestones', () {
      final g = model(save(othrysCleared: true));
      final p = ModesProgress();
      final before = (g.s.offerings, g.s.gold, g.s.xpScrolls, g.s.runIndex);
      final pay = g.modeRewards.infiniteRun(
        1,
        wavesCleared: 23,
        previousBest: 0,
      );
      final r = g.payInfiniteRun(
        p,
        1,
        result(outcome: RunOutcome.wipe, waves: 23),
        now: day1,
      );
      expect(r.waves, 23);
      expect(r.newBest, isTrue);
      expect(p.infiniteBest[1], 23);
      expect(r.offerings, pay.farmedOfferings + pay.milestoneOfferings);
      expect(g.s.offerings - before.$1, r.offerings);
      expect(g.s.gold - before.$2, pay.gold);
      expect(
        g.s.xpScrolls - before.$3,
        (pay.xp / content.economy.xpGold.xpScroll).floor(),
      );
      expect(g.s.runIndex, before.$4 + 1);
      expect(p.dust, 2 * content.economy.dust.infiniteBossFirst);
      expect(
        p.relics['greek'],
        2 * content.economy.relics.infiniteFirstMilestone,
      );
      expect(
        p.fateThreads,
        2 * content.economy.fateThreads.infiniteFirstMilestone,
      );
      expect(p.infiniteRunsEnded, 1);
      // Farmed Offerings count toward the daily cap; milestones don't.
      expect(g.s.offeringsToday, pay.farmedOfferings);
    });

    test('a shorter run keeps the best wave; repeat milestones pay the '
        'repeat amounts under their daily caps', () {
      final g = model(save(othrysCleared: true));
      final p = ModesProgress()..infiniteBest[1] = 50;
      final r = g.payInfiniteRun(
        p,
        1,
        result(outcome: RunOutcome.wipe, waves: 30),
        now: day1,
      );
      expect(r.newBest, isFalse);
      expect(p.infiniteBest[1], 50);
      expect(r.dust, 3 * content.economy.dust.infiniteBossRepeat);
      expect(r.relics, 3 * content.economy.relics.infiniteRepeatMilestone);
      // At the cap, repeats pay nothing more today, and again tomorrow.
      p.dustToday = content.economy.dust.dailyCap;
      p.relicsToday['greek'] = content.economy.relics.dailyCapPerMyth;
      final r2 = g.payInfiniteRun(
        p,
        1,
        result(outcome: RunOutcome.wipe, waves: 30),
        now: day1,
      );
      expect(r2.dust, 0);
      expect(r2.relics, 0);
      final r3 = g.payInfiniteRun(
        p,
        1,
        result(outcome: RunOutcome.wipe, waves: 30),
        now: day2,
      );
      expect(r3.dust, 3 * content.economy.dust.infiniteBossRepeat);
    });

    test('farmed Offerings stop at the daily cap', () {
      final g = model(save(othrysCleared: true));
      final p = ModesProgress()..infiniteBest[1] = 100;
      final cap = g.rewards.dailyCap(g.s.chaptersCleared());
      g.s
        ..offeringsDay = modesDay(day1)
        ..offeringsToday = cap;
      final r = g.payInfiniteRun(
        p,
        1,
        result(outcome: RunOutcome.wipe, waves: 20),
        now: day1,
      );
      expect(r.offerings, 0);
    });

    test('Summoner XP for kills', () {
      final g = model(save(othrysCleared: true));
      final xp = g.s.summonerXp;
      g.payInfiniteRun(
        ModesProgress(),
        1,
        result(
          outcome: RunOutcome.wipe,
          waves: 2,
          kills: const {'regular': 8, 'elite': 0, 'boss': 0},
        ),
        now: day1,
      );
      final lv = g.rewards.addSummonerXp(
        1,
        xp,
        g.rewards.summonerXpForKills(const {'regular': 8}),
      );
      expect(g.s.summonerLevel, lv.level);
      expect(g.s.summonerXp, lv.xp);
    });
  });

  group('Legend Stages', () {
    test('5 attempts per line per day, used at start, reset next day', () {
      final g = model(save(othrysCleared: true));
      final p = ModesProgress()..sessionSinceInfinite = true;
      const id = 'legend_thermopylae_1';
      final per = content.stages.legend.attemptsPerDay;
      for (var i = 0; i < per; i++) {
        final run = g.startLegend(p, id, now: day1);
        expect(run, isNotNull);
        expect(run!.kind, ModeKind.legend);
        expect(run.stage.id, id);
        expect(run.seedMode, 'legend');
      }
      expect(g.legendAttemptsLeft(p, 'hoplite', now: day1), 0);
      expect(g.startLegend(p, id, now: day1), isNull);
      // The other line has its own attempts.
      expect(g.startLegend(p, 'legend_nemea_1', now: day1), isNotNull);
      expect(g.legendAttemptsLeft(p, 'hoplite', now: day2), per);
      expect(g.startLegend(p, id, now: day2), isNotNull);
    });

    test('first clear pays first-clear Crests and Fate Threads, replay the '
        'replay Crests; a wipe pays no stage reward', () {
      final g = model(save(othrysCleared: true));
      final p = ModesProgress()..sessionSinceInfinite = true;
      const id = 'legend_thermopylae_3';
      final st = g.modeRewards.legendStage(id);
      expect(
        g.payLegendRun(p, id, result(outcome: RunOutcome.wipe, waves: 4)),
        isNull,
      );
      expect(p.crests['hoplite'], isNull);
      final off0 = g.s.offerings;
      final first = g.payLegendRun(
        p,
        id,
        result(outcome: RunOutcome.win, waves: 10),
        now: day1,
      )!;
      expect(first.firstClear, isTrue);
      expect(first.crests, content.economy.crests.firstClear[st.stage - 1]);
      expect(first.fateThreads, content.economy.fateThreads.legendFirstClear);
      expect(first.offerings, g.rewards.legendOfferings(st.d.toDouble()));
      expect(g.s.offerings - off0, first.offerings);
      final again = g.payLegendRun(
        p,
        id,
        result(outcome: RunOutcome.win, waves: 10),
        now: day1,
      )!;
      expect(again.firstClear, isFalse);
      expect(again.crests, content.economy.crests.replay[st.stage - 1]);
      expect(p.crests['hoplite'], first.crests + again.crests);
      expect(p.legendCleared, contains(id));
    });
  });

  test('ModesProgress JSON round trip', () {
    final p = ModesProgress()
      ..infiniteBest[1] = 42
      ..infiniteRunsEnded = 3
      ..sessionSinceInfinite = true
      ..legendCleared.add('legend_nemea_1')
      ..legendAttempts['heracles'] = 2
      ..attemptsDay = '2026-12-14'
      ..crests['heracles'] = 5
      ..dust = 11
      ..relics['greek'] = 6
      ..fateThreads = 3
      ..dustToday = 1
      ..relicsToday['greek'] = 1
      ..capsDay = '2026-12-14';
    final q = ModesProgress.fromJson(p.toJson());
    expect(q.toJson(), p.toJson());
    expect(ModesProgress.fromJson(null).toJson(), ModesProgress().toJson());
  });

  // ------------------------------------------------------------ widgets

  Future<(GameModel, ModesProgress, List<Object?>)> pumpModes(
    WidgetTester tester,
    PlayerSave s, {
    ModesProgress? progress,
  }) async {
    await tester.binding.setSurfaceSize(const Size(1920, 1080));
    final g = model(s);
    final p = progress ?? ModesProgress();
    final popped = <Object?>[];
    late BuildContext ctx;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          gameProvider.overrideWithValue(g),
          stringsProvider.overrideWithValue(t),
          modesProgressProvider.overrideWithValue(p),
        ],
        child: PantheonLegendsApp(
          home: Builder(
            builder: (context) {
              ctx = context;
              return const SizedBox.expand();
            },
          ),
        ),
      ),
    );
    Navigator.of(ctx)
        .push<Object?>(MaterialPageRoute(builder: (_) => const ModesScreen()))
        .then(popped.add);
    await tester.pumpAndSettle();
    return (g, p, popped);
  }

  testWidgets('Story tab: acts listed, Fight on the next act pops true', (
    tester,
  ) async {
    final (g, _, popped) = await pumpModes(tester, save());
    expect(find.byType(ModesScreen), findsOneWidget);
    expect(find.text(t('act.1.3')), findsWidgets);
    await tester.tap(find.byKey(const ValueKey('modes_act_1_2')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('modes_fight')));
    await tester.pumpAndSettle();
    expect(popped.single, isTrue);
    expect((g.s.chapter, g.s.act), (1, 2));
    expect(tester.takeException(), isNull);
  });

  testWidgets('locked Infinite and Legends tabs show the unlock condition', (
    tester,
  ) async {
    await pumpModes(tester, save());
    // The Chapter 2 card already shows "Clear Othrys"; the toast adds one.
    final cond = find.text(
      t('unlock_cond.chapter', {'place': t('chapter.1.short')}),
    );
    final before = cond.evaluate().length;
    await tester.tap(find.byKey(const ValueKey('modes_tab_infinite')));
    await tester.pump();
    expect(cond.evaluate().length, before + 1);
    // Still on Story.
    expect(find.byKey(const ValueKey('modes_act_1_1')), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
  });

  testWidgets('Infinite tab: Fight pops an Infinite ModeRun', (tester) async {
    final (_, _, popped) = await pumpModes(
      tester,
      save(othrysCleared: true),
      progress: ModesProgress()..infiniteBest[1] = 12,
    );
    await tester.tap(find.byKey(const ValueKey('modes_tab_infinite')));
    await tester.pump();
    expect(
      find.text(t('modes.infinite_best', {'n': 12}).toUpperCase()),
      findsWidgets,
    );
    expect(find.byKey(const ValueKey('modes_milestone_20')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('modes_fight')));
    await tester.pumpAndSettle();
    final run = popped.single! as ModeRun;
    expect(run.kind, ModeKind.infinite);
    expect(run.stage.id, 'infinite_1');
    expect(run.stage.isEndless, isTrue);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Legends tab: locked before the first Infinite run, then '
      'Fight pops a Legend ModeRun and uses an attempt', (tester) async {
    final p = ModesProgress();
    final (g, _, popped) = await pumpModes(
      tester,
      save(othrysCleared: true),
      progress: p,
    );
    await tester.tap(find.byKey(const ValueKey('modes_tab_legends')));
    await tester.pump();
    expect(
      find.byKey(const ValueKey('modes_legend_legend_thermopylae_1')),
      findsNothing,
    );
    await tester.pump(const Duration(seconds: 3));

    p.infiniteRunsEnded = 1;
    await tester.tap(find.byKey(const ValueKey('modes_tab_legends')));
    await tester.pump();
    expect(
      find.byKey(const ValueKey('modes_legend_legend_thermopylae_1')),
      findsOneWidget,
    );
    // Stage 2 is locked: Fight stays off.
    await tester.tap(
      find.byKey(const ValueKey('modes_legend_legend_thermopylae_2')),
    );
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('modes_fight')));
    await tester.pump();
    expect(popped, isEmpty);
    await tester.tap(find.byKey(const ValueKey('modes_legend_legend_nemea_1')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('modes_fight')));
    await tester.pumpAndSettle();
    final run = popped.single! as ModeRun;
    expect(run.kind, ModeKind.legend);
    expect(run.legendStageId, 'legend_nemea_1');
    expect(
      g.legendAttemptsLeft(p, 'heracles'),
      content.stages.legend.attemptsPerDay - 1,
    );
    expect(tester.takeException(), isNull);
  });
}

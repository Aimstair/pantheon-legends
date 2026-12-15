// Summon flow (ui-spec §6.6, GDD §6 summons, ftue §3 T3a/T3b): reveal order,
// rare-pull cutscenes, results layouts, locked Summon Skip and the tutorial
// constraints.
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/app.dart';
import 'package:pantheon_legends/core/boot.dart';
import 'package:pantheon_legends/save/player_save.dart';
import 'package:pantheon_legends/state/game.dart';
import 'package:pantheon_legends/ui/kit.dart';
import 'package:pantheon_legends/ui/summon_cutscene.dart';
import 'package:pantheon_legends/ui/summon_reveal.dart';
import 'package:pantheon_legends/ui/summon_screen.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';

void main() {
  late Content content;
  late Strings t;

  setUpAll(() async {
    content = await Content.load((f) => File('assets/data/$f').readAsString());
    t = await Strings.load();
  });

  SummonResult pull(String id, {bool shiny = false, String? action}) {
    final tier = content.unitById[id]!.tier;
    return SummonResult(
      unitId: id,
      tier: tier,
      shiny: shiny,
      byPity: false,
      essence: content.gacha.essence[tier] ?? 0,
      autoAction: action,
    );
  }

  Future<void> pumpBare(WidgetTester tester, Widget child) async {
    await tester.binding.setSurfaceSize(const Size(1920, 1080));
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: child)));
    await tester.pump();
  }

  String counter(int n, int total) =>
      t('summon.reveal.counter', {'n': n, 'total': total});

  group('one-by-one reveal', () {
    testWidgets('one card per pull, tap for next, then finished', (
      tester,
    ) async {
      var finished = 0;
      final pulls = SummonPull.of([
        pull('hoplite'),
        pull('sigurd'),
        pull('heracles'),
        pull('hoplite'),
      ], {});
      await pumpBare(
        tester,
        SummonReveal(
          pulls: pulls,
          content: content,
          t: t,
          hintText: t('ftue.summon.result'),
          onFinished: () => finished++,
        ),
      );
      final names = ['hoplite', 'sigurd', 'heracles', 'hoplite'];
      for (var i = 0; i < 4; i++) {
        expect(find.text(counter(i + 1, 4)), findsOneWidget);
        expect(
          find.text(t('unit.${names[i]}.name').toUpperCase()),
          findsOneWidget,
        );
        // NEW only on the first copy of a unit.
        expect(
          find.byKey(const ValueKey('reveal_new')),
          i == 3 ? findsNothing : findsOneWidget,
        );
        // Pythia's Demigod hint shows in the Demigod's turn only (T3b).
        expect(
          find.text(t('ftue.summon.result')),
          names[i] == 'heracles' ? findsOneWidget : findsNothing,
        );
        expect(finished, 0);
        await tester.tap(find.text(t('summon.reveal.tap').toUpperCase()));
        await tester.pump();
      }
      expect(finished, 1);
      expect(tester.takeException(), isNull);
    });

    testWidgets('Summon Skip shows locked and does not skip', (tester) async {
      var locked = 0;
      var finished = 0;
      await pumpBare(
        tester,
        SummonReveal(
          pulls: SummonPull.of([pull('hoplite'), pull('sigurd')], {}),
          content: content,
          t: t,
          onSkipLocked: () => locked++,
          onFinished: () => finished++,
        ),
      );
      expect(
        find.text(t('summon.reveal.skip_locked').toUpperCase()),
        findsOneWidget,
      );
      expect(find.byType(PixLock), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('skip_locked')));
      await tester.pump();
      expect(locked, 1);
      expect(finished, 0);
      expect(find.text(counter(1, 2)), findsOneWidget);
    });

    testWidgets('consumed copies get their stamp on the card', (tester) async {
      await pumpBare(
        tester,
        SummonReveal(
          pulls: SummonPull.of(
            [
              pull('hoplite', action: 'fed'),
              pull('medjay', action: 'released'),
            ],
            {'hoplite', 'medjay'},
          ),
          content: content,
          t: t,
          onFinished: () {},
        ),
      );
      expect(find.byKey(const ValueKey('stamp_fed')), findsOneWidget);
      expect(
        find.text(t('summon.reveal.stamp_fed').toUpperCase()),
        findsOneWidget,
      );
      await tester.tap(find.byType(SummonReveal));
      await tester.pump();
      expect(find.byKey(const ValueKey('stamp_released')), findsOneWidget);
      expect(
        find.text(
          t('summon.reveal.stamp_released_sub', {
            'n': content.gacha.essence[1]!,
          }),
        ),
        findsOneWidget,
      );
    });
  });

  group('rare-pull cutscenes', () {
    testWidgets('a God plays its cutscene in its turn, Demigods do not', (
      tester,
    ) async {
      var finished = 0;
      await pumpBare(
        tester,
        SummonReveal(
          pulls: SummonPull.of([
            pull('heracles'),
            pull('zeus'),
            pull('hoplite'),
          ], {}),
          content: content,
          t: t,
          onFinished: () => finished++,
        ),
      );
      expect(content.gacha.cutscenes.tiers, containsAll([4, 5]));
      expect(find.byType(SummonCutscene), findsNothing);
      await tester.tap(find.byType(SummonReveal));
      await tester.pump();
      expect(find.byType(SummonCutscene), findsOneWidget);
      expect(find.text(counter(2, 3)), findsNothing);

      // No skip in the first skip_after_s seconds.
      await tester.pump(const Duration(milliseconds: 500));
      await tester.tap(find.byType(SummonCutscene));
      await tester.pump();
      final cs = tester.state<SummonCutsceneState>(find.byType(SummonCutscene));
      expect(cs.atPlate, isFalse);
      expect(cs.primordial, isFalse);

      // After it, a tap jumps to the name plate.
      await tester.pump(
        Duration(
          milliseconds: (content.gacha.cutscenes.skipAfterS * 1000).round(),
        ),
      );
      await tester.tap(find.byType(SummonCutscene));
      await tester.pump();
      expect(cs.atPlate, isTrue);
      expect(find.text(t('summon.cut.god').toUpperCase()), findsOneWidget);
      expect(find.text(t('unit.zeus.title')), findsOneWidget);
      expect(find.text(t('unit.zeus.name').toUpperCase()), findsOneWidget);
      expect(find.byType(SummonCutscene), findsOneWidget);

      // Another tap continues to the next pull.
      await tester.tap(find.byType(SummonCutscene));
      await tester.pump();
      expect(find.byType(SummonCutscene), findsNothing);
      expect(find.text(counter(3, 3)), findsOneWidget);
      expect(finished, 0);
      expect(tester.takeException(), isNull);
    });

    testWidgets('a God reaches its plate on its own in about 6 s', (
      tester,
    ) async {
      await pumpBare(
        tester,
        SummonCutscene(
          unit: content.unitById['zeus']!,
          shiny: true,
          t: t,
          skipAfterS: content.gacha.cutscenes.skipAfterS,
          onDone: () {},
        ),
      );
      final cs = tester.state<SummonCutsceneState>(find.byType(SummonCutscene));
      for (var i = 0; i < 70; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(cs.toPlate, SummonCutscene.godToPlate);
      expect(cs.atPlate, isTrue);
      await tester.pump(const Duration(seconds: 3));
      // Shiny plate: "GOD · SHINY", 4 stars.
      expect(
        find.text(
          '${t('summon.cut.god')} · ${t('summon.cut.shiny')}'.toUpperCase(),
        ),
        findsOneWidget,
      );
      expect(find.byType(Kit), findsWidgets);
      expect(tester.takeException(), isNull);
    });

    testWidgets('a Primordial plays the Primordial cutscene (5 stars)', (
      tester,
    ) async {
      var done = 0;
      await pumpBare(
        tester,
        SummonReveal(
          pulls: SummonPull.of([pull('kronos')], {}),
          content: content,
          t: t,
          onFinished: () => done++,
        ),
      );
      final cs = tester.state<SummonCutsceneState>(find.byType(SummonCutscene));
      expect(cs.primordial, isTrue);
      expect(cs.stars, 5);
      expect(cs.toPlate, SummonCutscene.primordialToPlate);
      for (var i = 0; i < 100; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(cs.atPlate, isTrue);
      expect(
        find.text(t('summon.cut.primordial').toUpperCase()),
        findsOneWidget,
      );
      await tester.tap(find.byType(SummonCutscene));
      await tester.pump();
      expect(done, 1);
      expect(tester.takeException(), isNull);
    });
  });

  group('results', () {
    test('sort: kept first (rarest, shiny, new), then fed, then released', () {
      final pulls = SummonPull.of(
        [
          pull('hoplite', action: 'released'),
          pull('odysseus', action: 'fed'),
          pull('hoplite'),
          pull('sigurd'),
          pull('shieldmaiden', shiny: true),
          pull('heracles'),
          pull('medjay', action: 'fed'),
        ],
        {'hoplite'},
      );
      expect(SummonPull.sorted(pulls).map((p) => p.unitId).toList(), [
        'heracles',
        'sigurd',
        'shieldmaiden',
        'hoplite',
        'odysseus',
        'medjay',
        'hoplite',
      ]);
    });

    testWidgets('x10: 5 × 2 grid, NEW / fed / released badges, summary', (
      tester,
    ) async {
      final res = [
        pull('heracles'),
        pull('sigurd'),
        pull('enkidu'),
        pull('odysseus', action: 'fed'),
        pull('hoplite', action: 'fed'),
        pull('hoplite', action: 'fed'),
        pull('shieldmaiden', action: 'released'),
        pull('medjay', action: 'released'),
        pull('priestess', action: 'released'),
        pull('shieldmaiden', action: 'released'),
      ];
      var done = 0;
      var again = 0;
      await pumpBare(
        tester,
        SummonResultsView(
          // Auto-release only takes copies of units already owned.
          pulls: SummonPull.of(res, {
            'odysseus',
            'hoplite',
            'shieldmaiden',
            'medjay',
            'priestess',
          }),
          t: t,
          againCost: content.gacha.price.offeringsPerSummon * 10,
          onAgain: () => again++,
          onDone: () => done++,
        ),
      );
      expect(find.byKey(const ValueKey('badge_new')), findsNWidgets(3));
      expect(find.byKey(const ValueKey('badge_fed')), findsNWidgets(3));
      expect(find.byKey(const ValueKey('badge_released')), findsNWidgets(4));
      final ess = 4 * content.gacha.essence[1]!;
      expect(
        find.text(
          t('summon.results.summary', {
            'new': 3,
            'fed': 3,
            'released': 4,
            'essence': ess,
          }),
        ),
        findsOneWidget,
      );
      expect(find.text(t('summon.results.title').toUpperCase()), findsOne);
      // 72 px tiles, five per row, two rows.
      final tiles = find.byWidgetPredicate(
        (w) => w is Kit && w.path.contains('/tile_') && w.width == 72,
      );
      expect(tiles, findsNWidgets(10));
      final ys = tiles
          .evaluate()
          .map((e) => tester.getTopLeft(find.byWidget(e.widget)).dy)
          .toSet();
      expect(ys, hasLength(2));
      await tester.tap(find.byKey(const ValueKey('summon_again')));
      await tester.tap(find.byKey(const ValueKey('summon_done')));
      expect((again, done), (1, 1));
      expect(tester.takeException(), isNull);
    });

    testWidgets(
      'x100: 10 per row of roster-size cards (Q61), scrolls, shiny rim',
      (tester) async {
        final res = [
          pull('zeus'),
          pull('heracles'),
          pull('shieldmaiden', shiny: true),
          for (var i = 0; i < 40; i++) pull('hoplite', action: 'fed'),
          for (var i = 0; i < 57; i++) pull('medjay', action: 'released'),
        ];
        expect(res, hasLength(100));
        await pumpBare(
          tester,
          SummonResultsView(
            pulls: SummonPull.of(res, {'hoplite', 'medjay'}),
            t: t,
            againCost: content.gacha.price.offeringsPerSummon * 100,
            onDone: () {},
          ),
        );
        expect(
          find.text(t('summon.results.title_x100').toUpperCase()),
          findsOne,
        );
        expect(find.byKey(const ValueKey('results_scroll')), findsOneWidget);
        expect(find.byKey(const ValueKey('shiny_rim')), findsOneWidget);
        // Zeus, Heracles and the first (shiny) Shieldmaiden.
        expect(find.byKey(const ValueKey('badge_new')), findsNWidgets(3));
        final tiles = find.byWidgetPredicate(
          // Roster-size cards (Q61) crop the 72 px tile.
          (w) =>
              w is Kit &&
              w.path.contains('/tile_') &&
              w.path.endsWith('_72.png'),
        );
        // Row 1 holds 10 tiles at the same y.
        final firstRowY = tester.getTopLeft(tiles.first).dy;
        final row = tiles.evaluate().where(
          (e) => tester.getTopLeft(find.byWidget(e.widget)).dy == firstRowY,
        );
        expect(row, hasLength(10));
        // Again is off without an onAgain (e.g. tutorial).
        final againBtn = tester.widget<KitButton>(
          find.byKey(const ValueKey('summon_again')),
        );
        expect(againBtn.onTap, isNull);
        await tester.drag(
          find.byKey(const ValueKey('results_scroll')),
          const Offset(0, -300),
        );
        await tester.pump();
        expect(tester.takeException(), isNull);
      },
    );
  });

  group('Summon screen', () {
    Future<GameModel> pumpScreen(WidgetTester tester, PlayerSave save) async {
      await tester.binding.setSurfaceSize(const Size(1920, 1080));
      final g = GameModel(
        content: content,
        store: MemorySaveStore(),
        save: save,
        random: math.Random(5),
      );
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            gameProvider.overrideWithValue(g),
            stringsProvider.overrideWithValue(t),
          ],
          child: const PantheonLegendsApp(home: SummonScreen()),
        ),
      );
      await tester.pump();
      return g;
    }

    KitButton btn(WidgetTester tester, int n) =>
        tester.widget<KitButton>(find.byKey(ValueKey('summon_x$n')));

    testWidgets('T3a: only x10 is active; the reveal has no skip', (
      tester,
    ) async {
      final save = PlayerSave()
        ..tutorial = TutorialStep.x10
        ..summonerLevel = 10
        ..offerings = content.gacha.price.offeringsPerSummon * 1000;
      final g = await pumpScreen(tester, save);
      expect(btn(tester, 1).onTap, isNull);
      expect(btn(tester, 10).onTap, isNotNull);
      expect(btn(tester, 100).onTap, isNull);
      await tester.tap(find.byKey(const ValueKey('summon_x10')));
      await tester.pump();
      expect(g.s.tutorial, TutorialStep.results);
      // Scripted x10: one Demigod, no God or Primordial cutscene.
      expect(
        g.s.roster.where((u) => content.unitById[u.unitId]!.tier == 3),
        hasLength(1),
      );
      var sawHint = false;
      for (var i = 0; i < 10; i++) {
        expect(find.byType(SummonCutscene), findsNothing);
        expect(find.byKey(const ValueKey('skip_locked')), findsOneWidget);
        sawHint |= find.text(t('ftue.summon.result')).evaluate().isNotEmpty;
        // Android back doesn't skip the tutorial reveal.
        await tester.binding.handlePopRoute();
        await tester.pump();
        expect(find.text(counter(i + 1, 10)), findsOneWidget);
        await tester.tap(find.text(t('summon.reveal.tap').toUpperCase()));
        await tester.pump();
      }
      expect(sawHint, isTrue);
      expect(find.byType(SummonResultsView), findsOneWidget);
      expect(
        tester
            .widget<KitButton>(find.byKey(const ValueKey('summon_again')))
            .onTap,
        isNull,
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('x100 unlocks at its Summoner level', (tester) async {
      final lv = content.unlocks.unlocks.firstWhere(
        (u) => u.system == 'summon_x100',
      );
      expect(lv, isNotNull);
      final g = await pumpScreen(
        tester,
        PlayerSave()
          ..tutorial = TutorialStep.done
          ..summonerLevel = 1
          ..offerings = content.gacha.price.offeringsPerSummon * 100,
      );
      expect(btn(tester, 100).onTap, isNull);
      g.s.summonerLevel = g.unlockLevel('summon_x100')!;
      g.notifyListeners();
      await tester.pump();
      expect(btn(tester, 100).onTap, isNotNull);
      expect(btn(tester, 1).onTap, isNotNull);
    });

    testWidgets('x1 → reveal → results → Done back to the banner', (
      tester,
    ) async {
      final g = await pumpScreen(
        tester,
        PlayerSave()
          ..tutorial = TutorialStep.done
          ..offerings = content.gacha.price.offeringsPerSummon * 2,
      );
      await tester.tap(find.byKey(const ValueKey('summon_x1')));
      await tester.pump();
      expect(g.s.roster, hasLength(1));
      // Android back skips the reveal outside the tutorial (ui-spec §5).
      await tester.binding.handlePopRoute();
      await tester.pump();
      expect(find.byType(SummonResultsView), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('summon_again')));
      await tester.pump();
      expect(g.s.roster, hasLength(2));
      expect(find.byType(SummonReveal), findsOneWidget);
      await tester.tap(find.byType(SummonReveal));
      await tester.pump();
      while (find.byType(SummonCutscene).evaluate().isNotEmpty) {
        await tester.pump(const Duration(seconds: 9));
        await tester.tap(find.byType(SummonCutscene));
        await tester.pump();
      }
      await tester.tap(find.byKey(const ValueKey('summon_done')));
      await tester.pump();
      expect(find.byKey(const ValueKey('summon_x1')), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}

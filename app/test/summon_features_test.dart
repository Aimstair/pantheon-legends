// Summon features (GDD §6.1, §6.4; ui-spec §6.4, §6.6; C5 §3): auto-release
// applied to the roster, auto-summon (stops, gating, running reveal),
// Summon Skip behind the season pass, "New units only" cutscenes, and the
// summon haptics.
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/app.dart';
import 'package:pantheon_legends/core/boot.dart';
import 'package:pantheon_legends/core/haptics.dart';
import 'package:pantheon_legends/save/player_save.dart';
import 'package:pantheon_legends/save/summon_settings.dart';
import 'package:pantheon_legends/state/game.dart';
import 'package:pantheon_legends/ui/auto_release_modal.dart';
import 'package:pantheon_legends/ui/auto_summon_modal.dart';
import 'package:pantheon_legends/ui/kit.dart';
import 'package:pantheon_legends/ui/summon_cutscene.dart';
import 'package:pantheon_legends/ui/summon_reveal.dart';
import 'package:pantheon_legends/ui/summon_screen.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';

/// Every draw returns [v]: 0.0002 rolls the first Mortal of the pool (not
/// shiny); 0.9999 rolls a God.
class _Fixed implements math.Random {
  _Fixed(this.v);
  final double v;
  @override
  double nextDouble() => v;
  @override
  int nextInt(int max) => 0;
  @override
  bool nextBool() => false;
}

const _mortal = 0.0002;
const _god = 0.9999;

void main() {
  late Content content;
  late Strings t;

  setUpAll(() async {
    content = await Content.load((f) => File('assets/data/$f').readAsString());
    t = await Strings.load();
  });

  int price() => content.gacha.price.offeringsPerSummon;

  String firstMortal(GameModel g) => SummonRoller(
    content,
    random: () => 0,
    pantheons: g.pantheons,
  ).poolFor(1).first;

  GameModel model(PlayerSave save, {math.Random? random, bool? pass}) =>
      GameModel(
        content: content,
        store: MemorySaveStore(),
        save: save,
        random: random ?? _Fixed(_mortal),
      )..passOverride = pass;

  PlayerSave done({int summons = 10}) => PlayerSave()
    ..tutorial = TutorialStep.done
    ..offerings = price() * summons;

  group('auto-release on the roster (GDD §6.4, C5 §3 steps 7–8)', () {
    test('Feed: the owned copy gets a star and no unit is added', () {
      final g = model(done());
      final m = firstMortal(g);
      g.s.roster.add(OwnedUnit(iid: g.s.nextIid++, unitId: m));
      g.s.summonSettings.autoRelease[1] = AutoReleaseMode.feed;
      final r = g.summon(1).single;
      expect(r.autoAction, 'fed');
      expect(g.s.roster, hasLength(1));
      expect(g.s.roster.single.stars, 1);
      // Every summon gives its tier's Essence; feeding adds none.
      expect(g.s.essence, content.gacha.essence[1]);
    });

    test('Release: Essence twice (summon + release), no unit added', () {
      final g = model(done());
      final m = firstMortal(g);
      g.s.roster.add(OwnedUnit(iid: g.s.nextIid++, unitId: m));
      g.s.summonSettings.autoRelease[1] = AutoReleaseMode.release;
      final r = g.summon(1).single;
      expect(r.autoAction, 'released');
      expect(g.s.roster, hasLength(1));
      expect(g.s.roster.single.stars, 0);
      expect(g.s.essence, 2 * content.gacha.essence[1]!);
    });

    test('A batch keeps the first copy and feeds the rest into it', () {
      final g = model(done());
      g.s.summonSettings.autoRelease[1] = AutoReleaseMode.feed;
      final out = g.summon(3);
      expect(out.map((r) => r.autoAction), [null, 'fed', 'fed']);
      expect(g.s.roster, hasLength(1));
      expect(g.s.roster.single.stars, 2);
    });

    test('Off keeps every copy', () {
      final g = model(done());
      g.summon(3);
      expect(g.s.roster, hasLength(3));
      expect(g.s.essence, 3 * content.gacha.essence[1]!);
    });

    test('settings outside gacha.auto_release.tiers are ignored', () {
      final g = model(done());
      g.s.summonSettings
        ..autoRelease[5] = AutoReleaseMode.release
        ..autoRelease[2] = AutoReleaseMode.feed
        ..includeShinies.addAll({2, 5});
      final s = g.autoReleaseSettings;
      expect(s.modes, {2: AutoReleaseAction.feed});
      expect(s.includeShinies, {2});
    });

    test('the tutorial x10 never auto-releases', () {
      final save = PlayerSave()..tutorial = TutorialStep.summon;
      final g = model(save, random: math.Random(5));
      for (final tier in content.gacha.autoRelease.tiers) {
        g.s.summonSettings.autoRelease[tier] = AutoReleaseMode.release;
      }
      // Own one copy of every unit so nothing would be a first copy.
      for (final u in content.units.units.where((u) => u.summonable)) {
        g.s.roster.add(OwnedUnit(iid: g.s.nextIid++, unitId: u.id));
      }
      final before = g.s.roster.length;
      g.grantTutorialOfferings();
      final out = g.tutorialSummon();
      expect(out.every((r) => r.autoAction == null), isTrue);
      expect(g.s.roster, hasLength(before + out.length));
    });
  });

  group('auto-summon (GDD §6.1, C5 §3 step 2)', () {
    test('rolls one at a time, charged per roll, until Offerings run out', () {
      final g = model(done(summons: 5));
      final out = g.autoSummonRun(const AutoSummonPlan(stops: {'tier_4_plus'}));
      expect(out, hasLength(5));
      expect(g.s.offerings, 0);
      expect(g.autoSummonStep(), isNull);
    });

    test('stops on the pull that hits a stop condition', () {
      final g = model(done(summons: 5), random: _Fixed(_god));
      final out = g.autoSummonRun(const AutoSummonPlan(stops: {'tier_4_plus'}));
      expect(out, hasLength(1));
      expect(out.single.tier, 4);
      expect(g.s.offerings, price() * 4);
    });

    test('the modal offers only data stops that have strings', () {
      final g = model(done());
      final stops = autoSummonStops(g);
      expect(stops, ['tier_4_plus', 'tier_5', 'shiny']);
      for (final id in stops) {
        expect(content.gacha.autoSummon.stops, contains(id));
        expect(t.has(autoSummonStopKeys[id]!), isTrue);
      }
    });
  });

  group('Summon Skip (season pass)', () {
    test('passActive is false until pass purchases exist (M9)', () {
      final g = model(done());
      expect(g.passActive, isFalse);
      expect(g.summonSkipOn, isFalse);
      g.passOverride = true;
      expect(g.summonSkipOn, isTrue, reason: 'summonSkip defaults on');
      g.s.summonSettings.summonSkip = false;
      expect(g.summonSkipOn, isFalse);
    });

    SummonResult res(String id, {bool shiny = false}) {
      final tier = content.unitById[id]!.tier;
      return SummonResult(
        unitId: id,
        tier: tier,
        shiny: shiny,
        byPity: false,
        essence: content.gacha.essence[tier] ?? 0,
      );
    }

    test('rarest cutscene: Primordial over God, shiny over normal, first', () {
      final tiers = content.gacha.cutscenes.tiers;
      SummonPull? pick(List<SummonResult> r, {Set<String> owned = const {}}) =>
          SummonPull.rarestCutscene(SummonPull.of(r, owned), tiers);
      expect(pick([res('heracles'), res('hoplite')]), isNull);
      expect(pick([res('zeus'), res('kronos'), res('thor')])!.unitId, 'kronos');
      expect(
        pick([res('zeus'), res('thor', shiny: true), res('ra')])!.unitId,
        'thor',
      );
      expect(pick([res('thor'), res('zeus')])!.unitId, 'thor');
      // New units only: a duplicate God doesn't play.
      final pulls = SummonPull.of([res('zeus'), res('thor')], {'zeus'});
      expect(
        SummonPull.rarestCutscene(pulls, tiers, newOnly: true)!.unitId,
        'thor',
      );
    });
  });

  group('Summon screen', () {
    Future<GameModel> pumpScreen(WidgetTester tester, GameModel g) async {
      await tester.binding.setSurfaceSize(const Size(1920, 1080));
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

    KitButton btn(WidgetTester tester, String key) =>
        tester.widget<KitButton>(find.byKey(ValueKey(key)));

    testWidgets('Auto unlocks at its Summoner level', (tester) async {
      final g = await pumpScreen(tester, model(done()..summonerLevel = 1));
      expect(btn(tester, 'summon_auto').onTap, isNull);
      g.s.summonerLevel = g.unlockLevel('auto_summon')!;
      g.notifyListeners();
      await tester.pump();
      expect(btn(tester, 'summon_auto').onTap, isNotNull);
    });

    testWidgets('auto-summon: modal, running reveal, Stop, results', (
      tester,
    ) async {
      final save = done(summons: 20)..summonerLevel = 50;
      final g = await pumpScreen(tester, model(save));
      await tester.tap(find.byKey(const ValueKey('summon_auto')));
      await tester.pump();
      expect(find.byType(AutoSummonCard), findsOneWidget);
      expect(find.text(t('summon.auto.stop_god')), findsOneWidget);
      expect(find.text(t('summon.auto.stop_primordial')), findsOneWidget);
      expect(find.text(t('summon.auto.stop_shiny')), findsOneWidget);
      expect(find.text(t('summon.auto.stop_unit')), findsNothing);
      await tester.tap(find.byKey(const ValueKey('auto_stop_tier_4_plus')));
      await tester.pump();
      // Start's two-line label sits inside the button, centred on the face
      // above the 3 px lip (rule 6; found off-centre on the A73).
      final face = tester.getRect(find.byKey(const ValueKey('auto_start')));
      final label = tester.getRect(
        find.byKey(const ValueKey('auto_start_label')),
      );
      expect(
        face.contains(label.topLeft) && face.contains(label.bottomRight),
        isTrue,
      );
      final lip = 3 * face.height / 52; // 52-unit button on a scaled stage
      expect(
        (label.center.dy - (face.top + (face.height - lip) / 2)).abs(),
        lessThanOrEqualTo(1),
      );
      await tester.tap(find.byKey(const ValueKey('auto_start')));
      await tester.pump();
      // One pull rolled and revealed; the counter runs, Stop shows.
      expect(find.byType(SummonReveal), findsOneWidget);
      expect(g.s.offerings, price() * 19);
      expect(find.byKey(const ValueKey('auto_stop')), findsOneWidget);
      expect(find.text(t('summon.auto.running', {'done': 1})), findsOneWidget);
      for (var i = 0; i < 3; i++) {
        await tester.tap(find.byType(SummonReveal));
        await tester.pump();
      }
      expect(g.s.offerings, price() * 16);
      expect(find.text('4'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('auto_stop')));
      await tester.pump();
      expect(find.byType(SummonResultsView), findsOneWidget);
      expect(
        find.text('${t('summon.auto.title')} · 4'.toUpperCase()),
        findsOneWidget,
      );
      expect(find.byKey(const ValueKey('results_scroll')), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('auto-summon ends when the Offerings run out', (tester) async {
      final save = done(summons: 2)..summonerLevel = 50;
      final g = await pumpScreen(tester, model(save));
      await tester.tap(find.byKey(const ValueKey('summon_auto')));
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('auto_start')));
      await tester.pump();
      await tester.tap(find.byType(SummonReveal));
      await tester.pump();
      expect(g.s.offerings, 0);
      await tester.tap(find.byType(SummonReveal));
      await tester.pump();
      expect(find.byType(SummonResultsView), findsOneWidget);
    });

    testWidgets('no pass: locked Skip · Pass shows the pass hint', (
      tester,
    ) async {
      await pumpScreen(tester, model(done()));
      await tester.tap(find.byKey(const ValueKey('summon_x1')));
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('skip_locked')));
      await tester.pump();
      expect(find.text(t('summon.reveal.skip_locked_hint')), findsOneWidget);
      expect(find.byType(SummonReveal), findsOneWidget);
      await tester.pump(const Duration(seconds: 3));
    });

    testWidgets('pass + Summon Skip off: a working Skip jumps to results', (
      tester,
    ) async {
      final g = model(done(), pass: true);
      g.s.summonSettings.summonSkip = false;
      await pumpScreen(tester, g);
      await tester.tap(find.byKey(const ValueKey('summon_x10')));
      await tester.pump();
      expect(find.byType(SummonReveal), findsOneWidget);
      expect(find.byKey(const ValueKey('skip_locked')), findsNothing);
      await tester.tap(find.byKey(const ValueKey('skip')));
      await tester.pump();
      expect(find.byType(SummonResultsView), findsOneWidget);
    });

    testWidgets('pass + Summon Skip on: straight to the results', (
      tester,
    ) async {
      await pumpScreen(tester, model(done(), pass: true));
      await tester.tap(find.byKey(const ValueKey('summon_x10')));
      await tester.pump();
      expect(find.byType(SummonReveal), findsNothing);
      expect(find.byType(SummonResultsView), findsOneWidget);
    });

    testWidgets('pass + Summon Skip on: only the rarest cutscene plays', (
      tester,
    ) async {
      await pumpScreen(tester, model(done(), pass: true, random: _Fixed(_god)));
      await tester.tap(find.byKey(const ValueKey('summon_x10')));
      await tester.pump();
      expect(find.byType(SummonReveal), findsNothing);
      expect(find.byType(SummonCutscene), findsOneWidget);
      await tester.pump(const Duration(seconds: 9));
      await tester.tap(find.byType(SummonCutscene));
      await tester.pump();
      expect(find.byType(SummonCutscene), findsNothing);
      expect(find.byType(SummonResultsView), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  group('reveal: cutscene setting and haptics', () {
    final calls = <HapticCall>[];
    setUp(() {
      calls.clear();
      var clock = DateTime(2026);
      Haptics.instance
        ..reset()
        ..perform = calls.add
        // Each reading moves 1 s on, so the 100 ms gap never blocks.
        ..now = () => clock = clock.add(const Duration(seconds: 1));
    });
    tearDown(Haptics.instance.reset);

    SummonResult res(String id, {bool shiny = false}) {
      final tier = content.unitById[id]!.tier;
      return SummonResult(
        unitId: id,
        tier: tier,
        shiny: shiny,
        byPity: false,
        essence: content.gacha.essence[tier] ?? 0,
      );
    }

    Future<void> pumpReveal(
      WidgetTester tester,
      List<SummonPull> pulls, {
      bool newOnly = false,
    }) async {
      await tester.binding.setSurfaceSize(const Size(1920, 1080));
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SummonReveal(
              pulls: pulls,
              content: content,
              t: t,
              newUnitsOnly: newOnly,
              onFinished: () {},
            ),
          ),
        ),
      );
      await tester.pump();
    }

    testWidgets('New units only: a duplicate God gets the short reveal', (
      tester,
    ) async {
      await pumpReveal(
        tester,
        SummonPull.of([res('zeus'), res('thor')], {'zeus'}),
        newOnly: true,
      );
      expect(find.byType(SummonCutscene), findsNothing);
      expect(find.text(t('unit.zeus.name').toUpperCase()), findsOneWidget);
      expect(calls, [HapticCall.heavy]);
      await tester.tap(find.byType(SummonReveal));
      await tester.pump();
      // Thor is new: full cutscene, its haptic on the first flash.
      expect(find.byType(SummonCutscene), findsOneWidget);
      expect(calls, [HapticCall.heavy, HapticCall.heavy]);
      await tester.pump(const Duration(seconds: 9));
    });

    testWidgets('Always: a duplicate God still plays its cutscene', (
      tester,
    ) async {
      await pumpReveal(tester, SummonPull.of([res('zeus')], {'zeus'}));
      expect(find.byType(SummonCutscene), findsOneWidget);
      await tester.pump(const Duration(seconds: 9));
    });

    testWidgets('haptics: Demigod light, shiny Mortal tick, Mortal none', (
      tester,
    ) async {
      await pumpReveal(
        tester,
        SummonPull.of([
          res('hoplite'),
          res('heracles'),
          res('hoplite', shiny: true),
        ], {}),
      );
      expect(calls, isEmpty);
      await tester.tap(find.byType(SummonReveal));
      await tester.pump();
      expect(calls, [HapticCall.light]);
      await tester.tap(find.byType(SummonReveal));
      await tester.pump();
      expect(calls, [HapticCall.light, HapticCall.selectionClick]);
    });

    testWidgets('a consumed card settles grey with its stamp after 0.3 s', (
      tester,
    ) async {
      final pulls = SummonPull.of(
        [
          SummonResult(
            unitId: 'hoplite',
            tier: 1,
            shiny: false,
            byPity: false,
            essence: content.gacha.essence[1]!,
            autoAction: 'released',
          ),
        ],
        {'hoplite'},
      );
      await pumpReveal(tester, pulls);
      final state = tester.state<SummonRevealState>(find.byType(SummonReveal));
      expect(state.settled, isFalse);
      await tester.pump(const Duration(milliseconds: 700));
      expect(state.settled, isTrue);
      expect(find.byKey(const ValueKey('stamp_released')), findsOneWidget);
    });
  });

  group('auto-release modal (ui-spec §6.4)', () {
    Future<GameModel> pumpModal(WidgetTester tester) async {
      await tester.binding.setSurfaceSize(const Size(1920, 1080));
      final g = model(done());
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AutoReleaseCard(t: t, g: g),
          ),
        ),
      );
      await tester.pump();
      return g;
    }

    testWidgets('one row per tier; choices save to the settings', (
      tester,
    ) async {
      final g = await pumpModal(tester);
      for (final tier in content.gacha.autoRelease.tiers) {
        expect(
          find.text(
            t('auto_release.tier_row', {
              'tier': t('unit.tier.t$tier'),
            }).toUpperCase(),
          ),
          findsOneWidget,
        );
      }
      expect(find.text(t('auto_release.always_kept')), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('ar_1_feed')));
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('ar_2_release')));
      await tester.pump();
      expect(g.s.summonSettings.modeFor(1), AutoReleaseMode.feed);
      expect(g.s.summonSettings.modeFor(2), AutoReleaseMode.release);
      await tester.tap(find.byKey(const ValueKey('ar_1_off')));
      await tester.pump();
      expect(g.s.summonSettings.modeFor(1), AutoReleaseMode.off);
    });

    testWidgets('Include shinies asks first; Cancel keeps it off', (
      tester,
    ) async {
      final g = await pumpModal(tester);
      await tester.tap(find.byKey(const ValueKey('ar_shiny_3')));
      await tester.pump();
      expect(find.text(t('auto_release.include_shiny_confirm')), findsOne);
      await tester.tap(find.byKey(const ValueKey('shiny_cancel')));
      await tester.pump();
      expect(g.s.summonSettings.includeShinies, isEmpty);
      await tester.tap(find.byKey(const ValueKey('ar_shiny_3')));
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('shiny_confirm')));
      await tester.pump();
      expect(g.s.summonSettings.includeShinies, {3});
      // Turning it off needs no confirmation.
      await tester.tap(find.byKey(const ValueKey('ar_shiny_3')));
      await tester.pump();
      expect(g.s.summonSettings.includeShinies, isEmpty);
    });
  });
}

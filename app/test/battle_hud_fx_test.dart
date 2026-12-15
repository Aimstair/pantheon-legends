// HUD battle moments (ui-spec §3.1, §3.4, §3.5, §8, §9; GDD §4.8): the
// wave pop, boss pip and boss HP bar, medallion flash and bounce, the
// Living Frieze for every tier (handoff-check Q58), the Cut-ins setting and
// passive proc plaques (handoff-check Q49).
import 'dart:io';

import 'package:flame/game.dart' show Vector2;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/battle/battle_game.dart';
import 'package:pantheon_legends/battle/battle_runner.dart';
import 'package:pantheon_legends/core/boot.dart';
import 'package:pantheon_legends/ui/home_screen.dart';
import 'package:pantheon_legends/ui/medallion.dart';
import 'package:pantheon_legends/ui/settings_screen.dart';
import 'package:pantheon_legends/ui/ult_overlay.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart' show SquadBuilder, UnitBuild;
import 'package:pl_sim/pl_sim.dart';

void main() {
  late Content content;
  late Strings t;

  setUpAll(() async {
    content = await Content.load((f) => File('assets/data/$f').readAsString());
    t = await Strings.load();
  });

  tearDown(() => DisplaySettings.instance.value = const DisplaySettings());

  BattleRunner runner({StageSpec? stage}) {
    final squad = SquadBuilder(content).build({
      Slot.fl: const UnitBuild('zeus', level: 20),
      Slot.fr: const UnitBuild('hoplite', level: 20),
      Slot.bl: const UnitBuild('medjay', level: 20),
      Slot.br: const UnitBuild('priestess', level: 20),
    });
    return BattleRunner(
      content: content,
      squad: squad,
      stage: stage ?? StageSpec.story(content, 1, 1),
      seed: U64(3, 93),
      auto: false,
      label: (k) => k,
    );
  }

  /// A one-wave stage holding Act 1-5's boss wave.
  StageSpec bossStage() {
    final act = content.waves.acts.firstWhere(
      (a) => a.chapter == 1 && a.act == 5,
    );
    final w = act.waves.firstWhere((w) => w.slots.any((s) => s.boss != null));
    return StageSpec(
      id: 'test_boss',
      mode: StageMode.story,
      chapter: 1,
      waves: [w],
    );
  }

  Widget banner(BattleRunner r, {int waves = 15}) => MaterialApp(
    home: Align(
      alignment: Alignment.topLeft,
      child: ListenableBuilder(
        listenable: r,
        builder: (_, _) => WaveBanner(
          runner: r,
          t: t,
          title: 'Othrys · Act 1',
          wave: r.sim.waveIndex + 1,
          waves: waves,
          endless: false,
        ),
      ),
    ),
  );

  group('WaveFx (ui-spec §3.5)', () {
    test('the pop lasts 400 ms of battle time and restarts on a new wave', () {
      final fx = WaveFx();
      final run = Object();
      fx.observe(run, 1, false, 1000);
      expect(fx.popT(1000), 0);
      expect(fx.popT(1200), closeTo(0.5, 1e-9));
      expect(fx.popT(1400), isNull);
      fx.observe(run, 1, false, 1500);
      expect(fx.popT(1500), isNull, reason: 'same wave: no new pop');
      fx.observe(run, 2, false, 2000);
      expect(fx.popT(2100), isNotNull);
      expect(WaveFx.popMs, 400);
    });

    test('the boss pulse runs only on boss waves', () {
      final fx = WaveFx();
      final run = Object();
      fx.observe(run, 1, false, 0);
      expect(fx.bossPulse(100), isNull);
      fx.observe(run, 2, true, 1000);
      expect(fx.bossWave, isTrue);
      expect(fx.bossPulse(1000), closeTo(0, 1e-9));
      expect(fx.bossPulse(1000 + WaveFx.pulseMs / 2), closeTo(1, 1e-9));
      fx.observe(run, 3, false, 3000);
      expect(fx.bossPulse(3000), isNull);
    });
  });

  group('WaveBanner (ui-spec §3.1, §3.5)', () {
    testWidgets('WAVE n pops when the wave starts and ends after 400 ms', (
      tester,
    ) async {
      final r = runner();
      await tester.pumpWidget(banner(r));
      expect(find.byKey(const ValueKey('wave-pop')), findsOneWidget);
      r.viewMs = 200; // mid-pop: grown by whole font units, flashing
      r.notifyListeners();
      await tester.pump();
      expect(find.byKey(const ValueKey('wave-pop')), findsOneWidget);
      r.viewMs = 401;
      r.notifyListeners();
      await tester.pump();
      expect(find.byKey(const ValueKey('wave-pop')), findsNothing);
      expect(find.byKey(const ValueKey('wave-label')), findsOneWidget);
      // No boss in Act 1-1: no pulsing pip, no boss bar.
      expect(find.byKey(const ValueKey('boss-pip')), findsNothing);
      expect(find.byKey(const ValueKey('boss-bar')), findsNothing);
    });

    testWidgets('a boss wave pulses the boss pip and shows the boss HP bar '
        '(300 × 10) with the boss\'s share and its name in red', (
      tester,
    ) async {
      final r = runner(stage: bossStage());
      await tester.pumpWidget(banner(r, waves: 1));
      final pip = find.byKey(const ValueKey('boss-pip'));
      expect(pip, findsOneWidget);
      Color pipColour() =>
          (tester.widget<Container>(pip).decoration! as BoxDecoration).color!;
      final dark = pipColour();
      r.viewMs = WaveFx.pulseMs / 2;
      r.notifyListeners();
      await tester.pump();
      expect(pipColour(), isNot(dark), reason: 'the pip pulses');

      final bar = find.byKey(const ValueKey('boss-bar'));
      expect(tester.getSize(bar), const Size(300, 10));
      FractionallySizedBox fill() => tester.widget<FractionallySizedBox>(
        find.byKey(const ValueKey('boss-bar-fill')),
      );
      expect(fill().widthFactor, 1);
      final boss = r.sim.enemies.firstWhere((e) => e.isBossLike);
      boss.hp = r.sim.maxHpOf(boss) ~/ 4;
      r.notifyListeners();
      await tester.pump();
      expect(fill().widthFactor, closeTo(0.25, 0.01));
      final name = t(content.bossById[boss.defId]!.nameKey);
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('boss-name')),
          matching: find.text(name.toUpperCase()),
        ),
        findsOneWidget,
      );
    });
  });

  group('ultimate medallion motion (ui-spec §8, §3.4)', () {
    Widget med(double energy, {VoidCallback? onTap}) => MaterialApp(
      home: Center(
        child: UltMedallion(
          unitId: 'zeus',
          shiny: false,
          label: 'ZEUS',
          energy: energy,
          hp: 1,
          dead: false,
          tapLabel: 'TAP!',
          onTap: onTap ?? () {},
        ),
      ),
    );

    double flashAlpha(WidgetTester tester) {
      final c = tester.widget<Container>(
        find.byKey(const ValueKey('med-flash')),
      );
      return (c.decoration! as BoxDecoration).color!.a;
    }

    testWidgets('a tap on a ready medallion flashes it white, then fades', (
      tester,
    ) async {
      var taps = 0;
      await tester.pumpWidget(med(1, onTap: () => taps++));
      expect(find.byKey(const ValueKey('med-flash')), findsNothing);
      await tester.tap(find.byType(UltMedallion));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 20));
      expect(taps, 1);
      expect(flashAlpha(tester), greaterThan(0.5));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.byKey(const ValueKey('med-flash')), findsNothing);
    });

    testWidgets('Reduce flashing keeps the flash at 30%', (tester) async {
      DisplaySettings.instance.value = const DisplaySettings(
        reduceFlashing: true,
      );
      await tester.pumpWidget(med(1));
      await tester.tap(find.byType(UltMedallion));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 1));
      expect(
        flashAlpha(tester),
        lessThanOrEqualTo(MedallionMotion.flashPeak * 0.3 + 1e-6),
      );
      await tester.pump(const Duration(milliseconds: 300));
    });

    testWidgets('one soft bounce the moment Energy fills, in whole pixels', (
      tester,
    ) async {
      double lift() => tester
          .widget<Transform>(find.byKey(const ValueKey('med-bounce')))
          .transform
          .getTranslation()
          .y;
      await tester.pumpWidget(med(0.5));
      expect(lift(), 0);
      await tester.pumpWidget(med(1));
      await tester.pump(const Duration(milliseconds: 150));
      expect(lift(), -MedallionMotion.bounceLift);
      await tester.pump(const Duration(milliseconds: 200));
      expect(lift(), 0);
      // Staying full doesn't bounce again.
      await tester.pumpWidget(med(1));
      await tester.pump(const Duration(milliseconds: 150));
      expect(lift(), 0);
      expect(MedallionMotion.liftAt(0.3), MedallionMotion.liftAt(0.3).round());
    });
  });

  UltShow showOf(String unitId, {bool manual = true}) {
    final def = content.unitById[unitId]!;
    return UltShow(
      casterId: 'p0',
      unitId: unitId,
      tier: def.tier,
      pantheon: def.pantheon,
      skillNameKey: def.skills.ultimate.nameKey,
      manual: manual,
      chainLink: 1,
    );
  }

  Widget overlay(BattleRunner r, {ProcFeed? procs}) => MaterialApp(
    home: SizedBox(
      width: 960,
      height: 540,
      child: Stack(
        children: [
          Positioned.fill(
            child: UltOverlay(
              runner: r,
              // Sized as on a 960 × 540 screen so units have screen spots
              // (an unmounted game is 0 × 0).
              game: BattleGame(background: 'bg')
                ..onGameResize(Vector2(960, 540)),
              t: t,
              width: 960,
              uiScale: 1,
              procs: procs,
            ),
          ),
        ],
      ),
    ),
  );

  group('Living Frieze for every tier (handoff-check Q58)', () {
    // One unit per tier: Mortal, Hero, Demigod, God, Primordial.
    const byTier = {
      1: 'hoplite',
      2: 'odysseus',
      3: 'heracles',
      4: 'zeus',
      5: 'kronos',
    };

    test('the sample units are the tiers they stand for', () {
      for (final MapEntry(key: tier, value: id) in byTier.entries) {
        expect(content.unitById[id]!.tier, tier, reason: id);
      }
    });

    for (final MapEntry(key: tier, value: id) in byTier.entries) {
      testWidgets('a tier $tier ultimate ($id) shows the frieze with its '
          'name and the tier in the caption', (tester) async {
        final s = showOf(id)..ageMs = ShowTiming.showMs / 2;
        final r = runner()..shows.add(s);
        await tester.pumpWidget(overlay(r));
        final f = find.byKey(const ValueKey('frieze-0'));
        expect(f, findsOneWidget);
        expect(
          find.descendant(
            of: f,
            matching: find.text(t(s.skillNameKey).toUpperCase()),
          ),
          findsOneWidget,
        );
        final tierWord = t('unit.tier.t$tier').toUpperCase();
        expect(
          find.descendant(of: f, matching: find.textContaining(' · $tierWord')),
          findsOneWidget,
        );
        // The bust: stone to colour for Gods and Primordials only; lower
        // tiers in full colour from the start.
        final stone = tier >= 4;
        expect(s.stoneReveal, stone);
        expect(
          find.descendant(
            of: f,
            matching: find.byKey(const ValueKey('bust-stone')),
          ),
          stone ? findsOneWidget : findsNothing,
        );
        expect(
          find.descendant(of: f, matching: find.byKey(const ValueKey('bust'))),
          stone ? findsNothing : findsOneWidget,
        );
        // Cracks at the screen edges only for a tapped Primordial.
        expect(s.cracks, tier == 5);
        expect(showOf(id, manual: false).cracks, isFalse);
        // No small name plaque for an ultimate.
        expect(find.byKey(ObjectKey(s)), findsNothing);
      });
    }

    testWidgets('banners never stack (Q63): a flung banner slides out, '
        'one banner stays', (tester) async {
      final r = runner()
        ..shows.addAll([
          showOf('hoplite')..flungMs = ShowTiming.flingMs / 2,
          showOf('zeus'),
        ]);
      await tester.pumpWidget(overlay(r));
      expect(find.byKey(const ValueKey('frieze-0')), findsOneWidget);
      expect(find.byKey(const ValueKey('frieze-flung-0')), findsOneWidget);
      expect(find.byKey(const ValueKey('frieze-1')), findsNothing);
      // The current banner is the newest, at the mockup's place.
      expect(
        tester.getTopLeft(find.byKey(const ValueKey('frieze-0'))).dy,
        UltOverlay.friezeTop,
      );
    });
  });

  group('Cut-ins setting (GDD §4.8, ui-spec §9)', () {
    UltShow zeusShow() => showOf('zeus');

    final frieze = find.byKey(const ValueKey('frieze-0'));

    testWidgets('All shows the banner; Off hides it', (tester) async {
      final r = runner()..shows.add(zeusShow());
      await tester.pumpWidget(overlay(r));
      expect(frieze, findsOneWidget);
      DisplaySettings.instance.value = const DisplaySettings(
        cutins: Cutins.off,
      );
      await tester.pump();
      expect(frieze, findsNothing);
    });

    testWidgets('First per wave shows only the first banner of each wave', (
      tester,
    ) async {
      DisplaySettings.instance.value = const DisplaySettings(
        cutins: Cutins.firstPerWave,
      );
      final r = runner()..shows.add(zeusShow());
      await tester.pumpWidget(overlay(r));
      expect(frieze, findsOneWidget);
      r.shows.add(zeusShow());
      await tester.pump();
      expect(frieze, findsOneWidget);
      expect(find.byKey(const ValueKey('frieze-1')), findsNothing);
      // The next wave's first ultimate shows again.
      r.shows.clear();
      r.sim.waveIndex = 1;
      r.shows.add(zeusShow());
      await tester.pump();
      expect(frieze, findsOneWidget);
    });

    testWidgets('Off hides a Mortal\'s banner too', (tester) async {
      final r = runner()..shows.add(showOf('hoplite'));
      await tester.pumpWidget(overlay(r));
      expect(frieze, findsOneWidget);
      DisplaySettings.instance.value = const DisplaySettings(
        cutins: Cutins.off,
      );
      await tester.pump();
      expect(frieze, findsNothing);
    });

    testWidgets('a passive proc still pops the small 84 × 28 plaque, not '
        'a frieze', (tester) async {
      final r = runner();
      final procs = ProcFeed();
      final zeus = r.sim.squadUnits.firstWhere((a) => a.slot == Slot.fl);
      procs.onEvents(r, [
        Attack(0, zeus.id, const [], 'zeus.thunderer', AttackKind.proc),
      ]);
      r.viewMs = ProcFeed.showMs / 2;
      await tester.pumpWidget(overlay(r, procs: procs));
      final plaque = find.byKey(ValueKey('proc-${zeus.id}'));
      expect(plaque, findsOneWidget);
      expect(
        tester.getSize(plaque),
        const Size(ProcFeed.plaqueW, ProcFeed.plaqueH),
      );
      expect(frieze, findsNothing);
    });

    testWidgets('proc plaques hide when Cut-ins is Off', (tester) async {
      final r = runner();
      final procs = ProcFeed();
      final zeus = r.sim.squadUnits.firstWhere((a) => a.slot == Slot.fl);
      procs.onEvents(r, [
        Attack(0, zeus.id, const [], 'zeus.thunderer', AttackKind.proc),
      ]);
      expect(procs.shows, hasLength(1));
      DisplaySettings.instance.value = const DisplaySettings(
        cutins: Cutins.off,
      );
      await tester.pumpWidget(overlay(r, procs: procs));
      expect(find.byKey(ValueKey('proc-${zeus.id}')), findsNothing);
    });
  });

  group('passive proc plaques (handoff-check Q49)', () {
    test('a passive proc pops its passive\'s name for 1 s of battle time', () {
      final r = runner();
      final procs = ProcFeed();
      final zeus = r.sim.squadUnits.firstWhere((a) => a.slot == Slot.fl);
      procs.onEvents(r, [
        Attack(0, zeus.id, const [], 'zeus.thunderer', AttackKind.proc),
        // Burns and other non-passive procs have no plaque.
        Attack(0, zeus.id, const [], 'burn', AttackKind.proc),
        Attack(0, zeus.id, const [], 'zeus.basic', AttackKind.basic),
      ]);
      expect(procs.shows, hasLength(1));
      final key = content.unitById['zeus']!.skills.passives.first.nameKey;
      expect(procs.shows.single.nameKey, key);
      expect(t.has(key), isTrue);
      // One per unit at a time.
      procs.onEvents(r, [
        Attack(0, zeus.id, const [], 'zeus.thunderer', AttackKind.proc),
      ]);
      expect(procs.shows, hasLength(1));
      r.viewMs = ProcFeed.showMs - 1;
      procs.expire(r.viewMs);
      expect(procs.shows, hasLength(1));
      r.viewMs = ProcFeed.showMs;
      procs.expire(r.viewMs);
      expect(procs.shows, isEmpty);
    });

    test('never more than three on screen', () {
      final r = runner();
      final procs = ProcFeed();
      procs.onEvents(r, [
        for (final a in r.sim.squadUnits)
          Attack(
            0,
            a.id,
            const [],
            content.unitById[a.defId]!.skills.passives.first.id,
            AttackKind.proc,
          ),
      ]);
      expect(r.sim.squadUnits, hasLength(4));
      expect(procs.shows, hasLength(ProcFeed.maxOnScreen));
      expect(ProcFeed.maxOnScreen, 3);
    });
  });
}

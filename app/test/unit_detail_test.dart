// Unit detail (mockup 06, E1 M5): Level up, Max, Evolution T1 → T2 and the
// T7 tutorial pointer.
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/app.dart';
import 'package:pantheon_legends/core/boot.dart';
import 'package:pantheon_legends/save/player_save.dart';
import 'package:pantheon_legends/state/game.dart';
import 'package:pantheon_legends/state/game_units.dart';
import 'package:pantheon_legends/ui/unit_detail_screen.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';
import 'package:pl_sim/pl_sim.dart' show Slot;

void main() {
  late Content content;
  late Strings t;

  setUpAll(() async {
    content = await Content.load((f) => File('assets/data/$f').readAsString());
    t = await Strings.load();
  });

  int capOf(String id) =>
      content.constants.tiers[content.unitById[id]!.tier]!.levelCap;
  Evolution step() =>
      content.evolutions.evolutions.firstWhere((e) => e.from == 'hoplite');

  Future<GameModel> pump(
    WidgetTester tester, {
    required OwnedUnit unit,
    int summonerLevel = 1,
    int gold = 0,
    int scrolls = 0,
    Map<String, int> materials = const {},
    bool tutorial = false,
    VoidCallback? onTutorialLevelUp,
  }) async {
    await tester.binding.setSurfaceSize(const Size(1920, 1080));
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetDevicePixelRatio);
    final save = PlayerSave()
      ..tutorial = TutorialStep.done
      ..summonerLevel = summonerLevel
      ..gold = gold
      ..xpScrolls = scrolls
      ..nextIid = unit.iid + 1;
    save.roster.add(unit);
    final g = GameModel(
      content: content,
      store: MemorySaveStore(),
      save: save,
      random: math.Random(1),
    );
    g.materials.addAll(materials);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          gameProvider.overrideWithValue(g),
          stringsProvider.overrideWithValue(t),
        ],
        child: PantheonLegendsApp(
          home: UnitDetailScreen(
            iid: unit.iid,
            tutorialPointer: tutorial,
            onTutorialLevelUp: onTutorialLevelUp,
          ),
        ),
      ),
    );
    await tester.pump();
    return g;
  }

  Future<void> settle(WidgetTester tester) async {
    // Lets toasts and pulses finish before the test ends.
    await tester.pump(const Duration(seconds: 3));
  }

  /// Everything the Hoplite's T1 → T2 step needs, at its level cap.
  Future<GameModel> pumpReady(WidgetTester tester, {int extraGold = 0}) {
    final s = step();
    final r = EvolutionRules(content);
    final cost = r.costOf(s);
    return pump(
      tester,
      unit: OwnedUnit(
        iid: 7,
        unitId: 'hoplite',
        level: capOf('hoplite'),
        stars: s.requires.minAscension,
      ),
      summonerLevel: content.unlocks.unlocks
          .firstWhere((u) => u.system == 'evolution')
          .at
          .level!,
      gold: cost[EvoItem.gold]! + extraGold,
      materials: {...cost}..remove(EvoItem.gold),
    );
  }

  testWidgets('shows the unit name, stats, skills and lore from data', (
    tester,
  ) async {
    await pump(
      tester,
      unit: OwnedUnit(iid: 1, unitId: 'zeus', level: 32, stars: 2),
    );
    expect(find.text(t('unit.zeus.name').toUpperCase()), findsOneWidget);
    expect(find.text(t('unit.stats.hp').toUpperCase()), findsOneWidget);
    expect(find.text(t('unit.level_up').toUpperCase()), findsOneWidget);
    expect(find.text(t('unit.zeus.lore')), findsOneWidget);
    expect(
      find.text(
        '${t('unit.skill.ultimate')} · ${t('skill.zeus.ult.name')}'
            .toUpperCase(),
      ),
      findsOneWidget,
    );
    // Effect text is built from units.json with the §6.7 templates.
    expect(find.textContaining('260% ATK'), findsOneWidget);
    await settle(tester);
  });

  testWidgets('Level up spends XP Scrolls and Gold and raises the level', (
    tester,
  ) async {
    final unit = OwnedUnit(iid: 1, unitId: 'hoplite', level: 5);
    final g = await pump(tester, unit: unit, gold: 1000000, scrolls: 100000);
    final cost = g.levelCost(unit);
    await tester.tap(find.byKey(const Key('unit.levelUp')));
    await tester.pump();
    expect(g.s.unitByIid(1)!.level, 6);
    expect(g.s.gold, 1000000 - cost.gold);
    expect(g.s.xpScrolls, 100000 - cost.scrolls);
    await settle(tester);
  });

  testWidgets('Level up is disabled without the cost', (tester) async {
    final g = await pump(
      tester,
      unit: OwnedUnit(iid: 1, unitId: 'hoplite', level: 5),
    );
    await tester.tap(find.byKey(const Key('unit.levelUp')));
    await tester.pump();
    expect(g.s.unitByIid(1)!.level, 5);
    await settle(tester);
  });

  testWidgets('Max levels to the tier cap when affordable, then stops', (
    tester,
  ) async {
    final g = await pump(
      tester,
      unit: OwnedUnit(iid: 1, unitId: 'hoplite', level: 1),
      gold: 100000000,
      scrolls: 100000000,
    );
    await tester.tap(find.byKey(const Key('unit.max')));
    await tester.pump();
    expect(g.s.unitByIid(1)!.level, capOf('hoplite'));
    expect(g.canLevelUp(g.s.unitByIid(1)!), isFalse);
    await settle(tester);
  });

  testWidgets('Gods have no evolution line: Evolve says why', (tester) async {
    await pump(
      tester,
      unit: OwnedUnit(iid: 1, unitId: 'zeus', level: 32, stars: 2),
      summonerLevel: 60,
    );
    await tester.tap(find.byKey(const Key('unit.evolve')));
    await tester.pump();
    expect(find.text(t('unit.evolve.no_line')), findsOneWidget);
    expect(find.byKey(const Key('evolve.confirm')), findsNothing);
    await settle(tester);
  });

  testWidgets('Evolve is locked below the evolution unlock level', (
    tester,
  ) async {
    final lv = content.unlocks.unlocks
        .firstWhere((u) => u.system == 'evolution')
        .at
        .level!;
    await pump(
      tester,
      unit: OwnedUnit(iid: 1, unitId: 'hoplite', level: 30, stars: 3),
      summonerLevel: lv - 1,
    );
    await tester.tap(find.byKey(const Key('unit.evolve')));
    await tester.pump();
    expect(
      find.text(
        t('common.unlocks_at', {
          'condition': t('common.lv', {'level': lv}),
        }),
      ),
      findsOneWidget,
    );
    await settle(tester);
  });

  testWidgets('Evolve checklist: confirm disabled below the cap, stars and '
      'materials', (tester) async {
    final s = step();
    final lv = content.unlocks.unlocks
        .firstWhere((u) => u.system == 'evolution')
        .at
        .level!;
    final g = await pump(
      tester,
      unit: OwnedUnit(iid: 1, unitId: 'hoplite', level: 10, stars: 0),
      summonerLevel: lv,
    );
    await tester.tap(find.byKey(const Key('unit.evolve')));
    await tester.pump();
    final name = t('unit.hoplite.name');
    expect(
      find.text(t('evolve.title', {'unit': name}).toUpperCase()),
      findsOneWidget,
    );
    expect(
      find.textContaining(t('unit.hoplite_champion.name')),
      findsOneWidget,
    );
    final k = g.evolveCheck(g.s.unitByIid(1)!);
    expect(k.blocks, [
      EvolveBlock.belowLevelCap,
      EvolveBlock.belowAscension,
      EvolveBlock.materials,
    ]);
    expect(find.textContaining(t('item.crest')), findsWidgets);
    await tester.tap(find.byKey(const Key('evolve.confirm')));
    await tester.pump();
    expect(g.s.unitByIid(1)!.unitId, 'hoplite');
    expect(s.to, 'hoplite_champion');
    await settle(tester);
  });

  testWidgets('Evolve consumes the materials and the unit becomes its T2 '
      'form, keeping level, stars and slot', (tester) async {
    final g = await pumpReady(tester, extraGold: 5);
    g.s.squad[Slot.fl] = 7;
    final before = g.s.unitByIid(7)!;
    final hpBefore = g.builder.snapshot(g.buildOf(before), inSquad: false).hp;
    final atkBefore = g.builder.snapshot(g.buildOf(before), inSquad: false).atk;
    await tester.tap(find.byKey(const Key('unit.evolve')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('evolve.confirm')));
    await tester.pump();

    final after = g.s.unitByIid(7)!;
    expect(after.unitId, step().to);
    expect(content.unitById[after.unitId]!.tier, step().toTier);
    expect(after.level, before.level);
    expect(after.stars, before.stars);
    expect(g.s.roster.length, 1);
    expect(g.s.squad[Slot.fl], 7);
    expect(g.s.gold, 5);
    for (final v in g.materials.values) {
      expect(v, 0);
    }
    final snap = g.builder.snapshot(g.buildOf(after), inSquad: false);
    expect(snap.hp, greaterThan(hpBefore));
    expect(snap.atk, greaterThan(atkBefore));
    // The level cap rose to the new tier's cap: Level up is possible again.
    expect(g.levelCap(after), capOf(step().to));
    expect(g.levelCap(after), greaterThan(capOf('hoplite')));
    // The header and the shrine show the evolved unit.
    expect(
      find.text(t('unit.${step().to}.name').toUpperCase()),
      findsOneWidget,
    );
    await settle(tester);
  });

  testWidgets('T7: the pointer and Pythia hint sit on Level up and the tap '
      'reports back', (tester) async {
    var calls = 0;
    final g = await pump(
      tester,
      unit: OwnedUnit(iid: 1, unitId: 'heracles', level: 1),
      gold: 1000000,
      scrolls: 100000,
      tutorial: true,
      onTutorialLevelUp: () => calls++,
    );
    expect(find.text(t('ftue.level.up')), findsOneWidget);
    await tester.tap(find.byKey(const Key('unit.levelUp')));
    await tester.pump();
    expect(calls, 1);
    expect(g.s.unitByIid(1)!.level, 2);
    await settle(tester);
  });

  testWidgets('no tutorial hint without the pointer', (tester) async {
    await pump(tester, unit: OwnedUnit(iid: 1, unitId: 'heracles'));
    expect(find.text(t('ftue.level.up')), findsNothing);
    await settle(tester);
  });
}

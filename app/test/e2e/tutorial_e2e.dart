// T-E2E-1 (C7 §7): fresh install → tutorial → guaranteed x10 → Act 1 clear.
// One flow, driven through the real screens, used by the widget test
// (test/e2e_test.dart) and the device/web integration test
// (integration_test/e2e_test.dart).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/ui/transitions.dart' show screenSlideDuration;
import 'package:pantheon_legends/core/boot.dart';
import 'package:pantheon_legends/save/player_save.dart';
import 'package:pantheon_legends/state/game.dart';
import 'package:pantheon_legends/ui/comic_screen.dart';
import 'package:pantheon_legends/ui/home_screen.dart';
import 'package:pantheon_legends/ui/kit.dart';

/// Pumps frames until [f] finds something, or fails after [max] frames.
Future<void> pumpUntil(
  WidgetTester tester,
  Finder f, {
  int max = 3000,
  Duration step = const Duration(milliseconds: 50),
  String? reason,
}) async {
  for (var i = 0; i < max && f.evaluate().isEmpty; i++) {
    await tester.pump(step);
  }
  expect(f, findsWidgets, reason: reason);
}

Finder _btn(Strings t, String key) => find.text(t(key).toUpperCase());

/// Runs the whole first session from the title screen. The app under test
/// must start on TitleScreen with a fresh save behind [g].
Future<void> runTutorialE2E(
  WidgetTester tester, {
  required Strings t,
  required GameModel g,
}) async {
  // T0 title → T1 age gate.
  debugPrint('E2E: T0 title → T1 age gate.');
  await pumpUntil(tester, _btn(t, 'boot.tap_start'), reason: 'title');
  await tester.tap(_btn(t, 'boot.tap_start'));
  await pumpUntil(
    tester,
    find.byKey(const ValueKey('age.wheel')),
    reason: 'age screen',
  );
  await tester.drag(
    find.byKey(const ValueKey('age.wheel')),
    const Offset(0, -66),
  );
  await tester.pump(const Duration(milliseconds: 800));
  await tester.tap(_btn(t, 'age.continue'));
  await tester.pump();
  expect(g.s.tutorial, TutorialStep.coldOpen);

  // T2 cold open: Zeus's ultimate, Tiamat, three panels.
  debugPrint('E2E: T2 cold open: Zeuss ultimate, Tiamat, three panels.');
  await pumpUntil(
    tester,
    find.text(t('ftue.coldopen.tap_ult')),
    reason: 'T2a Zeus prompt',
  );
  await tester.tap(_btn(t, 'home.tap_ult'));
  await tester.pump();
  await pumpUntil(
    tester,
    find.byType(ComicScreen),
    max: 4000,
    reason: 'T2c panels',
  );
  await tester.pump(const Duration(seconds: 1));
  for (var i = 0; i < 3; i++) {
    await tester.tapAt(tester.getCenter(find.byType(ComicScreen)));
    await tester.pump(const Duration(milliseconds: 600));
  }
  await pumpUntil(tester, find.byType(HomeScreen), reason: 'Home after T2');

  // T3 guaranteed x10.
  debugPrint('E2E: T3 guaranteed x10.');
  await pumpUntil(tester, _btn(t, 'home.nav.summon'));
  expect(g.s.tutorial, TutorialStep.x10);
  await tester.tap(_btn(t, 'home.nav.summon'));
  await pumpUntil(tester, _btn(t, 'summon.x10'), reason: 'summon screen');
  await tester.pump(screenSlideDuration); // let the screen slide in
  await tester.tap(_btn(t, 'summon.x10'));
  await tester.pump();
  expect(g.s.roster, hasLength(10), reason: 'guaranteed x10');
  for (var i = 0; i < 10; i++) {
    await tester.tap(_btn(t, 'summon.reveal.tap'));
    await tester.pump();
  }
  await tester.tap(_btn(t, 'common.done'));
  await tester.pump(const Duration(milliseconds: 600));

  // T4 Equip Best → Fight.
  debugPrint('E2E: T4 Equip Best → Fight.');
  await pumpUntil(tester, _btn(t, 'squad.equip_best'));
  await tester.pump(screenSlideDuration); // let the screen slide in
  await tester.tap(_btn(t, 'squad.equip_best'));
  await tester.pump();
  expect(g.s.squad, hasLength(4));
  await tester.tap(_btn(t, 'modes.fight'));
  await tester.pump(const Duration(milliseconds: 600));
  expect(g.s.tutorial, TutorialStep.battle);

  // T5 Act 1: tap the first ready ultimate (T5a), then fight to the clear.
  debugPrint(
    'E2E: T5 Act 1: tap the first ready ultimate (T5a), then fight to the clear.',
  );
  final tapUlt = _btn(t, 'home.tap_ult');
  final claim = _btn(t, 'common.claim');
  final speedHint = find.text(t('ftue.battle.speed'));
  var speedHintChecked = false;
  for (var i = 0; i < 6000 && claim.evaluate().isEmpty; i++) {
    if (tapUlt.evaluate().isNotEmpty) {
      await tester.tap(tapUlt.first, warnIfMissed: false);
    }
    if (!speedHintChecked && speedHint.evaluate().isNotEmpty) {
      // T5b: Pythia, her plaque and the bubble leave the speed button
      // visible (found covering it on the A73). The portrait and plaque
      // reach 86 grid units left of the 330-unit bubble.
      speedHintChecked = true;
      final bubble = tester.getRect(find.byType(HintBubble));
      final unit = bubble.width / 330;
      final speed = tester.getRect(
        find.text(t('home.ctl.speed', {'speed': g.s.speed})),
      );
      expect(bubble.left - 86 * unit, greaterThan(speed.right));
    }
    await tester.pump(const Duration(milliseconds: 50));
  }
  expect(speedHintChecked, isTrue, reason: 'T5b speed hint shown');
  expect(claim, findsOneWidget, reason: 'Act 1 cleared');
  expect(g.s.clearedChapter, 1);
  expect(g.s.clearedAct, 1);

  // T6 claim → T7 waits for the level up.
  debugPrint('E2E: T6 claim → T7 waits for the level up.');
  final goldAfterClear = g.s.gold;
  await tester.tap(claim);
  await tester.pump(const Duration(milliseconds: 600));
  expect(g.s.tutorial, TutorialStep.levelUp);

  // Waiting on T7 pays nothing more and stays on Othrys act 2 (found on the
  // A73: the finished run paid itself again until Ginnungagap).
  for (var i = 0; i < 100; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
  expect((g.s.chapter, g.s.act), (1, 2));
  expect((g.s.clearedChapter, g.s.clearedAct), (1, 1));
  expect(g.s.gold, goldAfterClear);
}

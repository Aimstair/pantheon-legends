import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/core/boot.dart';
import 'package:pantheon_legends/save/player_save.dart';
import 'package:pantheon_legends/state/game.dart';
import 'package:pantheon_legends/ui/kit.dart';
import 'package:pantheon_legends/ui/offline_modal.dart';
import 'package:pantheon_legends/ui/reward_fly.dart';
import 'package:pantheon_legends/ui/settings_screen.dart';
import 'package:pantheon_legends/ui/sparkles.dart';
import 'package:pantheon_legends/ui/transitions.dart';
import 'package:pantheon_legends/ui/unlock_popup.dart';
import 'package:pl_content/pl_content.dart';

/// UI motion hooks (ui-spec §4 open types, §5.1 button states, §8 motion,
/// style guide: 2-frame pressed state, §5 sparkle overlay).
void main() {
  late Content content;
  late Strings t;

  setUpAll(() async {
    content = await Content.load((f) => File('assets/data/$f').readAsString());
    t = await Strings.load();
  });

  tearDown(() => DisplaySettings.instance.value = const DisplaySettings());

  Widget app(Widget child) => MaterialApp(
    home: Scaffold(body: Center(child: child)),
  );

  Finder face() => find.descendant(
    of: find.byKey(const ValueKey('kit_button.face')),
    matching: find.byType(Framed),
  );

  group('KitButton press (§5.1: pressed, 2 frames, 1 px down)', () {
    testWidgets('the face drops 1 unit while held and returns on release', (
      tester,
    ) async {
      var taps = 0;
      await tester.pumpWidget(
        app(
          KitButton(
            color: 'gold',
            width: 150,
            height: 48,
            onTap: () => taps++,
            child: const SizedBox(),
          ),
        ),
      );
      final rest = tester.getTopLeft(face());
      final g = await tester.startGesture(tester.getCenter(face()));
      // Tap-down lands after the press timeout while the finger is held.
      await tester.pump(const Duration(milliseconds: 150));
      expect(tester.getTopLeft(face()) - rest, const Offset(0, 1));
      // The button keeps its box: the dropped row is clipped.
      expect(tester.getSize(find.byType(KitButton)), const Size(150, 48));
      await g.up();
      // At least 2 pressed frames, then back up.
      await tester.pump();
      await tester.pump();
      await tester.pump();
      expect(tester.getTopLeft(face()), rest);
      expect(taps, 1);
    });

    testWidgets('a quick tap still shows the press for 2 frames', (
      tester,
    ) async {
      await tester.pumpWidget(
        app(
          KitButton(
            color: 'navy',
            width: 150,
            height: 48,
            onTap: () {},
            child: const SizedBox(),
          ),
        ),
      );
      final rest = tester.getTopLeft(face());
      await tester.tap(find.byType(KitButton));
      await tester.pump();
      expect(tester.getTopLeft(face()) - rest, const Offset(0, 1));
      await tester.pump();
      expect(tester.getTopLeft(face()) - rest, const Offset(0, 1));
      await tester.pump();
      await tester.pump();
      expect(tester.getTopLeft(face()), rest);
    });

    testWidgets('a disabled button does not press', (tester) async {
      await tester.pumpWidget(
        app(
          const KitButton(
            color: 'gold',
            width: 150,
            height: 48,
            child: SizedBox(),
          ),
        ),
      );
      final rest = tester.getTopLeft(face());
      final g = await tester.startGesture(tester.getCenter(face()));
      await tester.pump(const Duration(milliseconds: 150));
      expect(tester.getTopLeft(face()), rest);
      await g.up();
      await tester.pump();
      expect(tester.getTopLeft(face()), rest);
    });
  });

  group('Shake (§8 error / not enough: 2 px shake)', () {
    test('steps ±2 whole units and rests at 0', () {
      for (var i = 0; i <= 100; i++) {
        final o = Shake.offsetAt(i / 100);
        expect(o.abs(), lessThanOrEqualTo(Shake.amplitude));
        expect(o, o.roundToDouble());
      }
      expect(Shake.offsetAt(0.01), 2);
      expect(Shake.offsetAt(0.2), -2);
      expect(Shake.offsetAt(1), 0);
    });

    testWidgets('an unaffordable button shakes ±2 and settles at 0', (
      tester,
    ) async {
      await tester.pumpWidget(
        app(
          const KitButton(
            color: 'gold',
            width: 200,
            height: 52,
            insufficient: true,
            child: SizedBox(),
          ),
        ),
      );
      final shaken = find.descendant(
        of: find.byType(Shake),
        matching: find.byType(Opacity),
      );
      final rest = tester.getTopLeft(shaken);
      final rest2 = tester.getTopLeft(face());
      await tester.tap(find.byType(KitButton));
      final seen = <double>{};
      for (var ms = 0; ms < 240; ms += 20) {
        await tester.pump(const Duration(milliseconds: 20));
        seen.add(tester.getTopLeft(shaken).dx - rest.dx);
      }
      expect(seen, containsAll(<double>[2, -2]));
      expect(seen.every((d) => d.abs() <= 2), isTrue);
      await tester.pumpAndSettle();
      expect(tester.getTopLeft(shaken), rest);
      // It never pressed.
      expect(tester.getTopLeft(face()), rest2);
    });
  });

  group('modal open (§4: scale 0.9 → 1.0 in 120 ms over the scrim)', () {
    test('the scale curve starts at 0.9 and ends at exactly 1.0', () {
      expect(modalScaleAt(0), 0.9);
      expect(modalScaleAt(1), 1.0);
      for (var i = 1; i < 10; i++) {
        final s = modalScaleAt(i / 10);
        expect(s, inExclusiveRange(0.9, 1.0));
      }
    });

    testWidgets('showKitDialog scales the card in 120 ms and settles at 1', (
      tester,
    ) async {
      late BuildContext ctx;
      late BuildContext dialogCtx;
      await tester.pumpWidget(
        app(
          Builder(
            builder: (c) {
              ctx = c;
              return const SizedBox();
            },
          ),
        ),
      );
      showKitDialog<void>(
        context: ctx,
        builder: (c) {
          dialogCtx = c;
          return const SizedBox(key: ValueKey('card'), width: 100);
        },
      );
      Transform scaleT() => tester.widget<Transform>(
        find.descendant(
          of: find.byType(ModalScale),
          matching: find.byType(Transform),
        ),
      );
      await tester.pump();
      expect(ModalRoute.of(dialogCtx)!.transitionDuration, modalOpenDuration);
      expect(modalOpenDuration, const Duration(milliseconds: 120));
      expect(scaleT().transform.entry(0, 0), closeTo(0.9, 1e-9));
      expect(scaleT().filterQuality, FilterQuality.none);
      await tester.pump(const Duration(milliseconds: 60));
      final mid = scaleT().transform.entry(0, 0);
      expect(mid, inExclusiveRange(0.9, 1.0));
      await tester.pump(const Duration(milliseconds: 60));
      await tester.pump();
      expect(scaleT().transform.entry(0, 0), 1.0);
      expect(scaleT().transform.isIdentity(), isTrue);
      expect(scaleT().filterQuality, isNull);
    });
  });

  group('full screen (§4: slides up 180 ms)', () {
    testWidgets('SlideUpRoute rises from the bottom over 180 ms', (
      tester,
    ) async {
      await tester.binding.setSurfaceSize(const Size(960, 540));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      late BuildContext ctx;
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (c) {
              ctx = c;
              return const SizedBox();
            },
          ),
        ),
      );
      Navigator.of(
        ctx,
      ).push(SlideUpRoute<void>(const SizedBox.expand(key: ValueKey('page'))));
      Finder page() => find.byKey(const ValueKey('page'));
      // The first frame lays the route out offstage (hero measuring).
      await tester.pump();
      await tester.pump();
      expect(tester.getTopLeft(page()).dy, 540);
      await tester.pump(const Duration(milliseconds: 90));
      final mid = tester.getTopLeft(page()).dy;
      expect(mid, inExclusiveRange(0, 540));
      final dpr = tester.view.devicePixelRatio;
      expect(mid * dpr, closeTo((mid * dpr).roundToDouble(), 1e-6));
      await tester.pump(const Duration(milliseconds: 90));
      await tester.pump();
      expect(tester.getTopLeft(page()).dy, 0);
      expect(screenSlideDuration, const Duration(milliseconds: 180));
      // Close reverses: back down over the same time.
      Navigator.of(ctx).pop();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 90));
      expect(tester.getTopLeft(page()).dy, inExclusiveRange(0, 540));
      await tester.pump(const Duration(milliseconds: 100));
      expect(page(), findsNothing);
    });

    test('slide offsets are whole physical pixels', () {
      for (var i = 0; i <= 20; i++) {
        final o = slideOffsetAt(i / 20, 540, 2);
        expect(o * 2, (o * 2).roundToDouble());
      }
      expect(slideOffsetAt(1, 540, 2), 0);
      expect(slideOffsetAt(0, 540, 2), 540);
    });
  });

  group('reward claim (§8: icons fly to counters 400 ms)', () {
    Widget board({required bool target}) => MaterialApp(
      home: Scaffold(
        body: Stack(
          children: [
            if (target)
              const Positioned(
                right: 20,
                top: 10,
                child: RewardTarget(
                  key: ValueKey('target'),
                  icon: 'cur_gold',
                  child: SizedBox(width: 16, height: 16),
                ),
              ),
            Positioned(
              left: 100,
              top: 300,
              child: Builder(
                builder: (c) => GestureDetector(
                  key: const ValueKey('claim'),
                  behavior: HitTestBehavior.opaque,
                  onTap: () => RewardFly.launch(c),
                  child: const Row(
                    children: [
                      RewardSource(
                        icon: 'cur_gold',
                        child: SizedBox(width: 32, height: 32),
                      ),
                      SizedBox(width: 20),
                      RewardSource(
                        icon: 'cur_offerings',
                        child: SizedBox(width: 32, height: 32),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );

    testWidgets('each tile icon flies and all land within 400 ms', (
      tester,
    ) async {
      await tester.binding.setSurfaceSize(const Size(960, 540));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(board(target: true));
      await tester.tap(find.byKey(const ValueKey('claim')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));
      expect(find.byType(RewardFlyIcon), findsNWidgets(2));
      // Late in the flight the gold icon is near its counter.
      await tester.pump(const Duration(milliseconds: 290));
      final gold = find.byWidgetPredicate(
        (w) => w is RewardFlyIcon && w.icon == 'cur_gold',
      );
      if (gold.evaluate().isNotEmpty) {
        final at = tester.getCenter(gold);
        final to = tester.getCenter(find.byKey(const ValueKey('target')));
        expect((at - to).distance, lessThan(120));
      }
      await tester.pump(const Duration(milliseconds: 60));
      await tester.pump();
      expect(find.byType(RewardFlyIcon), findsNothing);
      expect(RewardFly.duration, const Duration(milliseconds: 400));
    });

    testWidgets('with no counter on screen icons head top-right', (
      tester,
    ) async {
      await tester.binding.setSurfaceSize(const Size(960, 540));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(board(target: false));
      await tester.tap(find.byKey(const ValueKey('claim')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      final icons = find.byType(RewardFlyIcon);
      expect(icons, findsWidgets);
      final at = tester.getCenter(icons.first);
      expect(at.dx, greaterThan(480));
      expect(at.dy, lessThan(300));
      await tester.pumpAndSettle();
      expect(find.byType(RewardFlyIcon), findsNothing);
    });

    testWidgets('Claim in the offline modal flies its five tiles', (
      tester,
    ) async {
      await tester.binding.setSurfaceSize(const Size(1920, 1080));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final now = DateTime.now();
      final g = GameModel(
        content: content,
        store: MemorySaveStore(),
        save: PlayerSave()
          ..tutorial = TutorialStep.done
          ..clearedChapter = 1
          ..clearedAct = 3
          ..lastSeenMs = now
              .subtract(const Duration(hours: 6))
              .millisecondsSinceEpoch,
        random: math.Random(1),
      );
      final chest = g.offlineChest(now)!;
      late BuildContext ctx;
      await tester.pumpWidget(
        app(
          Builder(
            builder: (c) {
              ctx = c;
              return const SizedBox();
            },
          ),
        ),
      );
      final done = showOfflineModal(ctx, t: t, g: g, chest: chest);
      await tester.pumpAndSettle();
      await tester.tap(find.text(t('offline.claim').toUpperCase()));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
      expect(find.byType(RewardFlyIcon), findsNWidgets(5));
      await tester.pump(const Duration(milliseconds: 200));
      await tester.pump();
      expect(find.byType(RewardFlyIcon), findsNothing);
      await tester.pumpAndSettle();
      expect(await done, isTrue);
      expect(g.s.gold, chest.gold);
    });
  });

  group('unlock moment (§8: card scales in with sparkles)', () {
    Widget card() => app(
      SizedBox(
        width: 960,
        height: 540,
        child: UnlockCard(t: t, cardKey: 'quests', icon: 'ui_quests'),
      ),
    );

    Transform scaleT(WidgetTester tester) =>
        tester.widget<Transform>(find.byKey(const ValueKey('unlock.scale')));

    testWidgets('scales in to exactly 1.0 with star sparkles', (tester) async {
      await tester.binding.setSurfaceSize(const Size(960, 540));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(card());
      expect(
        scaleT(tester).transform.entry(0, 0),
        closeTo(UnlockCard.startScale, 1e-9),
      );
      expect(scaleT(tester).filterQuality, FilterQuality.none);
      await tester.pump(const Duration(milliseconds: 120));
      expect(
        scaleT(tester).transform.entry(0, 0),
        greaterThan(UnlockCard.startScale),
      );
      await tester.pump(const Duration(milliseconds: 140));
      expect(scaleT(tester).transform.isIdentity(), isTrue);
      expect(scaleT(tester).filterQuality, isNull);
      // Sparkles: the kit star, 9 × 9, during the burst; none at rest.
      final stars = find.byWidgetPredicate(
        (w) => w is Kit && w.path.endsWith('star_on.png'),
      );
      var most = 0;
      for (var ms = 0; ms < 1000; ms += 50) {
        await tester.pump(const Duration(milliseconds: 50));
        most = math.max(most, stars.evaluate().length);
      }
      expect(most, greaterThan(0));
      await tester.pumpAndSettle();
      expect(stars, findsNothing);
    });

    test('battery saver and reduce flashing halve the sparkles', () {
      expect(SparkleBurst.countFor(8, const DisplaySettings()), 8);
      expect(
        SparkleBurst.countFor(8, const DisplaySettings(batterySaver: true)),
        4,
      );
      expect(
        SparkleBurst.countFor(8, const DisplaySettings(reduceFlashing: true)),
        4,
      );
    });

    testWidgets('reduce flashing: stars hold steady (no twinkle)', (
      tester,
    ) async {
      DisplaySettings.instance.value = const DisplaySettings(
        reduceFlashing: true,
      );
      await tester.pumpWidget(app(const SparkleBurst(count: 1, seed: 1)));
      final stars = find.byWidgetPredicate(
        (w) => w is Kit && w.path.endsWith('star_on.png'),
      );
      // One star, alive for its whole life: visible on every frame of it.
      final seen = <bool>[];
      for (var ms = 0; ms < 360; ms += 25) {
        await tester.pump(const Duration(milliseconds: 25));
        seen.add(stars.evaluate().isNotEmpty);
      }
      expect(seen.where((s) => s).length, greaterThan(8));
      final first = seen.indexOf(true);
      final last = seen.lastIndexOf(true);
      expect(seen.sublist(first, last + 1).every((s) => s), isTrue);
      await tester.pumpAndSettle();
    });
  });
}

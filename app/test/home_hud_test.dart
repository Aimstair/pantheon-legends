// Home HUD pieces against mockups 01, 02 and 09 (ui-spec §3.4, §3.5, §5.8).
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/app.dart';
import 'package:pantheon_legends/battle/battle_game.dart';
import 'package:pantheon_legends/battle/battle_runner.dart';
import 'package:pantheon_legends/core/boot.dart';
import 'package:pantheon_legends/save/player_save.dart';
import 'package:pantheon_legends/state/game.dart';
import 'package:pantheon_legends/ui/home_screen.dart';
import 'package:pantheon_legends/ui/kit.dart';
import 'package:pantheon_legends/ui/medallion.dart';
import 'package:pantheon_legends/ui/offline_modal.dart';
import 'package:pantheon_legends/ui/ult_overlay.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart' show Slot;

void main() {
  late Content content;
  late Strings t;

  setUpAll(() async {
    content = await Content.load((f) => File('assets/data/$f').readAsString());
    t = await Strings.load();
  });

  /// Home on a 1920 × 1080 surface at density 1: the UI grid runs at ×2.
  Future<GameModel> pumpHome(WidgetTester tester, PlayerSave save) async {
    await tester.binding.setSurfaceSize(const Size(1920, 1080));
    final g = GameModel(
      content: content,
      store: MemorySaveStore(),
      save: save,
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

  PlayerSave done() => PlayerSave()
    ..tutorial = TutorialStep.done
    ..clearedChapter = 1
    ..clearedAct = 2
    ..act = 3;

  group('Home bottom band (ui-spec §3.4, mockup 01)', () {
    testWidgets('the offline chest shows only when a chest is due and opens '
        'the Offline rewards modal', (tester) async {
      final g = await pumpHome(tester, done());
      final chest = find.byKey(const ValueKey('home-chest'));
      expect(chest, findsNothing);

      g.markSeen(
        DateTime.now().subtract(const Duration(hours: 2, minutes: 10)),
      );
      await tester.pump();
      expect(chest, findsOneWidget);
      // At (672, 450) on the grid, the 52 px art at 1:1 (rule 8).
      expect(tester.getRect(chest), const Rect.fromLTWH(1344, 900, 104, 104));
      expect(
        find.text(t('home.chest_timer', {'time': '2h 10m'}).toUpperCase()),
        findsOneWidget,
      );

      await tester.tap(chest);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.byType(OfflineCard), findsOneWidget);
      // The coin steps aside while the modal is up.
      expect(chest, findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('no chest during the tutorial', (tester) async {
      final g = await pumpHome(
        tester,
        PlayerSave()..tutorial = TutorialStep.levelUp,
      );
      g.markSeen(DateTime.now().subtract(const Duration(hours: 3)));
      await tester.pump();
      expect(find.byKey(const ValueKey('home-chest')), findsNothing);
    });

    testWidgets('the summon badge is 40 × 18 at (900, 404) with a 2 px ink '
        'edge; the glow and the 14 px bold plaque label', (tester) async {
      await pumpHome(
        tester,
        done()..offerings = content.gacha.price.offeringsPerSummon * 124,
      );
      final badge = find.byKey(const ValueKey('summon-badge'));
      expect(summonBadge, const Size(40, 18));
      expect(tester.getRect(badge), const Rect.fromLTWH(1800, 808, 80, 36));
      final box = tester.widget<Container>(badge).decoration! as BoxDecoration;
      expect(
        (box.border! as Border).top,
        const BorderSide(color: ink, width: 2),
      );
      expect(find.text('x124'), findsOneWidget);

      expect(
        tester.getRect(find.byKey(const ValueKey('summon-glow'))),
        const Rect.fromLTWH(1600, 760, 288, 288),
      );

      final label = tester.widget<Text>(
        find.text(t('home.nav.summon').toUpperCase()),
      );
      expect(label.style!.fontSize, summonLabelSize);
      expect(summonLabelSize, 14);
      expect(label.style!.fontWeight, FontWeight.w700);
      // Q65: cream with an ink outline on the wooden plaque.
      expect(label.style!.color, cream);
      expect(label.style!.shadows, isNotEmpty);
      expect(label.style!.shadows!.every((s) => s.color == ink), isTrue);
    });

    testWidgets('no badge below one summon\'s price', (tester) async {
      await pumpHome(tester, done()..offerings = 0);
      expect(find.byKey(const ValueKey('summon-badge')), findsNothing);
    });

    testWidgets('Lv plaque: small gold LV and the outlined number; the pet '
        'plaque is 10 px grey without an outline', (tester) async {
      await pumpHome(tester, done()..summonerLevel = 23);
      final lv = find.byKey(const ValueKey('lv-label'));
      final prefix = t('home.player.lv', {'level': ''}).trim().toUpperCase();
      final small = tester.widget<Text>(
        find.descendant(of: lv, matching: find.text(prefix)),
      );
      expect(small.style!.fontSize, 8);
      expect(small.style!.color, gold);
      expect(
        find.descendant(of: lv, matching: find.widgetWithText(NumText, '23')),
        findsOneWidget,
      );

      final pet = tester.widget<PixText>(
        find.byWidgetPredicate(
          (w) => w is PixText && w.text == t('home.pet.none'),
        ),
      );
      expect(pet.size, 10);
      expect(pet.outline, isFalse);
      expect(pet.color, isNot(cream));
    });
  });

  group('ready medallion (ui-spec §3.4)', () {
    Widget medallion(double energy) => MaterialApp(
      home: Center(
        child: UltMedallion(
          unitId: 'zeus',
          shiny: false,
          label: 'ZEUS',
          energy: energy,
          hp: 1,
          dead: false,
          tapLabel: 'TAP!',
          onTap: () {},
        ),
      ),
    );

    testWidgets('four star_on sparkles round a ready medallion only', (
      tester,
    ) async {
      await tester.pumpWidget(medallion(0.5));
      expect(find.byKey(const ValueKey('sparkle0')), findsNothing);
      await tester.pumpWidget(medallion(1));
      for (var i = 0; i < 4; i++) {
        expect(find.byKey(ValueKey('sparkle$i')), findsOneWidget);
      }
      expect(sparkleOffsets, hasLength(4));
      final kit = tester.widget<Kit>(
        find.descendant(
          of: find.byKey(const ValueKey('sparkle0')),
          matching: find.byType(Kit),
        ),
      );
      expect(kit.path, Kit.built('star_on'));
      expect((kit.width, kit.height), (9.0, 9.0)); // 1:1, rule 8
    });
  });

  group('damage numbers (ui-spec §3.5, mockup 01)', () {
    test('16 UI units, crits 1.5× (24), labels 12', () {
      expect(FloatStyle.sizeOf('dmg'), 16);
      expect(FloatStyle.sizeOf('heal'), 16);
      expect(FloatStyle.sizeOf('crit'), 24);
      expect(FloatStyle.sizeOf('buff'), 12);
      expect(FloatStyle.outlineUi, 1);
    });

    test('numbers rise 12 units and fade over 600 ms; labels last 0.8 s', () {
      expect(ShowTiming.numberMs, 600);
      final n = FloatText(0, 0, '612', 'dmg');
      // Q49 (owner 2026-12-14): a 100 ms pop settles first, "then the
      // existing 600 ms rise and fade", so a number lives pop + 600 ms.
      expect(n.life, closeTo(ShowTiming.popMs / 1000 + 0.6, 1e-9));
      expect(FloatText(0, 0, 'ATK', 'buff').life, 0.8);
      expect(FloatStyle.riseAt(0), 0);
      expect(FloatStyle.riseAt(0.5), 6);
      expect(FloatStyle.riseAt(1), FloatStyle.riseUi);
      expect(FloatStyle.riseUi, 12);
      n.age = ShowTiming.popMs / 1000 + 0.3;
      expect(n.progress, closeTo(0.5, 1e-9));
    });

    test('they start above the HP bar, labels above the numbers', () {
      expect(FloatStyle.gapOf('dmg'), greaterThan(0));
      expect(FloatStyle.gapOf('buff'), FloatStyle.gapUi + FloatStyle.numberUi);
    });

    test('contact shadow is 68 × 9 UI units', () {
      expect(BattleGame.shadowUiW, 68);
      expect(BattleGame.shadowUiH, 9);
      expect(BattleGame.uiPerWorld, 1.5);
    });
  });

  group('Pantheon Chain counter (mockup 09)', () {
    test('two lines: CHAIN x2, then the bonus and the prompt', () {
      final (count, prompt) = UltOverlay.chainLines(t, 2, 20);
      expect(count, 'CHAIN x2');
      expect(prompt, '+20% · ${t('home.chain_prompt')}');
    });
  });

  group('T5a spotlight (ui-spec §5.8, mockup 02)', () {
    test('dims 50% through a radius-52 hole that alone takes taps', () {
      expect(spotDim, 0.5);
      final p = SpotlightPainter(const Offset(195, 467));
      expect(p.hitTest(const Offset(195, 467)), isFalse);
      expect(p.hitTest(const Offset(195, 467 - 51)), isFalse);
      expect(p.hitTest(const Offset(195, 467 - 53)), isTrue);
      expect(p.hitTest(const Offset(800, 100)), isTrue);
    });

    testWidgets('the first full medallion in the tutorial act gets the '
        'spotlight, the gold ring and the 0.3x badge', (tester) async {
      final g = await pumpHome(
        tester,
        PlayerSave()..tutorial = TutorialStep.battle,
      );
      final spot = find.byKey(const ValueKey('ult-spotlight'));
      for (var i = 0; i < 1500 && spot.evaluate().isEmpty; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(spot, findsOneWidget, reason: 'no ultimate filled in Act 1');
      final ring = tester.getRect(find.byKey(const ValueKey('ult-ring')));
      expect(ring.size, const Size(208, 208)); // 104 × 104 at ×2
      expect(spotRing, 104);
      final badge = find.byKey(const ValueKey('slow-badge'));
      expect(tester.getTopLeft(badge), const Offset(1288, 112)); // (644, 56)
      expect(
        find.descendant(of: badge, matching: find.text(t('ftue.speed.badge'))),
        findsOneWidget,
      );
      // The ring sits on the target, whose TAP! tab is inside the hole.
      final tap = find.text(t('home.tap_ult').toUpperCase());
      final target = [
        for (var i = 0; i < tap.evaluate().length; i++)
          tester.getCenter(tap.at(i)),
      ].firstWhere((c) => (c - ring.center).distance < spotHole * 2);
      await tester.tapAt(target);
      await tester.pump(const Duration(milliseconds: 100));
      expect(spot, findsNothing);
      expect(g.s.tutorial, TutorialStep.battle);
      expect(tester.takeException(), isNull);
    });
  });
}

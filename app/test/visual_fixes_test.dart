// Mockup fixes for results, boot, age, modes and bag (C7: a test per rule).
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
import 'package:pantheon_legends/ui/bag_screen.dart';
import 'package:pantheon_legends/ui/boot_screen.dart';
import 'package:pantheon_legends/ui/kit.dart';
import 'package:pantheon_legends/ui/modes_screen.dart';
import 'package:pantheon_legends/ui/result_modal.dart';
import 'package:pantheon_legends/ui/unlock_popup.dart';
import 'package:pl_content/pl_content.dart';

import 'goldens/golden_kit.dart' show loadGoldenFonts;

void main() {
  late Content content;
  late Strings t;

  setUpAll(() async {
    content = await Content.load((f) => File('assets/data/$f').readAsString());
    t = await Strings.load();
    // The pixel fonts, so rows lay out at their real widths.
    await loadGoldenFonts();
  });

  GameModel model(PlayerSave s) => GameModel(
    content: content,
    store: MemorySaveStore(),
    save: s,
    random: math.Random(3),
  );

  Widget app(GameModel g, Widget home) => ProviderScope(
    overrides: [
      gameProvider.overrideWithValue(g),
      stringsProvider.overrideWithValue(t),
    ],
    child: PantheonLegendsApp(home: home),
  );

  group('act names', () {
    test('markup and the boss note are stripped', () {
      expect(actDisplayName("**Gorgon's Garden** (Medusa)"), "Gorgon's Garden");
      expect(actDisplayName('The Satyr Grove'), 'The Satyr Grove');
      expect(actDisplayName('**Bold** only'), 'Bold only');
      // Brackets inside a name stay; only a trailing note goes.
      expect(actDisplayName('A (b) c'), 'A (b) c');
    });

    test('every act name in strings.json displays without markup', () {
      var checked = 0;
      for (final c in content.stages.chapters) {
        for (var a = 1; a <= 10; a++) {
          if (t('act.${c.id}.$a') == 'act.${c.id}.$a') continue;
          final shown = actRowLine(t, c.id, a);
          expect(shown, isNot(contains('**')), reason: '${c.id}-$a');
          expect(shown, isNot(endsWith(')')), reason: '${c.id}-$a');
          expect(shown, startsWith('Act ${c.id}-$a · '));
          checked++;
        }
      }
      expect(checked, greaterThanOrEqualTo(10));
    });
  });

  // Q60: the mockups' 62 % over their brighter battle reads as 50 % over
  // the game's backgrounds.
  testWidgets('result, wipe and mode-result barriers are ink at 50 %', (
    tester,
  ) async {
    expect(modalBarrier, const Color(0x800D0B14));
    final g = model(PlayerSave()..tutorial = TutorialStep.done);
    late BuildContext ctx;
    await tester.pumpWidget(
      app(
        g,
        Builder(
          builder: (c) {
            ctx = c;
            return const SizedBox();
          },
        ),
      ),
    );
    Color barrier() =>
        tester.widgetList<ModalBarrier>(find.byType(ModalBarrier)).last.color!;

    showWipeModal(ctx, t: t, g: g, canRevive: true);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(barrier(), modalBarrier);
    Navigator.of(ctx).pop();
    await tester.pump(const Duration(milliseconds: 400));

    showModeResultModal(
      ctx,
      t: t,
      title: 'x',
      win: true,
      line: 'y',
      rewards: const [],
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(barrier(), modalBarrier);
  });

  testWidgets('the wipe card shows the boss bar only with a boss HP', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(1920, 1080));
    // Act 1-5 is Medusa's.
    final g = model(
      PlayerSave()
        ..tutorial = TutorialStep.done
        ..act = 5,
    );
    final card = WipeCard(t: t, g: g, canRevive: true, onChoice: (_) {});
    expect(card.bossId, 'medusa');
    await tester.pumpWidget(app(g, card));
    expect(find.byKey(const ValueKey('wipe.boss_hp')), findsNothing);

    await tester.pumpWidget(
      app(
        g,
        WipeCard(t: t, g: g, canRevive: true, bossHp: 0.38, onChoice: (_) {}),
      ),
    );
    final bar = tester.widget<FractionallySizedBox>(
      find.byKey(const ValueKey('wipe.boss_hp')),
    );
    expect(bar.widthFactor, 0.38);
    expect(
      find.textContaining(
        t('result.boss_left', {'boss': t('enemy.medusa.name'), 'pct': 38}),
      ),
      findsOneWidget,
    );
    await tester.binding.setSurfaceSize(null);
  });

  testWidgets('a wipe with no boss closes the card up instead of a gap', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(1920, 1080));
    // Act 1-5 is Medusa's: with a boss HP the bar shows; without, none.
    final g = model(
      PlayerSave()
        ..tutorial = TutorialStep.done
        ..act = 5,
    );
    Future<double> reviveTop(double? hp) async {
      await tester.pumpWidget(
        app(
          g,
          WipeCard(t: t, g: g, canRevive: true, bossHp: hp, onChoice: (_) {}),
        ),
      );
      final scale = 1080 / 540;
      return tester.getTopLeft(find.byType(KitButton).first).dy / scale;
    }

    final withBoss = await reviveTop(0.5);
    expect(find.byKey(const ValueKey('wipe.short_card')), findsNothing);
    final noBoss = await reviveTop(null);
    expect(find.byKey(const ValueKey('wipe.short_card')), findsOneWidget);
    expect(
      tester.getSize(find.byKey(const ValueKey('wipe.short_card'))).height,
      360 - wipeNoBossLift,
    );
    expect(withBoss - noBoss, closeTo(wipeNoBossLift, 0.01));
    await tester.binding.setSurfaceSize(null);
  });

  testWidgets('story tiles show sigils and fate threads from the data', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(1920, 1080));
    final g = model(
      PlayerSave()
        ..tutorial = TutorialStep.done
        ..chapter = 1
        ..act = 3
        ..clearedChapter = 1
        ..clearedAct = 2,
    );
    await tester.pumpWidget(app(g, const ModesScreen()));
    await tester.pump(const Duration(milliseconds: 100));
    final eco = content.economy;
    expect(find.text(t('item.sigil.greek')), findsWidgets);
    expect(find.text(t('item.fate_thread')), findsOneWidget);
    expect(find.text('${eco.sigils.firstClear}'), findsWidgets);
    expect(find.text('${eco.sigils.replay}'), findsWidgets);
    // Act 1-3 has no boss: the plain first-clear amount.
    expect(find.text('${eco.fateThreads.storyFirstClear}'), findsWidgets);
    // Gold under 1,000 is whole; 1,000 and more is one decimal K/M.
    for (final w in tester.widgetList<Text>(find.byType(Text))) {
      final s = w.data ?? w.textSpan?.toPlainText() ?? '';
      expect(s, isNot(matches(RegExp(r'^\d+\.\d+$'))), reason: s);
    }
    await tester.binding.setSurfaceSize(null);
  });

  test('fmtNum keeps the number rule', () {
    expect(fmtNum(999), '999');
    expect(fmtNum(1000), '1.0K');
    expect(fmtNum(10200), '10.2K');
    expect(fmtNum(10000000), '10.0M');
  });

  test('only earned-wall items say they are never sold', () {
    expect(itemEarnedOnly(content, 'dust'), isTrue);
    expect(itemEarnedOnly(content, 'sigil.greek'), isTrue);
    expect(itemEarnedOnly(content, 'ore'), isTrue);
    expect(itemEarnedOnly(content, 'offerings'), isFalse); // earned or bought
    expect(itemEarnedOnly(content, 'ichor'), isFalse); // premium
  });

  testWidgets('the bag source panel has the heading and never-sold note', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(1920, 1080));
    final g = model(PlayerSave()..tutorial = TutorialStep.done);
    g.s.items['dust'] = 20;
    await tester.pumpWidget(app(g, const BagScreen()));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text(t('common.where_to_get').toUpperCase()), findsOneWidget);
    expect(find.byKey(const ValueKey('bag.never_sold')), findsOneWidget);
    expect(find.byType(SortCaret), findsOneWidget);
    await tester.binding.setSurfaceSize(null);
  });

  group('boot', () {
    test('the tip line reads boot.tip with tip.N', () {
      expect(bootTipCount(t), greaterThan(0));
      expect(bootTipLine(t, 1), t('boot.tip', {'tip': t('tip.1')}));
    });

    test('the logo sweeps for 8 frames every 2 s', () {
      expect(logoSweepFrame(Duration.zero), 0);
      expect(logoSweepFrame(const Duration(milliseconds: 600)), 7);
      expect(logoSweepFrame(const Duration(milliseconds: 700)), isNull);
      expect(logoSweepFrame(const Duration(seconds: 2)), 0);
    });

    test('the backdrop pans slowly, within its range', () {
      expect(bootPan(Duration.zero), 0);
      // 0.5 world px per 12 fps frame: 6 px a second.
      expect(bootPan(const Duration(seconds: 1)), bootFps * bootPanStep);
      expect(bootPan(const Duration(hours: 1)), bootPanMax);
    });

    test('the backdrop scales by whole physical pixels and covers', () {
      for (final (size, dpr) in [
        (const Size(960, 540), 2.0),
        (const Size(915, 412), 2.625),
        (const Size(1280, 720), 1.5),
        (const Size(800, 360), 3.0),
      ]) {
        final k = BootBackdrop.physPerWorld(size, dpr);
        expect(k, isA<int>());
        expect(360 * k, greaterThanOrEqualTo(size.height * dpr - 0.5));
      }
    });
  });

  test('age rows dim with distance from the centre', () {
    expect(ageYearColor(0), Colors.white);
    expect(ageYearColor(1), const Color(0xFFB3ABC0));
    expect(ageYearColor(2), const Color(0xFF847C96));
  });

  test('unlock lines set digit runs in Silkscreen', () {
    final spans = unlockLineSpans('90 seconds, up to 5.').children!;
    final digits = [
      for (final s in spans.cast<TextSpan>())
        if (s.style?.fontFamily == 'Silkscreen') s.text,
    ];
    expect(digits, ['90', '5']);
  });
}

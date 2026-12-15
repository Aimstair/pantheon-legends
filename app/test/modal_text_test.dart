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
import 'package:pantheon_legends/ui/result_modal.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';

/// The battle-result dialogs as the game opens them (found on the A73:
/// without a Material ancestor every label drew Flutter's fallback
/// underline), and the first-clear hint placement (ftue T6).
void main() {
  late Content content;
  late Strings t;

  setUpAll(() async {
    content = await Content.load((f) => File('assets/data/$f').readAsString());
    t = await Strings.load();
  });

  GameModel model() {
    final g = GameModel(
      content: content,
      store: MemorySaveStore(),
      save: PlayerSave()..tutorial = TutorialStep.done,
      random: math.Random(1),
    );
    g.s.roster.add(OwnedUnit(iid: 1, unitId: 'hoplite', level: 1));
    g.s.squad[Slot.fl] = 1;
    g.s.nextIid = 2;
    return g;
  }

  final win = RunResult(
    outcome: RunOutcome.win,
    wavesCleared: 15,
    ticks: 120 * 1000 ~/ BattleSim.tickMs,
    damageByUnit: const {},
    kills: const {},
    revivesUsed: 0,
  );
  const rewards = ActRewards(
    offerings: 1000,
    gold: 72400,
    xpScrolls: 482,
    firstClear: true,
    summonerLevelsGained: 0,
    sigils: 10,
    myth: 'greek',
  );

  Future<BuildContext> pump(WidgetTester tester, GameModel g) async {
    await tester.binding.setSurfaceSize(const Size(1920, 1080));
    late BuildContext ctx;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          gameProvider.overrideWithValue(g),
          stringsProvider.overrideWithValue(t),
        ],
        child: PantheonLegendsApp(
          home: Builder(
            builder: (c) {
              ctx = c;
              return const SizedBox();
            },
          ),
        ),
      ),
    );
    return ctx;
  }

  /// Every label's resolved style has no decoration.
  void expectNoUnderlines(WidgetTester tester) {
    final texts = tester.widgetList<RichText>(find.byType(RichText)).toList();
    expect(texts, isNotEmpty);
    for (final rt in texts) {
      final d = rt.text.style?.decoration;
      expect(
        d == null || d == TextDecoration.none,
        isTrue,
        reason: '"${rt.text.toPlainText()}" is decorated with $d',
      );
    }
  }

  testWidgets('result clear labels are not underlined', (tester) async {
    final g = model();
    final ctx = await pump(tester, g);
    showResultModal(ctx, t: t, g: g, result: win, rewards: rewards);
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text(t('result.victory').toUpperCase()), findsOneWidget);
    expectNoUnderlines(tester);
  });

  testWidgets('wipe labels are not underlined', (tester) async {
    final g = model();
    final ctx = await pump(tester, g);
    showWipeModal(ctx, t: t, g: g, canRevive: true);
    await tester.pump(const Duration(milliseconds: 400));
    expectNoUnderlines(tester);
  });

  testWidgets('the first-clear hint stays clear of the reward tiles', (
    tester,
  ) async {
    final g = model();
    final ctx = await pump(tester, g);
    showResultModal(
      ctx,
      t: t,
      g: g,
      result: win,
      rewards: rewards,
      firstTutorial: true,
    );
    await tester.pump(const Duration(milliseconds: 400));
    final hint = tester.getRect(find.byType(HintBubble));
    for (final label in [
      t('item.offerings'),
      t('item.xp_scroll'),
      t('item.gold'),
      t('item.sigil.greek'),
    ]) {
      final tile = tester.getRect(find.text(label));
      expect(hint.overlaps(tile), isFalse, reason: '$label is covered');
    }
  });
}

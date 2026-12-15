import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/app.dart';
import 'package:pantheon_legends/core/boot.dart';
import 'package:pantheon_legends/save/player_save.dart';
import 'package:pantheon_legends/state/game.dart';
import 'package:pantheon_legends/ui/offline_modal.dart';
import 'package:pantheon_legends/ui/unlock_popup.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';

/// Offline chest (economy §11.6, ui-spec §6.15) and unlock cards
/// (ftue §4, ui-spec §6.17).
void main() {
  late Content content;
  late Strings t;

  setUpAll(() async {
    content = await Content.load((f) => File('assets/data/$f').readAsString());
    t = await Strings.load();
  });

  GameModel model(PlayerSave s) => GameModel(
    content: content,
    store: MemorySaveStore(),
    save: s,
    random: math.Random(1),
  );

  final now = DateTime(2026, 12, 14, 12);
  int ago(Duration d) => now.subtract(d).millisecondsSinceEpoch;

  group('offline chest', () {
    test('none during the tutorial, on first launch or under 10 minutes', () {
      expect(
        model(
          PlayerSave()
            ..tutorial = TutorialStep.battle
            ..lastSeenMs = ago(const Duration(hours: 3)),
        ).offlineChest(now),
        isNull,
      );
      expect(
        model(PlayerSave()..tutorial = TutorialStep.done).offlineChest(now),
        isNull,
      );
      expect(
        model(
          PlayerSave()
            ..tutorial = TutorialStep.done
            ..lastSeenMs = ago(const Duration(minutes: 9)),
        ).offlineChest(now),
        isNull,
      );
    });

    test('pays the economy rules, capped, and no Offerings before Othrys', () {
      final g = model(
        PlayerSave()
          ..tutorial = TutorialStep.done
          ..clearedChapter = 1
          ..clearedAct = 4
          ..lastSeenMs = ago(const Duration(hours: 30)),
      );
      final c = g.offlineChest(now)!;
      final r = Rewards(content);
      final cap = r.offlineHours(0);
      final pay = r.offline(
        Duration(hours: cap.ceil() + 5),
        bestD: g.offlineBestD(),
        chaptersCleared: 0,
      );
      expect(c.capHours, cap);
      expect(c.gold, pay.gold);
      expect(c.ore, pay.ore);
      expect(c.dust, pay.dust);
      expect(c.offerings, 0, reason: 'economy §3.4: none before Chapter 1');
      expect(c.xpScrolls, (pay.xp / content.economy.xpGold.xpScroll).floor());
      expect(c.gold, greaterThan(0));
    });

    test('claiming adds the rewards and resets the clock', () {
      final g = model(
        PlayerSave()
          ..tutorial = TutorialStep.done
          ..clearedChapter = 1
          ..clearedAct = 3
          ..lastSeenMs = ago(const Duration(hours: 2)),
      );
      final c = g.offlineChest(now)!;
      final gold0 = g.s.gold;
      g.claimOffline(c);
      expect(g.s.gold, gold0 + c.gold);
      expect(g.s.ore, c.ore);
      expect(g.s.offlineClaimed, isTrue);
      expect(g.offlineChest(DateTime.now()), isNull);
    });

    testWidgets('the modal shows the five tiles and Claim pays', (
      tester,
    ) async {
      await tester.binding.setSurfaceSize(const Size(1920, 1080));
      final g = model(
        PlayerSave()
          ..tutorial = TutorialStep.done
          ..clearedChapter = 1
          ..clearedAct = 3
          ..lastSeenMs = ago(const Duration(hours: 6, minutes: 42)),
      );
      final chest = g.offlineChest(now)!;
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
      final done = showOfflineModal(ctx, t: t, g: g, chest: chest);
      await tester.pumpAndSettle();
      expect(find.text(t('offline.title').toUpperCase()), findsOneWidget);
      // The away line is uppercase, 14 px gold (mockup 12).
      expect(find.textContaining('6H 42M'), findsOneWidget);
      for (final k in [
        'item.gold',
        'item.xp_scroll',
        'item.ore',
        'item.offerings',
        'item.dust',
      ]) {
        expect(find.text(t(k)), findsOneWidget);
      }
      expect(find.text(t('offline.no_offerings_yet')), findsOneWidget);
      await tester.tap(find.text(t('offline.claim').toUpperCase()));
      await tester.pumpAndSettle();
      expect(await done, isTrue);
      expect(g.s.gold, chest.gold);
      expect(tester.takeException(), isNull);
    });
  });

  group('unlock cards', () {
    test('every card has its strings and icon', () {
      for (final e in unlockCards.entries) {
        expect(
          content.unlocks.unlocks.any((u) => u.system == e.key),
          isTrue,
          reason: e.key,
        );
        expect(t.has('unlock.${e.value.$1}'), isTrue, reason: e.key);
        expect(t.has('unlock.${e.value.$1}.line'), isTrue, reason: e.key);
        expect(
          File('assets/icons/${e.value.$2}.png').existsSync(),
          isTrue,
          reason: e.value.$2,
        );
      }
    });

    test('one card at a time, in data order, only after the tutorial', () {
      final g = model(PlayerSave()..summonerLevel = 12);
      const avail = {'auto_ult', 'evolution', 'infinite', 'legend'};
      expect(g.dueUnlock(avail), isNull, reason: 'tutorial not finished');
      g.s.tutorial = TutorialStep.done;
      expect(g.dueUnlock(avail), 'auto_ult');
      g.markUnlockSeen('auto_ult');
      expect(g.dueUnlock(avail), 'evolution');
      g.markUnlockSeen('evolution');
      expect(g.dueUnlock(avail), isNull, reason: 'Infinite needs Chapter 1');
      g.s
        ..clearedChapter = 1
        ..clearedAct = 10;
      expect(g.dueUnlock(avail), 'infinite');
    });

    test('a system not built yet never shows', () {
      final g = model(
        PlayerSave()
          ..tutorial = TutorialStep.done
          ..summonerLevel = 5,
      );
      expect(g.dueUnlock(const {}), isNull);
    });
  });
}

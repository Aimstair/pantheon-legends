// Quests, Mail and Chat side panels, the Profile modal and the Helper
// picker on local preview data (cloud M6 not built): each renders on the
// 16:9 phone (960 grid) and the 20:9 phone (1200 grid) without overflow,
// shows its mockup's parts, and every server-owned action shows the
// offline toast (`state.offline`) without changing the save (C4, C7).
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/app.dart';
import 'package:pantheon_legends/core/boot.dart';
import 'package:pantheon_legends/preview/panels_preview.dart';
import 'package:pantheon_legends/save/player_save.dart';
import 'package:pantheon_legends/state/game.dart';
import 'package:pantheon_legends/ui/chat_panel.dart';
import 'package:pantheon_legends/ui/helper_picker.dart';
import 'package:pantheon_legends/ui/mail_panel.dart';
import 'package:pantheon_legends/ui/profile_modal.dart';
import 'package:pantheon_legends/ui/quests_panel.dart';
import 'package:pantheon_legends/ui/side_panel.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart' show Slot;

import 'goldens/golden_kit.dart' show loadGoldenFonts;

/// Opens [open] once the host is on screen.
class _Host extends StatefulWidget {
  const _Host(this.open, {super.key});
  final Future<Object?> Function(BuildContext) open;

  @override
  State<_Host> createState() => _HostState();
}

class _HostState extends State<_Host> {
  Object? result;
  bool done = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      result = await widget.open(context);
      done = true;
    });
  }

  @override
  Widget build(BuildContext context) =>
      const ColoredBox(color: Color(0xFF151A33), child: SizedBox.expand());
}

void main() {
  late Content content;
  late Strings t;

  setUpAll(() async {
    content = await Content.load((f) => File('assets/data/$f').readAsString());
    t = await Strings.load();
    // The real pixel fonts, so overflow checks measure the shipped text.
    await loadGoldenFonts();
  });

  GameModel game({int level = 23, int? birthYear = 1990}) {
    final g = GameModel(
      content: content,
      store: MemorySaveStore(),
      save: PlayerSave()
        ..tutorial = TutorialStep.done
        ..birthYear = birthYear
        ..summonerLevel = level
        ..chapter = 1
        ..act = 3
        ..offerings = 12400,
      random: math.Random(3),
    );
    for (final (i, id) in ['zeus', 'hoplite', 'heracles', 'odysseus'].indexed) {
      g.s.roster.add(OwnedUnit(iid: i + 1, unitId: id, level: 30, stars: 1));
    }
    g.s.squad[Slot.bl] = 1;
    g.s.squad[Slot.br] = 2;
    g.s.squad[Slot.fl] = 3;
    g.s.squad[Slot.fr] = 4;
    g.s.nextIid = 5;
    return g;
  }

  String saveOf(GameModel g) => jsonEncode(g.s.toJson());

  /// Lets a route open or close (180 ms) and the next frame build.
  Future<void> settle(WidgetTester tester) async {
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump();
  }

  Future<GlobalKey<_HostState>> pump(
    WidgetTester tester,
    GameModel g,
    Future<Object?> Function(BuildContext) open, {
    Size px = const Size(1920, 1080),
  }) async {
    await tester.binding.setSurfaceSize(px / 2);
    tester.view.devicePixelRatio = 2;
    tester.view.physicalSize = px;
    addTearDown(() => tester.binding.setSurfaceSize(null));
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    final key = GlobalKey<_HostState>();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          gameProvider.overrideWithValue(g),
          stringsProvider.overrideWithValue(t),
        ],
        child: PantheonLegendsApp(home: _Host(open, key: key)),
      ),
    );
    await tester.pump();
    await settle(tester);
    expect(tester.takeException(), isNull);
    return key;
  }

  /// Taps [finder], checks the offline toast shows and the save is the
  /// same, then lets the toast time out.
  Future<void> expectOffline(
    WidgetTester tester,
    GameModel g,
    Finder finder,
  ) async {
    final before = saveOf(g);
    await tester.tap(finder);
    await tester.pump();
    expect(find.text(t('state.offline')), findsOneWidget);
    expect(saveOf(g), before);
    await tester.pump(const Duration(milliseconds: 2100));
    expect(find.text(t('state.offline')), findsNothing);
  }

  const phones = [Size(1920, 1080), Size(2400, 1080)];

  group('side panel', () {
    test('slides in whole units and settles at 0', () {
      expect(panelSlideAt(0), sidePanelWidth);
      expect(panelSlideAt(1), 0);
      for (var i = 0; i <= 10; i++) {
        final s = panelSlideAt(i / 10);
        expect(s, s.roundToDouble());
      }
    });

    test('timers show the largest two units', () {
      expect(fmtSpan(const Duration(hours: 7, minutes: 18)), '7h 18m');
      expect(fmtSpan(const Duration(days: 29)), '29d');
      expect(fmtSpan(const Duration(days: 2, hours: 4, minutes: 9)), '2d 4h');
      expect(fmtSpan(const Duration(seconds: 45)), '45s');
    });

    test('quest resets: daily at 00:00 UTC, weekly on Monday', () {
      final now = DateTime.utc(2026, 12, 14, 16, 42); // a Monday
      expect(
        questResetIn(QuestTab.daily, now),
        const Duration(hours: 7, minutes: 18),
      );
      expect(
        questResetIn(QuestTab.weekly, now),
        const Duration(days: 6, hours: 7, minutes: 18),
      );
    });

    testWidgets('anchors to its edge on both phones; tap outside closes', (
      tester,
    ) async {
      for (final px in phones) {
        final host = await pump(tester, game(), openQuests, px: px);
        final w = px.width / 2;
        final panel = tester.getRect(
          find.byKey(const ValueKey('side_panel.panel')),
        );
        expect(panel.right, closeTo(w, 0.01));
        // Q59 revised: the tall stage, 540 units tall, so 420 units at the
        // height scale on every phone, full height.
        expect(
          panel.width,
          closeTo(sidePanelWidth * px.height / 2 / 540, 0.01),
        );
        expect(panel.height, closeTo(px.height / 2, 0.01));
        await tester.tapAt(const Offset(40, 200));
        await settle(tester);
        expect(find.byType(QuestsPanel), findsNothing);
        expect(host.currentState!.done, isTrue);
      }
    });
  });

  group('Quests', () {
    testWidgets('renders on 16:9 and 20:9 without overflow', (tester) async {
      for (final px in phones) {
        await pump(tester, game(), openQuests, px: px);
        expect(find.text(t('quests.title').toUpperCase()), findsOneWidget);
        expect(find.byKey(const ValueKey('quests.reset')), findsOneWidget);
        final daily = content.rewards.quests.daily;
        for (final q in daily.pool.take(daily.pick)) {
          expect(find.byKey(ValueKey('quests.row.${q.id}')), findsOneWidget);
        }
        expect(find.byKey(const ValueKey('quests.bonus')), findsOneWidget);
        await tester.tap(find.byKey(const ValueKey('quests.tab.weekly')));
        await tester.pump();
        final weekly = content.rewards.quests.weekly;
        for (final q in weekly.pool.take(weekly.pick)) {
          expect(find.byKey(ValueKey('quests.row.${q.id}')), findsOneWidget);
        }
        await tester.tap(find.byKey(const ValueKey('quests.tab.achievements')));
        await tester.pump();
        expect(find.byKey(const ValueKey('quests.bonus')), findsNothing);
        expect(
          find.byKey(
            ValueKey('quests.row.${content.rewards.achievements.first.id}'),
          ),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);
        await tester.tapAt(const Offset(20, 20));
        await settle(tester);
      }
    });

    testWidgets('Claim and Claim all are online only', (tester) async {
      final g = game();
      await pump(tester, g, openQuests);
      final first = content.rewards.quests.daily.pool.first;
      await expectOffline(
        tester,
        g,
        find.byKey(ValueKey('quests.btn.${first.id}')),
      );
      await expectOffline(
        tester,
        g,
        find.byKey(const ValueKey('quests.claim_all')),
      );
    });

    testWidgets('Go closes the panel and hands over the event', (tester) async {
      String? went;
      final pool = content.rewards.quests.daily.pool;
      await pump(tester, game(), (c) => openQuests(c, onGo: (e) => went = e));
      // Row 2 is under way in the preview: its button is Go.
      await tester.tap(find.byKey(ValueKey('quests.btn.${pool[1].id}')));
      await settle(tester);
      expect(find.byType(QuestsPanel), findsNothing);
      expect(went, pool[1].event);
    });
  });

  group('Mail', () {
    testWidgets('renders on 16:9 and 20:9 without overflow', (tester) async {
      for (final px in phones) {
        await pump(tester, game(), openMail, px: px);
        expect(find.byKey(const ValueKey('mail.open')), findsOneWidget);
        expect(find.byKey(const ValueKey('mail.unread')), findsOneWidget);
        expect(find.text(t('mail.welcome.title')), findsOneWidget);
        expect(find.byKey(const ValueKey('mail.row.invite')), findsOneWidget);
        expect(tester.takeException(), isNull);
        await tester.tapAt(const Offset(20, 20));
        await settle(tester);
      }
    });

    testWidgets('opening a row shows it and lowers the unread count', (
      tester,
    ) async {
      final g = game();
      final before = saveOf(g);
      await pump(tester, g, openMail);
      final unread = PanelsPreview(content).mail().where((m) => !m.read).length;
      expect(
        find.text(t('mail.unread', {'count': unread - 1}).toUpperCase()),
        findsOneWidget,
      );
      await tester.tap(find.byKey(const ValueKey('mail.row.invite')));
      await tester.pump();
      expect(find.text(t('mail.invite_reward.title')), findsOneWidget);
      expect(
        find.text(t('mail.unread', {'count': unread - 2}).toUpperCase()),
        findsOneWidget,
      );
      expect(saveOf(g), before);
    });

    testWidgets('Claim, Claim all and Delete read are online only', (
      tester,
    ) async {
      final g = game();
      await pump(tester, g, openMail);
      await expectOffline(tester, g, find.byKey(const ValueKey('mail.claim')));
      await expectOffline(
        tester,
        g,
        find.byKey(const ValueKey('mail.claim_all')),
      );
      await expectOffline(
        tester,
        g,
        find.byKey(const ValueKey('mail.delete_read')),
      );
    });
  });

  group('Chat', () {
    testWidgets('renders on the left on 16:9 and 20:9 without overflow', (
      tester,
    ) async {
      for (final px in phones) {
        await pump(tester, game(), openChat, px: px);
        final panel = tester.getRect(
          find.byKey(const ValueKey('side_panel.panel')),
        );
        expect(panel.left, closeTo(0, 0.01));
        expect(find.byKey(const ValueKey('chat.channel')), findsOneWidget);
        expect(find.byKey(const ValueKey('chat.row.0')), findsOneWidget);
        expect(find.byKey(const ValueKey('chat.input')), findsOneWidget);
        await tester.tap(find.byKey(const ValueKey('chat.tab.dms')));
        await tester.pump();
        await tester.tap(find.byKey(const ValueKey('chat.row.0')));
        await tester.pump();
        expect(find.byKey(const ValueKey('chat.back')), findsOneWidget);
        expect(tester.takeException(), isNull);
        await tester.tapAt(Offset(px.width / 2 - 20, 20));
        await settle(tester);
      }
    });

    testWidgets('Send and the long-press menu are online only', (tester) async {
      final g = game();
      await pump(tester, g, openChat);
      await tester.enterText(find.byKey(const ValueKey('chat.input')), 'hi');
      await expectOffline(tester, g, find.byKey(const ValueKey('chat.send')));
      for (final a in ['report', 'block', 'mute']) {
        await tester.longPress(find.byKey(const ValueKey('chat.row.1')));
        await tester.pump();
        await expectOffline(tester, g, find.byKey(ValueKey('chat.menu.$a')));
        expect(find.byKey(ValueKey('chat.menu.$a')), findsNothing);
      }
    });

    testWidgets('posting locked below the unlock level', (tester) async {
      final lv = content.unlocks.unlocks
          .firstWhere((u) => u.system == 'world_chat_post')
          .at
          .level!;
      await pump(tester, game(level: lv - 1), openChat);
      expect(find.text(t('chat.post_locked')), findsOneWidget);
    });

    testWidgets('under 13: chat is off', (tester) async {
      await pump(tester, game(birthYear: DateTime.now().year - 10), openChat);
      expect(find.byKey(const ValueKey('chat.off')), findsOneWidget);
      expect(find.byKey(const ValueKey('chat.input')), findsNothing);
    });
  });

  group('Profile', () {
    testWidgets('renders on 16:9 and 20:9 without overflow', (tester) async {
      for (final px in phones) {
        await pump(tester, game(), openProfile, px: px);
        for (final k in ['power', 'story', 'collection', 'support']) {
          expect(find.byKey(ValueKey('profile.stat.$k')), findsOneWidget);
        }
        expect(find.text(PanelsPreview(content).playerId), findsOneWidget);
        final card = tester.getRect(find.byKey(const ValueKey('profile.card')));
        expect(card.center.dx, closeTo(px.width / 4, 1));
        expect(tester.takeException(), isNull);
        await tester.tap(find.byKey(const ValueKey('profile.close')));
        await settle(tester);
        expect(find.byType(ProfileCard), findsNothing);
      }
    });

    testWidgets('Rename and Link account are online only; Copy copies', (
      tester,
    ) async {
      final g = game();
      await pump(tester, g, openProfile);
      await expectOffline(
        tester,
        g,
        find.byKey(const ValueKey('profile.rename')),
      );
      await expectOffline(
        tester,
        g,
        find.byKey(const ValueKey('profile.link')),
      );
      await tester.tap(find.byKey(const ValueKey('profile.copy')));
      await tester.pump();
      expect(find.text(t('common.copied')), findsOneWidget);
      await tester.pump(const Duration(milliseconds: 2100));
    });

    test('level progress from the data', () {
      final g = game();
      g.s.summonerXp = g.rewards.summonerXpToNext(g.s.summonerLevel) ~/ 2;
      expect(summonerLevelProgress(g), closeTo(0.5, 0.01));
    });
  });

  group('Helper picker', () {
    Future<Object?> open(BuildContext c) =>
        openHelperPicker(c, chapter: 1, act: 3);

    testWidgets('renders on 16:9 and 20:9 without overflow', (tester) async {
      for (final px in phones) {
        await pump(tester, game(), open, px: px);
        final data = PanelsPreview(content);
        for (final c in data.helpers(friends: true)) {
          expect(find.byKey(ValueKey('helper.card.${c.id}')), findsOneWidget);
        }
        expect(find.text(t('helper.used_today')), findsOneWidget);
        expect(
          find.text(
            t('helper.fp', {'n': content.economy.friendship.fpLenderPerBorrow}),
          ),
          findsOneWidget,
        );
        await tester.tap(find.byKey(const ValueKey('helper.tab.1')));
        await tester.pump();
        for (final c in data.helpers(friends: false)) {
          expect(find.byKey(ValueKey('helper.card.${c.id}')), findsOneWidget);
        }
        expect(tester.takeException(), isNull);
        await tester.tap(find.byKey(const ValueKey('helper.close')));
        await settle(tester);
      }
    });

    testWidgets('Fight with a helper is online only; No helper starts', (
      tester,
    ) async {
      final g = game();
      final host = await pump(tester, g, open);
      await expectOffline(
        tester,
        g,
        find.byKey(const ValueKey('helper.fight')),
      );
      // A used-today helper can't be picked.
      await tester.tap(find.byKey(const ValueKey('helper.card.f3')));
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('helper.none')));
      await settle(tester);
      expect(find.byType(HelperPickerCard), findsNothing);
      expect(host.currentState!.result, isTrue);
    });
  });
}

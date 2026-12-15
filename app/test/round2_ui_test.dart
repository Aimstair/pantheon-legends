// Owner feedback round 2026-12-15 (C7: a test per rule):
// * Q65: every gold and wooden button label (and the selected gold tab) is
//   cream-white with the 1 px ink outline, not dark ink.
// * Toasts and other overlay text are never underlined.
// * Modes (mockup 07): the detail panel keeps its wave-1 preview strip and
//   title at every height, its text sits an equal 7 units inside the frame,
//   and its body scrolls (clipped, gold scrollbar) instead of being cut.
// Checked on the owner's Galaxy A73 (2400 × 1080, dpr 2.625: the 960 × 432
// grid) and on 1920 × 1080 at dpr 2 (the mockups' 960 × 540). Renders at
// 1200 × 540 go to test/goldens/out/*_r2_render.png for review.
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/app.dart';
import 'package:pantheon_legends/core/boot.dart';
import 'package:pantheon_legends/save/player_save.dart';
import 'package:pantheon_legends/state/game.dart';
import 'package:pantheon_legends/ui/kit.dart';
import 'package:pantheon_legends/ui/modes_screen.dart';
import 'package:pantheon_legends/ui/pause_modal.dart';
import 'package:pantheon_legends/ui/shop_screen.dart';
import 'package:pl_content/pl_content.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'goldens/golden_kit.dart' show loadGoldenFonts;

typedef Phone = ({String label, Size px, double dpr});

const phones = <Phone>[
  (label: 'A73 20:9', px: Size(2400, 1080), dpr: 2.625),
  (label: '16:9', px: Size(1920, 1080), dpr: 2),
];

void main() {
  late Content content;
  late Strings t;

  setUpAll(() async {
    content = await Content.load((f) => File('assets/data/$f').readAsString());
    t = await Strings.load();
    await loadGoldenFonts();
  });

  setUp(() => SharedPreferences.setMockInitialValues({}));

  GameModel model() => GameModel(
    content: content,
    store: MemorySaveStore(),
    save: PlayerSave()
      ..tutorial = TutorialStep.done
      // Chapter 1 (its enemy art is in; chapter 2's is not yet) with every
      // act cleared, so Infinite and Legends are open.
      ..chapter = 1
      ..act = 9
      ..clearedChapter = 1
      ..clearedAct = 10
      ..offerings = 12400,
    random: math.Random(3),
  );

  final shotKey = GlobalKey();

  Future<GameModel> pump(WidgetTester tester, Phone p, Widget home) async {
    tester.view.physicalSize = p.px;
    tester.view.devicePixelRatio = p.dpr;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final g = model();
    await tester.pumpWidget(
      RepaintBoundary(
        key: shotKey,
        child: ProviderScope(
          overrides: [
            gameProvider.overrideWithValue(g),
            stringsProvider.overrideWithValue(t),
          ],
          child: PantheonLegendsApp(home: home),
        ),
      ),
    );
    for (var round = 0; round < 3; round++) {
      await tester.runAsync(() async {
        for (final e in find.byType(Image).evaluate()) {
          await precacheImage((e.widget as Image).image, e);
        }
        await Future<void>.delayed(const Duration(milliseconds: 50));
      });
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(tester.takeException(), isNull);
    return g;
  }

  /// Writes the screen at 1200 × 540 (the A73 at half size).
  Future<void> render(WidgetTester tester, Phone p, String name) async {
    if (p.px.width != 2400) return;
    final boundary =
        shotKey.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final shot = (await tester.runAsync(
      () => boundary.toImage(pixelRatio: 1200 / (p.px.width / p.dpr)),
    ))!;
    final png = (await tester.runAsync(
      () => shot.toByteData(format: ui.ImageByteFormat.png),
    ))!;
    final dir = Directory('test/goldens/out')..createSync(recursive: true);
    File('${dir.path}/${name}_r2_render.png')
        .writeAsBytesSync(png.buffer.asUint8List());
  }

  bool outlined(TextStyle? s) =>
      (s?.shadows ?? const []).length == 4 &&
      s!.shadows!.every((x) => x.color == ink);

  /// Every label on a gold or wooden face: cream with the ink outline.
  /// Returns how many were checked.
  int expectCreamOnGold(WidgetTester tester, String where) {
    // Every gold button and selected gold tab marks its face.
    for (final e in find.byType(KitButton).evaluate()) {
      final b = e.widget as KitButton;
      if (b.color != 'gold') continue;
      expect(
        find.descendant(of: find.byWidget(b), matching: find.byType(GoldFace)),
        findsOneWidget,
        reason: 'gold button without its face on $where',
      );
    }
    for (final e in find.byType(Framed).evaluate()) {
      final f = e.widget as Framed;
      if (f.child == null || !GoldFace.isFace(f.image)) continue;
      expect(
        find.descendant(of: find.byWidget(f), matching: find.byType(GoldFace)),
        findsOneWidget,
        reason: '${f.image} without its face on $where',
      );
    }
    var n = 0;
    final labels = find.descendant(
      of: find.byType(GoldFace),
      matching: find.byType(RichText),
    );
    for (final e in labels.evaluate()) {
      final style = (e.widget as RichText).text.style;
      final text = (e.widget as RichText).text.toPlainText();
      if (text.trim().isEmpty) continue;
      expect(style?.color, cream, reason: '"$text" on $where');
      expect(outlined(style), isTrue, reason: '"$text" outline on $where');
      n++;
    }
    return n;
  }

  group('Q65 gold and wooden button labels', () {
    testWidgets('an ink label on a gold face turns cream, outlined; '
        'off the face it stays ink with no outline', (tester) async {
      await tester.pumpWidget(
        const Directionality(
          textDirection: TextDirection.ltr,
          child: Column(
            children: [
              GoldFace(child: PixText('on gold', color: ink)),
              PixText('on a plate', color: ink),
              GoldFace(child: NumText('12', color: ink)),
            ],
          ),
        ),
      );
      final texts = tester
          .widgetList<RichText>(find.byType(RichText))
          .map((r) => r.text.style)
          .toList();
      expect(texts[0]!.color, cream);
      expect(outlined(texts[0]), isTrue);
      expect(texts[1]!.color, ink);
      expect(texts[1]!.shadows, isNull);
      expect(texts[2]!.color, cream);
      expect(outlined(texts[2]), isTrue);
    });

    test('the faces: gold buttons and selected tabs, not navy or off tabs', () {
      expect(GoldFace.isFace(Kit.built('btn_gold_180x48')), isTrue);
      expect(GoldFace.isFace(Kit.built('tab_on_96x30')), isTrue);
      expect(GoldFace.isFace(Kit.built('btn_navy_180x48')), isFalse);
      expect(GoldFace.isFace(Kit.built('tab_off_96x30')), isFalse);
      expect(GoldFace.isFace(Kit.built('btn_stone_200x48')), isFalse);
    });

    for (final p in phones) {
      testWidgets('Modes, Shop and Pause on ${p.label}', (tester) async {
        await pump(tester, p, const ModesScreen());
        var n = expectCreamOnGold(tester, 'Modes');
        await render(tester, p, 'modes_story');
        await pump(tester, p, const ShopScreen());
        n += expectCreamOnGold(tester, 'Shop');
        await render(tester, p, 'shop');
        await pump(tester, p, PauseCard(t: t));
        n += expectCreamOnGold(tester, 'Pause');
        // Fight, Story tab, Shop tab and buttons, Pause's gold button.
        expect(n, greaterThanOrEqualTo(4));
      });
    }
  });

  group('toasts are never underlined', () {
    testWidgets('the toast text has no decoration, even with no Material', (
      tester,
    ) async {
      // A bare app with no builder: the toast brings its own text scope.
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) => GestureDetector(
              key: const ValueKey('go'),
              behavior: HitTestBehavior.opaque,
              onTap: () => showToast(context, 'Hello'),
              child: const SizedBox.expand(),
            ),
          ),
        ),
      );
      await tester.tap(find.byKey(const ValueKey('go')));
      await tester.pump();
      final text = find.descendant(
        of: find.byKey(const ValueKey('kit_toast')),
        matching: find.byType(RichText),
      );
      expect(text, findsOneWidget);
      final style = tester.widget<RichText>(text).text.style!;
      expect(style.decoration, TextDecoration.none);
      await tester.pump(const Duration(seconds: 3));
    });

    for (final p in phones) {
      testWidgets('the offline-style toast on Modes, ${p.label}', (
        tester,
      ) async {
        await pump(tester, p, const ModesScreen());
        // Raids is locked: its tab shows the lock reason as a toast.
        await tester.tap(find.byKey(const ValueKey('modes_tab_raids')));
        await tester.pump(const Duration(milliseconds: 100));
        final texts = find.descendant(
          of: find.byKey(const ValueKey('kit_toast')),
          matching: find.byType(RichText),
        );
        expect(texts, findsOneWidget);
        expect(
          tester.widget<RichText>(texts).text.style!.decoration,
          TextDecoration.none,
        );
        await render(tester, p, 'toast');
        await tester.pump(const Duration(seconds: 3));
      });
    }

    testWidgets('any overlay text in the app starts undecorated', (
      tester,
    ) async {
      await pump(tester, phones.last, const ModesScreen());
      final ctx = tester.element(find.byType(ModesScreen));
      final e = OverlayEntry(builder: (_) => const Center(child: Text('x')));
      Overlay.of(ctx, rootOverlay: true).insert(e);
      await tester.pump();
      final style = tester.widget<RichText>(
        find.descendant(of: find.text('x'), matching: find.byType(RichText)),
      );
      expect(style.text.style!.decoration, TextDecoration.none);
      e.remove();
      e.dispose();
    });
  });

  group('Modes detail panel', () {
    for (final p in phones) {
      for (final tab in [ModesTab.story, ModesTab.infinite, ModesTab.legends]) {
        testWidgets('${tab.name} on ${p.label}: banner, padding, scroll', (
          tester,
        ) async {
          await pump(tester, p, ModesScreen(initialTab: tab));
          final u = p.px.width / p.dpr / 960;
          Rect r(String k) => _div(tester.getRect(find.byKey(ValueKey(k))), u);
          final det = r('modes_detail');
          final title = r('modes_detail_title');
          final area = r('modes_detail_scroll');
          final fight = r('modes_fight');
          // The title and the preview strip show at every height.
          expect(find.byKey(const ValueKey('modes_preview')), findsOneWidget);
          // Text 7 units inside the frame's inner line (17 + 7 from the
          // frame's outer edge) on the left and right; at the top the
          // capitals start 7 under the line (the text box 2 above them).
          expect(title.left - det.left, closeTo(24, 0.5));
          expect(det.right - title.right, closeTo(24, 0.5));
          expect(title.top - det.top, closeTo(24, 0.5));
          // The body is clipped to the panel, between title and Fight.
          expect(area.top, greaterThanOrEqualTo(title.bottom));
          expect(area.bottom, lessThanOrEqualTo(fight.top));
          expect(area.left, greaterThanOrEqualTo(det.left + 17 - 0.5));
          expect(area.right, lessThanOrEqualTo(det.right - 17 + 0.5));
          expect(fight.bottom, lessThan(det.bottom));
          final bar = find.byKey(const ValueKey('kit_scroll.bar'));
          // Since Q71 (owner 2026-12-15) the enemy and reward tiles are
          // bigger, so the body scrolls at 540 too; at 432 the rewards box
          // is taller than the view, so only its foot is checked.
          if (bar.evaluate().isEmpty) {
            expect(r('modes_rewards').bottom, lessThanOrEqualTo(area.bottom));
          } else {
            // The body scrolls with a gold scrollbar; dragged to the end,
            // the rewards box ends inside the panel.
            expect(bar, findsOneWidget);
            final thumb = find.byKey(const ValueKey('kit_scroll.thumb'));
            final before = tester.getRect(thumb);
            await tester.drag(
              find.byKey(const ValueKey('modes_detail_view')),
              const Offset(0, -400),
            );
            await tester.pump(const Duration(milliseconds: 100));
            expect(tester.getRect(thumb).top, greaterThan(before.top));
            final rewards = r('modes_rewards');
            expect(rewards.bottom, lessThanOrEqualTo(area.bottom + 0.5));
            expect(rewards.bottom, greaterThan(area.top));
            await tester.drag(
              find.byKey(const ValueKey('modes_detail_view')),
              const Offset(0, 400),
            );
            await tester.pump(const Duration(milliseconds: 100));
          }
          await render(tester, p, 'modes_${tab.name}');
        });
      }
    }
  });
}

Rect _div(Rect r, double u) =>
    Rect.fromLTRB(r.left / u, r.top / u, r.right / u, r.bottom / u);

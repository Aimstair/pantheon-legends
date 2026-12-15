// Q59 reflow: the screens on the 960-wide UI grid at every phone height
// from 432 (20:9, Galaxy A73 at ×2.5 physical) through 443 (19.5:9) and 540
// (16:9, the mockups) to 720 (4:3 tablet). Each must lay out with no
// exception or overflow, keep its key pieces whole on the grid and not let
// them overlap. Renders at 960 × 432 go to test/goldens/out/ (git-ignored)
// for review against the mockups.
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
import 'package:pantheon_legends/ui/age_screen.dart';
import 'package:pantheon_legends/ui/bag_screen.dart';
import 'package:pantheon_legends/ui/boot_screen.dart';
import 'package:pantheon_legends/ui/comic_screen.dart';
import 'package:pantheon_legends/ui/kit.dart';
import 'package:pantheon_legends/ui/modes_screen.dart';
import 'package:pantheon_legends/ui/settings_screen.dart';
import 'package:pantheon_legends/ui/title_screen.dart';
import 'package:pl_content/pl_content.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'goldens/golden_kit.dart' show loadGoldenFonts;

/// A phone: physical size and density, and the grid height it gives.
typedef Phone = ({String label, Size px, double dpr, double gridH});

const phones = <Phone>[
  (label: '432', px: Size(2400, 1080), dpr: 2.5, gridH: 432),
  (label: '443', px: Size(2340, 1080), dpr: 2.4375, gridH: 443.0769),
  (label: '540', px: Size(1920, 1080), dpr: 2, gridH: 540),
  (label: '720', px: Size(1920, 1440), dpr: 2, gridH: 720),
];

void main() {
  late Content content;
  late Strings t;

  setUpAll(() async {
    content = await Content.load((f) => File('assets/data/$f').readAsString());
    t = await Strings.load();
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

  /// Pumps [child] on [p], decodes its images, checks the grid and that
  /// every [keys] piece lies whole on the screen and no two of them overlap
  /// (pairs in [mayOverlap] excepted), and writes the 432 render as
  /// `[name]_432_render.png`.
  Future<void> check(
    WidgetTester tester,
    Phone p,
    String name,
    Widget child,
    List<String> keys, {
    Set<(String, String)> mayOverlap = const {},
    Future<void> Function()? before,
    bool settle = true,
  }) async {
    tester.view.physicalSize = p.px;
    tester.view.devicePixelRatio = p.dpr;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final shotKey = GlobalKey();
    await tester.pumpWidget(RepaintBoundary(key: shotKey, child: child));
    if (before != null) await before();
    for (var round = 0; round < 3; round++) {
      await tester.runAsync(() async {
        for (final e in find.byType(Image).evaluate()) {
          await precacheImage((e.widget as Image).image, e);
        }
        await Future<void>.delayed(const Duration(milliseconds: 100));
      });
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(tester.takeException(), isNull, reason: '$name at ${p.label}');

    final screen = Offset.zero & (p.px / p.dpr);
    final rects = <String, Rect>{};
    for (final k in keys) {
      final f = find.byKey(ValueKey(k));
      expect(f, findsOneWidget, reason: '$k on $name at ${p.label}');
      final r = tester.getRect(f);
      rects[k] = r;
      expect(
        screen.inflate(0.5).contains(r.topLeft) &&
            screen.inflate(0.5).contains(r.bottomRight),
        isTrue,
        reason: '$k at $r is off the ${screen.size} screen (${p.label})',
      );
      final grid = UiGrid.maybeOf(tester.element(f));
      if (grid != null) {
        expect(grid.width, closeTo(960, 1e-6));
        expect(grid.height, closeTo(p.gridH, 1e-3));
      }
    }
    for (final (i, a) in keys.indexed) {
      for (final b in keys.skip(i + 1)) {
        if (mayOverlap.contains((a, b)) || mayOverlap.contains((b, a))) {
          continue;
        }
        final o = rects[a]!.intersect(rects[b]!);
        expect(
          o.width > 0.5 && o.height > 0.5,
          isFalse,
          reason: '$a ${rects[a]} overlaps $b ${rects[b]} (${p.label})',
        );
      }
    }
    if (p.label == '432') {
      final boundary =
          shotKey.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final shot = (await tester.runAsync(
        () => boundary.toImage(pixelRatio: p.dpr),
      ))!;
      final png = (await tester.runAsync(
        () => shot.toByteData(format: ui.ImageByteFormat.png),
      ))!;
      final dir = Directory('test/goldens/out')..createSync(recursive: true);
      File('${dir.path}/${name}_432_render.png')
          .writeAsBytesSync(png.buffer.asUint8List());
    }
  }

  for (final p in phones) {
    group('960 × ${p.label}', () {
      testWidgets('Modes Story', (tester) async {
        final g = model(
          PlayerSave()
            ..tutorial = TutorialStep.done
            ..chapter = 1
            ..act = 3
            ..clearedChapter = 1
            ..clearedAct = 2,
        );
        await check(tester, p, 'modes_07', app(g, const ModesScreen()), const [
          'modes_tab_story',
          'modes_tab_events',
          'modes_chapters',
          'modes_rows',
          'modes_detail_title',
          'modes_detail_scroll',
          'modes_fight',
          'modes_auto_next',
        ]);
        // The middle and detail columns end above the bottom edge.
        final mid = tester.getRect(find.byKey(const ValueKey('modes_middle')));
        final det = tester.getRect(find.byKey(const ValueKey('modes_detail')));
        final screenH = p.px.height / p.dpr;
        expect(mid.bottom, lessThanOrEqualTo(screenH));
        expect(det.bottom, lessThanOrEqualTo(screenH));
        final fight = tester.getRect(find.byKey(const ValueKey('modes_fight')));
        expect(fight.bottom, lessThan(det.bottom));
        // The selected act is in view; the rows scroll when short.
        expect(find.byKey(const ValueKey('modes_act_1_3')), findsOneWidget);
        // The preview strip shows at every height (owner 2026-12-15): the
        // detail body scrolls instead of dropping it.
        expect(find.byKey(const ValueKey('modes_preview')), findsOneWidget);
      });

      testWidgets('Modes Legends', (tester) async {
        final g = model(
          PlayerSave()
            ..tutorial = TutorialStep.done
            ..chapter = 2
            ..act = 1
            ..clearedChapter = 1
            ..clearedAct = 10,
        );
        await check(
          tester,
          p,
          'modes_infinite',
          app(g, const ModesScreen(initialTab: ModesTab.infinite)),
          const [
            'modes_rows',
            'modes_detail_title',
            'modes_detail_scroll',
            'modes_fight',
          ],
        );
      });

      PlayerSave done() => PlayerSave()
        ..tutorial = TutorialStep.done
        ..chapter = 2
        ..act = 1
        ..clearedChapter = 1
        ..clearedAct = 10;

      testWidgets('Bag inventory', (tester) async {
        await check(
          tester,
          p,
          'bag_26',
          app(model(done()), const BagScreen()),
          const ['bag.tab.0', 'bag.tab.2', 'bag.grid'],
        );
      });

      testWidgets('Bag pets', (tester) async {
        await check(
          tester,
          p,
          'pets_25',
          app(model(done()), const BagScreen(tab: BagTab.pets)),
          const [
            'pets.view',
            'pets.hatch',
            'pets.sell',
            'pets.egg_odds',
            'pets.detail.portrait',
            'pets.detail.skill.0',
            'pets.detail.skill.1',
            'pets.equip',
            'pets.level_up',
            'pets.ascend',
            'pets.lock',
          ],
        );
      });

      testWidgets('Bag codex', (tester) async {
        await check(
          tester,
          p,
          'codex',
          app(model(done()), const BagScreen(tab: BagTab.codex)),
          const ['codex.panel', 'bag.tab.2'],
          mayOverlap: {('codex.panel', 'bag.tab.2')},
        );
        final panel = tester.getRect(find.byKey(const ValueKey('codex.panel')));
        expect(panel.bottom, lessThanOrEqualTo(p.px.height / p.dpr));
      });

      testWidgets('Settings', (tester) async {
        await check(
          tester,
          p,
          'settings_21',
          app(
            model(done()),
            const SettingsScreen(initialSection: SettingsSection.display),
          ),
          [
            for (final sec in SettingsSection.values)
              'settings.sec.${sec.name}',
            'settings.rows',
            'settings.version',
          ],
        );
      });

      testWidgets('Age', (tester) async {
        await check(
          tester,
          p,
          'age_20',
          app(
            model(PlayerSave()..tutorial = TutorialStep.age),
            AgeScreen(now: DateTime(2026, 6)),
          ),
          const ['age.logo', 'age.wheel.box', 'age.continue'],
        );
        final panel = tester.getRect(find.byKey(const ValueKey('age.panel')));
        final btn = tester.getRect(find.byKey(const ValueKey('age.continue')));
        expect(btn.bottom, lessThan(panel.bottom));
      });

      testWidgets('Boot', (tester) async {
        final phase = ValueNotifier<BootPhase>((
          label: t('boot.loading'),
          limit: 0.9,
        ));
        await check(
          tester,
          p,
          'boot_27',
          MaterialApp(
            debugShowCheckedModeBanner: false,
            home: Scaffold(
              backgroundColor: Colors.black,
              body: BootScreen(phase: phase, strings: t, tip: 1),
            ),
          ),
          const ['boot.logo', 'boot.label', 'boot.bar', 'boot.tip'],
        );
      });

      testWidgets('Title', (tester) async {
        await check(
          tester,
          p,
          'title_29',
          app(model(PlayerSave()), const TitleScreen(version: '1.0.0', tip: 1)),
          const [
            'boot.logo',
            'title.tap',
            'title.tip',
            'title.corner.ui_mail',
            'title.corner.ui_social',
            'title.corner.ui_quests',
            'title.version',
          ],
          // The tip line spans the width, centred; the mockup's corner
          // buttons sit 2 units into its box at every height.
          mayOverlap: {
            ('title.tip', 'title.version'),
            ('title.tip', 'title.corner.ui_mail'),
            ('title.tip', 'title.corner.ui_social'),
            ('title.tip', 'title.corner.ui_quests'),
          },
        );
      });

      testWidgets('Comic', (tester) async {
        await check(
          tester,
          p,
          'comic',
          app(
            model(PlayerSave()),
            ComicScreen(
              panels: const ['panel.prologue.01', 'panel.prologue.02'],
              onDone: (_) {},
            ),
          ),
          const ['comic.art', 'comic.count'],
        );
      });
    });
  }
}

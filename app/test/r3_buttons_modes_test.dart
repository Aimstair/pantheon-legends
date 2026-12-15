// Owner feedback round 3 (2026-12-15; C7: a test per rule):
// * Q70 standard button size: action buttons are the Squad screen's Swap in
//   / Upgrade / Equip Best size (140 × 44 on the tall stage, ×2 = 280 × 88
//   physical px on a 1080-px-tall phone) at the same physical size on every
//   stage (112 × 35.2 units on the 20:9 grid stage); the wide variant for
//   two-word labels is 170 × 44 tall units (340 × 88 px). Labels fit and are
//   centred on the face.
// * Pets: with the smaller buttons the grid shows at least two whole rows
//   of roster tiles on the phone.
// * Q71: the Bag's middle tab reads "Bag" (Home's Bag string); Story's
//   right panel draws enemy heads and reward tiles bigger, each group in a
//   row that scrolls sideways with no scrollbar, and centres Auto-next.
// Checked on the owner's Galaxy A73 (2400 × 1080, dpr 2.625) and on
// 1920 × 1080 at dpr 2. Renders of the A73 at half size go to
// test/goldens/out/*_r3_render.png.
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
import 'package:pantheon_legends/ui/bag_screen.dart';
import 'package:pantheon_legends/ui/kit.dart';
import 'package:pantheon_legends/ui/modes_screen.dart';
import 'package:pantheon_legends/ui/portrait_tile.dart';
import 'package:pantheon_legends/ui/squad_screen.dart';
import 'package:pantheon_legends/ui/event_screen.dart';
import 'package:pantheon_legends/ui/pass_screen.dart';
import 'package:pantheon_legends/ui/pause_modal.dart';
import 'package:pantheon_legends/ui/shop_screen.dart';
import 'package:pantheon_legends/ui/social_screen.dart';
import 'package:pantheon_legends/ui/store_kit.dart';
import 'package:pantheon_legends/ui/summon_screen.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';
import 'package:pl_sim/pl_sim.dart' show Slot;
import 'package:shared_preferences/shared_preferences.dart';

import 'goldens/golden_kit.dart' show loadGoldenFonts;

typedef Phone = ({String label, Size px, double dpr});

const phones = <Phone>[
  (label: 'A73 20:9', px: Size(2400, 1080), dpr: 2.625),
  (label: '16:9', px: Size(1920, 1080), dpr: 2),
];

/// The Q70 standard, in physical px on a 1080-px-tall phone.
const stdPx = Size(280, 88);
const widePx = Size(340, 88);

void main() {
  late Content content;
  late Strings t;

  setUpAll(() async {
    content = await Content.load((f) => File('assets/data/$f').readAsString());
    t = await Strings.load();
    await loadGoldenFonts();
  });

  setUp(() => SharedPreferences.setMockInitialValues({}));

  GameModel model() {
    final g = GameModel(
      content: content,
      store: MemorySaveStore(),
      save: PlayerSave()
        ..tutorial = TutorialStep.done
        ..summonerLevel = 60
        ..chapter = 1
        ..act = 9
        ..clearedChapter = 1
        ..clearedAct = 10
        ..offerings = 12400
        ..ore = 1200
        ..xpScrolls = 300,
      random: math.Random(3),
    );
    const roster = [
      ('zeus', 32, 2),
      ('hoplite', 30, 0),
      ('valkyrie', 22, 1),
      ('medjay', 12, 0),
      ('enkidu', 17, 3),
    ];
    for (final (i, (id, lv, stars)) in roster.indexed) {
      g.s.roster.add(
        OwnedUnit(iid: i + 1, unitId: id, level: lv, stars: stars),
      );
    }
    g.s.squad[Slot.fl] = 1;
    g.s.nextIid = roster.length + 1;
    return g;
  }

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
    await tester.pump(const Duration(milliseconds: 400));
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

  Future<void> render(WidgetTester tester, Phone p, String name) async {
    if (p.px.width != 2400) return;
    final boundary =
        shotKey.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final shot = (await tester.runAsync(
      () => boundary.toImage(pixelRatio: 1200 / boundary.size.width),
    ))!;
    final png = (await tester.runAsync(
      () => shot.toByteData(format: ui.ImageByteFormat.png),
    ))!;
    final dir = Directory('test/goldens/out')..createSync(recursive: true);
    File('${dir.path}/${name}_r3_render.png')
        .writeAsBytesSync(png.buffer.asUint8List());
  }

  /// The button at [f] is [want] physical px, and its label fits inside
  /// the face and is centred on it (Framed: 1 in, 3-unit lip).
  void expectStdAt(
    WidgetTester tester,
    Phone p,
    Finder f,
    String key, {
    Size want = stdPx,
  }) {
    expect(f, findsOneWidget, reason: key);
    final r = tester.getRect(f);
    expect(r.width * p.dpr, closeTo(want.width, 1), reason: '$key width');
    expect(r.height * p.dpr, closeTo(want.height, 1), reason: '$key height');
    final grid = UiGrid.of(tester.element(f));
    final u = grid.scale;
    // Labels keep clear of the sliced rim: 9 tall-stage units a side.
    final side = 9 * KitButton.stdFactor(grid) * u;
    final face = Rect.fromLTRB(
      r.left + side,
      r.top + u,
      r.right - side,
      r.bottom - 4 * u,
    );
    final labels = find.descendant(of: f, matching: find.byType(RichText));
    expect(labels, findsWidgets, reason: key);
    // The label block: the union of its text lines.
    var box = tester.getRect(labels.first);
    for (final e in labels.evaluate()) {
      box = box.expandToInclude(tester.getRect(find.byWidget(e.widget)));
    }
    expect(box.left, greaterThanOrEqualTo(face.left - 0.5), reason: key);
    expect(box.right, lessThanOrEqualTo(face.right + 0.5), reason: key);
    expect(box.top, greaterThanOrEqualTo(face.top - 0.5), reason: key);
    expect(box.bottom, lessThanOrEqualTo(face.bottom + 0.5), reason: key);
    expect(box.center.dx, closeTo(face.center.dx, u), reason: '$key x');
    expect(box.center.dy, closeTo(face.center.dy, 1.5 * u), reason: '$key y');
  }

  void expectStd(
    WidgetTester tester,
    Phone p,
    String key, {
    Size want = stdPx,
  }) => expectStdAt(tester, p, find.byKey(ValueKey(key)), key, want: want);

  group('Q70 sweep: oversized action buttons now standard', () {
    for (final p in phones) {
      for (final name in [
        'summon',
        'shop_offerings',
        'shop_cosmetics',
        'pause',
        'pass',
        'event',
        'social',
      ]) {
        testWidgets('$name on ${p.label}', (tester) async {
          final Widget home = switch (name) {
            'summon' => const SummonScreen(),
            'shop_offerings' => const ShopScreen(initialTab: ShopTab.offerings),
            'shop_cosmetics' => const ShopScreen(initialTab: ShopTab.cosmetics),
            'pause' => PauseCard(t: t),
            'pass' => const PassScreen(),
            'event' => const EventScreen(),
            _ => const SocialScreen(),
          };
          await pump(tester, p, home);
          var n = 0;
          for (final e in find.byType(KitButton).evaluate().toList()) {
            final b = e.widget as KitButton;
            final f = find.byWidget(b);
            final r = tester.getRect(f);
            final px = Size(r.width * p.dpr, r.height * p.dpr);
            if (b.std) {
              expectStdAt(
                tester,
                p,
                f,
                '$name ${b.key}',
                want: b.wide ? widePx : stdPx,
              );
              n++;
            } else if (find
                .ancestor(of: f, matching: find.byType(PriceButton))
                .evaluate()
                .any((x) => '${x.widget.key}'.contains('pass'))) {
              // Skipped as a feature: the pass unlock hero button.
              continue;
            } else {
              // What stays non-standard is never noticeably bigger (30%
              // more area) than the standard.
              expect(
                px.width * px.height,
                lessThan(1.3 * stdPx.width * stdPx.height),
                reason: '$name ${b.key} $px',
              );
            }
          }
          if (name == 'summon') {
            expect(n, 4);
            // All four standard: four wide ones would overrun the banner.
            final rs = [
              for (final k in [
                'summon_x1',
                'summon_x10',
                'summon_x100',
                'summon_auto',
              ])
                tester.getRect(find.byKey(ValueKey(k))),
            ];
            for (final k in ['summon_x1', 'summon_x10', 'summon_x100']) {
              expectStd(tester, p, k);
            }
            expectStd(tester, p, 'summon_auto');
            // Inside the banner panel (grid x 290–952), evenly spaced and
            // centred on it.
            final u = UiGrid.of(
              tester.element(find.byKey(const ValueKey('summon_auto'))),
            ).scale;
            final ox = (p.px.width / p.dpr - 960 * u) / 2;
            expect(rs.first.left, greaterThan(ox + 290 * u));
            expect(rs.last.right, lessThan(ox + 952 * u));
            expect(
              (rs.first.left + rs.last.right) / 2,
              closeTo(ox + 621 * u, 0.5),
            );
          }
          if (name == 'pause') expect(n, 2);
          if (name.startsWith('shop')) expect(n, greaterThanOrEqualTo(1));
          await render(tester, p, 'sweep_$name');
        });
      }
    }
  });

  group('Q70 standard button size', () {
    test('the standard on each stage: 0.8 of a tall unit on the 20:9 grid', () {
      // The A73's grid stage: 960 units across 914.3 logical px.
      const a73 = UiGrid(
        width: 960,
        height: 432,
        scale: 2400 / 2.625 / 960,
        dpr: 2.625,
      );
      expect(KitButton.stdFactor(a73), closeTo(0.8, 1e-9));
      final s = KitButton.stdSize(a73);
      expect(s.width * a73.physicalScale, closeTo(280, 1e-6));
      expect(s.height * a73.physicalScale, closeTo(88, 1e-6));
      // Its tall stage and 16:9: one tall unit.
      final tall = UiGrid.fitTall(
        const Size(2400 / 2.625, 1080 / 2.625),
        2.625,
      );
      expect(KitButton.stdFactor(tall), closeTo(1, 1e-9));
      const hd = UiGrid(width: 960, height: 540, scale: 1, dpr: 2);
      expect(KitButton.stdSize(hd), const Size(140, 44));
      expect(KitButton.stdSize(hd, wide: true), const Size(170, 44));
    });

    test('every colour has built art to slice from', () {
      for (final c in ['gold', 'navy', 'green', 'violet', 'stone', 'red']) {
        for (final wide in [false, true]) {
          final (path, _) = KitButton.stdArt(c, wide: wide);
          expect(File(path).existsSync(), isTrue, reason: path);
        }
      }
    });

    for (final p in phones) {
      testWidgets('Squad (the reference) on ${p.label}', (tester) async {
        await pump(tester, p, const SquadScreen());
        // Squad keeps its own 140 × 44 buttons on the tall stage: the
        // standard is their physical size.
        for (final k in [
          'squad_equip_best',
          'squad_swap_in',
          'squad_upgrade',
        ]) {
          final r = tester.getRect(find.byKey(ValueKey(k)));
          expect(r.width * p.dpr, closeTo(stdPx.width, 1), reason: k);
          expect(r.height * p.dpr, closeTo(stdPx.height, 1), reason: k);
        }
      });

      testWidgets('Bag › Pets buttons on ${p.label}', (tester) async {
        await pump(tester, p, const BagScreen(tab: BagTab.pets));
        expectStd(tester, p, 'pets.hatch', want: widePx);
        expectStd(tester, p, 'pets.sell', want: widePx);
        expectStd(tester, p, 'pets.egg_odds');
        for (final k in [
          'pets.equip',
          'pets.level_up',
          'pets.ascend',
          'pets.lock',
        ]) {
          expectStd(tester, p, k);
        }
        // The bottom row sits inside the grid frame, the detail buttons
        // inside the detail frame.
        final grid = tester.getRect(find.byKey(const ValueKey('pets.grid')));
        final det = tester.getRect(find.byKey(const ValueKey('pets.detail')));
        for (final k in ['pets.hatch', 'pets.sell', 'pets.egg_odds']) {
          final r = tester.getRect(find.byKey(ValueKey(k)));
          expect(
            grid.contains(r.topLeft) && grid.contains(r.bottomRight),
            isTrue,
            reason: k,
          );
        }
        for (final k in ['pets.equip', 'pets.lock']) {
          final r = tester.getRect(find.byKey(ValueKey(k)));
          expect(
            det.contains(r.topLeft) && det.contains(r.bottomRight),
            isTrue,
            reason: k,
          );
        }
        await render(tester, p, 'bag_pets');
      });

      testWidgets('Pets grid shows two whole rows on ${p.label}', (
        tester,
      ) async {
        await pump(tester, p, const BagScreen(tab: BagTab.pets));
        final view = find.byKey(const ValueKey('pets.view'));
        final v = tester.getRect(view);
        final u = UiGrid.of(tester.element(view)).scale;
        // Two whole rows of roster tiles (card and name) fit the view, and
        // it ends above the buttons.
        final pitch = tileFullH(null) + 4;
        expect(
          v.height / u,
          greaterThanOrEqualTo(4 + pitch + tileFullH(null) - 0.01),
        );
        final hatch = tester.getRect(find.byKey(const ValueKey('pets.hatch')));
        expect(v.bottom, lessThanOrEqualTo(hatch.top));
        // The tiles are still the roster size (Q61), and the second row's
        // names are inside the view.
        final tiles = find.descendant(
          of: view,
          matching: find.byType(PortraitTile),
        );
        final rows = <double>{};
        for (final e in tiles.evaluate()) {
          final r = tester.getRect(find.byWidget(e.widget));
          expect(r.width / u, closeTo(82, 0.01));
          if (r.bottom <= v.bottom + 0.5) rows.add(r.top.roundToDouble());
        }
        expect(rows.length, greaterThanOrEqualTo(2));
      });

      testWidgets('Story Fight on ${p.label}', (tester) async {
        await pump(tester, p, const ModesScreen());
        expectStd(tester, p, 'modes_fight');
      });
    }
  });

  group('Q71 Bag tab label', () {
    for (final p in phones) {
      testWidgets('the middle tab reads Bag on ${p.label}', (tester) async {
        await pump(tester, p, const BagScreen());
        final tab = find.byKey(const ValueKey('bag.tab.1'));
        expect(t('home.nav.bag'), 'Bag');
        expect(
          find.descendant(of: tab, matching: find.text('BAG')),
          findsOneWidget,
        );
        final label = tester.getRect(
          find.descendant(of: tab, matching: find.byType(RichText)),
        );
        expect(label.center.dx, closeTo(tester.getRect(tab).center.dx, 1));
        await render(tester, p, 'bag_inventory');
      });
    }
  });

  group('Q71 Story right panel', () {
    for (final p in phones) {
      for (final tab in [ModesTab.story, ModesTab.infinite, ModesTab.legends]) {
        testWidgets('${tab.name} on ${p.label}: big tiles, sideways rows', (
          tester,
        ) async {
          await pump(tester, p, ModesScreen(initialTab: tab));
          final ps = p.px.width / 960; // physical px per grid unit
          final det = tester.getRect(
            find.byKey(const ValueKey('modes_detail')),
          );
          // Heads and reward tiles at 3 physical px per art px: a 48 px head
          // 144 px, a 40 px tile 120 px (the roster portraits' family).
          final head = find.byWidgetPredicate(
            (w) =>
                w is Kit &&
                w.path.contains('/en_') &&
                w.path.endsWith('_48.png'),
          );
          expect(head, findsWidgets);
          final h = tester.getRect(head.first);
          expect(h.width * p.dpr, closeTo(144, 1));
          final tile = find.byWidgetPredicate(
            (w) => w is Kit && w.path.contains('/itf_A40_'),
          );
          expect(tile, findsWidgets);
          expect(tester.getRect(tile.first).width * p.dpr, closeTo(120, 1));
          expect(ps, greaterThan(0));
          // Each group is a row that scrolls sideways, with no scrollbar.
          for (final k in [
            'modes_enemies_row',
            'modes_first_row',
            'modes_replay_row',
          ]) {
            final row = find.byKey(ValueKey(k));
            expect(row, findsOneWidget, reason: k);
            final sv = tester.widget<SingleChildScrollView>(row);
            expect(sv.scrollDirection, Axis.horizontal, reason: k);
            expect(
              find.descendant(of: row, matching: find.byType(Scrollbar)),
              findsNothing,
            );
            expect(
              find.descendant(of: row, matching: find.byType(RawScrollbar)),
              findsNothing,
            );
            final behavior = ScrollConfiguration.of(
              tester.element(
                find.descendant(of: row, matching: find.byType(Row)).first,
              ),
            );
            expect(
              behavior.buildScrollbar(
                tester.element(row),
                const SizedBox(key: ValueKey('probe')),
                ScrollableDetails.horizontal(controller: ScrollController()),
              ),
              isA<SizedBox>(),
              reason: '$k draws no scrollbar',
            );
            // Inside the panel's frame.
            final r = tester.getRect(row);
            expect(r.left, greaterThanOrEqualTo(det.left));
            expect(r.right, lessThanOrEqualTo(det.right));
          }
          // The enemy row is wider than its box: a drag moves it.
          final enemies = find.byKey(const ValueKey('modes_enemies_row'));
          final sv = tester.state<ScrollableState>(
            find.descendant(of: enemies, matching: find.byType(Scrollable)),
          );
          if (sv.position.maxScrollExtent > 0) {
            // Bring the row into the vertical view first.
            await tester.ensureVisible(enemies);
            await tester.pump(const Duration(milliseconds: 100));
            await tester.drag(enemies, const Offset(-200, 0));
            await tester.pump(const Duration(milliseconds: 100));
            expect(sv.position.pixels, greaterThan(0));
          }
          if (tab == ModesTab.story) {
            // Auto-next (toggle and label) is centred in the panel.
            final toggle = tester.getRect(
              find.byKey(const ValueKey('modes_auto_next')),
            );
            final label = tester.getRect(
              find.byKey(const ValueKey('modes_auto_next_label')),
            );
            final both = toggle.expandToInclude(label);
            final u = UiGrid.of(tester.element(enemies)).scale;
            // The panel's inside (x 587–937), whose centre is the frame's.
            expect(both.center.dx, closeTo(det.center.dx, u));
            final fight = tester.getRect(
              find.byKey(const ValueKey('modes_fight')),
            );
            expect(both.bottom, lessThanOrEqualTo(fight.top));
            expect(fight.center.dx, closeTo(both.center.dx, u));
          }
          await render(tester, p, 'modes_${tab.name}');
        });
      }
    }
  });
}

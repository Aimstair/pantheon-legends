// Wider phones (handoff Q59, replacing ui-spec §5.1's stretching): Summon,
// Squad and Unit detail draw on the 960-wide grid on a 20:9 phone (2400 ×
// 1080 px: 960 × 432) as on the 16:9 one (960 × 540), so their columns keep
// the mockup's x positions and nothing widens. WidePanel (still used by the
// Bag codex) assembles wider frames from the fixed bitmap at 1:1, and
// background art covers its window at whole-number scale.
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
import 'package:pantheon_legends/ui/squad_screen.dart';
import 'package:pantheon_legends/ui/summon_screen.dart';
import 'package:pantheon_legends/ui/unit_detail_screen.dart';
import 'package:pantheon_legends/ui/wide_panel.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart' show Slot;

void main() {
  late Content content;
  late Strings t;

  setUpAll(() async {
    content = await Content.load((f) => File('assets/data/$f').readAsString());
    t = await Strings.load();
  });

  GameModel game() {
    final g = GameModel(
      content: content,
      store: MemorySaveStore(),
      save: PlayerSave()
        ..tutorial = TutorialStep.done
        ..offerings = 5000,
      random: math.Random(3),
    );
    const ids = [
      'zeus',
      'heracles',
      'odysseus',
      'hoplite',
      'athena',
      'valkyrie',
      'sigurd',
      'enkidu',
      'shieldmaiden',
      'medjay',
      'priestess',
      'sphinx',
    ];
    for (final (i, id) in ids.indexed) {
      g.s.roster.add(OwnedUnit(iid: i + 1, unitId: id, level: 5, stars: 1));
    }
    g.s.squad[Slot.bl] = 1;
    g.s.squad[Slot.br] = 2;
    g.s.nextIid = ids.length + 1;
    return g;
  }

  /// Pumps [home] on a phone [px] physical pixels at density 2 (the UI grid
  /// is ×2: 960 units on 1920 px, 1200 on 2400 px).
  Future<void> pump(WidgetTester tester, Size px, Widget home) async {
    await tester.binding.setSurfaceSize(px / 2);
    tester.view.devicePixelRatio = 2;
    tester.view.physicalSize = px;
    addTearDown(() => tester.binding.setSurfaceSize(null));
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          gameProvider.overrideWithValue(game()),
          stringsProvider.overrideWithValue(t),
        ],
        child: PantheonLegendsApp(home: home),
      ),
    );
    await tester.pump();
  }

  /// The Q59 grid of the screen on show.
  UiGrid gridOf(WidgetTester tester) =>
      UiGrid.of(tester.element(find.byType(Kit).first));

  /// [f]'s rect in grid units.
  Rect onGrid(WidgetTester tester, Finder f) {
    final r = tester.getRect(f);
    final s = gridOf(tester).scale;
    return Rect.fromLTRB(r.left / s, r.top / s, r.right / s, r.bottom / s);
  }

  Finder panel(String name) => find.byWidgetPredicate(
    (w) =>
        (w is SlicedPanel && w.path == Kit.built(name)) ||
        (w is WidePanel && w.path == Kit.built(name)),
  );

  /// Cards on the roster's first row (by their name's centre), checking
  /// they sit [pitch] units apart.
  int firstRow(WidgetTester tester, [double pitch = 82]) {
    final names = [
      for (var iid = 1; iid <= 12; iid++)
        onGrid(tester, find.byKey(ValueKey('card_name_$iid'))),
    ];
    final top = names.map((r) => r.center.dy).reduce(math.min);
    final row = [
      for (final r in names)
        if ((r.center.dy - top).abs() < 0.5) r.center.dx,
    ]..sort();
    for (var i = 1; i < row.length; i++) {
      expect(row[i] - row[i - 1], closeTo(pitch, 0.01));
    }
    return row.length;
  }

  const wide = Size(2400, 1080);
  const base = Size(1920, 1080);

  void edges(Rect r, double left, double right) {
    expect(r.left, closeTo(left, 1), reason: 'left of $r');
    expect(r.right, closeTo(right, 1), reason: 'right of $r');
  }

  /// The background art fills its clipped window (no empty band).
  void covers(WidgetTester tester, String key) {
    final art = tester.getRect(find.byKey(ValueKey(key)));
    final clip = tester.getRect(
      find
          .ancestor(
            of: find.byKey(ValueKey(key)),
            matching: find.byType(ClipRect),
          )
          .first,
    );
    expect(art.left, lessThanOrEqualTo(clip.left + 0.01));
    expect(art.right, greaterThanOrEqualTo(clip.right - 0.01));
    expect(art.top, lessThanOrEqualTo(clip.top + 0.01));
    expect(art.bottom, greaterThanOrEqualTo(clip.bottom - 0.01));
  }

  // Q59: every phone shows the 960-wide grid (20:9 is 960 × 432, 16:9 is
  // 960 × 540), so the columns keep the mockup's x positions on both and
  // nothing stretches; only heights reflow (reflow_squad_summon_test).
  for (final (name, px, h) in const [
    ('20:9', wide, 432.0),
    ('16:9', base, 540.0),
  ]) {
    group('Summon (mockup 03) $name', () {
      testWidgets('columns at the mockup x on the 960 grid', (tester) async {
        await pump(tester, px, const SummonScreen());
        expect(gridOf(tester).width, 960);
        expect(gridOf(tester).height, closeTo(h, 1e-6));
        edges(onGrid(tester, panel('pnl_270x420')), 8, 278);
        edges(onGrid(tester, panel('pnl_662x420')), 290, 952);
        covers(tester, 'summon_stage_bg');
        // Q70 (owner 2026-12-15): four standard buttons 16 apart, centred
        // on the banner (x 621) instead of the mockup's 480 / 840.
        final b = KitButton.stdSize(gridOf(tester));
        final row = 4 * b.width + 48;
        expect(
          onGrid(tester, find.byKey(const ValueKey('summon_x10'))).left,
          closeTo(621 - row / 2 + b.width + 16, 0.01),
        );
        expect(
          onGrid(tester, find.byKey(const ValueKey('summon_auto'))).left,
          closeTo(621 - row / 2 + 3 * (b.width + 16), 0.01),
        );
      });
    });
  }

  // Revised Q59 (owner 2026-12-15): Squad and Unit detail keep the full
  // 540-tall mockup layout on the tall stage (1200 wide on 20:9). The
  // frieze spans the width, the roster widens (7 columns, 116 apart, for
  // the Large-text step), the scroll pins to the right edge; Unit detail's
  // side panels pin to the edges and take a quarter of the spare width
  // each, the shrine column the other half. tall_squad_unit_test.dart has
  // the full checks.
  for (final (name, px, w) in const [
    ('20:9', wide, 1200.0),
    ('16:9', base, 960.0),
  ]) {
    final e = (w - 960) / 2;
    group('Squad (mockup 05) $name', () {
      testWidgets('frieze, roster and scroll on the tall grid', (tester) async {
        await pump(tester, px, const SquadScreen());
        expect(gridOf(tester).width, closeTo(w, 1e-6));
        expect(gridOf(tester).height, closeTo(540, 1e-6));
        edges(onGrid(tester, panel('pnl_944x150')), 8, w - 8);
        edges(onGrid(tester, panel('pnl_600x298')), 8, 608 + 2 * e);
        edges(onGrid(tester, panel('scroll_336x298')), w - 344, w - 8);
        covers(tester, 'frieze_bg');
        expect(rosterColumns(560), 7);
        expect(firstRow(tester, e > 0 ? 116 : 82), 7);
      });
    });

    group('Unit detail (mockup 06) $name', () {
      testWidgets('three columns on the tall grid', (tester) async {
        await pump(tester, px, const UnitDetailScreen(iid: 1));
        expect(gridOf(tester).width, closeTo(w, 1e-6));
        final sides = panel('pnl_250x456');
        edges(onGrid(tester, sides.first), 8, 258 + e / 2);
        edges(onGrid(tester, sides.last), 708 + 1.5 * e, w - 2);
        edges(onGrid(tester, panel('pnl_440x300')), 260 + e / 2, 700 + 1.5 * e);
        edges(onGrid(tester, panel('pnl_440x150')), 260 + e / 2, 700 + 1.5 * e);
        covers(tester, 'shrine_bg');
      });
    });
  }

  group('WidePanel', () {
    Future<List<Rect>> pieces(WidgetTester tester, double width) async {
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: Align(
            alignment: Alignment.topLeft,
            child: WidePanel(
              Kit.built('pnl_662x420'),
              baseWidth: 662,
              height: 420,
              width: width,
            ),
          ),
        ),
      );
      return [
        for (final e in find.byType(ClipRect).evaluate())
          tester.getRect(find.byWidget(e.widget)),
      ]..sort((a, b) => a.left.compareTo(b.left));
    }

    testWidgets('at its own width it is the bitmap at 1:1', (tester) async {
      final p = await pieces(tester, 662);
      expect(p, isEmpty);
      expect(find.byType(Kit), findsOneWidget);
      expect(tester.getSize(find.byType(Kit)), const Size(662, 420));
    });

    for (final width in [902.0, 878.0, 931.0]) {
      testWidgets('$width wide: whole-unit pieces tile it exactly', (
        tester,
      ) async {
        final p = await pieces(tester, width);
        expect(p.first.left, 0);
        expect(p.last.right, width);
        for (var i = 1; i < p.length; i++) {
          expect(p[i].left, p[i - 1].right, reason: 'no gap or overlap');
        }
        for (final r in p) {
          expect(r.width, r.width.roundToDouble());
          expect(r.height, 420);
        }
        // Every piece draws the bitmap unscaled.
        for (final e in find.byType(Kit).evaluate()) {
          expect(tester.getSize(find.byWidget(e.widget)), const Size(662, 420));
        }
        // The meander keeps whole tiles: as many as the builder fits.
        final tiles = p.where((r) => r.width == 10).length;
        expect(tiles, WidePanel.tiles(width.round()) - WidePanel.tiles(662));
      });
    }
  });

  group('coverArt', () {
    Rect art(double boxW, double boxH, double left, double top) {
      final p = coverArt(
        'x.png',
        boxW: boxW,
        boxH: boxH,
        left: left,
        top: top,
      ) as Positioned;
      final k = p.child as Kit;
      return Rect.fromLTWH(p.left!, p.top!, k.width!, k.height!);
    }

    test('keeps the 960-grid placement while it covers', () {
      expect(
        art(638, 290, -302, -148),
        const Rect.fromLTWH(-302, -148, 1200, 540),
      );
      expect(
        art(928, 134, -16, -144),
        const Rect.fromLTWH(-16, -144, 1200, 540),
      );
    });

    test('slides, then steps to the next whole scale, never stretches', () {
      final slid = art(1200, 134, -16, -144);
      expect(slid, const Rect.fromLTWH(0, -144, 1200, 540));
      final up = art(1228, 134, -16, -144);
      expect(up.width, 1600);
      expect(up.height, 720);
      expect(up.left, lessThanOrEqualTo(0));
      expect(up.right, greaterThanOrEqualTo(1228));
    });
  });
}

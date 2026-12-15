// Revised Q59 (owner 2026-12-15): Squad (mockup 05) and Unit detail with its
// evolve sheet (mockup 06) keep their full 540-tall mockup layout on the
// tall stage (UiStage.tall: 540 units tall, 1200 wide on 20:9, 960 on
// 16:9). Checked on a 20:9 phone (2400 × 1080 at 2.625) and a 16:9 phone
// (1920 × 1080 at 2): no exception or overflow, every mockup element back
// and on screen (the second roster row, the synergy plaque, the pet and
// helper slots, the scroll's Blessing line and copies link), the frieze
// units evenly spaced, no overlaps, and labels unscaled inside their frames
// at the ui-spec §9 Large-text step. Renders at 1200 × 540 go to
// test/goldens/out/<name>_tall_render.png (git-ignored) for review.
@Tags(['golden'])
library;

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
import 'package:pantheon_legends/ui/squad_screen.dart';
import 'package:pantheon_legends/ui/unit_detail_screen.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';
import 'package:pl_sim/pl_sim.dart';

import 'goldens/golden_kit.dart' show loadGoldenFonts;

/// The phones: label, physical size, density, expected grid width.
const phones = [
  ('20:9', Size(2400, 1080), 2.625, 1200.0),
  ('16:9', Size(1920, 1080), 2.0, 960.0),
];

void main() {
  late Content content;
  late Strings t;

  setUpAll(() async {
    content = await Content.load((f) => File('assets/data/$f').readAsString());
    t = await Strings.load();
    await loadGoldenFonts();
  });

  /// Mockup 05's roster: the four Greeks in the squad, ten on the bench.
  GameModel squadGame() {
    final g = GameModel(
      content: content,
      store: MemorySaveStore(),
      save: PlayerSave()
        ..tutorial = TutorialStep.done
        ..summonerLevel = 30,
      random: math.Random(3),
    );
    const roster = [
      ('zeus', 32, 2, Slot.bl),
      ('heracles', 30, 1, Slot.br),
      ('odysseus', 28, 1, Slot.fl),
      ('hoplite', 30, 3, Slot.fr),
      ('athena', 41, 1, null),
      ('valkyrie', 22, 1, null),
      ('sigurd', 19, 1, null),
      ('enkidu', 17, 2, null),
      ('shieldmaiden', 40, 4, null),
      ('medjay', 33, 2, null),
      ('priestess', 12, 1, null),
      ('kronos', 1, 1, null),
      ('sphinx', 9, 1, null),
      ('setne', 14, 1, null),
      ('zeus', 1, 1, null),
      ('athena', 1, 1, null),
    ];
    for (final (i, (id, lv, stars, slot)) in roster.indexed) {
      g.s.roster.add(
        OwnedUnit(iid: i + 1, unitId: id, level: lv, stars: stars),
      );
      if (slot != null) g.s.squad[slot] = i + 1;
    }
    g.s.nextIid = roster.length + 1;
    return g;
  }

  Widget app(GameModel g, Widget home) => ProviderScope(
    overrides: [
      gameProvider.overrideWithValue(g),
      stringsProvider.overrideWithValue(t),
    ],
    child: PantheonLegendsApp(home: home),
  );

  final shotKey = GlobalKey();

  Future<void> pump(
    WidgetTester tester,
    Size px,
    double dpr,
    Widget child,
  ) async {
    tester.view.physicalSize = px;
    tester.view.devicePixelRatio = dpr;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(RepaintBoundary(key: shotKey, child: child));
    await settleImages(tester);
  }

  UiGrid gridAt(WidgetTester tester, String key) =>
      UiGrid.of(tester.element(find.byKey(ValueKey(key)).first));

  /// [f]'s rect in grid units.
  Rect onGrid(WidgetTester tester, Finder f, UiGrid g) {
    final r = tester.getRect(f.first);
    final s = g.scale;
    return Rect.fromLTRB(r.left / s, r.top / s, r.right / s, r.bottom / s);
  }

  Rect byKey(WidgetTester tester, String k, UiGrid g) =>
      onGrid(tester, find.byKey(ValueKey(k)), g);

  void onScreen(Rect r, UiGrid g, String what) {
    final screen = (Offset.zero & Size(g.width, g.height)).inflate(0.5);
    expect(
      screen.contains(r.topLeft) && screen.contains(r.bottomRight),
      isTrue,
      reason: '$what at $r is off the ${g.width} × ${g.height} grid',
    );
  }

  void apart(Map<String, Rect> rects) {
    final ks = rects.keys.toList();
    for (var i = 0; i < ks.length; i++) {
      for (var j = i + 1; j < ks.length; j++) {
        final o = rects[ks[i]]!.intersect(rects[ks[j]]!);
        expect(
          o.width <= 0.5 || o.height <= 0.5,
          isTrue,
          reason: '${ks[i]} ${rects[ks[i]]} overlaps ${ks[j]} ${rects[ks[j]]}',
        );
      }
    }
  }

  void inside(Rect inner, Rect outer, String what, {double pad = 0}) {
    expect(
      inner.left >= outer.left + pad - 0.5 &&
          inner.right <= outer.right - pad + 0.5 &&
          inner.top >= outer.top - 0.5 &&
          inner.bottom <= outer.bottom + 0.5,
      isTrue,
      reason: '$what $inner is not inside $outer',
    );
  }

  /// The text under [f] draws at its own size (no FittedBox shrink).
  void unscaled(WidgetTester tester, Finder f, String what) {
    final text = find.descendant(of: f, matching: find.byType(RichText));
    for (final e in text.evaluate()) {
      final box = e.renderObject! as RenderBox;
      final drawn = tester.getRect(find.byWidget(e.widget)).width;
      final own = box.size.width * UiGrid.of(e).scale;
      expect(drawn, closeTo(own, 0.5), reason: '$what is scaled down');
    }
  }

  Future<void> writeRender(WidgetTester tester, String name, Size px) async {
    if (px.width != 2400) return;
    final boundary =
        shotKey.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    // 1200 × 540: one image px per grid unit.
    final ratio = 1200 / boundary.size.width;
    final shot = (await tester.runAsync(
      () => boundary.toImage(pixelRatio: ratio),
    ))!;
    final png = (await tester.runAsync(
      () => shot.toByteData(format: ui.ImageByteFormat.png),
    ))!;
    final out = Directory('test/goldens/out')..createSync(recursive: true);
    File('${out.path}/${name}_tall_render.png')
        .writeAsBytesSync(png.buffer.asUint8List());
  }

  for (final (label, px, dpr, gridW) in phones) {
    group('Squad (mockup 05) on $label', () {
      testWidgets('full mockup layout on the tall stage', (tester) async {
        final g = squadGame();
        await pump(tester, px, dpr, app(g, const SquadScreen()));
        expect(tester.takeException(), isNull);
        final grid = gridAt(tester, 'frieze_clip');
        expect(grid.width, closeTo(gridW, 0.5));
        expect(grid.height, closeTo(540, 1e-6));
        expect(grid.physicalScale, closeTo(2, 1e-6));
        expect(grid.smallTextStep, gridW > 960);
        final side = grid.sideInset;

        // Every mockup element the 432 pass lost is back, on screen.
        const keys = [
          'frieze_clip',
          'ledge_bl',
          'ledge_br',
          'ledge_fl',
          'ledge_fr',
          'squad_synergy',
          'squad_power',
          'squad_equip_best',
          'squad_pet',
          'squad_pet_label',
          'squad_helper',
          'squad_helper_label',
          'squad_filter_0',
          'squad_filter_2',
          'squad_roster_view',
          'squad_auto_release',
          'squad_detail_art',
          'squad_detail_skills',
          'squad_swap_in',
          'squad_upgrade',
          'squad_details_link',
        ];
        final r = {for (final k in keys) k: byKey(tester, k, grid)};
        for (final e in r.entries) {
          onScreen(e.value, grid, e.key);
        }

        // Header-height rows: the plaque centred, the right end pinned to
        // the right edge, Power to the left edge.
        expect(r['squad_synergy']!.center.dx, closeTo(grid.width / 2, 0.5));
        expect(r['squad_synergy']!.top, closeTo(66, 0.01));
        expect(r['squad_power']!.left, closeTo(30, 0.01));
        expect(r['squad_equip_best']!.left, closeTo(grid.width - 172, 0.01));
        apart({
          for (final k in const [
            'squad_equip_best',
            'squad_pet',
            'squad_pet_label',
            'squad_helper',
            'squad_helper_label',
          ])
            k: r[k]!,
        });

        // The four units evenly spaced, with even gaps to both ends.
        final c = [
          for (final s in const ['bl', 'br', 'fl', 'fr'])
            r['ledge_$s']!.center.dx,
        ];
        for (var i = 2; i < 4; i++) {
          expect(c[i] - c[i - 1], closeTo(c[1] - c[0], 1));
        }
        expect(c[1] - c[0], closeTo(150 + side / 2, 1));
        final leftGap = c[0] - r['squad_power']!.right;
        final rightGap = r['squad_equip_best']!.left - c[3];
        expect((leftGap - rightGap).abs(), lessThan(40));

        // Panels: frieze across the width, roster widened, scroll on the
        // right edge at its mockup size.
        final view = r['squad_roster_view']!;
        // The view reaches 8 left and 4 right of the 560 + 2·side grid so
        // end names are never cut.
        expect(view.left, closeTo(20, 0.01));
        expect(view.width, closeTo(572 + 2 * side, 0.01));
        expect(
          r['squad_auto_release']!.right,
          closeTo(28 + 560 + 2 * side, 0.01),
        );
        expect(r['squad_details_link']!.right, closeTo(grid.width - 8, 0.01));

        // Two full rows, as in the mockup (7 a row): every card of the
        // first two rows shows its whole body, stars and name inside the
        // roster view (owner phone check 2026-12-15: row 2's names were cut
        // off), with Auto-release below them.
        final pitch = cardPitch(grid);
        // 7 columns spread over the widened roster: no gap on the right.
        expect(pitch, gridW > 960 ? 116 : 82);
        final cols = rosterColumns(560 + 2 * side, pitch);
        expect(cols, 7);
        expect(view.bottom, lessThanOrEqualTo(r['squad_auto_release']!.top));
        // The first two rows as shown (the roster is sorted on screen).
        final cards = {
          for (final u in g.s.roster) u: byKey(tester, 'card_${u.iid}', grid),
        };
        final tops = (cards.values.map((r) => r.top).toSet().toList()..sort());
        final shownRows =
            [
              for (final e in cards.entries)
                if (e.value.top <= tops[1] + 0.5) e,
            ]..sort(
              (a, b) => a.value.top != b.value.top
                  ? a.value.top.compareTo(b.value.top)
                  : a.value.left.compareTo(b.value.left),
            );
        expect(shownRows, hasLength(2 * cols));
        for (final MapEntry(key: u, value: card) in shownRows) {
          inside(card, view, 'card ${u.unitId}');
          final name = byKey(tester, 'card_name_${u.iid}', grid);
          inside(name, view, 'name of ${u.unitId}');
          // One star per Ascension star (0★ draws none, GDD §7.3).
          final stars = find.descendant(
            of: find.byKey(ValueKey('card_${u.iid}')),
            matching: find.byWidgetPredicate(
              (w) => w is Kit && w.path == Kit.built('star_on'),
            ),
          );
          expect(stars, findsNWidgets(u.stars), reason: '${u.unitId} stars');
          for (final s in stars.evaluate()) {
            inside(
              onGrid(tester, find.byWidget(s.widget), grid),
              card,
              'star of ${u.unitId}',
            );
          }
        }
        // Rows don't overlap: a row's name ends before the next row's card.
        final firstName = byKey(
          tester,
          'card_name_${shownRows.first.key.iid}',
          grid,
        );
        final below = shownRows[cols].value;
        expect(firstName.bottom, lessThanOrEqualTo(below.top + 0.5));

        // Labels unscaled in their frames at the stepped size.
        final plaque = r['squad_synergy']!;
        final plaqueText = find.byKey(const ValueKey('squad_synergy_text'));
        unscaled(tester, plaqueText, 'synergy plaque');
        inside(
          onGrid(tester, plaqueText, grid),
          plaque,
          'synergy text',
          pad: 2,
        );
        // "Front R · Spartan Hoplite 30" (no short name in strings.md;
        // the mockup's "Hoplite") is wider than the 960 grid's 160 box and
        // shrinks there, as it did before; the wide phone's 200 box holds it.
        for (final s in ['bl', 'br', 'fl', if (gridW > 960) 'fr']) {
          unscaled(tester, find.byKey(ValueKey('ledge_$s')), 'ledge $s');
        }
        for (final (i, u) in g.s.roster.indexed.take(2 * cols)) {
          final f = find.byKey(ValueKey('card_name_${u.iid}'));
          final name = unitShortName(t, u.unitId);
          // Names the mockup shows (all but the bench's longest) fit
          // their box unscaled.
          if (name.length <= 12) unscaled(tester, f, 'card name $i');
        }
        // The plaque reads the squad's synergies from data.
        expect(find.textContaining('×4', findRichText: true), findsOneWidget);

        // The detail scroll: every line inside the scroll, none
        // overlapping, buttons on the scroll.
        final scroll = Rect.fromLTRB(
          grid.width - 344,
          234,
          grid.width - 8,
          532,
        );
        for (final k in const [
          'squad_detail_art',
          'squad_detail_skills',
          'squad_swap_in',
          'squad_upgrade',
          'squad_details_link',
        ]) {
          inside(r[k]!, scroll, k);
        }
        apart({
          for (final k in const [
            'squad_detail_art',
            'squad_detail_skills',
            'squad_swap_in',
            'squad_details_link',
          ])
            k: r[k]!,
        });
        // Every text of the scroll ends inside it (8 in from the rim).
        for (final e in find.byType(RichText).evaluate()) {
          final rr = onGrid(tester, find.byWidget(e.widget), grid);
          if (rr.left < scroll.left || rr.top < scroll.top) continue;
          // The centred copies / Details link spans the scroll's width.
          if ((rr.width - 336).abs() < 0.5) continue;
          expect(
            rr.right,
            lessThanOrEqualTo(scroll.right - 8 + 0.5),
            reason: 'scroll text $rr runs past the scroll',
          );
        }
        // Passive, Ultimate and Blessing lines (mockup 05).
        final lines = tester
            .widget<Text>(
              find.descendant(
                of: find.byKey(const ValueKey('squad_detail_skills')),
                matching: find.byType(Text),
              ),
            )
            .data!;
        expect(lines.split('\n'), hasLength(3));
        expect(lines, contains(t('unit.blessing')));
        await writeRender(tester, 'squad_05', px);
        expect(tester.takeException(), isNull);
      });

      testWidgets('long names at the row ends are never cut', (tester) async {
        // Owner phone check 2026-12-15: "MEDJAY ARCHER" in the first column
        // read "DJAY ARCHER" (cut by the roster view at the stepped size).
        final g = GameModel(
          content: content,
          store: MemorySaveStore(),
          save: PlayerSave()..tutorial = TutorialStep.done,
          random: math.Random(3),
        );
        const ids = [
          'medjay',
          'odysseus',
          'sphinx',
          'sigurd',
          'zeus',
          'odysseus',
          'priestess',
          'setne',
          'medjay',
        ];
        for (final (i, id) in ids.indexed) {
          g.s.roster.add(OwnedUnit(iid: i + 1, unitId: id, level: 1));
        }
        g.s.squad[Slot.bl] = 1;
        g.s.nextIid = ids.length + 1;
        await pump(tester, px, dpr, app(g, const SquadScreen()));
        expect(tester.takeException(), isNull);
        final grid = gridAt(tester, 'frieze_clip');
        final view = byKey(tester, 'squad_roster_view', grid);
        for (final u in g.s.roster) {
          final f = find.byKey(ValueKey('card_name_${u.iid}'));
          inside(onGrid(tester, f, grid), view, 'name of ${u.unitId}');
          // Medjay Archer fits its box at the stepped 13 too.
          if (u.unitId == 'medjay') unscaled(tester, f, 'medjay name');
        }
      });
    });

    group('Unit detail (mockup 06) on $label', () {
      GameModel unitGame(String id, {int level = 32, int stars = 2}) {
        final save = PlayerSave()
          ..tutorial = TutorialStep.done
          ..summonerLevel = 60
          ..offerings = 12400
          ..gold = 86100
          ..xpScrolls = 4200
          ..nextIid = 2;
        save.roster.add(
          OwnedUnit(iid: 1, unitId: id, level: level, stars: stars),
        );
        return GameModel(
          content: content,
          store: MemorySaveStore(),
          save: save,
          random: math.Random(3),
        );
      }

      testWidgets('full mockup layout on the tall stage', (tester) async {
        await pump(
          tester,
          px,
          dpr,
          app(unitGame('zeus'), const UnitDetailScreen(iid: 1)),
        );
        expect(tester.takeException(), isNull);
        final grid = gridAt(tester, 'unit_shrine_art');
        expect(grid.width, closeTo(gridW, 0.5));
        expect(grid.height, closeTo(540, 1e-6));
        final e = grid.sideInset;
        const keys = [
          'unit.levelUp',
          'unit.max',
          'unit_stat_0',
          'unit_stat_7',
          'unit_level_cost',
          'unit_shrine_art',
          'unit_gear_unit.gear.head',
          'unit_gear_unit.gear.arm',
          'unit.addToSquad',
          'unit.evolve',
          'unit_lore',
        ];
        final r = {for (final k in keys) k: byKey(tester, k, grid)};
        for (final x in r.entries) {
          onScreen(x.value, grid, x.key);
        }
        apart({
          for (final k in const [
            'unit_stat_7',
            'unit.levelUp',
            'unit.max',
            'unit_level_cost',
            'unit.addToSquad',
            'unit.evolve',
            'unit_shrine_art',
            'unit_gear_unit.gear.arm',
            'unit_lore',
          ])
            k: r[k]!,
        });
        // Stats on the left edge, skills to the right edge, the shrine
        // between them with its unit centred.
        expect(r['unit_stat_0']!.left, closeTo(28, 0.01));
        expect(r['unit_stat_0']!.width, closeTo(210 + e / 2, 0.01));
        expect(r['unit_lore']!.left, closeTo(728 + 1.5 * e, 0.01));
        expect(r['unit_lore']!.right, closeTo(grid.width - 22, 0.6));
        expect(r['unit_shrine_art']!.center.dx, closeTo(476 + e, 0.5));
        // Each stat row: label, value and bonus apart and inside the row.
        for (var i = 0; i < 8; i++) {
          final row = byKey(tester, 'unit_stat_$i', grid);
          final texts =
              [
                for (final el
                    in find
                        .descendant(
                          of: find.byType(Stack).first,
                          matching: find.byType(RichText),
                        )
                        .evaluate())
                  onGrid(tester, find.byWidget(el.widget), grid),
              ].where(
                (x) =>
                    x.center.dy > row.top &&
                    x.center.dy < row.bottom &&
                    x.center.dx > row.left &&
                    x.center.dx < row.right,
              );
          for (final x in texts) {
            inside(x, row, 'stat $i text', pad: 2);
          }
          apart({for (final (j, x) in texts.indexed) 'stat $i text $j': x});
        }
        // Skills texts stay inside the skills panel and don't run into
        // each other.
        final skills = Rect.fromLTRB(728 + 1.5 * e, 76, grid.width - 22, 532);
        final skillTexts = <String, Rect>{};
        for (final (i, el) in find.byType(RichText).evaluate().indexed) {
          final x = onGrid(tester, find.byWidget(el.widget), grid);
          if (x.left < skills.left - 1) continue;
          if (x.top < 80) continue; // the header's currency tablet
          inside(x, skills, 'skills text $i');
          skillTexts['skills text $i'] = x;
        }
        expect(skillTexts.length, greaterThanOrEqualTo(6));
        apart(skillTexts);
        await writeRender(tester, 'unit_detail_06', px);
        expect(tester.takeException(), isNull);
      });

      testWidgets('the evolve sheet sits centred, its lines apart', (
        tester,
      ) async {
        final step = EvolutionRules(content).stepFrom('hoplite')!;
        await pump(
          tester,
          px,
          dpr,
          app(
            unitGame('hoplite', level: 10, stars: 0),
            const UnitDetailScreen(iid: 1),
          ),
        );
        await tester.tap(find.byKey(const Key('unit.evolve')));
        await tester.pump();
        await settleImages(tester);
        expect(tester.takeException(), isNull);
        final grid = gridAt(tester, 'evolve_card');
        expect(grid.width, closeTo(gridW, 0.5));
        final card = byKey(tester, 'evolve_card', grid);
        expect(card.width, closeTo(540, 0.01));
        expect(card.height, closeTo(336, 0.01));
        expect(card.center.dx, closeTo(grid.width / 2, 0.5));
        expect(card.center.dy, closeTo(270, 0.5));
        final need = byKey(tester, 'evolve_need', grid);
        final confirm = byKey(tester, 'evolve.confirm', grid);
        inside(need, card, 'need line');
        expect(need.bottom, lessThanOrEqualTo(confirm.top + 0.5));
        expect(step.to, isNotEmpty);
      });
    });
  }

  test('squad synergies come from data (synergies.json)', () {
    UnitDef d(String id) => content.unitById[id]!;
    final greek = squadSynergies(content, [
      d('zeus'),
      d('heracles'),
      d('odysseus'),
      d('hoplite'),
    ]);
    expect(greek.pantheons, hasLength(1));
    expect(greek.pantheons.single.pantheon, 'greek');
    expect(greek.pantheons.single.count, 4);
    expect(
      greek.pantheons.single.pct,
      content.synergies.pantheon['greek']!.pct[4],
    );
    // One unit of a pantheon gives nothing.
    final mixed = squadSynergies(content, [d('zeus'), d('sigurd')]);
    expect(mixed.pantheons, isEmpty);
    expect(mixed.balancedPct, isNull);
  });

  test('roster columns and rows: 7 a row, two whole rows', () {
    // 7 at 82 on 960 and at 105 on 1200: every name box (pitch - 2) stays
    // within the view, which reaches 8 left and 4 right of the grid.
    expect(rosterColumns(560), 7);
    expect(rosterLead(82), 0);
    expect(rosterColumns(800, 105), 7);
    expect(rosterLead(105), 11.5);
    expect(rosterColumns(800, 116), 7);
    expect(rosterLead(116), 17);
    for (final (gridW, pitch) in const [
      (560.0, 82.0),
      (800.0, 105.0),
      (800.0, 116.0),
    ]) {
      final cols = rosterColumns(gridW, pitch);
      final lead = 8 + rosterLead(pitch);
      final nameHalf = (pitch - 2) / 2;
      expect(lead + 32 - nameHalf, greaterThanOrEqualTo(0));
      expect(
        lead + (cols - 1) * pitch + 32 + nameHalf,
        lessThanOrEqualTo(gridW + 12),
      );
    }
    // The mockup's 106 when it fits; else tight enough for two whole rows
    // (194-tall view: card 78 + name 12 or 17).
    expect(rosterRowPitch(400, 90), 106);
    expect(rosterRowPitch(194, 90), 100);
    expect(rosterRowPitch(194, 95), 95);
    expect(rosterRowPitch(150, 95), 95);
    expect(fmtPct(25), '25');
    expect(fmtPct(12.5), '12.5');
  });
}

/// Decodes every image on screen, a few frames.
Future<void> settleImages(WidgetTester tester) async {
  for (var round = 0; round < 3; round++) {
    await tester.runAsync(() async {
      for (final e in find.byType(Image).evaluate()) {
        await precacheImage((e.widget as Image).image, e);
      }
      await Future<void>.delayed(const Duration(milliseconds: 100));
    });
    await tester.pump(const Duration(milliseconds: 100));
  }
}

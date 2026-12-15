// Owner round 2 (2026-12-15), handoff-check §3:
// Q61 one portrait size — units, items and pets draw at the Squad roster
//     card size (64 × 76 card, name under it) on Squad, Bag (Inventory,
//     Pets, Codex), the Helper picker and the Summon results (x10, x100).
// Q62 0★ stars — every star slot is drawn: star_off until earned.
// Q64 selected highlight — the tile or chip being viewed gets the gold rim
//     and lift, one at a time, following the selection (Squad, Bag, Pets,
//     Codex, Helper picker, Unit detail forms, Market sell).
// Q66 Codex — every unit with tier rim and owned state, per-myth counts,
//     search and Myth / Role / Tier filters, and the read-only unit card
//     with base stats from data and skills from strings.
// Checked on the owner's 20:9 phone (2400 × 1080 at 2.625) and a 16:9 phone
// (1920 × 1080 at 2). Renders at 1200 × 540 go to
// test/goldens/out/<name>_r2_render.png (git-ignored) for review.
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
import 'package:pantheon_legends/preview/pets_preview.dart';
import 'package:pantheon_legends/save/player_save.dart';
import 'package:pantheon_legends/state/game.dart';
import 'package:pantheon_legends/state/game_units.dart';
import 'package:pantheon_legends/ui/bag_codex_tab.dart';
import 'package:pantheon_legends/ui/bag_screen.dart';
import 'package:pantheon_legends/ui/helper_picker.dart';
import 'package:pantheon_legends/ui/kit.dart';
import 'package:pantheon_legends/ui/market_sell_screen.dart';
import 'package:pantheon_legends/ui/portrait_tile.dart';
import 'package:pantheon_legends/ui/squad_screen.dart';
import 'package:pantheon_legends/ui/summon_reveal.dart';
import 'package:pantheon_legends/ui/unit_detail_screen.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';
import 'package:pl_sim/pl_sim.dart' show Slot;

import 'goldens/golden_kit.dart' show loadGoldenFonts;

const phones = [
  ('20:9', Size(2400, 1080), 2.625),
  ('16:9', Size(1920, 1080), 2.0),
];

void main() {
  late Content content;
  late Strings t;

  setUpAll(() async {
    content = await Content.load((f) => File('assets/data/$f').readAsString());
    t = await Strings.load();
    await loadGoldenFonts();
  });

  GameModel game() {
    final g = GameModel(
      content: content,
      store: MemorySaveStore(),
      save: PlayerSave()
        ..tutorial = TutorialStep.done
        ..summonerLevel = 60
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

  Future<void> settleImages(WidgetTester tester) async {
    for (var round = 0; round < 3; round++) {
      await tester.runAsync(() async {
        for (final e in find.byType(Image).evaluate()) {
          await precacheImage((e.widget as Image).image, e);
        }
        await Future<void>.delayed(const Duration(milliseconds: 50));
      });
      await tester.pump(const Duration(milliseconds: 200));
    }
  }

  Future<void> pump(
    WidgetTester tester,
    Size px,
    double dpr,
    GameModel g,
    Widget home,
  ) async {
    tester.view.physicalSize = px;
    tester.view.devicePixelRatio = dpr;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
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
    await settleImages(tester);
  }

  Future<void> render(WidgetTester tester, String name, Size px) async {
    if (px.width != 2400) return;
    final boundary =
        shotKey.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final ratio = 1200 / boundary.size.width;
    final shot = (await tester.runAsync(
      () => boundary.toImage(pixelRatio: ratio),
    ))!;
    final png = (await tester.runAsync(
      () => shot.toByteData(format: ui.ImageByteFormat.png),
    ))!;
    final out = Directory('test/goldens/out')..createSync(recursive: true);
    File('${out.path}/${name}_r2_render.png')
        .writeAsBytesSync(png.buffer.asUint8List());
  }

  /// Every [PortraitTile]'s card is the roster card, 64 × 76 grid units,
  /// with its name (when it has one) under the card, not over it.
  void rosterSize(WidgetTester tester, {Finder? within}) {
    final tiles = within == null
        ? find.byType(PortraitTile)
        : find.descendant(of: within, matching: find.byType(PortraitTile));
    expect(tiles, findsWidgets);
    for (final e in tiles.evaluate()) {
      final scale = UiGrid.of(e).scale;
      final card = find.descendant(
        of: find.byWidget(e.widget),
        matching: find.byType(SelectGlow),
      );
      final r = tester.getRect(card.first);
      expect(r.width / scale, closeTo(tileCardW, 0.01));
      expect(r.height / scale, closeTo(tileCardH, 0.01));
      final w = e.widget as PortraitTile;
      if (w.name != null) {
        // The name's box is the tile's last FittedBox (badges come first).
        final name = find.descendant(
          of: find.byWidget(e.widget),
          matching: find.byType(FittedBox),
        );
        expect(
          tester.getRect(name.last).top,
          greaterThanOrEqualTo(r.bottom - 0.5),
        );
      }
    }
  }

  Finder glows() => find.byKey(const ValueKey('select_glow'));

  /// The one highlight sits inside [f].
  void glowIn(Finder f) {
    expect(glows(), findsOneWidget);
    expect(find.descendant(of: f, matching: glows()), findsOneWidget);
  }

  int starCount(Finder card, String which) => find
      .descendant(
        of: card,
        matching: find.byWidgetPredicate(
          (w) => w is Kit && w.path == Kit.built(which),
        ),
      )
      .evaluate()
      .length;

  /// Phone check (round 2): in the scrolling grid [view], every tile
  /// whose card shows has its whole name inside the view at rest, and no
  /// bottom fade covers a name.
  void wholeRows(WidgetTester tester, Finder view) {
    final v = tester.getRect(view);
    final tiles = find.descendant(
      of: view,
      matching: find.byType(PortraitTile),
    );
    var seen = 0;
    for (final e in tiles.evaluate()) {
      final card = tester.getRect(
        find
            .descendant(
              of: find.byWidget(e.widget),
              matching: find.byType(SelectGlow),
            )
            .first,
      );
      if (card.top >= v.bottom || card.bottom <= v.top) continue;
      seen++;
      final name = tester.getRect(
        find
            .descendant(
              of: find.byWidget(e.widget),
              matching: find.byType(FittedBox),
            )
            .last,
      );
      expect(card.top, greaterThanOrEqualTo(v.top - 0.5));
      expect(
        name.bottom,
        lessThanOrEqualTo(v.bottom + 0.5),
        reason: 'name of a visible tile cut at the view bottom',
      );
      for (final f
          in find
              .byWidgetPredicate(
                (w) =>
                    w is DecoratedBox &&
                    w.decoration is BoxDecoration &&
                    (w.decoration as BoxDecoration).gradient != null,
              )
              .evaluate()) {
        final r = tester.getRect(find.byWidget(f.widget));
        expect(r.overlaps(name), isFalse, reason: 'a fade covers a name');
      }
    }
    expect(seen, greaterThan(0));
  }

  for (final (label, px, dpr) in phones) {
    group('on $label', () {
      testWidgets('Squad: roster cards, empty star slots, highlight', (
        tester,
      ) async {
        final g = game();
        await pump(tester, px, dpr, g, const SquadScreen());
        expect(tester.takeException(), isNull);
        rosterSize(tester);
        // Q62: every unit draws the data's star slots, earned ones lit.
        for (final u in g.s.roster) {
          final card = find.byKey(ValueKey('card_${u.iid}'));
          expect(starCount(card, 'star_on'), u.stars, reason: u.unitId);
          expect(
            starCount(card, 'star_off'),
            g.maxStars - u.stars,
            reason: u.unitId,
          );
        }
        // Q64: one highlight, on the chosen card, following a tap.
        final first = g.s.roster.first.iid;
        glowIn(find.byKey(ValueKey('card_$first')));
        await tester.tap(find.byKey(const ValueKey('card_4')));
        await tester.pump();
        await settleImages(tester);
        glowIn(find.byKey(const ValueKey('card_4')));
        await render(tester, 'squad', px);
      });

      testWidgets('Bag inventory: roster-size items, highlight follows', (
        tester,
      ) async {
        await pump(tester, px, dpr, game(), const BagScreen());
        expect(tester.takeException(), isNull);
        rosterSize(tester);
        wholeRows(tester, find.byKey(const ValueKey('bag.grid')));
        expect(glows(), findsOneWidget);
        await tester.tap(find.byKey(const ValueKey('bag.item.ore')));
        await tester.pump();
        glowIn(find.byKey(const ValueKey('bag.item.ore')));
        await render(tester, 'bag_inventory', px);
      });

      testWidgets('Bag pets: roster-size pets, star slots, highlight', (
        tester,
      ) async {
        await pump(tester, px, dpr, game(), const BagScreen(tab: BagTab.pets));
        expect(tester.takeException(), isNull);
        rosterSize(tester);
        wholeRows(tester, find.byKey(const ValueKey('pets.view')));
        final maxStars = content.pets.rules.ascensionMult.keys.reduce(math.max);
        for (final p in previewPets.take(6)) {
          final tile = find.byKey(ValueKey('pets.tile.${p.iid}'));
          expect(starCount(tile, 'star_on'), p.stars);
          expect(starCount(tile, 'star_off'), maxStars - p.stars);
        }
        await tester.tap(find.byKey(const ValueKey('pets.tile.3')));
        await tester.pump();
        glowIn(find.byKey(const ValueKey('pets.tile.3')));
        await render(tester, 'bag_pets', px);
      });

      testWidgets('Codex: every unit, owned state, counts, filters', (
        tester,
      ) async {
        final g = game();
        await pump(tester, px, dpr, g, const BagScreen(tab: BagTab.codex));
        expect(tester.takeException(), isNull);
        final all = content.units.units;
        final owned = {for (final u in g.s.roster) u.unitId};
        // Every unit and evolved form, at the roster size.
        for (final u in all) {
          expect(find.byKey(ValueKey('codex.${u.id}')), findsOneWidget);
        }
        rosterSize(tester);
        wholeRows(tester, find.byKey(const ValueKey('codex.rows')));
        // Never-owned: greyed with "?"; owned: named with their stars.
        expect(
          find.byKey(const ValueKey('tile_unknown')),
          findsNWidgets(all.length - owned.length),
        );
        expect(
          find.text(unitShortName(t, 'zeus').toUpperCase()),
          findsOneWidget,
        );
        expect(
          starCount(find.byKey(const ValueKey('codex.card.zeus')), 'star_on'),
          2,
        );
        // Per-myth owned / total.
        final counts = codexMythCounts(content, owned);
        for (final m in codexMyths) {
          final (have, total) = counts[m]!;
          expect(total, all.where((u) => u.pantheon == m).length);
          expect(
            tester
                .widget<NumText>(find.byKey(ValueKey('codex.myth_count.$m')))
                .text,
            '$have / $total',
          );
        }
        expect(counts['greek']!.$1, 2); // Zeus and the Spartan Hoplite.
        await render(tester, 'codex', px);

        // Myth filter: Greek only.
        await tester.tap(find.byKey(const ValueKey('codex.filter.myth')));
        await tester.pump();
        for (final u in all) {
          expect(
            find.byKey(ValueKey('codex.${u.id}')),
            u.pantheon == 'greek' ? findsOneWidget : findsNothing,
          );
        }
        expect(find.text(mythName(t, 'greek').toUpperCase()), findsWidgets);
        // Role filter on top: Greek guardians.
        await tester.tap(find.byKey(const ValueKey('codex.filter.role')));
        await tester.pump();
        for (final u in all) {
          final want = u.pantheon == 'greek' && u.roles.contains('guardian');
          expect(
            find.byKey(ValueKey('codex.${u.id}')),
            want ? findsOneWidget : findsNothing,
          );
        }
        // Back to all myths and roles, then the lowest tier.
        for (var i = 0; i < codexMyths.length; i++) {
          await tester.tap(find.byKey(const ValueKey('codex.filter.myth')));
          await tester.pump();
        }
        for (var i = 0; i < codexRoles.length; i++) {
          await tester.tap(find.byKey(const ValueKey('codex.filter.role')));
          await tester.pump();
        }
        await tester.tap(find.byKey(const ValueKey('codex.filter.tier')));
        await tester.pump();
        final low = all.map((u) => u.tier).reduce(math.min);
        for (final u in all) {
          expect(
            find.byKey(ValueKey('codex.${u.id}')),
            u.tier == low ? findsOneWidget : findsNothing,
          );
        }
        // Clear the tier, then search: only owned names match.
        final tiers = {for (final u in all) u.tier}.length;
        for (var i = 0; i < tiers; i++) {
          await tester.tap(find.byKey(const ValueKey('codex.filter.tier')));
          await tester.pump();
        }
        await tester.enterText(
          find.byKey(const ValueKey('codex.search')),
          'ze',
        );
        await tester.pump();
        expect(find.byKey(const ValueKey('codex.zeus')), findsOneWidget);
        expect(find.byType(PortraitTile), findsOneWidget);
        await tester.enterText(find.byKey(const ValueKey('codex.search')), '');
        await tester.pump();
        expect(find.byType(PortraitTile), findsNWidgets(all.length));
      });

      testWidgets('Codex card: art, base stats from data, skills', (
        tester,
      ) async {
        final g = game();
        await pump(tester, px, dpr, g, const BagScreen(tab: BagTab.codex));
        await tester.tap(find.byKey(const ValueKey('codex.zeus')));
        await tester.pump(const Duration(milliseconds: 400));
        await settleImages(tester);
        expect(tester.takeException(), isNull);
        expect(find.byKey(const ValueKey('codex.unit_card')), findsOneWidget);
        final def = content.unitById['zeus']!;
        final base = g.builder.pipeline.compute(def, level: 1, ascension: 0);
        expect(
          find.descendant(
            of: find.byKey(const ValueKey('codex.card.stat.0')),
            matching: find.text(fmtNum(base.hp)),
          ),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: find.byKey(const ValueKey('codex.card.stat.1')),
            matching: find.text(fmtNum(base.atk)),
          ),
          findsOneWidget,
        );
        expect(find.text(skillText(t, def.skills.ultimate)), findsOneWidget);
        for (final p in def.skills.passives) {
          expect(find.text(skillText(t, p)), findsOneWidget);
        }
        expect(
          tester
              .widget<PixText>(find.byKey(const ValueKey('codex.card.name')))
              .text,
          t(def.nameKey),
        );
        // The card sits on screen, its texts inside it.
        final card = tester.getRect(
          find.byKey(const ValueKey('codex.unit_card')),
        );
        final skills = tester.getRect(
          find.byKey(const ValueKey('codex.card.skills')),
        );
        expect(card.contains(skills.topLeft), isTrue);
        expect(card.contains(skills.bottomRight - const Offset(1, 1)), isTrue);
        await render(tester, 'codex_card', px);
        await tester.tap(find.byKey(const ValueKey('codex.card.close')));
        for (var i = 0; i < 5; i++) {
          await tester.pump(const Duration(milliseconds: 200));
        }
        expect(find.byKey(const ValueKey('codex.unit_card')), findsNothing);
        // The viewed unit stays highlighted.
        glowIn(find.byKey(const ValueKey('codex.zeus')));
        // A never-owned unit: silhouette and "?", no stats or skills.
        final unknown = content.units.units.firstWhere(
          (u) => !g.s.roster.any((r) => r.unitId == u.id),
        );
        await tester.ensureVisible(find.byKey(ValueKey('codex.${unknown.id}')));
        await tester.tap(find.byKey(ValueKey('codex.${unknown.id}')));
        await tester.pump(const Duration(milliseconds: 400));
        expect(
          tester
              .widget<PixText>(find.byKey(const ValueKey('codex.card.name')))
              .text,
          '?',
        );
        expect(find.byKey(const ValueKey('codex.card.stat.0')), findsNothing);
        expect(find.byKey(const ValueKey('codex.card.skills')), findsNothing);
      });

      testWidgets('Helper picker: unit portraits at the roster size', (
        tester,
      ) async {
        await pump(
          tester,
          px,
          dpr,
          game(),
          const HelperPickerCard(chapter: 1, act: 1),
        );
        expect(tester.takeException(), isNull);
        rosterSize(tester);
        await render(tester, 'helper', px);
      });

      testWidgets('Market sell and Unit detail forms: one highlight', (
        tester,
      ) async {
        await pump(tester, px, dpr, game(), const MarketSellScreen());
        expect(tester.takeException(), isNull);
        expect(glows(), findsOneWidget);
        await render(tester, 'market_sell', px);
        await pump(tester, px, dpr, game(), const UnitDetailScreen(iid: 1));
        expect(tester.takeException(), isNull);
        // The Normal form is on show: the one highlight.
        expect(glows(), findsOneWidget);
        await render(tester, 'unit_detail', px);
      });
    });
  }

  group('Summon results', () {
    SummonResult pull(String id, {bool shiny = false, String? action}) {
      final tier = content.unitById[id]!.tier;
      return SummonResult(
        unitId: id,
        tier: tier,
        shiny: shiny,
        byPity: false,
        essence: content.gacha.essence[tier] ?? 0,
        autoAction: action,
      );
    }

    // Phone check (round 2): the one-by-one reveal (mockup 32) lays out on
    // the tall stage at a whole ×2: the card is the mockup's size and every
    // part is on screen at its mockup place once the entry settles.
    for (final (label, px, dpr) in phones) {
      testWidgets('reveal on $label: mockup 32 size, all on screen', (
        tester,
      ) async {
        final pulls = SummonPull.of([
          pull('hoplite'),
          pull('medjay'),
          pull('priestess'),
          pull('sigurd'),
          for (var i = 0; i < 6; i++) pull('hoplite'),
        ], {});
        await pump(
          tester,
          px,
          dpr,
          game(),
          SummonReveal(
            pulls: pulls,
            content: content,
            t: t,
            initialIndex: 3,
            onFinished: () {},
          ),
        );
        await tester.pump(const Duration(seconds: 2));
        expect(tester.takeException(), isNull);
        final frame = find.byKey(const ValueKey('reveal_frame'));
        final grid = UiGrid.of(tester.element(frame));
        expect(grid.height, 540);
        expect(grid.physicalScale, grid.physicalScale.roundToDouble());
        final u = grid.scale;
        final ox = grid.sideInset;
        final screen = Offset.zero & tester.view.physicalSize / dpr;
        Rect at(String key) => tester.getRect(find.byKey(ValueKey(key)));
        void near(Rect r, double x, double y, double w, double h) {
          expect(r.left / u, closeTo(ox + x, 0.6));
          expect(r.top / u, closeTo(y, 0.6));
          expect(r.width / u, closeTo(w, 0.6));
          expect(r.height / u, closeTo(h, 0.6));
        }

        // Frame 300 × 372 at (330, 74), counter plaque 120 × 24 at
        // (420, 30), "Tap for next" at y 470: the entry scale is back to 1.
        final card = at('reveal_frame');
        near(card, 330, 74, 300, 372);
        near(at('reveal_counter_plaque'), 420, 30, 120, 24);
        expect(at('reveal_tap').top / u, closeTo(470, 0.6));
        final scale = tester.widget<Transform>(
          find
              .descendant(
                of: find.byKey(const ValueKey('reveal_card')),
                matching: find.byType(Transform),
              )
              .first,
        );
        expect(scale.transform.getMaxScaleOnAxis(), closeTo(1, 1e-9));
        final stars = find.descendant(
          of: find.byKey(const ValueKey('reveal_card')),
          matching: find.byWidgetPredicate(
            (w) =>
                w is Kit &&
                (w.path == Kit.built('star_on') ||
                    w.path == Kit.built('star_off')),
          ),
        );
        expect(stars, findsNWidgets(5));
        final plate = find.byWidgetPredicate(
          (w) => w is Kit && w.path == Kit.built('rv_plate'),
        );
        for (final f in [
          find.byKey(const ValueKey('reveal_counter')),
          find.byKey(const ValueKey('reveal_new')),
          find.byKey(const ValueKey('reveal_tap')),
          find.byKey(const ValueKey('skip_locked')),
          frame,
          plate,
          stars,
        ]) {
          for (final e in f.evaluate()) {
            final r = tester.getRect(find.byWidget(e.widget));
            expect(
              screen.contains(r.topLeft) &&
                  screen.contains(r.bottomRight - const Offset(0.5, 0.5)),
              isTrue,
              reason: '$f off screen: $r',
            );
          }
        }
        // Plate and stars inside the card frame; NEW on its top edge.
        expect(card.contains(tester.getRect(plate).center), isTrue);
        expect(card.contains(tester.getRect(stars.first).center), isTrue);
        expect(
          at('reveal_new').top,
          lessThan(card.top + 1),
          reason: 'NEW tag sits over the frame top',
        );
        await render(tester, 'summon_reveal', px);
      });
    }

    for (final (label, px, dpr) in phones) {
      for (final n in [10, 100]) {
        testWidgets('x$n on $label: roster-size cards, 0★ slots', (
          tester,
        ) async {
          final res = [
            pull('zeus'),
            pull('shieldmaiden', shiny: true),
            for (var i = 0; i < n - 2; i++)
              pull(
                i.isEven ? 'hoplite' : 'medjay',
                action: i % 3 == 0 ? 'released' : null,
              ),
          ];
          final maxStars = content.gacha.ascensionCopies.keys.reduce(math.max);
          await pump(
            tester,
            px,
            dpr,
            game(),
            SummonResultsView(
              pulls: SummonPull.of(res, {'hoplite'}),
              t: t,
              againCost: 1,
              onDone: () {},
              maxStars: maxStars,
            ),
          );
          expect(tester.takeException(), isNull);
          rosterSize(tester);
          // New copies arrive at 0★: every slot empty.
          final tile = find.byKey(const ValueKey('tile_zeus'));
          expect(starCount(tile, 'star_on'), 0);
          expect(starCount(tile, 'star_off'), maxStars);
          expect(find.byKey(const ValueKey('shiny_rim')), findsOneWidget);
          await render(tester, 'summon_x$n', px);
        });
      }
    }
  });
}

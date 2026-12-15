// Mockup fixes for Summon (03 / 04 / 32 / 33), Squad (05) and Unit detail
// (06): odds with 4 significant figures (ui-spec §5.12), the pity count,
// glyph-free badges and checks, x100 names inside their cells, the red
// upgrade dots and the Squad buttons' places.
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/app.dart';
import 'package:pantheon_legends/core/boot.dart';
import 'package:pantheon_legends/save/player_save.dart';
import 'package:pantheon_legends/state/game.dart';
import 'package:pantheon_legends/state/game_units.dart';
import 'package:pantheon_legends/ui/kit.dart';
import 'package:pantheon_legends/ui/squad_screen.dart';
import 'package:pantheon_legends/ui/summon_reveal.dart';
import 'package:pantheon_legends/ui/summon_screen.dart';
import 'package:pantheon_legends/ui/unit_detail_screen.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';
import 'package:pl_sim/pl_sim.dart' show Slot;

void main() {
  late Content content;
  late Strings t;

  setUpAll(() async {
    content = await Content.load((f) => File('assets/data/$f').readAsString());
    t = await Strings.load();
  });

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

  Future<GameModel> pumpApp(
    WidgetTester tester,
    Widget home,
    PlayerSave save,
  ) async {
    await tester.binding.setSurfaceSize(const Size(1920, 1080));
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.resetDevicePixelRatio);
    final g = GameModel(
      content: content,
      store: MemorySaveStore(),
      save: save,
      random: math.Random(3),
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          gameProvider.overrideWithValue(g),
          stringsProvider.overrideWithValue(t),
        ],
        child: PantheonLegendsApp(home: home),
      ),
    );
    await tester.pump();
    return g;
  }

  /// Every Text's plain characters under [root].
  String allText(WidgetTester tester, Finder root) => [
    for (final e
        in find
            .descendant(of: root, matching: find.byType(RichText))
            .evaluate())
      (e.widget as RichText).text.toPlainText(),
  ].join();

  group('odds (ui-spec §5.12: 4 significant figures)', () {
    test('the spec examples', () {
      expect(fmtOdds(0.75), '75.00');
      expect(fmtOdds(0.2390), '23.90');
      expect(fmtOdds(0.01), '1.000');
      expect(fmtOdds(0.001), '0.1000');
      expect(fmtOdds(0.00001), '0.001000');
      expect(fmtOdds(0.00007143), '0.007143');
    });

    test('gacha.json tier rates: 4 figures each, never rounded past 100%', () {
      final rates = content.gacha.tierRates;
      var sum = 0.0;
      for (final r in rates.values) {
        final s = fmtOdds(r);
        final digits = s.replaceAll('.', '').replaceFirst(RegExp('^0+'), '');
        expect(digits, hasLength(4), reason: s);
        expect(double.parse(s), closeTo(r * 100, r * 100 * 5e-4));
        sum += double.parse(s);
      }
      expect(sum, closeTo(100, 0.01));
      // The Hero rate (0.23899) no longer shows as 24%.
      expect(fmtOdds(rates[2]!), '23.90');
    });

    testWidgets('Summon shows the odds line and the pity count in g4', (
      tester,
    ) async {
      final save = PlayerSave()
        ..tutorial = TutorialStep.done
        ..pity = 10;
      final g = await pumpApp(tester, const SummonScreen(), save);
      final r = content.gacha.tierRates;
      expect(
        find.text(
          t('summon.odds_line', {
            for (var i = 1; i <= 5; i++) 't$i': fmtOdds(r[i]!),
          }),
        ),
        findsOneWidget,
      );
      final left = find.byKey(const ValueKey('pity_left'));
      expect(left, findsOneWidget);
      final px = tester.widget<PixText>(left);
      expect(px.text, '${content.gacha.pity.at - g.s.pity}');
      expect((px.size, px.color), (14.0, pityGold));
      expect(tester.takeException(), isNull);
    });
  });

  group('summon results', () {
    testWidgets('the fed badge is drawn (arrow + star art), no tofu text', (
      tester,
    ) async {
      await tester.binding.setSurfaceSize(const Size(1920, 1080));
      final pulls = SummonPull.of(
        [pull('hoplite', action: 'fed')],
        {'hoplite'},
      );
      final badge = outcomeBadge(t, pulls.single, h: 20)!;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(body: Center(child: badge)),
        ),
      );
      final b = find.byKey(const ValueKey('badge_fed'));
      expect(
        find.descendant(
          of: b,
          matching: find.byKey(const ValueKey('glyph_arrow')),
        ),
        findsOneWidget,
      );
      final star = find.descendant(
        of: b,
        matching: find.byKey(const ValueKey('glyph_star')),
      );
      expect(tester.widget<Kit>(star).path, Kit.built('star_on'));
      final text = allText(tester, b);
      expect(text.contains('→') || text.contains('★'), isFalse);
    });

    testWidgets('Again: the cost is ink on gold (no outline)', (tester) async {
      await tester.binding.setSurfaceSize(const Size(1920, 1080));
      final cost = content.gacha.price.offeringsPerSummon * 10;
      await tester.pumpWidget(
        MaterialApp(
          home: SummonResultsView(
            pulls: SummonPull.of([pull('hoplite')], {}),
            t: t,
            againCost: cost,
            onAgain: () {},
            onDone: () {},
          ),
        ),
      );
      final again = find.byKey(const ValueKey('summon_again'));
      final num = tester.widget<Text>(
        find.descendant(of: again, matching: find.text(fmtNum(cost))),
      );
      expect(num.style!.color, ink);
      expect(num.style!.shadows, isNull);
    });

    testWidgets('x100: every name stays inside its 92 px cell', (tester) async {
      await tester.binding.setSurfaceSize(const Size(1920, 1080));
      final res = [
        pull('setne'),
        pull('shieldmaiden'),
        for (var i = 0; i < 48; i++) pull('hoplite', action: 'fed'),
        for (var i = 0; i < 50; i++) pull('priestess', action: 'released'),
      ];
      await tester.pumpWidget(
        MaterialApp(
          home: SummonResultsView(
            pulls: SummonPull.of(res, {'hoplite', 'priestess'}),
            t: t,
            againCost: 1,
            onDone: () {},
          ),
        ),
      );
      final names = find.byWidgetPredicate(
        (w) =>
            w.key is ValueKey<String> &&
            (w.key! as ValueKey<String>).value.startsWith('name_'),
      );
      expect(names, findsWidgets);
      final s = tester.getSize(find.byType(SummonResultsView)).width / 960;
      for (final e in names.evaluate().take(20)) {
        final box = tester.getRect(find.byWidget(e.widget));
        expect(box.width / s, lessThanOrEqualTo(92 - 2 * nameGap + 0.01));
        final text = tester.widget<Text>(
          find.descendant(
            of: find.byWidget(e.widget),
            matching: find.byType(Text),
          ),
        );
        // The roster card's 10 px name (owner Q61, 2026-12-15).
        expect(text.style!.fontSize, 10);
        expect(text.maxLines, 1);
      }
      // Setne Khamwas runs wider than the cell: scaled into it, centred.
      final setne = tester.getRect(find.byKey(const ValueKey('name_setne')));
      final tile = tester.getRect(find.byKey(const ValueKey('tile_setne')));
      expect(
        setne.width,
        lessThanOrEqualTo(tile.width - 2 * nameGap * tile.width / 92 + 0.01),
      );
      expect((setne.center.dx - tile.center.dx).abs(), lessThan(0.6));
      expect(tester.takeException(), isNull);
    });

    test('reveal glow: the mockup ellipse (360 × 300 at 480, 250, 70 %)', () {
      final g = revealGlow(const Color(0x33C4823E));
      expect(g.radius, closeTo(300 / 540, 1e-9));
      expect(g.stops, [0, 0.7]);
      expect(g.colors.last, ink);
      final m = g.transform!.transform(const Rect.fromLTWH(0, 0, 960, 540));
      // A point 300 px right of the centre maps back 250 px out: ×1.2 wide.
      final p = m!.storage;
      expect(p[0], closeTo(1.2, 1e-9));
      expect(p[5], closeTo(1, 1e-9));
    });
  });

  group('squad (mockup 05)', () {
    PlayerSave squadSave() {
      final s = PlayerSave()
        ..tutorial = TutorialStep.done
        ..summonerLevel = 30;
      s.roster.addAll([
        OwnedUnit(iid: 1, unitId: 'zeus', level: 32),
        OwnedUnit(iid: 2, unitId: 'heracles', level: 30),
        // Two Athenas: one copy readies the other's next star.
        OwnedUnit(iid: 3, unitId: 'athena', level: 41),
        OwnedUnit(iid: 4, unitId: 'athena', level: 1),
      ]);
      s.squad[Slot.bl] = 1;
      s.squad[Slot.br] = 2;
      s.nextIid = 5;
      return s;
    }

    testWidgets('squad members get a drawn check, not a "0" glyph', (
      tester,
    ) async {
      await pumpApp(tester, const SquadScreen(), squadSave());
      expect(find.byKey(const ValueKey('squad_check')), findsNWidgets(2));
      expect(find.text('✓'), findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('red dots: ascension-ready cards and their Upgrade button', (
      tester,
    ) async {
      final g = await pumpApp(tester, const SquadScreen(), squadSave());
      final athena = g.s.unitByIid(3)!;
      expect(g.ascensionCopies(athena), greaterThanOrEqualTo(1));
      // Both Athenas count each other; Zeus and Heracles have no copy.
      expect(find.byKey(const ValueKey('upgrade_dot')), findsNWidgets(2));
      final dot = tester.widget<RedDot>(
        find.byKey(const ValueKey('upgrade_dot')).first,
      );
      expect(dot.size, 12);
      // Zeus is selected first: no dot on Upgrade.
      expect(find.byKey(const ValueKey('upgrade_button_dot')), findsNothing);
      await tester.tap(find.text('ATHENA').first);
      await tester.pump();
      final big = find.byKey(const ValueKey('upgrade_button_dot'));
      expect(big, findsOneWidget);
      expect(tester.widget<RedDot>(big).size, 14);
      final u = tester.getSize(find.byType(SquadScreen)).width / 960;
      final at = tester.getTopLeft(big) / u;
      expect((at.dx, at.dy), (918.0, 450.0));
      expect(tester.takeException(), isNull);
    });

    testWidgets('Auto-release is the navy 276 × 36 button at 312, 484', (
      tester,
    ) async {
      await pumpApp(tester, const SquadScreen(), squadSave());
      final b = find.byKey(const ValueKey('squad_auto_release'));
      final kb = tester.widget<KitButton>(b);
      expect((kb.color, kb.width, kb.height), ('navy', 276.0, 36.0));
      final u = tester.getSize(find.byType(SquadScreen)).width / 960;
      final at = tester.getTopLeft(b) / u;
      expect((at.dx, at.dy), (312.0, 484.0));
      expect(tester.takeException(), isNull);
    });

    testWidgets('frieze: world art ×1.5, sprites clipped, labels on 1 line', (
      tester,
    ) async {
      final save = squadSave();
      save.roster.add(OwnedUnit(iid: 5, unitId: 'hoplite', level: 30));
      save.squad[Slot.fr] = 5;
      save.nextIid = 6;
      await pumpApp(tester, const SquadScreen(), save);
      final bg = tester.widget<Kit>(
        find.descendant(
          of: find.byKey(const ValueKey('frieze_bg')),
          matching: find.byType(Kit),
        ),
      );
      // 800 × 360 art at 1200 × 540: ×1.5 of the grid, ×3 on device.
      expect((bg.width, bg.height), (1200.0, 540.0));
      expect(find.byKey(const ValueKey('frieze_clip')), findsOneWidget);
      final u = tester.getSize(find.byType(SquadScreen)).width / 960;
      final label = tester.getRect(find.byKey(const ValueKey('ledge_fr')));
      expect(label.width / u, lessThanOrEqualTo(160.01));
      expect(label.height / u, lessThanOrEqualTo(16.01));
      for (final e
          in find
              .byWidgetPredicate(
                (w) =>
                    w.key is ValueKey<String> &&
                    (w.key! as ValueKey<String>).value.startsWith('card_name_'),
              )
              .evaluate()) {
        final r = tester.getRect(find.byWidget(e.widget));
        // Name box: the column pitch less 2 (80 at 82), so "Medjay Archer"
        // fits unscaled (owner phone check 2026-12-15).
        expect(r.width / u, lessThanOrEqualTo(80.01));
        expect(r.height / u, lessThanOrEqualTo(12.01));
      }
      expect(tester.takeException(), isNull);
    });
  });

  group('unit detail (mockup 06)', () {
    testWidgets('"★" is the star art and numbers are Silkscreen', (
      tester,
    ) async {
      final save = PlayerSave()
        ..tutorial = TutorialStep.done
        ..nextIid = 2;
      save.roster.add(OwnedUnit(iid: 1, unitId: 'zeus', level: 32, stars: 2));
      await pumpApp(tester, const UnitDetailScreen(iid: 1), save);
      expect(find.byKey(const ValueKey('inline_star')), findsWidgets);
      for (final e in find.byType(RichText).evaluate()) {
        final s = (e.widget as RichText).text;
        expect(s.toPlainText().contains('★'), isFalse);
      }
      expect(tester.takeException(), isNull);
    });

    test('richSpans: digits (with . % K) in Silkscreen, ★ as art', () {
      final spans = richSpans('Ascension 2★ · 260% ATK · 1.2K');
      final nums = [
        for (final s in spans.whereType<TextSpan>())
          if (s.style?.fontFamily == 'Silkscreen') s.text,
      ];
      expect(nums, ['2', '260%', '1.2K']);
      expect(spans.whereType<WidgetSpan>(), hasLength(1));
    });
  });
}

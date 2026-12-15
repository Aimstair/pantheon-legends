// Home, the Living Frieze and the result cards on the revised Q59 tall
// stage (handoff-check Q59, owner 2026-12-15): the grid is 540 tall at ×2
// physical on a 1080-px-tall phone and 540 × aspect wide (1200 on 20:9,
// 960 on 16:9). Mockup 01's layout keeps its full size: the left rail pins
// to the left edge, the right coin column, currency tablet and Summon to the
// right edge, the medallion row stays centred, and the battle world (×3,
// 800 world px across on 20:9) agrees with the HUD grid. Small text takes
// the ui-spec §9 Large-text step on 20:9, and every label must still fit
// its frame. Renders at 1200 × 540 (2400 × 1080 px) go to
// test/goldens/out/*_tall_render.png for review against the mockups.
@Tags(['golden'])
library;

import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flame/game.dart' show GameWidget;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/app.dart';
import 'package:pantheon_legends/battle/battle_game.dart';
import 'package:pantheon_legends/battle/battle_runner.dart';
import 'package:pantheon_legends/core/boot.dart';
import 'package:pantheon_legends/save/player_save.dart';
import 'package:pantheon_legends/state/game.dart';
import 'package:pantheon_legends/ui/home_screen.dart';
import 'package:pantheon_legends/ui/kit.dart';
import 'package:pantheon_legends/ui/medallion.dart';
import 'package:pantheon_legends/ui/offline_modal.dart';
import 'package:pantheon_legends/ui/preview_all.dart';
import 'package:pantheon_legends/ui/result_modal.dart';
import 'package:pantheon_legends/ui/transitions.dart';
import 'package:pantheon_legends/ui/ult_overlay.dart';
import 'package:pantheon_legends/ui/unlock_popup.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';
import 'package:pl_sim/pl_sim.dart';

import 'golden_kit.dart' show loadGoldenFonts;

/// The two phones every screen is checked on: label, physical size, density,
/// expected grid width.
const tallPhones = [
  ('20x9', Size(2400, 1080), 2.625, 1200.0), // Galaxy A73
  ('16x9', Size(1920, 1080), 2.0, 960.0), // the mockups
];

Future<void> _settle(WidgetTester tester, {int rounds = 3}) async {
  for (var round = 0; round < rounds; round++) {
    await tester.runAsync(() async {
      for (final e in find.byType(Image).evaluate()) {
        await precacheImage((e.widget as Image).image, e);
      }
      await Future<void>.delayed(const Duration(milliseconds: 200));
    });
    await tester.pump(const Duration(milliseconds: 400));
  }
}

/// The tall stage (labels on other layers, such as the hidden area-loading
/// overlay, are not this screen's).
final _tallStage = find.byWidgetPredicate((w) => w is UiStage && w.tall);

Rect _renderRect(RenderBox b) =>
    MatrixUtils.transformRect(b.getTransformTo(null), Offset.zero & b.size);

/// Every label on screen fits: no single-line label wraps, nothing is
/// clipped or past its line limit, and none is scaled down to fit (the
/// stepped size stays the size drawn).
void expectTextFits(WidgetTester tester, UiGrid grid) {
  for (final e
      in find
          .descendant(of: _tallStage, matching: find.byType(RichText))
          .evaluate()) {
    final p = e.renderObject! as RenderParagraph;
    if (!p.hasSize || p.size.isEmpty) continue;
    final w = e.widget as RichText;
    final text = w.text.toPlainText();
    final multi = (w.maxLines ?? 1) > 1;
    if (!multi) {
      expect(
        p.getMaxIntrinsicWidth(double.infinity),
        lessThanOrEqualTo(p.size.width + 0.01),
        reason: '"$text" wraps or is cut (box ${p.size})',
      );
    }
    expect(p.didExceedMaxLines, isFalse, reason: '"$text" past its lines');
    // Line boxes are 1 em (height 1); the font's natural ascent above the
    // first line (even leading) is empty space, so the box must hold the
    // largest em, not the natural line.
    var em = w.text.style?.fontSize ?? 0.0;
    w.text.visitChildren((span) {
      final fs = span.style?.fontSize;
      if (fs != null) em = math.max(em, fs);
      return true;
    });
    final lines = multi ? (p.size.height / em).floorToDouble() : 1;
    expect(
      p.size.height + 0.01,
      greaterThanOrEqualTo(em * lines),
      reason: '"$text" is clipped vertically (box ${p.size}, em $em)',
    );
    final r = _renderRect(p);
    // Known: the Home medallion plaque (92 wide art) fits a long unit name
    // by scaling it down, at every size (mockup 01 shows "HOPLITE"; the
    // strings have only "Spartan Hoplite", see the report). It draws at
    // about 8 units on 16:9 and 7.7 with the 13 step; the level beside it
    // keeps its size.
    final inMedallion =
        find
            .ancestor(of: find.byWidget(w), matching: find.byType(UltMedallion))
            .evaluate()
            .isNotEmpty &&
        find
            .ancestor(of: find.byWidget(w), matching: find.byType(FittedBox))
            .evaluate()
            .isNotEmpty;
    if (inMedallion) {
      final drawnEm = em * r.height / (p.size.height * grid.scale);
      expect(drawnEm, greaterThanOrEqualTo(7.5), reason: '"$text" too small');
      continue;
    }
    expect(
      r.height / grid.scale,
      closeTo(p.size.height, p.size.height * 0.01 + 0.01),
      reason: '"$text" is drawn scaled',
    );
  }
}

/// Every frame's label lies inside the frame and is centred in it
/// (ui-spec §2.3; Silkscreen's 1-unit lift and buttons' 3-unit lip allowed).
void expectLabelsInFrames(WidgetTester tester, UiGrid grid) {
  final u = grid.scale;
  for (final e
      in find
          .descendant(of: _tallStage, matching: find.byType(Framed))
          .evaluate()) {
    final frame = _renderRect(e.renderObject! as RenderBox);
    final paras = [
      for (final pe
          in find
              .descendant(
                of: find.byWidget(e.widget),
                matching: find.byType(RichText),
              )
              .evaluate())
        _renderRect(pe.renderObject! as RenderBox),
    ];
    for (final r in paras) {
      expect(
        frame.inflate(0.01).contains(r.topLeft) &&
            frame.inflate(0.01).contains(r.bottomRight),
        isTrue,
        reason: 'label $r outside its frame $frame',
      );
    }
    // Frames that hold an icon beside the label (the wipe tips) centre the
    // pair, not the label alone.
    final pictures = find
        .descendant(of: find.byWidget(e.widget), matching: find.byType(Image))
        .evaluate()
        .length;
    if (paras.length == 1 && pictures <= 1) {
      final r = paras.single;
      expect(
        (r.center.dx - frame.center.dx).abs() / u,
        lessThanOrEqualTo(1.0),
        reason: 'label $r off-centre in $frame',
      );
      expect(
        (r.center.dy - frame.center.dy).abs() / u,
        lessThanOrEqualTo(2.0),
        reason: 'label $r off-centre in $frame',
      );
    }
  }
}

Future<void> _render(
  WidgetTester tester,
  GlobalKey key,
  double dpr,
  String name,
) async {
  final boundary =
      key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  final shot = (await tester.runAsync(
    () => boundary.toImage(pixelRatio: dpr),
  ))!;
  final png = (await tester.runAsync(
    () => shot.toByteData(format: ui.ImageByteFormat.png),
  ))!;
  final out = Directory('test/goldens/out')..createSync(recursive: true);
  File('${out.path}/${name}_tall_render.png')
      .writeAsBytesSync(png.buffer.asUint8List());
}

void main() {
  late Content content;
  late Strings t;

  setUpAll(() async {
    content = await Content.load((f) => File('assets/data/$f').readAsString());
    t = await Strings.load();
    await loadGoldenFonts();
  });

  GameModel game({int act = 3}) {
    final g = GameModel(
      content: content,
      store: MemorySaveStore(),
      save: PlayerSave()
        ..tutorial = TutorialStep.done
        ..chapter = 1
        ..act = act
        ..clearedChapter = 1
        ..clearedAct = act - 1
        ..summonerLevel = 23
        ..speed = 2
        ..autoNext = true,
      random: math.Random(3),
    );
    for (final (i, (slot, id, lv)) in const [
      (Slot.fl, 'zeus', 32),
      (Slot.fr, 'hoplite', 30),
      (Slot.bl, 'heracles', 30),
      (Slot.br, 'odysseus', 28),
    ].indexed) {
      g.s.roster.add(OwnedUnit(iid: i + 1, unitId: id, level: lv));
      g.s.squad[slot] = i + 1;
    }
    g.s.nextIid = 5;
    return g;
  }

  for (final (label, px, dpr, gridW) in tallPhones) {
    testWidgets('Home keeps mockup 01 on the tall stage ($label)', (
      tester,
    ) async {
      tester.view.physicalSize = px;
      tester.view.devicePixelRatio = dpr;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      PreviewAll.debugSwitch.value = true;
      addTearDown(() => PreviewAll.debugSwitch.value = false);

      final g = game()
        ..s.offerings = 12400
        ..s.gold = 86100;
      final key = GlobalKey();
      await tester.pumpWidget(
        RepaintBoundary(
          key: key,
          child: ProviderScope(
            overrides: [
              gameProvider.overrideWithValue(g),
              stringsProvider.overrideWithValue(t),
            ],
            child: const PantheonLegendsApp(home: HomeScreen()),
          ),
        ),
      );
      await _settle(tester);
      g.markSeen(
        DateTime.now().subtract(const Duration(hours: 2, minutes: 10)),
      );
      await tester.runAsync(() async {
        await tester.pump();
        for (final e in find.byType(Image).evaluate()) {
          await precacheImage((e.widget as Image).image, e);
        }
      });
      await tester.pump(const Duration(milliseconds: 50));
      expect(tester.takeException(), isNull);

      final grid = UiGrid.of(
        tester.element(find.byKey(const ValueKey('home-pet'))),
      );
      expect(grid.height, closeTo(540, 1e-6));
      expect(grid.width, closeTo(gridW, 1e-6));
      expect(grid.physicalScale, closeTo(2, 1e-6));
      final u = grid.scale;
      final inset = grid.sideInset;
      final screen = Offset.zero & (px / dpr);
      Rect at(Finder f) => tester.getRect(f);
      Rect units(Rect r) =>
          Rect.fromLTRB(r.left / u, r.top / u, r.right / u, r.bottom / u);
      Finder kit(String name) =>
          find.byWidgetPredicate((w) => w is Kit && w.path == Kit.built(name));
      Finder framed(String name) => find.byWidgetPredicate(
        (w) => w is Framed && w.image == Kit.built(name),
      );

      // Every mockup 01 element is there (the 432 pass shrank or moved
      // some), and on screen.
      final parts = <String, Finder>{
        'profile': find.byKey(const ValueKey('home-profile')),
        'lv': framed('plq_lv_56x20'),
        'power': find.byKey(const ValueKey('home-power')),
        'banner': find.byKey(const ValueKey('wave-banner')),
        'currency': kit('tablet_282x32'),
        for (final id in ['events', 'mail', 'pass', 'quests', 'shop'])
          'coin-$id': find.byKey(ValueKey('home-coin-$id')),
        'pause': find.byKey(const ValueKey('home-pause')),
        'speed': framed('ctl_speed'),
        'auto': framed('ctl_auto'),
        'social': find.byKey(const ValueKey('home-social')),
        'chat': find.byKey(const ValueKey('home-chat')),
        'pet': find.byKey(const ValueKey('home-pet')),
        'pet-plaque': framed('plq_56x18'),
        'helper': find.byKey(const ValueKey('home-helper')),
        'helper-plaque': framed('plq_74x18'),
        'chest': find.byKey(const ValueKey('home-chest')),
        'chest-plaque': framed('plq_66x20'),
        'summon': kit('summon_btn'),
        'summon-badge': find.byKey(const ValueKey('summon-badge')),
        'summon-plaque': framed('plq_summon_112x26'),
      };
      for (final MapEntry(:key, :value) in parts.entries) {
        expect(value, findsWidgets, reason: '$key missing');
        final r = at(value.first);
        expect(
          screen.inflate(0.5).contains(r.topLeft) &&
              screen.inflate(0.5).contains(r.bottomRight),
          isTrue,
          reason: '$key at $r is off the ${screen.size} screen',
        );
      }
      expect(find.byType(UltMedallion), findsNWidgets(4));
      // Chest timer plaque: the plq_66x20 Framed is also on nav plaques;
      // the chest's sits under the chest.
      final navs =
          find
              .byType(NavCoin)
              .evaluate()
              .map((e) => at(find.byWidget(e.widget)))
              .toList()
            ..sort((a, b) => a.top.compareTo(b.top));
      // Social (left) and the three right nav coins.
      expect(navs, hasLength(4));

      // Edge anchors (ui-spec §2.1, §3): left rail from the left edge.
      expect(units(at(parts['profile']!)).left, closeTo(12, 0.01));
      expect(units(at(parts['pause']!)).left, closeTo(14, 0.01));
      expect(units(at(parts['pause']!)).top, closeTo(118, 0.01));
      expect(units(at(parts['social']!)).left, closeTo(3, 0.01));
      expect(units(at(parts['chat']!)).left, closeTo(12, 0.01));
      // Right edge: currency x 668 (10 from the right), Summon x 822
      // (38 from the right), shortcut coins x 726–910.
      final w = grid.width;
      expect(w - units(at(parts['currency']!)).right, closeTo(10, 0.01));
      expect(w - units(at(parts['summon']!)).right, closeTo(38, 0.01));
      expect(units(at(parts['summon']!)).top, closeTo(402, 0.01));
      expect(w - units(at(parts['coin-shop']!)).right, closeTo(10, 0.01));
      expect(units(at(parts['coin-shop']!)).top, closeTo(48, 0.01));
      // The right nav column at its mockup size: 60 × 60 coins (Q59: the
      // 432 pass capped them at 48), x 884 from the right, y 104/190/276.
      final right = [
        for (final r in navs)
          if (r.left > screen.width / 2) units(r),
      ];
      expect(right, hasLength(3));
      for (final (i, r) in right.indexed) {
        expect(r.top, closeTo(104 + 86.0 * i, 0.01));
        expect(r.height, closeTo(60 + 16, 0.01));
        expect(w - r.right, closeTo(13, 0.01)); // box at x 881, 66 wide
      }
      for (final e in find.byType(NavCoin).evaluate()) {
        expect((e.widget as NavCoin).size, 60);
      }
      for (var i = 0; i + 1 < right.length; i++) {
        expect(right[i].bottom, lessThanOrEqualTo(right[i + 1].top + 1e-6));
      }
      // Centred: the medallion row (x 149 + 100 i on the 960 layout), the
      // Helper (566), the chest (672) and the pediment.
      final meds =
          find
              .byType(UltMedallion)
              .evaluate()
              .map((e) => units(at(find.byWidget(e.widget))))
              .toList()
            ..sort((a, b) => a.left.compareTo(b.left));
      for (final (i, r) in meds.indexed) {
        expect(r.left, closeTo(inset + 149 + 100 * i, 0.51));
        expect(r.top + tabRoom, closeTo(431, 0.01));
      }
      expect(units(at(parts['helper']!)).left, closeTo(inset + 566, 0.51));
      expect(units(at(parts['chest']!)).left, closeTo(inset + 672, 0.51));
      final banner = units(at(parts['banner']!));
      expect(banner.center.dx, closeTo(w / 2, 1));
      expect(banner.top, closeTo(2, 0.01));

      // No two HUD pieces overlap (the badge rides the Summon medallion's
      // rim and the plaques their coins by design, as in mockup 01).
      final solid = <(String, Rect)>[
        for (final k in [
          'profile',
          'power',
          'banner',
          'currency',
          'coin-events',
          'coin-mail',
          'coin-pass',
          'coin-quests',
          'coin-shop',
          'pause',
          'speed',
          'auto',
          'chat',
          'pet',
          'helper',
          'chest',
          'summon',
        ])
          (k, at(parts[k]!.first).deflate(0.5)),
        for (final (i, r) in navs.indexed) ('nav$i', r.deflate(0.5)),
        // The medallion itself (its "TAP!" tab room above stays clear).
        for (final (i, r) in meds.indexed)
          (
            'med$i',
            Rect.fromLTRB(
              r.left * u,
              (r.top + tabRoom) * u,
              r.right * u,
              r.bottom * u,
            ).deflate(0.5),
          ),
      ];
      for (var i = 0; i < solid.length; i++) {
        for (var j = i + 1; j < solid.length; j++) {
          expect(
            solid[i].$2.overlaps(solid[j].$2),
            isFalse,
            reason: '${solid[i]} overlaps ${solid[j]}',
          );
        }
      }

      // The battle world agrees with the HUD grid: the 640 × 360 safe area
      // is the centred 960 × 540 layout (×1.5 units per world px), so the
      // fighters stand between the left rail and the right column and
      // above the medallion row, as in mockup 01.
      final bg = tester
          .widget<GameWidget<BattleGame>>(find.byType(GameWidget<BattleGame>))
          .game!;
      final o = bg.worldToScreen(0, 0);
      final e = bg.worldToScreen(BattleGame.worldW, BattleGame.worldH);
      expect(o.dx / u, closeTo(inset, 0.5));
      expect(o.dy / u, closeTo(0, 0.5));
      expect(e.dx / u, closeTo(inset + 960, 0.5));
      expect(e.dy / u, closeTo(540, 0.5));
      final r = bg.runner!;
      final medTop = meds.map((m) => m.top + tabRoom).reduce(math.min);
      for (final a in r.sim.squadUnits) {
        final feet = bg.worldToScreen(a.x, a.y);
        expect(feet.dy / u, lessThan(medTop), reason: '${a.id} under HUD');
        expect(feet.dx / u, greaterThan(units(at(parts['pause']!)).right));
      }
      for (final a in r.sim.enemies) {
        final feet = bg.worldToScreen(a.x, a.y);
        expect(feet.dx / u, lessThan(right.first.left), reason: a.id);
      }

      // Labels: stepped on 20:9 (11 → 13, 10 → 13), all fitting.
      final petLabel = tester.widget<Text>(
        find.descendant(of: parts['pet-plaque']!, matching: find.byType(Text)),
      );
      expect(petLabel.style!.fontSize, label == '20x9' ? 13 : 10);
      expectTextFits(tester, grid);
      expectLabelsInFrames(tester, grid);

      if (label == '20x9') await _render(tester, key, dpr, 'home_01');
    });

    testWidgets('frieze and chain keep mockup 09 on the tall stage ($label)', (
      tester,
    ) async {
      tester.view.physicalSize = px;
      tester.view.devicePixelRatio = dpr;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final squad = SquadBuilder(content).build({
        Slot.fl: const UnitBuild('zeus', level: 32),
        Slot.fr: const UnitBuild('hoplite', level: 30),
      });
      final runner = BattleRunner(
        content: content,
        squad: squad,
        stage: StageSpec.story(content, 1, 3),
        seed: U64(3, 93),
      )..chain = 2;
      final zeus = content.unitById['zeus']!;
      runner.shows.add(
        UltShow(
          casterId: 'none',
          unitId: 'zeus',
          tier: zeus.tier,
          pantheon: 'greek',
          skillNameKey: 'skill.${zeus.skills.ultimate.id}.name',
          manual: true,
          chainLink: 1,
        )..ageMs = ShowTiming.showMs / 2,
      );
      final bg = BattleGame(background: 'bg_othrys_a');
      final key = GlobalKey();
      await tester.pumpWidget(
        RepaintBoundary(
          key: key,
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            home: Scaffold(
              backgroundColor: const Color(0xFF3A2E5A),
              body: UiStage.tall(
                gridBuilder: (context, g) => UltOverlay(
                  runner: runner,
                  game: bg,
                  t: t,
                  width: g.width,
                  uiScale: g.scale,
                ),
              ),
            ),
          ),
        ),
      );
      await _settle(tester, rounds: 2);
      expect(tester.takeException(), isNull);

      final f = find.byKey(const ValueKey('frieze-0'));
      final grid = UiGrid.of(tester.element(f));
      final u = grid.scale;
      final frieze = tester.getRect(f);
      // Mockup 09 at its own size: 431 × 98 at (250, 112) on the centred
      // 960 layout.
      expect(UltOverlay.friezeScale(grid.physicalScale), 1);
      expect(frieze.left / u, closeTo(grid.sideInset + 250, 0.51));
      expect(frieze.top / u, closeTo(112, 0.01));
      expect(frieze.width / u, closeTo(431, 0.01));
      expect(frieze.height / u, closeTo(98, 0.01));
      final chain = tester.getRect(find.byKey(const ValueKey('chain')));
      expect(chain.left / u, closeTo(grid.sideInset + 700, 0.51));
      expect(chain.top / u, closeTo(118, 0.01));
      expect(chain.left, greaterThan(frieze.right));
      // The boss banner sits at its mockup place under the frieze.
      expect(BattleGame.bannerTopFor(grid.physicalScale), 182);
      expectTextFits(tester, grid);

      if (label == '20x9') await _render(tester, key, dpr, 'ult_09');
    });
  }

  const win = RunResult(
    outcome: RunOutcome.win,
    wavesCleared: 15,
    ticks: 192 * 1000 ~/ BattleSim.tickMs,
    damageByUnit: {},
    kills: {},
    revivesUsed: 0,
  );
  const rewards = ActRewards(
    offerings: 1200,
    gold: 5400,
    xpScrolls: 3600,
    firstClear: true,
    summonerLevelsGained: 0,
  );

  final cards = <(String, Widget Function())>[
    (
      'result',
      () => ResultCard(
        t: t,
        g: game(),
        result: win,
        rewards: rewards,
        onChoice: (_) {},
      ),
    ),
    (
      'result_tutorial',
      () => ResultCard(
        t: t,
        g: game(),
        result: win,
        rewards: rewards,
        firstTutorial: true,
        onChoice: (_) {},
      ),
    ),
    (
      'result_defeat',
      () => ResultCard(
        t: t,
        g: game(),
        result: const RunResult(
          outcome: RunOutcome.wipe,
          wavesCleared: 7,
          ticks: 90 * 1000 ~/ BattleSim.tickMs,
          damageByUnit: {},
          kills: {},
          revivesUsed: 1,
        ),
        onChoice: (_) {},
      ),
    ),
    (
      'wipe',
      () => WipeCard(
        t: t,
        g: game(act: 5),
        canRevive: true,
        bossHp: 0.38,
        onChoice: (_) {},
      ),
    ),
    (
      'wipe_noboss',
      () => WipeCard(t: t, g: game(), canRevive: true, onChoice: (_) {}),
    ),
    (
      'offline',
      () {
        final now = DateTime.now();
        final g = game()
          ..s.lastSeenMs = now
              .subtract(const Duration(hours: 6, minutes: 42))
              .millisecondsSinceEpoch;
        return OfflineCard(t: t, chest: g.offlineChest(now)!);
      },
    ),
    ('unlock', () => UnlockCard(t: t, cardKey: 'ascension', icon: 'ui_units')),
  ];

  for (final (label, px, dpr, gridW) in tallPhones) {
    for (final (name, build) in cards) {
      testWidgets('$name card keeps its mockup layout ($label)', (
        tester,
      ) async {
        tester.view.physicalSize = px;
        tester.view.devicePixelRatio = dpr;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        final key = GlobalKey();
        await tester.pumpWidget(
          RepaintBoundary(
            key: key,
            child: MaterialApp(
              debugShowCheckedModeBanner: false,
              home: Scaffold(
                backgroundColor: const Color(0xFF6E5A50),
                body: ColoredBox(color: modalScrim, child: build()),
              ),
            ),
          ),
        );
        await _settle(tester, rounds: 2);
        expect(tester.takeException(), isNull);

        final stage = find.byType(ModalStage);
        expect(stage, findsOneWidget);
        expect(tester.widget<ModalStage>(stage).tall, isTrue);
        final grid = UiGrid.of(tester.element(find.byType(KitButton).first));
        expect(grid.width, closeTo(gridW, 1e-6));
        expect(grid.height, closeTo(540, 1e-6));
        final u = grid.scale;
        final screen = Offset.zero & (px / dpr);

        // The 960 × 540 mockup frame sits centred, at mockup scale.
        final frame = tester.getRect(
          find.descendant(of: stage, matching: find.byType(Positioned)).first,
        );
        expect(frame.left / u, closeTo(grid.sideInset, 0.51));
        expect(frame.top / u, closeTo(0, 0.01));
        expect(frame.width / u, closeTo(960, 0.01));
        expect(frame.height / u, closeTo(540, 0.01));

        final parts = <(String, Rect)>[
          for (final type in [KitButton, Framed, HintBubble])
            for (final e in find.byType(type).evaluate())
              ('$type', tester.getRect(find.byWidget(e.widget))),
        ];
        for (final (what, r) in parts) {
          expect(
            screen.inflate(0.5).contains(r.topLeft) &&
                screen.inflate(0.5).contains(r.bottomRight),
            isTrue,
            reason: '$what at $r is off the ${screen.size} screen',
          );
        }
        final solid = [
          for (final (what, r) in parts)
            if (what != 'Framed') (what, r.deflate(0.5)),
        ];
        for (var i = 0; i < solid.length; i++) {
          for (var j = i + 1; j < solid.length; j++) {
            expect(
              solid[i].$2.overlaps(solid[j].$2),
              isFalse,
              reason: '${solid[i]} overlaps ${solid[j]}',
            );
          }
        }

        if (name == 'result_tutorial') {
          // The 432 pass squeezed the card to fit Pythia; on the tall stage
          // it is mockup 10 again with her bubble at (520, 454).
          final bubble = tester.getRect(find.byType(HintBubble));
          expect(bubble.left / u, closeTo(grid.sideInset + 520, 0.51));
          expect(bubble.top / u, closeTo(454, 0.01));
          final card = tester.getRect(
            find.byWidgetPredicate(
              (w) => w is Kit && w.path == Kit.built('mod_560x380'),
            ),
          );
          expect(card.top / u, closeTo(96, 0.01));
          expect(card.height / u, closeTo(380, 0.01));
        }
        if (name.startsWith('result')) {
          for (final e in find.byType(KitButton).evaluate()) {
            final b = e.widget as KitButton;
            final r = tester.getRect(find.byWidget(b));
            if (b.std) {
              // Q70 standard buttons (owner 2026-12-15) sit centred in the
              // mockup's 48- or 52-tall slots at 402.
              expect(
                r.center.dy / u,
                anyOf(closeTo(426, 0.01), closeTo(428, 0.01)),
              );
            } else {
              expect(r.top / u, anyOf(closeTo(402, 0.01), closeTo(404, 0.01)));
            }
          }
        }

        expectTextFits(tester, grid);
        expectLabelsInFrames(tester, grid);

        if (label == '20x9') await _render(tester, key, dpr, 'modal_$name');
      });
    }
  }
}

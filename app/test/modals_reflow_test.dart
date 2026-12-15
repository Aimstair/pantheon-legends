// The Pause and Auto modals on the Q59 grid (handoff-check Q59): 960 wide
// and 432 to 720 tall (the result cards moved to the tall stage, see
// goldens/home_tall_golden_test.dart). Each card keeps its mockup layout centred on the grid, so it
// fits every height with nothing off screen, no overflow and no two
// buttons (or Pythia's bubble) on top of each other. The 960 × 540 goldens
// (goldens/modals_golden_test.dart) stay the regression net for the
// mockup positions. Renders at 960 × 432 go to test/goldens/out/ for review.
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/core/boot.dart';
import 'package:pantheon_legends/save/player_save.dart';
import 'package:pantheon_legends/state/game.dart';
import 'package:pantheon_legends/ui/auto_release_modal.dart';
import 'package:pantheon_legends/ui/auto_summon_modal.dart';
import 'package:pantheon_legends/ui/kit.dart';
import 'package:pantheon_legends/ui/pause_modal.dart';
import 'package:pantheon_legends/ui/result_modal.dart';
import 'package:pantheon_legends/ui/transitions.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';

import 'goldens/golden_kit.dart' show loadGoldenFonts;

/// Phone sizes: label, physical size, density, grid height.
const phones = [
  ('432', Size(2400, 1080), 2.5, 432.0), // 20:9, Galaxy A73
  ('443', Size(2340, 1080), 2.4375, 443.0769), // 19.5:9
  ('540', Size(1920, 1080), 2.0, 540.0), // 16:9, the mockups
  ('720', Size(1920, 1440), 2.0, 720.0), // 4:3 tablet
];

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
        ..offerings = 5000,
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

  // The result, wipe, offline and unlock cards moved to the tall stage
  // (Q59 revised, owner 2026-12-15): goldens/home_tall_golden_test.dart.
  final cards = <(String, Widget Function())>[
    ('pause', () => PauseCard(t: t)),
    ('auto_summon', () => AutoSummonCard(t: t, g: game())),
    ('auto_release', () => AutoReleaseCard(t: t, g: game())),
  ];

  for (final (label, px, dpr, gridH) in phones) {
    for (final (name, build) in cards) {
      testWidgets('$name fits a 960 × $label grid (Q59)', (tester) async {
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
        for (var round = 0; round < 2; round++) {
          await tester.runAsync(() async {
            for (final e in find.byType(Image).evaluate()) {
              await precacheImage((e.widget as Image).image, e);
            }
            await Future<void>.delayed(const Duration(milliseconds: 100));
          });
          await tester.pump(const Duration(milliseconds: 400));
        }
        expect(tester.takeException(), isNull);

        final grid = UiGrid.of(tester.element(find.byType(KitButton).first));
        expect(grid.width, closeTo(960, 1e-6));
        expect(grid.height, closeTo(gridH, 1e-3));
        final screen = Offset.zero & (px / dpr);

        // Every frame, button and bubble lies on the screen.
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
        // Buttons and Pythia's bubble never overlap one another.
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
        // The card is centred: the mockup frame (540) sits half the
        // difference down (−54 on 20:9).
        final stage = find.byType(ModalStage);
        expect(stage, findsOneWidget);
        expect(tester.widget<ModalStage>(stage).tall, isFalse);

        if (label == '432') {
          final boundary =
              key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
          final shot = (await tester.runAsync(
            () => boundary.toImage(pixelRatio: dpr),
          ))!;
          final png = (await tester.runAsync(
            () => shot.toByteData(format: ui.ImageByteFormat.png),
          ))!;
          final out = Directory('test/goldens/out')
            ..createSync(recursive: true);
          File('${out.path}/modal_${name}_432_render.png')
              .writeAsBytesSync(png.buffer.asUint8List());
        }
      });
    }
  }

  test('the modal scrim is ink at 50 % (Q60, mockups 10–12)', () {
    expect(modalScrim, const Color(0x800D0B14));
    expect(modalBarrier, modalScrim);
  });
}

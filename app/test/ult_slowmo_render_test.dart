// The ultimate slow motion on screen (owner, handoff-check Q72): renders
// the battle world at 2400 × 1080 (Galaxy A73, dpr 2.625) on frames through
// the ease down, the hold and the ease back, to
// test/goldens/out/ult_slowmo_<phase>_r3_render.png (git-ignored) for
// review, and checks the caster's look changes between them (the glow
// eases in and pulses; nothing is frozen on one picture).
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flame/components.dart' show Vector2;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/battle/battle_game.dart';
import 'package:pantheon_legends/battle/battle_runner.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart' show SquadBuilder, UnitBuild;
import 'package:pl_sim/pl_sim.dart';

import 'goldens/golden_kit.dart' show loadGoldenFonts;

void main() {
  late Content c;
  setUpAll(() async {
    c = await Content.load((f) => File('assets/data/$f').readAsString());
    await loadGoldenFonts();
  });

  testWidgets('slow motion frames render at 2400 x 1080; the caster '
      'changes frame to frame (Q72)', (tester) async {
    const px = Size(2400, 1080);
    const dpr = 2.625;
    final r = BattleRunner(
      content: c,
      squad: SquadBuilder(c).build({
        Slot.fl: const UnitBuild('zeus', level: 20),
        Slot.fr: const UnitBuild('hoplite', level: 20),
        Slot.bl: const UnitBuild('medjay', level: 20),
        Slot.br: const UnitBuild('priestess', level: 20),
      }),
      stage: StageSpec.story(c, 1, 1),
      seed: U64(3, 93),
      auto: false,
    );
    final game = BattleGame(background: 'bg_othrys_a')
      ..runner = r
      ..dpr = dpr;
    game.onGameResize(Vector2(px.width / dpr, px.height / dpr));

    Future<Uint8List> shot(String? name) async {
      Future<ui.Image> draw() async {
        final rec = ui.PictureRecorder();
        final canvas = Canvas(rec)..scale(dpr);
        game.render(canvas);
        return rec.endRecording().toImage(px.width.toInt(), px.height.toInt());
      }

      // First pass starts the image loads; draw again once they are in.
      for (var i = 0; i < 3; i++) {
        await tester.runAsync(() async {
          (await draw()).dispose();
          await Future<void>.delayed(const Duration(milliseconds: 150));
        });
      }
      final img = (await tester.runAsync(draw))!;
      if (name != null) {
        final png = (await tester.runAsync(
          () => img.toByteData(format: ui.ImageByteFormat.png),
        ))!;
        final out = Directory('test/goldens/out')..createSync(recursive: true);
        File('${out.path}/ult_slowmo_${name}_r3_render.png')
            .writeAsBytesSync(png.buffer.asUint8List());
      }
      final raw = (await tester.runAsync(
        () => img.toByteData(format: ui.ImageByteFormat.rawRgba),
      ))!;
      return raw.buffer.asUint8List();
    }

    // Fill Zeus and tap him; step until the cast starts the slow motion.
    for (var i = 0; i < 20000; i++) {
      final z = r.sim.squadUnits.firstWhere((a) => a.slot == Slot.fl);
      if (z.energy >= 10000) break;
      r.update(1 / 60);
    }
    r.sim.tapUltimate(Slot.fl);
    for (var i = 0; i < 20000 && r.shows.isEmpty; i++) {
      r.update(1 / 60);
    }
    final s = r.shows.last;
    final zeus = r.actor(s.casterId)!;

    // Caster's box on screen (physical px), for the frame-to-frame check.
    final feet = game.worldToScreen(zeus.x, zeus.y) * dpr;
    final box = Rect.fromLTRB(
      feet.dx - 120,
      feet.dy - 260,
      feet.dx + 120,
      feet.dy + 20,
    );
    int diff(Uint8List a, Uint8List b) {
      var n = 0;
      final w = px.width.toInt();
      for (var y = box.top.toInt(); y < box.bottom.toInt(); y++) {
        for (var x = box.left.toInt(); x < box.right.toInt(); x++) {
          final i = (y * w + x) * 4;
          if ((a[i] - b[i]).abs() +
                  (a[i + 1] - b[i + 1]).abs() +
                  (a[i + 2] - b[i + 2]).abs() >
              24) {
            n++;
          }
        }
      }
      return n;
    }

    r.update(1 / 60); // easing down
    final easeIn = await shot('ease_in');
    expect(r.timeScale, inExclusiveRange(0.1, 1));
    for (var i = 0; i < 6; i++) {
      r.update(1 / 60);
    }
    final hold = await shot('hold');
    expect(r.timeScale, closeTo(0.1, 1e-9));
    expect(s.frozen, isTrue);
    while (s.frozen) {
      r.update(1 / 60);
    }
    r.update(1 / 60); // the skill has fired; time eases back up
    await shot('ease_back');
    expect(r.ultPaused, isTrue);
    expect(r.timeScale, inExclusiveRange(0.1, 1));
    // The caster's glow eased in between the first two frames.
    expect(diff(easeIn, hold), greaterThan(50));
  });
}

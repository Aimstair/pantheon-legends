import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/app.dart';
import 'package:pantheon_legends/core/boot.dart';
import 'package:pantheon_legends/save/player_save.dart';
import 'package:pantheon_legends/state/game.dart';
import 'package:pantheon_legends/state/game_modes.dart';
import 'package:pantheon_legends/ui/bag_screen.dart';
import 'package:pantheon_legends/ui/kit.dart';
import 'package:pantheon_legends/ui/modes_screen.dart';
import 'package:pantheon_legends/ui/settings_screen.dart';
import 'package:pl_content/pl_content.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'goldens/golden_kit.dart' show loadGoldenFonts;

/// Wider phones on the Q59 grid: the grid is always 960 units wide (432
/// tall on a 20:9 phone, 2400 × 1080), so Modes, Bag and Settings keep the
/// mockups' x positions and right margins on 20:9 as on 16:9; the heights
/// reflow (reflow_screens_test.dart).
void main() {
  late Content content;
  late Strings t;

  setUpAll(() async {
    content = await Content.load((f) => File('assets/data/$f').readAsString());
    t = await Strings.load();
    // The pixel fonts, so labels measure as on device.
    await loadGoldenFonts();
  });
  setUp(() => SharedPreferences.setMockInitialValues({}));

  /// Pumps [home] on a [px]-wide, 1080-tall surface; returns the grid width
  /// and the logical size of one grid unit.
  Future<(double, double)> pump(
    WidgetTester tester,
    Widget home,
    double px,
  ) async {
    await tester.binding.setSurfaceSize(Size(px, 1080));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final g = GameModel(
      content: content,
      store: MemorySaveStore(),
      save: PlayerSave()..tutorial = TutorialStep.done,
      random: math.Random(1),
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          gameProvider.overrideWithValue(g),
          stringsProvider.overrideWithValue(t),
          modesProgressProvider.overrideWithValue(ModesProgress()),
        ],
        child: PantheonLegendsApp(home: home),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));
    final u = px / UiStage.gridW;
    return (UiStage.gridW, u);
  }

  /// [f]'s rect in grid units (the grid is not offset vertically at 1080).
  Rect grid(WidgetTester tester, Finder f, double u) {
    final r = tester.getRect(f);
    return Rect.fromLTRB(r.left / u, r.top / u, r.right / u, r.bottom / u);
  }

  Finder kit(String name) =>
      find.byWidgetPredicate((w) => w is Kit && w.path == Kit.built(name));

  test('wideExtra: 0 on 16:9, the even extra width beyond 960', () {
    expect(wideExtra(960), 0);
    expect(wideExtra(900), 0);
    expect(wideExtra(1200), 240);
    expect(wideExtra(1171), 210);
  });

  test('WideKit copies sit on even offsets inside the repeating middle', () {
    for (final (src, width) in const [
      (330.0, 570.0),
      (290.0, 530.0),
      (560.0, 800.0),
      (290.0, 900.0),
    ]) {
      final o = WideKit.copyOffsets(src, width, 32);
      expect(o.first, 0);
      expect(o.last, width - src);
      for (var i = 1; i < o.length; i++) {
        expect((o[i] - o[i - 1]) % 2, 0);
        // The seam (next copy's left + inset) lies inside this copy's
        // middle.
        expect(o[i] - o[i - 1] + 32, lessThanOrEqualTo(src - 32));
      }
    }
    expect(bagGridColumns(0), 5);
    expect(bagGridColumns(240), 7);
  });

  for (final (px, label) in const [(2400.0, '20:9'), (1920.0, '16:9')]) {
    testWidgets('Modes on $label: chapters left, detail at the right margin', (
      tester,
    ) async {
      final (w, u) = await pump(tester, const ModesScreen(), px);
      expect(w, 960);
      final chapters = grid(tester, kit('col_220x430'), u);
      expect(chapters.left, closeTo(8, 2));
      expect(chapters.width, closeTo(220, 1));
      final middle = grid(
        tester,
        find.byKey(const ValueKey('modes_middle')),
        u,
      );
      expect(middle.left, closeTo(234, 2));
      final detail = grid(
        tester,
        find.byKey(const ValueKey('modes_detail')),
        u,
      );
      // Mockup 07: detail 570..954, 6 from the right edge.
      expect(detail.right, closeTo(w - 6, 2));
      expect(detail.width, closeTo(384, 1));
      expect(middle.right, closeTo(detail.left - 6, 2));
      // The act rows keep the mockup's inset in the middle column.
      final row = grid(tester, find.byKey(const ValueKey('modes_act_1_1')), u);
      expect(row.left, closeTo(254, 2));
      expect(row.right, closeTo(middle.right - 20, 2));
    });

    testWidgets('Bag on $label: inventory left, source at the right margin', (
      tester,
    ) async {
      final (w, u) = await pump(tester, const BagScreen(), px);
      final inv = grid(tester, find.byKey(const ValueKey('bag.inventory')), u);
      expect(inv.left, closeTo(16, 2));
      final src = grid(tester, find.byKey(const ValueKey('bag.source')), u);
      // Mockup 26: source 584..944, 16 from the right edge.
      expect(src.right, closeTo(w - 16, 2));
      expect(src.width, closeTo(360, 1));
      expect(inv.right, closeTo(src.left - 8, 2));
      // The mockup's five columns on every phone (the grid is 960 wide).
      expect(bagGridColumns(wideExtra(w)), 5);
    });

    testWidgets('Settings on $label: nav left, panel to the right margin', (
      tester,
    ) async {
      final (w, u) = await pump(tester, const SettingsScreen(), px);
      final nav = grid(tester, kit('set_nav_220x456'), u);
      expect(nav.left, closeTo(16, 2));
      final panel = grid(
        tester,
        find.byKey(const ValueKey('settings.panel')),
        u,
      );
      expect(panel.left, closeTo(244, 2));
      // Mockup 21: panel 244..944, 16 from the right edge.
      expect(panel.right, closeTo(w - 16, 2));
      // The music slider keeps its inset from the panel's right edge (row
      // control 16 in from the row, row 16 in from the panel).
      final slider = grid(
        tester,
        find.byKey(const ValueKey('settings.music')),
        u,
      );
      expect(slider.right, closeTo(panel.right - 32, 2));
    });
  }
}

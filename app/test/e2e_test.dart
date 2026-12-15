import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/app.dart';
import 'package:pantheon_legends/core/boot.dart';
import 'package:pantheon_legends/save/player_save.dart';
import 'package:pantheon_legends/state/game.dart';
import 'package:pl_content/pl_content.dart';

import 'e2e/tutorial_e2e.dart';

/// T-E2E-1 in the widget harness (every commit). The same flow runs on a
/// device and in Chrome from integration_test/ (C7 §7).
void main() {
  // Real file reads never finish inside testWidgets' fake clock: load first.
  late Content content;
  late Strings t;
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    // The app's own asset loader, so this also runs in Chrome
    // (flutter test --platform chrome).
    content = await loadContent();
    t = await Strings.load();
  });

  testWidgets('T-E2E-1: fresh install → tutorial → x10 → Act 1 clear', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(1920, 1080));
    final g = GameModel(
      content: content,
      store: MemorySaveStore(),
      save: PlayerSave(),
      random: math.Random(7),
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          gameProvider.overrideWithValue(g),
          stringsProvider.overrideWithValue(t),
        ],
        child: const PantheonLegendsApp(),
      ),
    );
    await runTutorialE2E(tester, t: t, g: g);
    expect(tester.takeException(), isNull);
  });
}

import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/app.dart';
import 'package:pantheon_legends/audio/audio_service.dart';
import 'package:pantheon_legends/audio/audio_settings.dart';
import 'package:pantheon_legends/core/boot.dart';
import 'package:pantheon_legends/core/haptics.dart';
import 'package:pantheon_legends/save/player_save.dart';
import 'package:pantheon_legends/save/summon_settings.dart';
import 'package:pantheon_legends/state/game.dart';
import 'package:pantheon_legends/ui/pause_modal.dart';
import 'package:pantheon_legends/ui/settings_screen.dart';
import 'package:pl_content/pl_content.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Settings (ui-spec §6.14, mockup 21) and the Pause modal (§3.3).
void main() {
  late Content content;
  late Strings t;
  late List<HapticCall> haptics;

  setUpAll(() async {
    content = await Content.load((f) => File('assets/data/$f').readAsString());
    t = await Strings.load();
  });
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    haptics = [];
    Haptics.instance
      ..reset()
      ..perform = haptics.add;
  });
  tearDown(() async {
    Haptics.instance.reset();
    await AudioService.instance.updateSettings(const AudioSettings());
  });

  GameModel model() => GameModel(
    content: content,
    store: MemorySaveStore(),
    save: PlayerSave()..tutorial = TutorialStep.done,
    random: math.Random(1),
  );

  Future<void> pump(WidgetTester tester, GameModel g, Widget home) async {
    await tester.binding.setSurfaceSize(const Size(1920, 1080));
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          gameProvider.overrideWithValue(g),
          stringsProvider.overrideWithValue(t),
        ],
        child: PantheonLegendsApp(home: home),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));
  }

  testWidgets('Sound shows music, effects and summon cutscenes', (
    tester,
  ) async {
    await pump(tester, model(), const SettingsScreen());
    expect(find.text(t('settings.title').toUpperCase()), findsOneWidget);
    expect(find.text(t('settings.music')), findsOneWidget);
    expect(find.text(t('settings.effects')), findsOneWidget);
    expect(find.text(t('settings.summon_cutscenes')), findsOneWidget);
  });

  testWidgets('Summon cutscenes: New units only is saved', (tester) async {
    final g = model();
    await pump(tester, g, const SettingsScreen());
    await tester.tap(find.byKey(const ValueKey('settings.cutscenes.new')));
    await tester.pump();
    expect(g.s.summonSettings.cutscenes, CutsceneMode.newUnitsOnly);
    expect(haptics, [HapticCall.selectionClick]);
  });

  testWidgets('Summon Skip shows only while the pass is active', (
    tester,
  ) async {
    final g = model();
    await pump(tester, g, const SettingsScreen());
    expect(find.text(t('settings.summon_skip')), findsNothing);

    await pump(tester, g, const SettingsScreen(passActive: true));
    expect(find.text(t('settings.summon_skip')), findsOneWidget);
    expect(g.s.summonSettings.summonSkip, isTrue); // default On
    await tester.tap(find.byKey(const ValueKey('settings.summon_skip')));
    await tester.pump();
    expect(g.s.summonSettings.summonSkip, isFalse);
  });

  testWidgets('the music slider steps in tenths with a selection tick', (
    tester,
  ) async {
    await pump(tester, model(), const SettingsScreen());
    final slider = find.byKey(const ValueKey('settings.music'));
    // Left edge of the 200-unit track: 0 %.
    final box = tester.getRect(slider);
    await tester.tapAt(Offset(box.left + 1, box.center.dy));
    await tester.pump();
    expect(AudioService.instance.settings.music, 0);
    expect(haptics, [HapticCall.selectionClick]);
  });

  testWidgets('the Pause modal returns Settings or resume', (tester) async {
    late BuildContext ctx;
    await pump(
      tester,
      model(),
      Builder(
        builder: (c) {
          ctx = c;
          return const SizedBox();
        },
      ),
    );
    var f = showPauseModal(ctx, t: t);
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text(t('home.paused').toUpperCase()), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('pause.settings')));
    await tester.pump(const Duration(milliseconds: 300));
    expect(await f, PauseChoice.settings);

    f = showPauseModal(ctx, t: t);
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.byKey(const ValueKey('pause.close')));
    await tester.pump(const Duration(milliseconds: 300));
    expect(await f, PauseChoice.resume);
  });
}

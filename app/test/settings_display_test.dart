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
import 'package:pantheon_legends/state/game.dart';
import 'package:pantheon_legends/ui/settings_screen.dart';
import 'package:pl_content/pl_content.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Settings nav tabs and the Display section (ui-spec §6.14, mockup 21).
void main() {
  late Content content;
  late Strings t;

  setUpAll(() async {
    content = await Content.load((f) => File('assets/data/$f').readAsString());
    t = await Strings.load();
  });
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    DisplaySettings.reset();
    Haptics.instance
      ..reset()
      ..perform = (_) {};
  });
  tearDown(() async {
    Haptics.instance.reset();
    await AudioService.instance.updateSettings(const AudioSettings());
  });

  Future<void> pump(WidgetTester tester, Widget home) async {
    await tester.binding.setSurfaceSize(const Size(1920, 1080));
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
        ],
        child: PantheonLegendsApp(home: home),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));
  }

  testWidgets('all eight section tabs show; only built ones open', (
    tester,
  ) async {
    await pump(tester, const SettingsScreen());
    for (final s in SettingsSection.values) {
      expect(
        find.descendant(
          of: find.byKey(ValueKey('settings.sec.${s.name}')),
          matching: find.text(t('settings.sec.${s.name}').toUpperCase()),
        ),
        findsOneWidget,
        reason: s.name,
      );
    }
    // Notifications needs FCM: tapping it keeps Sound open.
    await tester.tap(find.byKey(const ValueKey('settings.sec.notifications')));
    await tester.pump();
    expect(find.text(t('settings.music')), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('settings.sec.display')));
    await tester.pump();
    expect(find.text(t('settings.music')), findsNothing);
    for (final k in [
      'large_text',
      'reduce_flashing',
      'damage_numbers',
      'cutins',
      'left_handed',
      'battery',
      'tips',
    ]) {
      expect(find.text(t('settings.$k')), findsOneWidget, reason: k);
      expect(find.text(t('settings.$k.sub')), findsOneWidget, reason: k);
    }
  });

  testWidgets('Display toggles and segments are stored', (tester) async {
    await pump(
      tester,
      const SettingsScreen(initialSection: SettingsSection.display),
    );
    expect(DisplaySettings.instance.value.damageNumbers, DamageNumbers.on);
    await tester.tap(find.byKey(const ValueKey('settings.damage.crits')));
    await tester.tap(find.byKey(const ValueKey('settings.cutins.first_wave')));
    await tester.tap(find.byKey(const ValueKey('settings.large_text')));
    await tester.tap(find.byKey(const ValueKey('settings.tips')));
    await tester.tap(find.byKey(const ValueKey('settings.battery')));
    await tester.pump();

    final d = DisplaySettings.instance.value;
    expect(d.damageNumbers, DamageNumbers.critsOnly);
    expect(d.cutins, Cutins.firstPerWave);
    expect(d.largeText, isTrue);
    expect(d.showTips, isFalse); // default on
    expect(d.batterySaver, isTrue);
    expect(d.leftHanded, isFalse);
    expect(d.reduceFlashing, isFalse);

    final p = await SharedPreferences.getInstance();
    expect(p.getString(DisplaySettings.kDamageNumbers), 'critsOnly');
    expect(p.getString(DisplaySettings.kCutins), 'firstPerWave');
    expect(p.getBool(DisplaySettings.kLargeText), isTrue);
    expect(p.getBool(DisplaySettings.kShowTips), isFalse);

    // A fresh start reads them back.
    DisplaySettings.reset();
    final back = await DisplaySettings.load();
    expect(back.damageNumbers, DamageNumbers.critsOnly);
    expect(back.cutins, Cutins.firstPerWave);
    expect(back.largeText, isTrue);
    expect(back.showTips, isFalse);
  });

  test('unknown stored values fall back to the defaults', () async {
    SharedPreferences.setMockInitialValues({
      DisplaySettings.kDamageNumbers: 'loud',
      DisplaySettings.kCutins: 'off',
    });
    final d = await DisplaySettings.load();
    expect(d.damageNumbers, DamageNumbers.on);
    expect(d.cutins, Cutins.off);
  });

  testWidgets('toggle knob sits 2 in when off and 21 in when on', (
    tester,
  ) async {
    for (final on in [false, true]) {
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: Center(child: SettingsToggleFace(on: on)),
        ),
      );
      final track = tester.getRect(find.byType(SettingsToggleFace));
      expect(track.size, const Size(40, 20));
      final knob = tester.getRect(
        find
            .descendant(
              of: find.byType(Positioned),
              matching: find.byType(Container),
            )
            .last,
      );
      expect(knob.size, const Size(15, 14));
      // 2 border + the knob's offset.
      expect(knob.left - track.left, 2 + (on ? 21 : 2));
      expect(knob.top - track.top, 4);
    }
  });

  testWidgets('segments are 102 × 26, 2 apart, ending at the row inset', (
    tester,
  ) async {
    await pump(
      tester,
      const SettingsScreen(initialSection: SettingsSection.display),
    );
    final a = tester.getRect(find.byKey(const ValueKey('settings.damage.on')));
    final b = tester.getRect(
      find.byKey(const ValueKey('settings.damage.crits')),
    );
    final c = tester.getRect(find.byKey(const ValueKey('settings.damage.off')));
    // The stage is ×2 on the 1920 × 1080 surface.
    expect(a.size, const Size(204, 52));
    expect(b.left - a.right, 4);
    expect(c.right, 912 * 2);
  });
}

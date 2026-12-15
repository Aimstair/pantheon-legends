import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';
import 'audio/audio_service.dart';
import 'core/boot.dart';
import 'core/haptics.dart';
import 'save/player_save.dart';
import 'state/game.dart';
import 'ui/boot_screen.dart';
import 'ui/kit.dart' show kitTextScope;
import 'ui/settings_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  unawaited(AudioService.instance.attach());
  unawaited(Haptics.instance.load());
  unawaited(DisplaySettings.load());
  // Landscape only (C8 §1).
  await SystemChrome.setPreferredOrientations(const [
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  // Boot screen (mockup 27) while content and the save load (ftue T0).
  // Strings first (one small asset), so the boot tip shows (ui-spec §6.1).
  final strings = await Strings.load();
  final phase = ValueNotifier<BootPhase>((label: null, limit: 0.08));
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      builder: (context, child) => kitTextScope(child!),
      home: BootScreen(phase: phase, strings: strings),
    ),
  );
  // Hook slice: no update check or sign-in yet (M6), so Loading… runs to
  // the end of the bar (ui-spec §6.1 phases).
  phase.value = (label: strings('boot.loading'), limit: 0.86);
  final content = await loadContent();
  final game = await GameModel.open(
    content,
    _perfRun ? MemorySaveStore() : LocalSaveStore(),
  );
  if (_perfRun) _setUpPerfRun(game);
  phase.value = (label: strings('boot.ready'), limit: 1.0);
  await Future<void>.delayed(const Duration(milliseconds: 400));
  runApp(
    ProviderScope(
      overrides: [
        gameProvider.overrideWithValue(game),
        stringsProvider.overrideWithValue(strings),
      ],
      child: const PantheonLegendsApp(),
    ),
  );
}

/// Performance-check build (`--dart-define=PL_FPS_LOG=true`, M4): starts on
/// a fresh in-memory save with the tutorial done and a summoned squad, and
/// the battle view taps every ultimate the moment it fills. Never set in
/// shipped builds, so the compiler drops this code.
const _perfRun = bool.fromEnvironment('PL_FPS_LOG');

void _setUpPerfRun(GameModel g) {
  g.s
    ..tutorial = TutorialStep.done
    ..offerings = g.summonPrice * 10;
  g.summon(10);
  g.equipBestSquad();
  g.setAutoNext(true);
}

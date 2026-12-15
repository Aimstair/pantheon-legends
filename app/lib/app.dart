import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/boot.dart';
import 'core/l10n/gen/app_localizations.dart';
import 'state/game.dart';
import 'ui/kit.dart' show kitTextScope;
import 'ui/title_screen.dart';

/// Set by main() with overrides once content and the save are loaded.
final gameProvider = Provider<GameModel>((ref) => throw UnimplementedError());

/// Shown on the title screen (ui-spec §6.1); matches pubspec ersion.
const appVersion = String.fromEnvironment('PL_VERSION', defaultValue: '0.1.0');

final stringsProvider = Provider<Strings>((ref) => throw UnimplementedError());

/// The app shell. The app's name is set by the platform (AndroidManifest
/// label, web/index.html), per C8 §1.
class PantheonLegendsApp extends StatelessWidget {
  const PantheonLegendsApp({super.key, this.home});

  /// Overrides the first screen (tests).
  final Widget? home;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        fontFamily: 'PixelifySans',
      ),
      // Text with no Material above it (overlay entries: toasts, reward
      // flights) starts from the kit style, never the underlined fallback.
      builder: (context, child) => kitTextScope(child!),
      home: home ?? const TitleScreen(version: appVersion),
    );
  }
}

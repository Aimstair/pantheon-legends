import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/app.dart';
import 'package:pantheon_legends/core/l10n/gen/app_localizations.dart';

void main() {
  testWidgets('app starts with English strings from the generated ARB', (
    tester,
  ) async {
    late AppLocalizations l10n;
    await tester.pumpWidget(
      PantheonLegendsApp(
        home: Builder(
          builder: (context) {
            l10n = AppLocalizations.of(context);
            return const SizedBox.shrink();
          },
        ),
      ),
    );
    // strings.md §4.1 Home HUD and §3 placeholders reach the app unchanged.
    expect(l10n.homeNavBag, 'Bag');
    expect(l10n.commonLv('12'), 'Lv 12');
    expect(l10n.releaseBody(1, '40'), 'Release 1 unit for 40 Divine Essence?');
    expect(
      l10n.releaseBody(3, '120'),
      'Release 3 units for 120 Divine Essence?',
    );
  });
}

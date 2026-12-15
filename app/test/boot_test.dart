import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/ui/boot_screen.dart';

/// Boot phases and between-area loading (ui-spec §6.1, mockups 27 and 28).
void main() {
  double fill(WidgetTester tester) => tester
      .widget<FractionallySizedBox>(find.byType(FractionallySizedBox))
      .widthFactor!;

  testWidgets('the bar eases toward the phase limit and never goes back', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(1920, 1080));
    final phase = ValueNotifier<BootPhase>((label: null, limit: 0.08));
    await tester.pumpWidget(MaterialApp(home: BootScreen(phase: phase)));
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    final a = fill(tester);
    expect(a, lessThanOrEqualTo(0.08));
    expect(a, greaterThan(0.05));

    phase.value = (label: 'Loading…', limit: 0.86);
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(milliseconds: 100));
    final b = fill(tester);
    expect(b, greaterThan(a));
    expect(find.text('Loading…'), findsOneWidget);

    // A lower limit later never pulls the bar back.
    phase.value = (label: 'Ready', limit: 0.5);
    await tester.pump(const Duration(milliseconds: 500));
    expect(fill(tester), greaterThanOrEqualTo(b));
  });

  testWidgets('area loading shows Loading… beside the monogram', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(1920, 1080));
    await tester.pumpWidget(
      const MaterialApp(home: AreaLoading(label: 'Loading…')),
    );
    expect(find.text('Loading…'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

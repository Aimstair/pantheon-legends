import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/ui/pixel_image.dart';
import 'package:pantheon_legends/ui/transitions.dart';

void main() {
  testWidgets('every kit modal open draws its art as settled (no late snap)', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => showKitDialog<void>(
              context: context,
              builder: (_) => const SizedBox(key: Key('card'), width: 10),
            ),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pump(const Duration(milliseconds: 16));
    expect(
      find.ancestor(
        of: find.byKey(const Key('card')),
        matching: find.byType(PixelSettledScale),
      ),
      findsOneWidget,
    );
  });
}

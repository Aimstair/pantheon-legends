import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/ui/kit.dart';

void main() {
  group('UiGrid.fitTall (Q59 revised: full mockup layout, width grows)', () {
    test('20:9 phone 2400 × 1080 at dpr 2.625: 540 tall, 1200 wide, ×2', () {
      final g = UiGrid.fitTall(const Size(2400 / 2.625, 1080 / 2.625), 2.625);
      expect(g.height, closeTo(540, 1e-6));
      expect(g.width, closeTo(1200, 1e-6));
      expect(g.physicalScale, closeTo(2, 1e-6));
      expect(g.sideInset, closeTo(120, 1e-6));
      expect(g.smallTextStep, isTrue);
    });

    test('16:9 phone: exactly the mockup grid, no text step', () {
      final g = UiGrid.fitTall(const Size(960, 540), 2);
      expect(g.width, closeTo(960, 1e-6));
      expect(g.height, closeTo(540, 1e-6));
      expect(g.sideInset, 0);
      expect(g.smallTextStep, isFalse);
      expect(g.textSize(11), 11);
    });

    test('4:3 tablet keeps 960 wide and grows taller', () {
      final g = UiGrid.fitTall(const Size(1024, 768), 2);
      expect(g.width, closeTo(960, 1e-6));
      expect(g.height, closeTo(720, 1e-6));
      expect(g.smallTextStep, isFalse);
    });

    test('small-text step follows ui-spec §9 for micro and labels only', () {
      const g = UiGrid(width: 1200, height: 540, scale: 1, smallTextStep: true);
      expect(g.textSize(8), 8); // badge counts stay
      expect(g.textSize(11), 13);
      expect(g.textSize(12), 16);
      expect(g.textSize(13), 16);
      expect(g.textSize(16), 16);
      expect(g.textSize(24), 24);
    });
  });

  testWidgets('UiStage.tall gives PixText the stepped size on 20:9', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(2400, 1080);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.reset);
    late UiGrid seen;
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: UiStage.tall(
          gridBuilder: (context, g) {
            seen = g;
            return const Stack(children: [PixText('Squad', size: 11)]);
          },
        ),
      ),
    );
    expect(seen.width, closeTo(1200, 1e-6));
    final text = tester.widget<Text>(find.byType(Text));
    expect(text.style!.fontSize, 13);
  });
}

// Golden check for Pythia's hint bubble against the approved mockup 02
// (C7 §7; M5 check). Method and tolerances: golden_kit.dart.
//
// The bubble renders alone over black at the place Home gives it during
// the ultimate prompt (314, 300; mockup 02), so only the bubble and the
// name plaque are compared. Left out: the portrait (the mockup uses the
// med_helper placeholder, the build Pythia's portrait) and the line (the
// mockup shows the cold open's T2a line, Home shows ftue.battle.tap_ult).
@Tags(['golden'])
library;

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/core/boot.dart';
import 'package:pantheon_legends/ui/kit.dart';

import 'golden_kit.dart';

void main() {
  late Strings t;

  setUpAll(() async {
    t = await Strings.load();
    await loadGoldenFonts();
  });

  testWidgets('Hint bubble matches mockup 02', (tester) async {
    await checkGolden(
      tester,
      bareApp(
        UiStage(
          builder: (context, w) => Stack(
            children: [
              Positioned(
                left: 314,
                top: 300,
                child: HintBubble(
                  text: t('ftue.battle.tap_ult'),
                  name: t('ftue.pythia.name'),
                ),
              ),
            ],
          ),
        ),
      ),
      '02-tutorial-hint.png',
      'hint_02',
      const [
        Region('bubble top edge', 800, 600, 300, 12),
        Region('bubble bottom edge', 800, 728, 300, 12),
        Region('bubble right end', 1260, 616, 28, 108),
        Region('plaque left cap', 456, 728, 24, 44),
        Region('plaque right cap', 608, 728, 24, 44),
        Region('plaque name', 492, 730, 104, 40),
      ],
    );
  });
}

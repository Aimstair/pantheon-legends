// The Living Frieze's whole-scale rule (handoff-check Q58, Q59; mockup 09):
// on a grid whose unit is a fractional number of physical pixels the frieze
// art draws at the nearest whole scale and the banner scales with it. Home
// now lays it out on the tall stage (×2 on phones, k = 1), which
// goldens/home_tall_golden_test.dart checks against mockup 09.
import 'dart:typed_data';
import 'dart:ui' show Size;

import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/battle/battle_game.dart';
import 'package:pantheon_legends/ui/ult_overlay.dart';

void main() {
  test('the world draws ×3 on a 1080-px-tall phone at any density', () {
    // 1080 / 2.625 × 2.625 is 1079.9999 in floating point; the scale must
    // still be 3 (it was 2 on the Galaxy A73 before the fix), in single
    // precision as Flame stores the game size too.
    for (final dpr in [2.0, 2.5, 2.625, 2.75, 3.0, 3.5]) {
      final h = 1080 / dpr;
      final h32 = (Float32List(1)..[0] = h)[0];
      expect(BattleGame.physicalScale(h, dpr), 3, reason: 'dpr $dpr');
      expect(BattleGame.physicalScale(h32, dpr), 3, reason: 'dpr $dpr f32');
    }
    expect(BattleGame.physicalScale(720 / 2, 2), 2);
    expect(
      BattleGame.viewWidth(const Size(2400 / 2.625, 1080 / 2.625), 2.625),
      closeTo(800, 1e-6),
    );
  });

  test('frieze scale: 1 at ×2 and ×3, 1.2 at ×2.5, 0.82 at ×2.4375', () {
    expect(UltOverlay.friezeScale(2), 1);
    expect(UltOverlay.friezeScale(3), 1);
    expect(UltOverlay.friezeScale(2.5), closeTo(1.2, 1e-9));
    expect(UltOverlay.friezeScale(2.4375), closeTo(2 / 2.4375, 1e-9));
    // The boss banner keeps its place under the frieze (182 on 16:9).
    expect(BattleGame.bannerTopFor(2), BattleGame.bannerTopUi);
    expect(BattleGame.bannerTopFor(2.5), BattleGame.bannerTopUi + 20);
  });
}

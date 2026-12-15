// Owner 2026-12-15: effects sit on their fighter's depth layer, one above
// it, so fighters standing in front (lower on screen) still cover them.
import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/battle/battle_game.dart';
import 'package:pantheon_legends/battle/vfx.dart';

void main() {
  test('a buff on a back fighter draws over it but under fighters in front',
      () {
    final log = <String>[];
    final buff = VfxInstance(packId: 'ult_sphinx_riddle', x: 100, y: 246);
    final order = BattleGame.depthOrder(
      actors: [
        (290.0, () => log.add('front hero')),
        (246.0, () => log.add('sphinx')),
        (290.0, () => log.add('front hero 2')),
      ],
      effects: [(buff.y, buff)],
      drawEffect: (v, over) => log.add(over ? 'buff front' : 'buff behind'),
    );
    for (final (_, f) in order) {
      f();
    }
    expect(log, [
      'buff behind',
      'sphinx',
      'buff front',
      'front hero',
      'front hero 2',
    ]);
  });

  test('an effect on the front line draws over everyone behind it', () {
    final log = <String>[];
    final hit = VfxInstance(packId: 'proj_arrow', x: 440, y: 290);
    for (final (_, f) in BattleGame.depthOrder(
      actors: [
        (246.0, () => log.add('back')),
        (290.0, () => log.add('front')),
      ],
      effects: [(hit.y, hit)],
      drawEffect: (v, over) => log.add(over ? 'hit' : 'hit behind'),
    )) {
      f();
    }
    expect(log, ['back', 'hit behind', 'front', 'hit']);
  });
}

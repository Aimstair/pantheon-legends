// C3 §6.2 `execute`: Anubis's Judgment executes a non-boss below 20% HP
// (combat §9.3). Story and Raid bosses can't be executed (combat §6, §11.5).
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  /// Sets the target's HP so that after Judgment's hit it is left at
  /// [leftFrac] of max HP (plus [plus]), then casts.
  (BattleSim, List<SimEvent>) judge(
    WaveSlot slot, {
    required double leftFrac,
    int plus = 0,
    int chapter = 1,
  }) {
    final hit = ultEffect(c, 'anubis', EffectType.damage);
    final s = sim(
      c,
      {Slot.fl: unit('anubis', atk: 100, energyGain: noUlt)},
      stage([slot], d: 60, chapter: chapter, startEnergy: {'anubis': 100}),
      auto: false,
    );
    final t = s.enemies.single;
    final d = dmg(c, actor(s, 'p0'), t, hit.pct!);
    t.hp = d + (t.baseMaxHp * leftFrac).floor() + plus;
    s.tapUltimate(Slot.fl);
    return (s, step(s));
  }

  test('a non-boss left below 20% HP is executed', () {
    final (s, ev) = judge(enemy('cyclops'), leftFrac: 0.10);
    expect(s.enemies.single.alive, isFalse);
    expect(ev.whereType<Death>().map((d) => d.unit), contains('e0'));
  });

  test('at or above 20% HP it survives', () {
    final pct = ultEffect(c, 'anubis', EffectType.execute).pct! / 100;
    final (s, _) = judge(enemy('cyclops'), leftFrac: pct, plus: 1);
    expect(s.enemies.single.alive, isTrue);
  });

  test('a boss below 20% HP is not executed', () {
    final (s, _) = judge(boss('medusa'), leftFrac: 0.10);
    expect(s.enemies.single.alive, isTrue);
  });
}

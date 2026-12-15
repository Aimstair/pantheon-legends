// C7 §3 boss mechanics: Medusa (combat §11.5). Stone Gaze every 12 s
// (2 s warning glow): petrifies the front row for 3 s.
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '../support.dart';
import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  BattleSim make() =>
      sim(c, dummySquad('hoplite'), oneWave([boss('medusa')], d: 0));

  test('data matches combat §11.5', () {
    final m = mechanic(c, 'medusa', 'stone_gaze');
    expect(m.everyS, 12);
    expect(m.warnS, 2);
    final e = m.effects.single;
    expect(e.type, EffectType.petrify);
    expect(e.target, 'ally.front_row');
    expect(e.s, 3);
  });

  test('the boss stands centred on the enemy formation (owner Q69)', () {
    final s = make();
    final m = bossOf(s);
    expect(m.x, BattleSim.bossPos.$1);
    expect(m.y, BattleSim.bossPos.$2);
    // Midway between front and back pos 2, on the C2 §4.1 boss floor line.
    final f = BattleSim.enemyPos('front', 2), k = BattleSim.enemyPos('back', 2);
    expect(m.x, (f.$1 + k.$1) / 2);
    expect(m.y, 290);
  });

  test('Stone Gaze fires every 12 s with a 2 s warning', () {
    final s = make();
    final ev = runTo(s, ticks(40));
    expectTimed(ev, 'stone_gaze', everyS: 12, warnS: 2, minFires: 3);
  });

  test('petrifies the front row for 3 s and never the back row', () {
    final s = make();
    final ev = runTo(s, ticks(13));
    final fire = fires(ev, 'stone_gaze').first;
    final pet = ev
        .whereType<StatusApplied>()
        .where((e) => e.status == 'petrify' && e.tick == fire.tick)
        .toList();
    expect(pet.map((e) => e.target).toSet(), {'p0', 'p1'});
    expect(pet.every((e) => e.ticks == ticks(3)), isTrue);
    // Petrified units don't attack while it lasts.
    final acted = ev.whereType<Attack>().where(
      (a) =>
          (a.actor == 'p0' || a.actor == 'p1') &&
          a.tick > fire.tick &&
          a.tick < fire.tick + ticks(3),
    );
    expect(acted, isEmpty);
  });
}

// C7 §3 boss mechanics: Sobek (combat §11.5) and the `death_roll` scripted
// handler (C3 §6.2). Death Roll every 14 s: grabs a random unit, stuns it 3 s
// and deals 40% ATK per second. Dealing 8% of Sobek's max HP during the roll
// frees the unit.
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '../support.dart';
import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  // Ishtar is divine: neutral against Sobek's tide, so element never matters.
  BattleSim weakSquad() =>
      sim(c, dummySquad('ishtar'), oneWave([boss('sobek')], chapter: 3));

  test('data matches combat §11.5', () {
    final m = mechanic(c, 'sobek', 'death_roll');
    expect(m.everyS, 14);
    expect(m.warnS, 2);
    final e = m.effects.single;
    expect(e.type, EffectType.scripted);
    expect(e.handler, 'death_roll');
    expect(e.params!['target'], 'ally.random');
    expect(e.params!['stun_s'], 3);
    expect(e.params!['dps_pct_atk'], 40);
    expect(e.params!['break_pct_boss_max_hp'], 8);
  });

  test('Death Roll fires every 14 s with a 2 s warning', () {
    expectTimed(
      runTo(weakSquad(), ticks(43)),
      'death_roll',
      everyS: 14,
      warnS: 2,
      minFires: 3,
    );
  });

  test('grabs one random squad unit and holds it for 3 s', () {
    final s = weakSquad();
    final ev = runTo(s, ticks(18));
    final fire = fires(ev, 'death_roll').first;
    final grab = ev
        .whereType<StatusApplied>()
        .where((e) => e.status == 'death_roll')
        .toList();
    expect(grab, hasLength(1));
    expect(grab.single.tick, fire.tick);
    expect(grab.single.ticks, ticks(3));
    expect({'p0', 'p1', 'p2', 'p3'}, contains(grab.single.target));
    // The grabbed unit can't act during the roll.
    final acted = ev.whereType<Attack>().where(
      (a) =>
          a.actor == grab.single.target &&
          a.tick > fire.tick &&
          a.tick < fire.tick + ticks(3),
    );
    expect(acted, isEmpty);
  });

  test('different seeds grab different units', () {
    final targets = <String>{};
    for (var seed = 1; seed <= 12; seed++) {
      final s = sim(
        c,
        dummySquad('ishtar'),
        oneWave([boss('sobek')], chapter: 3),
        seed: seed,
      );
      final ev = runTo(s, ticks(15));
      targets.add(
        ev
            .whereType<StatusApplied>()
            .firstWhere((e) => e.status == 'death_roll')
            .target,
      );
    }
    expect(targets.length, greaterThan(1));
  });

  test('deals 40% of Sobek\'s ATK each second of the 3 s roll', () {
    final s = weakSquad();
    final ev = runTo(s, ticks(18));
    final fire = fires(ev, 'death_roll').first;
    final victim = ev
        .whereType<StatusApplied>()
        .firstWhere((e) => e.status == 'death_roll')
        .target;
    final dots = ev
        .whereType<Hit>()
        .where(
          (h) =>
              h.dot &&
              h.source == bossOf(s).id &&
              h.target == victim &&
              h.tick > fire.tick &&
              h.tick <= fire.tick + ticks(3),
        )
        .toList();
    // DEF 0 and a neutral element: 40% ATK, floored.
    expect(
      dots.map((h) => h.amount),
      everyElement((bossAtk(c, 0, boss: 'sobek') * 0.4).floor()),
    );
    expect(dots, hasLength(3));
  });

  test('dealing 8% of Sobek\'s max HP during the roll frees the unit', () {
    // Four Perseus dummies hit hard enough to break a roll but not to kill
    // Sobek before the first one.
    final s = sim(c, {
      for (final sl in [Slot.fl, Slot.fr, Slot.bl, Slot.br])
        sl: dummy('perseus', atk: 180),
    }, oneWave([boss('sobek')], chapter: 3));
    final sob = bossOf(s);
    final ev = runTo(s, ticks(18));
    final fi = ev.indexWhere(
      (e) => e is MechanicFire && e.mechanicId == 'death_roll',
    );
    expect(fi, isNonNegative);
    final fireTick = ev[fi].tick;
    final threshold = sob.baseMaxHp * 8 / 100;
    var dealt = 0;
    var lastBefore = 0;
    StatusExpired? freed;
    for (final e in ev.skip(fi + 1)) {
      if (e is Hit && e.target == sob.id) {
        lastBefore = dealt;
        dealt += e.amount + e.shieldAbsorbed;
      }
      if (e is StatusExpired && e.status == 'death_roll') {
        freed = e;
        break;
      }
    }
    expect(freed, isNotNull);
    expect(freed!.tick, lessThan(fireTick + ticks(3)));
    // Freed on the hit that crossed 8%, not before.
    expect(lastBefore, lessThan(threshold));
    expect(dealt, greaterThanOrEqualTo(threshold));
    final victim = s.squadUnits.firstWhere((u) => u.id == freed!.target);
    expect(victim.controlled, isFalse);
    expect(sob.alive, isTrue);
  });

  test('without the break the roll lasts its full 3 s', () {
    final s = weakSquad();
    final ev = runTo(s, ticks(18));
    final applied = ev.whereType<StatusApplied>().firstWhere(
      (e) => e.status == 'death_roll',
    );
    final end = ev.whereType<StatusExpired>().firstWhere(
      (e) => e.status == 'death_roll',
    );
    // In force for all 60 ticks; removed in phase 3 of the tick after.
    expect(end.tick - applied.tick, ticks(3) + 1);
  });
}

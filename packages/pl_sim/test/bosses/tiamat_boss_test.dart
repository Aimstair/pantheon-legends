// C7 §3 boss mechanics: Tiamat (combat §11.5). Spawns 2 Chaos Monsters
// (Grunts) every 20 s. At 50% HP: Primordial Flood, 150% ATK to all allies,
// then every 25 s.
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '../support.dart';
import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  BattleSim make() =>
      sim(c, dummySquad('hoplite'), oneWave([boss('tiamat_boss')], chapter: 4));

  test('data matches combat §11.5', () {
    final sp = mechanic(c, 'tiamat_boss', 'chaos_rises');
    expect(sp.everyS, 20);
    expect(sp.warnS, 2);
    expect(sp.effects.single.type, EffectType.spawn);
    expect(sp.effects.single.n, 2);
    expect(c.enemyById[sp.effects.single.enemy]!.archetype, 'grunt');
    final fl = mechanic(c, 'tiamat_boss', 'flood');
    expect(fl.atHpBelow, 0.5);
    expect(fl.thenEveryS, 25);
    expect(fl.effects.single.type, EffectType.damage);
    expect(fl.effects.single.target, 'ally.all');
    expect(fl.effects.single.pct, 150);
  });

  test('spawns 2 Chaos Monsters (Grunts) every 20 s with a warning', () {
    final s = make();
    final ev = runTo(s, ticks(41));
    expectTimed(ev, 'chaos_rises', everyS: 20, warnS: 2, minFires: 2);
    for (final f in fires(ev, 'chaos_rises')) {
      final sp = ev.whereType<Spawn>().where((x) => x.tick == f.tick).toList();
      expect(sp, hasLength(2));
      expect(sp.every((x) => x.id == 'chaos_monster'), isTrue);
      for (final x in sp) {
        final a = s.enemies.firstWhere((e) => e.id == x.unit);
        expect(a.archetype, c.enemies.archetypes['grunt']);
        expect(a.elite, isFalse);
      }
    }
  });

  test('no Primordial Flood above 50% HP', () {
    final ev = runTo(make(), ticks(60));
    expect(fires(ev, 'flood'), isEmpty);
  });

  test('at 50% HP: Primordial Flood hits all allies for 150% ATK', () {
    final s = make();
    final t = bossOf(s);
    primeHp(s, t, 0.5);
    final ev = runTo(s, ticks(5));
    final f = fires(ev, 'flood');
    expect(f, hasLength(1));
    final crossing = ev.whereType<Hit>().firstWhere((h) => h.target == t.id);
    expect(f.single.tick, crossing.tick);
    final hits = ev
        .whereType<Hit>()
        .where((h) => h.source == t.id && h.tick == f.single.tick && !h.dot)
        .toList();
    expect(hits.map((h) => h.target).toSet(), {'p0', 'p1', 'p2', 'p3'});
    // DEF 0 and abyss vs flame is neutral: 150% ATK, floored.
    final want = (bossAtk(c, 0, boss: 'tiamat_boss', chapter: 4) * 150 / 100)
        .floor();
    expect(hits.map((h) => h.amount), everyElement(want));
  });

  test('then Primordial Flood every 25 s, each with a 2 s warning', () {
    final s = make();
    final t = bossOf(s);
    primeHp(s, t, 0.5);
    final ev = runTo(s, ticks(60));
    final f = fires(ev, 'flood');
    expect(f.length, greaterThanOrEqualTo(3));
    for (var i = 1; i < f.length; i++) {
      expect(f[i].tick - f[i - 1].tick, ticks(25));
      final w = warns(ev, 'flood').where((x) => x.tick == f[i].tick - ticks(2));
      expect(w, hasLength(1));
      expect(w.single.inTicks, ticks(2));
    }
  });
}

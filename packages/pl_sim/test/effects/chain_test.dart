// C3 §6.2 `chain`: hits the first target, then jumps to the nearest enemy not
// yet hit (combat §4.3; distance and ties in C2 §4.2). Zeus: Aegis Storm
// (4 enemies, first stunned via `chain_first`) and Thunderer (20% chance a
// basic chains to 1 more enemy for 50%, `chain_next`).
import 'dart:math' as math;

import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

double _dist(Actor a, Actor b) {
  final pa = BattleSim.enemyPos(a.row, a.pos);
  final pb = BattleSim.enemyPos(b.row, b.pos);
  final dx = pa.$1 - pb.$1;
  final dy = pa.$2 - pb.$2;
  return math.sqrt(dx * dx + dy * dy);
}

/// Nearest of [pool] to [from]; ties go to the lower slot (C2 §4.2).
Actor _nearest(Actor from, Iterable<Actor> pool) {
  final xs = pool.toList()
    ..sort((a, b) {
      final d = _dist(from, a).compareTo(_dist(from, b));
      return d != 0 ? d : a.order.compareTo(b.order);
    });
  return xs.first;
}

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  test('Aegis Storm: front enemy first, then nearest not yet hit, n times', () {
    final e = ultEffect(c, 'zeus', EffectType.chain);
    final s = sim(
      c,
      {Slot.fl: unit('zeus', energyGain: noUlt)},
      stage(
        [
          for (var p = 1; p <= 3; p++) enemy('minotaur', pos: p),
          enemy('minotaur', row: 'back', pos: 1),
          enemy('minotaur', row: 'back', pos: 2),
        ],
        d: 150,
        startEnergy: {'zeus': 100},
      ),
    );
    final ev = step(s);
    final chain = hits(ev, src: 'p0').toList();
    expect(chain.length, e.n);

    // Expected order from the C2 §4.1 coordinates.
    final living = s.enemies.toList();
    final order = <Actor>[actor(s, 'e0')];
    while (order.length < e.n!) {
      order.add(_nearest(order.last, living.where((x) => !order.contains(x))));
    }
    expect(chain.map((h) => h.target).toList(), [for (final a in order) a.id]);
    for (final h in chain) {
      expect(h.amount, dmg(c, actor(s, 'p0'), actor(s, h.target), e.pct!));
    }
  });

  test('`chain_first`: only the first chained enemy is stunned', () {
    final stun = ultEffect(c, 'zeus', EffectType.stun);
    final s = sim(
      c,
      {Slot.fl: unit('zeus', energyGain: noUlt)},
      stage(
        [for (var p = 1; p <= 3; p++) enemy('minotaur', pos: p)],
        d: 150,
        startEnergy: {'zeus': 100},
      ),
    );
    final st = applied(step(s), 'stun').toList();
    expect(st.length, 1);
    expect(st.single.target, 'e0');
    expect(st.single.ticks, ticks(stun.s!));
  });

  test('Thunderer: some basics chain to the nearest other enemy for 50%', () {
    final e = passiveEffect(c, 'zeus', EffectType.chain);
    final s = sim(c, {
      Slot.fl: unit('zeus', atk: 100, hp: 100000000, energyGain: noUlt),
    }, stage([for (var p = 1; p <= 3; p++) enemy('minotaur', pos: p)], d: 150));
    final ev = runUntil(s, (x) => false, maxTicks: ticks(120));
    var basics = 0;
    var procs = 0;
    String? basicTarget;
    var basicTick = -1;
    for (final x in ev) {
      if (x is Attack && x.actor == 'p0' && x.kind == AttackKind.basic) {
        basics++;
        basicTarget = x.targets.single;
        basicTick = x.tick;
      } else if (x is Hit &&
          x.source == 'p0' &&
          !x.dot &&
          x.tick == basicTick &&
          basicTarget != null) {
        // A hit after the basic's Attack in the same tick is the proc.
        procs++;
        final from = actor(s, basicTarget);
        final near = _nearest(from, s.enemies.where((a) => a != from));
        expect(x.target, near.id);
        expect(x.amount, dmg(c, actor(s, 'p0'), actor(s, x.target), e.pct!));
        basicTarget = null;
      }
    }
    expect(basics, greaterThan(40));
    expect(procs, greaterThan(0));
    expect(procs, lessThan(basics ~/ 2)); // 20% chance
  });
}

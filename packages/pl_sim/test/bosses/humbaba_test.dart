// C7 §3 boss mechanics: Humbaba (combat §11.5) and the `radiance_layers`
// scripted handler (C3 §6.2). Seven Radiances: starts with 7 shield layers,
// each 4% of max HP. Each layer left reduces damage taken by 8%. Layers
// regrow one every 15 s.
import 'dart:math' as math;

import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '../support.dart';
import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  test('data matches combat §11.5', () {
    final m = mechanic(c, 'humbaba', 'seven_radiances');
    expect(m.start, isTrue);
    final e = m.effects.single;
    expect(e.type, EffectType.scripted);
    expect(e.handler, 'radiance_layers');
    expect(e.params!['layers'], 7);
    expect(e.params!['layer_pct_max_hp'], 4);
    expect(e.params!['reduction_per_layer'], 8);
    expect(e.params!['regrow_every_s'], 15);
  });

  test('starts the fight with 7 layers of 4% max HP each', () {
    final s = sim(
      c,
      dummySquad('hoplite'),
      oneWave([boss('humbaba')], chapter: 4),
    );
    // Wave start only, before any tick (and any chip damage).
    final ev = s.advance(Duration.zero);
    final h = bossOf(s);
    expect(fires(ev, 'seven_radiances').single.tick, 0);
    expect(h.layers, 7);
    expect(h.layerHp, (h.baseMaxHp * 4 / 100).floor());
  });

  test('layers absorb damage first; each layer left cuts damage 8%', () {
    // Perseus (divine) is neutral against Humbaba (flame); no crit.
    const atk = 1000;
    final s = sim(c, {
      Slot.fl: snap('perseus', atk: atk, hp: bigHp, energyGain: 0),
    }, oneWave([boss('humbaba')], chapter: 4));
    final h = bossOf(s);
    final layerSize = (h.baseMaxHp * 4 / 100).floor();
    final def = bossDef(c, 0, chapter: 4);
    final mit = math.max(0.2, 1 / (1 + def / (2.5 * atk)));
    final ev = runTo(s, ticks(8));
    final hits = ev
        .whereType<Hit>()
        .where((x) => x.target == h.id && !x.dot)
        .toList();
    expect(hits.length, greaterThan(3));

    // Replay the doc rule hit by hit.
    var layers = 7;
    var layerHp = layerSize;
    var hp = h.baseMaxHp;
    for (final x in hits) {
      final taken = 1 - math.min(0.75, layers * 8 / 100);
      final dmg = (atk * 115 / 100 * mit * taken).floor();
      var rest = dmg;
      var absorbed = 0;
      while (rest > 0 && layers > 0) {
        final t = math.min(rest, layerHp);
        layerHp -= t;
        rest -= t;
        absorbed += t;
        if (layerHp == 0) {
          layers--;
          layerHp = layers > 0 ? layerSize : 0;
        }
      }
      expect(x.shieldAbsorbed, absorbed, reason: 'tick ${x.tick}');
      expect(x.amount, rest, reason: 'tick ${x.tick}');
      hp -= rest;
    }
    expect(h.layers, layers);
    expect(h.hp, hp);
    expect(layers, lessThan(7));
  });

  test('a broken layer regrows 15 s later, one at a time, up to 7', () {
    final s = sim(
      c,
      dummySquad('hoplite'),
      oneWave([boss('humbaba')], chapter: 4),
    );
    final h = bossOf(s);
    // Three layers already broken.
    h.layers = 4;
    final ev = runTo(s, ticks(60));
    final regrow = fires(ev, 'radiance_regrow');
    expect(regrow, hasLength(3));
    expect(regrow.first.tick, inInclusiveRange(ticks(15) - 1, ticks(15)));
    for (var i = 1; i < regrow.length; i++) {
      expect(regrow[i].tick - regrow[i - 1].tick, ticks(15));
    }
    expect(h.layers, 7);
  });

  test('layers keep regrowing after all 7 break', () {
    final s = sim(
      c,
      dummySquad('hoplite'),
      oneWave([boss('humbaba')], chapter: 4),
    );
    final h = bossOf(s);
    h
      ..layers = 0
      ..layerHp = 0;
    runTo(s, ticks(15) + 1);
    expect(h.layers, 1);
    // A full 4% layer, less at most a chip or two from the ATK 1 dummies.
    final size = (h.baseMaxHp * 4 / 100).floor();
    expect(h.layerHp, inInclusiveRange(size - 4, size));
  });
}

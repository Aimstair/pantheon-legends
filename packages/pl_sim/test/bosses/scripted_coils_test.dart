// C7 §3: the `same_target_stack` scripted handler (C3 §6.2), Apep's Coils
// (combat §9.3): repeated hits on the same target deal +6% each (max 5
// stacks; resets on a new target).
import 'dart:math' as math;

import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '../support.dart';
import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  test('data matches combat §9.3', () {
    final e = c.unitById['apep']!.skills.passives
        .expand((p) => p.effects)
        .firstWhere((e) => e.type == EffectType.scripted);
    expect(e.handler, 'same_target_stack');
    expect(e.params!['pct_per_stack'], 6);
    expect(e.params!['max_stacks'], 5);
    final basic = c.unitById['apep']!.skills.basic.effects.first;
    expect(basic.pct, 130);
  });

  test('+6% per repeated hit on one target, capped at 5 stacks, reset on a '
      'new target', () {
    // Mummies are abyss: neutral against Apep (tide). No crit, no ultimate.
    const atk = 300;
    const d = 150.0;
    final s = sim(c, {
      Slot.fl: snap('apep', atk: atk, hp: bigHp, energyGain: 0),
    }, oneWave([enemy('mummy'), enemy('mummy', pos: 2)], d: d, chapter: 3));
    final def =
        (c.enemies.archetypes['grunt']!.def *
                math.pow(c.constants.enemyGrowth, d))
            .floor();
    final mit = math.max(0.2, 1 / (1 + def / (2.5 * atk)));
    final ev = runUntil(s, (x) => s.enemies.every((e) => !e.alive));
    final hits = ev
        .whereType<Hit>()
        .where((h) => h.source == 'p0' && !h.dot)
        .toList();
    expect(hits.length, greaterThan(8));

    final kills = {for (final d in ev.whereType<Death>()) (d.unit, d.tick)};
    String? last;
    var stacks = 0;
    final targets = <String>{};
    for (final h in hits) {
      if (h.target == last) {
        stacks = math.min(stacks + 1, 5);
      } else {
        stacks = 0;
        last = h.target;
        targets.add(h.target);
      }
      final want = (atk * 130 / 100 * mit * (1 + stacks * 6 / 100)).floor();
      final dealt = h.amount + h.shieldAbsorbed;
      final reason = 'tick ${h.tick} stacks $stacks';
      if (kills.contains((h.target, h.tick))) {
        // A killing blow only takes the HP that was left.
        expect(dealt, lessThanOrEqualTo(want + 1), reason: reason);
      } else {
        expect(dealt, closeTo(want, 1), reason: reason);
      }
    }
    expect(targets, hasLength(2)); // the reset was exercised
  });
}

// C7 §3 boss mechanics: Kronos (combat §11.5). Devour Time every 15 s: all
// allies lose 30 Energy. At 50% HP summons 2 Titan Elites (Brute, Enrage).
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
    final dev = mechanic(c, 'kronos_boss', 'devour_time');
    expect(dev.everyS, 15);
    expect(dev.warnS, 2);
    expect(dev.effects.single.type, EffectType.energy);
    expect(dev.effects.single.target, 'ally.all');
    expect(dev.effects.single.n, -30);
    final tit = mechanic(c, 'kronos_boss', 'titans');
    expect(tit.atHpBelow, 0.5);
    expect(tit.once, isTrue);
    expect(tit.effects.single.type, EffectType.spawn);
    expect(tit.effects.single.n, 2);
    final titan = c.enemyById[tit.effects.single.enemy]!;
    expect(titan.archetype, 'brute');
    expect(titan.elite, isTrue);
    expect(titan.eliteSkill, 'enrage');
  });

  test('Devour Time fires every 15 s with a 2 s warning', () {
    final s = sim(c, dummySquad('hoplite'), oneWave([boss('kronos_boss')]));
    final ev = runTo(s, ticks(47));
    expectTimed(ev, 'devour_time', everyS: 15, warnS: 2, minFires: 3);
  });

  test('Devour Time takes 30 Energy from every ally', () {
    // Auto off so Energy builds to 100 and stays there.
    final s = sim(
      c,
      {
        for (final sl in [Slot.fl, Slot.fr, Slot.bl, Slot.br])
          sl: dummy('hoplite', energyGain: 1),
      },
      oneWave([boss('kronos_boss')]),
      auto: false,
    );
    final ev = runTo(s, ticks(31));
    final energy = <String, int>{for (final u in s.squadUnits) u.id: 0};
    var checked = 0;
    for (var i = 0; i < ev.length; i++) {
      final e = ev[i];
      if (e is EnergyChanged) energy[e.unit] = e.value;
      if (e is MechanicFire && e.mechanicId == 'devour_time') {
        final before = Map.of(energy);
        // The drain is the first Energy change for each unit after the fire.
        final after = <String, int>{};
        for (final x in ev.skip(i + 1)) {
          if (x is EnergyChanged && !after.containsKey(x.unit)) {
            after[x.unit] = x.value;
          }
          if (after.length == before.length) break;
        }
        for (final u in before.keys) {
          expect(after[u], math.max(0, before[u]! - 30), reason: u);
        }
        checked++;
      }
    }
    expect(checked, 2);
  });

  test('below 50% HP: 2 Titan Elites (Brute, Enrage), once', () {
    final s = sim(c, {
      Slot.fl: dummy('hoplite'),
    }, oneWave([boss('kronos_boss')]));
    final k = bossOf(s);
    primeHp(s, k, 0.5);
    final ev = runTo(s, ticks(20));
    final f = fires(ev, 'titans');
    expect(f, hasLength(1));
    // It fires as the boss first drops below half.
    final crossing = ev.whereType<Hit>().firstWhere((h) => h.target == k.id);
    expect(f.single.tick, crossing.tick);
    final spawns = ev.whereType<Spawn>().toList();
    expect(spawns, hasLength(2));
    expect(spawns.every((x) => x.id == 'titan_elite'), isTrue);
    expect(spawns.every((x) => x.tick == f.single.tick), isTrue);
    final arch = c.enemies.archetypes['brute']!;
    for (final sp in spawns) {
      final t = s.enemies.firstWhere((e) => e.id == sp.unit);
      expect(t.elite, isTrue);
      expect(t.archetype, arch);
      expect(t.passives.map((r) => r.key), contains('elite.enrage'));
      // Elite: ×3 HP, ×1.5 ATK on the Brute template at the wave's D (0).
      expect(t.baseMaxHp, (arch.hp * c.enemies.elite.hpMult).floor());
      // × the Titan's own ATK tweak (traded against its SPD, owner Q57).
      final mt = 1 + (c.enemyById['titan_elite']!.statTweak['atk'] ?? 0);
      expect(t.baseAtk, (arch.atk * mt * c.enemies.elite.atkMult).floor());
    }
  });
}

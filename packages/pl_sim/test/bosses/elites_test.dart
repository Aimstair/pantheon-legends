// C7 §3: Elites (combat §11.2) and Elite skills (combat §11.4).
// Elite: ×3 HP, ×1.5 ATK. Enrage: below 50% HP +30% ATK. Guard: shields
// itself for 20% of max HP every 10 s. Rally: allies get +15% ATK while it
// lives. Venom: basic attacks poison 3% for 4 s.
import 'dart:math' as math;

import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '../support.dart';
import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  // Perseus (divine) is neutral against storm (Minotaur) and flame (Satyr),
  // and the dummies have DEF 0, so an enemy hit equals its ATK.
  Map<Slot, UnitSnapshot> target({int atk = 1}) => {
    Slot.fl: dummy('perseus', atk: atk),
  };

  test('data matches combat §11.2 and §11.4', () {
    expect(c.enemies.elite.hpMult, 3);
    expect(c.enemies.elite.atkMult, 1.5);
    final s = c.enemies.eliteSkills;
    expect(s.keys.toSet(), {'enrage', 'guard', 'rally', 'venom'});
    expect(s['enrage']!.single.stat, 'atk');
    expect(s['enrage']!.single.pct, 30);
    expect(s['enrage']!.single.condition!.selfHpBelow, 0.5);
    expect(s['guard']!.single.type, EffectType.shield);
    expect(s['guard']!.single.pct, 20);
    expect(s['guard']!.single.source, 'self.max_hp');
    expect(s['guard']!.single.s, 10);
    expect(s['rally']!.single.target, 'enemy.allies');
    expect(s['rally']!.single.stat, 'atk');
    expect(s['rally']!.single.pct, 15);
    expect(s['venom']!.single.type, EffectType.poison);
    expect(s['venom']!.single.pct, 3);
    expect(s['venom']!.single.s, 4);
  });

  test('an Elite has ×3 HP and ×1.5 ATK of its archetype at D', () {
    const d = 40.0;
    final s = sim(
      c,
      target(),
      oneWave([
        enemy('minotaur', elite: true, skill: 'guard'),
        enemy('minotaur', pos: 2),
      ], d: d),
    );
    final g = c.enemies.archetypes['grunt']!;
    // The Minotaur's own ATK tweak (traded against its SPD, owner Q57).
    final mt = 1 + (c.enemyById['minotaur']!.statTweak['atk'] ?? 0);
    final growth = math.pow(c.constants.enemyGrowth, d);
    final elite = s.enemies[0];
    final plain = s.enemies[1];
    expect(elite.elite, isTrue);
    expect(plain.elite, isFalse);
    expect(elite.baseMaxHp, (g.hp * growth * 3).floor());
    expect(elite.baseAtk, (g.atk * mt * growth * 1.5).floor());
    expect(plain.baseMaxHp, (g.hp * growth).floor());
    expect(plain.baseAtk, (g.atk * mt * growth).floor());
    expect(elite.baseDef, plain.baseDef);
  });

  test('Enrage: +30% ATK once below 50% HP', () {
    final s = sim(
      c,
      target(),
      oneWave([enemy('minotaur', elite: true, skill: 'enrage')]),
    );
    final e = s.enemies.single;
    final atk = e.baseAtk;
    final calm = runTo(s, ticks(8))
        .whereType<Hit>()
        .where((h) => h.source == e.id)
        .map((h) => h.amount)
        .toList();
    expect(calm, isNotEmpty);
    expect(calm, everyElement(atk));
    e.hp = s.maxHpOf(e) ~/ 2 - 10;
    final mad = runTo(s, ticks(16))
        .whereType<Hit>()
        .where((h) => h.source == e.id)
        .map((h) => h.amount)
        .toList();
    expect(mad, isNotEmpty);
    expect(mad, everyElement(closeTo(atk * 1.3, 1)));
  });

  test('Guard: a 20% max HP shield every 10 s', () {
    final s = sim(
      c,
      target(),
      oneWave([enemy('minotaur', elite: true, skill: 'guard')]),
    );
    final e = s.enemies.single;
    final ev = runTo(s, ticks(41));
    final sh = ev
        .whereType<ShieldGained>()
        .where((x) => x.target == e.id)
        .toList();
    expect(sh, hasLength(4));
    expect(sh.map((x) => x.amount), everyElement((e.baseMaxHp * 0.2).floor()));
    expect(sh.first.tick, inInclusiveRange(ticks(10) - 1, ticks(10)));
    for (var i = 1; i < sh.length; i++) {
      expect(sh[i].tick - sh[i - 1].tick, ticks(10));
    }
  });

  test('Rally: other enemies +15% ATK while the Elite lives', () {
    // A Hoplite hits the front-most enemy, so the front-row Elite falls
    // before the back-row Satyr. Flame vs flame is neutral for the Satyr.
    final s = sim(
      c,
      {Slot.fl: dummy('hoplite', atk: 200)},
      oneWave([
        enemy('minotaur', elite: true, skill: 'rally'),
        enemy('satyr_piper', row: 'back'),
      ], d: 20),
    );
    final elite = s.enemies.firstWhere((e) => e.elite);
    final satyr = s.enemies.firstWhere((e) => !e.elite);
    final ev = runUntil(s, (x) => !satyr.alive || x.tick > ticks(120));
    final death = ev.whereType<Death>().firstWhere((d) => d.unit == elite.id);
    final hits = ev.whereType<Hit>().where((h) => h.source == satyr.id);
    final before = hits.where((h) => h.tick < death.tick).map((h) => h.amount);
    final after = hits.where((h) => h.tick > death.tick).map((h) => h.amount);
    expect(before, isNotEmpty);
    expect(after, isNotEmpty);
    expect(before, everyElement(closeTo(satyr.baseAtk * 1.15, 1)));
    expect(after, everyElement(satyr.baseAtk));
  });

  test('Rally does not buff the Elite itself', () {
    final s = sim(
      c,
      target(),
      oneWave([enemy('minotaur', elite: true, skill: 'rally')]),
    );
    final e = s.enemies.single;
    final hits = runTo(
      s,
      ticks(10),
    ).whereType<Hit>().where((h) => h.source == e.id).map((h) => h.amount);
    expect(hits, isNotEmpty);
    expect(hits, everyElement(e.baseAtk));
  });

  test('Venom: basic attacks poison 3% of ATK for 4 s', () {
    const d = 100.0;
    final s = sim(
      c,
      target(),
      oneWave([enemy('minotaur', elite: true, skill: 'venom')], d: d),
    );
    final e = s.enemies.single;
    final ev = runTo(s, ticks(6));
    final hit = ev.whereType<Hit>().firstWhere(
      (h) => h.source == e.id && !h.dot,
    );
    final p = ev.whereType<StatusApplied>().firstWhere(
      (x) => x.status == 'poison',
    );
    expect(p.tick, hit.tick);
    expect(p.target, hit.target);
    expect(p.ticks, ticks(4));
    final dot = ev.whereType<Hit>().firstWhere(
      (h) => h.source == e.id && h.dot,
    );
    expect(dot.tick - p.tick, ticks(1));
    expect(dot.amount, (e.baseAtk * 3 / 100).floor());
  });

  test('a regular enemy without Venom never poisons', () {
    final s = sim(c, target(), oneWave([enemy('minotaur')], d: 100));
    final ev = runTo(s, ticks(10));
    expect(
      ev.whereType<StatusApplied>().where((x) => x.status == 'poison'),
      isEmpty,
    );
  });
}

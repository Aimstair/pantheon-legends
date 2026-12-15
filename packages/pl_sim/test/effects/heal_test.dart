// C3 §6.2 `heal`: combat §3.3. `stat: atk` heals % of the healer's ATK ×
// (1 + healing bonus); `target.max_hp` / `self.max_hp` heal a % of that max
// HP. Healing never exceeds max HP (overheal is lost) and never crits.
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  /// Steps until [done] sees an event; returns (hp before that tick, events).
  (Map<String, int>, List<SimEvent>) stepUntil(
    BattleSim s,
    bool Function(List<SimEvent>) done, {
    int max = 2000,
  }) {
    for (var i = 0; i < max; i++) {
      final hp = {for (final p in s.players) p.id: p.hp};
      final ev = step(s);
      if (done(ev)) return (hp, ev);
    }
    fail('event never happened');
  }

  void checkHeals(
    BattleSim s,
    Map<String, int> hpBefore,
    Iterable<Heal> heals,
    int Function(Actor) expected,
  ) {
    expect(heals, isNotEmpty);
    for (final h in heals) {
      final t = actor(s, h.target);
      final missing = s.maxHpOf(t) - hpBefore[h.target]!;
      expect(h.amount, expected(t) < missing ? expected(t) : missing);
      expect(t.hp, lessThanOrEqualTo(s.maxHpOf(t)));
    }
  }

  Map<Slot, UnitSnapshot> injuredSquad(String healer, {int atk = 100}) => {
    Slot.fl: unit('sigurd', hp: 20000, atk: 1, energyGain: noUlt),
    Slot.fr: unit('sigurd', hp: 30000, atk: 1, energyGain: noUlt),
    Slot.bl: unit(healer, hp: 20000, atk: atk, energyGain: noUlt),
  };

  test('Hymn of Inanna: all allies heal 180% of the healer\'s ATK', () {
    final e = ultEffect(c, 'priestess', EffectType.heal);
    final s = sim(
      c,
      injuredSquad('priestess'),
      stage(
        [for (var p = 1; p <= 3; p++) enemy('cyclops', pos: p)],
        d: 60,
        startEnergy: {'priestess': 100},
      ),
    );
    final (hp, ev) = stepUntil(s, (ev) => ev.whereType<UltCast>().isNotEmpty);
    final heals = ev.whereType<Heal>().where((h) => h.source == 'p2');
    checkHeals(s, hp, heals, (_) => (100 * e.pct! / 100).floor());
    expect(heals.map((h) => h.target), containsAll(['p0', 'p1']));
  });

  test('healing bonus: Sacred Grove +15% healing', () {
    final e = ultEffect(c, 'priestess_high', EffectType.heal);
    final bonus = c.unitById['priestess_high']!.skills.passives
        .expand((p) => p.effects)
        .firstWhere((x) => x.stat == 'healing')
        .pct!;
    final s = sim(
      c,
      injuredSquad('priestess_high'),
      stage(
        [for (var p = 1; p <= 3; p++) enemy('cyclops', pos: p)],
        d: 60,
        startEnergy: {'priestess_high': 100},
      ),
    );
    final (hp, ev) = stepUntil(s, (ev) => ev.whereType<UltCast>().isNotEmpty);
    checkHeals(
      s,
      hp,
      ev.whereType<Heal>().where((h) => h.source == 'p2'),
      (_) => (100 * e.pct! / 100 * (1 + bonus / 100)).floor(),
    );
  });

  test('Sun Barque: every 10 s all allies heal 3% of their own max HP', () {
    final rule = passiveWith(c, 'ra', EffectType.heal);
    final e = rule.effects.single;
    final s = sim(
      c,
      injuredSquad('ra', atk: 1),
      stage([for (var p = 1; p <= 3; p++) enemy('cyclops', pos: p)], d: 60),
    );
    final (hp, ev) = stepUntil(
      s,
      (ev) => ev.whereType<Heal>().any((h) => h.source == 'p2'),
    );
    expect(s.tick, ticks(rule.trigger!.s!));
    checkHeals(
      s,
      hp,
      ev.whereType<Heal>().where((h) => h.source == 'p2'),
      (t) => (s.maxHpOf(t) * e.pct! / 100).floor(),
    );
  });

  test('Swallow the Light: Apep heals 20% of his own max HP', () {
    final e = ultEffect(c, 'apep', EffectType.heal);
    final s = sim(
      c,
      {Slot.fl: unit('apep', hp: 20000, atk: 10, energyGain: noUlt)},
      stage(
        [for (var p = 1; p <= 3; p++) enemy('cyclops', pos: p)],
        d: 60,
        startEnergy: {'apep': 100},
      ),
      auto: false,
    );
    runTo(s, ticks(8));
    s.tapUltimate(Slot.fl);
    final hp = {'p0': actor(s, 'p0').hp};
    final ev = step(s);
    final heals = ev.whereType<Heal>().where(
      (h) => h.source == 'p0' && h.target == 'p0',
    );
    expect(heals.length, 1);
    checkHeals(s, hp, heals, (t) => (s.maxHpOf(t) * e.pct! / 100).floor());
  });

  test('Temple Rites heals the ally with the lowest current HP (not HP %)', () {
    // `ally.lowest_hp` and `ally.lowest_hp_pct` are different targets
    // (C3 §6.3); Temple Rites is "the lowest-HP ally" (combat §9.4).
    // The Priestess (3,000 HP, full) has less HP than the hurt Sigurd
    // (~9,000 of 10,000), so Rites picks her and heals nothing.
    final rule = passiveWith(c, 'priestess', EffectType.heal);
    final s = sim(c, {
      Slot.fl: unit('sigurd', hp: 10000, atk: 1, energyGain: noUlt),
      Slot.bl: unit('priestess', hp: 3000, atk: 100, energyGain: noUlt),
    }, stage([for (var p = 1; p <= 3; p++) enemy('minotaur', pos: p)], d: 20));
    final ev = runTo(s, ticks(rule.trigger!.s!) + 1);
    final p0 = actor(s, 'p0');
    final p2 = actor(s, 'p2');
    expect(p0.hp, lessThan(s.maxHpOf(p0))); // Sigurd is hurt
    expect(p2.hp, lessThan(p0.hp));
    expect(
      ev.whereType<Heal>().where((h) => h.source == 'p2' && h.target == 'p0'),
      isEmpty,
    );
  });
}

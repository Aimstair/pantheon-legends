// C7 §3 Statuses: each stacking rule in combat.json `statuses`
// (combat-balance §6, C2 §6). Values come from units.json kits and
// combat.json; stats are hand-set with snap().
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

int statusCount(Actor a, String kind) =>
    a.statuses.where((s) => s.kind == kind).length;

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  group('stun / freeze / petrify: replace_if_longer', () {
    // Shieldmaiden ult stuns 1 s (20 ticks); Jarl ult stuns 1.5 s (30 ticks).
    BattleSim make() => sim(
      c,
      {
        Slot.fl: snap('shieldmaiden', atk: 1, hp: 100000000, energyGain: 20),
        Slot.fr: snap(
          'shieldmaiden_jarl',
          atk: 1,
          hp: 100000000,
          energyGain: 20,
        ),
      },
      oneWave([enemy('minotaur')], d: 100),
      auto: false,
    );

    test('a shorter stun does not replace a longer one', () {
      final s = make();
      fillEnergy(s);
      final ev = [...tap(s, Slot.fr), ...tap(s, Slot.fl)];
      final stuns = ev
          .whereType<StatusApplied>()
          .where((e) => e.status == 'stun')
          .toList();
      expect(stuns.map((e) => e.ticks), [30]);
      final e0 = actor(s, 'e0');
      expect(statusCount(e0, 'stun'), 1);
      // Still the 30-tick stun (two ticks elapsed), not the 20-tick one.
      expect(e0.statuses.firstWhere((x) => x.kind == 'stun').remaining, 28);
    });

    test('a longer stun replaces a shorter one', () {
      final s = make();
      fillEnergy(s);
      final ev = [...tap(s, Slot.fl), ...tap(s, Slot.fr)];
      final stuns = ev
          .whereType<StatusApplied>()
          .where((e) => e.status == 'stun')
          .toList();
      expect(stuns.map((e) => e.ticks), [20, 30]);
      final e0 = actor(s, 'e0');
      expect(statusCount(e0, 'stun'), 1);
      expect(e0.statuses.firstWhere((x) => x.kind == 'stun').remaining, 29);
    });

    test('petrify: the target takes 50% less damage (damage_taken_mult)', () {
      // Perseus the Gorgon-Slayer ult petrifies the front row for 2 s.
      final s = sim(
        c,
        {
          Slot.fl: snap('sigurd', atk: 1000, hp: 100000000),
          Slot.fr: snap(
            'perseus_slayer',
            atk: 1,
            hp: 100000000,
            energyGain: 20,
          ),
        },
        oneWave([enemy('minotaur')], d: 150),
        auto: false,
      );
      final before = fillEnergy(s);
      final def = actor(s, 'e0').baseDef.toDouble();
      final plain = before.whereType<Hit>().firstWhere(
        (h) => h.source == 'p0' && !h.dot,
      );
      expect(plain.amount, expectedHit(c, atk: 1000, pct: 115, def: def));

      final ev = [...tap(s, Slot.fr), ...step(s, 35)];
      final cast = castOf(ev, 'p1').tick;
      final petrify = ev.whereType<StatusApplied>().firstWhere(
        (e) => e.status == 'petrify' && e.target == 'e0',
      );
      expect(petrify.ticks, 40);
      final during = ev
          .whereType<Hit>()
          .where((h) => h.source == 'p0' && !h.dot && h.tick >= cast)
          .toList();
      expect(during, isNotEmpty);
      final rule = c.combat.statuses['petrify']!;
      for (final h in during) {
        expect(
          h.amount,
          expectedHit(
            c,
            atk: 1000,
            pct: 115,
            def: def,
            taken: rule.damageTakenMult!,
          ),
        );
      }
    });
  });

  group('stat buffs and debuffs: strongest applies', () {
    test('DEF down: Tiamat −30% and Loki −20% give −30%, not −50%', () {
      final s = sim(
        c,
        {
          Slot.fl: snap('sigurd', atk: 1000, hp: 100000000),
          Slot.bl: snap('tiamat', atk: 1, hp: 100000000, energyGain: 20),
          Slot.br: snap('loki', atk: 1, hp: 100000000, energyGain: 20),
        },
        oneWave([enemy('minotaur')], d: 150),
        auto: false,
      );
      fillEnergy(s);
      final ev = [...tap(s, Slot.bl), ...tap(s, Slot.br), ...step(s, 40)];
      final loki = castOf(ev, 'p3').tick;
      final e0 = actor(s, 'e0');
      final h = ev.whereType<Hit>().firstWhere(
        (h) => h.source == 'p0' && !h.dot && h.tick >= loki,
      );
      expect(
        h.amount,
        expectedHit(c, atk: 1000, pct: 115, def: e0.baseDef * (1 - 0.30)),
      );
    });

    test('ATK up: Odysseus +15% and Ishtar +20% give +20%, not +35%', () {
      final s = sim(
        c,
        {
          // CRIT DMG 1.0 so Ishtar's +10% CRIT aura can't change the hit.
          Slot.fl: snap('sigurd', atk: 1000, hp: 100000000, critDmg: 1.0),
          Slot.bl: snap('odysseus', atk: 1, hp: 100000000, energyGain: 20),
          Slot.br: snap('ishtar', atk: 1, hp: 100000000, energyGain: 20),
        },
        oneWave([enemy('minotaur')], d: 150),
        auto: false,
      );
      fillEnergy(s);
      final ev = [...tap(s, Slot.bl), ...tap(s, Slot.br), ...step(s, 40)];
      final ishtar = castOf(ev, 'p3').tick;
      final def = actor(s, 'e0').baseDef.toDouble();
      final h = ev.whereType<Hit>().firstWhere(
        (h) => h.source == 'p0' && !h.dot && h.tick >= ishtar,
      );
      expect(h.amount, expectedHit(c, atk: 1000 * 1.20, pct: 115, def: def));
    });
  });

  group('silence: refresh', () {
    test('a second silence refreshes the duration, never stacks', () {
      // Setne ult silences all for 3 s (60 ticks).
      final s = sim(
        c,
        {Slot.fl: snap('setne', atk: 1, hp: 100000000, energyGain: 20)},
        oneWave([enemy('minotaur')], d: 100),
        auto: false,
      );
      fillEnergy(s);
      final first = tap(s, Slot.fl);
      expect(
        first.whereType<StatusApplied>().where((e) => e.status == 'silence'),
        hasLength(1),
      );
      final mid = fillEnergy(s);
      final e0 = actor(s, 'e0');
      expect(statusCount(e0, 'silence'), 1);
      final second = tap(s, Slot.fl);
      final all = [...first, ...mid, ...second];
      expect(
        all.whereType<StatusExpired>().where((e) => e.status == 'silence'),
        isEmpty,
      );
      expect(statusCount(e0, 'silence'), 1);
      expect(e0.statuses.firstWhere((x) => x.kind == 'silence').remaining, 59);
    });
  });

  group('burn: per caster, max 3 stacks', () {
    test('one caster keeps one burn; it ticks X% of the caster ATK', () {
      // Ra's basic burns 5% ATK for 3 s.
      final s = sim(
        c,
        {Slot.fl: snap('ra', atk: 1000, hp: 100000000)},
        oneWave([enemy('minotaur')], d: 250),
        auto: false, // the ult's 10% burn would refresh this one
      );
      final e0 = actor(s, 'e0');
      final ev = <SimEvent>[];
      for (var i = 0; i < 200; i++) {
        ev.addAll(step(s));
        expect(statusCount(e0, 'burn'), lessThanOrEqualTo(1));
      }
      final dots = ev.whereType<Hit>().where((h) => h.dot).toList();
      expect(dots.length, greaterThanOrEqualTo(3));
      expect(dots.every((h) => h.amount == (0.05 * 1000).floor()), isTrue);
    });

    test('four casters: never more than 3 burns on one target', () {
      final s = sim(c, {
        for (final slot in [Slot.fl, Slot.fr, Slot.bl, Slot.br])
          slot: snap('ra', atk: 1, hp: 100000000),
      }, oneWave([enemy('minotaur')], d: 250));
      final e0 = actor(s, 'e0');
      var most = 0;
      for (var i = 0; i < 200; i++) {
        step(s);
        final n = statusCount(e0, 'burn');
        if (n > most) most = n;
      }
      expect(most, c.combat.statuses['burn']!.maxStacks);
    });
  });

  group('poison: per caster, refresh, ramp +10%/s', () {
    test('ticks 4% ATK, then +10% each second it stays', () {
      // Apep's basic poisons 4% ATK for 4 s; the 1.6 s attack refreshes it.
      final s = sim(
        c,
        {Slot.fl: snap('apep', atk: 1000, hp: 100000000)},
        oneWave([enemy('minotaur')], d: 250),
        auto: false,
      );
      final e0 = actor(s, 'e0');
      final ev = <SimEvent>[];
      for (var i = 0; i < 120; i++) {
        ev.addAll(step(s));
        expect(statusCount(e0, 'poison'), lessThanOrEqualTo(1));
      }
      final dots = ev
          .whereType<Hit>()
          .where((h) => h.dot)
          .map((h) => h.amount)
          .take(4)
          .toList();
      expect(dots, [40, 44, 48, 52]);
    });

    test('two casters keep one poison each', () {
      final s = sim(c, {
        Slot.fl: snap('apep', atk: 1, hp: 100000000),
        Slot.fr: snap('apep', atk: 1, hp: 100000000),
      }, oneWave([enemy('minotaur')], d: 250));
      final e0 = actor(s, 'e0');
      var most = 0;
      for (var i = 0; i < 120; i++) {
        step(s);
        final n = statusCount(e0, 'poison');
        if (n > most) most = n;
      }
      expect(most, 2);
    });
  });

  group('taunt: the latest wins', () {
    // Hoplite ult taunts 4 s; Enkidu ult taunts 3 s. The Satyr Piper
    // (Ranged) would otherwise pick a random target.
    BattleSim make() => sim(
      c,
      {
        Slot.fl: snap('hoplite', atk: 1, hp: 100000000, energyGain: 20),
        Slot.fr: snap('enkidu', atk: 1, hp: 100000000, energyGain: 20),
      },
      oneWave([enemy('satyr_piper', row: 'back')], d: 80),
      auto: false,
    );

    for (final (first, second, winner) in [
      (Slot.fl, Slot.fr, 'p1'),
      (Slot.fr, Slot.fl, 'p0'),
    ]) {
      test('$second taunting after $first takes every hit', () {
        final s = make();
        fillEnergy(s);
        tap(s, first);
        step(s, 5);
        final ev = [...tap(s, second), ...step(s, 55)];
        final t2 = castOf(ev, winner).tick;
        final hits = ev
            .whereType<Hit>()
            .where((h) => h.source == 'e3' && h.tick >= t2)
            .toList();
        expect(hits, isNotEmpty);
        expect(hits.every((h) => h.target == winner), isTrue);
      });
    }
  });

  group('bosses: control durations ×0.5', () {
    // Medusa (story boss) sits in front pos 2 → actor e1.
    late List<SimEvent> ev;
    setUpAll(() {
      final s = sim(
        c,
        {
          Slot.fl: snap('ymir', atk: 1, hp: 1000000000, energyGain: 20),
          Slot.fr: snap('kronos', atk: 1, hp: 1000000000, energyGain: 20),
          Slot.bl: snap('volva', atk: 1, hp: 1000000000, energyGain: 20),
          Slot.br: snap(
            'perseus_slayer',
            atk: 1,
            hp: 1000000000,
            energyGain: 20,
          ),
        },
        oneWave([boss('medusa')], d: 10),
        auto: false,
      );
      ev = [
        ...fillEnergy(s),
        ...tap(s, Slot.fl),
        ...tap(s, Slot.fr),
        ...tap(s, Slot.bl),
        ...tap(s, Slot.br),
      ];
    });

    int ticksOf(String status) => ev
        .whereType<StatusApplied>()
        .firstWhere((e) => e.status == status && e.target == 'e1')
        .ticks;

    test('freeze 1.5 s → 0.75 s', () => expect(ticksOf('freeze'), 15));
    test('slow 4 s → 2 s', () => expect(ticksOf('slow'), 40));
    test('petrify uses boss_s (1 s)', () => expect(ticksOf('petrify'), 20));
    test('silence is not a control effect: full 2 s', () {
      expect(ticksOf('silence'), 40);
    });
    test('a regular enemy gets the full stun', () {
      final s = sim(
        c,
        {Slot.fl: snap('shieldmaiden', atk: 1, hp: 100000000, energyGain: 20)},
        oneWave([enemy('minotaur')], d: 10),
        auto: false,
      );
      fillEnergy(s);
      final st = tap(
        s,
        Slot.fl,
      ).whereType<StatusApplied>().firstWhere((e) => e.status == 'stun');
      expect(st.ticks, 20);
    });
  });
}

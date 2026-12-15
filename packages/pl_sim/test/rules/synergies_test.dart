// C7 §3 Synergies (combat-balance §5, synergies.json): the battle-time
// pantheon passives at 2 / 3 / 4 units, counting the 4 squad units only —
// the helper and pet never count.
//
// The signature stat bonuses (Greek ATK, Norse HP, Egyptian lifesteal),
// Tablet of Destinies by role and Balanced Court are bonus-pool stats
// (combat §2.3 step 3): pl_econ bakes them into the UnitSnapshot
// (SquadBuilder.synergyFor), so pl_sim never applies them and they can't be
// asserted here.
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

const big = 100000000;

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  double passivePct(String pantheon, int n, String stat) {
    final p = c.synergies.pantheon[pantheon]!.passive[n]!;
    return p.effects.firstWhere((e) => e.stat == stat).pct!.toDouble();
  }

  // ------------------------------------------------------------- Greek
  group('Greek — Glory: first ultimate in each wave', () {
    /// Perseus (Greek striker, ult 360% on the lowest-HP enemy) casts twice
    /// on auto in one wave; returns his two ult hits.
    (Hit, Hit, double) perseusUlts(
      List<String> others, {
      UnitSnapshot? helper,
      PetSnapshot? pet,
    }) {
      final slots = [Slot.fl, Slot.bl, Slot.br];
      final s = sim(
        c,
        {
          Slot.fr: snap('perseus', atk: 1000, hp: big, energyGain: 5),
          for (var i = 0; i < others.length; i++)
            slots[i]: snap(others[i], atk: 1, hp: big),
        },
        oneWave([enemy('minotaur')], d: 250),
        helper: helper,
        pet: pet,
      );
      final ev = runUntil(
        s,
        (x) => x.tick > 400,
      ).where((e) => e is! Hit || e.source == 'p1').toList();
      final casts = ev
          .whereType<UltCast>()
          .where((u) => u.unit == 'p1')
          .toList();
      expect(casts.length, greaterThanOrEqualTo(2));
      final first = ultHit(ev, 'p1');
      final rest = ev.sublist(ev.indexOf(casts[1]));
      return (first, ultHit(rest, 'p1'), actor(s, 'e0').baseDef.toDouble());
    }

    int expected(Hit h, double def, double bonusPct) => expectedHit(
      c,
      atk: 1000,
      pct: 360,
      def: def,
      matchup: h.matchup,
      bonus: bonusPct / 100,
    );

    test('2 Greek: no Glory', () {
      final (a, b, def) = perseusUlts(['hoplite', 'shieldmaiden', 'priestess']);
      expect(a.amount, expected(a, def, 0));
      expect(b.amount, expected(b, def, 0));
    });

    test('3 Greek: +15% on the first ultimate only', () {
      final (a, b, def) = perseusUlts([
        'hoplite',
        'hoplite_champion',
        'priestess',
      ]);
      expect(a.amount, expected(a, def, passivePct('greek', 3, 'ult_damage')));
      expect(b.amount, expected(b, def, 0));
    });

    test('4 Greek: +30% on the first ultimate only', () {
      final (a, b, def) = perseusUlts([
        'hoplite',
        'hoplite_champion',
        'athena',
      ]);
      expect(a.amount, expected(a, def, passivePct('greek', 4, 'ult_damage')));
      expect(b.amount, expected(b, def, 0));
    });

    test('a Greek helper does not count (2 + helper → none)', () {
      final (a, _, def) = perseusUlts([
        'hoplite',
        'shieldmaiden',
        'priestess',
      ], helper: snap('athena', atk: 1, hp: big));
      expect(a.amount, expected(a, def, 0));
    });

    test('a Greek helper does not count (3 + helper → 3)', () {
      final (a, _, def) = perseusUlts([
        'hoplite',
        'hoplite_champion',
        'priestess',
      ], helper: snap('athena', atk: 1, hp: big));
      expect(a.amount, expected(a, def, passivePct('greek', 3, 'ult_damage')));
    });

    test('a Greek pet does not count', () {
      final (a, _, def) = perseusUlts([
        'hoplite',
        'shieldmaiden',
        'priestess',
      ], pet: const PetSnapshot(petId: 'pegasus'));
      expect(a.amount, expected(a, def, 0));
    });
  });

  // ------------------------------------------------------------- Norse
  group('Norse — Berserk: below 50% HP', () {
    /// Sigurd's first basic hit (115%) after his HP is set to [hpFrac].
    (Hit, List<SimEvent>, double) sigurdHit(
      List<String> others,
      double hpFrac, {
      UnitSnapshot? helper,
    }) {
      final slots = [Slot.fr, Slot.bl, Slot.br];
      final s = sim(
        c,
        {
          Slot.fl: snap('sigurd', atk: 1000, hp: 100000),
          for (var i = 0; i < others.length; i++)
            slots[i]: snap(others[i], atk: 1, hp: big),
        },
        oneWave([enemy('minotaur')], d: 150),
        auto: false,
        helper: helper,
      );
      actor(s, 'p0').hp = (100000 * hpFrac).floor();
      final ev = runUntil(
        s,
        (x) => x.tick > 60,
      ).where((e) => e is! Hit || e.source == 'p0' || e.target == 'p0');
      final list = ev.toList();
      final h = list.whereType<Hit>().firstWhere(
        (h) => h.source == 'p0' && !h.dot,
      );
      return (h, list, actor(s, 'e0').baseDef.toDouble());
    }

    int expected(Hit h, double def, double atkPct) => expectedHit(
      c,
      atk: 1000 * (1.0 + atkPct / 100),
      pct: 115,
      def: def,
      matchup: h.matchup,
    );

    test('2 Norse: no Berserk', () {
      final (h, _, def) = sigurdHit(['shieldmaiden', 'hoplite'], 0.4);
      expect(h.amount, expected(h, def, 0));
    });

    test('3 Norse: +15% ATK below 50% HP, none above', () {
      final team = ['shieldmaiden', 'thor', 'hoplite'];
      final (low, _, def) = sigurdHit(team, 0.4);
      expect(low.amount, expected(low, def, passivePct('norse', 3, 'atk')));
      final (high, _, def2) = sigurdHit(team, 0.9);
      expect(high.amount, expected(high, def2, 0));
    });

    test('4 Norse: +25% ATK and 5% lifesteal below 50% HP', () {
      final (h, ev, def) = sigurdHit([
        'shieldmaiden',
        'thor',
        'shieldmaiden_jarl',
      ], 0.4);
      expect(h.amount, expected(h, def, passivePct('norse', 4, 'atk')));
      final i = ev.indexOf(h);
      final heal = ev
          .skip(i + 1)
          .whereType<Heal>()
          .firstWhere((x) => x.source == 'p0' && x.target == 'p0');
      final ls = passivePct('norse', 4, 'lifesteal') / 100;
      expect(heal.amount, (h.amount * ls).floor());
    });

    test('a Norse helper does not count (2 + helper → none)', () {
      final (h, _, def) = sigurdHit(
        ['shieldmaiden', 'hoplite'],
        0.4,
        helper: snap('thor', atk: 1, hp: big),
      );
      expect(h.amount, expected(h, def, 0));
    });
  });

  // ---------------------------------------------------------- Egyptian
  group('Egyptian — Rebirth: the first squad unit to fall revives', () {
    /// A 100-HP Medjay in front of a Cyclops falls first; returns the HP it
    /// came back with on each revive. The Medjay stands in Front Right
    /// unless [medjayFirst] puts it in Front Left (slot order 1).
    List<int> revives(
      List<String> others, {
      UnitSnapshot? helper,
      PetSnapshot? pet,
      bool medjayFirst = false,
    }) {
      final mSlot = medjayFirst ? Slot.fl : Slot.fr;
      final slots = [if (medjayFirst) Slot.fr else Slot.fl, Slot.bl, Slot.br];
      final id = medjayFirst ? 'p0' : 'p1';
      final s = sim(
        c,
        {
          mSlot: snap('medjay', atk: 1, hp: 100),
          for (var i = 0; i < others.length; i++)
            slots[i]: snap(others[i], atk: 1, hp: big),
        },
        oneWave([enemy('cyclops')], d: 100),
        auto: false,
        helper: helper,
        pet: pet,
      );
      final m = actor(s, id);
      final out = <int>[];
      var deaths = 0;
      for (var i = 0; i < 600; i++) {
        final ev = step(s);
        deaths += ev.whereType<Death>().where((d) => d.unit == id).length;
        if (ev.whereType<Revive>().any((r) => r.unit == id)) {
          expect(m.alive, isTrue);
          out.add(m.hp);
        }
      }
      expect(deaths, greaterThanOrEqualTo(out.length + 1));
      return out;
    }

    int hpAt(int n) {
      final pct =
          c.synergies.pantheon['egyptian']!.passive[n]!.effects.single.pct!;
      return (100 * pct / 100).floor();
    }

    test('2 Egyptian: no Rebirth', () {
      expect(revives(['sphinx', 'hoplite', 'shieldmaiden']), isEmpty);
    });

    test('3 Egyptian: once per run at 20% HP', () {
      expect(revives(['sphinx', 'setne', 'hoplite']), [hpAt(3)]);
    });

    test('4 Egyptian: once per run at 40% HP', () {
      expect(revives(['sphinx', 'setne', 'medjay_captain']), [hpAt(4)]);
    });

    test('the unit in Front Left (slot order 1) is revived too', () {
      expect(revives(['sphinx', 'setne', 'hoplite'], medjayFirst: true), [
        hpAt(3),
      ]);
    });

    test('an Egyptian helper or pet does not count', () {
      expect(
        revives(
          ['sphinx', 'hoplite', 'shieldmaiden'],
          helper: snap('setne', atk: 1, hp: big),
          pet: const PetSnapshot(petId: 'scarab'),
        ),
        isEmpty,
      );
    });
  });

  // ------------------------------------------------------ Mesopotamian
  group('Mesopotamian — Decree: Energy to the ally with the least', () {
    /// Enkidu (Mesopotamian) taps his ultimate; returns the ally that had
    /// the least Energy, its Energy (×100) and the Energy values the other
    /// squad units changed to right after the ultimate.
    ({String least, int before, Map<String, int> value}) decree(
      List<String> others,
    ) {
      final slots = [Slot.fr, Slot.bl, Slot.br];
      // Distinct, tiny Energy gains keep the others well below 100.
      const gains = [0.03, 0.01, 0.02];
      final s = sim(
        c,
        {
          Slot.fl: snap('enkidu', atk: 1, hp: big, energyGain: 20),
          for (var i = 0; i < others.length; i++)
            slots[i]: snap(others[i], atk: 1, hp: big, energyGain: gains[i]),
        },
        oneWave([enemy('minotaur')], d: 100),
        auto: false,
      );
      runUntil(s, (x) => actor(x, 'p0').energy >= fullEnergy);
      step(s, 40);
      final rest = s.squadUnits.where((u) => u.id != 'p0').toList();
      final before = {for (final u in rest) u.id: u.energy};
      final min = before.values.reduce((a, b) => a < b ? a : b);
      expect(before.values.where((v) => v == min), hasLength(1));
      final ev = tap(s, Slot.fl);
      final i = ev.indexWhere(
        (e) => e is Attack && e.actor == 'p0' && e.kind == AttackKind.ult,
      );
      expect(i, greaterThanOrEqualTo(0));
      // Decree resolves right after the ultimate, before anything else.
      final value = <String, int>{};
      for (final e in ev.skip(i + 1)) {
        if (e is! EnergyChanged || e.unit == 'p0') break;
        value[e.unit] = e.value;
      }
      return (
        least: before.entries.firstWhere((e) => e.value == min).key,
        before: min,
        value: value,
      );
    }

    int grant(int n) => c
        .synergies
        .pantheon['mesopotamian']!
        .passive[n]!
        .effects
        .single
        .n!
        .toInt();

    test('2 Mesopotamian: no Decree', () {
      expect(decree(['gilgamesh', 'sigurd', 'hoplite']).value, isEmpty);
    });

    test('3 Mesopotamian: +10 Energy to the ally with the least', () {
      final r = decree(['gilgamesh', 'priestess', 'hoplite']);
      expect(r.value, {r.least: (r.before + grant(3) * 100) ~/ 100});
    });

    test('4 Mesopotamian: +20 Energy', () {
      final r = decree(['gilgamesh', 'priestess', 'ishtar']);
      expect(r.value, {r.least: (r.before + grant(4) * 100) ~/ 100});
    });
  });
}

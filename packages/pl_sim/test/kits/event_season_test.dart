// C7 §3: event and season unit kits (combat §9.5, §9.6): Perseus, Perseus
// Gorgon-Slayer and the Völva; basic / passive / ultimate each.
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  /// Troll (Brute) in front of a Minotaur (Grunt) with less HP. Both Storm:
  /// neutral for a Divine unit.
  final lowSecond = [enemy('troll'), enemy('minotaur', pos: 2)];

  group('perseus', () {
    test(
      'basic: 115% to the lowest-HP enemy',
      () => checkBasic(c, 'perseus', 115, slots: lowSecond, expectTarget: 'e1'),
    );

    test('passive Mirrored Shield: the first stun/freeze/petrify each wave '
        'is blocked', () {
      // Medusa's Stone Gaze petrifies the front row at 12 s and 24 s.
      final s = battle(
        c,
        {Slot.fl: hero('perseus', atk: 1), Slot.fr: hero('hoplite', atk: 1)},
        [boss('medusa')],
        d: 0,
      );
      final ev = run(s, 520);
      expect(statusesIn(ev, 'petrify', target: 'p1').length, 2);
      expect(statusesIn(ev, 'petrify', target: 'p0').length, 1);
    });

    test('ultimate Wings of Hermes: 360% to the lowest-HP enemy', () {
      final s = battle(c, {Slot.fl: hero('perseus')}, lowSecond);
      final ev = castUlt(s, Slot.fl);
      final h = hitsIn(ev, src: 'p0').single; // no kill: no carry-over
      expect(h.target, 'e1');
      expect(h.amount, dmgTo(c, actor(s, 'e1'), 360));
    });

    test('ultimate: if it falls, 50% of the damage dealt carries to the '
        'next lowest-HP enemy', () {
      // D 0: the Minotaur (400 HP) falls; the Troll (900 HP) is next.
      final s = battle(
        c,
        {Slot.fl: hero('perseus', atk: 1000)},
        [enemy('troll'), enemy('minotaur', pos: 2), enemy('troll', pos: 3)],
        d: 0,
      );
      actor(s, 'e2').hp = 800; // lower than e0
      final ev = castUlt(s, Slot.fl);
      final hits = hitsIn(ev, src: 'p0');
      expect(hits.length, 2);
      expect(hits[0].target, 'e1');
      expect(ev.whereType<Death>().map((d) => d.unit), contains('e1'));
      expect(hits[1].target, 'e2');
      expect(hits[1].amount, (hits[0].amount * 50 / 100).floor());
    });
  });

  group('perseus_slayer', () {
    test(
      'basic: 115% to the lowest-HP enemy',
      () => checkBasic(
        c,
        'perseus_slayer',
        115,
        slots: lowSecond,
        expectTarget: 'e1',
      ),
    );

    test('passive Stone Stare: stunned or petrified enemies take +20% '
        'damage from Perseus', () {
      final s = battle(c, {Slot.fl: hero('perseus_slayer')}, lowSecond);
      castUlt(s, Slot.fl); // petrifies the front row 2 s
      final h = basicsBy(run(s, 30), 'p0').first.hits.single;
      expect(h.target, 'e1');
      // Petrify also halves damage taken (combat §6).
      expect(h.amount, dmgTo(c, actor(s, 'e1'), 115, bonus: 0.20, taken: 0.5));
    });

    test('passive: Mirrored Shield carries over', () {
      final s = battle(
        c,
        {
          Slot.fl: hero('perseus_slayer', atk: 1),
          Slot.fr: hero('hoplite', atk: 1),
        },
        [boss('medusa')],
        d: 0,
      );
      final ev = run(s, 520);
      expect(statusesIn(ev, 'petrify', target: 'p1').length, 2);
      expect(statusesIn(ev, 'petrify', target: 'p0').length, 1);
    });

    test('ultimate Head of Medusa: 300% all; petrifies the front row 2 s '
        '(bosses 1 s)', () {
      final s = battle(
        c,
        {Slot.fl: hero('perseus_slayer')},
        [...lowSecond, enemy('satyr_piper', row: 'back')],
      );
      final ev = castUlt(s, Slot.fl);
      for (final id in ['e0', 'e1', 'e3']) {
        expect(
          hitsIn(ev, src: 'p0', target: id).single.amount,
          dmgTo(c, actor(s, id), 300),
        );
      }
      final pet = statusesIn(ev, 'petrify');
      expect(pet.map((x) => x.target).toSet(), {'e0', 'e1'});
      expect(pet.map((x) => x.ticks), everyElement(ticks(2)));

      final b = battle(c, {Slot.fl: hero('perseus_slayer')}, [boss('medusa')]);
      expect(statusesIn(castUlt(b, Slot.fl), 'petrify').single.ticks, ticks(1));
    });
  });

  group('volva', () {
    test(
      'basic: 90% to the front enemy',
      () => checkBasic(
        c,
        'volva',
        90,
        // The Titan has the higher ATK, so the front Mummy is not Marked.
        slots: [enemy('mummy'), enemy('titan_elite', pos: 2)],
      ),
    );

    test('passive Seiðr Sight: each wave starts with the highest-ATK enemy '
        'Marked (+15% damage taken)', () {
      final s = battle(
        c,
        {Slot.fl: hero('thor', atk: 1000000), Slot.bl: hero('volva', atk: 1)},
        [enemy('mummy'), enemy('titan_elite', pos: 2)],
        d: 0,
        waves: 2,
      );
      final ev = run(s, 1000);
      final starts = ev.whereType<WaveStart>().map((w) => w.tick).toList();
      expect(starts.length, 2);
      final marks = statusesIn(ev, 'mark');
      expect(marks.map((m) => m.target), ['e1', 'e1']);
      expect(marks.map((m) => m.tick), starts);

      // The Marked enemy takes +15%.
      final m = battle(c, {Slot.fl: hero('volva')}, [enemy('titan_elite')]);
      final h = basicsBy(run(m, 40), 'p0').first.hits.single;
      expect(h.amount, dmgTo(c, actor(m, 'e0'), 90, taken: 1 + 0.15));
    });

    test('ultimate Prophecy of Ragnarök: all allies +25 Energy; all enemies '
        '−20% DEF 5 s; Marked enemies silenced 2 s', () {
      final s = battle(
        c,
        {Slot.fl: hero('sigurd'), Slot.bl: hero('volva')},
        [
          enemy('mummy'),
          enemy('titan_elite', pos: 2),
          enemy('serpent_priest', row: 'back'),
        ],
      );
      final before = at(s, Slot.fl).energy;
      final ev = castUlt(s, Slot.bl);
      expect(
        ev.whereType<EnergyChanged>().where((e) => e.unit == 'p0').single.value,
        before ~/ 100 + 25,
      );
      for (final id in ['e0', 'e1', 'e3']) {
        expect(statusesIn(ev, 'def_down', target: id).single.ticks, ticks(5));
        final st = actor(s, id).statuses.firstWhere((x) => x.stat == 'def');
        expect(st.pct, closeTo(0.20, 1e-9));
      }
      final sil = statusesIn(ev, 'silence');
      expect(sil.map((x) => x.target), ['e1']);
      expect(sil.single.ticks, ticks(2));
    });
  });
}

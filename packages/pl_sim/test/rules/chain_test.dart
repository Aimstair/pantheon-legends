// C7 §3 Chain: links within 2.0 s, +10% × n from link 2, auto never links,
// resets on wave end (combat-balance §3.5, C2 §6.5).
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  late int window; // ticks
  setUpAll(() async {
    c = await content();
    window = (c.constants.chain.windowS * 20).round();
  });

  // Four single-target damage ults on one enemy. CRIT DMG 1.0 so the
  // element CRIT bonus can't change a hit.
  BattleSim fourStrikers({double energyGain = 20}) => sim(
    c,
    {
      for (final (slot, id) in [
        (Slot.fl, 'gilgamesh'), // damage_ignore_shield front 420%
        (Slot.fr, 'heracles'), // damage front 380%
        (Slot.bl, 'perseus'), // damage lowest_hp 360%
        (Slot.br, 'sigurd'), // damage_ignore_def highest_hp 350%, ignore 30
      ])
        slot: snap(
          id,
          atk: 1000,
          hp: 100000000,
          critDmg: 1.0,
          energyGain: energyGain,
        ),
    },
    oneWave([enemy('minotaur')], d: 250),
    auto: false,
  );

  // (slot, actor, pct, DEF ignored) per the units.json ultimates above.
  const kit = [
    (Slot.fl, 'p0', 420.0, 0.0),
    (Slot.fr, 'p1', 380.0, 0.0),
    (Slot.bl, 'p2', 360.0, 0.0),
    (Slot.br, 'p3', 350.0, 0.30),
  ];

  group('links and bonus', () {
    test('each tap within 2.0 s links; link n deals +10% × n (n ≥ 2)', () {
      final s = fourStrikers();
      fillEnergy(s);
      final def = actor(s, 'e0').baseDef.toDouble();
      for (var i = 0; i < kit.length; i++) {
        final (slot, id, pct, ignore) = kit[i];
        if (i > 0) step(s, 9); // 10 ticks after the previous link
        final ev = tap(s, slot);
        final link = i + 1;
        expect(castOf(ev, id).chainLink, link);
        expect(castOf(ev, id).manual, isTrue);
        final chain = ev.whereType<ChainEvent>().toList();
        expect(chain.map((e) => e.n), link >= 2 ? [link] : isEmpty);
        final h = ultHit(ev, id);
        final bonus = link >= 2 ? c.constants.chain.bonusPerLink * link : 0.0;
        expect(
          h.amount,
          expectedHit(
            c,
            atk: 1000,
            pct: pct,
            def: def * (1 - ignore),
            matchup: h.matchup,
            bonus: bonus,
          ),
          reason: 'link $link',
        );
      }
    });

    test('the bonus applies to healing too (+20% at link 2)', () {
      final s = sim(
        c,
        {
          Slot.fl: snap('sigurd', atk: 1, hp: 100000000, energyGain: 20),
          Slot.fr: snap('hoplite', atk: 1, hp: 100000, energyGain: 20),
          Slot.bl: snap('priestess', atk: 1000, hp: 100000, energyGain: 20),
        },
        oneWave([enemy('minotaur')], d: 100),
        auto: false,
      );
      fillEnergy(s);
      tap(s, Slot.fl);
      step(s, 4);
      for (final u in s.squadUnits) {
        u.hp = 1; // room to heal, so the full amount shows
      }
      final ev = tap(s, Slot.bl);
      expect(castOf(ev, 'p2').chainLink, 2);
      // Priestess ult: heal ally.all 180% ATK.
      final expected =
          (1000 * 180 / 100 * (1 + c.constants.chain.bonusPerLink * 2)).floor();
      final from = ev.indexWhere((e) => e is UltCast && e.unit == 'p2');
      final to = ev.indexWhere(
        (e) => e is Attack && e.actor == 'p2' && e.kind == AttackKind.ult,
      );
      final heals = ev
          .sublist(from, to)
          .whereType<Heal>()
          .where((h) => h.source == 'p2')
          .toList();
      expect(heals.map((h) => h.target).toSet(), {'p0', 'p1', 'p2'});
      expect(heals.every((h) => h.amount == expected), isTrue);
    });

    test('the window restarts on each link', () {
      final s = fourStrikers();
      fillEnergy(s);
      tap(s, Slot.fl);
      step(s, window - 11);
      expect(castOf(tap(s, Slot.fr), 'p1').chainLink, 2);
      // 2 × (window − 10) ticks after link 1, but within the window of link 2.
      step(s, window - 11);
      expect(castOf(tap(s, Slot.bl), 'p2').chainLink, 3);
    });

    test('the chain ends when the window lapses', () {
      final s = fourStrikers();
      fillEnergy(s);
      tap(s, Slot.fl);
      step(s, window + 5);
      final ev = tap(s, Slot.fr);
      expect(castOf(ev, 'p1').chainLink, 1);
      expect(ev.whereType<ChainEvent>(), isEmpty);
    });

    test('a chain never exceeds max_links (4)', () {
      final s = fourStrikers();
      fillEnergy(s);
      for (final (slot, _, _, _) in kit) {
        tap(s, slot);
      }
      // Gilgamesh refills from one basic (20 × 20 Energy) and taps again
      // inside the window of link 4.
      final ev = <SimEvent>[];
      while (actor(s, 'p0').energy < fullEnergy) {
        ev.addAll(step(s));
      }
      ev.addAll(tap(s, Slot.fl));
      final last = ev.whereType<UltCast>().last;
      expect(last.unit, 'p0');
      expect(last.chainLink, c.constants.chain.maxLinks);
      expect(ev.whereType<ChainEvent>().last.n, c.constants.chain.maxLinks);
    });
  });

  group('auto-casts', () {
    test('the helper auto-casts and never starts or extends a chain', () {
      final s = sim(
        c,
        {Slot.fl: snap('thor', atk: 1, hp: 100000000, energyGain: 20)},
        oneWave([enemy('minotaur')], d: 250),
        auto: false,
        helper: snap('sigurd', atk: 1, hp: 100000000, energyGain: 20),
      );
      final ev = <SimEvent>[];
      var helperBeforeTap = false;
      for (var i = 0; i < 12; i++) {
        while (actor(s, 'p0').energy < fullEnergy) {
          ev.addAll(step(s));
        }
        ev.addAll(step(s, window + 5));
        final lastHelper = ev
            .whereType<UltCast>()
            .where((u) => u.unit == 'h')
            .lastOrNull;
        if (lastHelper != null && s.tick - lastHelper.tick <= window) {
          helperBeforeTap = true;
        }
        ev.addAll(tap(s, Slot.fl));
      }
      final helper = ev.whereType<UltCast>().where((u) => u.unit == 'h');
      expect(helper, isNotEmpty);
      expect(helper.every((u) => !u.manual && u.chainLink == 0), isTrue);
      expect(helperBeforeTap, isTrue, reason: 'scenario must test overlap');
      expect(
        ev
            .whereType<UltCast>()
            .where((u) => u.unit == 'p0')
            .map((u) => u.chainLink),
        everyElement(1),
      );
      expect(ev.whereType<ChainEvent>(), isEmpty);
    });
  });

  group('wave end', () {
    test('the chain resets when the wave ends', () {
      // A hoplite clears each wave; two Priestesses tap. Their heals change
      // no enemy, so the wave ends on the same tick as an untapped run.
      BattleSim make() => sim(
        c,
        {
          Slot.fl: snap('hoplite', atk: 100, hp: 100000000),
          Slot.bl: snap('priestess', atk: 1, hp: 100000000, energyGain: 20),
          Slot.br: snap('priestess', atk: 1, hp: 100000000, energyGain: 20),
        },
        oneWave([enemy('minotaur')], waves: 2),
        auto: false,
      );
      final probe = make();
      final end = runUntil(
        probe,
        (x) => x.state == SimState.transition,
      ).whereType<WaveEnd>().single.tick;
      expect(end, greaterThan(window));

      final s = make();
      final ev = <SimEvent>[];
      while (s.tick < end - 10) {
        ev.addAll(step(s));
      }
      expect(actor(s, 'p2').energy, fullEnergy);
      expect(actor(s, 'p3').energy, fullEnergy);
      final a = tap(s, Slot.bl);
      final aTick = castOf(a, 'p2').tick;
      ev.addAll(a);
      while (s.waveIndex == 0 || s.state != SimState.running) {
        ev.addAll(step(s));
      }
      expect(ev.whereType<WaveEnd>().single.tick, end);
      final b = tap(s, Slot.br);
      final cast = castOf(b, 'p3');
      expect(cast.tick - aTick, lessThanOrEqualTo(window));
      expect(cast.chainLink, 1);
      expect(b.whereType<ChainEvent>(), isEmpty);
    });
  });
}

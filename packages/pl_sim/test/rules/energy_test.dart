// C7 §3 Energy: +20/+10/+10 × gain, silence, carry-over between waves,
// start-of-run effects, auto-ult rules (combat-balance §3.4–§3.5, C2 §6.4).
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
// StatusInst isn't exported; tests inject a silence directly because no
// enemy in the launch data silences the squad.
import 'package:pl_sim/src/actor.dart' show StatusInst;
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  group('gains × Energy gain', () {
    test('+10 × gain when hit, +20 × gain per landed basic; stops at 100', () {
      final s = sim(
        c,
        {Slot.fl: snap('hoplite', atk: 1, hp: 100000000, energyGain: 1.5)},
        oneWave([enemy('minotaur')], d: 100),
        auto: false,
      );
      final ev = step(s, 600);
      final hit = (c.constants.energy.hitTaken * 1.5).toInt();
      final basic = (c.constants.energy.basicHit * 1.5).toInt();
      final values = ev
          .whereType<EnergyChanged>()
          .where((e) => e.unit == 'p0')
          .map((e) => e.value)
          .toList();
      final deltas = energyDeltas(ev, 'p0');
      // Every gain below the cap is exactly one of the two event sizes.
      final uncapped = [
        for (var i = 0; i < deltas.length; i++)
          if (values[i] < 100) deltas[i],
      ];
      expect(uncapped, containsAll([hit, basic]));
      expect(uncapped.every((d) => d == hit || d == basic), isTrue);
      expect(values.last, 100);
      expect(s.squadUnits.single.energy, fullEnergy);
    });

    test('+10 × gain per kill (then +20 × gain for the landed basic)', () {
      final s = sim(
        c,
        {Slot.fl: snap('sigurd', atk: 100000, energyGain: 1.5)},
        oneWave([enemy('minotaur'), enemy('minotaur', pos: 2)]),
        auto: false,
      );
      final ev = runUntil(s, (x) => x.enemies.any((e) => !e.alive));
      final kill = ev.whereType<Death>().first;
      final inTick = ev.where((e) => e.tick == kill.tick).toList();
      final before = ev
          .where((e) => e.tick < kill.tick)
          .whereType<EnergyChanged>()
          .where((e) => e.unit == 'p0')
          .lastOrNull;
      final d = energyDeltas(inTick, 'p0', from: before?.value ?? 0);
      expect(d, [
        (c.constants.energy.kill * 1.5).toInt(),
        (c.constants.energy.basicHit * 1.5).toInt(),
      ]);
    });
  });

  group('silence and control block gain', () {
    test('silence: no Energy gain while it lasts', () {
      final s = sim(
        c,
        {Slot.fl: snap('sigurd', atk: 1, hp: 100000000)},
        oneWave([enemy('minotaur')], d: 100),
        auto: false,
      );
      step(s, 10);
      final p0 = s.squadUnits.single;
      p0.statuses.add(
        StatusInst(kind: 'silence', remaining: 100, appliedTick: s.tick),
      );
      final start = p0.energy;
      final during = step(s, 95);
      expect(
        during.whereType<Attack>().where((a) => a.actor == 'p0'),
        isNotEmpty,
      );
      expect(
        during.whereType<EnergyChanged>().where((e) => e.unit == 'p0'),
        isEmpty,
      );
      expect(p0.energy, start);
      final after = step(s, 80);
      expect(
        after.whereType<EnergyChanged>().where((e) => e.unit == 'p0'),
        isNotEmpty,
      );
    });

    test('stun: no Energy gain while stunned (Bull of Heaven charge)', () {
      final stage = StageSpec(
        id: 'raid_test',
        mode: StageMode.raid,
        chapter: 2,
        waves: const [
          WaveDef(
            wave: 1,
            slots: [WaveSlot(boss: 'bull_heaven', row: 'front', pos: 2)],
          ),
        ],
        raidDurationS: 90,
      );
      final s = BattleSim(
        content: c,
        squad: SquadSnapshot(
          units: {
            Slot.fl: snap('hoplite', atk: 1, hp: 1000000000, energyGain: 0.2),
          },
        ),
        stage: stage,
        seed: const U64(0, 1),
      );
      final ev = runUntil(
        s,
        (x) => x.squadUnits.single.statuses.any((st) => st.kind == 'stun'),
      );
      final stun = ev.whereType<StatusApplied>().lastWhere(
        (e) => e.status == 'stun' && e.target == 'p0',
      );
      expect(s.squadUnits.single.energy, lessThan(fullEnergy));
      final during = step(s, stun.ticks - 2);
      expect(
        during.whereType<Hit>().where((h) => h.target == 'p0' && !h.dot),
        isNotEmpty,
      );
      expect(
        during.whereType<EnergyChanged>().where((e) => e.unit == 'p0'),
        isEmpty,
      );
      expect(during.whereType<Attack>().where((a) => a.actor == 'p0'), isEmpty);
    });
  });

  group('runs and waves', () {
    test('a run starts at 0 Energy', () {
      final s = sim(c, {
        Slot.fl: snap('sigurd'),
        Slot.fr: snap('hoplite'),
      }, oneWave([enemy('minotaur')]));
      expect(s.squadUnits.every((u) => u.energy == 0), isTrue);
    });

    test('Energy carries over between waves; run_start fires once', () {
      // Odysseus: allies start the run with +20 Energy (run_start).
      final s = sim(c, {
        Slot.fl: snap('sigurd', atk: 3000, hp: 100000000, energyGain: 0.5),
        Slot.fr: snap('odysseus', atk: 1, hp: 100000000, energyGain: 0.5),
      }, oneWave([enemy('minotaur')], d: 20, waves: 2));
      expect(s.squadUnits.every((u) => u.energy == 2000), isTrue);
      final ev = runUntil(s, (x) => x.waveIndex == 1);
      final end = ev.whereType<WaveEnd>().single;
      final start2 = ev.whereType<WaveStart>().last;
      expect(start2.wave, 2);
      expect(
        ev.whereType<EnergyChanged>().where(
          (e) => e.tick >= end.tick && e.tick <= start2.tick,
        ),
        isEmpty,
      );
      for (final u in s.squadUnits) {
        final last = ev
            .whereType<EnergyChanged>()
            .where((e) => e.unit == u.id && e.tick < end.tick)
            .lastOrNull;
        expect(u.energy, greaterThan(0));
        expect(u.energy ~/ 100, last?.value ?? 20);
      }
    });

    test('Blessing energy_start: flat, never scaled by Attunement', () {
      // Oracle's Sight: energy_start 50 (scales: false).
      final s = sim(c, {
        Slot.fl: snap('sigurd', blessing: 'oracles_sight', blessingScale: 1.5),
      }, oneWave([enemy('minotaur')]));
      final n = c.blessingById['oracles_sight']!.effects
          .firstWhere((e) => e.type == EffectType.energyStart)
          .n!;
      expect(s.squadUnits.single.energy, (n * 100).round());
    });
  });

  group('auto-ultimate rules', () {
    test('a non-healer casts on the tick it reaches 100', () {
      final s = sim(c, {
        Slot.fl: snap('sigurd', atk: 1, hp: 100000000, energyGain: 5),
      }, oneWave([enemy('minotaur')], d: 100));
      final ev = runUntil(s, (x) => x.tick > 300);
      final ready = ev.whereType<UltReady>().first.tick;
      expect(
        ev.whereType<UltCast>().first.tick,
        inInclusiveRange(ready, ready + 1),
      );
    });

    test('a healer at full squad HP waits exactly 5 s', () {
      final s = sim(c, {
        Slot.bl: snap('priestess', energyGain: 20, hp: 100000000, atk: 1),
      }, oneWave([enemy('minotaur', row: 'back')], d: 0));
      final ev = runUntil(s, (x) => x.tick > 400);
      final ready = ev.whereType<UltReady>().first.tick;
      final cast = ev.whereType<UltCast>().first.tick;
      expect(cast - ready, (c.constants.autoUlt.healerMaxWaitS * 20).round());
    });

    test('a healer casts as soon as an ally is below 60% HP', () {
      final s = sim(c, {
        Slot.fl: snap('hoplite', atk: 1, hp: 300),
        Slot.bl: snap('priestess', energyGain: 3, hp: 100000000, atk: 1),
      }, oneWave([enemy('minotaur')], d: 60));
      final healer = actor(s, 'p2');
      final th = c.constants.autoUlt.healerHpThreshold;
      int? readyAt;
      for (var i = 0; i < 400; i++) {
        final low = s.players.any((p) => p.alive && p.hp < s.maxHpOf(p) * th);
        final ready = healer.energy >= fullEnergy;
        final ev = step(s);
        if (ready) readyAt ??= s.tick - 1;
        final cast = ev.whereType<UltCast>().any((u) => u.unit == 'p2');
        if (ready && low) {
          expect(cast, isTrue, reason: 'ally below 60% at tick ${s.tick - 1}');
          expect(s.tick - 1 - readyAt!, lessThan(100));
          return;
        }
        if (ready) expect(cast, isFalse);
      }
      fail('the ally never dropped below 60% while the healer was ready');
    });
  });
}

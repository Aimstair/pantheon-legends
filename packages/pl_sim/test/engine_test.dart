// C7 §3: combat engine rules (damage pipeline, statuses, energy, chain,
// auto-ult, waves, revive, determinism).
import 'dart:math' as math;

import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import 'support.dart';

int enemyStat(double base, double d) => (base * math.pow(1.024, d)).floor();

Hit firstHitBy(List<SimEvent> ev, String src) => ev.whereType<Hit>().firstWhere(
  (h) => h.source == src && !h.dodged && !h.dot,
);

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  group('damage pipeline (combat §3.2)', () {
    test('raw × mitigation, floored (neutral element, no crit)', () {
      // Sigurd (storm) basic 115% vs Minotaur (storm) at D 100.
      final s = sim(c, {
        Slot.fl: snap('sigurd', atk: 1000),
      }, oneWave([enemy('minotaur')], d: 100));
      final ev = runUntil(s, (x) => x.tick > 40);
      final def = enemyStat(30, 100);
      final mit = 1 / (1 + def / (2.5 * 1000));
      expect(firstHitBy(ev, 'p0').amount, (1000 * 1.15 * mit).floor());
    });

    test('element advantage ×1.25 and disadvantage ×0.85', () {
      final adv = sim(c, {
        Slot.fl: snap('hoplite', atk: 1000, critDmg: 1.0),
      }, oneWave([enemy('minotaur')], d: 100));
      final def = enemyStat(30, 100);
      final mit = 1 / (1 + def / 2500);
      final h = firstHitBy(runUntil(adv, (x) => x.tick > 40), 'p0');
      expect(h.matchup, Matchup.advantage);
      expect(h.amount, (1000 * 0.9 * mit * 1.25).floor());

      final dis = sim(c, {
        Slot.fl: snap('hoplite', atk: 1000),
      }, oneWave([enemy('draugr')], d: 100, chapter: 2));
      final h2 = firstHitBy(runUntil(dis, (x) => x.tick > 40), 'p0');
      expect(h2.matchup, Matchup.disadvantage);
      expect(h2.amount, (1000 * 0.9 * mit * 0.85).floor());
    });

    test('mitigation floor 0.20 and minimum hit 1', () {
      final s = sim(c, {
        Slot.fl: snap('sigurd', atk: 10, hp: 1000000000),
      }, oneWave([enemy('minotaur')], d: 250));
      final h = firstHitBy(runUntil(s, (x) => x.tick > 40), 'p0');
      expect(h.amount, math.max(1, (10 * 1.15 * 0.2).floor()));
    });

    test('crit uses CRIT DMG; element advantage adds +10% CRIT', () {
      final s = sim(c, {
        Slot.fl: snap('hoplite', atk: 1000, crit: 0.95, critDmg: 2.0),
      }, oneWave([enemy('minotaur')], d: 150));
      final ev = runUntil(s, (x) => x.tick > 200);
      final hits = ev.whereType<Hit>().where((h) => h.source == 'p0').toList();
      expect(hits, isNotEmpty);
      // 95% + 10% element bonus caps at 100%: every hit crits.
      expect(hits.every((h) => h.crit), isTrue);
    });

    test('dodge only against single-target hits', () {
      // Harpy (Skirmisher) has 10% dodge.
      final s = sim(
        c,
        {Slot.fl: snap('loki', atk: 50, hp: 10000000)},
        oneWave([for (var p = 1; p <= 3; p++) enemy('harpy', pos: p)], d: 200),
        auto: true,
      );
      final ev = runUntil(s, (x) => x.tick > 4000);
      final dodged = ev.whereType<Hit>().where((h) => h.dodged).toList();
      expect(dodged, isNotEmpty);
      final pending = <Hit>[];
      for (final e in ev) {
        if (e is Hit) pending.add(e);
        if (e is Attack) {
          if (e.kind == AttackKind.ult) {
            expect(pending.where((h) => h.dodged), isEmpty);
          }
          pending.clear();
        }
      }
    });

    test('enemies never crit (combat.enemy_crit = 0)', () {
      final s = sim(c, {
        Slot.fl: snap('hoplite', hp: 10000000),
      }, oneWave([enemy('minotaur')], d: 50));
      final ev = runUntil(s, (x) => x.tick > 2000);
      expect(
        ev.whereType<Hit>().where((h) => h.source.startsWith('e') && h.crit),
        isEmpty,
      );
    });
  });

  group('shields and statuses (combat §3.3, §6)', () {
    test('shields absorb before HP', () {
      final s = sim(c, {
        Slot.fl: snap('hoplite', hp: 100000, energyGain: 5),
      }, oneWave([enemy('minotaur'), enemy('minotaur', pos: 2)], d: 60));
      final ev = runUntil(s, (x) => x.tick > 1200);
      expect(ev.whereType<ShieldGained>(), isNotEmpty);
      expect(
        ev.whereType<Hit>().any(
          (h) => h.target == 'p0' && h.shieldAbsorbed > 0,
        ),
        isTrue,
      );
    });

    test('taunt pulls enemy single-target attacks', () {
      final s = sim(c, {
        Slot.fl: snap('shieldmaiden', hp: 10000000, atk: 1),
        Slot.bl: snap('enkidu', hp: 10000000, atk: 1, energyGain: 10),
      }, oneWave([enemy('satyr_piper', row: 'back')], d: 80));
      final ev = runUntil(s, (x) => x.tick > 1500);
      final taunt = ev.whereType<StatusApplied>().firstWhere(
        (e) => e.status == 'taunt',
      );
      final during = ev.whereType<Hit>().where(
        (h) =>
            h.source == 'e3' &&
            h.tick > taunt.tick &&
            h.tick < taunt.tick + taunt.ticks,
      );
      expect(during, isNotEmpty);
      expect(during.every((h) => h.target == taunt.target), isTrue);
    });

    test('Mark: the Völva marks the highest-ATK enemy at wave start', () {
      final s = sim(c, {
        Slot.fl: snap('volva'),
      }, oneWave([enemy('minotaur'), enemy('cyclops', pos: 2)], d: 10));
      final ev = runUntil(s, (x) => x.tick > 2);
      final m = ev
          .whereType<StatusApplied>()
          .where((e) => e.status == 'mark')
          .toList();
      expect(m.length, 1);
      expect(m.single.target, 'e1'); // Cyclops (Brute) has the higher ATK
    });

    test('Mark: +15% damage taken', () {
      final base = sim(c, {
        Slot.fl: snap('sigurd', atk: 1000),
      }, oneWave([enemy('minotaur')], d: 100));
      final plain = firstHitBy(runUntil(base, (x) => x.tick > 40), 'p0').amount;
      final marked = sim(c, {
        Slot.fl: snap('sigurd', atk: 1000),
        Slot.bl: snap('volva', atk: 1),
      }, oneWave([enemy('minotaur')], d: 100));
      final h = firstHitBy(runUntil(marked, (x) => x.tick > 40), 'p0').amount;
      expect(h, greaterThan(plain));
      expect(h, closeTo(plain * 1.15, 2));
    });

    test('stun: bosses get half duration', () {
      final s = sim(c, {
        Slot.fl: snap('shieldmaiden', energyGain: 50, hp: 1000000),
      }, oneWave([boss('medusa')], d: 10));
      final ev = runUntil(s, (x) => x.tick > 400);
      final stun = ev.whereType<StatusApplied>().firstWhere(
        (e) => e.status == 'stun',
      );
      expect(stun.ticks, 10); // 1 s × 0.5 = 10 ticks
    });

    test('burn and poison tick every second; poison ramps', () {
      final s = sim(c, {
        Slot.fl: snap('apep', atk: 1000, hp: 1000000),
      }, oneWave([enemy('cyclops')], d: 120));
      final ev = runUntil(s, (x) => x.tick > 200);
      final dots = ev.whereType<Hit>().where((h) => h.dot).toList();
      expect(dots.length, greaterThanOrEqualTo(2));
      expect(dots[1].amount, greaterThan(dots[0].amount)); // +10%/s ramp
    });

    test('silence blocks Energy gain', () {
      final s = sim(c, {
        Slot.fl: snap('setne', energyGain: 10, hp: 10000000),
      }, oneWave([enemy('minotaur')], d: 150));
      final ev = runUntil(s, (x) => x.tick > 800);
      expect(
        ev.whereType<StatusApplied>().any((e) => e.status == 'silence'),
        isTrue,
      );
    });
  });

  group('energy (combat §3.4)', () {
    test('+20 × Energy gain for a landed basic attack', () {
      final s = sim(c, {
        Slot.bl: snap('zeus', energyGain: 1.15),
      }, oneWave([enemy('minotaur', row: 'back')], d: 100));
      final ev = runUntil(s, (x) => x.tick > 60);
      var prev = 0;
      final deltas = <int>[];
      for (final e in ev.whereType<EnergyChanged>().where(
        (e) => e.unit == 'p2',
      )) {
        deltas.add(e.value - prev);
        prev = e.value;
      }
      expect(deltas, contains(23)); // 20 x 1.15
    });

    test('+10 when hit; ultimate ready at 100 and resets to 0', () {
      final s = sim(
        c,
        {Slot.fl: snap('hoplite', hp: 10000000, atk: 1)},
        oneWave([enemy('minotaur')], d: 120),
        auto: false,
      );
      final ev = runUntil(s, (x) => x.tick > 3000);
      expect(ev.whereType<UltReady>(), isNotEmpty);
      expect(ev.whereType<UltCast>(), isEmpty); // auto off
      s.tapUltimate(Slot.fl);
      final ev2 = runUntil(s, (x) => x.tick > 3002);
      expect(ev2.whereType<UltCast>().single.manual, isTrue);
      expect(ev2.whereType<EnergyChanged>().any((e) => e.value == 0), isTrue);
    });

    test('Odysseus: allies start the run with +20 Energy', () {
      final s = sim(c, {
        Slot.fl: snap('odysseus'),
        Slot.fr: snap('sigurd'),
      }, oneWave([enemy('minotaur')], d: 0));
      runUntil(s, (x) => x.tick >= 1);
      expect(s.squadUnits.every((u) => u.energy >= 2000), isTrue);
    });

    test('auto-ult: a healer waits for an ally below 60% or 5 s', () {
      final s = sim(c, {
        Slot.bl: snap('priestess', energyGain: 20, hp: 1000000, atk: 1),
      }, oneWave([enemy('minotaur', row: 'back')], d: 0));
      final ev = runUntil(s, (x) => x.tick > 600);
      final ready = ev.whereType<UltReady>().first.tick;
      final cast = ev.whereType<UltCast>().first.tick;
      expect(cast - ready, greaterThanOrEqualTo(100)); // 5 s at full HP
    });
  });

  group('Pantheon Chain (combat §3.5)', () {
    test('a manual ult within 2 s links; link 2 gets +20%', () {
      final s = sim(
        c,
        {
          Slot.fl: snap('thor', energyGain: 20, hp: 10000000),
          Slot.fr: snap('sigurd', energyGain: 20, hp: 10000000),
        },
        oneWave([enemy('cyclops'), enemy('cyclops', pos: 2)], d: 150),
        auto: false,
      );
      runUntil(
        s,
        (x) => x.squadUnits.every((u) => u.energy >= 10000),
        maxTicks: 4000,
      );
      s.tapUltimate(Slot.fl);
      runUntil(s, (x) => false, maxTicks: 10);
      s.tapUltimate(Slot.fr);
      final ev = runUntil(s, (x) => false, maxTicks: 5);
      expect(ev.whereType<ChainEvent>().single.n, 2);
      expect(ev.whereType<UltCast>().single.chainLink, 2);
    });

    test('auto-casts never link', () {
      final s = sim(c, {
        Slot.fl: snap('thor', energyGain: 20, hp: 10000000),
        Slot.fr: snap('sigurd', energyGain: 20, hp: 10000000),
      }, oneWave([enemy('cyclops'), enemy('cyclops', pos: 2)], d: 150));
      final ev = runUntil(s, (x) => x.tick > 2000);
      expect(ev.whereType<ChainEvent>(), isEmpty);
      expect(ev.whereType<UltCast>().every((u) => u.chainLink == 0), isTrue);
    });
  });

  group('waves and runs (combat §3.6, C2 §5)', () {
    test('HP carries over; living units heal 10% between waves', () {
      final s = sim(c, {
        Slot.fl: snap('hoplite', hp: 5000, atk: 3000),
      }, oneWave([enemy('minotaur')], d: 40, waves: 2));
      final ev = runUntil(s, (x) => x.waveIndex == 1);
      final end = ev.whereType<WaveEnd>().first;
      final heals = ev.whereType<Heal>().where((h) => h.tick == end.tick);
      expect(heals.every((h) => h.amount <= 500), isTrue);
    });

    test('wipe pauses; revive brings all back at 50% HP and 50 Energy', () {
      final s = sim(c, {
        Slot.fl: snap('hoplite', hp: 100, atk: 1),
      }, oneWave([enemy('cyclops')], d: 100));
      runUntil(s, (x) => x.state == SimState.wiped);
      expect(s.state, SimState.wiped);
      s.revive();
      final u = s.squadUnits.single;
      expect(u.alive, isTrue);
      expect(u.hp, 50);
      expect(u.energy, 5000);
      expect(s.state, SimState.running);
    });

    test('Raid ends on its timer', () {
      final stage = StageSpec(
        id: 'raid_1',
        mode: StageMode.raid,
        chapter: 2,
        waves: const [
          WaveDef(
            wave: 1,
            slots: [WaveSlot(boss: 'typhon', row: 'front', pos: 2)],
          ),
        ],
        raidDurationS: 90,
      );
      final s = BattleSim(
        content: c,
        squad: SquadSnapshot(units: {Slot.fl: snap('athena', hp: 100000000)}),
        stage: stage,
        seed: const U64(0, 1),
      );
      final r = s.runToEnd();
      expect(r.outcome, RunOutcome.timeout);
      expect(r.ticks, 1800);
      expect(r.totalDamage, greaterThan(0));
    });
  });

  group('determinism (C2 §1)', () {
    test('same seed, squad and stage give the same result', () {
      RunResult run(int seed) => BattleSim(
        content: c,
        squad: SquadSnapshot(
          units: {
            Slot.fl: snap('heracles', atk: 300, hp: 6000, crit: 0.2),
            Slot.fr: snap('athena', atk: 250, hp: 9000, def: 300),
            Slot.bl: snap('zeus', atk: 400, hp: 4000, crit: 0.1),
            Slot.br: snap('priestess', atk: 200, hp: 4000),
          },
        ),
        stage: StageSpec.story(c, 1, 5),
        seed: U64(0, seed),
      ).runToEnd();
      for (final seed in [1, 2, 3]) {
        expect(run(seed), run(seed));
      }
      expect(run(1) == run(2), isFalse);
    });

    test('a replay of the input log gives the same RunEnd', () {
      BattleSim make() => BattleSim(
        content: c,
        squad: SquadSnapshot(
          units: {
            Slot.fl: snap('thor', atk: 300, hp: 6000),
            Slot.fr: snap('zeus', atk: 300, hp: 6000),
          },
        ),
        stage: StageSpec.story(c, 1, 2),
        seed: const U64(1, 99),
        auto: false,
      );
      final a = make();
      var k = 0;
      while (a.result == null && a.tick < 50000) {
        a.advance(const Duration(milliseconds: 16 * 3));
        if (++k % 25 == 0) a.tapUltimate(k.isEven ? Slot.fl : Slot.fr);
        if (a.state == SimState.wiped) a.endRun();
      }
      final b = make();
      final log = List.of(a.inputLog);
      var i = 0;
      while (b.result == null && b.tick < 50000) {
        while (i < log.length && log[i].$1 == b.tick) {
          b.tapUltimate(log[i].$2);
          i++;
        }
        b.advance(const Duration(milliseconds: 50));
        if (b.state == SimState.wiped) b.endRun();
      }
      expect(b.result, a.result);
    });

    test('battle speed and frame size never change results', () {
      RunResult run(int frameMs) {
        final s = BattleSim(
          content: c,
          squad: SquadSnapshot(
            units: {Slot.fl: snap('heracles', atk: 300, hp: 8000)},
          ),
          stage: StageSpec.story(c, 1, 1),
          seed: const U64(0, 5),
        );
        while (s.result == null) {
          s.advance(Duration(milliseconds: frameMs));
          if (s.state == SimState.wiped) s.endRun();
        }
        return s.result!;
      }

      expect(run(16), run(50));
      expect(run(16 * 3), run(50));
    });
  });
}

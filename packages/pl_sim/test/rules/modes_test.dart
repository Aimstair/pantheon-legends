// C7 §3: Infinite generation (C2 §5, stages.json `infinite`) and Legend
// Stage specs (GDD §9.2, stages.json `legend`).
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '../support.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  group('Infinite waves (stages.json infinite)', () {
    test('D climbs d_per_wave per wave from d_start', () {
      final g = InfiniteGen(c, 1);
      final ch = c.stages.infinite.perChapter[1]!;
      expect(g.d(1), ch.dStart.toDouble());
      expect(g.d(101), ch.dStart + ch.dPerWave * 100);
      // Matches the C3 formula 40 × chapter + 0.5 × (wave − 1).
      final f = c.stages.dFormulas.infinite;
      expect(g.d(37), f.chapter * 1 + f.wave * 36);
      expect(InfiniteGen(c, 2).d(1), f.chapter * 2);
    });

    test('wave size follows the wave_size ranges', () {
      final g = InfiniteGen(c, 1);
      final ws = c.stages.infinite.waveSize;
      expect(g.size(1), ws['1-19']);
      expect(g.size(19), ws['1-19']);
      expect(g.size(20), ws['20-99']);
      expect(g.size(99), ws['20-99']);
      expect(g.size(100), ws['100+']);
      expect(g.size(1234), ws['100+']);
      final rng = Rng.fromInt(5);
      expect(g.wave(1, rng).slots.length, ws['1-19']);
      expect(g.wave(21, rng).slots.length, ws['20-99']);
      expect(g.wave(101, rng).slots.length, ws['100+']);
    });

    test('every boss_every-th wave is the boss at front pos 2 plus adds', () {
      final g = InfiniteGen(c, 1);
      final ch = c.stages.infinite.perChapter[1]!;
      final w = g.wave(ch.bossEvery, Rng.fromInt(1));
      final bosses = w.slots.where((s) => s.boss != null).toList();
      expect(bosses.single.boss, isIn(ch.bossPool));
      expect(bosses.single.row, 'front');
      expect(bosses.single.pos, 2);
      expect(
        w.slots.where((s) => s.enemy != null).length,
        c.stages.infinite.bossWave.adds,
      );
      expect(g.isBossWave(ch.bossEvery * 3), isTrue);
      expect(g.isBossWave(ch.bossEvery * 3 + 1), isFalse);
    });

    test('regular enemies come from the chapter list, no Elite before '
        'from_wave', () {
      final g = InfiniteGen(c, 1);
      final ch = c.stages.infinite.perChapter[1]!;
      final from = c.stages.infinite.eliteChance.fromWave;
      final rng = Rng.fromInt(9);
      for (var n = 1; n < from; n++) {
        final w = g.wave(n, rng);
        for (final s in w.slots) {
          expect(s.enemy, isIn(ch.enemies));
          expect(s.elite ?? false, isFalse);
        }
      }
    });

    test('Elite chance from from_wave matches elite_chance.chance', () {
      final g = InfiniteGen(c, 1);
      final e = c.stages.infinite.eliteChance;
      final rng = Rng.fromInt(42);
      var elites = 0;
      var n = 0;
      for (var w = e.fromWave; n < 4000; w++) {
        if (g.isBossWave(w)) continue;
        n++;
        final wave = g.wave(w, rng);
        final el = wave.slots.where((s) => s.elite ?? false).toList();
        expect(el.length, lessThanOrEqualTo(1));
        if (el.isNotEmpty) {
          elites++;
          expect(el.single.eliteSkill, isIn(c.enemies.eliteSkills.keys));
        }
      }
      expect(elites / n, closeTo(e.chance, 0.03));
    });

    test('placement: preferred row, lanes top, bottom, middle, overflow', () {
      final g = InfiniteGen(c, 1);
      for (final n in [1, 25, 150]) {
        final w = g.wave(n, Rng.fromInt(3));
        final seen = <String>{};
        for (final s in w.slots) {
          expect(s.pos, inInclusiveRange(1, 3));
          expect(seen.add('${s.row}${s.pos}'), isTrue, reason: 'slot reused');
        }
      }
      // Wave 1 (4 enemies): three front-row archetypes fill 1, 3, 2 and the
      // back-row one goes to the back.
      final w1 = g.wave(1, Rng.fromInt(3));
      for (final s in w1.slots) {
        final arch = c.enemyById[s.enemy]!.archetype;
        final pref = c.enemies.archetypes[arch]!.row;
        expect(s.row, pref);
      }
    });

    test('a run is reproducible from its seed and never ends on a win', () {
      RunResult run() {
        final s = BattleSim(
          content: c,
          squad: SquadSnapshot(
            units: {
              Slot.fl: snap('hoplite', hp: 2000000, atk: 300000),
              Slot.fr: snap('heracles', hp: 2000000, atk: 300000),
            },
          ),
          stage: StageSpec.infinite(c, 1),
          seed: battleSeed('p', 'infinite', 'infinite_1', 0),
        );
        expect(s.stage.isEndless, isTrue);
        expect(s.wavesTotal, 0);
        return s.runToEnd(maxTicks: 20 * 60 * 30);
      }

      final a = run();
      final b = run();
      // Strong squad: keeps clearing until the tick limit, no win.
      expect(a.outcome, RunOutcome.abandoned);
      expect(a.wavesCleared, greaterThan(10));
      expect(b.wavesCleared, a.wavesCleared);
      expect(b.kills, a.kills);
      expect(a.kills['boss'], greaterThanOrEqualTo(1));
    });

    test('a wipe ends the run with the waves cleared so far', () {
      final s = BattleSim(
        content: c,
        squad: SquadSnapshot(
          units: {Slot.fl: snap('hoplite', hp: 2000, atk: 400)},
        ),
        stage: StageSpec.infinite(c, 1),
        seed: battleSeed('p', 'infinite', 'infinite_1', 1),
      );
      final r = s.runToEnd();
      expect(r.outcome, RunOutcome.wipe);
      expect(r.wavesCleared, s.waveIndex);
      expect(s.currentWave.wave, s.waveIndex + 1);
    });

    test('the first wave spawns at the wave-1 D and size', () {
      final s = BattleSim(
        content: c,
        squad: SquadSnapshot(
          units: {Slot.fl: snap('hoplite', hp: 900000000, atk: 1)},
        ),
        stage: StageSpec.infinite(c, 1),
        seed: U64(0, 1),
      );
      expect(s.currentWave.d, InfiniteGen(c, 1).d(1));
      expect(s.enemies.length, c.stages.infinite.waveSize['1-19']);
    });
  });

  group('Legend Stages (stages.json legend)', () {
    test('10 waves at the stage D, Elite act boss on wave 10', () {
      final l = c.stages.legend.stages.firstWhere(
        (x) => x.id == 'legend_thermopylae_1',
      );
      final s = StageSpec.legend(c, l.id);
      expect(s.mode, StageMode.legend);
      expect(s.chapter, l.chapter);
      expect(s.waves.length, 10);
      for (final w in s.waves) {
        expect(w.d, l.d);
      }
      final last = s.waves.last.slots;
      expect(last.any((x) => (x.elite ?? false) && (x.actBoss ?? false)), true);
      expect(s.rules.frontRowOnly, isFalse);
    });

    test('Legend D follows 40 × (chapter − 1) + offset + stage × 4', () {
      final f = c.stages.dFormulas.legend;
      for (final l in c.stages.legend.stages) {
        expect(l.d, f.chapter * (l.chapter - 1) + f.offset + f.stage * l.stage);
      }
    });

    test('Thermopylae twist: player hits only the enemy front row', () {
      final s = StageSpec.legend(c, 'legend_thermopylae_3');
      expect(s.twist?.id, 'front_only_damage');
      expect(s.rules.frontRowOnly, isTrue);
      // A back-row targeter (Odysseus-style "back_row") still hits the front
      // while it lives. Use a one-wave copy with a front and a back enemy.
      final stage = StageSpec(
        id: 't',
        mode: StageMode.legend,
        chapter: 1,
        waves: [
          WaveDef(
            wave: 1,
            d: 0,
            slots: [
              enemy('minotaur'),
              enemy('satyr_piper', row: 'back'),
            ],
          ),
        ],
        rules: s.rules,
      );
      final b = sim(c, {Slot.fl: snap('medjay', atk: 10)}, stage);
      final ev = runUntil(b, (x) => x.tick > 200);
      final hits = ev.whereType<Hit>().where((h) => h.source == 'p0');
      expect(hits, isNotEmpty);
      expect(hits.every((h) => h.target == 'e0'), isTrue);

      // Control: without the twist Medjay's lowest-HP basic picks the back
      // row's Satyr Piper.
      final free = StageSpec(
        id: 't',
        mode: StageMode.legend,
        chapter: 1,
        waves: stage.waves,
      );
      final b2 = sim(c, {Slot.fl: snap('medjay', atk: 10)}, free);
      final ev2 = runUntil(b2, (x) => x.tick > 200);
      expect(
        ev2.whereType<Hit>().where((h) => h.source == 'p0').first.target,
        'e3',
      );
    });

    test('Nemea twist: an Elite leads every wave', () {
      final s = StageSpec.legend(c, 'legend_nemea_3');
      expect(s.twist?.id, 'boss_rush');
      for (final w in s.waves) {
        expect(w.slots.where((x) => x.elite ?? false).length, 1);
      }
      final plain = StageSpec.legend(c, 'legend_nemea_1');
      expect(
        plain.waves
            .take(9)
            .every((w) => w.slots.every((x) => !(x.elite ?? false))),
        isTrue,
      );
    });

    test('unknown stage throws', () {
      expect(() => StageSpec.legend(c, 'nope'), throwsArgumentError);
      expect(() => StageSpec.infinite(c, 9), throwsArgumentError);
    });
  });
}

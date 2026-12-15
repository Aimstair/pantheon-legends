// Shared helpers for the boss, Elite and scripted-handler tests (C7 §3).
import 'dart:math' as math;

import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '../support.dart';

/// Effectively unkillable HP for squad dummies.
const int bigHp = 1000000000;

/// Seconds to ticks (C2 §2).
int ticks(num s) => (s * 1000 / BattleSim.tickMs).round();

/// A squad unit that barely fights: ATK 1, no Energy, huge HP, so the boss
/// lives and no ultimate interferes with its timers.
UnitSnapshot dummy(String id, {int atk = 1, double energyGain = 0}) =>
    snap(id, atk: atk, hp: bigHp, energyGain: energyGain);

/// Four dummies of [id] in FL, FR, BL, BR.
Map<Slot, UnitSnapshot> dummySquad(String id) => {
  for (final s in [Slot.fl, Slot.fr, Slot.bl, Slot.br]) s: dummy(id),
};

BossMechanic mechanic(Content c, String boss, String id) =>
    c.bossById[boss]!.mechanics.firstWhere((m) => m.id == id);

Actor bossOf(BattleSim s) => s.enemies.firstWhere((e) => e.isBossLike);

/// Runs until tick [n] (or the run ends).
List<SimEvent> runTo(BattleSim s, int n) => runUntil(s, (x) => x.tick >= n);

List<MechanicFire> fires(List<SimEvent> ev, String id) =>
    ev.whereType<MechanicFire>().where((e) => e.mechanicId == id).toList();

List<MechanicWarn> warns(List<SimEvent> ev, String id) =>
    ev.whereType<MechanicWarn>().where((e) => e.mechanicId == id).toList();

/// Sets [a]'s HP to exactly [frac] of max HP (not yet "below"), so the next
/// point of damage crosses an `at_hp_below` threshold through the normal
/// damage path.
void primeHp(BattleSim s, Actor a, double frac) {
  a.hp = (s.maxHpOf(a) * frac).ceil();
}

/// Story boss stats (combat §11.5): Grunt template × boss multiplier ×
/// the boss's own ATK tweak (owner Q57, traded against its SPD) ×
/// chapter tweak × growth^D, floored. Same order as the engine.
int bossAtk(Content c, double d, {required String boss, int chapter = 1}) {
  final g = c.enemies.archetypes['grunt']!;
  final tweak = c.enemies.chapterTweak[chapter] ?? 1.0;
  return (g.atk *
          c.bosses.template.atkXGrunt *
          (1 + (c.bossById[boss]!.statTweak['atk'] ?? 0)) *
          tweak *
          math.pow(c.constants.enemyGrowth, d))
      .floor();
}

int bossDef(Content c, double d, {int chapter = 1}) {
  final g = c.enemies.archetypes['grunt']!;
  final tweak = c.enemies.chapterTweak[chapter] ?? 1.0;
  return (g.def *
          c.bosses.template.defXGrunt *
          tweak *
          math.pow(c.constants.enemyGrowth, d))
      .floor();
}

/// Asserts a timed mechanic: first fire after [everyS], then every [everyS],
/// each preceded by a [warnS] warning (C7 §3 "timing, warning 2 s before").
void expectTimed(
  List<SimEvent> ev,
  String id, {
  required num everyS,
  required num warnS,
  int minFires = 2,
}) {
  final f = fires(ev, id);
  final w = warns(ev, id);
  expect(f.length, greaterThanOrEqualTo(minFires), reason: '$id fires');
  // The tick that completes `everyS` seconds is tick everyS×20 − 1.
  expect(f.first.tick, inInclusiveRange(ticks(everyS) - 1, ticks(everyS)));
  for (var i = 1; i < f.length; i++) {
    expect(f[i].tick - f[i - 1].tick, ticks(everyS), reason: '$id interval');
  }
  for (final x in f) {
    final pre = w.where((e) => e.tick == x.tick - ticks(warnS)).toList();
    expect(pre, hasLength(1), reason: '$id warning ${warnS}s before ${x.tick}');
    expect(pre.single.inTicks, ticks(warnS));
  }
}

/// A one-wave Raid stage (C2 §5: 90 s timer) against [bossId].
BattleSim raid(Content c, String bossId, Map<Slot, UnitSnapshot> squad) =>
    BattleSim(
      content: c,
      squad: SquadSnapshot(units: squad),
      stage: StageSpec(
        id: 'raid',
        mode: StageMode.raid,
        chapter: 1,
        waves: [
          WaveDef(
            wave: 1,
            slots: [WaveSlot(boss: bossId, row: 'front', pos: 2)],
          ),
        ],
        raidDurationS: 90,
      ),
      seed: const U64(0, 1),
    );

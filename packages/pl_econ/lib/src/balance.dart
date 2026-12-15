// Balance measurement for combat §13 / C7 §4 (T-BAL-*). Builds a reference
// squad at Recommended Power for a stage and runs it over many seeds.
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';

import 'power.dart';
import 'squad.dart';

/// The Chapter 1 reference squad: one Mortal per role (Guardian, Guardian,
/// Striker, Healer), so no God kit skews the read. The docs don't name the
/// reference squads; this choice is recorded in handoff-check §3 Q14.
const referenceSquadIds = ['hoplite', 'shieldmaiden', 'medjay', 'priestess'];

/// What one stage measured over [runs] seeds.
class StageMeasure {
  StageMeasure({
    required this.chapter,
    required this.act,
    required this.d,
    required this.rp,
    required this.level,
    required this.power,
    required this.runs,
    required this.wins,
    required this.waveTimesS,
    required this.bossTimesS,
    required this.actTimesS,
  });

  final int chapter;
  final int act;
  final double d;
  final double rp;
  final int level;
  final double power;
  final int runs;
  final int wins;
  final List<double> waveTimesS;
  final List<double> bossTimesS;
  final List<double> actTimesS;

  double get winRate => wins / runs;
  static double _avg(List<double> x) =>
      x.isEmpty ? double.nan : x.reduce((a, b) => a + b) / x.length;
  double get avgWaveS => _avg(waveTimesS);
  double get avgBossS => _avg(bossTimesS);
  double get avgActS => _avg(actTimesS);

  @override
  String toString() =>
      'ch$chapter act $act D=$d RP=${rp.toStringAsFixed(0)} lvl=$level '
      'P=${power.toStringAsFixed(0)} wins $wins/$runs '
      'wave ${avgWaveS.toStringAsFixed(1)}s '
      'act ${(avgActS / 60).toStringAsFixed(2)}min '
      'boss ${avgBossS.toStringAsFixed(1)}s';
}

class BalanceRunner {
  BalanceRunner(this.content)
    : _builder = SquadBuilder(content),
      _power = PowerCalc(content);

  final Content content;
  final SquadBuilder _builder;
  final PowerCalc _power;

  double _squadPower(List<String> ids, int level) => _power.squad([
    for (final id in ids)
      _builder.snapshot(UnitBuild(id, level: level), inSquad: false),
  ]);

  /// Lowest level at which the squad's Power reaches RP for the act's first
  /// wave difficulty, capped by the lowest tier level cap in the squad.
  int levelForRp(List<String> ids, double rp) {
    final cap = ids
        .map((id) => content.constants.tiers[content.unit(id).tier]!.levelCap)
        .reduce((a, b) => a < b ? a : b);
    var lvl = 1;
    while (lvl < cap && _squadPower(ids, lvl) < rp) {
      lvl++;
    }
    return lvl;
  }

  StageMeasure measureStory(
    int chapter,
    int act, {
    int runs = 20,
    List<String> ids = referenceSquadIds,
  }) {
    final actDef = content.waves.acts.firstWhere(
      (a) => a.chapter == chapter && a.act == act,
    );
    final d = actDef.waves.first.d!.toDouble();
    final rp = _power.recommended(chapter, d);
    final lvl = levelForRp(ids, rp);
    final squad = _builder.build({
      for (var k = 0; k < ids.length; k++)
        Slot.values[k]: UnitBuild(ids[k], level: lvl),
    });
    final bossWave = actDef.waves.indexWhere(
      (w) => w.slots.any((s) => s.boss != null),
    );
    var wins = 0;
    final waveTimes = <double>[];
    final bossTimes = <double>[];
    final actTimes = <double>[];
    final ticksPerS = 1000 / BattleSim.tickMs;
    for (var seed = 1; seed <= runs; seed++) {
      final sim = BattleSim(
        content: content,
        squad: squad,
        stage: StageSpec.story(content, chapter, act),
        seed: U64(7, seed),
      );
      var waveStart = 0;
      while (sim.result == null) {
        for (final e in sim.advance(const Duration(milliseconds: 50))) {
          if (e is WaveStart) waveStart = e.tick;
          if (e is WaveEnd && e.result == WaveResult.win) {
            final t = (e.tick - waveStart) / ticksPerS;
            (e.wave - 1 == bossWave ? bossTimes : waveTimes).add(t);
          }
        }
        // T-BAL-4: no revive. A wipe ends the run as a loss.
        if (sim.state == SimState.wiped) sim.endRun();
      }
      if (sim.result!.outcome == RunOutcome.win) {
        wins++;
        actTimes.add(sim.result!.ticks / ticksPerS);
      }
    }
    return StageMeasure(
      chapter: chapter,
      act: act,
      d: d,
      rp: rp,
      level: lvl,
      power: _squadPower(ids, lvl),
      runs: runs,
      wins: wins,
      waveTimesS: waveTimes,
      bossTimesS: bossTimes,
      actTimesS: actTimes,
    );
  }
}

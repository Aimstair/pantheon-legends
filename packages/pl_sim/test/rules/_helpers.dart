// Shared helpers for the C7 §3 rule tests (statuses, energy, chain,
// synergies). Builds on ../support.dart.
import 'dart:math' as math;

import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';

export '../support.dart';

/// Energy is stored ×100 (C2 §3).
const int fullEnergy = 10000;

/// Advances exactly [n] ticks (50 ms each) and returns the events.
List<SimEvent> step(BattleSim s, [int n = 1]) {
  final out = <SimEvent>[];
  for (var i = 0; i < n; i++) {
    out.addAll(s.advance(const Duration(milliseconds: BattleSim.tickMs)));
  }
  return out;
}

/// Advances until every squad unit (and the helper) has 100 Energy.
List<SimEvent> fillEnergy(BattleSim s, {int maxTicks = 2000}) {
  final out = <SimEvent>[];
  var n = 0;
  while (s.players.any((p) => p.alive && p.energy < fullEnergy)) {
    if (n++ > maxTicks) throw StateError('energy never filled');
    out.addAll(step(s));
  }
  return out;
}

/// Taps [slot]'s ultimate and runs the tick it fires on.
List<SimEvent> tap(BattleSim s, Slot slot) {
  s.tapUltimate(slot);
  return step(s);
}

Actor actor(BattleSim s, String id) =>
    [...s.players, ...s.enemies].firstWhere((a) => a.id == id);

UltCast castOf(List<SimEvent> ev, String unit) =>
    ev.whereType<UltCast>().firstWhere((u) => u.unit == unit);

/// The first damage hit [unit] lands after its ultimate is cast in [ev].
Hit ultHit(List<SimEvent> ev, String unit) {
  final i = ev.indexWhere((e) => e is UltCast && e.unit == unit);
  if (i < 0) throw StateError('no UltCast for $unit');
  return ev
      .skip(i + 1)
      .whereType<Hit>()
      .firstWhere((h) => h.source == unit && !h.dot && !h.dodged);
}

/// Energy deltas (whole Energy) of [unit] across [ev], starting from [from].
List<int> energyDeltas(List<SimEvent> ev, String unit, {int from = 0}) {
  var prev = from;
  final out = <int>[];
  for (final e in ev.whereType<EnergyChanged>().where((e) => e.unit == unit)) {
    out.add(e.value - prev);
    prev = e.value;
  }
  return out;
}

double elementMult(Content c, Matchup m) => switch (m) {
  Matchup.advantage => c.constants.elementMult.advantage,
  Matchup.disadvantage => c.constants.elementMult.disadvantage,
  Matchup.neutral => c.constants.elementMult.neutral,
};

/// combat §3.2 / C2 §6.3 damage for a non-crit hit, from data constants:
/// raw → mitigation → crit → element → damage bonus → damage taken → floor.
int expectedHit(
  Content c, {
  required double atk,
  required double pct,
  required double def,
  Matchup matchup = Matchup.neutral,
  double critMult = 1.0,
  double bonus = 0,
  double taken = 1.0,
}) {
  final k = c.constants.mitigation;
  final raw = atk * pct / 100;
  final mit = math.max(
    k.min,
    1 / (1 + def / (k.defRatioK * math.max(1.0, atk))),
  );
  return math.max(
    1,
    (raw * mit * critMult * elementMult(c, matchup) * (1 + bonus) * taken)
        .floor(),
  );
}

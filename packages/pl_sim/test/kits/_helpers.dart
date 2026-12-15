// Shared helpers for the unit-kit tests (C7 §3: one test per kit, combat §9).
//
// Conventions used by every kit test:
// - Hand-set stats (ATK 10,000, HP 1,000,000, CRIT DMG 1.0 so a crit never
//   changes a number) so expected values follow from the combat §9
//   percentages and the combat §3.2 formula exactly.
// - Manual mode: ultimates fire only when a test calls [castUlt].
// - Enemies at a high difficulty so they survive the hits being measured.
import 'dart:math' as math;

import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
// Same package: the tests seed statuses and shields directly.
import 'package:pl_sim/src/actor.dart' show StatusInst, Shield;
import 'package:test/test.dart';

import '../support.dart';

export 'package:pl_sim/src/actor.dart' show StatusInst, Shield;

export '../support.dart';

/// Default difficulty: a Grunt has ~150K HP, so one measured hit never kills.
const double kD = 250;

const int kAtk = 10000;
const int kHp = 1000000;

/// One tick (C2 §2) is 50 ms, so 1 s = 20 ticks.
int ticks(num s) => (s * 20).round();

/// A unit with hand-set stats; CRIT DMG 1.0 so crits never change damage.
UnitSnapshot hero(
  String id, {
  int atk = kAtk,
  int hp = kHp,
  int def = 0,
  double spd = 100,
  double crit = 0,
  double energyGain = 1.0,
}) => snap(
  id,
  atk: atk,
  hp: hp,
  def: def,
  spd: spd,
  crit: crit,
  critDmg: 1.0,
  energyGain: energyGain,
);

/// A manual-mode battle with one wave of [slots] at difficulty [d].
BattleSim battle(
  Content c,
  Map<Slot, UnitSnapshot> units,
  List<WaveSlot> slots, {
  double d = kD,
  int seed = 1,
  int waves = 1,
}) => sim(
  c,
  units,
  oneWave(slots, d: d, waves: waves),
  seed: seed,
  auto: false,
);

Actor actor(BattleSim s, String id) =>
    [...s.players, ...s.enemies].firstWhere((a) => a.id == id);

Actor at(BattleSim s, Slot slot) => s.players.firstWhere((p) => p.slot == slot);

/// Advances [n] ticks and returns the events.
List<SimEvent> run(BattleSim s, int n) {
  final out = <SimEvent>[];
  for (var i = 0; i < n && s.result == null; i++) {
    out.addAll(s.advance(const Duration(milliseconds: 50)));
    if (s.state == SimState.wiped) break;
  }
  return out;
}

/// Fills the unit's Energy, taps its ultimate and returns the events of that
/// cast only (from `UltCast` to its `Attack`).
List<SimEvent> castUlt(BattleSim s, Slot slot) {
  final a = at(s, slot);
  a.energy = 10000;
  s.tapUltimate(slot);
  final ev = s.advance(const Duration(milliseconds: 50));
  final start = ev.indexWhere((e) => e is UltCast && e.unit == a.id);
  if (start < 0) throw StateError('ultimate of ${a.id} did not fire');
  final end = ev.indexWhere(
    (e) => e is Attack && e.actor == a.id && e.kind == AttackKind.ult,
    start,
  );
  return ev.sublist(start, end + 1);
}

/// One skill use: the `Attack` event and the direct (non-DoT) hits before it.
class Use {
  Use(this.attack, this.hits);
  final Attack attack;
  final List<Hit> hits;
}

List<Use> usesBy(List<SimEvent> ev, String src) {
  final out = <Use>[];
  var buf = <Hit>[];
  for (final e in ev) {
    if (e is Hit && e.source == src && !e.dot) buf.add(e);
    if (e is Attack && e.actor == src) {
      out.add(Use(e, buf));
      buf = <Hit>[];
    }
  }
  return out;
}

List<Use> basicsBy(List<SimEvent> ev, String src) =>
    usesBy(ev, src).where((u) => u.attack.kind == AttackKind.basic).toList();

List<Hit> hitsIn(List<SimEvent> ev, {String? src, String? target}) => ev
    .whereType<Hit>()
    .where(
      (h) =>
          !h.dot &&
          !h.dodged &&
          (src == null || h.source == src) &&
          (target == null || h.target == target),
    )
    .toList();

List<StatusApplied> statusesIn(
  List<SimEvent> ev,
  String status, {
  String? target,
}) => ev
    .whereType<StatusApplied>()
    .where((e) => e.status == status && (target == null || e.target == target))
    .toList();

List<ShieldGained> shieldsIn(List<SimEvent> ev, {String? target}) => ev
    .whereType<ShieldGained>()
    .where((e) => target == null || e.target == target)
    .toList();

List<Heal> healsIn(List<SimEvent> ev, {String? src, String? target}) => ev
    .whereType<Heal>()
    .where(
      (h) =>
          (src == null || h.source == src) &&
          (target == null || h.target == target),
    )
    .toList();

double elem(Content c, Matchup m) {
  final e = c.constants.elementMult;
  return switch (m) {
    Matchup.advantage => e.advantage,
    Matchup.disadvantage => e.disadvantage,
    Matchup.neutral => e.neutral,
  };
}

/// combat §3.2, in the engine's order of multiplication:
/// `floor(ATK × pct × mitigation × element × (1 + bonus) × taken)`, min 1.
int dmg(
  Content c,
  num atk,
  num pct,
  num def, {
  Matchup matchup = Matchup.neutral,
  double bonus = 0,
  double taken = 1,
}) {
  final m = c.constants.mitigation;
  final a = atk.toDouble();
  final raw = a * pct / 100;
  final mit = math.max(m.min, 1 / (1 + def / (m.defRatioK * math.max(1.0, a))));
  return math.max(
    1,
    (raw * mit * 1.0 * elem(c, matchup) * (1 + bonus) * taken).floor(),
  );
}

/// Expected damage from [src] to [target] as the sim sees them now (base ATK
/// × [atkMult], target base DEF × [defMult]).
int dmgTo(
  Content c,
  Actor target,
  num pct, {
  num atk = kAtk,
  double atkMult = 1,
  double defMult = 1,
  Matchup matchup = Matchup.neutral,
  double bonus = 0,
  double taken = 1,
}) => dmg(
  c,
  atk * atkMult,
  pct,
  target.baseDef * defMult,
  matchup: matchup,
  bonus: bonus,
  taken: taken,
);

/// Adds a status directly (tests only), e.g. a buff to dispel.
void addStatus(
  Actor a,
  String kind, {
  String? stat,
  double pct = 0,
  int remaining = -1,
  int appliedTick = 0,
  bool debuff = true,
}) => a.statuses.add(
  StatusInst(
    kind: kind,
    stat: stat,
    pct: pct,
    remaining: remaining,
    appliedTick: appliedTick,
    debuff: debuff,
  ),
);

void addShield(Actor a, int amount) =>
    a.shields.add(Shield(amount, 100000, -1));

/// The first direct hit from [src] on [target].
Hit firstHit(List<SimEvent> ev, String src, String target) =>
    hitsIn(ev, src: src, target: target).first;

/// Checks a single-target basic: the first basic of the unit at FL hits
/// [expectTarget] for [pct]% of ATK (× [atkMult] for always-on ATK passives).
void checkBasic(
  Content c,
  String id,
  num pct, {
  List<WaveSlot>? slots,
  String expectTarget = 'e0',
  double atkMult = 1,
}) {
  final s = battle(c, {
    Slot.fl: hero(id),
  }, slots ?? [enemy('mummy'), enemy('mummy', pos: 2)]);
  final u = basicsBy(run(s, 40), 'p0').first;
  final h = u.hits.single;
  expect(h.target, expectTarget);
  expect(
    h.amount,
    dmgTo(c, actor(s, expectTarget), pct, atkMult: atkMult, matchup: h.matchup),
  );
}

/// Energy deltas of [unit] in event order.
List<int> energyDeltas(List<SimEvent> ev, String unit, {int start = 0}) {
  var prev = start;
  final out = <int>[];
  for (final e in ev.whereType<EnergyChanged>().where((e) => e.unit == unit)) {
    out.add(e.value - prev);
    prev = e.value;
  }
  return out;
}

/// Enemy slots used by the kit tests. Mummy/Galla are Abyss Grunts (neutral
/// for Flame, Tide, Storm and Abyss units); Minotaur/Troll are Storm (neutral
/// for Divine units).
final front3 = [enemy('mummy'), enemy('mummy', pos: 2), enemy('mummy', pos: 3)];

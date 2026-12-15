// Shared helpers for the per-effect-type tests (C7 §3, C3 §6.2).
import 'dart:math' as math;

import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';

import '../support.dart';

export '../support.dart';

/// Seconds to ticks, as C2 §2 converts data durations: round(s × 20).
int ticks(num s) => (s * 1000 / BattleSim.tickMs).round();

/// A snapshot with hand-set stats. CRIT DMG defaults to 1.0 so a crit (even
/// the +10% element-advantage roll) can never change an exact damage value.
UnitSnapshot unit(
  String id, {
  int hp = 100000,
  int atk = 1000,
  int def = 0,
  double spd = 100,
  double crit = 0,
  double critDmg = 1.0,
  double energyGain = 1.0,
  int ultLevel = 1,
  int passiveLevel = 1,
  String? blessing,
  double blessingScale = 1.0,
  Map<String, double> bonus = const {},
}) => UnitSnapshot(
  unitId: id,
  hp: hp,
  atk: atk,
  def: def,
  spd: spd,
  crit: crit,
  critDmg: critDmg,
  energyGain: energyGain,
  ultLevel: ultLevel,
  passiveLevel: passiveLevel,
  blessingId: blessing,
  blessingScale: blessingScale,
  bonus: bonus,
);

/// Energy gain so small the unit never reaches its ultimate on its own.
const double noUlt = 0.0001;

/// One wave; [startEnergy] (unit id → 0–100) readies ultimates at run start.
StageSpec stage(
  List<WaveSlot> slots, {
  double d = 0,
  int chapter = 1,
  int waves = 1,
  Map<String, num> startEnergy = const {},
}) => oneWave(
  slots,
  d: d,
  chapter: chapter,
  waves: waves,
  rules: StageRules(startEnergy: startEnergy),
);

/// A Raid stage around [bossId] (C2 §5).
StageSpec raid(String bossId, {int chapter = 2, num durationS = 90}) =>
    StageSpec(
      id: 'raid_test',
      mode: StageMode.raid,
      chapter: chapter,
      waves: [
        WaveDef(
          wave: 1,
          slots: [WaveSlot(boss: bossId, row: 'front', pos: 2)],
        ),
      ],
      raidDurationS: durationS,
    );

/// Element multiplier from combat.json (combat §3.2).
double elementMult(Content c, String att, String def) {
  final k = c.constants.elementMult;
  final rel = c.combat.elements[att];
  if (rel == null) return k.neutral;
  if (rel.strongVs.contains(def)) return k.advantage;
  if (rel.weakVs.contains(def)) return k.disadvantage;
  return k.neutral;
}

/// combat §3.2 without a crit:
/// floor(ATK × pct × mitigation × element × (1 + bonus) × (1 − taken)), min 1.
int expectedDamage(
  Content c, {
  required num atk,
  required num pct,
  required num def,
  double elem = 1,
  double bonus = 0,
  double taken = 0,
}) {
  final m = c.constants.mitigation;
  final mit = math.max(m.min, 1 / (1 + def / (m.defRatioK * math.max(1, atk))));
  return math.max(
    1,
    (atk * pct / 100 * mit * elem * (1 + bonus) * (1 - taken)).floor(),
  );
}

/// [expectedDamage] from [src] to [tgt], using their frozen stats unless
/// [atk] / [def] override them.
int dmg(
  Content c,
  Actor src,
  Actor tgt,
  num pct, {
  num? atk,
  num? def,
  double bonus = 0,
  double taken = 0,
}) => expectedDamage(
  c,
  atk: atk ?? src.baseAtk,
  pct: pct,
  def: def ?? tgt.baseDef,
  elem: elementMult(c, src.element, tgt.element),
  bonus: bonus,
  taken: taken,
);

/// Any actor by id (`p0`–`p3`, `h`, `m`, `e0`–`e5`).
Actor actor(BattleSim s, String id) =>
    [...s.players, ?s.minion, ...s.enemies].firstWhere((a) => a.id == id);

/// Runs exactly [n] ticks and returns their events.
List<SimEvent> step(BattleSim s, [int n = 1]) =>
    s.advance(Duration(milliseconds: BattleSim.tickMs * n));

/// Runs until the sim reaches [tick] (exclusive of later ticks).
List<SimEvent> runTo(BattleSim s, int tick) =>
    runUntil(s, (x) => x.tick >= tick, maxTicks: tick + 10);

Iterable<Hit> hits(
  Iterable<SimEvent> ev, {
  String? src,
  String? tgt,
  bool? dot,
  bool includeDodged = false,
}) => ev.whereType<Hit>().where(
  (h) =>
      (src == null || h.source == src) &&
      (tgt == null || h.target == tgt) &&
      (dot == null || h.dot == dot) &&
      (includeDodged || !h.dodged),
);

Iterable<StatusApplied> applied(
  Iterable<SimEvent> ev,
  String status, {
  String? tgt,
}) => ev.whereType<StatusApplied>().where(
  (e) => e.status == status && (tgt == null || e.target == tgt),
);

/// The first effect of [type] in a unit's ultimate.
Effect ultEffect(Content c, String unitId, EffectType type) => c
    .unitById[unitId]!
    .skills
    .ultimate
    .effects
    .firstWhere((e) => e.type == type);

/// The first effect of [type] in a unit's basic attack.
Effect basicEffect(Content c, String unitId, EffectType type) =>
    c.unitById[unitId]!.skills.basic.effects.firstWhere((e) => e.type == type);

/// The first effect of [type] in any of a unit's passives.
Effect passiveEffect(Content c, String unitId, EffectType type) => c
    .unitById[unitId]!
    .skills
    .passives
    .expand((p) => p.effects)
    .firstWhere((e) => e.type == type);

/// The passive (skill) that holds an effect of [type].
Skill passiveWith(Content c, String unitId, EffectType type) => c
    .unitById[unitId]!
    .skills
    .passives
    .firstWhere((p) => p.effects.any((e) => e.type == type));

/// The first effect of [type] in a boss mechanic.
Effect mechanicEffect(
  Content c,
  String bossId,
  String mechanicId,
  EffectType type,
) => c.bossById[bossId]!.mechanics
    .firstWhere((m) => m.id == mechanicId)
    .effects
    .firstWhere((e) => e.type == type);

BossMechanic mechanic(Content c, String bossId, String mechanicId) =>
    c.bossById[bossId]!.mechanics.firstWhere((m) => m.id == mechanicId);

/// Statuses of [kind] on [a] (the instance type is internal to pl_sim).
int statusCount(Actor a, String kind) =>
    a.statuses.where((s) => s.kind == kind).length;

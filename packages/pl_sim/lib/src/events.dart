// The event stream, C2 §7. The view, audio, analytics and tests read it; it
// never changes the battle.
import 'package:meta/meta.dart';

/// Actor reference: `p0..p3` squad (fl, fr, bl, br), `h` helper, `m` minion,
/// `e0..e5` enemies (E1–E6), `pet`.
typedef ActorId = String;

@immutable
sealed class SimEvent {
  const SimEvent(this.tick);
  final int tick;
}

class WaveStart extends SimEvent {
  const WaveStart(super.tick, this.wave, this.enemies);
  final int wave;
  final List<SpawnedEnemy> enemies;
  @override
  String toString() => '[$tick] WaveStart $wave $enemies';
}

@immutable
class SpawnedEnemy {
  const SpawnedEnemy(this.actor, this.id, this.elite, this.boss, this.hp);
  final ActorId actor;
  final String id;
  final bool elite;
  final bool boss;
  final int hp;
  @override
  String toString() => '$actor:$id${elite ? '*' : ''}${boss ? '!' : ''}($hp)';
}

enum AttackKind { basic, ult, pet, proc, mechanic }

class Attack extends SimEvent {
  const Attack(super.tick, this.actor, this.targets, this.skillId, this.kind);
  final ActorId actor;
  final List<ActorId> targets;
  final String skillId;
  final AttackKind kind;
  @override
  String toString() =>
      '[$tick] Attack $actor ${kind.name} $skillId -> $targets';
}

enum Matchup { advantage, disadvantage, neutral }

class Hit extends SimEvent {
  const Hit(
    super.tick,
    this.source,
    this.target,
    this.amount, {
    this.crit = false,
    this.matchup = Matchup.neutral,
    this.shieldAbsorbed = 0,
    this.dodged = false,
    this.dot = false,
  });
  final ActorId source;
  final ActorId target;

  /// HP lost (after shields).
  final int amount;
  final bool crit;
  final Matchup matchup;
  final int shieldAbsorbed;
  final bool dodged;
  final bool dot;
  @override
  String toString() =>
      '[$tick] Hit $source->$target $amount${crit ? ' crit' : ''}'
      '${dodged ? ' dodged' : ''}${shieldAbsorbed > 0 ? ' sh$shieldAbsorbed' : ''}';
}

class Heal extends SimEvent {
  const Heal(super.tick, this.source, this.target, this.amount);
  final ActorId source;
  final ActorId target;
  final int amount;
  @override
  String toString() => '[$tick] Heal $source->$target $amount';
}

class ShieldGained extends SimEvent {
  const ShieldGained(super.tick, this.target, this.amount);
  final ActorId target;
  final int amount;
}

class StatusApplied extends SimEvent {
  const StatusApplied(super.tick, this.target, this.status, this.ticks);
  final ActorId target;
  final String status;

  /// Duration in ticks; -1 when it lasts until removed.
  final int ticks;
  @override
  String toString() => '[$tick] Status+ $target $status $ticks';
}

class StatusExpired extends SimEvent {
  const StatusExpired(super.tick, this.target, this.status);
  final ActorId target;
  final String status;
}

class EnergyChanged extends SimEvent {
  const EnergyChanged(super.tick, this.unit, this.value);
  final ActorId unit;

  /// 0–100.
  final int value;
}

class UltReady extends SimEvent {
  const UltReady(super.tick, this.unit);
  final ActorId unit;
}

class UltCast extends SimEvent {
  const UltCast(super.tick, this.unit, this.manual, this.chainLink);
  final ActorId unit;
  final bool manual;
  final int chainLink;
  @override
  String toString() => '[$tick] UltCast $unit manual=$manual chain=$chainLink';
}

class MechanicWarn extends SimEvent {
  const MechanicWarn(
    super.tick,
    this.boss,
    this.mechanicId,
    this.warnKey,
    this.inTicks,
  );
  final ActorId boss;
  final String mechanicId;
  final String? warnKey;
  final int inTicks;
}

class MechanicFire extends SimEvent {
  const MechanicFire(super.tick, this.boss, this.mechanicId);
  final ActorId boss;
  final String mechanicId;
  @override
  String toString() => '[$tick] Mechanic $boss $mechanicId';
}

class Death extends SimEvent {
  const Death(super.tick, this.unit);
  final ActorId unit;
  @override
  String toString() => '[$tick] Death $unit';
}

class Revive extends SimEvent {
  const Revive(super.tick, this.unit);
  final ActorId unit;
}

class Spawn extends SimEvent {
  const Spawn(super.tick, this.unit, this.id);
  final ActorId unit;
  final String id;
}

class ChainEvent extends SimEvent {
  const ChainEvent(super.tick, this.n);
  final int n;
}

enum WaveResult { win, wipe, timeout }

class WaveEnd extends SimEvent {
  const WaveEnd(super.tick, this.wave, this.result);
  final int wave;
  final WaveResult result;
  @override
  String toString() => '[$tick] WaveEnd $wave ${result.name}';
}

class RunEnd extends SimEvent {
  const RunEnd(super.tick, this.result);
  final RunResult result;
  @override
  String toString() => '[$tick] RunEnd ${result.outcome.name}';
}

enum RunOutcome { win, wipe, timeout, abandoned }

@immutable
class RunResult {
  const RunResult({
    required this.outcome,
    required this.wavesCleared,
    required this.ticks,
    required this.damageByUnit,
    required this.kills,
    required this.revivesUsed,
  });

  final RunOutcome outcome;
  final int wavesCleared;
  final int ticks;

  /// Total damage dealt by each squad actor (`p0`.., `h`, `m`, `pet`).
  final Map<ActorId, int> damageByUnit;

  /// Kills by type: `regular`, `elite`, `boss`.
  final Map<String, int> kills;
  final int revivesUsed;

  int get totalDamage => damageByUnit.values.fold(0, (a, b) => a + b);

  @override
  bool operator ==(Object other) =>
      other is RunResult &&
      other.outcome == outcome &&
      other.wavesCleared == wavesCleared &&
      other.ticks == ticks &&
      _mapEq(other.damageByUnit, damageByUnit) &&
      _mapEq(other.kills, kills) &&
      other.revivesUsed == revivesUsed;

  static bool _mapEq(Map<String, int> a, Map<String, int> b) =>
      a.length == b.length && a.entries.every((e) => b[e.key] == e.value);

  @override
  int get hashCode => Object.hash(outcome, wavesCleared, ticks, totalDamage);

  @override
  String toString() =>
      'RunResult(${outcome.name}, waves $wavesCleared, ticks $ticks, '
      'dmg $damageByUnit, kills $kills)';
}

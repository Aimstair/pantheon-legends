// Battle actors and their mutable state (C2 §10 actors/).
import 'package:pl_content/pl_content.dart';

import 'events.dart';
import 'snapshot.dart';

enum Side { player, enemy }

enum ActorKind { unit, helper, minion, enemy, boss }

/// A status instance on an actor (combat §6, combat.json `statuses`).
class StatusInst {
  StatusInst({
    required this.kind,
    required this.remaining,
    required this.appliedTick,
    this.stat,
    this.pct = 0,
    this.caster,
    this.debuff = true,
    this.stacks = 1,
    this.maxStacks = 1,
    this.cleansable = true,
    this.sourceKey,
    this.holder,
  });

  /// `stun`, `freeze`, `petrify`, `slow`, `silence`, `mark`, `burn`,
  /// `poison`, `buff`, `debuff`, `taunt`, `darkness`, `death_roll`.
  final String kind;
  String? stat;
  double pct;

  /// Ticks left; -1 lasts until removed.
  int remaining;
  int appliedTick;

  /// A DoT whose time ran out on a whole second: it deals that second's tick
  /// in phase 4, then goes.
  bool finalTick = false;
  Actor? caster;
  final bool debuff;
  int stacks;
  int maxStacks;
  final bool cleansable;
  final String? sourceKey;

  /// For buffs that end when their holder falls (Voice of the Gods).
  final Actor? holder;

  /// The name shown by the view (`atk_up`, `def_down`, ...).
  String get displayName {
    if (kind == 'buff') return '${stat}_up';
    if (kind == 'debuff') return stat == 'spd' ? 'slow' : '${stat}_down';
    return kind;
  }
}

class Shield {
  Shield(this.amount, this.remaining, this.order);
  int amount;
  int remaining;
  final int order;
}

/// One passive-style rule on an actor: a skill passive, a Blessing line, an
/// Elite skill or a synergy passive.
class PassiveRule {
  PassiveRule({
    required this.key,
    required this.trigger,
    required this.effects,
    this.everyS,
    this.threshold,
    this.oncePer,
    this.scale = 1.0,
  });

  final String key;

  /// C3 §6.4 trigger names; `always` holds auras and stat passives.
  final String trigger;
  final List<Effect> effects;
  final num? everyS;
  final double? threshold;
  final String? oncePer;

  /// Multiplier for `pct` (skill level, Ascension passive, Attunement).
  final double scale;

  /// Timer for `every_s` rules, in milliticks of charge.
  int chargeMt = 0;
}

/// A boss or Elite timed mechanic in progress (C2 §6 phase 3).
class MechanicState {
  MechanicState(this.def);
  final BossMechanic def;
  int chargeMt = 0;
  bool warned = false;
  bool done = false;
  bool hpTriggered = false;
}

class Actor {
  Actor({
    required this.id,
    required this.side,
    required this.kind,
    required this.order,
    required this.defId,
    required this.element,
    required this.baseMaxHp,
    required this.baseAtk,
    required this.baseDef,
    required this.baseSpd,
    required this.x,
    required this.y,
    this.slot,
    this.row = 'front',
    this.pos = 1,
    this.critBase = 0,
    this.critDmgBase = 1.0,
    this.energyGainBp = 10000,
    this.dodgeBase = 0,
    this.roles = const [],
    this.pantheon,
    this.tier = 1,
    this.elite = false,
  }) : hp = baseMaxHp;

  final ActorId id;
  final Side side;
  final ActorKind kind;

  /// Action order within a phase (C2 §6).
  final int order;
  final String defId;
  final String element;
  final int baseMaxHp;
  final int baseAtk;
  final int baseDef;
  final double baseSpd;
  final double x;
  final double y;
  final Slot? slot;
  final String row;
  final int pos;
  final double critBase;
  final double critDmgBase;
  final int energyGainBp;
  final double dodgeBase;
  final List<String> roles;
  final String? pantheon;
  final int tier;
  final bool elite;

  // Unit data.
  UnitDef? unit;
  UnitSnapshot? snap;
  double ultScale = 1.0;
  Map<String, double> bonus = const {};

  // Enemy data.
  Archetype? archetype;
  List<Effect> basicEffects = const [];
  String targeting = 'front';
  BossDef? boss;
  bool raidBoss = false;
  final List<MechanicState> mechanics = [];

  // Minion data.
  int expiresTick = -1;
  double minionPct = 0;
  bool countsForWipe = true;

  int hp;
  bool alive = true;
  bool everDied = false;

  /// Energy ×100 (0–10,000), C2 §3.
  int energy = 0;
  bool ultReadySent = false;
  int readySinceTick = -1;

  /// Attack timer in milliticks (C2 §2).
  int attackMt = 0;
  int basicCount = 0;
  int hitsTaken = 0;

  final List<StatusInst> statuses = [];
  final List<Shield> shields = [];
  final List<PassiveRule> passives = [];

  /// Kill-stacking passives (Heracles), by rule key.
  final Map<String, int> runStacks = {};
  final Set<String> usedOnce = {};
  final Set<String> usedThisWave = {};

  /// Per-target trigger cooldowns (Sphinx Riddle): `rule|target` → tick.
  final Map<String, int> cooldownUntil = {};
  int blockControlLeft = 0;
  int blockControlPerWave = 0;
  final Set<String> immuneTo = {};

  /// Apep's Coils (scripted `same_target_stack`).
  Actor? coilTarget;
  int coilStacks = 0;

  /// Humbaba's Seven Radiances (scripted `radiance_layers`).
  int layers = 0;
  int layerHp = 0;
  int layerRegrowMt = 0;

  int firstUltWave = -1;
  int damageDealt = 0;

  bool get isPlayerSide => side == Side.player;
  bool get isBossLike => kind == ActorKind.boss;
  bool get hasEnergy => kind == ActorKind.unit || kind == ActorKind.helper;

  bool hasStatus(String kind) => statuses.any((s) => s.kind == kind);

  bool get controlled => statuses.any(
    (s) =>
        s.kind == 'stun' ||
        s.kind == 'freeze' ||
        s.kind == 'petrify' ||
        s.kind == 'death_roll',
  );

  bool get silenced => hasStatus('silence');

  int get shieldTotal => shields.fold(0, (a, s) => a + s.amount);

  @override
  String toString() => '$id($defId $hp)';
}

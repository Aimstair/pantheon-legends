// The battle simulation, C2 §5–§6. Pure Dart, deterministic, headless.
import 'dart:math' as math;

import 'package:pl_content/pl_content.dart';

import 'actor.dart';
import 'events.dart';
import 'rng.dart';
import 'snapshot.dart';

part 'targeting.dart';
part 'effects.dart';

enum SimState { running, transition, wiped, won, lost, timeout }

/// Damage / effect context for one skill use (C2 §6.3).
class _Ctx {
  _Ctx(this.caster, this.kind, this.skillId, {this.scale = 1.0});
  final Actor caster;
  final AttackKind kind;
  final String skillId;
  final double scale;
  List<Actor> _prev = const [];

  /// The previous effect's targets (C3 §6.1 `same`).
  List<Actor> get prev => _prev;
  set prev(List<Actor> v) {
    _prev = v;
    if (v.isNotEmpty && v.first.side != caster.side) prevEnemy = v;
  }

  /// The last enemy targets in this skill use. `adjacent` resolves from these,
  /// so a self-shield between a hit and its splash doesn't move the splash.
  List<Actor> prevEnemy = const [];
  Actor? chainFirst;
  Actor? attacker;
  Actor? fallen;
  Actor? revived;
  Actor? lethalTarget;
  Actor? basicTarget;
  int lastDealt = 0;
  bool lastKilled = false;
  double chainBonus = 0;
  bool firstUltInWave = false;
  final Set<Actor> hitThisUse = {};
  bool get isUlt => kind == AttackKind.ult;
}

class BattleSim {
  BattleSim({
    required this.content,
    required this.squad,
    required this.stage,
    required U64 seed,
    bool auto = true,
  }) : rng = Rng.fromSeed(seed),
       // Public parameter name `auto`, private field.
       // ignore: prefer_initializing_formals
       _auto = auto,
       c = content.constants {
    _ticksPerS = 1000 ~/ _tickMs;
    _buildSquad();
    _startWave(0, runStart: true);
  }

  static const int _tickMs = 50;

  /// Simulation tick length (C2 §2).
  static const int tickMs = _tickMs;
  late final int _ticksPerS;

  final Content content;
  final SquadSnapshot squad;
  final StageSpec stage;
  final Rng rng;
  final CombatConstants c;
  bool _auto;

  int tick = 0;
  int _carryMs = 0;
  SimState state = SimState.running;
  int waveIndex = 0;
  int _transitionLeft = 0;
  int _revivesUsed = 0;
  int _raidEndTick = -1;
  int _exposeBackUntil = -1;
  int _lastManualUltTick = -100000;
  int _chainLink = 0;
  final Map<String, int> _kills = {'regular': 0, 'elite': 0, 'boss': 0};

  final List<Actor> players = [];
  final List<Actor> enemies = [];
  Actor? minion;
  PetDef? _pet;
  double _petScale = 1.0;
  int _petTimerMt = 0;
  final List<_Tap> _taps = [];
  final List<SimEvent> _out = [];
  final Set<String> _runUsed = {};
  Actor? _firstFallen;
  RunResult? _result;

  /// Waves in the run; 0 for Infinite (endless, [StageSpec.isEndless]).
  int get wavesTotal => stage.waves.length;

  /// The wave being fought (generated at wave start in Infinite).
  WaveDef get currentWave => _wave;
  late WaveDef _wave;
  bool get auto => _auto;
  RunResult? get result => _result;

  /// Current max HP (with buffs), for the battle view.
  int maxHpOf(Actor a) => _maxHp(a);
  List<Actor> get squadUnits =>
      players.where((a) => a.kind == ActorKind.unit).toList();

  // ---------------------------------------------------------------- inputs

  void setAuto(bool v) => _auto = v;

  /// Queues a manual ultimate for the next tick (C2 §2).
  void tapUltimate(Slot slot) => _taps.add(_Tap(slot));

  /// Every manual tap applied so far, as `(tick, slot)`: with the seed it
  /// reproduces the battle (C2 §8).
  final List<(int, Slot)> inputLog = [];

  /// Continues the current wave after a wipe (C2 §5, combat §3.6).
  void revive() {
    if (state != SimState.wiped) return;
    _revivesUsed++;
    for (final a in squadUnits) {
      a.alive = true;
      a.hp = math.max(1, (_maxHp(a) * c.revive.hpPct).floor());
      a.statuses.clear();
      a.shields.clear();
      _setEnergy(a, (c.revive.energy * 100).round());
      _emit(Revive(tick, a.id));
    }
    state = SimState.running;
  }

  void endRun() {
    if (state == SimState.wiped) _finish(RunOutcome.wipe);
  }

  /// Runs whole ticks for [ms] of simulation time and returns the events.
  /// The view passes `frameDt × speed` minus hit-stop time (C2 §2).
  List<SimEvent> advance(Duration d) {
    _carryMs += d.inMilliseconds;
    while (_carryMs >= _tickMs) {
      if (!_isLive) {
        _carryMs = 0;
        break;
      }
      _carryMs -= _tickMs;
      _tick();
    }
    final out = List<SimEvent>.of(_out);
    _out.clear();
    return out;
  }

  /// Runs headless to the end (tests, balance tool). A wipe ends the run
  /// unless [reviveOnWipe] revives up to that many times.
  RunResult runToEnd({int reviveOnWipe = 0, int maxTicks = 20 * 60 * 60}) {
    while (_result == null && tick < maxTicks) {
      if (state == SimState.wiped) {
        if (_revivesUsed < reviveOnWipe) {
          revive();
        } else {
          endRun();
          break;
        }
      }
      _tick();
      _out.clear();
    }
    return _result ?? _finish(RunOutcome.abandoned);
  }

  bool get _isLive => state == SimState.running || state == SimState.transition;

  // ---------------------------------------------------------------- setup

  int _s2t(num s) => (s * _ticksPerS).round();

  void _buildSquad() {
    const order = [Slot.fl, Slot.fr, Slot.bl, Slot.br];
    for (var i = 0; i < order.length; i++) {
      final snap = squad.units[order[i]];
      if (snap == null) continue;
      players.add(_unitActor(snap, order[i], 'p$i', i));
    }
    final h = squad.helper;
    if (h != null) players.add(_unitActor(h, Slot.helper, 'h', 4));

    // Pantheon passives (combat §5.1): count the 4 squad units only.
    final counts = <String, int>{};
    for (final a in squadUnits) {
      if (a.pantheon != null) {
        counts[a.pantheon!] = (counts[a.pantheon!] ?? 0) + 1;
      }
    }
    for (final e in counts.entries) {
      final p = content.synergies.pantheon[e.key];
      if (p == null) continue;
      SynergyPassive? sp;
      for (var n = e.value; n >= 2 && sp == null; n--) {
        sp = p.passive[n];
      }
      if (sp == null) continue;
      final owner = squadUnits.first;
      for (final eff in sp.effects) {
        owner.passives.add(
          PassiveRule(
            key: 'syn.${sp.id}',
            trigger:
                eff.trigger ??
                (eff.type == EffectType.revive ? 'ally_death' : 'always'),
            effects: [eff],
            oncePer: eff.oncePer,
          ),
        );
      }
    }

    final pet = squad.pet;
    if (pet != null) {
      _pet = content.petById[pet.petId];
      final r = content.pets.rules;
      _petScale =
          (1 + (r.levelScaleAtMax - 1) * (pet.level - 1) / (r.levelMax - 1)) *
          (r.ascensionMult[pet.ascension] ?? 1.0) *
          (pet.shiny ? r.shinyMult : 1.0);
    }
  }

  Actor _unitActor(UnitSnapshot s, Slot slot, String id, int order) {
    final u =
        content.unitById[s.unitId] ??
        (throw ArgumentError('unknown unit ${s.unitId}'));
    final p = _playerPos(slot);
    final a =
        Actor(
            id: id,
            side: Side.player,
            kind: slot == Slot.helper ? ActorKind.helper : ActorKind.unit,
            order: order,
            defId: u.id,
            element: u.element,
            baseMaxHp: s.hp,
            baseAtk: s.atk,
            baseDef: s.def,
            baseSpd: s.spd,
            x: p.$1,
            y: p.$2,
            slot: slot,
            row: slot.isFront ? 'front' : 'back',
            critBase: s.crit,
            critDmgBase: s.critDmg,
            energyGainBp: (s.energyGain * 10000).round(),
            dodgeBase: s.dodge,
            roles: u.roles,
            pantheon: u.pantheon,
            tier: u.tier,
          )
          ..unit = u
          ..snap = s
          ..bonus = s.bonus;
    final lvl = c.skillLevelBonusPerLevel;
    a.ultScale = 1 + lvl * (s.ultLevel - 1);
    final passiveScale =
        (1 + lvl * (s.passiveLevel - 1)) *
        (c.ascensionPassiveMult[s.ascension] ?? 1.0);
    for (final sk in u.skills.passives) {
      final t = sk.trigger;
      a.passives.add(
        PassiveRule(
          key: sk.id,
          trigger: t?.on ?? 'always',
          effects: sk.effects,
          everyS: t?.s,
          threshold: t?.threshold,
          oncePer: t?.oncePer,
          scale: passiveScale,
        ),
      );
    }
    final b = s.blessingId == null ? null : content.blessingById[s.blessingId];
    if (b != null) {
      for (final e in b.effects) {
        // Stat lines are already in the snapshot (pl_econ); the sim runs the
        // battle-time lines only.
        if (e.type == EffectType.passiveStat) continue;
        a.passives.add(
          PassiveRule(
            key: 'bless.${b.id}',
            trigger:
                e.trigger ??
                (e.type == EffectType.energyStart ? 'run_start' : 'run_start'),
            effects: [e],
            scale: (e.scales ?? true) ? s.blessingScale : 1.0,
          ),
        );
      }
    }
    return a;
  }

  (double, double) _playerPos(Slot s) => switch (s) {
    Slot.bl => (80, 258),
    Slot.br => (131, 282),
    Slot.fl => (175, 258),
    Slot.fr => (225, 282),
    Slot.helper => (34, 270),
  };

  static (double, double) enemyPos(String row, int pos) {
    final front = row == 'front';
    return ((front ? 410 : 520) + 12.0 * (pos - 1), 246 + 20.0 * (pos - 1));
  }

  /// The boss's feet anchor: centred on the enemy formation (owner Q69,
  /// 2026-12-15: x midway between front and back pos 2) on the bottom floor
  /// line of C2 §4.1 (y 290). It still holds front pos 2 for targeting rules.
  static const (double, double) bossPos = (477, 290);

  double _waveD(WaveDef w) => (w.d ?? 0).toDouble();

  Actor _enemyActor(
    EnemyDef e,
    String row,
    int pos,
    double d, {
    bool elite = false,
    String? eliteSkill,
    double hpMult = 1.0,
  }) {
    final arch = content.enemies.archetypes[e.archetype]!;
    final growth = math.pow(c.enemyGrowth, d).toDouble();
    final tweak =
        (content.enemies.chapterTweak[stage.chapter] ?? 1.0) * e.tweak;
    final isElite = elite || (e.elite ?? false);
    final er = content.enemies.elite;
    final hp = (arch.hp * tweak * growth * (isElite ? er.hpMult : 1) * hpMult)
        .floor();
    // Per-type SPD, traded against ATK (owner Q57; enemies.json stat_tweak).
    final atkTweak = 1 + (e.statTweak['atk'] ?? 0);
    final atk =
        (arch.atk * atkTweak * tweak * growth * (isElite ? er.atkMult : 1))
            .floor();
    final def = (arch.def * tweak * growth).floor();
    final p = enemyPos(row, pos);
    final a =
        Actor(
            id: _enemySlotId(row, pos),
            side: Side.enemy,
            kind: ActorKind.enemy,
            order: 10 + _enemyIndex(row, pos),
            defId: e.id,
            element: e.element,
            baseMaxHp: math.max(1, hp),
            baseAtk: math.max(1, atk),
            baseDef: def,
            baseSpd: arch.spd * (1 + (e.statTweak['spd'] ?? 0)),
            x: p.$1,
            y: p.$2,
            row: row,
            pos: pos,
            critBase: c.enemyCrit,
            dodgeBase: arch.dodge ?? 0,
            elite: isElite,
          )
          ..archetype = arch
          ..targeting = arch.targeting
          ..basicEffects = e.basicEffects ?? const [];
    final skill = eliteSkill ?? e.eliteSkill;
    if (isElite && skill != null) {
      for (final eff
          in content.enemies.eliteSkills[skill] ?? const <Effect>[]) {
        a.passives.add(
          PassiveRule(
            key: 'elite.$skill',
            trigger: eff.trigger ?? 'always',
            effects: [eff],
            everyS: eff.trigger == 'every_s' ? eff.s : null,
          ),
        );
      }
    }
    return a;
  }

  Actor _bossActor(
    BossDef b,
    String row,
    int pos,
    double d, {
    double hpMult = 1.0,
  }) {
    final t = content.bosses.template;
    final grunt = content.enemies.archetypes['grunt']!;
    final raid = b.kind == 'raid';
    final dd = raid ? (b.d ?? d).toDouble() : d;
    final growth = math.pow(c.enemyGrowth, dd).toDouble();
    final tweak = content.enemies.chapterTweak[stage.chapter] ?? 1.0;
    var mult = t.hpXGrunt.toDouble() * hpMult;
    if (b.act == 10) mult *= t.act10HpMult;
    if (raid) mult *= (b.hpMult ?? 1).toDouble();
    final p = bossPos;
    final a =
        Actor(
            id: _enemySlotId(row, pos),
            side: Side.enemy,
            kind: ActorKind.boss,
            order: 10 + _enemyIndex(row, pos),
            defId: b.id,
            element: b.element,
            baseMaxHp: (grunt.hp * mult * tweak * growth).floor(),
            // Per-boss SPD, traded against ATK (owner Q57; bosses.json stat_tweak).
            baseAtk:
                (grunt.atk *
                        t.atkXGrunt *
                        (1 + (b.statTweak['atk'] ?? 0)) *
                        tweak *
                        growth)
                    .floor(),
            baseDef: (grunt.def * t.defXGrunt * tweak * growth).floor(),
            baseSpd: t.spd * (1 + (b.statTweak['spd'] ?? 0)),
            x: p.$1,
            y: p.$2,
            row: row,
            pos: pos,
            critBase: c.enemyCrit,
          )
          ..boss = b
          ..raidBoss = raid
          ..targeting = b.targeting ?? 'front_row';
    for (final m in b.mechanics) {
      a.mechanics.add(MechanicState(m));
    }
    return a;
  }

  String _enemySlotId(String row, int pos) => 'e${_enemyIndex(row, pos)}';
  int _enemyIndex(String row, int pos) => (row == 'front' ? 0 : 3) + pos - 1;

  // ---------------------------------------------------------------- waves

  void _startWave(int index, {bool runStart = false}) {
    waveIndex = index;
    enemies.clear();
    // Infinite generates the wave first, so its rolls come before the
    // first-attack jitter (C2 §6.1 phase order).
    final w = stage.endless?.wave(index + 1, rng) ?? stage.waves[index];
    _wave = w;
    final d = _waveD(w);
    for (final s in w.slots) {
      if (s.boss != null) {
        enemies.add(
          _bossActor(
            content.bossById[s.boss]!,
            s.row,
            s.pos,
            d,
            hpMult: stage.endless?.bossHpMult ?? 1.0,
          ),
        );
      } else {
        final e = content.enemyById[s.enemy]!;
        enemies.add(
          _enemyActor(
            e,
            s.row,
            s.pos,
            d,
            elite: s.elite ?? false,
            eliteSkill: s.eliteSkill,
            hpMult: w.enemyHpMult ?? 1.0,
          ),
        );
      }
    }
    enemies.sort((a, b) => a.order.compareTo(b.order));
    if (stage.mode == StageMode.raid) {
      _raidEndTick = tick + _s2t(stage.raidDurationS ?? 90);
    }
    _chainLink = 0;
    _lastManualUltTick = -100000;
    _exposeBackUntil = -1;
    _petTimerMt = _s2t(content.pets.rules.firstCastS) * 1000;

    for (final a in [...players, ...enemies]) {
      a.usedThisWave.clear();
      a.blockControlLeft = 0;
      // First attack after a seeded jitter (combat §3.1; 0–1.6 s, owner Q57).
      if (a.alive) {
        final j = c.firstAttackJitterS;
        a.attackMt =
            (_s2t(j[0]) * 1000 +
                    rng.nextDouble() * (j[1] - j[0]) * _ticksPerS * 1000)
                .round();
      }
    }
    _emit(
      WaveStart(tick, index + 1, [
        for (final e in enemies)
          SpawnedEnemy(e.id, e.defId, e.elite, e.isBossLike, e.baseMaxHp),
      ]),
    );

    for (final a in [...players, ...enemies]) {
      _applyStaticPassives(a);
    }
    if (runStart) {
      for (final a in players) {
        final se = stage.rules.startEnergy[a.defId];
        if (se != null) _setEnergy(a, (se * 100).round());
      }
      _fireTrigger('run_start', players);
    }
    _fireTrigger('wave_start', [...players, ...enemies]);
    for (final e in enemies) {
      for (final m in e.mechanics) {
        if (m.def.start ?? false) _fireMechanic(e, m);
      }
    }
  }

  void _applyStaticPassives(Actor a) {
    a.immuneTo.clear();
    a.blockControlPerWave = 0;
    for (final r in a.passives) {
      if (r.trigger != 'always') continue;
      for (final e in r.effects) {
        if (e.type == EffectType.immune) a.immuneTo.addAll(e.statuses ?? []);
        if (e.type == EffectType.blockControl) {
          a.blockControlPerWave += e.n ?? 1;
        }
      }
    }
    a.blockControlLeft = a.blockControlPerWave;
  }

  // ---------------------------------------------------------------- tick

  void _tick() {
    if (state == SimState.transition) {
      _transitionLeft--;
      tick++;
      if (_transitionLeft <= 0) {
        state = SimState.running;
        _startWave(waveIndex + 1);
      }
      return;
    }
    if (state != SimState.running) return;

    // 1. Inputs.
    final taps = List<_Tap>.of(_taps);
    _taps.clear();
    for (final t in taps) {
      final a = players.where((p) => p.slot == t.slot && p.alive).firstOrNull;
      if (a != null && _canCast(a, manual: true)) {
        inputLog.add((tick, t.slot));
        _castUlt(a, manual: true);
      }
    }
    // 2. Auto-ultimates.
    for (final a in List<Actor>.of(players)) {
      if (!a.alive || !a.hasEnergy) continue;
      final isAuto = _auto || a.kind == ActorKind.helper;
      if (isAuto && _canCast(a, manual: false) && _autoAllows(a)) {
        _castUlt(a, manual: false);
      }
    }
    // 3. Timers.
    _timers();
    // 4. Damage over time.
    _dots();
    // 5. Actions.
    for (final a in _actorsInOrder()) {
      if (!a.alive || state != SimState.running) continue;
      if (a.controlled) continue;
      a.attackMt -= 1000;
      if (a.attackMt <= 0) {
        _basicAttack(a);
        a.attackMt += _intervalMt(a);
      }
    }
    // 6. Deaths are resolved as they happen; minion expiry here.
    final m = minion;
    if (m != null && m.alive && m.expiresTick >= 0 && tick >= m.expiresTick) {
      m.alive = false;
      _emit(Death(tick, m.id));
    }
    // 7. Wave check.
    tick++;
    _waveCheck();
  }

  List<Actor> _actorsInOrder() => [...players, ?minion, ...enemies];

  void _waveCheck() {
    if (state != SimState.running) return;
    if (_raidEndTick >= 0 && tick >= _raidEndTick) {
      _emit(WaveEnd(tick, waveIndex + 1, WaveResult.timeout));
      _finish(RunOutcome.timeout);
      return;
    }
    if (squadUnits.every((a) => !a.alive)) {
      _emit(WaveEnd(tick, waveIndex + 1, WaveResult.wipe));
      state = SimState.wiped;
      return;
    }
    if (enemies.every((e) => !e.alive)) {
      _emit(WaveEnd(tick, waveIndex + 1, WaveResult.win));
      if (!stage.isEndless && waveIndex + 1 >= stage.waves.length) {
        _finish(RunOutcome.win);
        return;
      }
      // Transition (C2 §5): heal 10%, clear wave-long statuses.
      state = SimState.transition;
      _transitionLeft = _s2t(c.waveTransition.durationS);
      for (final a in players) {
        if (!a.alive) continue;
        a.statuses.removeWhere((s) => s.kind == 'mark');
        _healRaw(a, a, (_maxHp(a) * c.waveTransition.healPctMaxHp).floor());
      }
      final mm = minion;
      if (mm != null) {
        mm.alive = false;
        minion = null;
      }
    }
  }

  RunResult _finish(RunOutcome o) {
    final r = RunResult(
      outcome: o,
      wavesCleared: o == RunOutcome.win ? stage.waves.length : waveIndex,
      ticks: tick,
      damageByUnit: {
        for (final a in players) a.id: a.damageDealt,
        if (_petDamage > 0) 'pet': _petDamage,
        if (_minionDamage > 0) 'm': _minionDamage,
      },
      kills: Map.of(_kills),
      revivesUsed: _revivesUsed,
    );
    _result = r;
    state = switch (o) {
      RunOutcome.win => SimState.won,
      RunOutcome.timeout => SimState.timeout,
      _ => SimState.lost,
    };
    _emit(RunEnd(tick, r));
    return r;
  }

  int _petDamage = 0;
  int _shieldOrder = 0;
  int _hitsLanded = 0;
  bool _countLanded = false;
  int _rollDamage = 0;
  Actor? _rollBoss;
  int _minionDamage = 0;

  void _emit(SimEvent e) => _out.add(e);

  // ---------------------------------------------------------------- energy

  void _setEnergy(Actor a, int v) {
    final max = (c.energy.max * 100).round();
    final nv = v.clamp(0, max);
    if (nv == a.energy) return;
    a.energy = nv;
    _emit(EnergyChanged(tick, a.id, nv ~/ 100));
    if (nv >= max) {
      if (!a.ultReadySent) {
        a.ultReadySent = true;
        a.readySinceTick = tick;
        _emit(UltReady(tick, a.id));
      }
    } else {
      a.ultReadySent = false;
    }
  }

  /// Event-based gain (combat §3.4): base × Energy gain, blocked by silence
  /// and control.
  void _gainEnergy(Actor a, num base) {
    if (!a.alive || !a.hasEnergy || a.silenced || a.controlled) return;
    final eg =
        a.energyGainBp * _mult(a, 'energy_gain') * stage.rules.energyGainMult;
    _setEnergy(a, a.energy + (base * eg / 100).floor());
  }

  /// Flat grants from effects (Odysseus, Decree, pets); silence blocks gains.
  void _grantEnergy(Actor a, num n) {
    if (!a.alive || !a.hasEnergy) return;
    if (n > 0 && a.silenced) return;
    _setEnergy(a, a.energy + (n * 100).round());
  }

  bool _canCast(Actor a, {required bool manual}) {
    if (!a.alive || !a.hasEnergy || a.controlled) return false;
    if (a.energy < (c.energy.max * 100).round()) return false;
    final only = stage.rules.manualUltOnly;
    if (only != null && a.defId != only) return false;
    if (only != null && !manual) return false;
    return true;
  }

  bool _autoAllows(Actor a) {
    final ult = a.unit!.skills.ultimate;
    final healer =
        a.roles.isNotEmpty &&
        a.roles.first == 'support' &&
        ult.effects.any((e) => e.type == EffectType.heal);
    if (healer) {
      final waited = tick - a.readySinceTick >= _s2t(c.autoUlt.healerMaxWaitS);
      final low = players.any(
        (p) => p.alive && p.hp < _maxHp(p) * c.autoUlt.healerHpThreshold,
      );
      return waited || low;
    }
    if (ult.effects.any((e) => e.type == EffectType.taunt)) {
      return enemies.any((e) => e.alive && !e.controlled);
    }
    return true;
  }

  void _castUlt(Actor a, {required bool manual}) {
    var link = 0;
    if (manual) {
      if (tick - _lastManualUltTick <= _s2t(c.chain.windowS) &&
          _chainLink > 0) {
        _chainLink = math.min(_chainLink + 1, c.chain.maxLinks);
      } else {
        _chainLink = 1;
      }
      _lastManualUltTick = tick;
      link = _chainLink;
      if (link >= 2) _emit(ChainEvent(tick, link));
    }
    _setEnergy(a, 0);
    _emit(UltCast(tick, a.id, manual, link));
    final ult = a.unit!.skills.ultimate;
    final ctx = _Ctx(a, AttackKind.ult, ult.id, scale: a.ultScale)
      ..chainBonus = link >= 2 ? c.chain.bonusPerLink * link : 0
      ..firstUltInWave = a.firstUltWave != waveIndex;
    a.firstUltWave = waveIndex;
    _resolve(ctx, ult.effects);
    _emit(
      Attack(
        tick,
        a.id,
        [for (final t in ctx.hitThisUse) t.id],
        ult.id,
        AttackKind.ult,
      ),
    );
    // Decree and other ally_ult_cast passives.
    for (final p in players) {
      for (final r in p.passives.where((r) => r.trigger == 'ally_ult_cast')) {
        if (!p.alive && !r.key.startsWith('syn.')) continue;
        final cx = _Ctx(p, AttackKind.proc, r.key, scale: r.scale)
          ..attacker = a;
        _resolve(cx, r.effects);
      }
    }
  }

  // ---------------------------------------------------------------- stats

  /// Battle-time multiplier for a core stat (combat §2.3 last line): passives
  /// and auras add, the strongest buff adds, the strongest debuff subtracts.
  double _mult(Actor a, String stat, [_Ctx? ctx, Actor? other]) {
    var m = 1.0 + _passiveSum(a, stat, ctx, other);
    m += _statusValue(a, 'buff', stat) - _statusValue(a, 'debuff', stat);
    return math.max(0.1, m);
  }

  double _statusValue(Actor a, String kind, String stat) {
    var best = 0.0;
    for (final s in a.statuses) {
      if (s.kind != kind) continue;
      if (s.stat != stat && !(s.stat == 'all' && _isCore(stat))) continue;
      final v = s.pct * s.stacks;
      if (v > best) best = v;
    }
    return best;
  }

  bool _isCore(String s) => s == 'hp' || s == 'atk' || s == 'def';

  int _maxHp(Actor a) => (a.baseMaxHp * _mult(a, 'hp')).floor();
  double _atk(Actor a, [_Ctx? ctx]) => a.baseAtk * _mult(a, 'atk', ctx);
  double _def(Actor a) => a.baseDef * _mult(a, 'def');
  double _spd(Actor a) => a.baseSpd * _mult(a, 'spd');

  int _intervalMt(Actor a) {
    if (a.kind == ActorKind.minion) {
      return _s2t(content.units.minions['chaos_spawn']!.attackIntervalS) * 1000;
    }
    final base = c.attackIntervalBaseS * _ticksPerS * 1000;
    return math.max(1000, (base * 100 / _spd(a)).round());
  }

  /// Sum of passive_stat lines that apply to [a] for [stat], from every
  /// living actor's `always` rules and run stacks (C3 §6).
  double _passiveSum(Actor a, String stat, [_Ctx? ctx, Actor? other]) {
    var sum = 0.0;
    for (final owner in [...players, ...enemies]) {
      for (final r in owner.passives) {
        if (r.trigger != 'always') continue;
        // Squad synergies don't depend on which unit carries them.
        if (!owner.alive && !r.key.startsWith('syn.')) continue;
        for (final e in r.effects) {
          if (e.type != EffectType.passiveStat) continue;
          if (e.stat != stat && !(e.stat == 'all' && _isCore(stat))) continue;
          if (!_auraCovers(owner, e.target ?? 'self', a)) continue;
          var pct =
              (a.isBossLike && e.bossPct != null ? e.bossPct! : e.pct ?? 0)
                  .toDouble();
          final cond = e.condition;
          if (cond != null) {
            final f = _condFactor(owner, a, cond, ctx, other);
            if (f == 0) continue;
            pct *= f;
            if (cond.maxPct != null) {
              pct = math.min(pct, cond.maxPct!.toDouble());
            }
          }
          sum += pct / 100 * r.scale;
        }
      }
      if (owner == a) {
        for (final r in owner.passives) {
          final st = owner.runStacks[r.key] ?? 0;
          if (st == 0) continue;
          for (final e in r.effects) {
            if (e.type == EffectType.passiveStat && e.stat == stat) {
              sum += (e.pct ?? 0) / 100 * st * r.scale;
            }
          }
        }
      }
    }
    // Non-core bonuses frozen before battle (Blessings, gear).
    final pre = a.bonus[stat];
    if (pre != null && !_isCore(stat)) sum += pre;
    return sum;
  }

  /// Whether an aura's target covers [a]. `ally.*` is the player side and
  /// `enemy.*` the enemy side whoever owns the rule (C3 §6.3 side flip).
  bool _auraCovers(Actor owner, String target, Actor a) {
    final playerSide = a.side == Side.player;
    switch (target) {
      case 'self':
        return owner == a;
      case 'ally.all':
        return playerSide;
      case 'enemy.allies':
        return !playerSide && owner != a;
      case 'enemy.all':
        return !playerSide;
      case 'ally.back_row':
        return playerSide && a.row == 'back' && a.kind != ActorKind.helper;
      case 'ally.front_row':
        return playerSide && a.row == 'front';
      case 'ally.adjacent':
        return playerSide && owner != a && _adjacentPlayers(owner).contains(a);
      default:
        if (target.startsWith('ally.role.')) {
          return playerSide && a.roles.contains(target.substring(10));
        }
        return false;
    }
  }

  /// 0 when the condition fails; for `per_ally` the count multiplier.
  double _condFactor(
    Actor owner,
    Actor a,
    EffectCondition cond,
    _Ctx? ctx,
    Actor? other,
  ) {
    final hpPct = a.hp / math.max(1, _maxHpNoRec(a));
    if (cond.selfHpBelow != null && !(hpPct < cond.selfHpBelow!)) return 0;
    if (cond.selfHpAbove != null && !(hpPct > cond.selfHpAbove!)) return 0;
    if (cond.firstUltInWave == true &&
        !(ctx?.isUlt == true && ctx!.firstUltInWave)) {
      return 0;
    }
    if (cond.targetHpBelow != null) {
      if (other == null) return 0;
      if (!(other.hp / math.max(1, other.baseMaxHp) < cond.targetHpBelow!)) {
        return 0;
      }
    }
    if (cond.targetStatusAny != null) {
      if (other == null || !cond.targetStatusAny!.any(other.hasStatus)) {
        return 0;
      }
    }
    if (cond.attackerIs != null) {
      if (other == null) return 0;
      if (cond.attackerIs == 'boss' && !other.isBossLike) return 0;
    }
    final pa = cond.perAlly;
    if (pa != null) {
      var n = 0;
      for (final x in owner.side == Side.player ? squadUnits : enemies) {
        if (x == owner || !x.alive) continue;
        if (pa.row != null && x.row != pa.row) continue;
        final m = pa.anyOf;
        if (m != null) {
          final okP = m.pantheon != null && x.pantheon == m.pantheon;
          final okR = m.role != null && x.roles.contains(m.role);
          if (!okP && !okR) continue;
        }
        n++;
      }
      return n.toDouble();
    }
    return 1;
  }

  /// Max HP without the aura pass (used inside conditions to avoid loops).
  int _maxHpNoRec(Actor a) {
    final buff =
        _statusValue(a, 'buff', 'hp') - _statusValue(a, 'debuff', 'hp');
    return (a.baseMaxHp * math.max(0.1, 1 + buff)).floor();
  }
}

class _Tap {
  _Tap(this.slot);
  final Slot slot;
}

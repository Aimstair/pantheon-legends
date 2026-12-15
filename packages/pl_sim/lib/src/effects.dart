// Effect resolvers (C3 §6.2), the damage pipeline (C2 §6.3), statuses,
// triggers, timers and boss mechanics.
part of 'sim.dart';

const _singleTargets = {
  'front',
  'random',
  'lowest_hp',
  'highest_hp',
  'highest_atk',
  'back_most',
  'next_lowest_hp',
  'attacker',
};

extension _Effects on BattleSim {
  // ------------------------------------------------------------ resolution

  void _resolve(_Ctx ctx, List<Effect> effects) {
    for (final e in effects) {
      if (e.chance != null && !rng.chance(e.chance! / 100)) continue;
      if (e.condition?.targetDies == true && !ctx.lastKilled) continue;
      _resolveOne(ctx, e);
    }
  }

  double _pct(_Ctx ctx, Effect e) {
    final caster = ctx.caster;
    final base =
        (caster.isBossLike && e.bossPct != null ? e.bossPct! : e.pct ?? 0)
            .toDouble();
    return base * ctx.scale;
  }

  int _ticksOf(Effect e, {Actor? target}) {
    if (e.noExpiry) return -1;
    var s = e.s;
    if (target != null && target.isBossLike && e.bossS != null) s = e.bossS;
    return s == null ? -1 : _s2t(s);
  }

  void _resolveOne(_Ctx ctx, Effect e) {
    final caster = ctx.caster;
    switch (e.type) {
      case EffectType.passiveStat:
        if (e.scope == 'run') {
          final key = ctx.skillId;
          final cur = caster.runStacks[key] ?? 0;
          caster.runStacks[key] = math.min(cur + 1, e.maxStacks ?? 1 << 30);
        } else if (ctx.kind == AttackKind.mechanic) {
          // A boss phase change (Fenrir's enrage): lasts the fight.
          final ts = _targets(ctx, e);
          for (final t in ts) {
            _applyStatus(
              ctx,
              t,
              'buff',
              -1,
              stat: e.stat,
              pct: (e.pct ?? 0) / 100,
              cleansable: false,
            );
          }
        }
        return;
      case EffectType.everyN:
      case EffectType.immune:
      case EffectType.blockControl:
      case EffectType.surviveLethal:
      case EffectType.repeatHit:
        return; // static rules, read where they apply
      case EffectType.scripted:
        _scripted(ctx, e);
        return;
      case EffectType.spawn:
        _spawnEnemies(e.enemy!, e.n ?? 1);
        return;
      case EffectType.summon:
        _summonMinion(caster, e);
        return;
      case EffectType.exposeBackRow:
        _exposeBackUntil = tick + _ticksOf(e);
        return;
      default:
        break;
    }

    final targets = _targets(ctx, e);
    if (targets.isEmpty &&
        e.type != EffectType.revive &&
        e.type != EffectType.healFromDamage) {
      ctx.prev = targets;
      return;
    }
    final single =
        targets.length == 1 &&
        _singleTargets.contains(e.target) &&
        ctx.kind != AttackKind.ult;

    switch (e.type) {
      case EffectType.damage:
      case EffectType.damageIgnoreDef:
      case EffectType.damageIgnoreShield:
      case EffectType.chain:
      case EffectType.splash:
        if (e.target == 'chain') ctx.chainFirst = targets.first;
        var dealt = 0;
        var killed = false;
        for (final t in targets) {
          final d = _damage(
            ctx,
            caster,
            t,
            pct: _pct(ctx, e),
            ignoreDef: e.type == EffectType.damageIgnoreDef
                ? (e.ignore ?? 0) / 100
                : 0,
            ignoreShield: e.type == EffectType.damageIgnoreShield,
            single: single,
          );
          if (d > 0) dealt += d;
          if (!t.alive) killed = true;
          ctx.hitThisUse.add(t);
        }
        ctx.lastDealt = dealt;
        ctx.lastKilled = killed;
        if (ctx.basicTarget == null && ctx.kind == AttackKind.basic) {
          ctx.basicTarget = targets.first;
        }
      case EffectType.multiHit:
        // n separate hits, each on a random living enemy.
        var dealt = 0;
        final hits = <Actor>[];
        for (var i = 0; i < (e.n ?? 1); i++) {
          final opp = _opponents(caster);
          final t = _pickRandom(_sorted(opp));
          if (t == null) break;
          final d = _damage(ctx, caster, t, pct: _pct(ctx, e), single: false);
          if (d > 0) dealt += d;
          hits.add(t);
        }
        ctx.lastDealt = dealt;
        ctx.prev = hits;
        return;
      case EffectType.overflow:
        final amount = (ctx.lastDealt * (e.pct ?? 0) / 100).floor();
        for (final t in targets) {
          _damage(ctx, caster, t, flat: amount, single: false);
        }
      case EffectType.heal:
        for (final t in targets) {
          final base = switch (e.stat) {
            'target.max_hp' => _maxHp(t).toDouble(),
            'self.max_hp' => _maxHp(caster).toDouble(),
            _ => _atk(caster, ctx),
          };
          _heal(ctx, caster, t, base * _pct(ctx, e) / 100);
        }
      case EffectType.healFromDamage:
        final allies = _allies(caster);
        if (allies.isEmpty) break;
        final total = ctx.lastDealt * _pct(ctx, e) / 100;
        final each = total / allies.length;
        for (final t in allies) {
          _heal(ctx, caster, t, each);
        }
      case EffectType.shield:
        for (final t in targets) {
          final src = e.source == 'target.max_hp' ? t : caster;
          final amount =
              _maxHp(src) *
              _pct(ctx, e) /
              100 *
              (1 + _passiveSum(caster, 'shield_given')) *
              (1 + _passiveSum(t, 'shield_received'));
          _addShield(t, amount.floor(), e);
        }
      case EffectType.taunt:
        final bonus = _passiveSum(caster, 'taunt_duration');
        for (final t in targets) {
          _applyStatus(ctx, t, 'taunt', (_ticksOf(e) * (1 + bonus)).round());
        }
      case EffectType.stun:
      case EffectType.freeze:
      case EffectType.petrify:
        for (final t in targets) {
          _applyControl(ctx, t, e.type.name, e);
        }
      case EffectType.silence:
        for (final t in targets) {
          _applyStatus(ctx, t, 'silence', _ticksOf(e, target: t));
        }
      case EffectType.slow:
        for (final t in targets) {
          var ticks = _ticksOf(e, target: t);
          if (t.isBossLike && e.bossS == null && ticks > 0) {
            ticks = (ticks * c.bossControlDurationMult).round();
          }
          _applyStatus(
            ctx,
            t,
            'debuff',
            ticks,
            stat: 'spd',
            pct: _pct(ctx, e) / 100,
            sourceKey: 'slow',
          );
        }
      case EffectType.burn:
      case EffectType.poison:
        for (final t in targets) {
          _applyStatus(
            ctx,
            t,
            e.type.name,
            _ticksOf(e),
            pct: _pct(ctx, e) / 100,
          );
        }
      case EffectType.mark:
        for (final t in targets) {
          for (final x in [...enemies, ...players]) {
            if (x.side == t.side) {
              x.statuses.removeWhere((s) => s.kind == 'mark');
            }
          }
          _applyStatus(ctx, t, 'mark', -1, cleansable: false);
        }
      case EffectType.status:
        for (final t in targets) {
          _applyStatus(ctx, t, e.status!, _ticksOf(e));
        }
      case EffectType.buff:
      case EffectType.debuff:
        final isBuff = e.type == EffectType.buff;
        for (final t in targets) {
          _applyStatus(
            ctx,
            t,
            isBuff ? 'buff' : 'debuff',
            _ticksOf(e),
            stat: e.stat,
            pct: _pct(ctx, e) / 100,
            maxStacks: e.maxStacks ?? 1,
            sourceKey: '${ctx.skillId}|${caster.id}',
            cleansable: e.cleansable ?? true,
            holder: (e.whileHolderAlive ?? false) ? caster : null,
          );
        }
      case EffectType.dispelBuffs:
        for (final t in targets) {
          t.statuses.removeWhere((s) => s.kind == 'buff' && s.cleansable);
        }
      case EffectType.cleanse:
        for (final t in targets) {
          for (var i = 0; i < (e.n ?? 1); i++) {
            final debuffs = t.statuses
                .where((s) => s.debuff && s.cleansable && s.kind != 'taunt')
                .toList();
            if (debuffs.isEmpty) break;
            debuffs.sort((a, b) => a.appliedTick.compareTo(b.appliedTick));
            final s = debuffs.last;
            t.statuses.remove(s);
            _emit(StatusExpired(tick, t.id, s.displayName));
          }
        }
      case EffectType.energy:
      case EffectType.energyStart:
        for (final t in targets) {
          _grantEnergy(t, e.n ?? 0);
        }
      case EffectType.energySet:
        for (final t in targets) {
          if (t.hasEnergy) _setEnergy(t, ((e.n ?? 0) * 100).round());
        }
      case EffectType.execute:
        for (final t in targets) {
          if (t.alive &&
              !t.isBossLike &&
              t.hp < _maxHp(t) * (e.pct ?? 0) / 100) {
            final lost = t.hp;
            t.hp = 0;
            _emit(Hit(tick, caster.id, t.id, lost));
            _onDeath(t, caster);
          }
        }
      case EffectType.revive:
        final fallen = ctx.fallen;
        if (fallen != null && !fallen.alive) {
          _reviveUnit(fallen, (e.pct ?? 0) / 100);
          ctx.revived = fallen;
        }
      default:
        break;
    }
    ctx.prev = targets;
  }

  // ------------------------------------------------------------ damage

  Matchup _matchup(String att, String def) {
    final rel = content.combat.elements[att];
    if (rel == null) return Matchup.neutral;
    if (rel.strongVs.contains(def)) return Matchup.advantage;
    if (rel.weakVs.contains(def)) return Matchup.disadvantage;
    return Matchup.neutral;
  }

  /// The damage pipeline: raw → mitigation → crit → element → damage bonus →
  /// damage taken (cap) → floor → shields → HP (C2 §6.3). Returns damage
  /// dealt (HP + shield), or -1 when dodged.
  int _damage(
    _Ctx ctx,
    Actor src,
    Actor tgt, {
    double pct = 100,
    double ignoreDef = 0,
    bool ignoreShield = false,
    bool single = false,
    int? flat,
    bool dot = false,
  }) {
    if (!tgt.alive) return 0;
    var crit = false;
    var matchup = Matchup.neutral;
    int dmg;
    if (flat != null) {
      dmg = math.max(1, flat);
    } else {
      // Dodge: single-target hits only, never ultimates (combat §3.2).
      if (single && !dot) {
        final dodge = math.min(
          c.caps.dodge,
          tgt.dodgeBase + _passiveSum(tgt, 'dodge'),
        );
        if (dodge > 0 && rng.chance(dodge)) {
          _emit(Hit(tick, src.id, tgt.id, 0, dodged: true));
          return -1;
        }
      }
      final atk = _atk(src, ctx);
      final def = _def(tgt) * (1 - ignoreDef);
      final raw = atk * pct / 100;
      final mit = math.max(
        c.mitigation.min,
        1 / (1 + def / (c.mitigation.defRatioK * math.max(1.0, atk))),
      );
      matchup = _matchup(src.element, tgt.element);
      var critChance = src.critBase + _passiveSum(src, 'crit');
      if (matchup == Matchup.advantage) critChance += c.elementCritBonus;
      critChance = math.min(c.caps.crit, critChance);
      if (!dot && critChance > 0 && src.side == Side.player) {
        crit = rng.chance(critChance);
      }
      final critMult = crit
          ? src.critDmgBase + _passiveSum(src, 'crit_dmg')
          : 1.0;
      final elementMult = switch (matchup) {
        Matchup.advantage => c.elementMult.advantage,
        Matchup.disadvantage => c.elementMult.disadvantage,
        Matchup.neutral => c.elementMult.neutral,
      };
      var bonus = _passiveSum(src, 'damage_dealt', ctx, tgt) + ctx.chainBonus;
      if (ctx.isUlt) {
        bonus += _passiveSum(src, 'ult_damage', ctx, tgt);
        if (tgt.isBossLike) bonus += _passiveSum(src, 'ult_damage_vs_boss');
      }
      if (tgt.isBossLike || tgt.elite) {
        bonus += _passiveSum(src, 'damage_vs_elite_boss');
      }
      bonus += _coilBonus(src, tgt);
      final taken = _damageTaken(src, tgt, ctx);
      dmg = math.max(
        1,
        (raw * mit * critMult * elementMult * (1 + bonus) * taken).floor(),
      );
    }

    if (_countLanded) _hitsLanded++;
    if (tgt.side == Side.player && stage.rules.alliesInvulnerable) {
      _emit(
        Hit(tick, src.id, tgt.id, 0, crit: crit, matchup: matchup, dot: dot),
      );
      return dmg;
    }

    // Shields: Humbaba's layers first, then oldest shield first.
    var remaining = dmg;
    var absorbed = 0;
    if (!ignoreShield) {
      while (remaining > 0 && tgt.layers > 0) {
        final take = math.min(remaining, tgt.layerHp);
        tgt.layerHp -= take;
        remaining -= take;
        absorbed += take;
        if (tgt.layerHp <= 0) {
          tgt.layers--;
          tgt.layerHp = tgt.layers > 0 ? _layerSize(tgt) : 0;
        }
      }
      tgt.shields.sort((a, b) => a.order.compareTo(b.order));
      for (final s in tgt.shields) {
        if (remaining <= 0) break;
        final take = math.min(remaining, s.amount);
        s.amount -= take;
        remaining -= take;
        absorbed += take;
      }
      tgt.shields.removeWhere((s) => s.amount <= 0);
    }
    var hpLoss = math.min(remaining, tgt.hp);
    if (hpLoss >= tgt.hp && tgt.kind == ActorKind.unit) {
      if (_surviveLethal(tgt)) hpLoss = tgt.hp - 1;
    }
    tgt.hp -= hpLoss;
    final dealt = hpLoss + absorbed;
    _creditDamage(src, dealt);
    _emit(
      Hit(
        tick,
        src.id,
        tgt.id,
        hpLoss,
        crit: crit,
        matchup: matchup,
        shieldAbsorbed: absorbed,
        dot: dot,
      ),
    );

    if (dealt > 0) _gainEnergy(tgt, c.energy.hitTaken);
    if (!dot && dealt > 0) {
      final ls = _passiveSum(src, 'lifesteal');
      if (ls > 0 && src.alive) _heal(ctx, src, src, dealt * ls);
    }
    if (crit) _fireOn(src, 'crit', attacker: tgt);
    _deathRollDamage(tgt, dealt);

    if (tgt.hp <= 0) {
      _onDeath(tgt, src);
    } else {
      if (!dot) _fireOn(tgt, 'hit_taken', attacker: src);
      _checkHpThresholds(tgt);
    }
    return dealt;
  }

  double _damageTaken(Actor src, Actor tgt, _Ctx ctx) {
    var red = _passiveSum(tgt, 'damage_taken_reduction', ctx, src);
    for (final s in tgt.statuses) {
      final rule = content.combat.statuses[s.kind];
      if (rule?.damageTakenMult != null) red += 1 - rule!.damageTakenMult!;
      if (rule?.damageTakenBonus != null) red -= rule!.damageTakenBonus!;
    }
    // Linden Shield: every n-th hit taken is reduced (every_n hit_taken).
    tgt.hitsTaken++;
    for (final r in tgt.passives) {
      for (final e in r.effects) {
        if (e.type == EffectType.everyN &&
            e.action == 'hit_taken' &&
            tgt.hitsTaken % (e.n ?? 1) == 0) {
          red += (e.effect?.pct ?? 0) / 100 * r.scale;
        }
      }
    }
    // Seven Radiances: each layer left reduces damage taken.
    if (tgt.layers > 0) {
      final p = _radianceParams(tgt);
      if (p != null) {
        red += tgt.layers * (p['reduction_per_layer'] as num) / 100;
      }
    }
    red = math.min(c.caps.damageReduction, red);
    return 1 - red;
  }

  void _creditDamage(Actor src, int dealt) {
    if (src.side != Side.player) return;
    if (src.id == 'pet') {
      _petDamage += dealt;
    } else if (src.kind == ActorKind.minion) {
      _minionDamage += dealt;
    } else {
      src.damageDealt += dealt;
    }
  }

  bool _surviveLethal(Actor tgt) {
    for (final p in players.where((p) => p.alive)) {
      for (final r in p.passives.where((r) => r.trigger == 'ally_lethal_hit')) {
        final key = '${p.id}|${r.key}';
        if (r.oncePer == 'run' && _runUsed.contains(key)) continue;
        _runUsed.add(key);
        return true;
      }
    }
    return false;
  }

  // ------------------------------------------------------------ healing

  void _heal(_Ctx ctx, Actor src, Actor tgt, double base) {
    if (!tgt.alive || stage.rules.noHealing) return;
    var amount =
        base * (1 + _passiveSum(src, 'healing')) * (1 + ctx.chainBonus);
    for (final s in tgt.statuses) {
      final hm = content.combat.statuses[s.kind]?.healingMult;
      if (hm != null) amount *= hm;
    }
    _healRaw(src, tgt, amount.floor());
  }

  void _healRaw(Actor src, Actor tgt, int amount) {
    if (amount <= 0 || !tgt.alive) return;
    final max = _maxHp(tgt);
    final gained = math.min(amount, math.max(0, max - tgt.hp));
    if (gained <= 0) return;
    tgt.hp += gained;
    _emit(Heal(tick, src.id, tgt.id, gained));
  }

  void _addShield(Actor t, int amount, Effect e) {
    if (amount <= 0 || !t.alive) return;
    final ticks = e.s != null ? _s2t(e.s!) : _s2t(c.shieldDefaultS);
    t.shields.add(Shield(amount, ticks, _shieldOrder++));
    _emit(ShieldGained(tick, t.id, amount));
  }

  // ------------------------------------------------------------ statuses

  void _applyControl(_Ctx ctx, Actor t, String kind, Effect e) {
    if (!t.alive) return;
    if (t.immuneTo.contains(kind)) return;
    if (t.blockControlLeft > 0) {
      for (final r in t.passives) {
        if (r.effects.any(
          (x) =>
              x.type == EffectType.blockControl &&
              (x.statuses ?? const []).contains(kind),
        )) {
          t.blockControlLeft--;
          return;
        }
      }
    }
    var ticks = _ticksOf(e, target: t);
    if (t.isBossLike && e.bossS == null && ticks > 0) {
      ticks = (ticks * c.bossControlDurationMult).round();
    }
    _applyStatus(ctx, t, kind, ticks);
  }

  void _applyStatus(
    _Ctx ctx,
    Actor t,
    String kind,
    int ticks, {
    String? stat,
    double pct = 0,
    int maxStacks = 1,
    String? sourceKey,
    bool cleansable = true,
    Actor? holder,
  }) {
    if (!t.alive) return;
    final caster = ctx.caster;
    final debuff = kind != 'buff' && kind != 'taunt';
    StatusInst? existing;
    switch (kind) {
      case 'stun':
      case 'freeze':
      case 'petrify':
        existing = t.statuses.where((s) => s.kind == kind).firstOrNull;
        if (existing != null) {
          if (existing.remaining < 0 || existing.remaining >= ticks) return;
          t.statuses.remove(existing);
        }
      case 'silence':
      case 'darkness':
        existing = t.statuses.where((s) => s.kind == kind).firstOrNull;
        if (existing != null) {
          existing.remaining = ticks;
          _emit(StatusApplied(tick, t.id, kind, ticks));
          return;
        }
      case 'burn':
        final mine = t.statuses
            .where((s) => s.kind == 'burn' && s.caster == caster)
            .firstOrNull;
        if (mine != null) {
          mine
            ..remaining = ticks
            ..pct = pct;
          return;
        }
        final rule = content.combat.statuses['burn'];
        final n = t.statuses.where((s) => s.kind == 'burn').length;
        if (n >= (rule?.maxStacks ?? 3)) return;
      case 'poison':
        final mine = t.statuses
            .where((s) => s.kind == 'poison' && s.caster == caster)
            .firstOrNull;
        if (mine != null) {
          mine.remaining = ticks;
          return;
        }
      case 'taunt':
        t.statuses.removeWhere((s) => s.kind == 'taunt');
      case 'buff':
      case 'debuff':
        final group = t.statuses
            .where(
              (s) =>
                  s.kind == kind && s.stat == stat && s.sourceKey == sourceKey,
            )
            .firstOrNull;
        if (group != null) {
          group
            ..stacks = math.min(group.stacks + 1, group.maxStacks)
            ..remaining = ticks
            ..pct = math.max(group.pct, pct);
          _emit(StatusApplied(tick, t.id, group.displayName, ticks));
          return;
        }
    }
    final s = StatusInst(
      kind: kind,
      remaining: ticks,
      appliedTick: tick,
      stat: stat,
      pct: pct,
      caster: caster,
      debuff: debuff,
      maxStacks: maxStacks,
      cleansable: cleansable,
      sourceKey: sourceKey,
      holder: holder,
    );
    t.statuses.add(s);
    _emit(StatusApplied(tick, t.id, s.displayName, ticks));
  }

  // ------------------------------------------------------------ timers

  double _chargeRate(Actor e) =>
      math.max(0, 1 + _passiveSum(e, 'enemy_charge_rate'));

  void _timers() {
    for (final a in _actorsInOrder()) {
      if (!a.alive) continue;
      // A status of N ticks is in force for the whole of its N ticks (so a
      // 3 s DoT ticks 3 times) and is removed in phase 3 of the tick after.
      for (final s in List<StatusInst>.of(a.statuses)) {
        if (s.remaining == 0) {
          final since = tick - s.appliedTick;
          if ((s.kind == 'burn' || s.kind == 'poison') &&
              since > 0 &&
              since % _ticksPerS == 0 &&
              !s.finalTick) {
            // Its last whole second still deals damage in phase 4 (an s-second
            // DoT ticks s times); _dots removes it after that tick.
            s.finalTick = true;
            continue;
          }
          a.statuses.remove(s);
          _emit(StatusExpired(tick, a.id, s.displayName));
        } else if (s.remaining > 0) {
          s.remaining--;
        }
      }
      for (final sh in a.shields) {
        sh.remaining--;
      }
      a.shields.removeWhere((s) => s.remaining <= 0 || s.amount <= 0);

      final enemy = a.side == Side.enemy;
      final paused = enemy && (a.silenced || a.controlled);
      final rate = enemy ? _chargeRate(a) : 1.0;
      // every_s passives (Temple Rites, Sun Barque, Elite Guard).
      for (final r in a.passives) {
        if (r.trigger != 'every_s' || r.everyS == null) continue;
        if (!paused) r.chargeMt += (1000 * rate).round();
        if (r.chargeMt >= _s2t(r.everyS!) * 1000) {
          r.chargeMt -= _s2t(r.everyS!) * 1000;
          _resolve(_Ctx(a, AttackKind.proc, r.key, scale: r.scale), r.effects);
        }
      }
      // Boss mechanics (C2 §6 phase 3).
      for (final m in a.mechanics) {
        final interval = _mechanicInterval(a, m);
        if (interval == null || m.done) continue;
        if (!paused) m.chargeMt += (1000 * rate).round();
        final warnT = _s2t(m.def.warnS ?? 0);
        final left = interval * 1000 - m.chargeMt;
        if (!m.warned && warnT > 0 && left <= warnT * 1000) {
          m.warned = true;
          _emit(
            MechanicWarn(
              tick,
              a.id,
              m.def.id,
              m.def.warnKey,
              (left / 1000).ceil(),
            ),
          );
        }
        if (m.chargeMt >= interval * 1000) {
          m.chargeMt -= interval * 1000;
          m.warned = false;
          _fireMechanic(a, m);
        }
      }
      // Humbaba's layers regrow.
      final rp = _radianceParams(a);
      if (rp != null) {
        final max = (rp['layers'] as num).toInt();
        if (a.layers < max) {
          if (!paused) a.layerRegrowMt += (1000 * rate).round();
          final every = _s2t(rp['regrow_every_s'] as num) * 1000;
          if (a.layerRegrowMt >= every) {
            a.layerRegrowMt -= every;
            if (a.layers == 0) a.layerHp = _layerSize(a);
            a.layers++;
            _emit(MechanicFire(tick, a.id, 'radiance_regrow'));
          }
        } else {
          a.layerRegrowMt = 0;
        }
      }
    }
    // Pet skill (combat §10): first cast 6 s into each wave, then every 12 s.
    final pet = _pet;
    if (pet != null && squadUnits.any((u) => u.alive)) {
      _petTimerMt -= 1000;
      if (_petTimerMt <= 0) {
        _petTimerMt += _s2t(content.pets.rules.cooldownS) * 1000;
        _petCast(pet);
      }
    }
  }

  /// Ticks between fires, or null for HP-triggered and start mechanics.
  int? _mechanicInterval(Actor boss, MechanicState m) {
    final d = m.def;
    final below = boss.hp < _maxHp(boss) * 0.5;
    if (d.atHpBelow != null) {
      if (!m.hpTriggered || d.thenEveryS == null) return null;
      return _s2t(d.thenEveryS!);
    }
    if (d.everyS == null) return null;
    if (below && d.everySBelowHalf != null) return _s2t(d.everySBelowHalf!);
    return _s2t(d.everyS!);
  }

  void _checkHpThresholds(Actor a) {
    for (final m in a.mechanics) {
      final at = m.def.atHpBelow;
      if (at == null || m.hpTriggered) continue;
      if (a.hp < _maxHp(a) * at) {
        m.hpTriggered = true;
        if (m.def.warnKey != null) {
          _emit(MechanicWarn(tick, a.id, m.def.id, m.def.warnKey, 0));
        }
        _fireMechanic(a, m);
        if (m.def.once == true && m.def.thenEveryS == null) m.done = true;
      }
    }
    // self_hp_below passives (Hold the Line).
    for (final r in a.passives.where((r) => r.trigger == 'self_hp_below')) {
      final key = '${a.id}|${r.key}';
      if (r.oncePer == 'run' && _runUsed.contains(key)) continue;
      if (a.hp < _maxHp(a) * (r.threshold ?? 0)) {
        _runUsed.add(key);
        _resolve(_Ctx(a, AttackKind.proc, r.key, scale: r.scale), r.effects);
      }
    }
  }

  void _fireMechanic(Actor boss, MechanicState m) {
    if (!boss.alive) return;
    _emit(MechanicFire(tick, boss.id, m.def.id));
    _resolve(
      _Ctx(boss, AttackKind.mechanic, '${boss.defId}.${m.def.id}'),
      m.def.effects,
    );
  }

  // ------------------------------------------------------------ DoT

  void _dots() {
    for (final a in _actorsInOrder()) {
      if (!a.alive) continue;
      for (final s in List<StatusInst>.of(a.statuses)) {
        final since = tick - s.appliedTick;
        if (since <= 0 || since % _ticksPerS != 0) continue;
        final caster = s.caster;
        if (caster == null) continue;
        switch (s.kind) {
          case 'burn':
            _damage(
              _Ctx(caster, AttackKind.proc, 'burn'),
              caster,
              a,
              flat: (s.pct * caster.baseAtk).floor(),
              dot: true,
            );
          case 'poison':
            final rule = content.combat.statuses['poison'];
            final ramp = 1 + (rule?.rampPerS ?? 0) * (since ~/ _ticksPerS - 1);
            _damage(
              _Ctx(caster, AttackKind.proc, 'poison'),
              caster,
              a,
              flat: (s.pct * caster.baseAtk * ramp).floor(),
              dot: true,
            );
          case 'death_roll':
            _damage(
              _Ctx(caster, AttackKind.mechanic, 'death_roll'),
              caster,
              a,
              flat: (s.pct * caster.baseAtk).floor(),
              dot: true,
            );
        }
        if (s.finalTick && a.statuses.remove(s)) {
          _emit(StatusExpired(tick, a.id, s.displayName));
        }
        if (!a.alive) break;
      }
    }
  }

  // ------------------------------------------------------------ attacks

  void _basicAttack(Actor a) {
    if (a.kind == ActorKind.unit || a.kind == ActorKind.helper) {
      final sk = a.unit!.skills.basic;
      a.basicCount++;
      var repeats = 1;
      for (final r in a.passives) {
        for (final e in r.effects) {
          if (e.type == EffectType.everyN &&
              e.action == 'basic_attack' &&
              a.basicCount % (e.n ?? 1) == 0 &&
              e.effect?.type == EffectType.repeatHit) {
            repeats = e.effect?.n ?? 2;
          }
        }
      }
      for (var i = 0; i < repeats; i++) {
        final ctx = _Ctx(a, AttackKind.basic, sk.id);
        final before = _hitsLanded;
        _countLanded = true;
        _resolve(ctx, sk.effects);
        _countLanded = false;
        final targets = ctx.basicTarget == null
            ? <Actor>[]
            : [ctx.basicTarget!];
        _emit(
          Attack(
            tick,
            a.id,
            [for (final t in ctx.hitThisUse) t.id],
            sk.id,
            AttackKind.basic,
          ),
        );
        if (_hitsLanded > before) {
          _gainEnergy(a, c.energy.basicHit);
          _fireOn(a, 'basic_hit', basicTarget: targets.firstOrNull, ctx0: ctx);
        }
      }
      return;
    }
    if (a.kind == ActorKind.minion) {
      final ctx = _Ctx(a, AttackKind.basic, 'chaos_spawn.basic');
      final t = _front(_sorted(_opponents(a)));
      if (t == null) return;
      _damage(ctx, a, t, pct: a.minionPct, single: true);
      _emit(Attack(tick, a.id, [t.id], ctx.skillId, AttackKind.basic));
      return;
    }
    // Enemies and bosses.
    a.basicCount++;
    final en = a.archetype?.everyN;
    if (en != null && a.basicCount % en.n == 0) {
      final ctx = _Ctx(a, AttackKind.basic, '${a.defId}.every_n');
      _resolve(ctx, [en.effect]);
      _emit(
        Attack(
          tick,
          a.id,
          [for (final t in ctx.prev) t.id],
          ctx.skillId,
          AttackKind.basic,
        ),
      );
      return;
    }
    final t = _enemyBasicTarget(a);
    if (t == null) return;
    final ctx = _Ctx(a, AttackKind.basic, '${a.defId}.basic')..prev = [t];
    final d = _damage(ctx, a, t, single: true);
    _emit(Attack(tick, a.id, [t.id], ctx.skillId, AttackKind.basic));
    if (d >= 0) {
      ctx.prev = [t];
      _resolve(ctx, a.basicEffects);
      _fireOn(a, 'basic_hit', basicTarget: t, ctx0: ctx);
    }
  }

  // ------------------------------------------------------------ triggers

  /// Fires [trigger] rules on [owner].
  void _fireOn(
    Actor owner,
    String trigger, {
    Actor? attacker,
    Actor? basicTarget,
    _Ctx? ctx0,
  }) {
    if (!owner.alive) return;
    for (final r in owner.passives) {
      if (r.trigger != trigger) continue;
      for (final e in r.effects) {
        final cd = e.cooldownPerTargetS;
        if (cd != null && attacker != null) {
          final key = '${r.key}|${attacker.id}';
          if ((owner.cooldownUntil[key] ?? -1) > tick) continue;
          // The cooldown starts when the proc lands.
          if (e.chance != null && !rng.chance(e.chance! / 100)) continue;
          owner.cooldownUntil[key] = tick + _s2t(cd);
          final ctx = _Ctx(owner, AttackKind.proc, r.key, scale: r.scale)
            ..attacker = attacker;
          _resolveOne(ctx, e);
          continue;
        }
        final ctx = _Ctx(owner, AttackKind.proc, r.key, scale: r.scale)
          ..attacker = attacker
          ..basicTarget = basicTarget
          ..prev = basicTarget == null ? const [] : [basicTarget];
        if (ctx0 != null) ctx.hitThisUse.addAll(ctx0.hitThisUse);
        _resolve(ctx, [e]);
      }
    }
  }

  /// Fires a trigger on a group of owners in slot order.
  void _fireTrigger(String trigger, List<Actor> owners) {
    for (final o in owners) {
      _fireOn(o, trigger);
    }
  }

  // ------------------------------------------------------------ deaths

  void _onDeath(Actor dead, Actor? killer) {
    if (!dead.alive) return;
    dead.alive = false;
    dead.everDied = true;
    dead.hp = 0;
    dead.shields.clear();
    dead.statuses.clear();
    _emit(Death(tick, dead.id));
    // Buffs that end when their holder falls (Voice of the Gods).
    for (final a in [...players, ...enemies]) {
      a.statuses.removeWhere((s) => s.holder == dead);
    }
    if (dead.side == Side.enemy) {
      final type = dead.isBossLike
          ? 'boss'
          : (dead.elite ? 'elite' : 'regular');
      _kills[type] = (_kills[type] ?? 0) + 1;
      if (killer != null && killer.side == Side.player && killer.alive) {
        _gainEnergy(killer, c.energy.kill);
        _fireOn(killer, 'kill');
      }
      return;
    }
    if (dead.kind != ActorKind.unit) return;
    final first = _firstFallen == null;
    _firstFallen ??= dead;
    // self_death (Valhalla-Bound), then ally_death (Chooser, Rebirth).
    for (final r in dead.passives.where((r) => r.trigger == 'self_death')) {
      final key = '${dead.id}|${r.key}';
      if (r.oncePer == 'run' && _runUsed.contains(key)) continue;
      _runUsed.add(key);
      final ctx = _Ctx(dead, AttackKind.proc, r.key, scale: r.scale)
        ..fallen = dead;
      _resolveSelfRevive(ctx, r.effects);
    }
    if (dead.alive) return;
    for (final p in List<Actor>.of(players)) {
      for (final r in p.passives.where((r) => r.trigger == 'ally_death')) {
        // A unit's own ally_death passive doesn't fire on itself; a squad
        // synergy (carried by one unit) covers its carrier too.
        if (p == dead && !r.key.startsWith('syn.')) continue;
        final key = '${p.id}|${r.key}';
        if (r.oncePer == 'run' && _runUsed.contains(key)) continue;
        final firstOnly = r.effects.any((e) => e.target == 'ally.first_fallen');
        if (firstOnly && !first) continue;
        if (dead.alive) break;
        // Synergy passives work even if their carrier is down.
        if (!p.alive && !r.key.startsWith('syn.')) continue;
        _runUsed.add(key);
        final ctx = _Ctx(p, AttackKind.proc, r.key, scale: r.scale)
          ..fallen = dead;
        _resolve(ctx, r.effects);
        if (ctx.revived != null) _onRevived(ctx.revived!);
      }
    }
  }

  void _resolveSelfRevive(_Ctx ctx, List<Effect> effects) {
    for (final e in effects) {
      if (e.type == EffectType.revive && e.target == 'self') {
        _reviveUnit(ctx.caster, (e.pct ?? 0) / 100);
        _onRevived(ctx.caster);
      }
    }
  }

  void _reviveUnit(Actor a, double pct) {
    a.alive = true;
    a.hp = math.max(1, (_maxHp(a) * pct).floor());
    _emit(Revive(tick, a.id));
    // Voice of the Gods is restored on revive (combat §8.1).
    for (final r in a.passives) {
      if (r.effects.any((e) => e.whileHolderAlive ?? false)) {
        _resolve(_Ctx(a, AttackKind.proc, r.key, scale: r.scale), r.effects);
      }
    }
  }

  void _onRevived(Actor revived) {
    for (final p in players.where((p) => p.alive)) {
      for (final r in p.passives.where((r) => r.trigger == 'ally_revived')) {
        final ctx = _Ctx(p, AttackKind.proc, r.key, scale: r.scale)
          ..revived = revived;
        _resolve(ctx, r.effects);
      }
    }
  }

  // ------------------------------------------------------------ spawns

  void _spawnEnemies(String enemyId, int n) {
    final def = content.enemyById[enemyId]!;
    final d = _waveD(_wave);
    for (var i = 0; i < n; i++) {
      String? row;
      int? pos;
      outer:
      for (final r in ['front', 'back']) {
        for (var p = 1; p <= 3; p++) {
          final id = _enemySlotId(r, p);
          if (!enemies.any((e) => e.alive && e.id == id)) {
            row = r;
            pos = p;
            break outer;
          }
        }
      }
      if (row == null) return;
      enemies.removeWhere((e) => e.id == _enemySlotId(row!, pos!));
      final a = _enemyActor(def, row, pos!, d);
      a.attackMt = _intervalMt(a);
      enemies.add(a);
      enemies.sort((x, y) => x.order.compareTo(y.order));
      _applyStaticPassives(a);
      _emit(Spawn(tick, a.id, a.defId));
    }
  }

  void _summonMinion(Actor caster, Effect e) {
    if (minion != null && minion!.alive) return;
    final md = content.units.minions[e.unit]!;
    final pct = (e.statPct ?? 0) / 100;
    final m =
        Actor(
            id: 'm',
            side: Side.player,
            kind: ActorKind.minion,
            order: 5,
            defId: md.id,
            element: md.element,
            baseMaxHp: math.max(1, (_maxHp(caster) * pct).floor()),
            baseAtk: math.max(1, (_atk(caster) * pct).floor()),
            baseDef: (_def(caster) * pct).floor(),
            baseSpd: 100,
            x: 272,
            y: 270,
            row: 'front',
          )
          ..minionPct = md.basicPct.toDouble()
          ..countsForWipe = md.countsForWipe
          ..expiresTick = tick + _ticksOf(e);
    m.attackMt = _intervalMt(m);
    minion = m;
    _emit(Spawn(tick, m.id, m.defId));
  }

  // ------------------------------------------------------------ pet

  void _petCast(PetDef pet) {
    final living = squadUnits.where((u) => u.alive).toList();
    if (living.isEmpty) return;
    final avgAtk =
        living.fold<double>(0, (s, u) => s + _atk(u)) / living.length;
    final p = Actor(
      id: 'pet',
      side: Side.player,
      kind: ActorKind.minion,
      order: 99,
      defId: pet.id,
      element: pet.element,
      baseMaxHp: 1,
      baseAtk: avgAtk.floor(),
      baseDef: 0,
      baseSpd: 100,
      x: 104,
      y: 304,
    );
    final ctx = _Ctx(p, AttackKind.pet, '${pet.id}.active', scale: _petScale);
    _resolve(ctx, pet.active);
    _emit(
      Attack(
        tick,
        'pet',
        [for (final t in ctx.prev) t.id],
        ctx.skillId,
        AttackKind.pet,
      ),
    );
  }

  // ------------------------------------------------------------ scripted

  void _scripted(_Ctx ctx, Effect e) {
    final p = e.params ?? const {};
    switch (e.handler) {
      case 'same_target_stack':
        return; // read in _coilBonus during damage
      case 'death_roll':
        final opp = _sorted(
          _playerTargets().where((x) => x.kind == ActorKind.unit).toList(),
        );
        final t = _pickRandom(opp);
        if (t == null) return;
        _rollDamage = 0;
        _rollBoss = ctx.caster;
        _applyStatus(
          ctx,
          t,
          'death_roll',
          _s2t(p['stun_s'] as num),
          pct: (p['dps_pct_atk'] as num) / 100,
        );
      case 'radiance_layers':
        final a = ctx.caster;
        a.layers = (p['layers'] as num).toInt();
        a.layerHp = _layerSize(a);
        a.layerRegrowMt = 0;
      default:
        throw StateError('unknown scripted handler ${e.handler}');
    }
  }

  Map<String, dynamic>? _radianceParams(Actor a) {
    for (final m in a.mechanics) {
      for (final e in m.def.effects) {
        if (e.type == EffectType.scripted && e.handler == 'radiance_layers') {
          return e.params;
        }
      }
    }
    return null;
  }

  int _layerSize(Actor a) {
    final p = _radianceParams(a);
    if (p == null) return 0;
    return math.max(
      1,
      (a.baseMaxHp * (p['layer_pct_max_hp'] as num) / 100).floor(),
    );
  }

  /// Apep's Coils: repeated hits on the same target +6% each (max 5).
  double _coilBonus(Actor src, Actor tgt) {
    for (final r in src.passives) {
      for (final e in r.effects) {
        if (e.type == EffectType.scripted && e.handler == 'same_target_stack') {
          final p = e.params ?? const {};
          if (src.coilTarget == tgt) {
            src.coilStacks = math.min(
              src.coilStacks + 1,
              (p['max_stacks'] as num).toInt(),
            );
          } else {
            src.coilTarget = tgt;
            src.coilStacks = 0;
          }
          return src.coilStacks * (p['pct_per_stack'] as num) / 100 * r.scale;
        }
      }
    }
    return 0;
  }

  /// Sobek's Death Roll ends when the squad deals the break amount to him.
  void _deathRollDamage(Actor tgt, int dealt) {
    final boss = _rollBoss;
    if (boss == null || tgt != boss || dealt <= 0) return;
    _rollDamage += dealt;
    final p = boss.mechanics
        .expand((m) => m.def.effects)
        .firstWhere((e) => e.handler == 'death_roll')
        .params!;
    if (_rollDamage >=
        boss.baseMaxHp * (p['break_pct_boss_max_hp'] as num) / 100) {
      for (final a in players) {
        final before = a.statuses.length;
        a.statuses.removeWhere((s) => s.kind == 'death_roll');
        if (a.statuses.length != before) {
          _emit(StatusExpired(tick, a.id, 'death_roll'));
        }
      }
      _rollBoss = null;
    }
  }
}

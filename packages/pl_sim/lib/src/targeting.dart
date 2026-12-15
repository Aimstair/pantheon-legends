// Targeting, C2 §6.2 and combat §4. Ties break by slot order.
part of 'sim.dart';

extension _Targeting on BattleSim {
  List<Actor> _opponents(Actor caster) {
    if (caster.side != Side.player) return _playerTargets();
    final living = enemies.where((e) => e.alive).toList();
    // Legend twist "only the enemy front row can be hit" (Thermopylae).
    if (stage.rules.frontRowOnly) {
      final front = living.where((e) => e.row == 'front').toList();
      if (front.isNotEmpty) return front;
    }
    return living;
  }

  /// `ally.*` targets. In boss and enemy data the sides flip (C3 §6.3): a
  /// boss's `ally.front_row` is the player's front row, so `ally.*` always
  /// resolves on the player side; an enemy's own side is `enemy.allies`.
  List<Actor> _allies(Actor caster) => _playerTargets();

  /// Living, targetable player-side actors (squad, helper, minion).
  List<Actor> _playerTargets() => [
    ...players.where((p) => p.alive),
    if (minion != null && minion!.alive) minion!,
  ];

  bool _isFrontRow(Actor a) {
    if (a.side == Side.enemy) return a.row == 'front';
    if (a.kind == ActorKind.minion) return true;
    if (a.row == 'front') return true;
    // Bull of Heaven's Charge: the back row counts as front for a while.
    return _exposeBackUntil > tick && a.kind != ActorKind.helper;
  }

  /// The frontmost living opponent: front row lowest pos, else back row.
  Actor? _front(List<Actor> opp) {
    if (opp.isEmpty) return null;
    final front = opp.where(_isFrontRow).toList();
    final pool = front.isNotEmpty ? front : opp;
    pool.sort(_byPosThenOrder);
    return pool.first;
  }

  int _byPosThenOrder(Actor a, Actor b) {
    final p = a.pos.compareTo(b.pos);
    return p != 0 ? p : a.order.compareTo(b.order);
  }

  Actor? _pickRandom(List<Actor> xs) =>
      xs.isEmpty ? null : xs[rng.nextInt(xs.length)];

  List<Actor> _pickRandomN(List<Actor> xs, int n) {
    final pool = List<Actor>.of(xs);
    final out = <Actor>[];
    while (out.length < n && pool.isNotEmpty) {
      out.add(pool.removeAt(rng.nextInt(pool.length)));
    }
    return out;
  }

  double _dist(Actor a, Actor b) {
    final dx = a.x - b.x;
    final dy = a.y - b.y;
    return math.sqrt(dx * dx + dy * dy);
  }

  /// Nearest living opponent of [from] not in [exclude]; ties to lower slot.
  Actor? _nearest(Actor from, List<Actor> opp, Set<Actor> exclude) {
    Actor? best;
    var bd = double.infinity;
    for (final o in opp) {
      if (exclude.contains(o)) continue;
      final d = _dist(from, o);
      if (d < bd - 1e-9 ||
          (d - bd).abs() <= 1e-9 && best != null && o.order < best.order) {
        best = o;
        bd = d;
      }
    }
    return best;
  }

  List<Actor> _adjacentEnemies(Actor a) => enemies.where((e) {
    if (!e.alive || e == a) return false;
    if (e.row == a.row && (e.pos - a.pos).abs() == 1) return true;
    return e.row != a.row && e.pos == a.pos;
  }).toList();

  List<Actor> _adjacentPlayers(Actor a) {
    const adj = {
      Slot.fl: [Slot.fr, Slot.bl],
      Slot.fr: [Slot.fl, Slot.br],
      Slot.bl: [Slot.br, Slot.fl],
      Slot.br: [Slot.bl, Slot.fr],
    };
    final s = adj[a.slot] ?? const <Slot>[];
    return players.where((p) => p.alive && s.contains(p.slot)).toList();
  }

  Actor? _lowest(List<Actor> xs, double Function(Actor) key) {
    Actor? best;
    for (final x in xs) {
      if (best == null || key(x) < key(best)) best = x;
    }
    return best;
  }

  Actor? _highest(List<Actor> xs, double Function(Actor) key) {
    Actor? best;
    for (final x in xs) {
      if (best == null || key(x) > key(best)) best = x;
    }
    return best;
  }

  List<Actor> _sorted(List<Actor> xs) =>
      xs..sort((a, b) => a.order.compareTo(b.order));

  double _hpPct(Actor a) => a.hp / math.max(1, _maxHp(a));

  /// Resolves a C3 §6.3 target from the caster's side.
  List<Actor> _targets(_Ctx ctx, Effect e) {
    final caster = ctx.caster;
    final t = e.target ?? 'self';
    final n = e.n ?? 1;
    final opp = _sorted(_opponents(caster));
    final allies = _sorted(_allies(caster));
    switch (t) {
      case 'self':
        return caster.alive ? [caster] : [];
      case 'same':
        return ctx.prev.where((x) => x.alive).toList();
      case 'front':
        final f = _front(opp);
        return f == null ? [] : [f];
      case 'random':
        final r = _pickRandom(opp);
        return r == null ? [] : [r];
      case 'random_n':
        return _pickRandomN(opp, n);
      case 'all':
        return opp;
      case 'enemy.all':
        return _sorted(enemies.where((x) => x.alive).toList());
      case 'all_except_front':
        final f = _front(opp);
        return opp.where((x) => x != f).toList();
      case 'lowest_hp':
        final r = _lowest(opp, (x) => x.hp.toDouble());
        return r == null ? [] : [r];
      case 'next_lowest_hp':
        final r = _lowest(
          opp.where((x) => !ctx.prev.contains(x)).toList(),
          (x) => x.hp.toDouble(),
        );
        return r == null ? [] : [r];
      case 'highest_hp':
        final r = _highest(opp, (x) => x.hp.toDouble());
        return r == null ? [] : [r];
      case 'highest_atk':
        final r = _highest(opp, (x) => _atk(x));
        return r == null ? [] : [r];
      case 'highest_atk_n':
        final xs = List<Actor>.of(opp)
          ..sort((a, b) {
            final d = _atk(b).compareTo(_atk(a));
            return d != 0 ? d : a.order.compareTo(b.order);
          });
        return xs.take(n).toList();
      case 'back_most':
        final back = opp.where((x) => !_isFrontRow(x)).toList()
          ..sort(_byPosThenOrder);
        if (back.isNotEmpty) return [back.first];
        final f = _front(opp);
        return f == null ? [] : [f];
      case 'front_row':
        final fr = opp.where(_isFrontRow).toList();
        return fr.isNotEmpty ? fr : opp;
      case 'back_row':
        return opp.where((x) => !_isFrontRow(x)).toList();
      case 'chain':
        final first = _front(opp);
        if (first == null) return [];
        final out = [first];
        final hit = {first};
        while (out.length < n) {
          final nx = _nearest(out.last, opp, hit);
          if (nx == null) break;
          out.add(nx);
          hit.add(nx);
        }
        ctx.chainFirst = first;
        return out;
      case 'chain_first':
        final f = ctx.chainFirst;
        return f != null && f.alive ? [f] : [];
      case 'chain_next':
        final from =
            ctx.basicTarget ?? (ctx.prev.isNotEmpty ? ctx.prev.first : null);
        if (from == null) return [];
        final out = <Actor>[];
        final hit = {...ctx.hitThisUse};
        var cur = from;
        while (out.length < n) {
          final nx = _nearest(cur, opp, hit);
          if (nx == null) break;
          out.add(nx);
          hit.add(nx);
          cur = nx;
        }
        return out;
      case 'adjacent':
        final p = ctx.prevEnemy.isNotEmpty ? ctx.prevEnemy.first : null;
        return p == null ? [] : _adjacentEnemies(p);
      case 'attacker':
        final a = ctx.attacker;
        return a != null && a.alive ? [a] : [];
      case 'marked':
        return opp.where((x) => x.hasStatus('mark')).toList();
      // ---- our side
      case 'ally.all':
      case 'ally.all_split':
        return allies;
      case 'enemy.allies':
        return _sorted(enemies.where((x) => x.alive && x != caster).toList());
      case 'ally.front_row':
        return allies.where(_isFrontRow).toList();
      case 'ally.back_row':
        return allies.where((x) => !_isFrontRow(x)).toList();
      case 'ally.lowest_hp':
        // C3 §6.1 keeps lowest_hp (current HP) and lowest_hp_pct apart.
        final r = _lowest(allies, (x) => x.hp.toDouble());
        return r == null ? [] : [r];
      case 'ally.lowest_hp_pct':
        final r = _lowest(allies, _hpPct);
        return r == null ? [] : [r];
      case 'ally.least_energy':
        final pool = allies
            .where((x) => x.hasEnergy && x != (ctx.isUlt ? caster : null))
            .where((x) => !(ctx.kind == AttackKind.proc && x == ctx.attacker))
            .toList();
        final r = _lowest(pool, (x) => x.energy.toDouble());
        return r == null ? [] : [r];
      case 'ally.adjacent':
        return caster.side == Side.player ? _adjacentPlayers(caster) : [];
      case 'ally.first_fallen':
        final f = ctx.fallen;
        return f == null ? [] : [f];
      case 'ally.revived':
        final r = ctx.revived;
        return r == null ? [] : [r];
      case 'ally.any':
        final r = ctx.lethalTarget;
        return r == null ? [] : [r];
      case 'ally.random':
        final r = _pickRandom(allies);
        return r == null ? [] : [r];
      case 'ally.slot_minion':
        return [];
      default:
        if (t.startsWith('ally.role.')) {
          final role = t.substring(10);
          return allies.where((x) => x.roles.contains(role)).toList();
        }
        throw StateError('unknown target $t');
    }
  }

  /// An enemy's basic-attack target (combat §4.2): taunt first.
  Actor? _enemyBasicTarget(Actor e) {
    final opp = _sorted(_playerTargets());
    if (opp.isEmpty) return null;
    StatusInst? taunt;
    Actor? taunter;
    for (final p in opp) {
      for (final s in p.statuses) {
        if (s.kind == 'taunt' &&
            (taunt == null || s.appliedTick >= taunt.appliedTick)) {
          taunt = s;
          taunter = p;
        }
      }
    }
    if (taunter != null) return taunter;
    switch (e.targeting) {
      case 'random':
        return _pickRandom(opp);
      case 'lowest_hp_pct':
        return _lowest(opp, _hpPct);
      default: // front_row
        final fr = opp.where(_isFrontRow).toList();
        return _pickRandom(fr.isNotEmpty ? fr : opp);
    }
  }
}

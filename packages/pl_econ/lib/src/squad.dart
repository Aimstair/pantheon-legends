// Builds the frozen battle snapshot (C2 §8) from owned units: stat pipeline
// (combat §2.3) with the squad's synergy bonuses (combat §5), Blessings
// (combat §8) and the pet passive (combat §10) in the bonus pool.
import 'dart:math' as math;

import 'package:meta/meta.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';

import 'stat_pipeline.dart';

/// One owned unit as it goes into battle.
@immutable
class UnitBuild {
  const UnitBuild(
    this.unitId, {
    this.level = 1,
    this.ascension = 0,
    this.shiny = false,
    this.ultLevel = 1,
    this.passiveLevel = 1,
    this.blessingId,
  });

  final String unitId;
  final int level;
  final int ascension;
  final bool shiny;
  final int ultLevel;
  final int passiveLevel;
  final String? blessingId;
}

const _poolStats = {
  'hp': Stat.hp,
  'atk': Stat.atk,
  'def': Stat.def,
  'spd': Stat.spd,
  'energy_gain': Stat.energyGain,
};

/// Stats whose Blessing / pet lines are flat points (combat §2.3 step 4).
const _flatStats = {
  'crit': Stat.crit,
  'crit_dmg': Stat.critDmg,
  'dodge': Stat.dodge,
};

class SquadBuilder {
  SquadBuilder(this.content) : pipeline = StatPipeline(content);

  final Content content;
  final StatPipeline pipeline;

  /// The active synergy bonuses for a squad (combat §5): pantheon signature
  /// stat, Tablet of Destinies by primary role, Balanced Court. Counts the
  /// squad only, never the helper or pet.
  ({Map<Stat, double> pool, Map<String, double> extra}) synergyFor(
    UnitDef unit,
    List<UnitDef> squad,
  ) {
    final pool = <Stat, double>{};
    final extra = <String, double>{};
    void add(String stat, double v) {
      final s = _poolStats[stat];
      if (s != null) {
        pool[s] = (pool[s] ?? 0) + v;
      } else {
        extra[stat] = (extra[stat] ?? 0) + v;
      }
    }

    final counts = <String, int>{};
    for (final u in squad) {
      counts[u.pantheon] = (counts[u.pantheon] ?? 0) + 1;
    }
    final syn = content.synergies;
    counts.forEach((pantheon, n) {
      final p = syn.pantheon[pantheon];
      if (p == null) return;
      num? pct;
      for (var k = n; k >= 2 && pct == null; k--) {
        pct = p.pct[k];
      }
      if (pct == null) return;
      final v = pct / 100;
      if (p.stat == 'tablet') {
        for (final s
            in syn.tabletByRole[unit.roles.first] ?? const <String>[]) {
          add(s, v);
        }
      } else {
        add(p.stat, v);
      }
    });
    final bc = syn.balancedCourt;
    final primaries = squad.map((u) => u.roles.first).toSet();
    if (bc.requiresRoles.every(primaries.contains)) {
      for (final s in const ['hp', 'atk', 'def']) {
        add(s, bc.pctAllStats / 100);
      }
    }
    return (pool: pool, extra: extra);
  }

  /// Attunement multiplier for a Blessing on a unit (combat §8.2).
  double attunement(BlessingDef b, UnitDef u) {
    final a = content.blessings.rules.attunement;
    final tags = b.tags.where((t) => t != 'tempo' || a.tempoAttunes).toSet();
    final matching = u.roles.where(tags.contains).length;
    if (matching >= 2 && b.tags.length >= 2 && u.roles.length >= 2) {
      return a.hybridBoth;
    }
    return matching >= 1 ? a.single : 1.0;
  }

  UnitSnapshot snapshot(
    UnitBuild b, {
    List<UnitDef> squad = const [],
    bool inSquad = true,
    PetSnapshot? pet,
  }) {
    final u =
        content.unitById[b.unitId] ??
        (throw ArgumentError('unknown unit ${b.unitId}'));
    final pool = <Stat, double>{};
    final flat = <Stat, double>{};
    final extra = <String, double>{};
    void addPool(String stat, double v) {
      final s = _poolStats[stat];
      final f = _flatStats[stat];
      if (s != null) {
        pool[s] = (pool[s] ?? 0) + v;
      } else if (f != null) {
        flat[f] = (flat[f] ?? 0) + v;
      } else {
        extra[stat] = (extra[stat] ?? 0) + v;
      }
    }

    if (inSquad) {
      final syn = synergyFor(u, squad);
      syn.pool.forEach((s, v) => pool[s] = (pool[s] ?? 0) + v);
      syn.extra.forEach((s, v) => extra[s] = (extra[s] ?? 0) + v);
    }

    double scale = 1.0;
    final blessing = b.blessingId == null
        ? null
        : content.blessingById[b.blessingId];
    if (blessing != null) {
      scale = attunement(blessing, u);
      for (final e in blessing.effects) {
        if (e.type != EffectType.passiveStat || e.target != 'self') continue;
        addPool(e.stat!, (e.pct ?? 0) / 100 * scale);
      }
    }

    if (pet != null && inSquad) {
      final pd = content.petById[pet.petId];
      if (pd != null && pd.passive.type == EffectType.passiveStat) {
        final r = content.pets.rules;
        final lvl =
            1 +
            (r.levelScaleAtMax - 1) *
                (pet.level - 1) /
                math.max(1, r.levelMax - 1);
        final m =
            lvl *
            (r.ascensionMult[pet.ascension] ?? 1.0) *
            (pet.shiny ? r.shinyMult : 1.0);
        addPool(pd.passive.stat!, (pd.passive.pct ?? 0) / 100 * m);
      }
    }

    final f = pipeline.compute(
      u,
      level: b.level,
      ascension: b.ascension,
      shiny: b.shiny,
      modifiers: StatModifiers(bonusPool: pool, flat: flat),
    );
    return UnitSnapshot(
      unitId: u.id,
      hp: f.hp,
      atk: f.atk,
      def: f.def,
      spd: f.spd,
      crit: f.crit,
      critDmg: f.critDmg,
      energyGain: f.energyGain,
      dodge: f.dodge,
      level: b.level,
      ascension: b.ascension,
      shiny: b.shiny,
      ultLevel: b.ultLevel,
      passiveLevel: b.passiveLevel,
      blessingId: b.blessingId,
      blessingScale: scale,
      bonus: extra,
    );
  }

  SquadSnapshot build(
    Map<Slot, UnitBuild> units, {
    UnitBuild? helper,
    PetSnapshot? pet,
  }) {
    final defs = [for (final b in units.values) content.unitById[b.unitId]!];
    return SquadSnapshot(
      units: {
        for (final e in units.entries)
          e.key: snapshot(e.value, squad: defs, pet: pet),
      },
      helper: helper == null ? null : snapshot(helper, inSquad: false),
      pet: pet,
    );
  }
}

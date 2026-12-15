// The stat pipeline, combat §2.2–§2.3. Shapes only: every constant comes
// from combat.json (C3 §5).
import 'package:meta/meta.dart';
import 'package:pl_content/pl_content.dart';

/// Stats that take part in the pipeline.
enum Stat {
  hp,
  atk,
  def,
  spd,
  crit,
  critDmg,
  energyGain,
  dodge,
  damageReduction,
}

/// HP, ATK and DEF: the stats level, tier, Ascension and shiny scale ("all
/// stats" in combat §1).
const coreStats = {Stat.hp, Stat.atk, Stat.def};

/// Everything added on top of a unit's own stats before battle.
///
/// [bonusPool] holds the percentage bonuses of combat §2.3 step 3 (gear %,
/// set 2-piece, Blessing, pantheon, Balanced Court, pet passive, Tablet) as
/// fractions; they are added together and applied once. [flat] holds the
/// step 4 flat additions (gear flat, Blessing flat, pet flat) in stat units
/// (CRIT 0.05 = +5 points).
@immutable
class StatModifiers {
  const StatModifiers({this.bonusPool = const {}, this.flat = const {}});

  static const none = StatModifiers();

  final Map<Stat, double> bonusPool;
  final Map<Stat, double> flat;

  /// Combines sources: pools add, flats add (combat §2.3, "why a pool").
  StatModifiers operator +(StatModifiers o) => StatModifiers(
    bonusPool: _sum(bonusPool, o.bonusPool),
    flat: _sum(flat, o.flat),
  );

  static Map<Stat, double> _sum(Map<Stat, double> a, Map<Stat, double> b) => {
    for (final s in {...a.keys, ...b.keys}) s: (a[s] ?? 0) + (b[s] ?? 0),
  };
}

/// Stats as numbers before battle rounding.
@immutable
class StatValues {
  const StatValues(this.values);

  final Map<Stat, double> values;

  double operator [](Stat s) => values[s] ?? 0;

  @override
  String toString() => values.entries
      .map((e) => '${e.key.name} ${e.value.toStringAsFixed(4)}')
      .join(', ');
}

/// Final stats, frozen for a battle. HP, ATK and DEF are whole numbers,
/// rounded down (combat §1, §2.4); rates stay fractions.
@immutable
class FinalStats {
  const FinalStats({
    required this.hp,
    required this.atk,
    required this.def,
    required this.spd,
    required this.crit,
    required this.critDmg,
    required this.energyGain,
    required this.dodge,
    required this.damageReduction,
  });

  final int hp;
  final int atk;
  final int def;
  final double spd;
  final double crit;
  final double critDmg;
  final double energyGain;
  final double dodge;
  final double damageReduction;

  @override
  String toString() =>
      'HP $hp · ATK $atk · DEF $def · SPD ${_n(spd)} · '
      'CRIT ${_pct(crit)} · CRIT DMG ${_pct(critDmg)} · '
      'Energy gain ${_pct(energyGain)}';

  /// Debug text only (not player-facing): up to 2 decimals, no trailing 0s.
  static String _n(double v) =>
      v.toStringAsFixed(2).replaceFirst(RegExp(r'\.?0+$'), '');
  static String _pct(double v) => '${_n(v * 100)}%';
}

/// `pl_econ.statPipeline` (C2 §6): builds a unit's final stats.
class StatPipeline {
  StatPipeline(this.content);

  final Content content;

  /// Guards whole-number results against binary rounding (e.g. 1514.9999…
  /// for an exact 1515) before rounding down. Not a balance number.
  static const _floorEpsilon = 1e-9;

  CombatConstants get _k => content.constants;

  /// The role template, blended 60/40 for hybrids (combat §2.1).
  StatValues template(UnitDef unit) {
    final primary = _role(unit.primaryRole);
    final secondaryRole = unit.secondaryRole;
    double blend(double Function(RoleTemplate) f) => secondaryRole == null
        ? f(primary)
        : f(primary) * _k.hybridBlend.primary +
              f(_role(secondaryRole)) * _k.hybridBlend.secondary;
    return StatValues({
      Stat.hp: blend((r) => r.hp),
      Stat.atk: blend((r) => r.atk),
      Stat.def: blend((r) => r.def),
      Stat.spd: blend((r) => r.spd),
      Stat.crit: blend((r) => r.crit),
      Stat.critDmg: blend((r) => r.critDmg),
      Stat.energyGain: blend((r) => r.energyGain),
    });
  }

  /// Step 1, base stats (combat §2.2):
  /// HP/ATK/DEF = template × (1 + tweak) × tierMult × levelFactor;
  /// SPD and Energy gain = template × (1 + tweak); CRIT and CRIT DMG =
  /// template + tweak points.
  StatValues base(UnitDef unit, {required int level}) {
    final tier = _k.tiers[unit.tier];
    if (tier == null) throw ArgumentError('${unit.id}: no tier ${unit.tier}');
    if (level < 1 || level > tier.levelCap) {
      throw RangeError.range(level, 1, tier.levelCap, 'level', unit.id);
    }
    final t = template(unit);
    final tweak = _tweaks(unit);
    final levelFactor = 1 + _k.levelFactorPerLevel * (level - 1);
    double scaled(Stat s) =>
        t[s] * (1 + (tweak[s] ?? 0)) * tier.mult * levelFactor;
    return StatValues({
      Stat.hp: scaled(Stat.hp),
      Stat.atk: scaled(Stat.atk),
      Stat.def: scaled(Stat.def),
      Stat.spd: t[Stat.spd] * (1 + (tweak[Stat.spd] ?? 0)),
      Stat.energyGain: t[Stat.energyGain] * (1 + (tweak[Stat.energyGain] ?? 0)),
      Stat.crit: t[Stat.crit] + (unit.tweak['crit_points'] ?? 0),
      Stat.critDmg: t[Stat.critDmg] + (unit.tweak['crit_dmg_points'] ?? 0),
      Stat.dodge: 0,
      Stat.damageReduction: 0,
    });
  }

  /// Steps 1–5 of combat §2.3.
  FinalStats compute(
    UnitDef unit, {
    required int level,
    required int ascension,
    bool shiny = false,
    StatModifiers modifiers = StatModifiers.none,
  }) {
    final asc = _k.ascensionMult[ascension];
    if (asc == null) {
      throw RangeError.value(ascension, 'ascension', 'no Ascension multiplier');
    }
    final b = base(unit, level: level);
    final v = <Stat, double>{};
    for (final s in Stat.values) {
      // 2. Core multipliers: Ascension, then shiny (HP, ATK, DEF only).
      var x = b[s];
      if (coreStats.contains(s)) {
        x *= 1 + asc;
        if (shiny) x *= 1 + _k.shinyMult;
      }
      // 3. Bonus pool, added together then applied once.
      x *= 1 + (modifiers.bonusPool[s] ?? 0);
      // 4. Flat additions.
      x += modifiers.flat[s] ?? 0;
      v[s] = x;
    }
    // 5. Caps.
    final caps = _k.caps;
    int floor(Stat s) => (v[s]! + _floorEpsilon).floor();
    return FinalStats(
      hp: floor(Stat.hp),
      atk: floor(Stat.atk),
      def: floor(Stat.def),
      spd: v[Stat.spd]!,
      crit: _min(v[Stat.crit]!, caps.crit),
      critDmg: v[Stat.critDmg]!,
      energyGain: v[Stat.energyGain]!,
      dodge: _min(v[Stat.dodge]!, caps.dodge),
      damageReduction: _min(v[Stat.damageReduction]!, caps.damageReduction),
    );
  }

  RoleTemplate _role(String role) =>
      _k.roles[role] ?? (throw ArgumentError('unknown role $role'));

  /// Fraction tweaks by stat; `*_points` tweaks are flat and handled apart.
  static const _tweakKeys = {
    'hp': Stat.hp,
    'atk': Stat.atk,
    'def': Stat.def,
    'spd': Stat.spd,
    'energy_gain': Stat.energyGain,
  };
  static const _pointKeys = {'crit_points', 'crit_dmg_points'};

  Map<Stat, double> _tweaks(UnitDef unit) {
    final out = <Stat, double>{};
    unit.tweak.forEach((k, v) {
      final s = _tweakKeys[k];
      if (s != null) {
        out[s] = v;
      } else if (!_pointKeys.contains(k)) {
        throw ArgumentError('${unit.id}: unknown tweak "$k"');
      }
    });
    return out;
  }

  static double _min(double a, double b) => a < b ? a : b;
}

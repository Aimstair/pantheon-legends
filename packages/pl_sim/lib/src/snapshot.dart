// Battle inputs, C2 §8: the frozen squad and the stage.
import 'package:meta/meta.dart';
import 'package:pl_content/pl_content.dart';

import 'infinite.dart';

export 'infinite.dart' show InfiniteGen;

/// Player-side slots in action order (C2 §6).
enum Slot { fl, fr, bl, br, helper }

extension SlotInfo on Slot {
  bool get isFront => this == Slot.fl || this == Slot.fr;
  bool get isBack => this == Slot.bl || this == Slot.br;
}

/// One unit's frozen battle stats (C2 §3), built by `pl_econ` from the stat
/// pipeline (combat §2.3). Rates are fractions here; the sim converts them to
/// basis points when the battle starts.
@immutable
class UnitSnapshot {
  const UnitSnapshot({
    required this.unitId,
    required this.hp,
    required this.atk,
    required this.def,
    required this.spd,
    required this.crit,
    required this.critDmg,
    required this.energyGain,
    this.dodge = 0,
    this.level = 1,
    this.ascension = 0,
    this.shiny = false,
    this.ultLevel = 1,
    this.passiveLevel = 1,
    this.blessingId,
    this.blessingScale = 1.0,
    this.bonus = const {},
  });

  final String unitId;
  final int hp;
  final int atk;
  final int def;
  final double spd;
  final double crit;
  final double critDmg;
  final double energyGain;
  final double dodge;
  final int level;
  final int ascension;
  final bool shiny;

  /// Skill enhancement levels 1–5 (combat §9).
  final int ultLevel;
  final int passiveLevel;

  /// The equipped Blessing and its Attunement multiplier (combat §8.2). Its
  /// stat lines are already in the stats above; the sim runs its battle-time
  /// effects (heal triggers, the squad buff, starting Energy).
  final String? blessingId;
  final double blessingScale;

  /// Pre-battle non-core bonuses from the pipeline, as fractions, keyed by
  /// C3 §6.4 stat names (`lifesteal`, `healing`, `shield_given`,
  /// `shield_received`, `ult_damage`, `taunt_duration`, ...).
  final Map<String, double> bonus;
}

@immutable
class PetSnapshot {
  const PetSnapshot({
    required this.petId,
    this.level = 1,
    this.ascension = 0,
    this.shiny = false,
  });

  final String petId;
  final int level;
  final int ascension;
  final bool shiny;
}

/// The 4 squad units by slot, plus the optional helper and pet (C2 §8).
@immutable
class SquadSnapshot {
  const SquadSnapshot({required this.units, this.helper, this.pet});

  /// fl, fr, bl, br. A slot may be empty.
  final Map<Slot, UnitSnapshot> units;
  final UnitSnapshot? helper;
  final PetSnapshot? pet;
}

enum StageMode { story, legend, infinite, raid, tutorial }

/// Battle-wide rule switches: the tutorial cold open and Legend twists
/// (stages.json) set them; normal stages use the defaults.
@immutable
class StageRules {
  const StageRules({
    this.alliesInvulnerable = false,
    this.manualUltOnly,
    this.startEnergy = const {},
    this.energyGainMult = 1.0,
    this.noHealing = false,
    this.frontRowOnly = false,
  });

  final bool alliesInvulnerable;

  /// When set, only this unit's ultimate can be cast (cold open: Zeus).
  final String? manualUltOnly;

  /// Energy (0–100) given to units by unit id at run start.
  final Map<String, num> startEnergy;
  final double energyGainMult;
  final bool noHealing;

  /// Legend twist `enemy_targeting: front_row_only` (Thermopylae): while
  /// any enemy front-row unit lives, player attacks can only hit the front
  /// row.
  final bool frontRowOnly;
}

/// A stage: its waves (with D), chapter, mode and rules (C2 §8).
@immutable
class StageSpec {
  const StageSpec({
    required this.id,
    required this.mode,
    required this.chapter,
    required this.waves,
    this.rules = const StageRules(),
    this.raidDurationS,
    this.endless,
    this.twist,
  });

  final String id;
  final StageMode mode;
  final int chapter;
  final List<WaveDef> waves;
  final StageRules rules;

  /// Raids: one wave on a timer (C2 §5).
  final num? raidDurationS;

  /// Infinite: waves are generated at wave start; [waves] is empty and the
  /// run only ends on a wipe (C2 §5).
  final InfiniteGen? endless;

  /// Legend twist id (stages.json), for the hint shown before the stage.
  final LegendTwist? twist;

  bool get isEndless => endless != null;

  /// An Infinite run for [chapter] (stages.json `infinite.per_chapter`).
  /// Its seed uses stage id `infinite_<chapter>` (C2 §6.1).
  factory StageSpec.infinite(Content content, int chapter) => StageSpec(
    id: 'infinite_$chapter',
    mode: StageMode.infinite,
    chapter: chapter,
    waves: const [],
    endless: InfiniteGen(content, chapter),
  );

  /// A Legend Stage (stages.json `legend.stages`). The stage's D applies to
  /// every wave (C3 §4: one D per stage); its twist sets the rules.
  factory StageSpec.legend(Content content, String id) {
    final l = content.stages.legend.stages.firstWhere(
      (x) => x.id == id,
      orElse: () => throw ArgumentError('no Legend Stage $id'),
    );
    final rule = l.twist?.rule ?? const <String, dynamic>{};
    final hpMult = (rule['enemy_hp_mult'] as num?)?.toDouble();
    final eliteEvery = rule['every_wave_has_elite'] == true;
    final waves = [
      for (final w in l.waves)
        w.copyWith(
          d: w.d ?? l.d,
          enemyHpMult: hpMult ?? w.enemyHpMult,
          slots: eliteEvery ? _withElite(w.slots) : w.slots,
        ),
    ];
    final heal = rule['healing_mult'] as num?;
    return StageSpec(
      id: l.id,
      mode: StageMode.legend,
      chapter: l.chapter,
      waves: waves,
      twist: l.twist,
      rules: StageRules(
        frontRowOnly: rule['enemy_targeting'] == 'front_row_only',
        noHealing: heal != null && heal <= 0,
        energyGainMult: (rule['energy_gain_mult'] as num?)?.toDouble() ?? 1.0,
      ),
    );
  }

  /// Twist `every_wave_has_elite` (Nemea): a wave with no Elite makes its
  /// first enemy (data order) an Elite with no Elite skill. GAP: the docs
  /// don't say which enemy leads or which skill it has (modes report).
  static List<WaveSlot> _withElite(List<WaveSlot> slots) {
    if (slots.any((s) => s.elite ?? false)) return slots;
    final i = slots.indexWhere((s) => s.enemy != null);
    if (i < 0) return slots;
    return [
      for (var k = 0; k < slots.length; k++)
        k == i ? slots[k].copyWith(elite: true) : slots[k],
    ];
  }

  /// A Story act from `waves.json`.
  factory StageSpec.story(Content content, int chapter, int act) {
    final a = content.waves.acts.firstWhere(
      (x) => x.chapter == chapter && x.act == act,
      orElse: () => throw ArgumentError('no act $chapter-$act'),
    );
    return StageSpec(
      id: a.id,
      mode: StageMode.story,
      chapter: chapter,
      waves: a.waves,
    );
  }

  /// The tutorial cold open (stages.json `tutorial.cold_open`).
  factory StageSpec.coldOpen(Content content) {
    final c = content.stages.tutorial.coldOpen;
    return StageSpec(
      id: 'tutorial_cold_open',
      mode: StageMode.tutorial,
      chapter: 4,
      waves: c.waves,
      rules: StageRules(
        alliesInvulnerable: c.rules.alliesInvulnerable,
        manualUltOnly: c.rules.manualUltOnly,
        startEnergy: {c.rules.manualUltOnly: c.rules.zeusStartEnergy},
        energyGainMult: c.rules.energyGainMult,
      ),
    );
  }
}

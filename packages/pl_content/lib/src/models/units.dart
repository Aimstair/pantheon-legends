// data/units.json, data/evolutions.json, data/synergies.json,
// data/blessings.json and data/pets.json.
import 'package:freezed_annotation/freezed_annotation.dart';

import 'common.dart';

part 'units.freezed.dart';
part 'units.g.dart';

@freezed
abstract class UnitsFile with _$UnitsFile {
  const factory UnitsFile({
    @JsonKey(name: r'$schema') required String schema,
    required String dataVersion,
    required String source,
    required List<UnitDef> units,
    required Map<String, MinionDef> minions,
  }) = _UnitsFile;

  factory UnitsFile.fromJson(Map<String, dynamic> json) =>
      _$UnitsFileFromJson(json);
}

/// A unit (C3 §4.1). Evolved forms are full entries of their own.
@freezed
abstract class UnitDef with _$UnitDef {
  const UnitDef._();

  const factory UnitDef({
    required String id,
    required String nameKey,
    required String pantheon,
    required int tier,

    /// 1–2 roles; the first is primary.
    required List<String> roles,
    required String element,

    /// stat → fraction (±0.15); `crit_points` and `crit_dmg_points` are flat
    /// points added to the template.
    required Map<String, double> tweak,
    required String pool,
    required UnitSkills skills,
    String? line,
    required bool summonable,
    required bool evolved,
    String? evolvesTo,
    String? evolvedFrom,
    required UnitArt art,
    String? tradableWhen,
    String? event,
    UnitCutscene? cutscene,
    UnitUnlock? unlock,
    int? season,
  }) = _UnitDef;

  String get primaryRole => roles.first;
  String? get secondaryRole => roles.length > 1 ? roles[1] : null;

  factory UnitDef.fromJson(Map<String, dynamic> json) =>
      _$UnitDefFromJson(json);
}

@freezed
abstract class UnitSkills with _$UnitSkills {
  const factory UnitSkills({
    required Skill basic,
    required List<Skill> passives,
    required Skill ultimate,
  }) = _UnitSkills;

  factory UnitSkills.fromJson(Map<String, dynamic> json) =>
      _$UnitSkillsFromJson(json);
}

@freezed
abstract class Skill with _$Skill {
  const factory Skill({
    required String id,
    required String kind,
    required String nameKey,
    required List<Effect> effects,
    SkillTrigger? trigger,
    String? vfx,
  }) = _Skill;

  factory Skill.fromJson(Map<String, dynamic> json) => _$SkillFromJson(json);
}

@freezed
abstract class UnitArt with _$UnitArt {
  const factory UnitArt({
    required String sprite,
    required String shinySprite,

    /// Eye midpoint [x, y] in the 128 px sprite (UI spec §5.4).
    required List<int> face,
    String? showcase,
    String? shinyShowcase,
  }) = _UnitArt;

  factory UnitArt.fromJson(Map<String, dynamic> json) =>
      _$UnitArtFromJson(json);
}

@freezed
abstract class UnitCutscene with _$UnitCutscene {
  const factory UnitCutscene({
    required String template,
    List<int>? eyeBand,
    List<int>? eyeGlint,
    Object? eyeGlow,
    required String bg,
    required String signatureVfx,
    String? eyesSource,
  }) = _UnitCutscene;

  factory UnitCutscene.fromJson(Map<String, dynamic> json) =>
      _$UnitCutsceneFromJson(json);
}

@freezed
abstract class UnitUnlock with _$UnitUnlock {
  const factory UnitUnlock({required String boss}) = _UnitUnlock;

  factory UnitUnlock.fromJson(Map<String, dynamic> json) =>
      _$UnitUnlockFromJson(json);
}

/// Tiamat's Chaos Spawn and other summoned minions.
@freezed
abstract class MinionDef with _$MinionDef {
  const factory MinionDef({
    required String id,
    required String nameKey,
    required String archetype,
    required String row,
    required double attackIntervalS,
    required num basicPct,
    required bool countsForWipe,
    required String element,
  }) = _MinionDef;

  factory MinionDef.fromJson(Map<String, dynamic> json) =>
      _$MinionDefFromJson(json);
}

// ---------------------------------------------------------------- evolutions

@freezed
abstract class EvolutionsFile with _$EvolutionsFile {
  const factory EvolutionsFile({
    @JsonKey(name: r'$schema') required String schema,
    required String dataVersion,
    required String source,
    required List<Evolution> evolutions,
    required List<String> lines,
  }) = _EvolutionsFile;

  factory EvolutionsFile.fromJson(Map<String, dynamic> json) =>
      _$EvolutionsFileFromJson(json);
}

@freezed
abstract class Evolution with _$Evolution {
  const factory Evolution({
    required String line,
    required String from,
    required String to,
    required int toTier,
    required EvolutionCost cost,
    required EvolutionRequires requires,
    String? vfx,
  }) = _Evolution;

  factory Evolution.fromJson(Map<String, dynamic> json) =>
      _$EvolutionFromJson(json);
}

@freezed
abstract class EvolutionCost with _$EvolutionCost {
  /// Absent amounts are not part of the cost (the Perseus line pays Event
  /// Relics instead of Crests).
  const factory EvolutionCost({
    int? sigils,
    int? crests,
    int? dust,
    int? cores,
    int? gold,
    String? sigilMyth,
    String? crestLine,
    String? event,
    int? eventRelics,
  }) = _EvolutionCost;

  factory EvolutionCost.fromJson(Map<String, dynamic> json) =>
      _$EvolutionCostFromJson(json);
}

@freezed
abstract class EvolutionRequires with _$EvolutionRequires {
  const factory EvolutionRequires({
    required bool atLevelCap,
    required int minAscension,
  }) = _EvolutionRequires;

  factory EvolutionRequires.fromJson(Map<String, dynamic> json) =>
      _$EvolutionRequiresFromJson(json);
}

// ----------------------------------------------------------------- synergies

@freezed
abstract class SynergiesFile with _$SynergiesFile {
  const factory SynergiesFile({
    @JsonKey(name: r'$schema') required String schema,
    required String dataVersion,
    required String source,
    required Map<String, PantheonBonus> pantheon,
    required Map<String, List<String>> tabletByRole,
    required BalancedCourt balancedCourt,
    required String counts,
  }) = _SynergiesFile;

  factory SynergiesFile.fromJson(Map<String, dynamic> json) =>
      _$SynergiesFileFromJson(json);
}

@freezed
abstract class PantheonBonus with _$PantheonBonus {
  const factory PantheonBonus({
    required String stat,

    /// Units of the pantheon in the squad (2, 3, 4) → percent points.
    required Map<int, num> pct,
    required Map<int, SynergyPassive> passive,
  }) = _PantheonBonus;

  factory PantheonBonus.fromJson(Map<String, dynamic> json) =>
      _$PantheonBonusFromJson(json);
}

@freezed
abstract class SynergyPassive with _$SynergyPassive {
  const factory SynergyPassive({
    required String id,
    required List<Effect> effects,
  }) = _SynergyPassive;

  factory SynergyPassive.fromJson(Map<String, dynamic> json) =>
      _$SynergyPassiveFromJson(json);
}

@freezed
abstract class BalancedCourt with _$BalancedCourt {
  const factory BalancedCourt({
    required num pctAllStats,
    required List<String> requiresRoles,
    required String hybridCountsAs,
  }) = _BalancedCourt;

  factory BalancedCourt.fromJson(Map<String, dynamic> json) =>
      _$BalancedCourtFromJson(json);
}

// ----------------------------------------------------------------- blessings

@freezed
abstract class BlessingsFile with _$BlessingsFile {
  const factory BlessingsFile({
    @JsonKey(name: r'$schema') required String schema,
    required String dataVersion,
    required String source,
    required List<BlessingDef> blessings,
    required BlessingRules rules,
  }) = _BlessingsFile;

  factory BlessingsFile.fromJson(Map<String, dynamic> json) =>
      _$BlessingsFileFromJson(json);
}

@freezed
abstract class BlessingDef with _$BlessingDef {
  const factory BlessingDef({
    required String id,
    required String nameKey,
    required String rarity,
    required List<String> tags,
    required List<Effect> effects,
  }) = _BlessingDef;

  factory BlessingDef.fromJson(Map<String, dynamic> json) =>
      _$BlessingDefFromJson(json);
}

@freezed
abstract class BlessingRules with _$BlessingRules {
  const factory BlessingRules({
    required Map<String, double> rarityOdds,
    required Map<String, int> cost,
    required Attunement attunement,
    required List<String> unscaled,
    required List<String> parked,
  }) = _BlessingRules;

  factory BlessingRules.fromJson(Map<String, dynamic> json) =>
      _$BlessingRulesFromJson(json);
}

@freezed
abstract class Attunement with _$Attunement {
  const factory Attunement({
    required double single,
    required double hybridBoth,
    required bool tempoAttunes,
  }) = _Attunement;

  factory Attunement.fromJson(Map<String, dynamic> json) =>
      _$AttunementFromJson(json);
}

// ---------------------------------------------------------------------- pets

@freezed
abstract class PetsFile with _$PetsFile {
  const factory PetsFile({
    @JsonKey(name: r'$schema') required String schema,
    required String dataVersion,
    required String source,
    required List<PetDef> pets,
    required PetRules rules,
    required Map<String, EggDef> eggs,
  }) = _PetsFile;

  factory PetsFile.fromJson(Map<String, dynamic> json) =>
      _$PetsFileFromJson(json);
}

@freezed
abstract class PetDef with _$PetDef {
  const factory PetDef({
    required String id,
    required String nameKey,
    required String sprite,
    required String shinySprite,
    required String skillNameKey,
    required int tier,
    required String element,
    required String myth,
    required Effect passive,
    required List<Effect> active,
    required String vfx,
  }) = _PetDef;

  factory PetDef.fromJson(Map<String, dynamic> json) => _$PetDefFromJson(json);
}

@freezed
abstract class PetRules with _$PetRules {
  const factory PetRules({
    required int levelMax,
    required double levelScaleAtMax,
    required Map<int, double> ascensionMult,
    required double shinyMult,
    required num firstCastS,
    required num cooldownS,
    required bool canCrit,
    required int storageSlots,
  }) = _PetRules;

  factory PetRules.fromJson(Map<String, dynamic> json) =>
      _$PetRulesFromJson(json);
}

@freezed
abstract class EggDef with _$EggDef {
  const factory EggDef({
    required int chapter,

    /// pet id → hatch weight (sums to 1).
    required Map<String, double> pets,
    required double shinyChance,
  }) = _EggDef;

  factory EggDef.fromJson(Map<String, dynamic> json) => _$EggDefFromJson(json);
}

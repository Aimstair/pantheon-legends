// data/combat.json: stat model and combat constants (combat §1–§6, §12).
import 'package:freezed_annotation/freezed_annotation.dart';

part 'combat.freezed.dart';
part 'combat.g.dart';

@freezed
abstract class CombatFile with _$CombatFile {
  const factory CombatFile({
    @JsonKey(name: r'$schema') required String schema,
    required String dataVersion,
    required String source,
    required CombatConstants constants,
    required Map<String, ElementRelation> elements,
    required Map<String, StatusRule> statuses,
  }) = _CombatFile;

  factory CombatFile.fromJson(Map<String, dynamic> json) =>
      _$CombatFileFromJson(json);
}

/// Role template at level 1, tier multiplier 1.0 (combat §2.1). Rates are
/// fractions (`crit` 0.08 = 8%).
@freezed
abstract class RoleTemplate with _$RoleTemplate {
  const factory RoleTemplate({
    required double hp,
    required double atk,
    required double def,
    required double spd,
    required double crit,
    required double critDmg,
    required double energyGain,
  }) = _RoleTemplate;

  factory RoleTemplate.fromJson(Map<String, dynamic> json) =>
      _$RoleTemplateFromJson(json);
}

@freezed
abstract class HybridBlend with _$HybridBlend {
  const factory HybridBlend({
    required double primary,
    required double secondary,
  }) = _HybridBlend;

  factory HybridBlend.fromJson(Map<String, dynamic> json) =>
      _$HybridBlendFromJson(json);
}

@freezed
abstract class TierInfo with _$TierInfo {
  const factory TierInfo({
    required String nameKey,
    required double mult,
    required int levelCap,
  }) = _TierInfo;

  factory TierInfo.fromJson(Map<String, dynamic> json) =>
      _$TierInfoFromJson(json);
}

@freezed
abstract class StatCaps with _$StatCaps {
  const factory StatCaps({
    required double crit,
    required double dodge,
    required double damageReduction,
  }) = _StatCaps;

  factory StatCaps.fromJson(Map<String, dynamic> json) =>
      _$StatCapsFromJson(json);
}

@freezed
abstract class Mitigation with _$Mitigation {
  const factory Mitigation({required double defRatioK, required double min}) =
      _Mitigation;

  factory Mitigation.fromJson(Map<String, dynamic> json) =>
      _$MitigationFromJson(json);
}

@freezed
abstract class ElementMult with _$ElementMult {
  const factory ElementMult({
    required double advantage,
    required double disadvantage,
    required double neutral,
  }) = _ElementMult;

  factory ElementMult.fromJson(Map<String, dynamic> json) =>
      _$ElementMultFromJson(json);
}

@freezed
abstract class EnergyRules with _$EnergyRules {
  const factory EnergyRules({
    required num basicHit,
    required num hitTaken,
    required num kill,
    required num max,
  }) = _EnergyRules;

  factory EnergyRules.fromJson(Map<String, dynamic> json) =>
      _$EnergyRulesFromJson(json);
}

@freezed
abstract class AutoUlt with _$AutoUlt {
  const factory AutoUlt({
    required double healerHpThreshold,
    required num healerMaxWaitS,
  }) = _AutoUlt;

  factory AutoUlt.fromJson(Map<String, dynamic> json) =>
      _$AutoUltFromJson(json);
}

@freezed
abstract class ChainRules with _$ChainRules {
  const factory ChainRules({
    required double windowS,
    required double bonusPerLink,
    required int maxLinks,
  }) = _ChainRules;

  factory ChainRules.fromJson(Map<String, dynamic> json) =>
      _$ChainRulesFromJson(json);
}

@freezed
abstract class WaveTransition with _$WaveTransition {
  const factory WaveTransition({
    required double durationS,
    required double healPctMaxHp,
  }) = _WaveTransition;

  factory WaveTransition.fromJson(Map<String, dynamic> json) =>
      _$WaveTransitionFromJson(json);
}

@freezed
abstract class ReviveRules with _$ReviveRules {
  const factory ReviveRules({required double hpPct, required num energy}) =
      _ReviveRules;

  factory ReviveRules.fromJson(Map<String, dynamic> json) =>
      _$ReviveRulesFromJson(json);
}

/// Unit Power constants (combat §12.1).
@freezed
abstract class PowerConstants with _$PowerConstants {
  const factory PowerConstants({
    required double hpDiv,
    required double atkMult,
    required double defMult,
    required double skillLevelBonus,
    required double petFactorL1,
    required double petFactorL60,
  }) = _PowerConstants;

  factory PowerConstants.fromJson(Map<String, dynamic> json) =>
      _$PowerConstantsFromJson(json);
}

@freezed
abstract class SourceRef with _$SourceRef {
  const factory SourceRef({required String source}) = _SourceRef;

  factory SourceRef.fromJson(Map<String, dynamic> json) =>
      _$SourceRefFromJson(json);
}

@freezed
abstract class PowerColours with _$PowerColours {
  const factory PowerColours({
    required double greenAt,
    required double yellowAt,
  }) = _PowerColours;

  factory PowerColours.fromJson(Map<String, dynamic> json) =>
      _$PowerColoursFromJson(json);
}

@freezed
abstract class CombatConstants with _$CombatConstants {
  const factory CombatConstants({
    required int version,
    required String source,
    required Map<String, RoleTemplate> roles,
    required HybridBlend hybridBlend,
    required double tweakLimit,
    required Map<int, TierInfo> tiers,
    required double levelFactorPerLevel,
    required Map<int, double> ascensionMult,
    required Map<int, double> ascensionPassiveMult,
    required double shinyMult,
    required StatCaps caps,
    required double attackIntervalBaseS,
    required List<double> firstAttackJitterS,
    required Mitigation mitigation,
    required ElementMult elementMult,
    required double elementCritBonus,
    required num shieldDefaultS,
    required EnergyRules energy,
    required AutoUlt autoUlt,

    /// Keys are tiers "1"–"5" plus "chain" and "auto".
    required Map<String, double> hitStopS,
    required ChainRules chain,
    required WaveTransition waveTransition,
    required ReviveRules revive,
    required double bossControlDurationMult,
    required double skillLevelBonusPerLevel,
    required int skillLevelMax,
    required PowerConstants power,
    required SourceRef recommendedPower,
    required PowerColours powerColours,
    required double enemyGrowth,
    required double enemyCrit,
    required String enemyMechanicCharge,
  }) = _CombatConstants;

  factory CombatConstants.fromJson(Map<String, dynamic> json) =>
      _$CombatConstantsFromJson(json);
}

@freezed
abstract class ElementRelation with _$ElementRelation {
  const factory ElementRelation({
    required List<String> strongVs,
    required List<String> weakVs,
  }) = _ElementRelation;

  factory ElementRelation.fromJson(Map<String, dynamic> json) =>
      _$ElementRelationFromJson(json);
}

/// Status-effect rules (combat §6).
@freezed
abstract class StatusRule with _$StatusRule {
  const factory StatusRule({
    required bool control,
    required String stack,
    double? damageTakenMult,
    double? damageTakenBonus,
    String? until,
    int? maxStacks,
    double? rampPerS,
    double? healingMult,
  }) = _StatusRule;

  factory StatusRule.fromJson(Map<String, dynamic> json) =>
      _$StatusRuleFromJson(json);
}

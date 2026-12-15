// data/enemies.json, data/bosses.json, data/stages.json, data/waves.json
// and data/unlocks.json.
import 'package:freezed_annotation/freezed_annotation.dart';

import 'common.dart';

part 'world.freezed.dart';
part 'world.g.dart';

// ------------------------------------------------------------------ enemies

@freezed
abstract class EnemiesFile with _$EnemiesFile {
  const factory EnemiesFile({
    @JsonKey(name: r'$schema') required String schema,
    required String dataVersion,
    required String source,
    required Map<String, Archetype> archetypes,
    required EliteRules elite,
    required Map<String, List<Effect>> eliteSkills,
    required List<EnemyDef> enemies,
    required Map<int, double> chapterTweak,
  }) = _EnemiesFile;

  factory EnemiesFile.fromJson(Map<String, dynamic> json) =>
      _$EnemiesFileFromJson(json);
}

@freezed
abstract class Archetype with _$Archetype {
  const factory Archetype({
    required double hp,
    required double atk,
    required double def,
    required double spd,
    required String targeting,
    required String row,
    double? dodge,
    EveryN? everyN,
  }) = _Archetype;

  factory Archetype.fromJson(Map<String, dynamic> json) =>
      _$ArchetypeFromJson(json);
}

@freezed
abstract class EveryN with _$EveryN {
  const factory EveryN({required int n, required Effect effect}) = _EveryN;

  factory EveryN.fromJson(Map<String, dynamic> json) => _$EveryNFromJson(json);
}

@freezed
abstract class EliteRules with _$EliteRules {
  const factory EliteRules({
    required double hpMult,
    required double atkMult,
    required double spriteScale,
    required bool aura,
  }) = _EliteRules;

  factory EliteRules.fromJson(Map<String, dynamic> json) =>
      _$EliteRulesFromJson(json);
}

@freezed
abstract class EnemyDef with _$EnemyDef {
  const factory EnemyDef({
    required String id,
    required String nameKey,
    int? chapter,
    required String archetype,
    required String element,
    required String sprite,
    required double tweak,

    /// Per-type stat tweaks against the archetype (fractions; owner Q57):
    /// its own SPD, with ATK traded so damage per second is unchanged.
    @Default(<String, double>{}) Map<String, double> statTweak,
    List<Effect>? basicEffects,
    bool? elite,
    String? eliteSkill,
  }) = _EnemyDef;

  factory EnemyDef.fromJson(Map<String, dynamic> json) =>
      _$EnemyDefFromJson(json);
}

// ------------------------------------------------------------------- bosses

@freezed
abstract class BossesFile with _$BossesFile {
  const factory BossesFile({
    @JsonKey(name: r'$schema') required String schema,
    required String dataVersion,
    required String source,
    required BossTemplate template,
    required List<BossDef> bosses,
  }) = _BossesFile;

  factory BossesFile.fromJson(Map<String, dynamic> json) =>
      _$BossesFileFromJson(json);
}

@freezed
abstract class BossTemplate with _$BossTemplate {
  const factory BossTemplate({
    required double hpXGrunt,
    required double atkXGrunt,
    required double defXGrunt,
    required double spd,
    required double act10HpMult,
  }) = _BossTemplate;

  factory BossTemplate.fromJson(Map<String, dynamic> json) =>
      _$BossTemplateFromJson(json);
}

@freezed
abstract class BossDef with _$BossDef {
  const factory BossDef({
    required String id,
    required String nameKey,

    /// `story` or `raid`.
    required String kind,
    int? chapter,
    int? act,
    required String element,
    required String sprite,
    required List<BossMechanic> mechanics,
    String? unlocksUnit,
    String? targeting,
    String? raid,
    num? d,
    num? hpMult,

    /// Per-boss stat tweaks against the boss template (fractions; owner
    /// Q57): its own SPD, with ATK traded so damage per second is unchanged.
    @Default(<String, double>{}) Map<String, double> statTweak,
  }) = _BossDef;

  factory BossDef.fromJson(Map<String, dynamic> json) =>
      _$BossDefFromJson(json);
}

/// A timed boss mechanic (combat §11.5).
@freezed
abstract class BossMechanic with _$BossMechanic {
  const factory BossMechanic({
    required String id,
    num? everyS,
    num? everySBelowHalf,

    /// Active from the start of the fight.
    bool? start,
    num? thenEveryS,
    double? atHpBelow,
    bool? once,
    num? warnS,
    String? warnKey,
    String? vfx,
    required List<Effect> effects,
  }) = _BossMechanic;

  factory BossMechanic.fromJson(Map<String, dynamic> json) =>
      _$BossMechanicFromJson(json);
}

// ------------------------------------------------------------------- stages

@freezed
abstract class StagesFile with _$StagesFile {
  const factory StagesFile({
    @JsonKey(name: r'$schema') required String schema,
    required String dataVersion,
    required String source,
    required DFormulas dFormulas,
    required List<ChapterDef> chapters,
    required List<RaidDef> raids,
    required StoryRules story,
    required LegendRules legend,
    required TutorialDef tutorial,
    required InfiniteRules infinite,
    required RecommendedPower recommendedPower,
  }) = _StagesFile;

  factory StagesFile.fromJson(Map<String, dynamic> json) =>
      _$StagesFileFromJson(json);
}

@freezed
abstract class DFormulas with _$DFormulas {
  const factory DFormulas({
    required StoryD story,
    required InfiniteD infinite,
    required LegendD legend,
  }) = _DFormulas;

  factory DFormulas.fromJson(Map<String, dynamic> json) =>
      _$DFormulasFromJson(json);
}

@freezed
abstract class StoryD with _$StoryD {
  const factory StoryD({
    required double chapter,
    required double act,
    required double wave,
  }) = _StoryD;

  factory StoryD.fromJson(Map<String, dynamic> json) => _$StoryDFromJson(json);
}

@freezed
abstract class InfiniteD with _$InfiniteD {
  const factory InfiniteD({required double chapter, required double wave}) =
      _InfiniteD;

  factory InfiniteD.fromJson(Map<String, dynamic> json) =>
      _$InfiniteDFromJson(json);
}

@freezed
abstract class LegendD with _$LegendD {
  const factory LegendD({
    required double chapter,
    required double offset,
    required double stage,
  }) = _LegendD;

  factory LegendD.fromJson(Map<String, dynamic> json) =>
      _$LegendDFromJson(json);
}

@freezed
abstract class ChapterDef with _$ChapterDef {
  const factory ChapterDef({
    required int id,
    required String nameKey,
    required String myth,
    required int part,
    required String short,
    required List<String> bg,
    required String bossBg,
    required String music,
    required String act5Boss,
    required String act10Boss,
    String? egg,
    required bool raidTickets,
    required List<String> legendLines,
    required List<String> elementLean,
  }) = _ChapterDef;

  factory ChapterDef.fromJson(Map<String, dynamic> json) =>
      _$ChapterDefFromJson(json);
}

@freezed
abstract class RaidDef with _$RaidDef {
  const factory RaidDef({
    required String id,
    required String nameKey,
    required String boss,
    required UnlockRule unlock,
    required String bg,
    required String set,
    required List<String> relicMyths,
    required num durationS,
    required Map<String, RaidTier> tiers,
  }) = _RaidDef;

  factory RaidDef.fromJson(Map<String, dynamic> json) =>
      _$RaidDefFromJson(json);
}

@freezed
abstract class RaidTier with _$RaidTier {
  const factory RaidTier({required num d, required String gear}) = _RaidTier;

  factory RaidTier.fromJson(Map<String, dynamic> json) =>
      _$RaidTierFromJson(json);
}

@freezed
abstract class StoryRules with _$StoryRules {
  const factory StoryRules({
    required int actsPerChapter,
    required int wavesPerAct,
    required int revivesPerAct,
    required List<int> bossActs,
  }) = _StoryRules;

  factory StoryRules.fromJson(Map<String, dynamic> json) =>
      _$StoryRulesFromJson(json);
}

@freezed
abstract class LegendRules with _$LegendRules {
  const factory LegendRules({
    required int attemptsPerDay,
    required int adAttempts,
    required List<LegendTrial> trials,
    required List<LegendStage> stages,
  }) = _LegendRules;

  factory LegendRules.fromJson(Map<String, dynamic> json) =>
      _$LegendRulesFromJson(json);
}

@freezed
abstract class LegendTrial with _$LegendTrial {
  const factory LegendTrial({
    required String id,
    required String line,
    required String nameKey,
  }) = _LegendTrial;

  factory LegendTrial.fromJson(Map<String, dynamic> json) =>
      _$LegendTrialFromJson(json);
}

@freezed
abstract class LegendStage with _$LegendStage {
  const factory LegendStage({
    required String id,
    required String trial,
    required String line,
    required int chapter,
    required int stage,
    required String nameKey,
    required num d,
    LegendTwist? twist,
    required List<WaveDef> waves,
  }) = _LegendStage;

  factory LegendStage.fromJson(Map<String, dynamic> json) =>
      _$LegendStageFromJson(json);
}

@freezed
abstract class LegendTwist with _$LegendTwist {
  const factory LegendTwist({
    required String id,

    /// Rule switches read by the engine (C2), e.g. `enemy_targeting`.
    required Map<String, dynamic> rule,
    required String hintKey,
  }) = _LegendTwist;

  factory LegendTwist.fromJson(Map<String, dynamic> json) =>
      _$LegendTwistFromJson(json);
}

/// One wave: Story, Legend or tutorial (C3 §4.2).
@freezed
abstract class WaveDef with _$WaveDef {
  const factory WaveDef({
    required int wave,
    num? d,
    double? enemyHpMult,
    required List<WaveSlot> slots,
  }) = _WaveDef;

  factory WaveDef.fromJson(Map<String, dynamic> json) =>
      _$WaveDefFromJson(json);
}

/// `{enemy | boss, row, pos, elite?, elite_skill?, act_boss?}`.
@freezed
abstract class WaveSlot with _$WaveSlot {
  const factory WaveSlot({
    String? enemy,
    String? boss,
    required String row,
    required int pos,
    bool? elite,
    String? eliteSkill,
    bool? actBoss,
  }) = _WaveSlot;

  factory WaveSlot.fromJson(Map<String, dynamic> json) =>
      _$WaveSlotFromJson(json);
}

@freezed
abstract class TutorialDef with _$TutorialDef {
  const factory TutorialDef({required ColdOpen coldOpen}) = _TutorialDef;

  factory TutorialDef.fromJson(Map<String, dynamic> json) =>
      _$TutorialDefFromJson(json);
}

/// The cold-open battle (FTUE T2).
@freezed
abstract class ColdOpen with _$ColdOpen {
  const factory ColdOpen({
    required String bg,
    required String music,
    required ColdOpenSquad squad,
    required ColdOpenRules rules,
    required List<WaveDef> waves,
    required UltPrompt ultPrompt,

    /// Timeline steps `{t, do | sfx, ...}`; each kind has its own fields.
    required List<Map<String, dynamic>> tiamatRise,
    required String resumeRule,
  }) = _ColdOpen;

  factory ColdOpen.fromJson(Map<String, dynamic> json) =>
      _$ColdOpenFromJson(json);
}

@freezed
abstract class ColdOpenSquad with _$ColdOpenSquad {
  const factory ColdOpenSquad({
    /// Slot (`fl`, `fr`, `bl`, `br`) → unit id.
    required Map<String, String> units,
    required int level,
    required int ascension,
    required bool shiny,
  }) = _ColdOpenSquad;

  factory ColdOpenSquad.fromJson(Map<String, dynamic> json) =>
      _$ColdOpenSquadFromJson(json);
}

@freezed
abstract class ColdOpenRules with _$ColdOpenRules {
  const factory ColdOpenRules({
    required bool alliesInvulnerable,
    required bool autoUlt,
    required String manualUltOnly,
    required num speedLocked,
    required num zeusStartEnergy,
    required double energyGainMult,
    required bool reviveOffer,
  }) = _ColdOpenRules;

  factory ColdOpenRules.fromJson(Map<String, dynamic> json) =>
      _$ColdOpenRulesFromJson(json);
}

@freezed
abstract class UltPrompt with _$UltPrompt {
  const factory UltPrompt({
    required String when,
    required int inWave,
    required double slowTo,
    required bool waitForTap,
    required String pointerOn,
    required String hintKey,
  }) = _UltPrompt;

  factory UltPrompt.fromJson(Map<String, dynamic> json) =>
      _$UltPromptFromJson(json);
}

@freezed
abstract class InfiniteRules with _$InfiniteRules {
  const factory InfiniteRules({
    required Map<int, InfiniteChapter> perChapter,

    /// Wave range (`1-19`, `20-99`, `100+`) → enemy count.
    required Map<String, int> waveSize,
    required EliteChance eliteChance,
    required BossWave bossWave,
    required String seedRule,
    required String placement,
  }) = _InfiniteRules;

  factory InfiniteRules.fromJson(Map<String, dynamic> json) =>
      _$InfiniteRulesFromJson(json);
}

@freezed
abstract class InfiniteChapter with _$InfiniteChapter {
  const factory InfiniteChapter({
    required List<String> enemies,
    required num dStart,
    required double dPerWave,
    required int bossEvery,
    required List<String> bossPool,
    required List<String> bg,
  }) = _InfiniteChapter;

  factory InfiniteChapter.fromJson(Map<String, dynamic> json) =>
      _$InfiniteChapterFromJson(json);
}

@freezed
abstract class EliteChance with _$EliteChance {
  const factory EliteChance({required int fromWave, required double chance}) =
      _EliteChance;

  factory EliteChance.fromJson(Map<String, dynamic> json) =>
      _$EliteChanceFromJson(json);
}

@freezed
abstract class BossWave with _$BossWave {
  const factory BossWave({required double bossHpMult, required int adds}) =
      _BossWave;

  factory BossWave.fromJson(Map<String, dynamic> json) =>
      _$BossWaveFromJson(json);
}

@freezed
abstract class RecommendedPower with _$RecommendedPower {
  const factory RecommendedPower({
    required Map<int, double> perChapterBase,
    required double growth,
    required bool fitted,
  }) = _RecommendedPower;

  factory RecommendedPower.fromJson(Map<String, dynamic> json) =>
      _$RecommendedPowerFromJson(json);
}

// -------------------------------------------------------------------- waves

@freezed
abstract class WavesFile with _$WavesFile {
  const factory WavesFile({
    @JsonKey(name: r'$schema') required String schema,
    required String dataVersion,
    required String source,
    required List<StoryAct> acts,
    required String generator,
  }) = _WavesFile;

  factory WavesFile.fromJson(Map<String, dynamic> json) =>
      _$WavesFileFromJson(json);
}

@freezed
abstract class StoryAct with _$StoryAct {
  const factory StoryAct({
    required String id,
    required int chapter,
    required int act,
    required List<String> lean,
    required List<WaveDef> waves,
  }) = _StoryAct;

  factory StoryAct.fromJson(Map<String, dynamic> json) =>
      _$StoryActFromJson(json);
}

// ------------------------------------------------------------------ unlocks

@freezed
abstract class UnlocksFile with _$UnlocksFile {
  const factory UnlocksFile({
    @JsonKey(name: r'$schema') required String schema,
    required String dataVersion,
    required String source,
    required List<SystemUnlock> unlocks,
  }) = _UnlocksFile;

  factory UnlocksFile.fromJson(Map<String, dynamic> json) =>
      _$UnlocksFileFromJson(json);
}

@freezed
abstract class SystemUnlock with _$SystemUnlock {
  const factory SystemUnlock({
    required String system,
    required UnlockRule at,
    String? version,
    bool? perChapter,
  }) = _SystemUnlock;

  factory SystemUnlock.fromJson(Map<String, dynamic> json) =>
      _$SystemUnlockFromJson(json);
}

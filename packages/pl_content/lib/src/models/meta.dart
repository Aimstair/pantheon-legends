// data/gacha.json, data/gear.json, data/items.json, data/rewards.json,
// data/shop.json and data/market.json.
import 'package:freezed_annotation/freezed_annotation.dart';

import 'common.dart';
import 'economy.dart';

part 'meta.freezed.dart';
part 'meta.g.dart';

// -------------------------------------------------------------------- gacha

@freezed
abstract class GachaFile with _$GachaFile {
  const factory GachaFile({
    @JsonKey(name: r'$schema') required String schema,
    required String dataVersion,
    required String source,
    required int version,
    required SummonPrice price,

    /// Tier → rate (fractions, sum to 1).
    required Map<int, double> tierRates,
    required double shinyRate,

    /// Tier → Essence from a duplicate.
    required Map<int, int> essence,
    required Pity pity,
    required String primordialPoolRule,
    required SummonPools pools,
    required Banners banners,
    required Altar altar,
    required AutoSummon autoSummon,
    required AutoRelease autoRelease,
    required double consolidatedGodRateShown,
    required Map<int, int> ascensionCopies,
    required CutsceneRules cutscenes,
    required SourceTag summonSkip,
  }) = _GachaFile;

  factory GachaFile.fromJson(Map<String, dynamic> json) =>
      _$GachaFileFromJson(json);
}

@freezed
abstract class SummonPrice with _$SummonPrice {
  const factory SummonPrice({
    required int offeringsPerSummon,
    required List<int> buttons,
  }) = _SummonPrice;

  factory SummonPrice.fromJson(Map<String, dynamic> json) =>
      _$SummonPriceFromJson(json);
}

@freezed
abstract class Pity with _$Pity {
  const factory Pity({
    required int tier,
    required int at,
    required List<int> resetOnTiers,
    required bool sharedBanners,
  }) = _Pity;

  factory Pity.fromJson(Map<String, dynamic> json) => _$PityFromJson(json);
}

@freezed
abstract class SummonPools with _$SummonPools {
  const factory SummonPools({
    required List<String> launchGods,
    required HookSlice hookSlice,
    required List<String> tutorialDemigods,
  }) = _SummonPools;

  factory SummonPools.fromJson(Map<String, dynamic> json) =>
      _$SummonPoolsFromJson(json);
}

@freezed
abstract class HookSlice with _$HookSlice {
  const factory HookSlice({
    required List<String> pantheons,
    required String note,
  }) = _HookSlice;

  factory HookSlice.fromJson(Map<String, dynamic> json) =>
      _$HookSliceFromJson(json);
}

@freezed
abstract class Banners with _$Banners {
  const factory Banners({
    required BannerDef standard,
    required BannerDef featured,
  }) = _Banners;

  factory Banners.fromJson(Map<String, dynamic> json) =>
      _$BannersFromJson(json);
}

@freezed
abstract class BannerDef with _$BannerDef {
  const factory BannerDef({
    required String nameKey,
    required UnlockRule unlock,
    int? rotationDays,
    double? featuredShareOfGod,
    bool? featuredGuarantee,
    List<String>? rotation,
  }) = _BannerDef;

  factory BannerDef.fromJson(Map<String, dynamic> json) =>
      _$BannerDefFromJson(json);
}

@freezed
abstract class Altar with _$Altar {
  const factory Altar({
    required int god,
    required int primordial,
    required UnlockRule unlock,
    required bool neverShiny,
    required String requirement,
  }) = _Altar;

  factory Altar.fromJson(Map<String, dynamic> json) => _$AltarFromJson(json);
}

@freezed
abstract class AutoSummon with _$AutoSummon {
  const factory AutoSummon({required List<String> stops}) = _AutoSummon;

  factory AutoSummon.fromJson(Map<String, dynamic> json) =>
      _$AutoSummonFromJson(json);
}

@freezed
abstract class AutoRelease with _$AutoRelease {
  const factory AutoRelease({
    required List<int> tiers,
    required bool defaultOn,
    required bool shinyOption,
    required List<String> never,
  }) = _AutoRelease;

  factory AutoRelease.fromJson(Map<String, dynamic> json) =>
      _$AutoReleaseFromJson(json);
}

@freezed
abstract class CutsceneRules with _$CutsceneRules {
  const factory CutsceneRules({
    required List<int> tiers,
    required double skipAfterS,
    required List<String> setting,
  }) = _CutsceneRules;

  factory CutsceneRules.fromJson(Map<String, dynamic> json) =>
      _$CutsceneRulesFromJson(json);
}

@freezed
abstract class SourceTag with _$SourceTag {
  const factory SourceTag({required String source}) = _SourceTag;

  factory SourceTag.fromJson(Map<String, dynamic> json) =>
      _$SourceTagFromJson(json);
}

// --------------------------------------------------------------------- gear

@freezed
abstract class GearFile with _$GearFile {
  const factory GearFile({
    @JsonKey(name: r'$schema') required String schema,
    required String dataVersion,
    required String source,

    /// Slot → allowed main stats.
    required Map<String, List<String>> slots,

    /// Rarity → main stat → value (percent points; `crit` in points).
    required Map<String, Map<String, num>> mainValue,
    required GearEnhance enhance,
    required GearAscension ascension,
    required Map<String, int> substatCount,
    required int substatMax,

    /// Substat → rarity → [min, max].
    required Map<String, Map<String, List<num>>> substats,
    required Reforge reforge,

    /// Rarity → Ore, plus `enhance_refund` (fraction).
    required Map<String, num> salvageOre,
    required int inventorySlots,
    required double legendarySkillChance,
    required Map<String, List<GearSkill>> legendarySkills,
    required Map<String, GearSet> sets,
    required List<String> parkedSets,
  }) = _GearFile;

  factory GearFile.fromJson(Map<String, dynamic> json) =>
      _$GearFileFromJson(json);
}

@freezed
abstract class GearEnhance with _$GearEnhance {
  const factory GearEnhance({
    required int max,
    required double perLevelOfBase,
    required List<int> ore,
    required Map<String, double> oreRarityMult,
    required int goldPerOre,
    required int sigilsFrom,
    required List<int> sigils,
  }) = _GearEnhance;

  factory GearEnhance.fromJson(Map<String, dynamic> json) =>
      _$GearEnhanceFromJson(json);
}

@freezed
abstract class GearAscension with _$GearAscension {
  const factory GearAscension({
    required int max,
    required Map<int, double> mainMult,
    required int extraSubstatAt,
    @JsonKey(name: 'set_bonus_per_5star_piece')
    required double setBonusPer5starPiece,
    required double oreRefund,
    required String copyRule,
  }) = _GearAscension;

  factory GearAscension.fromJson(Map<String, dynamic> json) =>
      _$GearAscensionFromJson(json);
}

@freezed
abstract class Reforge with _$Reforge {
  const factory Reforge({required int ore, required double lockExtra}) =
      _Reforge;

  factory Reforge.fromJson(Map<String, dynamic> json) =>
      _$ReforgeFromJson(json);
}

@freezed
abstract class GearSkill with _$GearSkill {
  const factory GearSkill({required String id, required List<Effect> effects}) =
      _GearSkill;

  factory GearSkill.fromJson(Map<String, dynamic> json) =>
      _$GearSkillFromJson(json);
}

@freezed
abstract class GearSet with _$GearSet {
  const factory GearSet({
    required String raid,
    required String myth,
    required List<Effect> twoPiece,
    required List<Effect> threePiece,
    required String pieceNames,
  }) = _GearSet;

  factory GearSet.fromJson(Map<String, dynamic> json) =>
      _$GearSetFromJson(json);
}

// -------------------------------------------------------------------- items

@freezed
abstract class ItemsFile with _$ItemsFile {
  const factory ItemsFile({
    @JsonKey(name: r'$schema') required String schema,
    required String dataVersion,
    required String source,
    required Map<String, ItemDef> items,
    required Map<String, MythInfo> myths,
  }) = _ItemsFile;

  factory ItemsFile.fromJson(Map<String, dynamic> json) =>
      _$ItemsFileFromJson(json);
}

/// Which side of the currency wall an item sits on (C3 §4.4, C5 §2).
@JsonEnum(fieldRename: FieldRename.snake)
enum Wall { earned, premium, earnedOrBought }

@freezed
abstract class ItemDef with _$ItemDef {
  const factory ItemDef({
    required String kind,
    required Wall wall,
    required bool tradable,
    String? capDaily,
    bool? perMyth,
    bool? perLine,
    bool? perEvent,
    bool? perEgg,
    int? holdCap,
  }) = _ItemDef;

  factory ItemDef.fromJson(Map<String, dynamic> json) =>
      _$ItemDefFromJson(json);
}

@freezed
abstract class MythInfo with _$MythInfo {
  const factory MythInfo({
    required String relicKey,

    /// Not player text: a label for tools. The game shows `relic_key`.
    required String relicName,
  }) = _MythInfo;

  factory MythInfo.fromJson(Map<String, dynamic> json) =>
      _$MythInfoFromJson(json);
}

// ------------------------------------------------------------------ rewards

@freezed
abstract class RewardsFile with _$RewardsFile {
  const factory RewardsFile({
    @JsonKey(name: r'$schema') required String schema,
    required String dataVersion,
    required String source,
    required LoginRewards login,
    required Quests quests,
    required List<Achievement> achievements,
    required CollectionRewards collection,
    required InviteRewards invites,
    required PassDef pass,
  }) = _RewardsFile;

  factory RewardsFile.fromJson(Map<String, dynamic> json) =>
      _$RewardsFileFromJson(json);
}

@freezed
abstract class LoginRewards with _$LoginRewards {
  const factory LoginRewards({
    required int loopDays,
    required bool missPauses,
    required List<LoginDay> days,
    required FateThreadDaily fateThreadDaily,
  }) = _LoginRewards;

  factory LoginRewards.fromJson(Map<String, dynamic> json) =>
      _$LoginRewardsFromJson(json);
}

@freezed
abstract class LoginDay with _$LoginDay {
  const factory LoginDay({required int day, required List<Grant> rewards}) =
      _LoginDay;

  factory LoginDay.fromJson(Map<String, dynamic> json) =>
      _$LoginDayFromJson(json);
}

@freezed
abstract class FateThreadDaily with _$FateThreadDaily {
  const factory FateThreadDaily({required int n, required UnlockRule unlock}) =
      _FateThreadDaily;

  factory FateThreadDaily.fromJson(Map<String, dynamic> json) =>
      _$FateThreadDailyFromJson(json);
}

@freezed
abstract class Quests with _$Quests {
  const factory Quests({
    required QuestPool daily,
    required QuestPool weekly,
    required String rule,
  }) = _Quests;

  factory Quests.fromJson(Map<String, dynamic> json) => _$QuestsFromJson(json);
}

@freezed
abstract class QuestPool with _$QuestPool {
  const factory QuestPool({
    required int pick,
    required int passXpEach,
    required List<Grant> bonus,
    required List<QuestDef> pool,
  }) = _QuestPool;

  factory QuestPool.fromJson(Map<String, dynamic> json) =>
      _$QuestPoolFromJson(json);
}

@freezed
abstract class QuestDef with _$QuestDef {
  const factory QuestDef({
    required String id,
    required String key,
    required int n,
    required String event,
    UnlockRule? unlock,
  }) = _QuestDef;

  factory QuestDef.fromJson(Map<String, dynamic> json) =>
      _$QuestDefFromJson(json);
}

@freezed
abstract class Achievement with _$Achievement {
  const factory Achievement({
    required String id,
    required String nameKey,
    required String event,
    required List<AchievementTier> tiers,
    String? title,
  }) = _Achievement;

  factory Achievement.fromJson(Map<String, dynamic> json) =>
      _$AchievementFromJson(json);
}

@freezed
abstract class AchievementTier with _$AchievementTier {
  const factory AchievementTier({
    /// Raid tier the achievement counts (`silver`, `gold`, ...), when it has one.
    String? tier,

    /// Item rarity the achievement counts, when it has one.
    String? rarity,
    required int n,
    required int ichor,
    required int fate,
  }) = _AchievementTier;

  factory AchievementTier.fromJson(Map<String, dynamic> json) =>
      _$AchievementTierFromJson(json);
}

@freezed
abstract class CollectionRewards with _$CollectionRewards {
  const factory CollectionRewards({
    required String counts,
    required List<Milestone> milestones,
    required List<Grant> mythComplete,
    required List<Grant> allUnits,
  }) = _CollectionRewards;

  factory CollectionRewards.fromJson(Map<String, dynamic> json) =>
      _$CollectionRewardsFromJson(json);
}

@freezed
abstract class InviteRewards with _$InviteRewards {
  const factory InviteRewards({
    required int bothOnChapterCleared,
    required List<Grant> reward,
    required int codeWindowDays,
    required int maxRewarded,
    required List<Milestone> inviterMilestones,
    required List<String> antiFraud,
  }) = _InviteRewards;

  factory InviteRewards.fromJson(Map<String, dynamic> json) =>
      _$InviteRewardsFromJson(json);
}

@freezed
abstract class PassDef with _$PassDef {
  const factory PassDef({
    required List<PassTier> tiers,
    required Map<int, PassSeason> seasons,
  }) = _PassDef;

  factory PassDef.fromJson(Map<String, dynamic> json) =>
      _$PassDefFromJson(json);
}

/// Grant ids may hold `{season_unit}`-style placeholders filled from
/// [PassSeason] (C3 §4.3).
@freezed
abstract class PassTier with _$PassTier {
  const factory PassTier({
    required int tier,
    required List<Grant> free,
    required List<Grant> paid,
  }) = _PassTier;

  factory PassTier.fromJson(Map<String, dynamic> json) =>
      _$PassTierFromJson(json);
}

@freezed
abstract class PassSeason with _$PassSeason {
  const factory PassSeason({
    required String unit,
    required String skin,
    required String frame,
    required String effect,
    required int days,
    required String start,
    required String music,
  }) = _PassSeason;

  factory PassSeason.fromJson(Map<String, dynamic> json) =>
      _$PassSeasonFromJson(json);
}

// --------------------------------------------------------------------- shop

@freezed
abstract class ShopFile with _$ShopFile {
  const factory ShopFile({
    @JsonKey(name: r'$schema') required String schema,
    required String dataVersion,
    required String source,
    required List<Product> products,
    required Map<String, SkinDef> skins,
    required AdRules ads,
  }) = _ShopFile;

  factory ShopFile.fromJson(Map<String, dynamic> json) =>
      _$ShopFileFromJson(json);
}

@freezed
abstract class Product with _$Product {
  const factory Product({
    required String id,
    required String type,
    required double usd,
    required List<Grant> grants,
    int? windowH,
    bool? once,
    String? regionSwitch,

    /// Ichor price when the product can also be bought with Ichor.
    int? ichor,
  }) = _Product;

  factory Product.fromJson(Map<String, dynamic> json) =>
      _$ProductFromJson(json);
}

@freezed
abstract class SkinDef with _$SkinDef {
  const factory SkinDef({
    required String unit,
    required String fxColour,
    required String vfxSet,
    String? source,
  }) = _SkinDef;

  factory SkinDef.fromJson(Map<String, dynamic> json) =>
      _$SkinDefFromJson(json);
}

@freezed
abstract class AdRules with _$AdRules {
  const factory AdRules({
    required Map<String, AdPlacement> placements,
    required bool noInterstitials,
    required bool noBanners,
    required UnlockRule unlock,
  }) = _AdRules;

  factory AdRules.fromJson(Map<String, dynamic> json) =>
      _$AdRulesFromJson(json);
}

@freezed
abstract class AdPlacement with _$AdPlacement {
  const factory AdPlacement({
    int? perDay,
    int? perDayPerLine,
    num? minutes,
    num? minutesOfBestWave,
    String? per,
    required String adFree,
    String? noFill,
  }) = _AdPlacement;

  factory AdPlacement.fromJson(Map<String, dynamic> json) =>
      _$AdPlacementFromJson(json);
}

// ------------------------------------------------------------------- market

@freezed
abstract class MarketFile with _$MarketFile {
  const factory MarketFile({
    @JsonKey(name: r'$schema') required String schema,
    required String dataVersion,
    required String source,
    required String version,
    required String currency,
    required BasePass fee,
    required BasePass tax,
    required BasePass listings,
    required int purchasesPerDay,
    required int listingHours,
    required int relistHoldDays,
    required MarketPricing pricing,
    required MarketGates gates,
    required List<String> regionBlockPaidItems,
    required UnitReset unitReset,
    required List<String> tradable,
  }) = _MarketFile;

  factory MarketFile.fromJson(Map<String, dynamic> json) =>
      _$MarketFileFromJson(json);
}

/// A value without and with the Pilgrimage Pass.
@freezed
abstract class BasePass with _$BasePass {
  const factory BasePass({required num base, required num pass}) = _BasePass;

  factory BasePass.fromJson(Map<String, dynamic> json) =>
      _$BasePassFromJson(json);
}

@freezed
abstract class MarketPricing with _$MarketPricing {
  const factory MarketPricing({
    required int openDays,
    required int minSalesToCap,
    required num bandPct,
    required List<num> bandPctRange,
    required String average,
    required double trim,
    required String recalc,
    required int floor,
    required int ceiling,
  }) = _MarketPricing;

  factory MarketPricing.fromJson(Map<String, dynamic> json) =>
      _$MarketPricingFromJson(json);
}

@freezed
abstract class MarketGates with _$MarketGates {
  const factory MarketGates({
    required bool googleLinked,
    required int accountAgeDays,
    required int chapterCleared,
  }) = _MarketGates;

  factory MarketGates.fromJson(Map<String, dynamic> json) =>
      _$MarketGatesFromJson(json);
}

@freezed
abstract class UnitReset with _$UnitReset {
  const factory UnitReset({
    required int level,
    required int ascension,
    required String form,
    required int skills,
    Object? blessing,
    required String gear,
    Object? refund,
  }) = _UnitReset;

  factory UnitReset.fromJson(Map<String, dynamic> json) =>
      _$UnitResetFromJson(json);
}

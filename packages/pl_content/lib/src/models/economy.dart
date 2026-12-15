// data/economy.json (economy §3, §5–§11). Rates are fractions (C3 §3).
import 'package:freezed_annotation/freezed_annotation.dart';

import 'common.dart';

part 'economy.freezed.dart';
part 'economy.g.dart';

@freezed
abstract class EconomyFile with _$EconomyFile {
  const factory EconomyFile({
    @JsonKey(name: r'$schema') required String schema,
    required String dataVersion,
    required String source,
    required int version,
    required OfferingsRules offerings,
    required XpGold xpGold,
    required OreRules ore,
    required SigilRules sigils,
    required CrestRules crests,
    required DustRules dust,
    required CoreRules cores,
    required RelicRules relics,
    required SkillUpgradeCost skillUpgrade,
    required ShinyTransfer shinyTransfer,
    required Map<String, List<String>> raidGearDrops,
    required RaidTickets raidTickets,
    required FriendshipRules friendship,
    required FateThreadRules fateThreads,
    required EggRules eggs,
    required BeastSpiritRules beastSpirit,
    required Map<int, int> petSellGold,
    required OfflineRules offline,
    required PassXpRules passXp,
    required SummonerLevelRules summonerLevel,
  }) = _EconomyFile;

  factory EconomyFile.fromJson(Map<String, dynamic> json) =>
      _$EconomyFileFromJson(json);
}

/// `base × growth ^ D` (C3 §5).
@freezed
abstract class GrowthCurve with _$GrowthCurve {
  const factory GrowthCurve({required double base, required double growth}) =
      _GrowthCurve;

  factory GrowthCurve.fromJson(Map<String, dynamic> json) =>
      _$GrowthCurveFromJson(json);
}

@freezed
abstract class OfferingsRules with _$OfferingsRules {
  const factory OfferingsRules({
    required GrowthCurve waveValue,
    required InfiniteOfferings infinite,
    required num storyReplayW,
    required StoryFirstClear storyFirstClear,
    required num legendW,

    /// Raid tier → multiple of W(D).
    required Map<String, num> raidW,
    required num infiniteFirstMilestoneW,

    /// Chapters cleared ("0"–"4") → daily cap (economy §3.2).
    required Map<int, int> dailyCapByChaptersCleared,
    required List<String> capCounts,
    required double manualUltBonus,
    required AdBoost adBoost,
  }) = _OfferingsRules;

  factory OfferingsRules.fromJson(Map<String, dynamic> json) =>
      _$OfferingsRulesFromJson(json);
}

@freezed
abstract class InfiniteOfferings with _$InfiniteOfferings {
  const factory InfiniteOfferings({
    required num perWaveW,
    required int bossWaveEvery,
    required num bossWaveMult,
  }) = _InfiniteOfferings;

  factory InfiniteOfferings.fromJson(Map<String, dynamic> json) =>
      _$InfiniteOfferingsFromJson(json);
}

@freezed
abstract class StoryFirstClear with _$StoryFirstClear {
  const factory StoryFirstClear({
    required num base,
    required double perAct,
    required num bossActMult,
    required List<int> bossActs,
  }) = _StoryFirstClear;

  factory StoryFirstClear.fromJson(Map<String, dynamic> json) =>
      _$StoryFirstClearFromJson(json);
}

@freezed
abstract class AdBoost with _$AdBoost {
  const factory AdBoost({
    required num mult,
    required int minutes,
    required int perDay,
    required bool countsTowardCap,
  }) = _AdBoost;

  factory AdBoost.fromJson(Map<String, dynamic> json) =>
      _$AdBoostFromJson(json);
}

@freezed
abstract class XpGold with _$XpGold {
  const factory XpGold({
    /// `k × L ^ exp`.
    required XpToNext xpToNext,
    required num goldPerXp,
    required num xpScroll,
    required XpGoldPerWave perWave,
    required int actFinishWaves,
    required num firstClearMult,
  }) = _XpGold;

  factory XpGold.fromJson(Map<String, dynamic> json) => _$XpGoldFromJson(json);
}

@freezed
abstract class XpToNext with _$XpToNext {
  const factory XpToNext({required double k, required double exp}) = _XpToNext;

  factory XpToNext.fromJson(Map<String, dynamic> json) =>
      _$XpToNextFromJson(json);
}

@freezed
abstract class XpGoldPerWave with _$XpGoldPerWave {
  const factory XpGoldPerWave({
    required GrowthCurve xp,
    required GrowthCurve gold,
  }) = _XpGoldPerWave;

  factory XpGoldPerWave.fromJson(Map<String, dynamic> json) =>
      _$XpGoldPerWaveFromJson(json);
}

@freezed
abstract class OreRules with _$OreRules {
  const factory OreRules({
    required GrowthCurve perWave,
    required num bossWaveMult,
    required Map<String, num> raid,
  }) = _OreRules;

  factory OreRules.fromJson(Map<String, dynamic> json) =>
      _$OreRulesFromJson(json);
}

@freezed
abstract class SigilRules with _$SigilRules {
  const factory SigilRules({
    required int firstClear,
    required int replay,
    required int replayBoosted,
    required int boostedReplaysPerDay,
    required double infiniteWaveChance,
    required int infiniteBossWave,
    required int infiniteFirstMilestone,
    required int dailyCapPerMyth,
  }) = _SigilRules;

  factory SigilRules.fromJson(Map<String, dynamic> json) =>
      _$SigilRulesFromJson(json);
}

@freezed
abstract class CrestRules with _$CrestRules {
  const factory CrestRules({
    /// By Legend Stage 1–5.
    required List<int> firstClear,
    required List<int> replay,
  }) = _CrestRules;

  factory CrestRules.fromJson(Map<String, dynamic> json) =>
      _$CrestRulesFromJson(json);
}

@freezed
abstract class DustRules with _$DustRules {
  const factory DustRules({
    required int infiniteBossFirst,
    required int infiniteBossRepeat,
    required int dailyCap,
    required num offlinePerHour,
  }) = _DustRules;

  factory DustRules.fromJson(Map<String, dynamic> json) =>
      _$DustRulesFromJson(json);
}

@freezed
abstract class CoreRules with _$CoreRules {
  const factory CoreRules({
    required Map<String, num> raid,
    required int weeklyQuests,
    required List<int> event,
  }) = _CoreRules;

  factory CoreRules.fromJson(Map<String, dynamic> json) =>
      _$CoreRulesFromJson(json);
}

@freezed
abstract class RelicRules with _$RelicRules {
  const factory RelicRules({
    required int infiniteFirstMilestone,
    required int infiniteRepeatMilestone,
    required int dailyCapPerMyth,
    required Map<String, num> raid,
    required List<int> event,
  }) = _RelicRules;

  factory RelicRules.fromJson(Map<String, dynamic> json) =>
      _$RelicRulesFromJson(json);
}

@freezed
abstract class SkillUpgradeCost with _$SkillUpgradeCost {
  const factory SkillUpgradeCost({
    /// Cost of skill level 2–5.
    required List<int> relics,
    required List<int> gold,
  }) = _SkillUpgradeCost;

  factory SkillUpgradeCost.fromJson(Map<String, dynamic> json) =>
      _$SkillUpgradeCostFromJson(json);
}

@freezed
abstract class ShinyTransfer with _$ShinyTransfer {
  const factory ShinyTransfer({required int gold, required int relics}) =
      _ShinyTransfer;

  factory ShinyTransfer.fromJson(Map<String, dynamic> json) =>
      _$ShinyTransferFromJson(json);
}

@freezed
abstract class RaidTickets with _$RaidTickets {
  const factory RaidTickets({
    /// Kill kind (`regular`, `elite`, `boss`) → drop chance.
    required Map<String, double> chance,
    required int dailyCap,
    required int holdCap,
    required int fromChapter,
    required int costPerRaid,
  }) = _RaidTickets;

  factory RaidTickets.fromJson(Map<String, dynamic> json) =>
      _$RaidTicketsFromJson(json);
}

@freezed
abstract class FriendshipRules with _$FriendshipRules {
  const factory FriendshipRules({
    required List<FriendshipShopEntry> shop,
    required int fpLenderPerBorrow,
    required int fpLenderDailyCap,
    required int fpBorrowerPerBorrow,
    required int fpPerSend,
    required int dailySendCap,
  }) = _FriendshipRules;

  factory FriendshipRules.fromJson(Map<String, dynamic> json) =>
      _$FriendshipRulesFromJson(json);
}

@freezed
abstract class FriendshipShopEntry with _$FriendshipShopEntry {
  const factory FriendshipShopEntry({
    required String item,
    required int n,
    required int fp,
    String? limit,
  }) = _FriendshipShopEntry;

  factory FriendshipShopEntry.fromJson(Map<String, dynamic> json) =>
      _$FriendshipShopEntryFromJson(json);
}

@freezed
abstract class FateThreadRules with _$FateThreadRules {
  const factory FateThreadRules({
    required int storyFirstClear,
    required int storyBossFirstClear,
    required int legendFirstClear,
    required int infiniteFirstMilestone,
    required Map<String, num> raid,
    required int loginDaily,
    required int dailyQuests,
    required int weeklyQuests,

    /// Pass tier → Fate Threads on the free track.
    required Map<int, int> passFreeTiers,
    required int event,
    required int unlockGift,
  }) = _FateThreadRules;

  factory FateThreadRules.fromJson(Map<String, dynamic> json) =>
      _$FateThreadRulesFromJson(json);
}

@freezed
abstract class EggRules with _$EggRules {
  const factory EggRules({
    required Map<String, double> chance,
    required int dailyCapKills,
    required InfiniteEggMilestone infiniteMilestone,
    required Map<String, double> raid,
    required ChapterAct firstEgg,
  }) = _EggRules;

  factory EggRules.fromJson(Map<String, dynamic> json) =>
      _$EggRulesFromJson(json);
}

@freezed
abstract class InfiniteEggMilestone with _$InfiniteEggMilestone {
  const factory InfiniteEggMilestone({
    required int every,
    required int repeatDailyCap,
  }) = _InfiniteEggMilestone;

  factory InfiniteEggMilestone.fromJson(Map<String, dynamic> json) =>
      _$InfiniteEggMilestoneFromJson(json);
}

@freezed
abstract class ChapterAct with _$ChapterAct {
  const factory ChapterAct({required int chapter, required int act}) =
      _ChapterAct;

  factory ChapterAct.fromJson(Map<String, dynamic> json) =>
      _$ChapterActFromJson(json);
}

@freezed
abstract class BeastSpiritRules with _$BeastSpiritRules {
  const factory BeastSpiritRules({
    required num perLevelK,

    /// Pet tier → Beast Spirit from salvage.
    required Map<int, num> salvage,
    required num salvageLevelDiv,
    required int infiniteBossWave,
    required int dailyCap,
  }) = _BeastSpiritRules;

  factory BeastSpiritRules.fromJson(Map<String, dynamic> json) =>
      _$BeastSpiritRulesFromJson(json);
}

@freezed
abstract class OfflineRules with _$OfflineRules {
  const factory OfflineRules({
    required num hoursBase,
    required num hoursPerChapter,
    required num hoursMax,
    required num wavesPerHourGoldXpOre,
    required num offeringsWavesPerHour,
    required num dustPerHour,
    required int requiresChapterClearedForOfferings,
    required num adMult,
  }) = _OfflineRules;

  factory OfflineRules.fromJson(Map<String, dynamic> json) =>
      _$OfflineRulesFromJson(json);
}

@freezed
abstract class PassXpRules with _$PassXpRules {
  const factory PassXpRules({
    required int perWaves,
    required int dailyCap,
    required int perTier,
    required int tiers,
    required int seasonDays,
  }) = _PassXpRules;

  factory PassXpRules.fromJson(Map<String, dynamic> json) =>
      _$PassXpRulesFromJson(json);
}

@freezed
abstract class SummonerLevelRules with _$SummonerLevelRules {
  const factory SummonerLevelRules({
    required int cap,
    required List<XpCurveSegment> xpToNext,
    required Map<String, num> xpPerKill,
    required OfflineXp offlineXp,
    required List<String> excluded,
    required List<String> countsForPlayer,
    required int rewardGoldPerLevel,
    required int frameEvery,
  }) = _SummonerLevelRules;

  factory SummonerLevelRules.fromJson(Map<String, dynamic> json) =>
      _$SummonerLevelRulesFromJson(json);
}

/// One piece of the Summoner XP curve; `levels` is the inclusive range.
@freezed
abstract class XpCurveSegment with _$XpCurveSegment {
  const factory XpCurveSegment({
    required List<int> levels,
    required String formula,
    required num k,
    num? base,
    num? offset,
  }) = _XpCurveSegment;

  factory XpCurveSegment.fromJson(Map<String, dynamic> json) =>
      _$XpCurveSegmentFromJson(json);
}

@freezed
abstract class OfflineXp with _$OfflineXp {
  const factory OfflineXp({
    required num wavesWorthPerHour,
    required String perWave,
    required bool insideOfflineCap,
  }) = _OfflineXp;

  factory OfflineXp.fromJson(Map<String, dynamic> json) =>
      _$OfflineXpFromJson(json);
}

/// Shared by rewards: a `{at, rewards}` milestone.
@freezed
abstract class Milestone with _$Milestone {
  const factory Milestone({required int at, required List<Grant> rewards}) =
      _Milestone;

  factory Milestone.fromJson(Map<String, dynamic> json) =>
      _$MilestoneFromJson(json);
}

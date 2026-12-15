// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'economy.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EconomyFile _$EconomyFileFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_EconomyFile',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        r'$schema',
        'data_version',
        'source',
        'version',
        'offerings',
        'xp_gold',
        'ore',
        'sigils',
        'crests',
        'dust',
        'cores',
        'relics',
        'skill_upgrade',
        'shiny_transfer',
        'raid_gear_drops',
        'raid_tickets',
        'friendship',
        'fate_threads',
        'eggs',
        'beast_spirit',
        'pet_sell_gold',
        'offline',
        'pass_xp',
        'summoner_level',
      ],
    );
    final val = _EconomyFile(
      schema: $checkedConvert(r'$schema', (v) => v as String),
      dataVersion: $checkedConvert('data_version', (v) => v as String),
      source: $checkedConvert('source', (v) => v as String),
      version: $checkedConvert('version', (v) => (v as num).toInt()),
      offerings: $checkedConvert(
        'offerings',
        (v) => OfferingsRules.fromJson(v as Map<String, dynamic>),
      ),
      xpGold: $checkedConvert(
        'xp_gold',
        (v) => XpGold.fromJson(v as Map<String, dynamic>),
      ),
      ore: $checkedConvert(
        'ore',
        (v) => OreRules.fromJson(v as Map<String, dynamic>),
      ),
      sigils: $checkedConvert(
        'sigils',
        (v) => SigilRules.fromJson(v as Map<String, dynamic>),
      ),
      crests: $checkedConvert(
        'crests',
        (v) => CrestRules.fromJson(v as Map<String, dynamic>),
      ),
      dust: $checkedConvert(
        'dust',
        (v) => DustRules.fromJson(v as Map<String, dynamic>),
      ),
      cores: $checkedConvert(
        'cores',
        (v) => CoreRules.fromJson(v as Map<String, dynamic>),
      ),
      relics: $checkedConvert(
        'relics',
        (v) => RelicRules.fromJson(v as Map<String, dynamic>),
      ),
      skillUpgrade: $checkedConvert(
        'skill_upgrade',
        (v) => SkillUpgradeCost.fromJson(v as Map<String, dynamic>),
      ),
      shinyTransfer: $checkedConvert(
        'shiny_transfer',
        (v) => ShinyTransfer.fromJson(v as Map<String, dynamic>),
      ),
      raidGearDrops: $checkedConvert(
        'raid_gear_drops',
        (v) => (v as Map<String, dynamic>).map(
          (k, e) => MapEntry(
            k,
            (e as List<dynamic>).map((e) => e as String).toList(),
          ),
        ),
      ),
      raidTickets: $checkedConvert(
        'raid_tickets',
        (v) => RaidTickets.fromJson(v as Map<String, dynamic>),
      ),
      friendship: $checkedConvert(
        'friendship',
        (v) => FriendshipRules.fromJson(v as Map<String, dynamic>),
      ),
      fateThreads: $checkedConvert(
        'fate_threads',
        (v) => FateThreadRules.fromJson(v as Map<String, dynamic>),
      ),
      eggs: $checkedConvert(
        'eggs',
        (v) => EggRules.fromJson(v as Map<String, dynamic>),
      ),
      beastSpirit: $checkedConvert(
        'beast_spirit',
        (v) => BeastSpiritRules.fromJson(v as Map<String, dynamic>),
      ),
      petSellGold: $checkedConvert(
        'pet_sell_gold',
        (v) => (v as Map<String, dynamic>).map(
          (k, e) => MapEntry(int.parse(k), (e as num).toInt()),
        ),
      ),
      offline: $checkedConvert(
        'offline',
        (v) => OfflineRules.fromJson(v as Map<String, dynamic>),
      ),
      passXp: $checkedConvert(
        'pass_xp',
        (v) => PassXpRules.fromJson(v as Map<String, dynamic>),
      ),
      summonerLevel: $checkedConvert(
        'summoner_level',
        (v) => SummonerLevelRules.fromJson(v as Map<String, dynamic>),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'schema': r'$schema',
    'dataVersion': 'data_version',
    'xpGold': 'xp_gold',
    'skillUpgrade': 'skill_upgrade',
    'shinyTransfer': 'shiny_transfer',
    'raidGearDrops': 'raid_gear_drops',
    'raidTickets': 'raid_tickets',
    'fateThreads': 'fate_threads',
    'beastSpirit': 'beast_spirit',
    'petSellGold': 'pet_sell_gold',
    'passXp': 'pass_xp',
    'summonerLevel': 'summoner_level',
  },
);

Map<String, dynamic> _$EconomyFileToJson(_EconomyFile instance) =>
    <String, dynamic>{
      r'$schema': instance.schema,
      'data_version': instance.dataVersion,
      'source': instance.source,
      'version': instance.version,
      'offerings': instance.offerings.toJson(),
      'xp_gold': instance.xpGold.toJson(),
      'ore': instance.ore.toJson(),
      'sigils': instance.sigils.toJson(),
      'crests': instance.crests.toJson(),
      'dust': instance.dust.toJson(),
      'cores': instance.cores.toJson(),
      'relics': instance.relics.toJson(),
      'skill_upgrade': instance.skillUpgrade.toJson(),
      'shiny_transfer': instance.shinyTransfer.toJson(),
      'raid_gear_drops': instance.raidGearDrops,
      'raid_tickets': instance.raidTickets.toJson(),
      'friendship': instance.friendship.toJson(),
      'fate_threads': instance.fateThreads.toJson(),
      'eggs': instance.eggs.toJson(),
      'beast_spirit': instance.beastSpirit.toJson(),
      'pet_sell_gold': instance.petSellGold.map(
        (k, e) => MapEntry(k.toString(), e),
      ),
      'offline': instance.offline.toJson(),
      'pass_xp': instance.passXp.toJson(),
      'summoner_level': instance.summonerLevel.toJson(),
    };

_GrowthCurve _$GrowthCurveFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_GrowthCurve', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['base', 'growth']);
      final val = _GrowthCurve(
        base: $checkedConvert('base', (v) => (v as num).toDouble()),
        growth: $checkedConvert('growth', (v) => (v as num).toDouble()),
      );
      return val;
    });

Map<String, dynamic> _$GrowthCurveToJson(_GrowthCurve instance) =>
    <String, dynamic>{'base': instance.base, 'growth': instance.growth};

_OfferingsRules _$OfferingsRulesFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_OfferingsRules',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          allowedKeys: const [
            'wave_value',
            'infinite',
            'story_replay_w',
            'story_first_clear',
            'legend_w',
            'raid_w',
            'infinite_first_milestone_w',
            'daily_cap_by_chapters_cleared',
            'cap_counts',
            'manual_ult_bonus',
            'ad_boost',
          ],
        );
        final val = _OfferingsRules(
          waveValue: $checkedConvert(
            'wave_value',
            (v) => GrowthCurve.fromJson(v as Map<String, dynamic>),
          ),
          infinite: $checkedConvert(
            'infinite',
            (v) => InfiniteOfferings.fromJson(v as Map<String, dynamic>),
          ),
          storyReplayW: $checkedConvert('story_replay_w', (v) => v as num),
          storyFirstClear: $checkedConvert(
            'story_first_clear',
            (v) => StoryFirstClear.fromJson(v as Map<String, dynamic>),
          ),
          legendW: $checkedConvert('legend_w', (v) => v as num),
          raidW: $checkedConvert(
            'raid_w',
            (v) => Map<String, num>.from(v as Map),
          ),
          infiniteFirstMilestoneW: $checkedConvert(
            'infinite_first_milestone_w',
            (v) => v as num,
          ),
          dailyCapByChaptersCleared: $checkedConvert(
            'daily_cap_by_chapters_cleared',
            (v) => (v as Map<String, dynamic>).map(
              (k, e) => MapEntry(int.parse(k), (e as num).toInt()),
            ),
          ),
          capCounts: $checkedConvert(
            'cap_counts',
            (v) => (v as List<dynamic>).map((e) => e as String).toList(),
          ),
          manualUltBonus: $checkedConvert(
            'manual_ult_bonus',
            (v) => (v as num).toDouble(),
          ),
          adBoost: $checkedConvert(
            'ad_boost',
            (v) => AdBoost.fromJson(v as Map<String, dynamic>),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'waveValue': 'wave_value',
        'storyReplayW': 'story_replay_w',
        'storyFirstClear': 'story_first_clear',
        'legendW': 'legend_w',
        'raidW': 'raid_w',
        'infiniteFirstMilestoneW': 'infinite_first_milestone_w',
        'dailyCapByChaptersCleared': 'daily_cap_by_chapters_cleared',
        'capCounts': 'cap_counts',
        'manualUltBonus': 'manual_ult_bonus',
        'adBoost': 'ad_boost',
      },
    );

Map<String, dynamic> _$OfferingsRulesToJson(_OfferingsRules instance) =>
    <String, dynamic>{
      'wave_value': instance.waveValue.toJson(),
      'infinite': instance.infinite.toJson(),
      'story_replay_w': instance.storyReplayW,
      'story_first_clear': instance.storyFirstClear.toJson(),
      'legend_w': instance.legendW,
      'raid_w': instance.raidW,
      'infinite_first_milestone_w': instance.infiniteFirstMilestoneW,
      'daily_cap_by_chapters_cleared': instance.dailyCapByChaptersCleared.map(
        (k, e) => MapEntry(k.toString(), e),
      ),
      'cap_counts': instance.capCounts,
      'manual_ult_bonus': instance.manualUltBonus,
      'ad_boost': instance.adBoost.toJson(),
    };

_InfiniteOfferings _$InfiniteOfferingsFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_InfiniteOfferings',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          allowedKeys: const [
            'per_wave_w',
            'boss_wave_every',
            'boss_wave_mult',
          ],
        );
        final val = _InfiniteOfferings(
          perWaveW: $checkedConvert('per_wave_w', (v) => v as num),
          bossWaveEvery: $checkedConvert(
            'boss_wave_every',
            (v) => (v as num).toInt(),
          ),
          bossWaveMult: $checkedConvert('boss_wave_mult', (v) => v as num),
        );
        return val;
      },
      fieldKeyMap: const {
        'perWaveW': 'per_wave_w',
        'bossWaveEvery': 'boss_wave_every',
        'bossWaveMult': 'boss_wave_mult',
      },
    );

Map<String, dynamic> _$InfiniteOfferingsToJson(_InfiniteOfferings instance) =>
    <String, dynamic>{
      'per_wave_w': instance.perWaveW,
      'boss_wave_every': instance.bossWaveEvery,
      'boss_wave_mult': instance.bossWaveMult,
    };

_StoryFirstClear _$StoryFirstClearFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_StoryFirstClear',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          allowedKeys: const ['base', 'per_act', 'boss_act_mult', 'boss_acts'],
        );
        final val = _StoryFirstClear(
          base: $checkedConvert('base', (v) => v as num),
          perAct: $checkedConvert('per_act', (v) => (v as num).toDouble()),
          bossActMult: $checkedConvert('boss_act_mult', (v) => v as num),
          bossActs: $checkedConvert(
            'boss_acts',
            (v) => (v as List<dynamic>).map((e) => (e as num).toInt()).toList(),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'perAct': 'per_act',
        'bossActMult': 'boss_act_mult',
        'bossActs': 'boss_acts',
      },
    );

Map<String, dynamic> _$StoryFirstClearToJson(_StoryFirstClear instance) =>
    <String, dynamic>{
      'base': instance.base,
      'per_act': instance.perAct,
      'boss_act_mult': instance.bossActMult,
      'boss_acts': instance.bossActs,
    };

_AdBoost _$AdBoostFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_AdBoost',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const ['mult', 'minutes', 'per_day', 'counts_toward_cap'],
    );
    final val = _AdBoost(
      mult: $checkedConvert('mult', (v) => v as num),
      minutes: $checkedConvert('minutes', (v) => (v as num).toInt()),
      perDay: $checkedConvert('per_day', (v) => (v as num).toInt()),
      countsTowardCap: $checkedConvert('counts_toward_cap', (v) => v as bool),
    );
    return val;
  },
  fieldKeyMap: const {
    'perDay': 'per_day',
    'countsTowardCap': 'counts_toward_cap',
  },
);

Map<String, dynamic> _$AdBoostToJson(_AdBoost instance) => <String, dynamic>{
  'mult': instance.mult,
  'minutes': instance.minutes,
  'per_day': instance.perDay,
  'counts_toward_cap': instance.countsTowardCap,
};

_XpGold _$XpGoldFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_XpGold',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'xp_to_next',
        'gold_per_xp',
        'xp_scroll',
        'per_wave',
        'act_finish_waves',
        'first_clear_mult',
      ],
    );
    final val = _XpGold(
      xpToNext: $checkedConvert(
        'xp_to_next',
        (v) => XpToNext.fromJson(v as Map<String, dynamic>),
      ),
      goldPerXp: $checkedConvert('gold_per_xp', (v) => v as num),
      xpScroll: $checkedConvert('xp_scroll', (v) => v as num),
      perWave: $checkedConvert(
        'per_wave',
        (v) => XpGoldPerWave.fromJson(v as Map<String, dynamic>),
      ),
      actFinishWaves: $checkedConvert(
        'act_finish_waves',
        (v) => (v as num).toInt(),
      ),
      firstClearMult: $checkedConvert('first_clear_mult', (v) => v as num),
    );
    return val;
  },
  fieldKeyMap: const {
    'xpToNext': 'xp_to_next',
    'goldPerXp': 'gold_per_xp',
    'xpScroll': 'xp_scroll',
    'perWave': 'per_wave',
    'actFinishWaves': 'act_finish_waves',
    'firstClearMult': 'first_clear_mult',
  },
);

Map<String, dynamic> _$XpGoldToJson(_XpGold instance) => <String, dynamic>{
  'xp_to_next': instance.xpToNext.toJson(),
  'gold_per_xp': instance.goldPerXp,
  'xp_scroll': instance.xpScroll,
  'per_wave': instance.perWave.toJson(),
  'act_finish_waves': instance.actFinishWaves,
  'first_clear_mult': instance.firstClearMult,
};

_XpToNext _$XpToNextFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_XpToNext', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['k', 'exp']);
      final val = _XpToNext(
        k: $checkedConvert('k', (v) => (v as num).toDouble()),
        exp: $checkedConvert('exp', (v) => (v as num).toDouble()),
      );
      return val;
    });

Map<String, dynamic> _$XpToNextToJson(_XpToNext instance) => <String, dynamic>{
  'k': instance.k,
  'exp': instance.exp,
};

_XpGoldPerWave _$XpGoldPerWaveFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_XpGoldPerWave', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['xp', 'gold']);
      final val = _XpGoldPerWave(
        xp: $checkedConvert(
          'xp',
          (v) => GrowthCurve.fromJson(v as Map<String, dynamic>),
        ),
        gold: $checkedConvert(
          'gold',
          (v) => GrowthCurve.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$XpGoldPerWaveToJson(_XpGoldPerWave instance) =>
    <String, dynamic>{
      'xp': instance.xp.toJson(),
      'gold': instance.gold.toJson(),
    };

_OreRules _$OreRulesFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_OreRules',
  json,
  ($checkedConvert) {
    $checkKeys(json, allowedKeys: const ['per_wave', 'boss_wave_mult', 'raid']);
    final val = _OreRules(
      perWave: $checkedConvert(
        'per_wave',
        (v) => GrowthCurve.fromJson(v as Map<String, dynamic>),
      ),
      bossWaveMult: $checkedConvert('boss_wave_mult', (v) => v as num),
      raid: $checkedConvert('raid', (v) => Map<String, num>.from(v as Map)),
    );
    return val;
  },
  fieldKeyMap: const {'perWave': 'per_wave', 'bossWaveMult': 'boss_wave_mult'},
);

Map<String, dynamic> _$OreRulesToJson(_OreRules instance) => <String, dynamic>{
  'per_wave': instance.perWave.toJson(),
  'boss_wave_mult': instance.bossWaveMult,
  'raid': instance.raid,
};

_SigilRules _$SigilRulesFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_SigilRules',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'first_clear',
        'replay',
        'replay_boosted',
        'boosted_replays_per_day',
        'infinite_wave_chance',
        'infinite_boss_wave',
        'infinite_first_milestone',
        'daily_cap_per_myth',
      ],
    );
    final val = _SigilRules(
      firstClear: $checkedConvert('first_clear', (v) => (v as num).toInt()),
      replay: $checkedConvert('replay', (v) => (v as num).toInt()),
      replayBoosted: $checkedConvert(
        'replay_boosted',
        (v) => (v as num).toInt(),
      ),
      boostedReplaysPerDay: $checkedConvert(
        'boosted_replays_per_day',
        (v) => (v as num).toInt(),
      ),
      infiniteWaveChance: $checkedConvert(
        'infinite_wave_chance',
        (v) => (v as num).toDouble(),
      ),
      infiniteBossWave: $checkedConvert(
        'infinite_boss_wave',
        (v) => (v as num).toInt(),
      ),
      infiniteFirstMilestone: $checkedConvert(
        'infinite_first_milestone',
        (v) => (v as num).toInt(),
      ),
      dailyCapPerMyth: $checkedConvert(
        'daily_cap_per_myth',
        (v) => (v as num).toInt(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'firstClear': 'first_clear',
    'replayBoosted': 'replay_boosted',
    'boostedReplaysPerDay': 'boosted_replays_per_day',
    'infiniteWaveChance': 'infinite_wave_chance',
    'infiniteBossWave': 'infinite_boss_wave',
    'infiniteFirstMilestone': 'infinite_first_milestone',
    'dailyCapPerMyth': 'daily_cap_per_myth',
  },
);

Map<String, dynamic> _$SigilRulesToJson(_SigilRules instance) =>
    <String, dynamic>{
      'first_clear': instance.firstClear,
      'replay': instance.replay,
      'replay_boosted': instance.replayBoosted,
      'boosted_replays_per_day': instance.boostedReplaysPerDay,
      'infinite_wave_chance': instance.infiniteWaveChance,
      'infinite_boss_wave': instance.infiniteBossWave,
      'infinite_first_milestone': instance.infiniteFirstMilestone,
      'daily_cap_per_myth': instance.dailyCapPerMyth,
    };

_CrestRules _$CrestRulesFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_CrestRules', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['first_clear', 'replay']);
      final val = _CrestRules(
        firstClear: $checkedConvert(
          'first_clear',
          (v) => (v as List<dynamic>).map((e) => (e as num).toInt()).toList(),
        ),
        replay: $checkedConvert(
          'replay',
          (v) => (v as List<dynamic>).map((e) => (e as num).toInt()).toList(),
        ),
      );
      return val;
    }, fieldKeyMap: const {'firstClear': 'first_clear'});

Map<String, dynamic> _$CrestRulesToJson(_CrestRules instance) =>
    <String, dynamic>{
      'first_clear': instance.firstClear,
      'replay': instance.replay,
    };

_DustRules _$DustRulesFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_DustRules',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'infinite_boss_first',
        'infinite_boss_repeat',
        'daily_cap',
        'offline_per_hour',
      ],
    );
    final val = _DustRules(
      infiniteBossFirst: $checkedConvert(
        'infinite_boss_first',
        (v) => (v as num).toInt(),
      ),
      infiniteBossRepeat: $checkedConvert(
        'infinite_boss_repeat',
        (v) => (v as num).toInt(),
      ),
      dailyCap: $checkedConvert('daily_cap', (v) => (v as num).toInt()),
      offlinePerHour: $checkedConvert('offline_per_hour', (v) => v as num),
    );
    return val;
  },
  fieldKeyMap: const {
    'infiniteBossFirst': 'infinite_boss_first',
    'infiniteBossRepeat': 'infinite_boss_repeat',
    'dailyCap': 'daily_cap',
    'offlinePerHour': 'offline_per_hour',
  },
);

Map<String, dynamic> _$DustRulesToJson(_DustRules instance) =>
    <String, dynamic>{
      'infinite_boss_first': instance.infiniteBossFirst,
      'infinite_boss_repeat': instance.infiniteBossRepeat,
      'daily_cap': instance.dailyCap,
      'offline_per_hour': instance.offlinePerHour,
    };

_CoreRules _$CoreRulesFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_CoreRules',
  json,
  ($checkedConvert) {
    $checkKeys(json, allowedKeys: const ['raid', 'weekly_quests', 'event']);
    final val = _CoreRules(
      raid: $checkedConvert('raid', (v) => Map<String, num>.from(v as Map)),
      weeklyQuests: $checkedConvert('weekly_quests', (v) => (v as num).toInt()),
      event: $checkedConvert(
        'event',
        (v) => (v as List<dynamic>).map((e) => (e as num).toInt()).toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {'weeklyQuests': 'weekly_quests'},
);

Map<String, dynamic> _$CoreRulesToJson(_CoreRules instance) =>
    <String, dynamic>{
      'raid': instance.raid,
      'weekly_quests': instance.weeklyQuests,
      'event': instance.event,
    };

_RelicRules _$RelicRulesFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_RelicRules',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'infinite_first_milestone',
        'infinite_repeat_milestone',
        'daily_cap_per_myth',
        'raid',
        'event',
      ],
    );
    final val = _RelicRules(
      infiniteFirstMilestone: $checkedConvert(
        'infinite_first_milestone',
        (v) => (v as num).toInt(),
      ),
      infiniteRepeatMilestone: $checkedConvert(
        'infinite_repeat_milestone',
        (v) => (v as num).toInt(),
      ),
      dailyCapPerMyth: $checkedConvert(
        'daily_cap_per_myth',
        (v) => (v as num).toInt(),
      ),
      raid: $checkedConvert('raid', (v) => Map<String, num>.from(v as Map)),
      event: $checkedConvert(
        'event',
        (v) => (v as List<dynamic>).map((e) => (e as num).toInt()).toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'infiniteFirstMilestone': 'infinite_first_milestone',
    'infiniteRepeatMilestone': 'infinite_repeat_milestone',
    'dailyCapPerMyth': 'daily_cap_per_myth',
  },
);

Map<String, dynamic> _$RelicRulesToJson(_RelicRules instance) =>
    <String, dynamic>{
      'infinite_first_milestone': instance.infiniteFirstMilestone,
      'infinite_repeat_milestone': instance.infiniteRepeatMilestone,
      'daily_cap_per_myth': instance.dailyCapPerMyth,
      'raid': instance.raid,
      'event': instance.event,
    };

_SkillUpgradeCost _$SkillUpgradeCostFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_SkillUpgradeCost', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['relics', 'gold']);
      final val = _SkillUpgradeCost(
        relics: $checkedConvert(
          'relics',
          (v) => (v as List<dynamic>).map((e) => (e as num).toInt()).toList(),
        ),
        gold: $checkedConvert(
          'gold',
          (v) => (v as List<dynamic>).map((e) => (e as num).toInt()).toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$SkillUpgradeCostToJson(_SkillUpgradeCost instance) =>
    <String, dynamic>{'relics': instance.relics, 'gold': instance.gold};

_ShinyTransfer _$ShinyTransferFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_ShinyTransfer', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['gold', 'relics']);
      final val = _ShinyTransfer(
        gold: $checkedConvert('gold', (v) => (v as num).toInt()),
        relics: $checkedConvert('relics', (v) => (v as num).toInt()),
      );
      return val;
    });

Map<String, dynamic> _$ShinyTransferToJson(_ShinyTransfer instance) =>
    <String, dynamic>{'gold': instance.gold, 'relics': instance.relics};

_RaidTickets _$RaidTicketsFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_RaidTickets',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'chance',
        'daily_cap',
        'hold_cap',
        'from_chapter',
        'cost_per_raid',
      ],
    );
    final val = _RaidTickets(
      chance: $checkedConvert(
        'chance',
        (v) => (v as Map<String, dynamic>).map(
          (k, e) => MapEntry(k, (e as num).toDouble()),
        ),
      ),
      dailyCap: $checkedConvert('daily_cap', (v) => (v as num).toInt()),
      holdCap: $checkedConvert('hold_cap', (v) => (v as num).toInt()),
      fromChapter: $checkedConvert('from_chapter', (v) => (v as num).toInt()),
      costPerRaid: $checkedConvert('cost_per_raid', (v) => (v as num).toInt()),
    );
    return val;
  },
  fieldKeyMap: const {
    'dailyCap': 'daily_cap',
    'holdCap': 'hold_cap',
    'fromChapter': 'from_chapter',
    'costPerRaid': 'cost_per_raid',
  },
);

Map<String, dynamic> _$RaidTicketsToJson(_RaidTickets instance) =>
    <String, dynamic>{
      'chance': instance.chance,
      'daily_cap': instance.dailyCap,
      'hold_cap': instance.holdCap,
      'from_chapter': instance.fromChapter,
      'cost_per_raid': instance.costPerRaid,
    };

_FriendshipRules _$FriendshipRulesFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_FriendshipRules',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          allowedKeys: const [
            'shop',
            'fp_lender_per_borrow',
            'fp_lender_daily_cap',
            'fp_borrower_per_borrow',
            'fp_per_send',
            'daily_send_cap',
          ],
        );
        final val = _FriendshipRules(
          shop: $checkedConvert(
            'shop',
            (v) => (v as List<dynamic>)
                .map(
                  (e) =>
                      FriendshipShopEntry.fromJson(e as Map<String, dynamic>),
                )
                .toList(),
          ),
          fpLenderPerBorrow: $checkedConvert(
            'fp_lender_per_borrow',
            (v) => (v as num).toInt(),
          ),
          fpLenderDailyCap: $checkedConvert(
            'fp_lender_daily_cap',
            (v) => (v as num).toInt(),
          ),
          fpBorrowerPerBorrow: $checkedConvert(
            'fp_borrower_per_borrow',
            (v) => (v as num).toInt(),
          ),
          fpPerSend: $checkedConvert('fp_per_send', (v) => (v as num).toInt()),
          dailySendCap: $checkedConvert(
            'daily_send_cap',
            (v) => (v as num).toInt(),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'fpLenderPerBorrow': 'fp_lender_per_borrow',
        'fpLenderDailyCap': 'fp_lender_daily_cap',
        'fpBorrowerPerBorrow': 'fp_borrower_per_borrow',
        'fpPerSend': 'fp_per_send',
        'dailySendCap': 'daily_send_cap',
      },
    );

Map<String, dynamic> _$FriendshipRulesToJson(_FriendshipRules instance) =>
    <String, dynamic>{
      'shop': instance.shop.map((e) => e.toJson()).toList(),
      'fp_lender_per_borrow': instance.fpLenderPerBorrow,
      'fp_lender_daily_cap': instance.fpLenderDailyCap,
      'fp_borrower_per_borrow': instance.fpBorrowerPerBorrow,
      'fp_per_send': instance.fpPerSend,
      'daily_send_cap': instance.dailySendCap,
    };

_FriendshipShopEntry _$FriendshipShopEntryFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_FriendshipShopEntry', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['item', 'n', 'fp', 'limit']);
      final val = _FriendshipShopEntry(
        item: $checkedConvert('item', (v) => v as String),
        n: $checkedConvert('n', (v) => (v as num).toInt()),
        fp: $checkedConvert('fp', (v) => (v as num).toInt()),
        limit: $checkedConvert('limit', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$FriendshipShopEntryToJson(
  _FriendshipShopEntry instance,
) => <String, dynamic>{
  'item': instance.item,
  'n': instance.n,
  'fp': instance.fp,
  'limit': ?instance.limit,
};

_FateThreadRules _$FateThreadRulesFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  '_FateThreadRules',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'story_first_clear',
        'story_boss_first_clear',
        'legend_first_clear',
        'infinite_first_milestone',
        'raid',
        'login_daily',
        'daily_quests',
        'weekly_quests',
        'pass_free_tiers',
        'event',
        'unlock_gift',
      ],
    );
    final val = _FateThreadRules(
      storyFirstClear: $checkedConvert(
        'story_first_clear',
        (v) => (v as num).toInt(),
      ),
      storyBossFirstClear: $checkedConvert(
        'story_boss_first_clear',
        (v) => (v as num).toInt(),
      ),
      legendFirstClear: $checkedConvert(
        'legend_first_clear',
        (v) => (v as num).toInt(),
      ),
      infiniteFirstMilestone: $checkedConvert(
        'infinite_first_milestone',
        (v) => (v as num).toInt(),
      ),
      raid: $checkedConvert('raid', (v) => Map<String, num>.from(v as Map)),
      loginDaily: $checkedConvert('login_daily', (v) => (v as num).toInt()),
      dailyQuests: $checkedConvert('daily_quests', (v) => (v as num).toInt()),
      weeklyQuests: $checkedConvert('weekly_quests', (v) => (v as num).toInt()),
      passFreeTiers: $checkedConvert(
        'pass_free_tiers',
        (v) => (v as Map<String, dynamic>).map(
          (k, e) => MapEntry(int.parse(k), (e as num).toInt()),
        ),
      ),
      event: $checkedConvert('event', (v) => (v as num).toInt()),
      unlockGift: $checkedConvert('unlock_gift', (v) => (v as num).toInt()),
    );
    return val;
  },
  fieldKeyMap: const {
    'storyFirstClear': 'story_first_clear',
    'storyBossFirstClear': 'story_boss_first_clear',
    'legendFirstClear': 'legend_first_clear',
    'infiniteFirstMilestone': 'infinite_first_milestone',
    'loginDaily': 'login_daily',
    'dailyQuests': 'daily_quests',
    'weeklyQuests': 'weekly_quests',
    'passFreeTiers': 'pass_free_tiers',
    'unlockGift': 'unlock_gift',
  },
);

Map<String, dynamic> _$FateThreadRulesToJson(_FateThreadRules instance) =>
    <String, dynamic>{
      'story_first_clear': instance.storyFirstClear,
      'story_boss_first_clear': instance.storyBossFirstClear,
      'legend_first_clear': instance.legendFirstClear,
      'infinite_first_milestone': instance.infiniteFirstMilestone,
      'raid': instance.raid,
      'login_daily': instance.loginDaily,
      'daily_quests': instance.dailyQuests,
      'weekly_quests': instance.weeklyQuests,
      'pass_free_tiers': instance.passFreeTiers.map(
        (k, e) => MapEntry(k.toString(), e),
      ),
      'event': instance.event,
      'unlock_gift': instance.unlockGift,
    };

_EggRules _$EggRulesFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_EggRules',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'chance',
        'daily_cap_kills',
        'infinite_milestone',
        'raid',
        'first_egg',
      ],
    );
    final val = _EggRules(
      chance: $checkedConvert(
        'chance',
        (v) => (v as Map<String, dynamic>).map(
          (k, e) => MapEntry(k, (e as num).toDouble()),
        ),
      ),
      dailyCapKills: $checkedConvert(
        'daily_cap_kills',
        (v) => (v as num).toInt(),
      ),
      infiniteMilestone: $checkedConvert(
        'infinite_milestone',
        (v) => InfiniteEggMilestone.fromJson(v as Map<String, dynamic>),
      ),
      raid: $checkedConvert(
        'raid',
        (v) => (v as Map<String, dynamic>).map(
          (k, e) => MapEntry(k, (e as num).toDouble()),
        ),
      ),
      firstEgg: $checkedConvert(
        'first_egg',
        (v) => ChapterAct.fromJson(v as Map<String, dynamic>),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'dailyCapKills': 'daily_cap_kills',
    'infiniteMilestone': 'infinite_milestone',
    'firstEgg': 'first_egg',
  },
);

Map<String, dynamic> _$EggRulesToJson(_EggRules instance) => <String, dynamic>{
  'chance': instance.chance,
  'daily_cap_kills': instance.dailyCapKills,
  'infinite_milestone': instance.infiniteMilestone.toJson(),
  'raid': instance.raid,
  'first_egg': instance.firstEgg.toJson(),
};

_InfiniteEggMilestone _$InfiniteEggMilestoneFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('_InfiniteEggMilestone', json, ($checkedConvert) {
  $checkKeys(json, allowedKeys: const ['every', 'repeat_daily_cap']);
  final val = _InfiniteEggMilestone(
    every: $checkedConvert('every', (v) => (v as num).toInt()),
    repeatDailyCap: $checkedConvert(
      'repeat_daily_cap',
      (v) => (v as num).toInt(),
    ),
  );
  return val;
}, fieldKeyMap: const {'repeatDailyCap': 'repeat_daily_cap'});

Map<String, dynamic> _$InfiniteEggMilestoneToJson(
  _InfiniteEggMilestone instance,
) => <String, dynamic>{
  'every': instance.every,
  'repeat_daily_cap': instance.repeatDailyCap,
};

_ChapterAct _$ChapterActFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_ChapterAct', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['chapter', 'act']);
      final val = _ChapterAct(
        chapter: $checkedConvert('chapter', (v) => (v as num).toInt()),
        act: $checkedConvert('act', (v) => (v as num).toInt()),
      );
      return val;
    });

Map<String, dynamic> _$ChapterActToJson(_ChapterAct instance) =>
    <String, dynamic>{'chapter': instance.chapter, 'act': instance.act};

_BeastSpiritRules _$BeastSpiritRulesFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_BeastSpiritRules',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          allowedKeys: const [
            'per_level_k',
            'salvage',
            'salvage_level_div',
            'infinite_boss_wave',
            'daily_cap',
          ],
        );
        final val = _BeastSpiritRules(
          perLevelK: $checkedConvert('per_level_k', (v) => v as num),
          salvage: $checkedConvert(
            'salvage',
            (v) => (v as Map<String, dynamic>).map(
              (k, e) => MapEntry(int.parse(k), e as num),
            ),
          ),
          salvageLevelDiv: $checkedConvert(
            'salvage_level_div',
            (v) => v as num,
          ),
          infiniteBossWave: $checkedConvert(
            'infinite_boss_wave',
            (v) => (v as num).toInt(),
          ),
          dailyCap: $checkedConvert('daily_cap', (v) => (v as num).toInt()),
        );
        return val;
      },
      fieldKeyMap: const {
        'perLevelK': 'per_level_k',
        'salvageLevelDiv': 'salvage_level_div',
        'infiniteBossWave': 'infinite_boss_wave',
        'dailyCap': 'daily_cap',
      },
    );

Map<String, dynamic> _$BeastSpiritRulesToJson(_BeastSpiritRules instance) =>
    <String, dynamic>{
      'per_level_k': instance.perLevelK,
      'salvage': instance.salvage.map((k, e) => MapEntry(k.toString(), e)),
      'salvage_level_div': instance.salvageLevelDiv,
      'infinite_boss_wave': instance.infiniteBossWave,
      'daily_cap': instance.dailyCap,
    };

_OfflineRules _$OfflineRulesFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_OfflineRules',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          allowedKeys: const [
            'hours_base',
            'hours_per_chapter',
            'hours_max',
            'waves_per_hour_gold_xp_ore',
            'offerings_waves_per_hour',
            'dust_per_hour',
            'requires_chapter_cleared_for_offerings',
            'ad_mult',
          ],
        );
        final val = _OfflineRules(
          hoursBase: $checkedConvert('hours_base', (v) => v as num),
          hoursPerChapter: $checkedConvert(
            'hours_per_chapter',
            (v) => v as num,
          ),
          hoursMax: $checkedConvert('hours_max', (v) => v as num),
          wavesPerHourGoldXpOre: $checkedConvert(
            'waves_per_hour_gold_xp_ore',
            (v) => v as num,
          ),
          offeringsWavesPerHour: $checkedConvert(
            'offerings_waves_per_hour',
            (v) => v as num,
          ),
          dustPerHour: $checkedConvert('dust_per_hour', (v) => v as num),
          requiresChapterClearedForOfferings: $checkedConvert(
            'requires_chapter_cleared_for_offerings',
            (v) => (v as num).toInt(),
          ),
          adMult: $checkedConvert('ad_mult', (v) => v as num),
        );
        return val;
      },
      fieldKeyMap: const {
        'hoursBase': 'hours_base',
        'hoursPerChapter': 'hours_per_chapter',
        'hoursMax': 'hours_max',
        'wavesPerHourGoldXpOre': 'waves_per_hour_gold_xp_ore',
        'offeringsWavesPerHour': 'offerings_waves_per_hour',
        'dustPerHour': 'dust_per_hour',
        'requiresChapterClearedForOfferings':
            'requires_chapter_cleared_for_offerings',
        'adMult': 'ad_mult',
      },
    );

Map<String, dynamic> _$OfflineRulesToJson(_OfflineRules instance) =>
    <String, dynamic>{
      'hours_base': instance.hoursBase,
      'hours_per_chapter': instance.hoursPerChapter,
      'hours_max': instance.hoursMax,
      'waves_per_hour_gold_xp_ore': instance.wavesPerHourGoldXpOre,
      'offerings_waves_per_hour': instance.offeringsWavesPerHour,
      'dust_per_hour': instance.dustPerHour,
      'requires_chapter_cleared_for_offerings':
          instance.requiresChapterClearedForOfferings,
      'ad_mult': instance.adMult,
    };

_PassXpRules _$PassXpRulesFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_PassXpRules',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'per_waves',
        'daily_cap',
        'per_tier',
        'tiers',
        'season_days',
      ],
    );
    final val = _PassXpRules(
      perWaves: $checkedConvert('per_waves', (v) => (v as num).toInt()),
      dailyCap: $checkedConvert('daily_cap', (v) => (v as num).toInt()),
      perTier: $checkedConvert('per_tier', (v) => (v as num).toInt()),
      tiers: $checkedConvert('tiers', (v) => (v as num).toInt()),
      seasonDays: $checkedConvert('season_days', (v) => (v as num).toInt()),
    );
    return val;
  },
  fieldKeyMap: const {
    'perWaves': 'per_waves',
    'dailyCap': 'daily_cap',
    'perTier': 'per_tier',
    'seasonDays': 'season_days',
  },
);

Map<String, dynamic> _$PassXpRulesToJson(_PassXpRules instance) =>
    <String, dynamic>{
      'per_waves': instance.perWaves,
      'daily_cap': instance.dailyCap,
      'per_tier': instance.perTier,
      'tiers': instance.tiers,
      'season_days': instance.seasonDays,
    };

_SummonerLevelRules _$SummonerLevelRulesFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_SummonerLevelRules',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          allowedKeys: const [
            'cap',
            'xp_to_next',
            'xp_per_kill',
            'offline_xp',
            'excluded',
            'counts_for_player',
            'reward_gold_per_level',
            'frame_every',
          ],
        );
        final val = _SummonerLevelRules(
          cap: $checkedConvert('cap', (v) => (v as num).toInt()),
          xpToNext: $checkedConvert(
            'xp_to_next',
            (v) => (v as List<dynamic>)
                .map((e) => XpCurveSegment.fromJson(e as Map<String, dynamic>))
                .toList(),
          ),
          xpPerKill: $checkedConvert(
            'xp_per_kill',
            (v) => Map<String, num>.from(v as Map),
          ),
          offlineXp: $checkedConvert(
            'offline_xp',
            (v) => OfflineXp.fromJson(v as Map<String, dynamic>),
          ),
          excluded: $checkedConvert(
            'excluded',
            (v) => (v as List<dynamic>).map((e) => e as String).toList(),
          ),
          countsForPlayer: $checkedConvert(
            'counts_for_player',
            (v) => (v as List<dynamic>).map((e) => e as String).toList(),
          ),
          rewardGoldPerLevel: $checkedConvert(
            'reward_gold_per_level',
            (v) => (v as num).toInt(),
          ),
          frameEvery: $checkedConvert('frame_every', (v) => (v as num).toInt()),
        );
        return val;
      },
      fieldKeyMap: const {
        'xpToNext': 'xp_to_next',
        'xpPerKill': 'xp_per_kill',
        'offlineXp': 'offline_xp',
        'countsForPlayer': 'counts_for_player',
        'rewardGoldPerLevel': 'reward_gold_per_level',
        'frameEvery': 'frame_every',
      },
    );

Map<String, dynamic> _$SummonerLevelRulesToJson(_SummonerLevelRules instance) =>
    <String, dynamic>{
      'cap': instance.cap,
      'xp_to_next': instance.xpToNext.map((e) => e.toJson()).toList(),
      'xp_per_kill': instance.xpPerKill,
      'offline_xp': instance.offlineXp.toJson(),
      'excluded': instance.excluded,
      'counts_for_player': instance.countsForPlayer,
      'reward_gold_per_level': instance.rewardGoldPerLevel,
      'frame_every': instance.frameEvery,
    };

_XpCurveSegment _$XpCurveSegmentFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_XpCurveSegment', json, ($checkedConvert) {
      $checkKeys(
        json,
        allowedKeys: const ['levels', 'formula', 'k', 'base', 'offset'],
      );
      final val = _XpCurveSegment(
        levels: $checkedConvert(
          'levels',
          (v) => (v as List<dynamic>).map((e) => (e as num).toInt()).toList(),
        ),
        formula: $checkedConvert('formula', (v) => v as String),
        k: $checkedConvert('k', (v) => v as num),
        base: $checkedConvert('base', (v) => v as num?),
        offset: $checkedConvert('offset', (v) => v as num?),
      );
      return val;
    });

Map<String, dynamic> _$XpCurveSegmentToJson(_XpCurveSegment instance) =>
    <String, dynamic>{
      'levels': instance.levels,
      'formula': instance.formula,
      'k': instance.k,
      'base': ?instance.base,
      'offset': ?instance.offset,
    };

_OfflineXp _$OfflineXpFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_OfflineXp',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'waves_worth_per_hour',
        'per_wave',
        'inside_offline_cap',
      ],
    );
    final val = _OfflineXp(
      wavesWorthPerHour: $checkedConvert(
        'waves_worth_per_hour',
        (v) => v as num,
      ),
      perWave: $checkedConvert('per_wave', (v) => v as String),
      insideOfflineCap: $checkedConvert('inside_offline_cap', (v) => v as bool),
    );
    return val;
  },
  fieldKeyMap: const {
    'wavesWorthPerHour': 'waves_worth_per_hour',
    'perWave': 'per_wave',
    'insideOfflineCap': 'inside_offline_cap',
  },
);

Map<String, dynamic> _$OfflineXpToJson(_OfflineXp instance) =>
    <String, dynamic>{
      'waves_worth_per_hour': instance.wavesWorthPerHour,
      'per_wave': instance.perWave,
      'inside_offline_cap': instance.insideOfflineCap,
    };

_Milestone _$MilestoneFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_Milestone', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['at', 'rewards']);
      final val = _Milestone(
        at: $checkedConvert('at', (v) => (v as num).toInt()),
        rewards: $checkedConvert(
          'rewards',
          (v) => (v as List<dynamic>)
              .map((e) => Grant.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MilestoneToJson(_Milestone instance) =>
    <String, dynamic>{
      'at': instance.at,
      'rewards': instance.rewards.map((e) => e.toJson()).toList(),
    };

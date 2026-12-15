// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meta.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GachaFile _$GachaFileFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_GachaFile',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        r'$schema',
        'data_version',
        'source',
        'version',
        'price',
        'tier_rates',
        'shiny_rate',
        'essence',
        'pity',
        'primordial_pool_rule',
        'pools',
        'banners',
        'altar',
        'auto_summon',
        'auto_release',
        'consolidated_god_rate_shown',
        'ascension_copies',
        'cutscenes',
        'summon_skip',
      ],
    );
    final val = _GachaFile(
      schema: $checkedConvert(r'$schema', (v) => v as String),
      dataVersion: $checkedConvert('data_version', (v) => v as String),
      source: $checkedConvert('source', (v) => v as String),
      version: $checkedConvert('version', (v) => (v as num).toInt()),
      price: $checkedConvert(
        'price',
        (v) => SummonPrice.fromJson(v as Map<String, dynamic>),
      ),
      tierRates: $checkedConvert(
        'tier_rates',
        (v) => (v as Map<String, dynamic>).map(
          (k, e) => MapEntry(int.parse(k), (e as num).toDouble()),
        ),
      ),
      shinyRate: $checkedConvert('shiny_rate', (v) => (v as num).toDouble()),
      essence: $checkedConvert(
        'essence',
        (v) => (v as Map<String, dynamic>).map(
          (k, e) => MapEntry(int.parse(k), (e as num).toInt()),
        ),
      ),
      pity: $checkedConvert(
        'pity',
        (v) => Pity.fromJson(v as Map<String, dynamic>),
      ),
      primordialPoolRule: $checkedConvert(
        'primordial_pool_rule',
        (v) => v as String,
      ),
      pools: $checkedConvert(
        'pools',
        (v) => SummonPools.fromJson(v as Map<String, dynamic>),
      ),
      banners: $checkedConvert(
        'banners',
        (v) => Banners.fromJson(v as Map<String, dynamic>),
      ),
      altar: $checkedConvert(
        'altar',
        (v) => Altar.fromJson(v as Map<String, dynamic>),
      ),
      autoSummon: $checkedConvert(
        'auto_summon',
        (v) => AutoSummon.fromJson(v as Map<String, dynamic>),
      ),
      autoRelease: $checkedConvert(
        'auto_release',
        (v) => AutoRelease.fromJson(v as Map<String, dynamic>),
      ),
      consolidatedGodRateShown: $checkedConvert(
        'consolidated_god_rate_shown',
        (v) => (v as num).toDouble(),
      ),
      ascensionCopies: $checkedConvert(
        'ascension_copies',
        (v) => (v as Map<String, dynamic>).map(
          (k, e) => MapEntry(int.parse(k), (e as num).toInt()),
        ),
      ),
      cutscenes: $checkedConvert(
        'cutscenes',
        (v) => CutsceneRules.fromJson(v as Map<String, dynamic>),
      ),
      summonSkip: $checkedConvert(
        'summon_skip',
        (v) => SourceTag.fromJson(v as Map<String, dynamic>),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'schema': r'$schema',
    'dataVersion': 'data_version',
    'tierRates': 'tier_rates',
    'shinyRate': 'shiny_rate',
    'primordialPoolRule': 'primordial_pool_rule',
    'autoSummon': 'auto_summon',
    'autoRelease': 'auto_release',
    'consolidatedGodRateShown': 'consolidated_god_rate_shown',
    'ascensionCopies': 'ascension_copies',
    'summonSkip': 'summon_skip',
  },
);

Map<String, dynamic> _$GachaFileToJson(_GachaFile instance) =>
    <String, dynamic>{
      r'$schema': instance.schema,
      'data_version': instance.dataVersion,
      'source': instance.source,
      'version': instance.version,
      'price': instance.price.toJson(),
      'tier_rates': instance.tierRates.map((k, e) => MapEntry(k.toString(), e)),
      'shiny_rate': instance.shinyRate,
      'essence': instance.essence.map((k, e) => MapEntry(k.toString(), e)),
      'pity': instance.pity.toJson(),
      'primordial_pool_rule': instance.primordialPoolRule,
      'pools': instance.pools.toJson(),
      'banners': instance.banners.toJson(),
      'altar': instance.altar.toJson(),
      'auto_summon': instance.autoSummon.toJson(),
      'auto_release': instance.autoRelease.toJson(),
      'consolidated_god_rate_shown': instance.consolidatedGodRateShown,
      'ascension_copies': instance.ascensionCopies.map(
        (k, e) => MapEntry(k.toString(), e),
      ),
      'cutscenes': instance.cutscenes.toJson(),
      'summon_skip': instance.summonSkip.toJson(),
    };

_SummonPrice _$SummonPriceFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_SummonPrice', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['offerings_per_summon', 'buttons']);
      final val = _SummonPrice(
        offeringsPerSummon: $checkedConvert(
          'offerings_per_summon',
          (v) => (v as num).toInt(),
        ),
        buttons: $checkedConvert(
          'buttons',
          (v) => (v as List<dynamic>).map((e) => (e as num).toInt()).toList(),
        ),
      );
      return val;
    }, fieldKeyMap: const {'offeringsPerSummon': 'offerings_per_summon'});

Map<String, dynamic> _$SummonPriceToJson(_SummonPrice instance) =>
    <String, dynamic>{
      'offerings_per_summon': instance.offeringsPerSummon,
      'buttons': instance.buttons,
    };

_Pity _$PityFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_Pity',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const ['tier', 'at', 'reset_on_tiers', 'shared_banners'],
    );
    final val = _Pity(
      tier: $checkedConvert('tier', (v) => (v as num).toInt()),
      at: $checkedConvert('at', (v) => (v as num).toInt()),
      resetOnTiers: $checkedConvert(
        'reset_on_tiers',
        (v) => (v as List<dynamic>).map((e) => (e as num).toInt()).toList(),
      ),
      sharedBanners: $checkedConvert('shared_banners', (v) => v as bool),
    );
    return val;
  },
  fieldKeyMap: const {
    'resetOnTiers': 'reset_on_tiers',
    'sharedBanners': 'shared_banners',
  },
);

Map<String, dynamic> _$PityToJson(_Pity instance) => <String, dynamic>{
  'tier': instance.tier,
  'at': instance.at,
  'reset_on_tiers': instance.resetOnTiers,
  'shared_banners': instance.sharedBanners,
};

_SummonPools _$SummonPoolsFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_SummonPools',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const ['launch_gods', 'hook_slice', 'tutorial_demigods'],
    );
    final val = _SummonPools(
      launchGods: $checkedConvert(
        'launch_gods',
        (v) => (v as List<dynamic>).map((e) => e as String).toList(),
      ),
      hookSlice: $checkedConvert(
        'hook_slice',
        (v) => HookSlice.fromJson(v as Map<String, dynamic>),
      ),
      tutorialDemigods: $checkedConvert(
        'tutorial_demigods',
        (v) => (v as List<dynamic>).map((e) => e as String).toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'launchGods': 'launch_gods',
    'hookSlice': 'hook_slice',
    'tutorialDemigods': 'tutorial_demigods',
  },
);

Map<String, dynamic> _$SummonPoolsToJson(_SummonPools instance) =>
    <String, dynamic>{
      'launch_gods': instance.launchGods,
      'hook_slice': instance.hookSlice.toJson(),
      'tutorial_demigods': instance.tutorialDemigods,
    };

_HookSlice _$HookSliceFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_HookSlice', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['pantheons', 'note']);
      final val = _HookSlice(
        pantheons: $checkedConvert(
          'pantheons',
          (v) => (v as List<dynamic>).map((e) => e as String).toList(),
        ),
        note: $checkedConvert('note', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$HookSliceToJson(_HookSlice instance) =>
    <String, dynamic>{'pantheons': instance.pantheons, 'note': instance.note};

_Banners _$BannersFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_Banners', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['standard', 'featured']);
      final val = _Banners(
        standard: $checkedConvert(
          'standard',
          (v) => BannerDef.fromJson(v as Map<String, dynamic>),
        ),
        featured: $checkedConvert(
          'featured',
          (v) => BannerDef.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$BannersToJson(_Banners instance) => <String, dynamic>{
  'standard': instance.standard.toJson(),
  'featured': instance.featured.toJson(),
};

_BannerDef _$BannerDefFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_BannerDef',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'name_key',
        'unlock',
        'rotation_days',
        'featured_share_of_god',
        'featured_guarantee',
        'rotation',
      ],
    );
    final val = _BannerDef(
      nameKey: $checkedConvert('name_key', (v) => v as String),
      unlock: $checkedConvert('unlock', (v) => UnlockRule.fromJson(v)),
      rotationDays: $checkedConvert(
        'rotation_days',
        (v) => (v as num?)?.toInt(),
      ),
      featuredShareOfGod: $checkedConvert(
        'featured_share_of_god',
        (v) => (v as num?)?.toDouble(),
      ),
      featuredGuarantee: $checkedConvert(
        'featured_guarantee',
        (v) => v as bool?,
      ),
      rotation: $checkedConvert(
        'rotation',
        (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'nameKey': 'name_key',
    'rotationDays': 'rotation_days',
    'featuredShareOfGod': 'featured_share_of_god',
    'featuredGuarantee': 'featured_guarantee',
  },
);

Map<String, dynamic> _$BannerDefToJson(_BannerDef instance) =>
    <String, dynamic>{
      'name_key': instance.nameKey,
      'unlock': instance.unlock.toJson(),
      'rotation_days': ?instance.rotationDays,
      'featured_share_of_god': ?instance.featuredShareOfGod,
      'featured_guarantee': ?instance.featuredGuarantee,
      'rotation': ?instance.rotation,
    };

_Altar _$AltarFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_Altar', json, ($checkedConvert) {
      $checkKeys(
        json,
        allowedKeys: const [
          'god',
          'primordial',
          'unlock',
          'never_shiny',
          'requirement',
        ],
      );
      final val = _Altar(
        god: $checkedConvert('god', (v) => (v as num).toInt()),
        primordial: $checkedConvert('primordial', (v) => (v as num).toInt()),
        unlock: $checkedConvert('unlock', (v) => UnlockRule.fromJson(v)),
        neverShiny: $checkedConvert('never_shiny', (v) => v as bool),
        requirement: $checkedConvert('requirement', (v) => v as String),
      );
      return val;
    }, fieldKeyMap: const {'neverShiny': 'never_shiny'});

Map<String, dynamic> _$AltarToJson(_Altar instance) => <String, dynamic>{
  'god': instance.god,
  'primordial': instance.primordial,
  'unlock': instance.unlock.toJson(),
  'never_shiny': instance.neverShiny,
  'requirement': instance.requirement,
};

_AutoSummon _$AutoSummonFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_AutoSummon', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['stops']);
      final val = _AutoSummon(
        stops: $checkedConvert(
          'stops',
          (v) => (v as List<dynamic>).map((e) => e as String).toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AutoSummonToJson(_AutoSummon instance) =>
    <String, dynamic>{'stops': instance.stops};

_AutoRelease _$AutoReleaseFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_AutoRelease',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const ['tiers', 'default_on', 'shiny_option', 'never'],
    );
    final val = _AutoRelease(
      tiers: $checkedConvert(
        'tiers',
        (v) => (v as List<dynamic>).map((e) => (e as num).toInt()).toList(),
      ),
      defaultOn: $checkedConvert('default_on', (v) => v as bool),
      shinyOption: $checkedConvert('shiny_option', (v) => v as bool),
      never: $checkedConvert(
        'never',
        (v) => (v as List<dynamic>).map((e) => e as String).toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {'defaultOn': 'default_on', 'shinyOption': 'shiny_option'},
);

Map<String, dynamic> _$AutoReleaseToJson(_AutoRelease instance) =>
    <String, dynamic>{
      'tiers': instance.tiers,
      'default_on': instance.defaultOn,
      'shiny_option': instance.shinyOption,
      'never': instance.never,
    };

_CutsceneRules _$CutsceneRulesFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_CutsceneRules', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['tiers', 'skip_after_s', 'setting']);
      final val = _CutsceneRules(
        tiers: $checkedConvert(
          'tiers',
          (v) => (v as List<dynamic>).map((e) => (e as num).toInt()).toList(),
        ),
        skipAfterS: $checkedConvert(
          'skip_after_s',
          (v) => (v as num).toDouble(),
        ),
        setting: $checkedConvert(
          'setting',
          (v) => (v as List<dynamic>).map((e) => e as String).toList(),
        ),
      );
      return val;
    }, fieldKeyMap: const {'skipAfterS': 'skip_after_s'});

Map<String, dynamic> _$CutsceneRulesToJson(_CutsceneRules instance) =>
    <String, dynamic>{
      'tiers': instance.tiers,
      'skip_after_s': instance.skipAfterS,
      'setting': instance.setting,
    };

_SourceTag _$SourceTagFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_SourceTag', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['source']);
      final val = _SourceTag(
        source: $checkedConvert('source', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$SourceTagToJson(_SourceTag instance) =>
    <String, dynamic>{'source': instance.source};

_GearFile _$GearFileFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_GearFile',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        r'$schema',
        'data_version',
        'source',
        'slots',
        'main_value',
        'enhance',
        'ascension',
        'substat_count',
        'substat_max',
        'substats',
        'reforge',
        'salvage_ore',
        'inventory_slots',
        'legendary_skill_chance',
        'legendary_skills',
        'sets',
        'parked_sets',
      ],
    );
    final val = _GearFile(
      schema: $checkedConvert(r'$schema', (v) => v as String),
      dataVersion: $checkedConvert('data_version', (v) => v as String),
      source: $checkedConvert('source', (v) => v as String),
      slots: $checkedConvert(
        'slots',
        (v) => (v as Map<String, dynamic>).map(
          (k, e) => MapEntry(
            k,
            (e as List<dynamic>).map((e) => e as String).toList(),
          ),
        ),
      ),
      mainValue: $checkedConvert(
        'main_value',
        (v) => (v as Map<String, dynamic>).map(
          (k, e) => MapEntry(k, Map<String, num>.from(e as Map)),
        ),
      ),
      enhance: $checkedConvert(
        'enhance',
        (v) => GearEnhance.fromJson(v as Map<String, dynamic>),
      ),
      ascension: $checkedConvert(
        'ascension',
        (v) => GearAscension.fromJson(v as Map<String, dynamic>),
      ),
      substatCount: $checkedConvert(
        'substat_count',
        (v) => Map<String, int>.from(v as Map),
      ),
      substatMax: $checkedConvert('substat_max', (v) => (v as num).toInt()),
      substats: $checkedConvert(
        'substats',
        (v) => (v as Map<String, dynamic>).map(
          (k, e) => MapEntry(
            k,
            (e as Map<String, dynamic>).map(
              (k, e) => MapEntry(
                k,
                (e as List<dynamic>).map((e) => e as num).toList(),
              ),
            ),
          ),
        ),
      ),
      reforge: $checkedConvert(
        'reforge',
        (v) => Reforge.fromJson(v as Map<String, dynamic>),
      ),
      salvageOre: $checkedConvert(
        'salvage_ore',
        (v) => Map<String, num>.from(v as Map),
      ),
      inventorySlots: $checkedConvert(
        'inventory_slots',
        (v) => (v as num).toInt(),
      ),
      legendarySkillChance: $checkedConvert(
        'legendary_skill_chance',
        (v) => (v as num).toDouble(),
      ),
      legendarySkills: $checkedConvert(
        'legendary_skills',
        (v) => (v as Map<String, dynamic>).map(
          (k, e) => MapEntry(
            k,
            (e as List<dynamic>)
                .map((e) => GearSkill.fromJson(e as Map<String, dynamic>))
                .toList(),
          ),
        ),
      ),
      sets: $checkedConvert(
        'sets',
        (v) => (v as Map<String, dynamic>).map(
          (k, e) => MapEntry(k, GearSet.fromJson(e as Map<String, dynamic>)),
        ),
      ),
      parkedSets: $checkedConvert(
        'parked_sets',
        (v) => (v as List<dynamic>).map((e) => e as String).toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'schema': r'$schema',
    'dataVersion': 'data_version',
    'mainValue': 'main_value',
    'substatCount': 'substat_count',
    'substatMax': 'substat_max',
    'salvageOre': 'salvage_ore',
    'inventorySlots': 'inventory_slots',
    'legendarySkillChance': 'legendary_skill_chance',
    'legendarySkills': 'legendary_skills',
    'parkedSets': 'parked_sets',
  },
);

Map<String, dynamic> _$GearFileToJson(_GearFile instance) => <String, dynamic>{
  r'$schema': instance.schema,
  'data_version': instance.dataVersion,
  'source': instance.source,
  'slots': instance.slots,
  'main_value': instance.mainValue,
  'enhance': instance.enhance.toJson(),
  'ascension': instance.ascension.toJson(),
  'substat_count': instance.substatCount,
  'substat_max': instance.substatMax,
  'substats': instance.substats,
  'reforge': instance.reforge.toJson(),
  'salvage_ore': instance.salvageOre,
  'inventory_slots': instance.inventorySlots,
  'legendary_skill_chance': instance.legendarySkillChance,
  'legendary_skills': instance.legendarySkills.map(
    (k, e) => MapEntry(k, e.map((e) => e.toJson()).toList()),
  ),
  'sets': instance.sets.map((k, e) => MapEntry(k, e.toJson())),
  'parked_sets': instance.parkedSets,
};

_GearEnhance _$GearEnhanceFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_GearEnhance',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'max',
        'per_level_of_base',
        'ore',
        'ore_rarity_mult',
        'gold_per_ore',
        'sigils_from',
        'sigils',
      ],
    );
    final val = _GearEnhance(
      max: $checkedConvert('max', (v) => (v as num).toInt()),
      perLevelOfBase: $checkedConvert(
        'per_level_of_base',
        (v) => (v as num).toDouble(),
      ),
      ore: $checkedConvert(
        'ore',
        (v) => (v as List<dynamic>).map((e) => (e as num).toInt()).toList(),
      ),
      oreRarityMult: $checkedConvert(
        'ore_rarity_mult',
        (v) => (v as Map<String, dynamic>).map(
          (k, e) => MapEntry(k, (e as num).toDouble()),
        ),
      ),
      goldPerOre: $checkedConvert('gold_per_ore', (v) => (v as num).toInt()),
      sigilsFrom: $checkedConvert('sigils_from', (v) => (v as num).toInt()),
      sigils: $checkedConvert(
        'sigils',
        (v) => (v as List<dynamic>).map((e) => (e as num).toInt()).toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'perLevelOfBase': 'per_level_of_base',
    'oreRarityMult': 'ore_rarity_mult',
    'goldPerOre': 'gold_per_ore',
    'sigilsFrom': 'sigils_from',
  },
);

Map<String, dynamic> _$GearEnhanceToJson(_GearEnhance instance) =>
    <String, dynamic>{
      'max': instance.max,
      'per_level_of_base': instance.perLevelOfBase,
      'ore': instance.ore,
      'ore_rarity_mult': instance.oreRarityMult,
      'gold_per_ore': instance.goldPerOre,
      'sigils_from': instance.sigilsFrom,
      'sigils': instance.sigils,
    };

_GearAscension _$GearAscensionFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_GearAscension',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          allowedKeys: const [
            'max',
            'main_mult',
            'extra_substat_at',
            'set_bonus_per_5star_piece',
            'ore_refund',
            'copy_rule',
          ],
        );
        final val = _GearAscension(
          max: $checkedConvert('max', (v) => (v as num).toInt()),
          mainMult: $checkedConvert(
            'main_mult',
            (v) => (v as Map<String, dynamic>).map(
              (k, e) => MapEntry(int.parse(k), (e as num).toDouble()),
            ),
          ),
          extraSubstatAt: $checkedConvert(
            'extra_substat_at',
            (v) => (v as num).toInt(),
          ),
          setBonusPer5starPiece: $checkedConvert(
            'set_bonus_per_5star_piece',
            (v) => (v as num).toDouble(),
          ),
          oreRefund: $checkedConvert(
            'ore_refund',
            (v) => (v as num).toDouble(),
          ),
          copyRule: $checkedConvert('copy_rule', (v) => v as String),
        );
        return val;
      },
      fieldKeyMap: const {
        'mainMult': 'main_mult',
        'extraSubstatAt': 'extra_substat_at',
        'setBonusPer5starPiece': 'set_bonus_per_5star_piece',
        'oreRefund': 'ore_refund',
        'copyRule': 'copy_rule',
      },
    );

Map<String, dynamic> _$GearAscensionToJson(_GearAscension instance) =>
    <String, dynamic>{
      'max': instance.max,
      'main_mult': instance.mainMult.map((k, e) => MapEntry(k.toString(), e)),
      'extra_substat_at': instance.extraSubstatAt,
      'set_bonus_per_5star_piece': instance.setBonusPer5starPiece,
      'ore_refund': instance.oreRefund,
      'copy_rule': instance.copyRule,
    };

_Reforge _$ReforgeFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_Reforge', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['ore', 'lock_extra']);
      final val = _Reforge(
        ore: $checkedConvert('ore', (v) => (v as num).toInt()),
        lockExtra: $checkedConvert('lock_extra', (v) => (v as num).toDouble()),
      );
      return val;
    }, fieldKeyMap: const {'lockExtra': 'lock_extra'});

Map<String, dynamic> _$ReforgeToJson(_Reforge instance) => <String, dynamic>{
  'ore': instance.ore,
  'lock_extra': instance.lockExtra,
};

_GearSkill _$GearSkillFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_GearSkill', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['id', 'effects']);
      final val = _GearSkill(
        id: $checkedConvert('id', (v) => v as String),
        effects: $checkedConvert(
          'effects',
          (v) => (v as List<dynamic>)
              .map((e) => Effect.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$GearSkillToJson(_GearSkill instance) =>
    <String, dynamic>{
      'id': instance.id,
      'effects': instance.effects.map((e) => e.toJson()).toList(),
    };

_GearSet _$GearSetFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_GearSet',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'raid',
        'myth',
        'two_piece',
        'three_piece',
        'piece_names',
      ],
    );
    final val = _GearSet(
      raid: $checkedConvert('raid', (v) => v as String),
      myth: $checkedConvert('myth', (v) => v as String),
      twoPiece: $checkedConvert(
        'two_piece',
        (v) => (v as List<dynamic>)
            .map((e) => Effect.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      threePiece: $checkedConvert(
        'three_piece',
        (v) => (v as List<dynamic>)
            .map((e) => Effect.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      pieceNames: $checkedConvert('piece_names', (v) => v as String),
    );
    return val;
  },
  fieldKeyMap: const {
    'twoPiece': 'two_piece',
    'threePiece': 'three_piece',
    'pieceNames': 'piece_names',
  },
);

Map<String, dynamic> _$GearSetToJson(_GearSet instance) => <String, dynamic>{
  'raid': instance.raid,
  'myth': instance.myth,
  'two_piece': instance.twoPiece.map((e) => e.toJson()).toList(),
  'three_piece': instance.threePiece.map((e) => e.toJson()).toList(),
  'piece_names': instance.pieceNames,
};

_ItemsFile _$ItemsFileFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('_ItemsFile', json, ($checkedConvert) {
  $checkKeys(
    json,
    allowedKeys: const [r'$schema', 'data_version', 'source', 'items', 'myths'],
  );
  final val = _ItemsFile(
    schema: $checkedConvert(r'$schema', (v) => v as String),
    dataVersion: $checkedConvert('data_version', (v) => v as String),
    source: $checkedConvert('source', (v) => v as String),
    items: $checkedConvert(
      'items',
      (v) => (v as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, ItemDef.fromJson(e as Map<String, dynamic>)),
      ),
    ),
    myths: $checkedConvert(
      'myths',
      (v) => (v as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, MythInfo.fromJson(e as Map<String, dynamic>)),
      ),
    ),
  );
  return val;
}, fieldKeyMap: const {'schema': r'$schema', 'dataVersion': 'data_version'});

Map<String, dynamic> _$ItemsFileToJson(_ItemsFile instance) =>
    <String, dynamic>{
      r'$schema': instance.schema,
      'data_version': instance.dataVersion,
      'source': instance.source,
      'items': instance.items.map((k, e) => MapEntry(k, e.toJson())),
      'myths': instance.myths.map((k, e) => MapEntry(k, e.toJson())),
    };

_ItemDef _$ItemDefFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_ItemDef',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'kind',
        'wall',
        'tradable',
        'cap_daily',
        'per_myth',
        'per_line',
        'per_event',
        'per_egg',
        'hold_cap',
      ],
    );
    final val = _ItemDef(
      kind: $checkedConvert('kind', (v) => v as String),
      wall: $checkedConvert('wall', (v) => $enumDecode(_$WallEnumMap, v)),
      tradable: $checkedConvert('tradable', (v) => v as bool),
      capDaily: $checkedConvert('cap_daily', (v) => v as String?),
      perMyth: $checkedConvert('per_myth', (v) => v as bool?),
      perLine: $checkedConvert('per_line', (v) => v as bool?),
      perEvent: $checkedConvert('per_event', (v) => v as bool?),
      perEgg: $checkedConvert('per_egg', (v) => v as bool?),
      holdCap: $checkedConvert('hold_cap', (v) => (v as num?)?.toInt()),
    );
    return val;
  },
  fieldKeyMap: const {
    'capDaily': 'cap_daily',
    'perMyth': 'per_myth',
    'perLine': 'per_line',
    'perEvent': 'per_event',
    'perEgg': 'per_egg',
    'holdCap': 'hold_cap',
  },
);

Map<String, dynamic> _$ItemDefToJson(_ItemDef instance) => <String, dynamic>{
  'kind': instance.kind,
  'wall': _$WallEnumMap[instance.wall]!,
  'tradable': instance.tradable,
  'cap_daily': ?instance.capDaily,
  'per_myth': ?instance.perMyth,
  'per_line': ?instance.perLine,
  'per_event': ?instance.perEvent,
  'per_egg': ?instance.perEgg,
  'hold_cap': ?instance.holdCap,
};

const _$WallEnumMap = {
  Wall.earned: 'earned',
  Wall.premium: 'premium',
  Wall.earnedOrBought: 'earned_or_bought',
};

_MythInfo _$MythInfoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_MythInfo', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['relic_key', 'relic_name']);
      final val = _MythInfo(
        relicKey: $checkedConvert('relic_key', (v) => v as String),
        relicName: $checkedConvert('relic_name', (v) => v as String),
      );
      return val;
    }, fieldKeyMap: const {'relicKey': 'relic_key', 'relicName': 'relic_name'});

Map<String, dynamic> _$MythInfoToJson(_MythInfo instance) => <String, dynamic>{
  'relic_key': instance.relicKey,
  'relic_name': instance.relicName,
};

_RewardsFile _$RewardsFileFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_RewardsFile',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        r'$schema',
        'data_version',
        'source',
        'login',
        'quests',
        'achievements',
        'collection',
        'invites',
        'pass',
      ],
    );
    final val = _RewardsFile(
      schema: $checkedConvert(r'$schema', (v) => v as String),
      dataVersion: $checkedConvert('data_version', (v) => v as String),
      source: $checkedConvert('source', (v) => v as String),
      login: $checkedConvert(
        'login',
        (v) => LoginRewards.fromJson(v as Map<String, dynamic>),
      ),
      quests: $checkedConvert(
        'quests',
        (v) => Quests.fromJson(v as Map<String, dynamic>),
      ),
      achievements: $checkedConvert(
        'achievements',
        (v) => (v as List<dynamic>)
            .map((e) => Achievement.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      collection: $checkedConvert(
        'collection',
        (v) => CollectionRewards.fromJson(v as Map<String, dynamic>),
      ),
      invites: $checkedConvert(
        'invites',
        (v) => InviteRewards.fromJson(v as Map<String, dynamic>),
      ),
      pass: $checkedConvert(
        'pass',
        (v) => PassDef.fromJson(v as Map<String, dynamic>),
      ),
    );
    return val;
  },
  fieldKeyMap: const {'schema': r'$schema', 'dataVersion': 'data_version'},
);

Map<String, dynamic> _$RewardsFileToJson(_RewardsFile instance) =>
    <String, dynamic>{
      r'$schema': instance.schema,
      'data_version': instance.dataVersion,
      'source': instance.source,
      'login': instance.login.toJson(),
      'quests': instance.quests.toJson(),
      'achievements': instance.achievements.map((e) => e.toJson()).toList(),
      'collection': instance.collection.toJson(),
      'invites': instance.invites.toJson(),
      'pass': instance.pass.toJson(),
    };

_LoginRewards _$LoginRewardsFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_LoginRewards',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          allowedKeys: const [
            'loop_days',
            'miss_pauses',
            'days',
            'fate_thread_daily',
          ],
        );
        final val = _LoginRewards(
          loopDays: $checkedConvert('loop_days', (v) => (v as num).toInt()),
          missPauses: $checkedConvert('miss_pauses', (v) => v as bool),
          days: $checkedConvert(
            'days',
            (v) => (v as List<dynamic>)
                .map((e) => LoginDay.fromJson(e as Map<String, dynamic>))
                .toList(),
          ),
          fateThreadDaily: $checkedConvert(
            'fate_thread_daily',
            (v) => FateThreadDaily.fromJson(v as Map<String, dynamic>),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'loopDays': 'loop_days',
        'missPauses': 'miss_pauses',
        'fateThreadDaily': 'fate_thread_daily',
      },
    );

Map<String, dynamic> _$LoginRewardsToJson(_LoginRewards instance) =>
    <String, dynamic>{
      'loop_days': instance.loopDays,
      'miss_pauses': instance.missPauses,
      'days': instance.days.map((e) => e.toJson()).toList(),
      'fate_thread_daily': instance.fateThreadDaily.toJson(),
    };

_LoginDay _$LoginDayFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_LoginDay', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['day', 'rewards']);
      final val = _LoginDay(
        day: $checkedConvert('day', (v) => (v as num).toInt()),
        rewards: $checkedConvert(
          'rewards',
          (v) => (v as List<dynamic>)
              .map((e) => Grant.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$LoginDayToJson(_LoginDay instance) => <String, dynamic>{
  'day': instance.day,
  'rewards': instance.rewards.map((e) => e.toJson()).toList(),
};

_FateThreadDaily _$FateThreadDailyFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_FateThreadDaily', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['n', 'unlock']);
      final val = _FateThreadDaily(
        n: $checkedConvert('n', (v) => (v as num).toInt()),
        unlock: $checkedConvert('unlock', (v) => UnlockRule.fromJson(v)),
      );
      return val;
    });

Map<String, dynamic> _$FateThreadDailyToJson(_FateThreadDaily instance) =>
    <String, dynamic>{'n': instance.n, 'unlock': instance.unlock.toJson()};

_Quests _$QuestsFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_Quests', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['daily', 'weekly', 'rule']);
      final val = _Quests(
        daily: $checkedConvert(
          'daily',
          (v) => QuestPool.fromJson(v as Map<String, dynamic>),
        ),
        weekly: $checkedConvert(
          'weekly',
          (v) => QuestPool.fromJson(v as Map<String, dynamic>),
        ),
        rule: $checkedConvert('rule', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$QuestsToJson(_Quests instance) => <String, dynamic>{
  'daily': instance.daily.toJson(),
  'weekly': instance.weekly.toJson(),
  'rule': instance.rule,
};

_QuestPool _$QuestPoolFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_QuestPool', json, ($checkedConvert) {
      $checkKeys(
        json,
        allowedKeys: const ['pick', 'pass_xp_each', 'bonus', 'pool'],
      );
      final val = _QuestPool(
        pick: $checkedConvert('pick', (v) => (v as num).toInt()),
        passXpEach: $checkedConvert('pass_xp_each', (v) => (v as num).toInt()),
        bonus: $checkedConvert(
          'bonus',
          (v) => (v as List<dynamic>)
              .map((e) => Grant.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        pool: $checkedConvert(
          'pool',
          (v) => (v as List<dynamic>)
              .map((e) => QuestDef.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    }, fieldKeyMap: const {'passXpEach': 'pass_xp_each'});

Map<String, dynamic> _$QuestPoolToJson(_QuestPool instance) =>
    <String, dynamic>{
      'pick': instance.pick,
      'pass_xp_each': instance.passXpEach,
      'bonus': instance.bonus.map((e) => e.toJson()).toList(),
      'pool': instance.pool.map((e) => e.toJson()).toList(),
    };

_QuestDef _$QuestDefFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_QuestDef',
  json,
  ($checkedConvert) {
    $checkKeys(json, allowedKeys: const ['id', 'key', 'n', 'event', 'unlock']);
    final val = _QuestDef(
      id: $checkedConvert('id', (v) => v as String),
      key: $checkedConvert('key', (v) => v as String),
      n: $checkedConvert('n', (v) => (v as num).toInt()),
      event: $checkedConvert('event', (v) => v as String),
      unlock: $checkedConvert(
        'unlock',
        (v) => v == null ? null : UnlockRule.fromJson(v),
      ),
    );
    return val;
  },
);

Map<String, dynamic> _$QuestDefToJson(_QuestDef instance) => <String, dynamic>{
  'id': instance.id,
  'key': instance.key,
  'n': instance.n,
  'event': instance.event,
  'unlock': ?instance.unlock?.toJson(),
};

_Achievement _$AchievementFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_Achievement', json, ($checkedConvert) {
      $checkKeys(
        json,
        allowedKeys: const ['id', 'name_key', 'event', 'tiers', 'title'],
      );
      final val = _Achievement(
        id: $checkedConvert('id', (v) => v as String),
        nameKey: $checkedConvert('name_key', (v) => v as String),
        event: $checkedConvert('event', (v) => v as String),
        tiers: $checkedConvert(
          'tiers',
          (v) => (v as List<dynamic>)
              .map((e) => AchievementTier.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        title: $checkedConvert('title', (v) => v as String?),
      );
      return val;
    }, fieldKeyMap: const {'nameKey': 'name_key'});

Map<String, dynamic> _$AchievementToJson(_Achievement instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name_key': instance.nameKey,
      'event': instance.event,
      'tiers': instance.tiers.map((e) => e.toJson()).toList(),
      'title': ?instance.title,
    };

_AchievementTier _$AchievementTierFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_AchievementTier', json, ($checkedConvert) {
      $checkKeys(
        json,
        allowedKeys: const ['tier', 'rarity', 'n', 'ichor', 'fate'],
      );
      final val = _AchievementTier(
        tier: $checkedConvert('tier', (v) => v as String?),
        rarity: $checkedConvert('rarity', (v) => v as String?),
        n: $checkedConvert('n', (v) => (v as num).toInt()),
        ichor: $checkedConvert('ichor', (v) => (v as num).toInt()),
        fate: $checkedConvert('fate', (v) => (v as num).toInt()),
      );
      return val;
    });

Map<String, dynamic> _$AchievementTierToJson(_AchievementTier instance) =>
    <String, dynamic>{
      'tier': ?instance.tier,
      'rarity': ?instance.rarity,
      'n': instance.n,
      'ichor': instance.ichor,
      'fate': instance.fate,
    };

_CollectionRewards _$CollectionRewardsFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  '_CollectionRewards',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const ['counts', 'milestones', 'myth_complete', 'all_units'],
    );
    final val = _CollectionRewards(
      counts: $checkedConvert('counts', (v) => v as String),
      milestones: $checkedConvert(
        'milestones',
        (v) => (v as List<dynamic>)
            .map((e) => Milestone.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      mythComplete: $checkedConvert(
        'myth_complete',
        (v) => (v as List<dynamic>)
            .map((e) => Grant.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      allUnits: $checkedConvert(
        'all_units',
        (v) => (v as List<dynamic>)
            .map((e) => Grant.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {'mythComplete': 'myth_complete', 'allUnits': 'all_units'},
);

Map<String, dynamic> _$CollectionRewardsToJson(_CollectionRewards instance) =>
    <String, dynamic>{
      'counts': instance.counts,
      'milestones': instance.milestones.map((e) => e.toJson()).toList(),
      'myth_complete': instance.mythComplete.map((e) => e.toJson()).toList(),
      'all_units': instance.allUnits.map((e) => e.toJson()).toList(),
    };

_InviteRewards _$InviteRewardsFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_InviteRewards',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          allowedKeys: const [
            'both_on_chapter_cleared',
            'reward',
            'code_window_days',
            'max_rewarded',
            'inviter_milestones',
            'anti_fraud',
          ],
        );
        final val = _InviteRewards(
          bothOnChapterCleared: $checkedConvert(
            'both_on_chapter_cleared',
            (v) => (v as num).toInt(),
          ),
          reward: $checkedConvert(
            'reward',
            (v) => (v as List<dynamic>)
                .map((e) => Grant.fromJson(e as Map<String, dynamic>))
                .toList(),
          ),
          codeWindowDays: $checkedConvert(
            'code_window_days',
            (v) => (v as num).toInt(),
          ),
          maxRewarded: $checkedConvert(
            'max_rewarded',
            (v) => (v as num).toInt(),
          ),
          inviterMilestones: $checkedConvert(
            'inviter_milestones',
            (v) => (v as List<dynamic>)
                .map((e) => Milestone.fromJson(e as Map<String, dynamic>))
                .toList(),
          ),
          antiFraud: $checkedConvert(
            'anti_fraud',
            (v) => (v as List<dynamic>).map((e) => e as String).toList(),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'bothOnChapterCleared': 'both_on_chapter_cleared',
        'codeWindowDays': 'code_window_days',
        'maxRewarded': 'max_rewarded',
        'inviterMilestones': 'inviter_milestones',
        'antiFraud': 'anti_fraud',
      },
    );

Map<String, dynamic> _$InviteRewardsToJson(_InviteRewards instance) =>
    <String, dynamic>{
      'both_on_chapter_cleared': instance.bothOnChapterCleared,
      'reward': instance.reward.map((e) => e.toJson()).toList(),
      'code_window_days': instance.codeWindowDays,
      'max_rewarded': instance.maxRewarded,
      'inviter_milestones': instance.inviterMilestones
          .map((e) => e.toJson())
          .toList(),
      'anti_fraud': instance.antiFraud,
    };

_PassDef _$PassDefFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_PassDef', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['tiers', 'seasons']);
      final val = _PassDef(
        tiers: $checkedConvert(
          'tiers',
          (v) => (v as List<dynamic>)
              .map((e) => PassTier.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        seasons: $checkedConvert(
          'seasons',
          (v) => (v as Map<String, dynamic>).map(
            (k, e) => MapEntry(
              int.parse(k),
              PassSeason.fromJson(e as Map<String, dynamic>),
            ),
          ),
        ),
      );
      return val;
    });

Map<String, dynamic> _$PassDefToJson(_PassDef instance) => <String, dynamic>{
  'tiers': instance.tiers.map((e) => e.toJson()).toList(),
  'seasons': instance.seasons.map((k, e) => MapEntry(k.toString(), e.toJson())),
};

_PassTier _$PassTierFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_PassTier', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['tier', 'free', 'paid']);
      final val = _PassTier(
        tier: $checkedConvert('tier', (v) => (v as num).toInt()),
        free: $checkedConvert(
          'free',
          (v) => (v as List<dynamic>)
              .map((e) => Grant.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        paid: $checkedConvert(
          'paid',
          (v) => (v as List<dynamic>)
              .map((e) => Grant.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$PassTierToJson(_PassTier instance) => <String, dynamic>{
  'tier': instance.tier,
  'free': instance.free.map((e) => e.toJson()).toList(),
  'paid': instance.paid.map((e) => e.toJson()).toList(),
};

_PassSeason _$PassSeasonFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_PassSeason', json, ($checkedConvert) {
      $checkKeys(
        json,
        allowedKeys: const [
          'unit',
          'skin',
          'frame',
          'effect',
          'days',
          'start',
          'music',
        ],
      );
      final val = _PassSeason(
        unit: $checkedConvert('unit', (v) => v as String),
        skin: $checkedConvert('skin', (v) => v as String),
        frame: $checkedConvert('frame', (v) => v as String),
        effect: $checkedConvert('effect', (v) => v as String),
        days: $checkedConvert('days', (v) => (v as num).toInt()),
        start: $checkedConvert('start', (v) => v as String),
        music: $checkedConvert('music', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$PassSeasonToJson(_PassSeason instance) =>
    <String, dynamic>{
      'unit': instance.unit,
      'skin': instance.skin,
      'frame': instance.frame,
      'effect': instance.effect,
      'days': instance.days,
      'start': instance.start,
      'music': instance.music,
    };

_ShopFile _$ShopFileFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_ShopFile',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        r'$schema',
        'data_version',
        'source',
        'products',
        'skins',
        'ads',
      ],
    );
    final val = _ShopFile(
      schema: $checkedConvert(r'$schema', (v) => v as String),
      dataVersion: $checkedConvert('data_version', (v) => v as String),
      source: $checkedConvert('source', (v) => v as String),
      products: $checkedConvert(
        'products',
        (v) => (v as List<dynamic>)
            .map((e) => Product.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      skins: $checkedConvert(
        'skins',
        (v) => (v as Map<String, dynamic>).map(
          (k, e) => MapEntry(k, SkinDef.fromJson(e as Map<String, dynamic>)),
        ),
      ),
      ads: $checkedConvert(
        'ads',
        (v) => AdRules.fromJson(v as Map<String, dynamic>),
      ),
    );
    return val;
  },
  fieldKeyMap: const {'schema': r'$schema', 'dataVersion': 'data_version'},
);

Map<String, dynamic> _$ShopFileToJson(_ShopFile instance) => <String, dynamic>{
  r'$schema': instance.schema,
  'data_version': instance.dataVersion,
  'source': instance.source,
  'products': instance.products.map((e) => e.toJson()).toList(),
  'skins': instance.skins.map((k, e) => MapEntry(k, e.toJson())),
  'ads': instance.ads.toJson(),
};

_Product _$ProductFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_Product',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'id',
        'type',
        'usd',
        'grants',
        'window_h',
        'once',
        'region_switch',
        'ichor',
      ],
    );
    final val = _Product(
      id: $checkedConvert('id', (v) => v as String),
      type: $checkedConvert('type', (v) => v as String),
      usd: $checkedConvert('usd', (v) => (v as num).toDouble()),
      grants: $checkedConvert(
        'grants',
        (v) => (v as List<dynamic>)
            .map((e) => Grant.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      windowH: $checkedConvert('window_h', (v) => (v as num?)?.toInt()),
      once: $checkedConvert('once', (v) => v as bool?),
      regionSwitch: $checkedConvert('region_switch', (v) => v as String?),
      ichor: $checkedConvert('ichor', (v) => (v as num?)?.toInt()),
    );
    return val;
  },
  fieldKeyMap: const {'windowH': 'window_h', 'regionSwitch': 'region_switch'},
);

Map<String, dynamic> _$ProductToJson(_Product instance) => <String, dynamic>{
  'id': instance.id,
  'type': instance.type,
  'usd': instance.usd,
  'grants': instance.grants.map((e) => e.toJson()).toList(),
  'window_h': ?instance.windowH,
  'once': ?instance.once,
  'region_switch': ?instance.regionSwitch,
  'ichor': ?instance.ichor,
};

_SkinDef _$SkinDefFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_SkinDef', json, ($checkedConvert) {
      $checkKeys(
        json,
        allowedKeys: const ['unit', 'fx_colour', 'vfx_set', 'source'],
      );
      final val = _SkinDef(
        unit: $checkedConvert('unit', (v) => v as String),
        fxColour: $checkedConvert('fx_colour', (v) => v as String),
        vfxSet: $checkedConvert('vfx_set', (v) => v as String),
        source: $checkedConvert('source', (v) => v as String?),
      );
      return val;
    }, fieldKeyMap: const {'fxColour': 'fx_colour', 'vfxSet': 'vfx_set'});

Map<String, dynamic> _$SkinDefToJson(_SkinDef instance) => <String, dynamic>{
  'unit': instance.unit,
  'fx_colour': instance.fxColour,
  'vfx_set': instance.vfxSet,
  'source': ?instance.source,
};

_AdRules _$AdRulesFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_AdRules',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'placements',
        'no_interstitials',
        'no_banners',
        'unlock',
      ],
    );
    final val = _AdRules(
      placements: $checkedConvert(
        'placements',
        (v) => (v as Map<String, dynamic>).map(
          (k, e) =>
              MapEntry(k, AdPlacement.fromJson(e as Map<String, dynamic>)),
        ),
      ),
      noInterstitials: $checkedConvert('no_interstitials', (v) => v as bool),
      noBanners: $checkedConvert('no_banners', (v) => v as bool),
      unlock: $checkedConvert('unlock', (v) => UnlockRule.fromJson(v)),
    );
    return val;
  },
  fieldKeyMap: const {
    'noInterstitials': 'no_interstitials',
    'noBanners': 'no_banners',
  },
);

Map<String, dynamic> _$AdRulesToJson(_AdRules instance) => <String, dynamic>{
  'placements': instance.placements.map((k, e) => MapEntry(k, e.toJson())),
  'no_interstitials': instance.noInterstitials,
  'no_banners': instance.noBanners,
  'unlock': instance.unlock.toJson(),
};

_AdPlacement _$AdPlacementFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_AdPlacement',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'per_day',
        'per_day_per_line',
        'minutes',
        'minutes_of_best_wave',
        'per',
        'ad_free',
        'no_fill',
      ],
    );
    final val = _AdPlacement(
      perDay: $checkedConvert('per_day', (v) => (v as num?)?.toInt()),
      perDayPerLine: $checkedConvert(
        'per_day_per_line',
        (v) => (v as num?)?.toInt(),
      ),
      minutes: $checkedConvert('minutes', (v) => v as num?),
      minutesOfBestWave: $checkedConvert(
        'minutes_of_best_wave',
        (v) => v as num?,
      ),
      per: $checkedConvert('per', (v) => v as String?),
      adFree: $checkedConvert('ad_free', (v) => v as String),
      noFill: $checkedConvert('no_fill', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'perDay': 'per_day',
    'perDayPerLine': 'per_day_per_line',
    'minutesOfBestWave': 'minutes_of_best_wave',
    'adFree': 'ad_free',
    'noFill': 'no_fill',
  },
);

Map<String, dynamic> _$AdPlacementToJson(_AdPlacement instance) =>
    <String, dynamic>{
      'per_day': ?instance.perDay,
      'per_day_per_line': ?instance.perDayPerLine,
      'minutes': ?instance.minutes,
      'minutes_of_best_wave': ?instance.minutesOfBestWave,
      'per': ?instance.per,
      'ad_free': instance.adFree,
      'no_fill': ?instance.noFill,
    };

_MarketFile _$MarketFileFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_MarketFile',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        r'$schema',
        'data_version',
        'source',
        'version',
        'currency',
        'fee',
        'tax',
        'listings',
        'purchases_per_day',
        'listing_hours',
        'relist_hold_days',
        'pricing',
        'gates',
        'region_block_paid_items',
        'unit_reset',
        'tradable',
      ],
    );
    final val = _MarketFile(
      schema: $checkedConvert(r'$schema', (v) => v as String),
      dataVersion: $checkedConvert('data_version', (v) => v as String),
      source: $checkedConvert('source', (v) => v as String),
      version: $checkedConvert('version', (v) => v as String),
      currency: $checkedConvert('currency', (v) => v as String),
      fee: $checkedConvert(
        'fee',
        (v) => BasePass.fromJson(v as Map<String, dynamic>),
      ),
      tax: $checkedConvert(
        'tax',
        (v) => BasePass.fromJson(v as Map<String, dynamic>),
      ),
      listings: $checkedConvert(
        'listings',
        (v) => BasePass.fromJson(v as Map<String, dynamic>),
      ),
      purchasesPerDay: $checkedConvert(
        'purchases_per_day',
        (v) => (v as num).toInt(),
      ),
      listingHours: $checkedConvert('listing_hours', (v) => (v as num).toInt()),
      relistHoldDays: $checkedConvert(
        'relist_hold_days',
        (v) => (v as num).toInt(),
      ),
      pricing: $checkedConvert(
        'pricing',
        (v) => MarketPricing.fromJson(v as Map<String, dynamic>),
      ),
      gates: $checkedConvert(
        'gates',
        (v) => MarketGates.fromJson(v as Map<String, dynamic>),
      ),
      regionBlockPaidItems: $checkedConvert(
        'region_block_paid_items',
        (v) => (v as List<dynamic>).map((e) => e as String).toList(),
      ),
      unitReset: $checkedConvert(
        'unit_reset',
        (v) => UnitReset.fromJson(v as Map<String, dynamic>),
      ),
      tradable: $checkedConvert(
        'tradable',
        (v) => (v as List<dynamic>).map((e) => e as String).toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'schema': r'$schema',
    'dataVersion': 'data_version',
    'purchasesPerDay': 'purchases_per_day',
    'listingHours': 'listing_hours',
    'relistHoldDays': 'relist_hold_days',
    'regionBlockPaidItems': 'region_block_paid_items',
    'unitReset': 'unit_reset',
  },
);

Map<String, dynamic> _$MarketFileToJson(_MarketFile instance) =>
    <String, dynamic>{
      r'$schema': instance.schema,
      'data_version': instance.dataVersion,
      'source': instance.source,
      'version': instance.version,
      'currency': instance.currency,
      'fee': instance.fee.toJson(),
      'tax': instance.tax.toJson(),
      'listings': instance.listings.toJson(),
      'purchases_per_day': instance.purchasesPerDay,
      'listing_hours': instance.listingHours,
      'relist_hold_days': instance.relistHoldDays,
      'pricing': instance.pricing.toJson(),
      'gates': instance.gates.toJson(),
      'region_block_paid_items': instance.regionBlockPaidItems,
      'unit_reset': instance.unitReset.toJson(),
      'tradable': instance.tradable,
    };

_BasePass _$BasePassFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_BasePass', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['base', 'pass']);
      final val = _BasePass(
        base: $checkedConvert('base', (v) => v as num),
        pass: $checkedConvert('pass', (v) => v as num),
      );
      return val;
    });

Map<String, dynamic> _$BasePassToJson(_BasePass instance) => <String, dynamic>{
  'base': instance.base,
  'pass': instance.pass,
};

_MarketPricing _$MarketPricingFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_MarketPricing',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          allowedKeys: const [
            'open_days',
            'min_sales_to_cap',
            'band_pct',
            'band_pct_range',
            'average',
            'trim',
            'recalc',
            'floor',
            'ceiling',
          ],
        );
        final val = _MarketPricing(
          openDays: $checkedConvert('open_days', (v) => (v as num).toInt()),
          minSalesToCap: $checkedConvert(
            'min_sales_to_cap',
            (v) => (v as num).toInt(),
          ),
          bandPct: $checkedConvert('band_pct', (v) => v as num),
          bandPctRange: $checkedConvert(
            'band_pct_range',
            (v) => (v as List<dynamic>).map((e) => e as num).toList(),
          ),
          average: $checkedConvert('average', (v) => v as String),
          trim: $checkedConvert('trim', (v) => (v as num).toDouble()),
          recalc: $checkedConvert('recalc', (v) => v as String),
          floor: $checkedConvert('floor', (v) => (v as num).toInt()),
          ceiling: $checkedConvert('ceiling', (v) => (v as num).toInt()),
        );
        return val;
      },
      fieldKeyMap: const {
        'openDays': 'open_days',
        'minSalesToCap': 'min_sales_to_cap',
        'bandPct': 'band_pct',
        'bandPctRange': 'band_pct_range',
      },
    );

Map<String, dynamic> _$MarketPricingToJson(_MarketPricing instance) =>
    <String, dynamic>{
      'open_days': instance.openDays,
      'min_sales_to_cap': instance.minSalesToCap,
      'band_pct': instance.bandPct,
      'band_pct_range': instance.bandPctRange,
      'average': instance.average,
      'trim': instance.trim,
      'recalc': instance.recalc,
      'floor': instance.floor,
      'ceiling': instance.ceiling,
    };

_MarketGates _$MarketGatesFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_MarketGates',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'google_linked',
        'account_age_days',
        'chapter_cleared',
      ],
    );
    final val = _MarketGates(
      googleLinked: $checkedConvert('google_linked', (v) => v as bool),
      accountAgeDays: $checkedConvert(
        'account_age_days',
        (v) => (v as num).toInt(),
      ),
      chapterCleared: $checkedConvert(
        'chapter_cleared',
        (v) => (v as num).toInt(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'googleLinked': 'google_linked',
    'accountAgeDays': 'account_age_days',
    'chapterCleared': 'chapter_cleared',
  },
);

Map<String, dynamic> _$MarketGatesToJson(_MarketGates instance) =>
    <String, dynamic>{
      'google_linked': instance.googleLinked,
      'account_age_days': instance.accountAgeDays,
      'chapter_cleared': instance.chapterCleared,
    };

_UnitReset _$UnitResetFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_UnitReset', json, ($checkedConvert) {
      $checkKeys(
        json,
        allowedKeys: const [
          'level',
          'ascension',
          'form',
          'skills',
          'blessing',
          'gear',
          'refund',
        ],
      );
      final val = _UnitReset(
        level: $checkedConvert('level', (v) => (v as num).toInt()),
        ascension: $checkedConvert('ascension', (v) => (v as num).toInt()),
        form: $checkedConvert('form', (v) => v as String),
        skills: $checkedConvert('skills', (v) => (v as num).toInt()),
        blessing: $checkedConvert('blessing', (v) => v),
        gear: $checkedConvert('gear', (v) => v as String),
        refund: $checkedConvert('refund', (v) => v),
      );
      return val;
    });

Map<String, dynamic> _$UnitResetToJson(_UnitReset instance) =>
    <String, dynamic>{
      'level': instance.level,
      'ascension': instance.ascension,
      'form': instance.form,
      'skills': instance.skills,
      'blessing': ?instance.blessing,
      'gear': instance.gear,
      'refund': ?instance.refund,
    };

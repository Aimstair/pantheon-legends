// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'combat.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CombatFile _$CombatFileFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_CombatFile',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        r'$schema',
        'data_version',
        'source',
        'constants',
        'elements',
        'statuses',
      ],
    );
    final val = _CombatFile(
      schema: $checkedConvert(r'$schema', (v) => v as String),
      dataVersion: $checkedConvert('data_version', (v) => v as String),
      source: $checkedConvert('source', (v) => v as String),
      constants: $checkedConvert(
        'constants',
        (v) => CombatConstants.fromJson(v as Map<String, dynamic>),
      ),
      elements: $checkedConvert(
        'elements',
        (v) => (v as Map<String, dynamic>).map(
          (k, e) =>
              MapEntry(k, ElementRelation.fromJson(e as Map<String, dynamic>)),
        ),
      ),
      statuses: $checkedConvert(
        'statuses',
        (v) => (v as Map<String, dynamic>).map(
          (k, e) => MapEntry(k, StatusRule.fromJson(e as Map<String, dynamic>)),
        ),
      ),
    );
    return val;
  },
  fieldKeyMap: const {'schema': r'$schema', 'dataVersion': 'data_version'},
);

Map<String, dynamic> _$CombatFileToJson(_CombatFile instance) =>
    <String, dynamic>{
      r'$schema': instance.schema,
      'data_version': instance.dataVersion,
      'source': instance.source,
      'constants': instance.constants.toJson(),
      'elements': instance.elements.map((k, e) => MapEntry(k, e.toJson())),
      'statuses': instance.statuses.map((k, e) => MapEntry(k, e.toJson())),
    };

_RoleTemplate _$RoleTemplateFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_RoleTemplate', json, ($checkedConvert) {
      $checkKeys(
        json,
        allowedKeys: const [
          'hp',
          'atk',
          'def',
          'spd',
          'crit',
          'crit_dmg',
          'energy_gain',
        ],
      );
      final val = _RoleTemplate(
        hp: $checkedConvert('hp', (v) => (v as num).toDouble()),
        atk: $checkedConvert('atk', (v) => (v as num).toDouble()),
        def: $checkedConvert('def', (v) => (v as num).toDouble()),
        spd: $checkedConvert('spd', (v) => (v as num).toDouble()),
        crit: $checkedConvert('crit', (v) => (v as num).toDouble()),
        critDmg: $checkedConvert('crit_dmg', (v) => (v as num).toDouble()),
        energyGain: $checkedConvert(
          'energy_gain',
          (v) => (v as num).toDouble(),
        ),
      );
      return val;
    }, fieldKeyMap: const {'critDmg': 'crit_dmg', 'energyGain': 'energy_gain'});

Map<String, dynamic> _$RoleTemplateToJson(_RoleTemplate instance) =>
    <String, dynamic>{
      'hp': instance.hp,
      'atk': instance.atk,
      'def': instance.def,
      'spd': instance.spd,
      'crit': instance.crit,
      'crit_dmg': instance.critDmg,
      'energy_gain': instance.energyGain,
    };

_HybridBlend _$HybridBlendFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_HybridBlend', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['primary', 'secondary']);
      final val = _HybridBlend(
        primary: $checkedConvert('primary', (v) => (v as num).toDouble()),
        secondary: $checkedConvert('secondary', (v) => (v as num).toDouble()),
      );
      return val;
    });

Map<String, dynamic> _$HybridBlendToJson(_HybridBlend instance) =>
    <String, dynamic>{
      'primary': instance.primary,
      'secondary': instance.secondary,
    };

_TierInfo _$TierInfoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_TierInfo', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['name_key', 'mult', 'level_cap']);
      final val = _TierInfo(
        nameKey: $checkedConvert('name_key', (v) => v as String),
        mult: $checkedConvert('mult', (v) => (v as num).toDouble()),
        levelCap: $checkedConvert('level_cap', (v) => (v as num).toInt()),
      );
      return val;
    }, fieldKeyMap: const {'nameKey': 'name_key', 'levelCap': 'level_cap'});

Map<String, dynamic> _$TierInfoToJson(_TierInfo instance) => <String, dynamic>{
  'name_key': instance.nameKey,
  'mult': instance.mult,
  'level_cap': instance.levelCap,
};

_StatCaps _$StatCapsFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_StatCaps',
  json,
  ($checkedConvert) {
    $checkKeys(json, allowedKeys: const ['crit', 'dodge', 'damage_reduction']);
    final val = _StatCaps(
      crit: $checkedConvert('crit', (v) => (v as num).toDouble()),
      dodge: $checkedConvert('dodge', (v) => (v as num).toDouble()),
      damageReduction: $checkedConvert(
        'damage_reduction',
        (v) => (v as num).toDouble(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {'damageReduction': 'damage_reduction'},
);

Map<String, dynamic> _$StatCapsToJson(_StatCaps instance) => <String, dynamic>{
  'crit': instance.crit,
  'dodge': instance.dodge,
  'damage_reduction': instance.damageReduction,
};

_Mitigation _$MitigationFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_Mitigation', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['def_ratio_k', 'min']);
      final val = _Mitigation(
        defRatioK: $checkedConvert('def_ratio_k', (v) => (v as num).toDouble()),
        min: $checkedConvert('min', (v) => (v as num).toDouble()),
      );
      return val;
    }, fieldKeyMap: const {'defRatioK': 'def_ratio_k'});

Map<String, dynamic> _$MitigationToJson(_Mitigation instance) =>
    <String, dynamic>{'def_ratio_k': instance.defRatioK, 'min': instance.min};

_ElementMult _$ElementMultFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('_ElementMult', json, ($checkedConvert) {
  $checkKeys(json, allowedKeys: const ['advantage', 'disadvantage', 'neutral']);
  final val = _ElementMult(
    advantage: $checkedConvert('advantage', (v) => (v as num).toDouble()),
    disadvantage: $checkedConvert('disadvantage', (v) => (v as num).toDouble()),
    neutral: $checkedConvert('neutral', (v) => (v as num).toDouble()),
  );
  return val;
});

Map<String, dynamic> _$ElementMultToJson(_ElementMult instance) =>
    <String, dynamic>{
      'advantage': instance.advantage,
      'disadvantage': instance.disadvantage,
      'neutral': instance.neutral,
    };

_EnergyRules _$EnergyRulesFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_EnergyRules', json, ($checkedConvert) {
      $checkKeys(
        json,
        allowedKeys: const ['basic_hit', 'hit_taken', 'kill', 'max'],
      );
      final val = _EnergyRules(
        basicHit: $checkedConvert('basic_hit', (v) => v as num),
        hitTaken: $checkedConvert('hit_taken', (v) => v as num),
        kill: $checkedConvert('kill', (v) => v as num),
        max: $checkedConvert('max', (v) => v as num),
      );
      return val;
    }, fieldKeyMap: const {'basicHit': 'basic_hit', 'hitTaken': 'hit_taken'});

Map<String, dynamic> _$EnergyRulesToJson(_EnergyRules instance) =>
    <String, dynamic>{
      'basic_hit': instance.basicHit,
      'hit_taken': instance.hitTaken,
      'kill': instance.kill,
      'max': instance.max,
    };

_AutoUlt _$AutoUltFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_AutoUlt',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const ['healer_hp_threshold', 'healer_max_wait_s'],
    );
    final val = _AutoUlt(
      healerHpThreshold: $checkedConvert(
        'healer_hp_threshold',
        (v) => (v as num).toDouble(),
      ),
      healerMaxWaitS: $checkedConvert('healer_max_wait_s', (v) => v as num),
    );
    return val;
  },
  fieldKeyMap: const {
    'healerHpThreshold': 'healer_hp_threshold',
    'healerMaxWaitS': 'healer_max_wait_s',
  },
);

Map<String, dynamic> _$AutoUltToJson(_AutoUlt instance) => <String, dynamic>{
  'healer_hp_threshold': instance.healerHpThreshold,
  'healer_max_wait_s': instance.healerMaxWaitS,
};

_ChainRules _$ChainRulesFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_ChainRules',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const ['window_s', 'bonus_per_link', 'max_links'],
    );
    final val = _ChainRules(
      windowS: $checkedConvert('window_s', (v) => (v as num).toDouble()),
      bonusPerLink: $checkedConvert(
        'bonus_per_link',
        (v) => (v as num).toDouble(),
      ),
      maxLinks: $checkedConvert('max_links', (v) => (v as num).toInt()),
    );
    return val;
  },
  fieldKeyMap: const {
    'windowS': 'window_s',
    'bonusPerLink': 'bonus_per_link',
    'maxLinks': 'max_links',
  },
);

Map<String, dynamic> _$ChainRulesToJson(_ChainRules instance) =>
    <String, dynamic>{
      'window_s': instance.windowS,
      'bonus_per_link': instance.bonusPerLink,
      'max_links': instance.maxLinks,
    };

_WaveTransition _$WaveTransitionFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_WaveTransition',
      json,
      ($checkedConvert) {
        $checkKeys(json, allowedKeys: const ['duration_s', 'heal_pct_max_hp']);
        final val = _WaveTransition(
          durationS: $checkedConvert(
            'duration_s',
            (v) => (v as num).toDouble(),
          ),
          healPctMaxHp: $checkedConvert(
            'heal_pct_max_hp',
            (v) => (v as num).toDouble(),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'durationS': 'duration_s',
        'healPctMaxHp': 'heal_pct_max_hp',
      },
    );

Map<String, dynamic> _$WaveTransitionToJson(_WaveTransition instance) =>
    <String, dynamic>{
      'duration_s': instance.durationS,
      'heal_pct_max_hp': instance.healPctMaxHp,
    };

_ReviveRules _$ReviveRulesFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_ReviveRules', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['hp_pct', 'energy']);
      final val = _ReviveRules(
        hpPct: $checkedConvert('hp_pct', (v) => (v as num).toDouble()),
        energy: $checkedConvert('energy', (v) => v as num),
      );
      return val;
    }, fieldKeyMap: const {'hpPct': 'hp_pct'});

Map<String, dynamic> _$ReviveRulesToJson(_ReviveRules instance) =>
    <String, dynamic>{'hp_pct': instance.hpPct, 'energy': instance.energy};

_PowerConstants _$PowerConstantsFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_PowerConstants',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          allowedKeys: const [
            'hp_div',
            'atk_mult',
            'def_mult',
            'skill_level_bonus',
            'pet_factor_l1',
            'pet_factor_l60',
          ],
        );
        final val = _PowerConstants(
          hpDiv: $checkedConvert('hp_div', (v) => (v as num).toDouble()),
          atkMult: $checkedConvert('atk_mult', (v) => (v as num).toDouble()),
          defMult: $checkedConvert('def_mult', (v) => (v as num).toDouble()),
          skillLevelBonus: $checkedConvert(
            'skill_level_bonus',
            (v) => (v as num).toDouble(),
          ),
          petFactorL1: $checkedConvert(
            'pet_factor_l1',
            (v) => (v as num).toDouble(),
          ),
          petFactorL60: $checkedConvert(
            'pet_factor_l60',
            (v) => (v as num).toDouble(),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'hpDiv': 'hp_div',
        'atkMult': 'atk_mult',
        'defMult': 'def_mult',
        'skillLevelBonus': 'skill_level_bonus',
        'petFactorL1': 'pet_factor_l1',
        'petFactorL60': 'pet_factor_l60',
      },
    );

Map<String, dynamic> _$PowerConstantsToJson(_PowerConstants instance) =>
    <String, dynamic>{
      'hp_div': instance.hpDiv,
      'atk_mult': instance.atkMult,
      'def_mult': instance.defMult,
      'skill_level_bonus': instance.skillLevelBonus,
      'pet_factor_l1': instance.petFactorL1,
      'pet_factor_l60': instance.petFactorL60,
    };

_SourceRef _$SourceRefFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_SourceRef', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['source']);
      final val = _SourceRef(
        source: $checkedConvert('source', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$SourceRefToJson(_SourceRef instance) =>
    <String, dynamic>{'source': instance.source};

_PowerColours _$PowerColoursFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_PowerColours', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['green_at', 'yellow_at']);
      final val = _PowerColours(
        greenAt: $checkedConvert('green_at', (v) => (v as num).toDouble()),
        yellowAt: $checkedConvert('yellow_at', (v) => (v as num).toDouble()),
      );
      return val;
    }, fieldKeyMap: const {'greenAt': 'green_at', 'yellowAt': 'yellow_at'});

Map<String, dynamic> _$PowerColoursToJson(_PowerColours instance) =>
    <String, dynamic>{
      'green_at': instance.greenAt,
      'yellow_at': instance.yellowAt,
    };

_CombatConstants _$CombatConstantsFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  '_CombatConstants',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'version',
        'source',
        'roles',
        'hybrid_blend',
        'tweak_limit',
        'tiers',
        'level_factor_per_level',
        'ascension_mult',
        'ascension_passive_mult',
        'shiny_mult',
        'caps',
        'attack_interval_base_s',
        'first_attack_jitter_s',
        'mitigation',
        'element_mult',
        'element_crit_bonus',
        'shield_default_s',
        'energy',
        'auto_ult',
        'hit_stop_s',
        'chain',
        'wave_transition',
        'revive',
        'boss_control_duration_mult',
        'skill_level_bonus_per_level',
        'skill_level_max',
        'power',
        'recommended_power',
        'power_colours',
        'enemy_growth',
        'enemy_crit',
        'enemy_mechanic_charge',
      ],
    );
    final val = _CombatConstants(
      version: $checkedConvert('version', (v) => (v as num).toInt()),
      source: $checkedConvert('source', (v) => v as String),
      roles: $checkedConvert(
        'roles',
        (v) => (v as Map<String, dynamic>).map(
          (k, e) =>
              MapEntry(k, RoleTemplate.fromJson(e as Map<String, dynamic>)),
        ),
      ),
      hybridBlend: $checkedConvert(
        'hybrid_blend',
        (v) => HybridBlend.fromJson(v as Map<String, dynamic>),
      ),
      tweakLimit: $checkedConvert('tweak_limit', (v) => (v as num).toDouble()),
      tiers: $checkedConvert(
        'tiers',
        (v) => (v as Map<String, dynamic>).map(
          (k, e) => MapEntry(
            int.parse(k),
            TierInfo.fromJson(e as Map<String, dynamic>),
          ),
        ),
      ),
      levelFactorPerLevel: $checkedConvert(
        'level_factor_per_level',
        (v) => (v as num).toDouble(),
      ),
      ascensionMult: $checkedConvert(
        'ascension_mult',
        (v) => (v as Map<String, dynamic>).map(
          (k, e) => MapEntry(int.parse(k), (e as num).toDouble()),
        ),
      ),
      ascensionPassiveMult: $checkedConvert(
        'ascension_passive_mult',
        (v) => (v as Map<String, dynamic>).map(
          (k, e) => MapEntry(int.parse(k), (e as num).toDouble()),
        ),
      ),
      shinyMult: $checkedConvert('shiny_mult', (v) => (v as num).toDouble()),
      caps: $checkedConvert(
        'caps',
        (v) => StatCaps.fromJson(v as Map<String, dynamic>),
      ),
      attackIntervalBaseS: $checkedConvert(
        'attack_interval_base_s',
        (v) => (v as num).toDouble(),
      ),
      firstAttackJitterS: $checkedConvert(
        'first_attack_jitter_s',
        (v) => (v as List<dynamic>).map((e) => (e as num).toDouble()).toList(),
      ),
      mitigation: $checkedConvert(
        'mitigation',
        (v) => Mitigation.fromJson(v as Map<String, dynamic>),
      ),
      elementMult: $checkedConvert(
        'element_mult',
        (v) => ElementMult.fromJson(v as Map<String, dynamic>),
      ),
      elementCritBonus: $checkedConvert(
        'element_crit_bonus',
        (v) => (v as num).toDouble(),
      ),
      shieldDefaultS: $checkedConvert('shield_default_s', (v) => v as num),
      energy: $checkedConvert(
        'energy',
        (v) => EnergyRules.fromJson(v as Map<String, dynamic>),
      ),
      autoUlt: $checkedConvert(
        'auto_ult',
        (v) => AutoUlt.fromJson(v as Map<String, dynamic>),
      ),
      hitStopS: $checkedConvert(
        'hit_stop_s',
        (v) => (v as Map<String, dynamic>).map(
          (k, e) => MapEntry(k, (e as num).toDouble()),
        ),
      ),
      chain: $checkedConvert(
        'chain',
        (v) => ChainRules.fromJson(v as Map<String, dynamic>),
      ),
      waveTransition: $checkedConvert(
        'wave_transition',
        (v) => WaveTransition.fromJson(v as Map<String, dynamic>),
      ),
      revive: $checkedConvert(
        'revive',
        (v) => ReviveRules.fromJson(v as Map<String, dynamic>),
      ),
      bossControlDurationMult: $checkedConvert(
        'boss_control_duration_mult',
        (v) => (v as num).toDouble(),
      ),
      skillLevelBonusPerLevel: $checkedConvert(
        'skill_level_bonus_per_level',
        (v) => (v as num).toDouble(),
      ),
      skillLevelMax: $checkedConvert(
        'skill_level_max',
        (v) => (v as num).toInt(),
      ),
      power: $checkedConvert(
        'power',
        (v) => PowerConstants.fromJson(v as Map<String, dynamic>),
      ),
      recommendedPower: $checkedConvert(
        'recommended_power',
        (v) => SourceRef.fromJson(v as Map<String, dynamic>),
      ),
      powerColours: $checkedConvert(
        'power_colours',
        (v) => PowerColours.fromJson(v as Map<String, dynamic>),
      ),
      enemyGrowth: $checkedConvert(
        'enemy_growth',
        (v) => (v as num).toDouble(),
      ),
      enemyCrit: $checkedConvert('enemy_crit', (v) => (v as num).toDouble()),
      enemyMechanicCharge: $checkedConvert(
        'enemy_mechanic_charge',
        (v) => v as String,
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'hybridBlend': 'hybrid_blend',
    'tweakLimit': 'tweak_limit',
    'levelFactorPerLevel': 'level_factor_per_level',
    'ascensionMult': 'ascension_mult',
    'ascensionPassiveMult': 'ascension_passive_mult',
    'shinyMult': 'shiny_mult',
    'attackIntervalBaseS': 'attack_interval_base_s',
    'firstAttackJitterS': 'first_attack_jitter_s',
    'elementMult': 'element_mult',
    'elementCritBonus': 'element_crit_bonus',
    'shieldDefaultS': 'shield_default_s',
    'autoUlt': 'auto_ult',
    'hitStopS': 'hit_stop_s',
    'waveTransition': 'wave_transition',
    'bossControlDurationMult': 'boss_control_duration_mult',
    'skillLevelBonusPerLevel': 'skill_level_bonus_per_level',
    'skillLevelMax': 'skill_level_max',
    'recommendedPower': 'recommended_power',
    'powerColours': 'power_colours',
    'enemyGrowth': 'enemy_growth',
    'enemyCrit': 'enemy_crit',
    'enemyMechanicCharge': 'enemy_mechanic_charge',
  },
);

Map<String, dynamic> _$CombatConstantsToJson(_CombatConstants instance) =>
    <String, dynamic>{
      'version': instance.version,
      'source': instance.source,
      'roles': instance.roles.map((k, e) => MapEntry(k, e.toJson())),
      'hybrid_blend': instance.hybridBlend.toJson(),
      'tweak_limit': instance.tweakLimit,
      'tiers': instance.tiers.map((k, e) => MapEntry(k.toString(), e.toJson())),
      'level_factor_per_level': instance.levelFactorPerLevel,
      'ascension_mult': instance.ascensionMult.map(
        (k, e) => MapEntry(k.toString(), e),
      ),
      'ascension_passive_mult': instance.ascensionPassiveMult.map(
        (k, e) => MapEntry(k.toString(), e),
      ),
      'shiny_mult': instance.shinyMult,
      'caps': instance.caps.toJson(),
      'attack_interval_base_s': instance.attackIntervalBaseS,
      'first_attack_jitter_s': instance.firstAttackJitterS,
      'mitigation': instance.mitigation.toJson(),
      'element_mult': instance.elementMult.toJson(),
      'element_crit_bonus': instance.elementCritBonus,
      'shield_default_s': instance.shieldDefaultS,
      'energy': instance.energy.toJson(),
      'auto_ult': instance.autoUlt.toJson(),
      'hit_stop_s': instance.hitStopS,
      'chain': instance.chain.toJson(),
      'wave_transition': instance.waveTransition.toJson(),
      'revive': instance.revive.toJson(),
      'boss_control_duration_mult': instance.bossControlDurationMult,
      'skill_level_bonus_per_level': instance.skillLevelBonusPerLevel,
      'skill_level_max': instance.skillLevelMax,
      'power': instance.power.toJson(),
      'recommended_power': instance.recommendedPower.toJson(),
      'power_colours': instance.powerColours.toJson(),
      'enemy_growth': instance.enemyGrowth,
      'enemy_crit': instance.enemyCrit,
      'enemy_mechanic_charge': instance.enemyMechanicCharge,
    };

_ElementRelation _$ElementRelationFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_ElementRelation', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['strong_vs', 'weak_vs']);
      final val = _ElementRelation(
        strongVs: $checkedConvert(
          'strong_vs',
          (v) => (v as List<dynamic>).map((e) => e as String).toList(),
        ),
        weakVs: $checkedConvert(
          'weak_vs',
          (v) => (v as List<dynamic>).map((e) => e as String).toList(),
        ),
      );
      return val;
    }, fieldKeyMap: const {'strongVs': 'strong_vs', 'weakVs': 'weak_vs'});

Map<String, dynamic> _$ElementRelationToJson(_ElementRelation instance) =>
    <String, dynamic>{
      'strong_vs': instance.strongVs,
      'weak_vs': instance.weakVs,
    };

_StatusRule _$StatusRuleFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_StatusRule',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'control',
        'stack',
        'damage_taken_mult',
        'damage_taken_bonus',
        'until',
        'max_stacks',
        'ramp_per_s',
        'healing_mult',
      ],
    );
    final val = _StatusRule(
      control: $checkedConvert('control', (v) => v as bool),
      stack: $checkedConvert('stack', (v) => v as String),
      damageTakenMult: $checkedConvert(
        'damage_taken_mult',
        (v) => (v as num?)?.toDouble(),
      ),
      damageTakenBonus: $checkedConvert(
        'damage_taken_bonus',
        (v) => (v as num?)?.toDouble(),
      ),
      until: $checkedConvert('until', (v) => v as String?),
      maxStacks: $checkedConvert('max_stacks', (v) => (v as num?)?.toInt()),
      rampPerS: $checkedConvert('ramp_per_s', (v) => (v as num?)?.toDouble()),
      healingMult: $checkedConvert(
        'healing_mult',
        (v) => (v as num?)?.toDouble(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'damageTakenMult': 'damage_taken_mult',
    'damageTakenBonus': 'damage_taken_bonus',
    'maxStacks': 'max_stacks',
    'rampPerS': 'ramp_per_s',
    'healingMult': 'healing_mult',
  },
);

Map<String, dynamic> _$StatusRuleToJson(_StatusRule instance) =>
    <String, dynamic>{
      'control': instance.control,
      'stack': instance.stack,
      'damage_taken_mult': ?instance.damageTakenMult,
      'damage_taken_bonus': ?instance.damageTakenBonus,
      'until': ?instance.until,
      'max_stacks': ?instance.maxStacks,
      'ramp_per_s': ?instance.rampPerS,
      'healing_mult': ?instance.healingMult,
    };

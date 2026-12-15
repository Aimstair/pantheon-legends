// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'common.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Effect _$EffectFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_Effect',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'type',
        'target',
        'pct',
        'stat',
        's',
        'no_expiry',
        'n',
        'condition',
        'source',
        'trigger',
        'max_stacks',
        'scope',
        'chance',
        'action',
        'effect',
        'handler',
        'text_key',
        'params',
        'statuses',
        'enemy',
        'once_per',
        'per',
        'boss_s',
        'boss_pct',
        'cooldown_per_target_s',
        'scales',
        'while_holder_alive',
        'cleansable',
        'status',
        'atk_source',
        'ignore',
        'hp',
        'unit',
        'stat_pct',
        'max_alive',
      ],
    );
    final val = _Effect(
      type: $checkedConvert('type', (v) => $enumDecode(_$EffectTypeEnumMap, v)),
      target: $checkedConvert('target', (v) => v as String?),
      pct: $checkedConvert('pct', (v) => v as num?),
      stat: $checkedConvert('stat', (v) => v as String?),
      s: $checkedConvert('s', (v) => v as num?),
      noExpiry: $checkedConvert(
        'no_expiry',
        (v) => v as bool? ?? false,
        readValue: _readNoExpiry,
      ),
      n: $checkedConvert('n', (v) => (v as num?)?.toInt()),
      condition: $checkedConvert(
        'condition',
        (v) => v == null
            ? null
            : EffectCondition.fromJson(v as Map<String, dynamic>),
      ),
      source: $checkedConvert('source', (v) => v as String?),
      trigger: $checkedConvert('trigger', (v) => v as String?),
      maxStacks: $checkedConvert('max_stacks', (v) => (v as num?)?.toInt()),
      scope: $checkedConvert('scope', (v) => v as String?),
      chance: $checkedConvert('chance', (v) => v as num?),
      action: $checkedConvert('action', (v) => v as String?),
      effect: $checkedConvert(
        'effect',
        (v) => v == null ? null : Effect.fromJson(v as Map<String, dynamic>),
      ),
      handler: $checkedConvert('handler', (v) => v as String?),
      textKey: $checkedConvert('text_key', (v) => v as String?),
      params: $checkedConvert('params', (v) => v as Map<String, dynamic>?),
      statuses: $checkedConvert(
        'statuses',
        (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
      ),
      enemy: $checkedConvert('enemy', (v) => v as String?),
      oncePer: $checkedConvert('once_per', (v) => v as String?),
      per: $checkedConvert('per', (v) => v as String?),
      bossS: $checkedConvert('boss_s', (v) => v as num?),
      bossPct: $checkedConvert('boss_pct', (v) => v as num?),
      cooldownPerTargetS: $checkedConvert(
        'cooldown_per_target_s',
        (v) => v as num?,
      ),
      scales: $checkedConvert('scales', (v) => v as bool?),
      whileHolderAlive: $checkedConvert(
        'while_holder_alive',
        (v) => v as bool?,
      ),
      cleansable: $checkedConvert('cleansable', (v) => v as bool?),
      status: $checkedConvert('status', (v) => v as String?),
      atkSource: $checkedConvert('atk_source', (v) => v as String?),
      ignore: $checkedConvert('ignore', (v) => v as num?),
      hp: $checkedConvert('hp', (v) => v as num?),
      unit: $checkedConvert('unit', (v) => v as String?),
      statPct: $checkedConvert('stat_pct', (v) => v as num?),
      maxAlive: $checkedConvert('max_alive', (v) => (v as num?)?.toInt()),
    );
    return val;
  },
  fieldKeyMap: const {
    'noExpiry': 'no_expiry',
    'maxStacks': 'max_stacks',
    'textKey': 'text_key',
    'oncePer': 'once_per',
    'bossS': 'boss_s',
    'bossPct': 'boss_pct',
    'cooldownPerTargetS': 'cooldown_per_target_s',
    'whileHolderAlive': 'while_holder_alive',
    'atkSource': 'atk_source',
    'statPct': 'stat_pct',
    'maxAlive': 'max_alive',
  },
);

Map<String, dynamic> _$EffectToJson(_Effect instance) => <String, dynamic>{
  'type': _$EffectTypeEnumMap[instance.type]!,
  'target': ?instance.target,
  'pct': ?instance.pct,
  'stat': ?instance.stat,
  's': ?instance.s,
  'n': ?instance.n,
  'condition': ?instance.condition?.toJson(),
  'source': ?instance.source,
  'trigger': ?instance.trigger,
  'max_stacks': ?instance.maxStacks,
  'scope': ?instance.scope,
  'chance': ?instance.chance,
  'action': ?instance.action,
  'effect': ?instance.effect?.toJson(),
  'handler': ?instance.handler,
  'text_key': ?instance.textKey,
  'params': ?instance.params,
  'statuses': ?instance.statuses,
  'enemy': ?instance.enemy,
  'once_per': ?instance.oncePer,
  'per': ?instance.per,
  'boss_s': ?instance.bossS,
  'boss_pct': ?instance.bossPct,
  'cooldown_per_target_s': ?instance.cooldownPerTargetS,
  'scales': ?instance.scales,
  'while_holder_alive': ?instance.whileHolderAlive,
  'cleansable': ?instance.cleansable,
  'status': ?instance.status,
  'atk_source': ?instance.atkSource,
  'ignore': ?instance.ignore,
  'hp': ?instance.hp,
  'unit': ?instance.unit,
  'stat_pct': ?instance.statPct,
  'max_alive': ?instance.maxAlive,
};

const _$EffectTypeEnumMap = {
  EffectType.damage: 'damage',
  EffectType.damageIgnoreDef: 'damage_ignore_def',
  EffectType.damageIgnoreShield: 'damage_ignore_shield',
  EffectType.chain: 'chain',
  EffectType.multiHit: 'multi_hit',
  EffectType.splash: 'splash',
  EffectType.overflow: 'overflow',
  EffectType.repeatHit: 'repeat_hit',
  EffectType.heal: 'heal',
  EffectType.healFromDamage: 'heal_from_damage',
  EffectType.shield: 'shield',
  EffectType.taunt: 'taunt',
  EffectType.stun: 'stun',
  EffectType.freeze: 'freeze',
  EffectType.petrify: 'petrify',
  EffectType.silence: 'silence',
  EffectType.slow: 'slow',
  EffectType.burn: 'burn',
  EffectType.poison: 'poison',
  EffectType.mark: 'mark',
  EffectType.status: 'status',
  EffectType.buff: 'buff',
  EffectType.debuff: 'debuff',
  EffectType.dispelBuffs: 'dispel_buffs',
  EffectType.cleanse: 'cleanse',
  EffectType.energy: 'energy',
  EffectType.energySet: 'energy_set',
  EffectType.energyStart: 'energy_start',
  EffectType.execute: 'execute',
  EffectType.revive: 'revive',
  EffectType.surviveLethal: 'survive_lethal',
  EffectType.summon: 'summon',
  EffectType.spawn: 'spawn',
  EffectType.passiveStat: 'passive_stat',
  EffectType.everyN: 'every_n',
  EffectType.blockControl: 'block_control',
  EffectType.immune: 'immune',
  EffectType.exposeBackRow: 'expose_back_row',
  EffectType.scripted: 'scripted',
};

_EffectCondition _$EffectConditionFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_EffectCondition',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          allowedKeys: const [
            'self_hp_below',
            'self_hp_above',
            'target_hp_below',
            'target_status_any',
            'attacker_is',
            'per_ally',
            'max_pct',
            'first_ult_in_wave',
            'target_dies',
            'while_alive',
          ],
        );
        final val = _EffectCondition(
          selfHpBelow: $checkedConvert(
            'self_hp_below',
            (v) => (v as num?)?.toDouble(),
          ),
          selfHpAbove: $checkedConvert(
            'self_hp_above',
            (v) => (v as num?)?.toDouble(),
          ),
          targetHpBelow: $checkedConvert(
            'target_hp_below',
            (v) => (v as num?)?.toDouble(),
          ),
          targetStatusAny: $checkedConvert(
            'target_status_any',
            (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
          ),
          attackerIs: $checkedConvert('attacker_is', (v) => v as String?),
          perAlly: $checkedConvert(
            'per_ally',
            (v) =>
                v == null ? null : PerAlly.fromJson(v as Map<String, dynamic>),
          ),
          maxPct: $checkedConvert('max_pct', (v) => v as num?),
          firstUltInWave: $checkedConvert(
            'first_ult_in_wave',
            (v) => v as bool?,
          ),
          targetDies: $checkedConvert('target_dies', (v) => v as bool?),
          whileAlive: $checkedConvert('while_alive', (v) => v as bool?),
        );
        return val;
      },
      fieldKeyMap: const {
        'selfHpBelow': 'self_hp_below',
        'selfHpAbove': 'self_hp_above',
        'targetHpBelow': 'target_hp_below',
        'targetStatusAny': 'target_status_any',
        'attackerIs': 'attacker_is',
        'perAlly': 'per_ally',
        'maxPct': 'max_pct',
        'firstUltInWave': 'first_ult_in_wave',
        'targetDies': 'target_dies',
        'whileAlive': 'while_alive',
      },
    );

Map<String, dynamic> _$EffectConditionToJson(_EffectCondition instance) =>
    <String, dynamic>{
      'self_hp_below': ?instance.selfHpBelow,
      'self_hp_above': ?instance.selfHpAbove,
      'target_hp_below': ?instance.targetHpBelow,
      'target_status_any': ?instance.targetStatusAny,
      'attacker_is': ?instance.attackerIs,
      'per_ally': ?instance.perAlly?.toJson(),
      'max_pct': ?instance.maxPct,
      'first_ult_in_wave': ?instance.firstUltInWave,
      'target_dies': ?instance.targetDies,
      'while_alive': ?instance.whileAlive,
    };

_PerAlly _$PerAllyFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_PerAlly', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['row', 'any_of']);
      final val = _PerAlly(
        row: $checkedConvert('row', (v) => v as String?),
        anyOf: $checkedConvert(
          'any_of',
          (v) =>
              v == null ? null : AllyMatch.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    }, fieldKeyMap: const {'anyOf': 'any_of'});

Map<String, dynamic> _$PerAllyToJson(_PerAlly instance) => <String, dynamic>{
  'row': ?instance.row,
  'any_of': ?instance.anyOf?.toJson(),
};

_AllyMatch _$AllyMatchFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_AllyMatch', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['pantheon', 'role']);
      final val = _AllyMatch(
        pantheon: $checkedConvert('pantheon', (v) => v as String?),
        role: $checkedConvert('role', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$AllyMatchToJson(_AllyMatch instance) =>
    <String, dynamic>{'pantheon': ?instance.pantheon, 'role': ?instance.role};

_SkillTrigger _$SkillTriggerFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_SkillTrigger', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['on', 'once_per', 's', 'threshold']);
      final val = _SkillTrigger(
        on: $checkedConvert('on', (v) => v as String),
        oncePer: $checkedConvert('once_per', (v) => v as String?),
        s: $checkedConvert('s', (v) => v as num?),
        threshold: $checkedConvert('threshold', (v) => (v as num?)?.toDouble()),
      );
      return val;
    }, fieldKeyMap: const {'oncePer': 'once_per'});

Map<String, dynamic> _$SkillTriggerToJson(_SkillTrigger instance) =>
    <String, dynamic>{
      'on': instance.on,
      'once_per': ?instance.oncePer,
      's': ?instance.s,
      'threshold': ?instance.threshold,
    };

_Grant _$GrantFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_Grant',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'item',
        'n',
        'id',
        'shiny',
        'season',
        'days',
        'tier',
        'pool',
        'paid_origin',
        'counts_toward_cap',
      ],
    );
    final val = _Grant(
      item: $checkedConvert('item', (v) => v as String),
      n: $checkedConvert('n', (v) => (v as num?)?.toInt()),
      id: $checkedConvert('id', (v) => v as String?),
      shiny: $checkedConvert('shiny', (v) => v as bool?),
      season: $checkedConvert('season', (v) => (v as num?)?.toInt()),
      days: $checkedConvert('days', (v) => (v as num?)?.toInt()),
      tier: $checkedConvert('tier', (v) => (v as num?)?.toInt()),
      pool: $checkedConvert('pool', (v) => v as String?),
      paidOrigin: $checkedConvert('paid_origin', (v) => v as bool?),
      countsTowardCap: $checkedConvert('counts_toward_cap', (v) => v as bool?),
    );
    return val;
  },
  fieldKeyMap: const {
    'paidOrigin': 'paid_origin',
    'countsTowardCap': 'counts_toward_cap',
  },
);

Map<String, dynamic> _$GrantToJson(_Grant instance) => <String, dynamic>{
  'item': instance.item,
  'n': ?instance.n,
  'id': ?instance.id,
  'shiny': ?instance.shiny,
  'season': ?instance.season,
  'days': ?instance.days,
  'tier': ?instance.tier,
  'pool': ?instance.pool,
  'paid_origin': ?instance.paidOrigin,
  'counts_toward_cap': ?instance.countsTowardCap,
};

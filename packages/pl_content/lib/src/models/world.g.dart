// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'world.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EnemiesFile _$EnemiesFileFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_EnemiesFile',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        r'$schema',
        'data_version',
        'source',
        'archetypes',
        'elite',
        'elite_skills',
        'enemies',
        'chapter_tweak',
      ],
    );
    final val = _EnemiesFile(
      schema: $checkedConvert(r'$schema', (v) => v as String),
      dataVersion: $checkedConvert('data_version', (v) => v as String),
      source: $checkedConvert('source', (v) => v as String),
      archetypes: $checkedConvert(
        'archetypes',
        (v) => (v as Map<String, dynamic>).map(
          (k, e) => MapEntry(k, Archetype.fromJson(e as Map<String, dynamic>)),
        ),
      ),
      elite: $checkedConvert(
        'elite',
        (v) => EliteRules.fromJson(v as Map<String, dynamic>),
      ),
      eliteSkills: $checkedConvert(
        'elite_skills',
        (v) => (v as Map<String, dynamic>).map(
          (k, e) => MapEntry(
            k,
            (e as List<dynamic>)
                .map((e) => Effect.fromJson(e as Map<String, dynamic>))
                .toList(),
          ),
        ),
      ),
      enemies: $checkedConvert(
        'enemies',
        (v) => (v as List<dynamic>)
            .map((e) => EnemyDef.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      chapterTweak: $checkedConvert(
        'chapter_tweak',
        (v) => (v as Map<String, dynamic>).map(
          (k, e) => MapEntry(int.parse(k), (e as num).toDouble()),
        ),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'schema': r'$schema',
    'dataVersion': 'data_version',
    'eliteSkills': 'elite_skills',
    'chapterTweak': 'chapter_tweak',
  },
);

Map<String, dynamic> _$EnemiesFileToJson(_EnemiesFile instance) =>
    <String, dynamic>{
      r'$schema': instance.schema,
      'data_version': instance.dataVersion,
      'source': instance.source,
      'archetypes': instance.archetypes.map((k, e) => MapEntry(k, e.toJson())),
      'elite': instance.elite.toJson(),
      'elite_skills': instance.eliteSkills.map(
        (k, e) => MapEntry(k, e.map((e) => e.toJson()).toList()),
      ),
      'enemies': instance.enemies.map((e) => e.toJson()).toList(),
      'chapter_tweak': instance.chapterTweak.map(
        (k, e) => MapEntry(k.toString(), e),
      ),
    };

_Archetype _$ArchetypeFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_Archetype', json, ($checkedConvert) {
      $checkKeys(
        json,
        allowedKeys: const [
          'hp',
          'atk',
          'def',
          'spd',
          'targeting',
          'row',
          'dodge',
          'every_n',
        ],
      );
      final val = _Archetype(
        hp: $checkedConvert('hp', (v) => (v as num).toDouble()),
        atk: $checkedConvert('atk', (v) => (v as num).toDouble()),
        def: $checkedConvert('def', (v) => (v as num).toDouble()),
        spd: $checkedConvert('spd', (v) => (v as num).toDouble()),
        targeting: $checkedConvert('targeting', (v) => v as String),
        row: $checkedConvert('row', (v) => v as String),
        dodge: $checkedConvert('dodge', (v) => (v as num?)?.toDouble()),
        everyN: $checkedConvert(
          'every_n',
          (v) => v == null ? null : EveryN.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    }, fieldKeyMap: const {'everyN': 'every_n'});

Map<String, dynamic> _$ArchetypeToJson(_Archetype instance) =>
    <String, dynamic>{
      'hp': instance.hp,
      'atk': instance.atk,
      'def': instance.def,
      'spd': instance.spd,
      'targeting': instance.targeting,
      'row': instance.row,
      'dodge': ?instance.dodge,
      'every_n': ?instance.everyN?.toJson(),
    };

_EveryN _$EveryNFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_EveryN', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['n', 'effect']);
      final val = _EveryN(
        n: $checkedConvert('n', (v) => (v as num).toInt()),
        effect: $checkedConvert(
          'effect',
          (v) => Effect.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$EveryNToJson(_EveryN instance) => <String, dynamic>{
  'n': instance.n,
  'effect': instance.effect.toJson(),
};

_EliteRules _$EliteRulesFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_EliteRules',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const ['hp_mult', 'atk_mult', 'sprite_scale', 'aura'],
    );
    final val = _EliteRules(
      hpMult: $checkedConvert('hp_mult', (v) => (v as num).toDouble()),
      atkMult: $checkedConvert('atk_mult', (v) => (v as num).toDouble()),
      spriteScale: $checkedConvert(
        'sprite_scale',
        (v) => (v as num).toDouble(),
      ),
      aura: $checkedConvert('aura', (v) => v as bool),
    );
    return val;
  },
  fieldKeyMap: const {
    'hpMult': 'hp_mult',
    'atkMult': 'atk_mult',
    'spriteScale': 'sprite_scale',
  },
);

Map<String, dynamic> _$EliteRulesToJson(_EliteRules instance) =>
    <String, dynamic>{
      'hp_mult': instance.hpMult,
      'atk_mult': instance.atkMult,
      'sprite_scale': instance.spriteScale,
      'aura': instance.aura,
    };

_EnemyDef _$EnemyDefFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_EnemyDef',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'id',
        'name_key',
        'chapter',
        'archetype',
        'element',
        'sprite',
        'tweak',
        'stat_tweak',
        'basic_effects',
        'elite',
        'elite_skill',
      ],
    );
    final val = _EnemyDef(
      id: $checkedConvert('id', (v) => v as String),
      nameKey: $checkedConvert('name_key', (v) => v as String),
      chapter: $checkedConvert('chapter', (v) => (v as num?)?.toInt()),
      archetype: $checkedConvert('archetype', (v) => v as String),
      element: $checkedConvert('element', (v) => v as String),
      sprite: $checkedConvert('sprite', (v) => v as String),
      tweak: $checkedConvert('tweak', (v) => (v as num).toDouble()),
      statTweak: $checkedConvert(
        'stat_tweak',
        (v) =>
            (v as Map<String, dynamic>?)?.map(
              (k, e) => MapEntry(k, (e as num).toDouble()),
            ) ??
            const <String, double>{},
      ),
      basicEffects: $checkedConvert(
        'basic_effects',
        (v) => (v as List<dynamic>?)
            ?.map((e) => Effect.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      elite: $checkedConvert('elite', (v) => v as bool?),
      eliteSkill: $checkedConvert('elite_skill', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'nameKey': 'name_key',
    'statTweak': 'stat_tweak',
    'basicEffects': 'basic_effects',
    'eliteSkill': 'elite_skill',
  },
);

Map<String, dynamic> _$EnemyDefToJson(_EnemyDef instance) => <String, dynamic>{
  'id': instance.id,
  'name_key': instance.nameKey,
  'chapter': ?instance.chapter,
  'archetype': instance.archetype,
  'element': instance.element,
  'sprite': instance.sprite,
  'tweak': instance.tweak,
  'stat_tweak': instance.statTweak,
  'basic_effects': ?instance.basicEffects?.map((e) => e.toJson()).toList(),
  'elite': ?instance.elite,
  'elite_skill': ?instance.eliteSkill,
};

_BossesFile _$BossesFileFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_BossesFile',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        r'$schema',
        'data_version',
        'source',
        'template',
        'bosses',
      ],
    );
    final val = _BossesFile(
      schema: $checkedConvert(r'$schema', (v) => v as String),
      dataVersion: $checkedConvert('data_version', (v) => v as String),
      source: $checkedConvert('source', (v) => v as String),
      template: $checkedConvert(
        'template',
        (v) => BossTemplate.fromJson(v as Map<String, dynamic>),
      ),
      bosses: $checkedConvert(
        'bosses',
        (v) => (v as List<dynamic>)
            .map((e) => BossDef.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {'schema': r'$schema', 'dataVersion': 'data_version'},
);

Map<String, dynamic> _$BossesFileToJson(_BossesFile instance) =>
    <String, dynamic>{
      r'$schema': instance.schema,
      'data_version': instance.dataVersion,
      'source': instance.source,
      'template': instance.template.toJson(),
      'bosses': instance.bosses.map((e) => e.toJson()).toList(),
    };

_BossTemplate _$BossTemplateFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  '_BossTemplate',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'hp_x_grunt',
        'atk_x_grunt',
        'def_x_grunt',
        'spd',
        'act10_hp_mult',
      ],
    );
    final val = _BossTemplate(
      hpXGrunt: $checkedConvert('hp_x_grunt', (v) => (v as num).toDouble()),
      atkXGrunt: $checkedConvert('atk_x_grunt', (v) => (v as num).toDouble()),
      defXGrunt: $checkedConvert('def_x_grunt', (v) => (v as num).toDouble()),
      spd: $checkedConvert('spd', (v) => (v as num).toDouble()),
      act10HpMult: $checkedConvert(
        'act10_hp_mult',
        (v) => (v as num).toDouble(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'hpXGrunt': 'hp_x_grunt',
    'atkXGrunt': 'atk_x_grunt',
    'defXGrunt': 'def_x_grunt',
    'act10HpMult': 'act10_hp_mult',
  },
);

Map<String, dynamic> _$BossTemplateToJson(_BossTemplate instance) =>
    <String, dynamic>{
      'hp_x_grunt': instance.hpXGrunt,
      'atk_x_grunt': instance.atkXGrunt,
      'def_x_grunt': instance.defXGrunt,
      'spd': instance.spd,
      'act10_hp_mult': instance.act10HpMult,
    };

_BossDef _$BossDefFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_BossDef',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'id',
        'name_key',
        'kind',
        'chapter',
        'act',
        'element',
        'sprite',
        'mechanics',
        'unlocks_unit',
        'targeting',
        'raid',
        'd',
        'hp_mult',
        'stat_tweak',
      ],
    );
    final val = _BossDef(
      id: $checkedConvert('id', (v) => v as String),
      nameKey: $checkedConvert('name_key', (v) => v as String),
      kind: $checkedConvert('kind', (v) => v as String),
      chapter: $checkedConvert('chapter', (v) => (v as num?)?.toInt()),
      act: $checkedConvert('act', (v) => (v as num?)?.toInt()),
      element: $checkedConvert('element', (v) => v as String),
      sprite: $checkedConvert('sprite', (v) => v as String),
      mechanics: $checkedConvert(
        'mechanics',
        (v) => (v as List<dynamic>)
            .map((e) => BossMechanic.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      unlocksUnit: $checkedConvert('unlocks_unit', (v) => v as String?),
      targeting: $checkedConvert('targeting', (v) => v as String?),
      raid: $checkedConvert('raid', (v) => v as String?),
      d: $checkedConvert('d', (v) => v as num?),
      hpMult: $checkedConvert('hp_mult', (v) => v as num?),
      statTweak: $checkedConvert(
        'stat_tweak',
        (v) =>
            (v as Map<String, dynamic>?)?.map(
              (k, e) => MapEntry(k, (e as num).toDouble()),
            ) ??
            const <String, double>{},
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'nameKey': 'name_key',
    'unlocksUnit': 'unlocks_unit',
    'hpMult': 'hp_mult',
    'statTweak': 'stat_tweak',
  },
);

Map<String, dynamic> _$BossDefToJson(_BossDef instance) => <String, dynamic>{
  'id': instance.id,
  'name_key': instance.nameKey,
  'kind': instance.kind,
  'chapter': ?instance.chapter,
  'act': ?instance.act,
  'element': instance.element,
  'sprite': instance.sprite,
  'mechanics': instance.mechanics.map((e) => e.toJson()).toList(),
  'unlocks_unit': ?instance.unlocksUnit,
  'targeting': ?instance.targeting,
  'raid': ?instance.raid,
  'd': ?instance.d,
  'hp_mult': ?instance.hpMult,
  'stat_tweak': instance.statTweak,
};

_BossMechanic _$BossMechanicFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  '_BossMechanic',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'id',
        'every_s',
        'every_s_below_half',
        'start',
        'then_every_s',
        'at_hp_below',
        'once',
        'warn_s',
        'warn_key',
        'vfx',
        'effects',
      ],
    );
    final val = _BossMechanic(
      id: $checkedConvert('id', (v) => v as String),
      everyS: $checkedConvert('every_s', (v) => v as num?),
      everySBelowHalf: $checkedConvert('every_s_below_half', (v) => v as num?),
      start: $checkedConvert('start', (v) => v as bool?),
      thenEveryS: $checkedConvert('then_every_s', (v) => v as num?),
      atHpBelow: $checkedConvert('at_hp_below', (v) => (v as num?)?.toDouble()),
      once: $checkedConvert('once', (v) => v as bool?),
      warnS: $checkedConvert('warn_s', (v) => v as num?),
      warnKey: $checkedConvert('warn_key', (v) => v as String?),
      vfx: $checkedConvert('vfx', (v) => v as String?),
      effects: $checkedConvert(
        'effects',
        (v) => (v as List<dynamic>)
            .map((e) => Effect.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'everyS': 'every_s',
    'everySBelowHalf': 'every_s_below_half',
    'thenEveryS': 'then_every_s',
    'atHpBelow': 'at_hp_below',
    'warnS': 'warn_s',
    'warnKey': 'warn_key',
  },
);

Map<String, dynamic> _$BossMechanicToJson(_BossMechanic instance) =>
    <String, dynamic>{
      'id': instance.id,
      'every_s': ?instance.everyS,
      'every_s_below_half': ?instance.everySBelowHalf,
      'start': ?instance.start,
      'then_every_s': ?instance.thenEveryS,
      'at_hp_below': ?instance.atHpBelow,
      'once': ?instance.once,
      'warn_s': ?instance.warnS,
      'warn_key': ?instance.warnKey,
      'vfx': ?instance.vfx,
      'effects': instance.effects.map((e) => e.toJson()).toList(),
    };

_StagesFile _$StagesFileFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_StagesFile',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        r'$schema',
        'data_version',
        'source',
        'd_formulas',
        'chapters',
        'raids',
        'story',
        'legend',
        'tutorial',
        'infinite',
        'recommended_power',
      ],
    );
    final val = _StagesFile(
      schema: $checkedConvert(r'$schema', (v) => v as String),
      dataVersion: $checkedConvert('data_version', (v) => v as String),
      source: $checkedConvert('source', (v) => v as String),
      dFormulas: $checkedConvert(
        'd_formulas',
        (v) => DFormulas.fromJson(v as Map<String, dynamic>),
      ),
      chapters: $checkedConvert(
        'chapters',
        (v) => (v as List<dynamic>)
            .map((e) => ChapterDef.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      raids: $checkedConvert(
        'raids',
        (v) => (v as List<dynamic>)
            .map((e) => RaidDef.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      story: $checkedConvert(
        'story',
        (v) => StoryRules.fromJson(v as Map<String, dynamic>),
      ),
      legend: $checkedConvert(
        'legend',
        (v) => LegendRules.fromJson(v as Map<String, dynamic>),
      ),
      tutorial: $checkedConvert(
        'tutorial',
        (v) => TutorialDef.fromJson(v as Map<String, dynamic>),
      ),
      infinite: $checkedConvert(
        'infinite',
        (v) => InfiniteRules.fromJson(v as Map<String, dynamic>),
      ),
      recommendedPower: $checkedConvert(
        'recommended_power',
        (v) => RecommendedPower.fromJson(v as Map<String, dynamic>),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'schema': r'$schema',
    'dataVersion': 'data_version',
    'dFormulas': 'd_formulas',
    'recommendedPower': 'recommended_power',
  },
);

Map<String, dynamic> _$StagesFileToJson(_StagesFile instance) =>
    <String, dynamic>{
      r'$schema': instance.schema,
      'data_version': instance.dataVersion,
      'source': instance.source,
      'd_formulas': instance.dFormulas.toJson(),
      'chapters': instance.chapters.map((e) => e.toJson()).toList(),
      'raids': instance.raids.map((e) => e.toJson()).toList(),
      'story': instance.story.toJson(),
      'legend': instance.legend.toJson(),
      'tutorial': instance.tutorial.toJson(),
      'infinite': instance.infinite.toJson(),
      'recommended_power': instance.recommendedPower.toJson(),
    };

_DFormulas _$DFormulasFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_DFormulas', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['story', 'infinite', 'legend']);
      final val = _DFormulas(
        story: $checkedConvert(
          'story',
          (v) => StoryD.fromJson(v as Map<String, dynamic>),
        ),
        infinite: $checkedConvert(
          'infinite',
          (v) => InfiniteD.fromJson(v as Map<String, dynamic>),
        ),
        legend: $checkedConvert(
          'legend',
          (v) => LegendD.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$DFormulasToJson(_DFormulas instance) =>
    <String, dynamic>{
      'story': instance.story.toJson(),
      'infinite': instance.infinite.toJson(),
      'legend': instance.legend.toJson(),
    };

_StoryD _$StoryDFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_StoryD', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['chapter', 'act', 'wave']);
      final val = _StoryD(
        chapter: $checkedConvert('chapter', (v) => (v as num).toDouble()),
        act: $checkedConvert('act', (v) => (v as num).toDouble()),
        wave: $checkedConvert('wave', (v) => (v as num).toDouble()),
      );
      return val;
    });

Map<String, dynamic> _$StoryDToJson(_StoryD instance) => <String, dynamic>{
  'chapter': instance.chapter,
  'act': instance.act,
  'wave': instance.wave,
};

_InfiniteD _$InfiniteDFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_InfiniteD', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['chapter', 'wave']);
      final val = _InfiniteD(
        chapter: $checkedConvert('chapter', (v) => (v as num).toDouble()),
        wave: $checkedConvert('wave', (v) => (v as num).toDouble()),
      );
      return val;
    });

Map<String, dynamic> _$InfiniteDToJson(_InfiniteD instance) =>
    <String, dynamic>{'chapter': instance.chapter, 'wave': instance.wave};

_LegendD _$LegendDFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_LegendD', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['chapter', 'offset', 'stage']);
      final val = _LegendD(
        chapter: $checkedConvert('chapter', (v) => (v as num).toDouble()),
        offset: $checkedConvert('offset', (v) => (v as num).toDouble()),
        stage: $checkedConvert('stage', (v) => (v as num).toDouble()),
      );
      return val;
    });

Map<String, dynamic> _$LegendDToJson(_LegendD instance) => <String, dynamic>{
  'chapter': instance.chapter,
  'offset': instance.offset,
  'stage': instance.stage,
};

_ChapterDef _$ChapterDefFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_ChapterDef',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'id',
        'name_key',
        'myth',
        'part',
        'short',
        'bg',
        'boss_bg',
        'music',
        'act5_boss',
        'act10_boss',
        'egg',
        'raid_tickets',
        'legend_lines',
        'element_lean',
      ],
    );
    final val = _ChapterDef(
      id: $checkedConvert('id', (v) => (v as num).toInt()),
      nameKey: $checkedConvert('name_key', (v) => v as String),
      myth: $checkedConvert('myth', (v) => v as String),
      part: $checkedConvert('part', (v) => (v as num).toInt()),
      short: $checkedConvert('short', (v) => v as String),
      bg: $checkedConvert(
        'bg',
        (v) => (v as List<dynamic>).map((e) => e as String).toList(),
      ),
      bossBg: $checkedConvert('boss_bg', (v) => v as String),
      music: $checkedConvert('music', (v) => v as String),
      act5Boss: $checkedConvert('act5_boss', (v) => v as String),
      act10Boss: $checkedConvert('act10_boss', (v) => v as String),
      egg: $checkedConvert('egg', (v) => v as String?),
      raidTickets: $checkedConvert('raid_tickets', (v) => v as bool),
      legendLines: $checkedConvert(
        'legend_lines',
        (v) => (v as List<dynamic>).map((e) => e as String).toList(),
      ),
      elementLean: $checkedConvert(
        'element_lean',
        (v) => (v as List<dynamic>).map((e) => e as String).toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'nameKey': 'name_key',
    'bossBg': 'boss_bg',
    'act5Boss': 'act5_boss',
    'act10Boss': 'act10_boss',
    'raidTickets': 'raid_tickets',
    'legendLines': 'legend_lines',
    'elementLean': 'element_lean',
  },
);

Map<String, dynamic> _$ChapterDefToJson(_ChapterDef instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name_key': instance.nameKey,
      'myth': instance.myth,
      'part': instance.part,
      'short': instance.short,
      'bg': instance.bg,
      'boss_bg': instance.bossBg,
      'music': instance.music,
      'act5_boss': instance.act5Boss,
      'act10_boss': instance.act10Boss,
      'egg': ?instance.egg,
      'raid_tickets': instance.raidTickets,
      'legend_lines': instance.legendLines,
      'element_lean': instance.elementLean,
    };

_RaidDef _$RaidDefFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_RaidDef',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'id',
        'name_key',
        'boss',
        'unlock',
        'bg',
        'set',
        'relic_myths',
        'duration_s',
        'tiers',
      ],
    );
    final val = _RaidDef(
      id: $checkedConvert('id', (v) => v as String),
      nameKey: $checkedConvert('name_key', (v) => v as String),
      boss: $checkedConvert('boss', (v) => v as String),
      unlock: $checkedConvert('unlock', (v) => UnlockRule.fromJson(v)),
      bg: $checkedConvert('bg', (v) => v as String),
      set: $checkedConvert('set', (v) => v as String),
      relicMyths: $checkedConvert(
        'relic_myths',
        (v) => (v as List<dynamic>).map((e) => e as String).toList(),
      ),
      durationS: $checkedConvert('duration_s', (v) => v as num),
      tiers: $checkedConvert(
        'tiers',
        (v) => (v as Map<String, dynamic>).map(
          (k, e) => MapEntry(k, RaidTier.fromJson(e as Map<String, dynamic>)),
        ),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'nameKey': 'name_key',
    'relicMyths': 'relic_myths',
    'durationS': 'duration_s',
  },
);

Map<String, dynamic> _$RaidDefToJson(_RaidDef instance) => <String, dynamic>{
  'id': instance.id,
  'name_key': instance.nameKey,
  'boss': instance.boss,
  'unlock': instance.unlock.toJson(),
  'bg': instance.bg,
  'set': instance.set,
  'relic_myths': instance.relicMyths,
  'duration_s': instance.durationS,
  'tiers': instance.tiers.map((k, e) => MapEntry(k, e.toJson())),
};

_RaidTier _$RaidTierFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_RaidTier', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['d', 'gear']);
      final val = _RaidTier(
        d: $checkedConvert('d', (v) => v as num),
        gear: $checkedConvert('gear', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$RaidTierToJson(_RaidTier instance) => <String, dynamic>{
  'd': instance.d,
  'gear': instance.gear,
};

_StoryRules _$StoryRulesFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_StoryRules',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'acts_per_chapter',
        'waves_per_act',
        'revives_per_act',
        'boss_acts',
      ],
    );
    final val = _StoryRules(
      actsPerChapter: $checkedConvert(
        'acts_per_chapter',
        (v) => (v as num).toInt(),
      ),
      wavesPerAct: $checkedConvert('waves_per_act', (v) => (v as num).toInt()),
      revivesPerAct: $checkedConvert(
        'revives_per_act',
        (v) => (v as num).toInt(),
      ),
      bossActs: $checkedConvert(
        'boss_acts',
        (v) => (v as List<dynamic>).map((e) => (e as num).toInt()).toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'actsPerChapter': 'acts_per_chapter',
    'wavesPerAct': 'waves_per_act',
    'revivesPerAct': 'revives_per_act',
    'bossActs': 'boss_acts',
  },
);

Map<String, dynamic> _$StoryRulesToJson(_StoryRules instance) =>
    <String, dynamic>{
      'acts_per_chapter': instance.actsPerChapter,
      'waves_per_act': instance.wavesPerAct,
      'revives_per_act': instance.revivesPerAct,
      'boss_acts': instance.bossActs,
    };

_LegendRules _$LegendRulesFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_LegendRules',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'attempts_per_day',
        'ad_attempts',
        'trials',
        'stages',
      ],
    );
    final val = _LegendRules(
      attemptsPerDay: $checkedConvert(
        'attempts_per_day',
        (v) => (v as num).toInt(),
      ),
      adAttempts: $checkedConvert('ad_attempts', (v) => (v as num).toInt()),
      trials: $checkedConvert(
        'trials',
        (v) => (v as List<dynamic>)
            .map((e) => LegendTrial.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      stages: $checkedConvert(
        'stages',
        (v) => (v as List<dynamic>)
            .map((e) => LegendStage.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'attemptsPerDay': 'attempts_per_day',
    'adAttempts': 'ad_attempts',
  },
);

Map<String, dynamic> _$LegendRulesToJson(_LegendRules instance) =>
    <String, dynamic>{
      'attempts_per_day': instance.attemptsPerDay,
      'ad_attempts': instance.adAttempts,
      'trials': instance.trials.map((e) => e.toJson()).toList(),
      'stages': instance.stages.map((e) => e.toJson()).toList(),
    };

_LegendTrial _$LegendTrialFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_LegendTrial', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['id', 'line', 'name_key']);
      final val = _LegendTrial(
        id: $checkedConvert('id', (v) => v as String),
        line: $checkedConvert('line', (v) => v as String),
        nameKey: $checkedConvert('name_key', (v) => v as String),
      );
      return val;
    }, fieldKeyMap: const {'nameKey': 'name_key'});

Map<String, dynamic> _$LegendTrialToJson(_LegendTrial instance) =>
    <String, dynamic>{
      'id': instance.id,
      'line': instance.line,
      'name_key': instance.nameKey,
    };

_LegendStage _$LegendStageFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_LegendStage',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'id',
        'trial',
        'line',
        'chapter',
        'stage',
        'name_key',
        'd',
        'twist',
        'waves',
      ],
    );
    final val = _LegendStage(
      id: $checkedConvert('id', (v) => v as String),
      trial: $checkedConvert('trial', (v) => v as String),
      line: $checkedConvert('line', (v) => v as String),
      chapter: $checkedConvert('chapter', (v) => (v as num).toInt()),
      stage: $checkedConvert('stage', (v) => (v as num).toInt()),
      nameKey: $checkedConvert('name_key', (v) => v as String),
      d: $checkedConvert('d', (v) => v as num),
      twist: $checkedConvert(
        'twist',
        (v) =>
            v == null ? null : LegendTwist.fromJson(v as Map<String, dynamic>),
      ),
      waves: $checkedConvert(
        'waves',
        (v) => (v as List<dynamic>)
            .map((e) => WaveDef.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {'nameKey': 'name_key'},
);

Map<String, dynamic> _$LegendStageToJson(_LegendStage instance) =>
    <String, dynamic>{
      'id': instance.id,
      'trial': instance.trial,
      'line': instance.line,
      'chapter': instance.chapter,
      'stage': instance.stage,
      'name_key': instance.nameKey,
      'd': instance.d,
      'twist': ?instance.twist?.toJson(),
      'waves': instance.waves.map((e) => e.toJson()).toList(),
    };

_LegendTwist _$LegendTwistFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_LegendTwist', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['id', 'rule', 'hint_key']);
      final val = _LegendTwist(
        id: $checkedConvert('id', (v) => v as String),
        rule: $checkedConvert('rule', (v) => v as Map<String, dynamic>),
        hintKey: $checkedConvert('hint_key', (v) => v as String),
      );
      return val;
    }, fieldKeyMap: const {'hintKey': 'hint_key'});

Map<String, dynamic> _$LegendTwistToJson(_LegendTwist instance) =>
    <String, dynamic>{
      'id': instance.id,
      'rule': instance.rule,
      'hint_key': instance.hintKey,
    };

_WaveDef _$WaveDefFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_WaveDef', json, ($checkedConvert) {
      $checkKeys(
        json,
        allowedKeys: const ['wave', 'd', 'enemy_hp_mult', 'slots'],
      );
      final val = _WaveDef(
        wave: $checkedConvert('wave', (v) => (v as num).toInt()),
        d: $checkedConvert('d', (v) => v as num?),
        enemyHpMult: $checkedConvert(
          'enemy_hp_mult',
          (v) => (v as num?)?.toDouble(),
        ),
        slots: $checkedConvert(
          'slots',
          (v) => (v as List<dynamic>)
              .map((e) => WaveSlot.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    }, fieldKeyMap: const {'enemyHpMult': 'enemy_hp_mult'});

Map<String, dynamic> _$WaveDefToJson(_WaveDef instance) => <String, dynamic>{
  'wave': instance.wave,
  'd': ?instance.d,
  'enemy_hp_mult': ?instance.enemyHpMult,
  'slots': instance.slots.map((e) => e.toJson()).toList(),
};

_WaveSlot _$WaveSlotFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_WaveSlot', json, ($checkedConvert) {
      $checkKeys(
        json,
        allowedKeys: const [
          'enemy',
          'boss',
          'row',
          'pos',
          'elite',
          'elite_skill',
          'act_boss',
        ],
      );
      final val = _WaveSlot(
        enemy: $checkedConvert('enemy', (v) => v as String?),
        boss: $checkedConvert('boss', (v) => v as String?),
        row: $checkedConvert('row', (v) => v as String),
        pos: $checkedConvert('pos', (v) => (v as num).toInt()),
        elite: $checkedConvert('elite', (v) => v as bool?),
        eliteSkill: $checkedConvert('elite_skill', (v) => v as String?),
        actBoss: $checkedConvert('act_boss', (v) => v as bool?),
      );
      return val;
    }, fieldKeyMap: const {'eliteSkill': 'elite_skill', 'actBoss': 'act_boss'});

Map<String, dynamic> _$WaveSlotToJson(_WaveSlot instance) => <String, dynamic>{
  'enemy': ?instance.enemy,
  'boss': ?instance.boss,
  'row': instance.row,
  'pos': instance.pos,
  'elite': ?instance.elite,
  'elite_skill': ?instance.eliteSkill,
  'act_boss': ?instance.actBoss,
};

_TutorialDef _$TutorialDefFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_TutorialDef', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['cold_open']);
      final val = _TutorialDef(
        coldOpen: $checkedConvert(
          'cold_open',
          (v) => ColdOpen.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    }, fieldKeyMap: const {'coldOpen': 'cold_open'});

Map<String, dynamic> _$TutorialDefToJson(_TutorialDef instance) =>
    <String, dynamic>{'cold_open': instance.coldOpen.toJson()};

_ColdOpen _$ColdOpenFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_ColdOpen',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'bg',
        'music',
        'squad',
        'rules',
        'waves',
        'ult_prompt',
        'tiamat_rise',
        'resume_rule',
      ],
    );
    final val = _ColdOpen(
      bg: $checkedConvert('bg', (v) => v as String),
      music: $checkedConvert('music', (v) => v as String),
      squad: $checkedConvert(
        'squad',
        (v) => ColdOpenSquad.fromJson(v as Map<String, dynamic>),
      ),
      rules: $checkedConvert(
        'rules',
        (v) => ColdOpenRules.fromJson(v as Map<String, dynamic>),
      ),
      waves: $checkedConvert(
        'waves',
        (v) => (v as List<dynamic>)
            .map((e) => WaveDef.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      ultPrompt: $checkedConvert(
        'ult_prompt',
        (v) => UltPrompt.fromJson(v as Map<String, dynamic>),
      ),
      tiamatRise: $checkedConvert(
        'tiamat_rise',
        (v) =>
            (v as List<dynamic>).map((e) => e as Map<String, dynamic>).toList(),
      ),
      resumeRule: $checkedConvert('resume_rule', (v) => v as String),
    );
    return val;
  },
  fieldKeyMap: const {
    'ultPrompt': 'ult_prompt',
    'tiamatRise': 'tiamat_rise',
    'resumeRule': 'resume_rule',
  },
);

Map<String, dynamic> _$ColdOpenToJson(_ColdOpen instance) => <String, dynamic>{
  'bg': instance.bg,
  'music': instance.music,
  'squad': instance.squad.toJson(),
  'rules': instance.rules.toJson(),
  'waves': instance.waves.map((e) => e.toJson()).toList(),
  'ult_prompt': instance.ultPrompt.toJson(),
  'tiamat_rise': instance.tiamatRise,
  'resume_rule': instance.resumeRule,
};

_ColdOpenSquad _$ColdOpenSquadFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('_ColdOpenSquad', json, ($checkedConvert) {
  $checkKeys(json, allowedKeys: const ['units', 'level', 'ascension', 'shiny']);
  final val = _ColdOpenSquad(
    units: $checkedConvert('units', (v) => Map<String, String>.from(v as Map)),
    level: $checkedConvert('level', (v) => (v as num).toInt()),
    ascension: $checkedConvert('ascension', (v) => (v as num).toInt()),
    shiny: $checkedConvert('shiny', (v) => v as bool),
  );
  return val;
});

Map<String, dynamic> _$ColdOpenSquadToJson(_ColdOpenSquad instance) =>
    <String, dynamic>{
      'units': instance.units,
      'level': instance.level,
      'ascension': instance.ascension,
      'shiny': instance.shiny,
    };

_ColdOpenRules _$ColdOpenRulesFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_ColdOpenRules',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          allowedKeys: const [
            'allies_invulnerable',
            'auto_ult',
            'manual_ult_only',
            'speed_locked',
            'zeus_start_energy',
            'energy_gain_mult',
            'revive_offer',
          ],
        );
        final val = _ColdOpenRules(
          alliesInvulnerable: $checkedConvert(
            'allies_invulnerable',
            (v) => v as bool,
          ),
          autoUlt: $checkedConvert('auto_ult', (v) => v as bool),
          manualUltOnly: $checkedConvert('manual_ult_only', (v) => v as String),
          speedLocked: $checkedConvert('speed_locked', (v) => v as num),
          zeusStartEnergy: $checkedConvert(
            'zeus_start_energy',
            (v) => v as num,
          ),
          energyGainMult: $checkedConvert(
            'energy_gain_mult',
            (v) => (v as num).toDouble(),
          ),
          reviveOffer: $checkedConvert('revive_offer', (v) => v as bool),
        );
        return val;
      },
      fieldKeyMap: const {
        'alliesInvulnerable': 'allies_invulnerable',
        'autoUlt': 'auto_ult',
        'manualUltOnly': 'manual_ult_only',
        'speedLocked': 'speed_locked',
        'zeusStartEnergy': 'zeus_start_energy',
        'energyGainMult': 'energy_gain_mult',
        'reviveOffer': 'revive_offer',
      },
    );

Map<String, dynamic> _$ColdOpenRulesToJson(_ColdOpenRules instance) =>
    <String, dynamic>{
      'allies_invulnerable': instance.alliesInvulnerable,
      'auto_ult': instance.autoUlt,
      'manual_ult_only': instance.manualUltOnly,
      'speed_locked': instance.speedLocked,
      'zeus_start_energy': instance.zeusStartEnergy,
      'energy_gain_mult': instance.energyGainMult,
      'revive_offer': instance.reviveOffer,
    };

_UltPrompt _$UltPromptFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_UltPrompt',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'when',
        'in_wave',
        'slow_to',
        'wait_for_tap',
        'pointer_on',
        'hint_key',
      ],
    );
    final val = _UltPrompt(
      when: $checkedConvert('when', (v) => v as String),
      inWave: $checkedConvert('in_wave', (v) => (v as num).toInt()),
      slowTo: $checkedConvert('slow_to', (v) => (v as num).toDouble()),
      waitForTap: $checkedConvert('wait_for_tap', (v) => v as bool),
      pointerOn: $checkedConvert('pointer_on', (v) => v as String),
      hintKey: $checkedConvert('hint_key', (v) => v as String),
    );
    return val;
  },
  fieldKeyMap: const {
    'inWave': 'in_wave',
    'slowTo': 'slow_to',
    'waitForTap': 'wait_for_tap',
    'pointerOn': 'pointer_on',
    'hintKey': 'hint_key',
  },
);

Map<String, dynamic> _$UltPromptToJson(_UltPrompt instance) =>
    <String, dynamic>{
      'when': instance.when,
      'in_wave': instance.inWave,
      'slow_to': instance.slowTo,
      'wait_for_tap': instance.waitForTap,
      'pointer_on': instance.pointerOn,
      'hint_key': instance.hintKey,
    };

_InfiniteRules _$InfiniteRulesFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_InfiniteRules',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          allowedKeys: const [
            'per_chapter',
            'wave_size',
            'elite_chance',
            'boss_wave',
            'seed_rule',
            'placement',
          ],
        );
        final val = _InfiniteRules(
          perChapter: $checkedConvert(
            'per_chapter',
            (v) => (v as Map<String, dynamic>).map(
              (k, e) => MapEntry(
                int.parse(k),
                InfiniteChapter.fromJson(e as Map<String, dynamic>),
              ),
            ),
          ),
          waveSize: $checkedConvert(
            'wave_size',
            (v) => Map<String, int>.from(v as Map),
          ),
          eliteChance: $checkedConvert(
            'elite_chance',
            (v) => EliteChance.fromJson(v as Map<String, dynamic>),
          ),
          bossWave: $checkedConvert(
            'boss_wave',
            (v) => BossWave.fromJson(v as Map<String, dynamic>),
          ),
          seedRule: $checkedConvert('seed_rule', (v) => v as String),
          placement: $checkedConvert('placement', (v) => v as String),
        );
        return val;
      },
      fieldKeyMap: const {
        'perChapter': 'per_chapter',
        'waveSize': 'wave_size',
        'eliteChance': 'elite_chance',
        'bossWave': 'boss_wave',
        'seedRule': 'seed_rule',
      },
    );

Map<String, dynamic> _$InfiniteRulesToJson(_InfiniteRules instance) =>
    <String, dynamic>{
      'per_chapter': instance.perChapter.map(
        (k, e) => MapEntry(k.toString(), e.toJson()),
      ),
      'wave_size': instance.waveSize,
      'elite_chance': instance.eliteChance.toJson(),
      'boss_wave': instance.bossWave.toJson(),
      'seed_rule': instance.seedRule,
      'placement': instance.placement,
    };

_InfiniteChapter _$InfiniteChapterFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_InfiniteChapter',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          allowedKeys: const [
            'enemies',
            'd_start',
            'd_per_wave',
            'boss_every',
            'boss_pool',
            'bg',
          ],
        );
        final val = _InfiniteChapter(
          enemies: $checkedConvert(
            'enemies',
            (v) => (v as List<dynamic>).map((e) => e as String).toList(),
          ),
          dStart: $checkedConvert('d_start', (v) => v as num),
          dPerWave: $checkedConvert('d_per_wave', (v) => (v as num).toDouble()),
          bossEvery: $checkedConvert('boss_every', (v) => (v as num).toInt()),
          bossPool: $checkedConvert(
            'boss_pool',
            (v) => (v as List<dynamic>).map((e) => e as String).toList(),
          ),
          bg: $checkedConvert(
            'bg',
            (v) => (v as List<dynamic>).map((e) => e as String).toList(),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'dStart': 'd_start',
        'dPerWave': 'd_per_wave',
        'bossEvery': 'boss_every',
        'bossPool': 'boss_pool',
      },
    );

Map<String, dynamic> _$InfiniteChapterToJson(_InfiniteChapter instance) =>
    <String, dynamic>{
      'enemies': instance.enemies,
      'd_start': instance.dStart,
      'd_per_wave': instance.dPerWave,
      'boss_every': instance.bossEvery,
      'boss_pool': instance.bossPool,
      'bg': instance.bg,
    };

_EliteChance _$EliteChanceFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_EliteChance', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['from_wave', 'chance']);
      final val = _EliteChance(
        fromWave: $checkedConvert('from_wave', (v) => (v as num).toInt()),
        chance: $checkedConvert('chance', (v) => (v as num).toDouble()),
      );
      return val;
    }, fieldKeyMap: const {'fromWave': 'from_wave'});

Map<String, dynamic> _$EliteChanceToJson(_EliteChance instance) =>
    <String, dynamic>{
      'from_wave': instance.fromWave,
      'chance': instance.chance,
    };

_BossWave _$BossWaveFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_BossWave',
  json,
  ($checkedConvert) {
    $checkKeys(json, allowedKeys: const ['boss_hp_mult', 'adds']);
    final val = _BossWave(
      bossHpMult: $checkedConvert('boss_hp_mult', (v) => (v as num).toDouble()),
      adds: $checkedConvert('adds', (v) => (v as num).toInt()),
    );
    return val;
  },
  fieldKeyMap: const {'bossHpMult': 'boss_hp_mult'},
);

Map<String, dynamic> _$BossWaveToJson(_BossWave instance) => <String, dynamic>{
  'boss_hp_mult': instance.bossHpMult,
  'adds': instance.adds,
};

_RecommendedPower _$RecommendedPowerFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_RecommendedPower', json, ($checkedConvert) {
      $checkKeys(
        json,
        allowedKeys: const ['per_chapter_base', 'growth', 'fitted'],
      );
      final val = _RecommendedPower(
        perChapterBase: $checkedConvert(
          'per_chapter_base',
          (v) => (v as Map<String, dynamic>).map(
            (k, e) => MapEntry(int.parse(k), (e as num).toDouble()),
          ),
        ),
        growth: $checkedConvert('growth', (v) => (v as num).toDouble()),
        fitted: $checkedConvert('fitted', (v) => v as bool),
      );
      return val;
    }, fieldKeyMap: const {'perChapterBase': 'per_chapter_base'});

Map<String, dynamic> _$RecommendedPowerToJson(_RecommendedPower instance) =>
    <String, dynamic>{
      'per_chapter_base': instance.perChapterBase.map(
        (k, e) => MapEntry(k.toString(), e),
      ),
      'growth': instance.growth,
      'fitted': instance.fitted,
    };

_WavesFile _$WavesFileFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_WavesFile',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        r'$schema',
        'data_version',
        'source',
        'acts',
        'generator',
      ],
    );
    final val = _WavesFile(
      schema: $checkedConvert(r'$schema', (v) => v as String),
      dataVersion: $checkedConvert('data_version', (v) => v as String),
      source: $checkedConvert('source', (v) => v as String),
      acts: $checkedConvert(
        'acts',
        (v) => (v as List<dynamic>)
            .map((e) => StoryAct.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      generator: $checkedConvert('generator', (v) => v as String),
    );
    return val;
  },
  fieldKeyMap: const {'schema': r'$schema', 'dataVersion': 'data_version'},
);

Map<String, dynamic> _$WavesFileToJson(_WavesFile instance) =>
    <String, dynamic>{
      r'$schema': instance.schema,
      'data_version': instance.dataVersion,
      'source': instance.source,
      'acts': instance.acts.map((e) => e.toJson()).toList(),
      'generator': instance.generator,
    };

_StoryAct _$StoryActFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_StoryAct', json, ($checkedConvert) {
      $checkKeys(
        json,
        allowedKeys: const ['id', 'chapter', 'act', 'lean', 'waves'],
      );
      final val = _StoryAct(
        id: $checkedConvert('id', (v) => v as String),
        chapter: $checkedConvert('chapter', (v) => (v as num).toInt()),
        act: $checkedConvert('act', (v) => (v as num).toInt()),
        lean: $checkedConvert(
          'lean',
          (v) => (v as List<dynamic>).map((e) => e as String).toList(),
        ),
        waves: $checkedConvert(
          'waves',
          (v) => (v as List<dynamic>)
              .map((e) => WaveDef.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$StoryActToJson(_StoryAct instance) => <String, dynamic>{
  'id': instance.id,
  'chapter': instance.chapter,
  'act': instance.act,
  'lean': instance.lean,
  'waves': instance.waves.map((e) => e.toJson()).toList(),
};

_UnlocksFile _$UnlocksFileFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_UnlocksFile',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [r'$schema', 'data_version', 'source', 'unlocks'],
    );
    final val = _UnlocksFile(
      schema: $checkedConvert(r'$schema', (v) => v as String),
      dataVersion: $checkedConvert('data_version', (v) => v as String),
      source: $checkedConvert('source', (v) => v as String),
      unlocks: $checkedConvert(
        'unlocks',
        (v) => (v as List<dynamic>)
            .map((e) => SystemUnlock.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {'schema': r'$schema', 'dataVersion': 'data_version'},
);

Map<String, dynamic> _$UnlocksFileToJson(_UnlocksFile instance) =>
    <String, dynamic>{
      r'$schema': instance.schema,
      'data_version': instance.dataVersion,
      'source': instance.source,
      'unlocks': instance.unlocks.map((e) => e.toJson()).toList(),
    };

_SystemUnlock _$SystemUnlockFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_SystemUnlock', json, ($checkedConvert) {
      $checkKeys(
        json,
        allowedKeys: const ['system', 'at', 'version', 'per_chapter'],
      );
      final val = _SystemUnlock(
        system: $checkedConvert('system', (v) => v as String),
        at: $checkedConvert('at', (v) => UnlockRule.fromJson(v)),
        version: $checkedConvert('version', (v) => v as String?),
        perChapter: $checkedConvert('per_chapter', (v) => v as bool?),
      );
      return val;
    }, fieldKeyMap: const {'perChapter': 'per_chapter'});

Map<String, dynamic> _$SystemUnlockToJson(_SystemUnlock instance) =>
    <String, dynamic>{
      'system': instance.system,
      'at': instance.at.toJson(),
      'version': ?instance.version,
      'per_chapter': ?instance.perChapter,
    };

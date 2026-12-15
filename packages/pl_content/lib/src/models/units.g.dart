// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'units.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UnitsFile _$UnitsFileFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_UnitsFile',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        r'$schema',
        'data_version',
        'source',
        'units',
        'minions',
      ],
    );
    final val = _UnitsFile(
      schema: $checkedConvert(r'$schema', (v) => v as String),
      dataVersion: $checkedConvert('data_version', (v) => v as String),
      source: $checkedConvert('source', (v) => v as String),
      units: $checkedConvert(
        'units',
        (v) => (v as List<dynamic>)
            .map((e) => UnitDef.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      minions: $checkedConvert(
        'minions',
        (v) => (v as Map<String, dynamic>).map(
          (k, e) => MapEntry(k, MinionDef.fromJson(e as Map<String, dynamic>)),
        ),
      ),
    );
    return val;
  },
  fieldKeyMap: const {'schema': r'$schema', 'dataVersion': 'data_version'},
);

Map<String, dynamic> _$UnitsFileToJson(_UnitsFile instance) =>
    <String, dynamic>{
      r'$schema': instance.schema,
      'data_version': instance.dataVersion,
      'source': instance.source,
      'units': instance.units.map((e) => e.toJson()).toList(),
      'minions': instance.minions.map((k, e) => MapEntry(k, e.toJson())),
    };

_UnitDef _$UnitDefFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_UnitDef',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'id',
        'name_key',
        'pantheon',
        'tier',
        'roles',
        'element',
        'tweak',
        'pool',
        'skills',
        'line',
        'summonable',
        'evolved',
        'evolves_to',
        'evolved_from',
        'art',
        'tradable_when',
        'event',
        'cutscene',
        'unlock',
        'season',
      ],
    );
    final val = _UnitDef(
      id: $checkedConvert('id', (v) => v as String),
      nameKey: $checkedConvert('name_key', (v) => v as String),
      pantheon: $checkedConvert('pantheon', (v) => v as String),
      tier: $checkedConvert('tier', (v) => (v as num).toInt()),
      roles: $checkedConvert(
        'roles',
        (v) => (v as List<dynamic>).map((e) => e as String).toList(),
      ),
      element: $checkedConvert('element', (v) => v as String),
      tweak: $checkedConvert(
        'tweak',
        (v) => (v as Map<String, dynamic>).map(
          (k, e) => MapEntry(k, (e as num).toDouble()),
        ),
      ),
      pool: $checkedConvert('pool', (v) => v as String),
      skills: $checkedConvert(
        'skills',
        (v) => UnitSkills.fromJson(v as Map<String, dynamic>),
      ),
      line: $checkedConvert('line', (v) => v as String?),
      summonable: $checkedConvert('summonable', (v) => v as bool),
      evolved: $checkedConvert('evolved', (v) => v as bool),
      evolvesTo: $checkedConvert('evolves_to', (v) => v as String?),
      evolvedFrom: $checkedConvert('evolved_from', (v) => v as String?),
      art: $checkedConvert(
        'art',
        (v) => UnitArt.fromJson(v as Map<String, dynamic>),
      ),
      tradableWhen: $checkedConvert('tradable_when', (v) => v as String?),
      event: $checkedConvert('event', (v) => v as String?),
      cutscene: $checkedConvert(
        'cutscene',
        (v) =>
            v == null ? null : UnitCutscene.fromJson(v as Map<String, dynamic>),
      ),
      unlock: $checkedConvert(
        'unlock',
        (v) =>
            v == null ? null : UnitUnlock.fromJson(v as Map<String, dynamic>),
      ),
      season: $checkedConvert('season', (v) => (v as num?)?.toInt()),
    );
    return val;
  },
  fieldKeyMap: const {
    'nameKey': 'name_key',
    'evolvesTo': 'evolves_to',
    'evolvedFrom': 'evolved_from',
    'tradableWhen': 'tradable_when',
  },
);

Map<String, dynamic> _$UnitDefToJson(_UnitDef instance) => <String, dynamic>{
  'id': instance.id,
  'name_key': instance.nameKey,
  'pantheon': instance.pantheon,
  'tier': instance.tier,
  'roles': instance.roles,
  'element': instance.element,
  'tweak': instance.tweak,
  'pool': instance.pool,
  'skills': instance.skills.toJson(),
  'line': ?instance.line,
  'summonable': instance.summonable,
  'evolved': instance.evolved,
  'evolves_to': ?instance.evolvesTo,
  'evolved_from': ?instance.evolvedFrom,
  'art': instance.art.toJson(),
  'tradable_when': ?instance.tradableWhen,
  'event': ?instance.event,
  'cutscene': ?instance.cutscene?.toJson(),
  'unlock': ?instance.unlock?.toJson(),
  'season': ?instance.season,
};

_UnitSkills _$UnitSkillsFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_UnitSkills', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['basic', 'passives', 'ultimate']);
      final val = _UnitSkills(
        basic: $checkedConvert(
          'basic',
          (v) => Skill.fromJson(v as Map<String, dynamic>),
        ),
        passives: $checkedConvert(
          'passives',
          (v) => (v as List<dynamic>)
              .map((e) => Skill.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        ultimate: $checkedConvert(
          'ultimate',
          (v) => Skill.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$UnitSkillsToJson(_UnitSkills instance) =>
    <String, dynamic>{
      'basic': instance.basic.toJson(),
      'passives': instance.passives.map((e) => e.toJson()).toList(),
      'ultimate': instance.ultimate.toJson(),
    };

_Skill _$SkillFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('_Skill', json, ($checkedConvert) {
  $checkKeys(
    json,
    allowedKeys: const ['id', 'kind', 'name_key', 'effects', 'trigger', 'vfx'],
  );
  final val = _Skill(
    id: $checkedConvert('id', (v) => v as String),
    kind: $checkedConvert('kind', (v) => v as String),
    nameKey: $checkedConvert('name_key', (v) => v as String),
    effects: $checkedConvert(
      'effects',
      (v) => (v as List<dynamic>)
          .map((e) => Effect.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    trigger: $checkedConvert(
      'trigger',
      (v) =>
          v == null ? null : SkillTrigger.fromJson(v as Map<String, dynamic>),
    ),
    vfx: $checkedConvert('vfx', (v) => v as String?),
  );
  return val;
}, fieldKeyMap: const {'nameKey': 'name_key'});

Map<String, dynamic> _$SkillToJson(_Skill instance) => <String, dynamic>{
  'id': instance.id,
  'kind': instance.kind,
  'name_key': instance.nameKey,
  'effects': instance.effects.map((e) => e.toJson()).toList(),
  'trigger': ?instance.trigger?.toJson(),
  'vfx': ?instance.vfx,
};

_UnitArt _$UnitArtFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_UnitArt',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'sprite',
        'shiny_sprite',
        'face',
        'showcase',
        'shiny_showcase',
      ],
    );
    final val = _UnitArt(
      sprite: $checkedConvert('sprite', (v) => v as String),
      shinySprite: $checkedConvert('shiny_sprite', (v) => v as String),
      face: $checkedConvert(
        'face',
        (v) => (v as List<dynamic>).map((e) => (e as num).toInt()).toList(),
      ),
      showcase: $checkedConvert('showcase', (v) => v as String?),
      shinyShowcase: $checkedConvert('shiny_showcase', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'shinySprite': 'shiny_sprite',
    'shinyShowcase': 'shiny_showcase',
  },
);

Map<String, dynamic> _$UnitArtToJson(_UnitArt instance) => <String, dynamic>{
  'sprite': instance.sprite,
  'shiny_sprite': instance.shinySprite,
  'face': instance.face,
  'showcase': ?instance.showcase,
  'shiny_showcase': ?instance.shinyShowcase,
};

_UnitCutscene _$UnitCutsceneFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_UnitCutscene',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          allowedKeys: const [
            'template',
            'eye_band',
            'eye_glint',
            'eye_glow',
            'bg',
            'signature_vfx',
            'eyes_source',
          ],
        );
        final val = _UnitCutscene(
          template: $checkedConvert('template', (v) => v as String),
          eyeBand: $checkedConvert(
            'eye_band',
            (v) =>
                (v as List<dynamic>?)?.map((e) => (e as num).toInt()).toList(),
          ),
          eyeGlint: $checkedConvert(
            'eye_glint',
            (v) =>
                (v as List<dynamic>?)?.map((e) => (e as num).toInt()).toList(),
          ),
          eyeGlow: $checkedConvert('eye_glow', (v) => v),
          bg: $checkedConvert('bg', (v) => v as String),
          signatureVfx: $checkedConvert('signature_vfx', (v) => v as String),
          eyesSource: $checkedConvert('eyes_source', (v) => v as String?),
        );
        return val;
      },
      fieldKeyMap: const {
        'eyeBand': 'eye_band',
        'eyeGlint': 'eye_glint',
        'eyeGlow': 'eye_glow',
        'signatureVfx': 'signature_vfx',
        'eyesSource': 'eyes_source',
      },
    );

Map<String, dynamic> _$UnitCutsceneToJson(_UnitCutscene instance) =>
    <String, dynamic>{
      'template': instance.template,
      'eye_band': ?instance.eyeBand,
      'eye_glint': ?instance.eyeGlint,
      'eye_glow': ?instance.eyeGlow,
      'bg': instance.bg,
      'signature_vfx': instance.signatureVfx,
      'eyes_source': ?instance.eyesSource,
    };

_UnitUnlock _$UnitUnlockFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_UnitUnlock',
  json,
  ($checkedConvert) {
    $checkKeys(json, allowedKeys: const ['boss']);
    final val = _UnitUnlock(boss: $checkedConvert('boss', (v) => v as String));
    return val;
  },
);

Map<String, dynamic> _$UnitUnlockToJson(_UnitUnlock instance) =>
    <String, dynamic>{'boss': instance.boss};

_MinionDef _$MinionDefFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_MinionDef',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'id',
        'name_key',
        'archetype',
        'row',
        'attack_interval_s',
        'basic_pct',
        'counts_for_wipe',
        'element',
      ],
    );
    final val = _MinionDef(
      id: $checkedConvert('id', (v) => v as String),
      nameKey: $checkedConvert('name_key', (v) => v as String),
      archetype: $checkedConvert('archetype', (v) => v as String),
      row: $checkedConvert('row', (v) => v as String),
      attackIntervalS: $checkedConvert(
        'attack_interval_s',
        (v) => (v as num).toDouble(),
      ),
      basicPct: $checkedConvert('basic_pct', (v) => v as num),
      countsForWipe: $checkedConvert('counts_for_wipe', (v) => v as bool),
      element: $checkedConvert('element', (v) => v as String),
    );
    return val;
  },
  fieldKeyMap: const {
    'nameKey': 'name_key',
    'attackIntervalS': 'attack_interval_s',
    'basicPct': 'basic_pct',
    'countsForWipe': 'counts_for_wipe',
  },
);

Map<String, dynamic> _$MinionDefToJson(_MinionDef instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name_key': instance.nameKey,
      'archetype': instance.archetype,
      'row': instance.row,
      'attack_interval_s': instance.attackIntervalS,
      'basic_pct': instance.basicPct,
      'counts_for_wipe': instance.countsForWipe,
      'element': instance.element,
    };

_EvolutionsFile _$EvolutionsFileFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_EvolutionsFile',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          allowedKeys: const [
            r'$schema',
            'data_version',
            'source',
            'evolutions',
            'lines',
          ],
        );
        final val = _EvolutionsFile(
          schema: $checkedConvert(r'$schema', (v) => v as String),
          dataVersion: $checkedConvert('data_version', (v) => v as String),
          source: $checkedConvert('source', (v) => v as String),
          evolutions: $checkedConvert(
            'evolutions',
            (v) => (v as List<dynamic>)
                .map((e) => Evolution.fromJson(e as Map<String, dynamic>))
                .toList(),
          ),
          lines: $checkedConvert(
            'lines',
            (v) => (v as List<dynamic>).map((e) => e as String).toList(),
          ),
        );
        return val;
      },
      fieldKeyMap: const {'schema': r'$schema', 'dataVersion': 'data_version'},
    );

Map<String, dynamic> _$EvolutionsFileToJson(_EvolutionsFile instance) =>
    <String, dynamic>{
      r'$schema': instance.schema,
      'data_version': instance.dataVersion,
      'source': instance.source,
      'evolutions': instance.evolutions.map((e) => e.toJson()).toList(),
      'lines': instance.lines,
    };

_Evolution _$EvolutionFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_Evolution', json, ($checkedConvert) {
      $checkKeys(
        json,
        allowedKeys: const [
          'line',
          'from',
          'to',
          'to_tier',
          'cost',
          'requires',
          'vfx',
        ],
      );
      final val = _Evolution(
        line: $checkedConvert('line', (v) => v as String),
        from: $checkedConvert('from', (v) => v as String),
        to: $checkedConvert('to', (v) => v as String),
        toTier: $checkedConvert('to_tier', (v) => (v as num).toInt()),
        cost: $checkedConvert(
          'cost',
          (v) => EvolutionCost.fromJson(v as Map<String, dynamic>),
        ),
        requires: $checkedConvert(
          'requires',
          (v) => EvolutionRequires.fromJson(v as Map<String, dynamic>),
        ),
        vfx: $checkedConvert('vfx', (v) => v as String?),
      );
      return val;
    }, fieldKeyMap: const {'toTier': 'to_tier'});

Map<String, dynamic> _$EvolutionToJson(_Evolution instance) =>
    <String, dynamic>{
      'line': instance.line,
      'from': instance.from,
      'to': instance.to,
      'to_tier': instance.toTier,
      'cost': instance.cost.toJson(),
      'requires': instance.requires.toJson(),
      'vfx': ?instance.vfx,
    };

_EvolutionCost _$EvolutionCostFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_EvolutionCost',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          allowedKeys: const [
            'sigils',
            'crests',
            'dust',
            'cores',
            'gold',
            'sigil_myth',
            'crest_line',
            'event',
            'event_relics',
          ],
        );
        final val = _EvolutionCost(
          sigils: $checkedConvert('sigils', (v) => (v as num?)?.toInt()),
          crests: $checkedConvert('crests', (v) => (v as num?)?.toInt()),
          dust: $checkedConvert('dust', (v) => (v as num?)?.toInt()),
          cores: $checkedConvert('cores', (v) => (v as num?)?.toInt()),
          gold: $checkedConvert('gold', (v) => (v as num?)?.toInt()),
          sigilMyth: $checkedConvert('sigil_myth', (v) => v as String?),
          crestLine: $checkedConvert('crest_line', (v) => v as String?),
          event: $checkedConvert('event', (v) => v as String?),
          eventRelics: $checkedConvert(
            'event_relics',
            (v) => (v as num?)?.toInt(),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'sigilMyth': 'sigil_myth',
        'crestLine': 'crest_line',
        'eventRelics': 'event_relics',
      },
    );

Map<String, dynamic> _$EvolutionCostToJson(_EvolutionCost instance) =>
    <String, dynamic>{
      'sigils': ?instance.sigils,
      'crests': ?instance.crests,
      'dust': ?instance.dust,
      'cores': ?instance.cores,
      'gold': ?instance.gold,
      'sigil_myth': ?instance.sigilMyth,
      'crest_line': ?instance.crestLine,
      'event': ?instance.event,
      'event_relics': ?instance.eventRelics,
    };

_EvolutionRequires _$EvolutionRequiresFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_EvolutionRequires',
      json,
      ($checkedConvert) {
        $checkKeys(json, allowedKeys: const ['at_level_cap', 'min_ascension']);
        final val = _EvolutionRequires(
          atLevelCap: $checkedConvert('at_level_cap', (v) => v as bool),
          minAscension: $checkedConvert(
            'min_ascension',
            (v) => (v as num).toInt(),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'atLevelCap': 'at_level_cap',
        'minAscension': 'min_ascension',
      },
    );

Map<String, dynamic> _$EvolutionRequiresToJson(_EvolutionRequires instance) =>
    <String, dynamic>{
      'at_level_cap': instance.atLevelCap,
      'min_ascension': instance.minAscension,
    };

_SynergiesFile _$SynergiesFileFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_SynergiesFile',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          allowedKeys: const [
            r'$schema',
            'data_version',
            'source',
            'pantheon',
            'tablet_by_role',
            'balanced_court',
            'counts',
          ],
        );
        final val = _SynergiesFile(
          schema: $checkedConvert(r'$schema', (v) => v as String),
          dataVersion: $checkedConvert('data_version', (v) => v as String),
          source: $checkedConvert('source', (v) => v as String),
          pantheon: $checkedConvert(
            'pantheon',
            (v) => (v as Map<String, dynamic>).map(
              (k, e) => MapEntry(
                k,
                PantheonBonus.fromJson(e as Map<String, dynamic>),
              ),
            ),
          ),
          tabletByRole: $checkedConvert(
            'tablet_by_role',
            (v) => (v as Map<String, dynamic>).map(
              (k, e) => MapEntry(
                k,
                (e as List<dynamic>).map((e) => e as String).toList(),
              ),
            ),
          ),
          balancedCourt: $checkedConvert(
            'balanced_court',
            (v) => BalancedCourt.fromJson(v as Map<String, dynamic>),
          ),
          counts: $checkedConvert('counts', (v) => v as String),
        );
        return val;
      },
      fieldKeyMap: const {
        'schema': r'$schema',
        'dataVersion': 'data_version',
        'tabletByRole': 'tablet_by_role',
        'balancedCourt': 'balanced_court',
      },
    );

Map<String, dynamic> _$SynergiesFileToJson(_SynergiesFile instance) =>
    <String, dynamic>{
      r'$schema': instance.schema,
      'data_version': instance.dataVersion,
      'source': instance.source,
      'pantheon': instance.pantheon.map((k, e) => MapEntry(k, e.toJson())),
      'tablet_by_role': instance.tabletByRole,
      'balanced_court': instance.balancedCourt.toJson(),
      'counts': instance.counts,
    };

_PantheonBonus _$PantheonBonusFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_PantheonBonus', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['stat', 'pct', 'passive']);
      final val = _PantheonBonus(
        stat: $checkedConvert('stat', (v) => v as String),
        pct: $checkedConvert(
          'pct',
          (v) => (v as Map<String, dynamic>).map(
            (k, e) => MapEntry(int.parse(k), e as num),
          ),
        ),
        passive: $checkedConvert(
          'passive',
          (v) => (v as Map<String, dynamic>).map(
            (k, e) => MapEntry(
              int.parse(k),
              SynergyPassive.fromJson(e as Map<String, dynamic>),
            ),
          ),
        ),
      );
      return val;
    });

Map<String, dynamic> _$PantheonBonusToJson(
  _PantheonBonus instance,
) => <String, dynamic>{
  'stat': instance.stat,
  'pct': instance.pct.map((k, e) => MapEntry(k.toString(), e)),
  'passive': instance.passive.map((k, e) => MapEntry(k.toString(), e.toJson())),
};

_SynergyPassive _$SynergyPassiveFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_SynergyPassive', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['id', 'effects']);
      final val = _SynergyPassive(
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

Map<String, dynamic> _$SynergyPassiveToJson(_SynergyPassive instance) =>
    <String, dynamic>{
      'id': instance.id,
      'effects': instance.effects.map((e) => e.toJson()).toList(),
    };

_BalancedCourt _$BalancedCourtFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_BalancedCourt',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          allowedKeys: const [
            'pct_all_stats',
            'requires_roles',
            'hybrid_counts_as',
          ],
        );
        final val = _BalancedCourt(
          pctAllStats: $checkedConvert('pct_all_stats', (v) => v as num),
          requiresRoles: $checkedConvert(
            'requires_roles',
            (v) => (v as List<dynamic>).map((e) => e as String).toList(),
          ),
          hybridCountsAs: $checkedConvert(
            'hybrid_counts_as',
            (v) => v as String,
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'pctAllStats': 'pct_all_stats',
        'requiresRoles': 'requires_roles',
        'hybridCountsAs': 'hybrid_counts_as',
      },
    );

Map<String, dynamic> _$BalancedCourtToJson(_BalancedCourt instance) =>
    <String, dynamic>{
      'pct_all_stats': instance.pctAllStats,
      'requires_roles': instance.requiresRoles,
      'hybrid_counts_as': instance.hybridCountsAs,
    };

_BlessingsFile _$BlessingsFileFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_BlessingsFile',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          allowedKeys: const [
            r'$schema',
            'data_version',
            'source',
            'blessings',
            'rules',
          ],
        );
        final val = _BlessingsFile(
          schema: $checkedConvert(r'$schema', (v) => v as String),
          dataVersion: $checkedConvert('data_version', (v) => v as String),
          source: $checkedConvert('source', (v) => v as String),
          blessings: $checkedConvert(
            'blessings',
            (v) => (v as List<dynamic>)
                .map((e) => BlessingDef.fromJson(e as Map<String, dynamic>))
                .toList(),
          ),
          rules: $checkedConvert(
            'rules',
            (v) => BlessingRules.fromJson(v as Map<String, dynamic>),
          ),
        );
        return val;
      },
      fieldKeyMap: const {'schema': r'$schema', 'dataVersion': 'data_version'},
    );

Map<String, dynamic> _$BlessingsFileToJson(_BlessingsFile instance) =>
    <String, dynamic>{
      r'$schema': instance.schema,
      'data_version': instance.dataVersion,
      'source': instance.source,
      'blessings': instance.blessings.map((e) => e.toJson()).toList(),
      'rules': instance.rules.toJson(),
    };

_BlessingDef _$BlessingDefFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_BlessingDef', json, ($checkedConvert) {
      $checkKeys(
        json,
        allowedKeys: const ['id', 'name_key', 'rarity', 'tags', 'effects'],
      );
      final val = _BlessingDef(
        id: $checkedConvert('id', (v) => v as String),
        nameKey: $checkedConvert('name_key', (v) => v as String),
        rarity: $checkedConvert('rarity', (v) => v as String),
        tags: $checkedConvert(
          'tags',
          (v) => (v as List<dynamic>).map((e) => e as String).toList(),
        ),
        effects: $checkedConvert(
          'effects',
          (v) => (v as List<dynamic>)
              .map((e) => Effect.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    }, fieldKeyMap: const {'nameKey': 'name_key'});

Map<String, dynamic> _$BlessingDefToJson(_BlessingDef instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name_key': instance.nameKey,
      'rarity': instance.rarity,
      'tags': instance.tags,
      'effects': instance.effects.map((e) => e.toJson()).toList(),
    };

_BlessingRules _$BlessingRulesFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_BlessingRules', json, ($checkedConvert) {
      $checkKeys(
        json,
        allowedKeys: const [
          'rarity_odds',
          'cost',
          'attunement',
          'unscaled',
          'parked',
        ],
      );
      final val = _BlessingRules(
        rarityOdds: $checkedConvert(
          'rarity_odds',
          (v) => (v as Map<String, dynamic>).map(
            (k, e) => MapEntry(k, (e as num).toDouble()),
          ),
        ),
        cost: $checkedConvert('cost', (v) => Map<String, int>.from(v as Map)),
        attunement: $checkedConvert(
          'attunement',
          (v) => Attunement.fromJson(v as Map<String, dynamic>),
        ),
        unscaled: $checkedConvert(
          'unscaled',
          (v) => (v as List<dynamic>).map((e) => e as String).toList(),
        ),
        parked: $checkedConvert(
          'parked',
          (v) => (v as List<dynamic>).map((e) => e as String).toList(),
        ),
      );
      return val;
    }, fieldKeyMap: const {'rarityOdds': 'rarity_odds'});

Map<String, dynamic> _$BlessingRulesToJson(_BlessingRules instance) =>
    <String, dynamic>{
      'rarity_odds': instance.rarityOdds,
      'cost': instance.cost,
      'attunement': instance.attunement.toJson(),
      'unscaled': instance.unscaled,
      'parked': instance.parked,
    };

_Attunement _$AttunementFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_Attunement',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const ['single', 'hybrid_both', 'tempo_attunes'],
    );
    final val = _Attunement(
      single: $checkedConvert('single', (v) => (v as num).toDouble()),
      hybridBoth: $checkedConvert('hybrid_both', (v) => (v as num).toDouble()),
      tempoAttunes: $checkedConvert('tempo_attunes', (v) => v as bool),
    );
    return val;
  },
  fieldKeyMap: const {
    'hybridBoth': 'hybrid_both',
    'tempoAttunes': 'tempo_attunes',
  },
);

Map<String, dynamic> _$AttunementToJson(_Attunement instance) =>
    <String, dynamic>{
      'single': instance.single,
      'hybrid_both': instance.hybridBoth,
      'tempo_attunes': instance.tempoAttunes,
    };

_PetsFile _$PetsFileFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_PetsFile',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        r'$schema',
        'data_version',
        'source',
        'pets',
        'rules',
        'eggs',
      ],
    );
    final val = _PetsFile(
      schema: $checkedConvert(r'$schema', (v) => v as String),
      dataVersion: $checkedConvert('data_version', (v) => v as String),
      source: $checkedConvert('source', (v) => v as String),
      pets: $checkedConvert(
        'pets',
        (v) => (v as List<dynamic>)
            .map((e) => PetDef.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      rules: $checkedConvert(
        'rules',
        (v) => PetRules.fromJson(v as Map<String, dynamic>),
      ),
      eggs: $checkedConvert(
        'eggs',
        (v) => (v as Map<String, dynamic>).map(
          (k, e) => MapEntry(k, EggDef.fromJson(e as Map<String, dynamic>)),
        ),
      ),
    );
    return val;
  },
  fieldKeyMap: const {'schema': r'$schema', 'dataVersion': 'data_version'},
);

Map<String, dynamic> _$PetsFileToJson(_PetsFile instance) => <String, dynamic>{
  r'$schema': instance.schema,
  'data_version': instance.dataVersion,
  'source': instance.source,
  'pets': instance.pets.map((e) => e.toJson()).toList(),
  'rules': instance.rules.toJson(),
  'eggs': instance.eggs.map((k, e) => MapEntry(k, e.toJson())),
};

_PetDef _$PetDefFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_PetDef',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'id',
        'name_key',
        'sprite',
        'shiny_sprite',
        'skill_name_key',
        'tier',
        'element',
        'myth',
        'passive',
        'active',
        'vfx',
      ],
    );
    final val = _PetDef(
      id: $checkedConvert('id', (v) => v as String),
      nameKey: $checkedConvert('name_key', (v) => v as String),
      sprite: $checkedConvert('sprite', (v) => v as String),
      shinySprite: $checkedConvert('shiny_sprite', (v) => v as String),
      skillNameKey: $checkedConvert('skill_name_key', (v) => v as String),
      tier: $checkedConvert('tier', (v) => (v as num).toInt()),
      element: $checkedConvert('element', (v) => v as String),
      myth: $checkedConvert('myth', (v) => v as String),
      passive: $checkedConvert(
        'passive',
        (v) => Effect.fromJson(v as Map<String, dynamic>),
      ),
      active: $checkedConvert(
        'active',
        (v) => (v as List<dynamic>)
            .map((e) => Effect.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      vfx: $checkedConvert('vfx', (v) => v as String),
    );
    return val;
  },
  fieldKeyMap: const {
    'nameKey': 'name_key',
    'shinySprite': 'shiny_sprite',
    'skillNameKey': 'skill_name_key',
  },
);

Map<String, dynamic> _$PetDefToJson(_PetDef instance) => <String, dynamic>{
  'id': instance.id,
  'name_key': instance.nameKey,
  'sprite': instance.sprite,
  'shiny_sprite': instance.shinySprite,
  'skill_name_key': instance.skillNameKey,
  'tier': instance.tier,
  'element': instance.element,
  'myth': instance.myth,
  'passive': instance.passive.toJson(),
  'active': instance.active.map((e) => e.toJson()).toList(),
  'vfx': instance.vfx,
};

_PetRules _$PetRulesFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_PetRules',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      allowedKeys: const [
        'level_max',
        'level_scale_at_max',
        'ascension_mult',
        'shiny_mult',
        'first_cast_s',
        'cooldown_s',
        'can_crit',
        'storage_slots',
      ],
    );
    final val = _PetRules(
      levelMax: $checkedConvert('level_max', (v) => (v as num).toInt()),
      levelScaleAtMax: $checkedConvert(
        'level_scale_at_max',
        (v) => (v as num).toDouble(),
      ),
      ascensionMult: $checkedConvert(
        'ascension_mult',
        (v) => (v as Map<String, dynamic>).map(
          (k, e) => MapEntry(int.parse(k), (e as num).toDouble()),
        ),
      ),
      shinyMult: $checkedConvert('shiny_mult', (v) => (v as num).toDouble()),
      firstCastS: $checkedConvert('first_cast_s', (v) => v as num),
      cooldownS: $checkedConvert('cooldown_s', (v) => v as num),
      canCrit: $checkedConvert('can_crit', (v) => v as bool),
      storageSlots: $checkedConvert('storage_slots', (v) => (v as num).toInt()),
    );
    return val;
  },
  fieldKeyMap: const {
    'levelMax': 'level_max',
    'levelScaleAtMax': 'level_scale_at_max',
    'ascensionMult': 'ascension_mult',
    'shinyMult': 'shiny_mult',
    'firstCastS': 'first_cast_s',
    'cooldownS': 'cooldown_s',
    'canCrit': 'can_crit',
    'storageSlots': 'storage_slots',
  },
);

Map<String, dynamic> _$PetRulesToJson(_PetRules instance) => <String, dynamic>{
  'level_max': instance.levelMax,
  'level_scale_at_max': instance.levelScaleAtMax,
  'ascension_mult': instance.ascensionMult.map(
    (k, e) => MapEntry(k.toString(), e),
  ),
  'shiny_mult': instance.shinyMult,
  'first_cast_s': instance.firstCastS,
  'cooldown_s': instance.cooldownS,
  'can_crit': instance.canCrit,
  'storage_slots': instance.storageSlots,
};

_EggDef _$EggDefFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_EggDef', json, ($checkedConvert) {
      $checkKeys(json, allowedKeys: const ['chapter', 'pets', 'shiny_chance']);
      final val = _EggDef(
        chapter: $checkedConvert('chapter', (v) => (v as num).toInt()),
        pets: $checkedConvert(
          'pets',
          (v) => (v as Map<String, dynamic>).map(
            (k, e) => MapEntry(k, (e as num).toDouble()),
          ),
        ),
        shinyChance: $checkedConvert(
          'shiny_chance',
          (v) => (v as num).toDouble(),
        ),
      );
      return val;
    }, fieldKeyMap: const {'shinyChance': 'shiny_chance'});

Map<String, dynamic> _$EggDefToJson(_EggDef instance) => <String, dynamic>{
  'chapter': instance.chapter,
  'pets': instance.pets,
  'shiny_chance': instance.shinyChance,
};

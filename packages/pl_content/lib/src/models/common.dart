// Shared shapes used by several data files: the effect language (C3 §6),
// reward grants and unlock rules.
import 'package:freezed_annotation/freezed_annotation.dart';

part 'common.freezed.dart';
part 'common.g.dart';

/// Effect types, C3 §6.2. An unknown type fails the load: new types need a
/// release (C3 §8).
@JsonEnum(fieldRename: FieldRename.snake)
enum EffectType {
  damage,
  damageIgnoreDef,
  damageIgnoreShield,
  chain,
  multiHit,
  splash,
  overflow,
  repeatHit,
  heal,
  healFromDamage,
  shield,
  taunt,
  stun,
  freeze,
  petrify,
  silence,
  slow,
  burn,
  poison,
  mark,
  status,
  buff,
  debuff,
  dispelBuffs,
  cleanse,
  energy,
  energySet,
  energyStart,
  execute,
  revive,
  surviveLethal,
  summon,
  spawn,
  passiveStat,
  everyN,
  blockControl,
  immune,
  exposeBackRow,
  scripted,
}

Object? _readNoExpiry(Map<dynamic, dynamic> json, String _) =>
    json.containsKey('s') && json['s'] == null;

/// One effect object, C3 §6.1. Units of each field are fixed by C3 §3:
/// `pct` in percent points, `s` in simulation seconds.
@freezed
abstract class Effect with _$Effect {
  const Effect._();

  const factory Effect({
    required EffectType type,
    String? target,
    num? pct,
    String? stat,
    num? s,

    /// True when the data writes `"s": null`: the effect lasts until removed
    /// (no expiry), unlike an absent `s`, which takes the type's default.
    @JsonKey(name: 'no_expiry', readValue: _readNoExpiry, includeToJson: false)
    @Default(false)
    bool noExpiry,
    int? n,
    EffectCondition? condition,
    String? source,
    String? trigger,
    int? maxStacks,
    String? scope,
    num? chance,
    String? action,
    Effect? effect,
    String? handler,
    String? textKey,
    Map<String, dynamic>? params,
    List<String>? statuses,
    String? enemy,
    String? oncePer,
    String? per,
    num? bossS,
    num? bossPct,
    num? cooldownPerTargetS,
    bool? scales,
    bool? whileHolderAlive,
    bool? cleansable,
    String? status,
    String? atkSource,
    num? ignore,
    num? hp,
    String? unit,
    num? statPct,
    int? maxAlive,
  }) = _Effect;

  factory Effect.fromJson(Map<String, dynamic> json) => _$EffectFromJson(json);
}

/// Effect conditions, C3 §6.1.
@freezed
abstract class EffectCondition with _$EffectCondition {
  const factory EffectCondition({
    double? selfHpBelow,
    double? selfHpAbove,
    double? targetHpBelow,
    List<String>? targetStatusAny,
    String? attackerIs,
    PerAlly? perAlly,
    num? maxPct,
    bool? firstUltInWave,
    bool? targetDies,
    bool? whileAlive,
  }) = _EffectCondition;

  factory EffectCondition.fromJson(Map<String, dynamic> json) =>
      _$EffectConditionFromJson(json);
}

@freezed
abstract class PerAlly with _$PerAlly {
  const factory PerAlly({String? row, AllyMatch? anyOf}) = _PerAlly;

  factory PerAlly.fromJson(Map<String, dynamic> json) =>
      _$PerAllyFromJson(json);
}

@freezed
abstract class AllyMatch with _$AllyMatch {
  const factory AllyMatch({String? pantheon, String? role}) = _AllyMatch;

  factory AllyMatch.fromJson(Map<String, dynamic> json) =>
      _$AllyMatchFromJson(json);
}

/// Passive trigger (`skill.trigger`), C3 §6.4.
@freezed
abstract class SkillTrigger with _$SkillTrigger {
  const factory SkillTrigger({
    required String on,
    String? oncePer,
    num? s,
    double? threshold,
  }) = _SkillTrigger;

  factory SkillTrigger.fromJson(Map<String, dynamic> json) =>
      _$SkillTriggerFromJson(json);
}

/// A reward or product grant: `{item, n}` plus the extras some items carry.
@freezed
abstract class Grant with _$Grant {
  const factory Grant({
    required String item,
    int? n,
    String? id,
    bool? shiny,
    int? season,
    int? days,
    int? tier,
    String? pool,
    bool? paidOrigin,
    bool? countsTowardCap,
  }) = _Grant;

  factory Grant.fromJson(Map<String, dynamic> json) => _$GrantFromJson(json);
}

/// An unlock rule: `"tutorial"` or an object whose conditions must all hold
/// (C3 §1, `unlocks.json`).
@immutable
class UnlockRule {
  const UnlockRule({
    this.tutorial = false,
    this.level,
    this.chapterCleared,
    this.chapterReached,
    this.chapter,
    this.act,
    this.accountAgeDays,
    this.googleLinked,
  });

  final bool tutorial;
  final int? level;
  final int? chapterCleared;
  final int? chapterReached;
  final int? chapter;
  final int? act;
  final int? accountAgeDays;
  final bool? googleLinked;

  static const _keys = {
    'level',
    'chapter_cleared',
    'chapter_reached',
    'chapter',
    'act',
    'account_age_days',
    'google_linked',
  };

  factory UnlockRule.fromJson(Object? json) {
    if (json == 'tutorial') return const UnlockRule(tutorial: true);
    if (json is! Map) {
      throw FormatException(
        'unlock rule must be "tutorial" or an object',
        json,
      );
    }
    final unknown = json.keys.where((k) => !_keys.contains(k)).toList();
    if (unknown.isNotEmpty) {
      throw FormatException('unknown unlock keys $unknown', json);
    }
    return UnlockRule(
      level: json['level'] as int?,
      chapterCleared: json['chapter_cleared'] as int?,
      chapterReached: json['chapter_reached'] as int?,
      chapter: json['chapter'] as int?,
      act: json['act'] as int?,
      accountAgeDays: json['account_age_days'] as int?,
      googleLinked: json['google_linked'] as bool?,
    );
  }

  Object toJson() {
    if (tutorial) return 'tutorial';
    return {
      'level': ?level,
      'chapter_cleared': ?chapterCleared,
      'chapter_reached': ?chapterReached,
      'chapter': ?chapter,
      'act': ?act,
      'account_age_days': ?accountAgeDays,
      'google_linked': ?googleLinked,
    };
  }

  @override
  bool operator ==(Object other) =>
      other is UnlockRule &&
      other.tutorial == tutorial &&
      other.level == level &&
      other.chapterCleared == chapterCleared &&
      other.chapterReached == chapterReached &&
      other.chapter == chapter &&
      other.act == act &&
      other.accountAgeDays == accountAgeDays &&
      other.googleLinked == googleLinked;

  @override
  int get hashCode => Object.hash(
    tutorial,
    level,
    chapterCleared,
    chapterReached,
    chapter,
    act,
    accountAgeDays,
    googleLinked,
  );
}

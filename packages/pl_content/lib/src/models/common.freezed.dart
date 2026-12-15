// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'common.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Effect {

 EffectType get type; String? get target; num? get pct; String? get stat; num? get s;/// True when the data writes `"s": null`: the effect lasts until removed
/// (no expiry), unlike an absent `s`, which takes the type's default.
@JsonKey(name: 'no_expiry', readValue: _readNoExpiry, includeToJson: false) bool get noExpiry; int? get n; EffectCondition? get condition; String? get source; String? get trigger; int? get maxStacks; String? get scope; num? get chance; String? get action; Effect? get effect; String? get handler; String? get textKey; Map<String, dynamic>? get params; List<String>? get statuses; String? get enemy; String? get oncePer; String? get per; num? get bossS; num? get bossPct; num? get cooldownPerTargetS; bool? get scales; bool? get whileHolderAlive; bool? get cleansable; String? get status; String? get atkSource; num? get ignore; num? get hp; String? get unit; num? get statPct; int? get maxAlive;
/// Create a copy of Effect
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EffectCopyWith<Effect> get copyWith => _$EffectCopyWithImpl<Effect>(this as Effect, _$identity);

  /// Serializes this Effect to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Effect;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Effect&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.target, _this.target) || other.target == _this.target)&&(identical(other.pct, _this.pct) || other.pct == _this.pct)&&(identical(other.stat, _this.stat) || other.stat == _this.stat)&&(identical(other.s, _this.s) || other.s == _this.s)&&(identical(other.noExpiry, _this.noExpiry) || other.noExpiry == _this.noExpiry)&&(identical(other.n, _this.n) || other.n == _this.n)&&(identical(other.condition, _this.condition) || other.condition == _this.condition)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.trigger, _this.trigger) || other.trigger == _this.trigger)&&(identical(other.maxStacks, _this.maxStacks) || other.maxStacks == _this.maxStacks)&&(identical(other.scope, _this.scope) || other.scope == _this.scope)&&(identical(other.chance, _this.chance) || other.chance == _this.chance)&&(identical(other.action, _this.action) || other.action == _this.action)&&(identical(other.effect, _this.effect) || other.effect == _this.effect)&&(identical(other.handler, _this.handler) || other.handler == _this.handler)&&(identical(other.textKey, _this.textKey) || other.textKey == _this.textKey)&&const DeepCollectionEquality().equals(other.params, _this.params)&&const DeepCollectionEquality().equals(other.statuses, _this.statuses)&&(identical(other.enemy, _this.enemy) || other.enemy == _this.enemy)&&(identical(other.oncePer, _this.oncePer) || other.oncePer == _this.oncePer)&&(identical(other.per, _this.per) || other.per == _this.per)&&(identical(other.bossS, _this.bossS) || other.bossS == _this.bossS)&&(identical(other.bossPct, _this.bossPct) || other.bossPct == _this.bossPct)&&(identical(other.cooldownPerTargetS, _this.cooldownPerTargetS) || other.cooldownPerTargetS == _this.cooldownPerTargetS)&&(identical(other.scales, _this.scales) || other.scales == _this.scales)&&(identical(other.whileHolderAlive, _this.whileHolderAlive) || other.whileHolderAlive == _this.whileHolderAlive)&&(identical(other.cleansable, _this.cleansable) || other.cleansable == _this.cleansable)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.atkSource, _this.atkSource) || other.atkSource == _this.atkSource)&&(identical(other.ignore, _this.ignore) || other.ignore == _this.ignore)&&(identical(other.hp, _this.hp) || other.hp == _this.hp)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.statPct, _this.statPct) || other.statPct == _this.statPct)&&(identical(other.maxAlive, _this.maxAlive) || other.maxAlive == _this.maxAlive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Effect;
  return Object.hashAll([runtimeType,_this.type,_this.target,_this.pct,_this.stat,_this.s,_this.noExpiry,_this.n,_this.condition,_this.source,_this.trigger,_this.maxStacks,_this.scope,_this.chance,_this.action,_this.effect,_this.handler,_this.textKey,const DeepCollectionEquality().hash(_this.params),const DeepCollectionEquality().hash(_this.statuses),_this.enemy,_this.oncePer,_this.per,_this.bossS,_this.bossPct,_this.cooldownPerTargetS,_this.scales,_this.whileHolderAlive,_this.cleansable,_this.status,_this.atkSource,_this.ignore,_this.hp,_this.unit,_this.statPct,_this.maxAlive]);
}

@override
String toString() {
  final _this = this as Effect;
  return 'Effect(type: ${_this.type}, target: ${_this.target}, pct: ${_this.pct}, stat: ${_this.stat}, s: ${_this.s}, noExpiry: ${_this.noExpiry}, n: ${_this.n}, condition: ${_this.condition}, source: ${_this.source}, trigger: ${_this.trigger}, maxStacks: ${_this.maxStacks}, scope: ${_this.scope}, chance: ${_this.chance}, action: ${_this.action}, effect: ${_this.effect}, handler: ${_this.handler}, textKey: ${_this.textKey}, params: ${_this.params}, statuses: ${_this.statuses}, enemy: ${_this.enemy}, oncePer: ${_this.oncePer}, per: ${_this.per}, bossS: ${_this.bossS}, bossPct: ${_this.bossPct}, cooldownPerTargetS: ${_this.cooldownPerTargetS}, scales: ${_this.scales}, whileHolderAlive: ${_this.whileHolderAlive}, cleansable: ${_this.cleansable}, status: ${_this.status}, atkSource: ${_this.atkSource}, ignore: ${_this.ignore}, hp: ${_this.hp}, unit: ${_this.unit}, statPct: ${_this.statPct}, maxAlive: ${_this.maxAlive})';
}


}

/// @nodoc
abstract mixin class $EffectCopyWith<$Res>  {
  factory $EffectCopyWith(Effect value, $Res Function(Effect) _then) = _$EffectCopyWithImpl;
@useResult
$Res call({
 EffectType type, String? target, num? pct, String? stat, num? s,@JsonKey(name: 'no_expiry', readValue: _readNoExpiry, includeToJson: false) bool noExpiry, int? n, EffectCondition? condition, String? source, String? trigger, int? maxStacks, String? scope, num? chance, String? action, Effect? effect, String? handler, String? textKey, Map<String, dynamic>? params, List<String>? statuses, String? enemy, String? oncePer, String? per, num? bossS, num? bossPct, num? cooldownPerTargetS, bool? scales, bool? whileHolderAlive, bool? cleansable, String? status, String? atkSource, num? ignore, num? hp, String? unit, num? statPct, int? maxAlive
});


$EffectConditionCopyWith<$Res>? get condition;$EffectCopyWith<$Res>? get effect;

}
/// @nodoc
class _$EffectCopyWithImpl<$Res>
    implements $EffectCopyWith<$Res> {
  _$EffectCopyWithImpl(this._self, this._then);

  final Effect _self;
  final $Res Function(Effect) _then;

/// Create a copy of Effect
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? target = freezed,Object? pct = freezed,Object? stat = freezed,Object? s = freezed,Object? noExpiry = null,Object? n = freezed,Object? condition = freezed,Object? source = freezed,Object? trigger = freezed,Object? maxStacks = freezed,Object? scope = freezed,Object? chance = freezed,Object? action = freezed,Object? effect = freezed,Object? handler = freezed,Object? textKey = freezed,Object? params = freezed,Object? statuses = freezed,Object? enemy = freezed,Object? oncePer = freezed,Object? per = freezed,Object? bossS = freezed,Object? bossPct = freezed,Object? cooldownPerTargetS = freezed,Object? scales = freezed,Object? whileHolderAlive = freezed,Object? cleansable = freezed,Object? status = freezed,Object? atkSource = freezed,Object? ignore = freezed,Object? hp = freezed,Object? unit = freezed,Object? statPct = freezed,Object? maxAlive = freezed,}) {
  return _then(Effect(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as EffectType,target: freezed == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as String?,pct: freezed == pct ? _self.pct : pct // ignore: cast_nullable_to_non_nullable
as num?,stat: freezed == stat ? _self.stat : stat // ignore: cast_nullable_to_non_nullable
as String?,s: freezed == s ? _self.s : s // ignore: cast_nullable_to_non_nullable
as num?,noExpiry: null == noExpiry ? _self.noExpiry : noExpiry // ignore: cast_nullable_to_non_nullable
as bool,n: freezed == n ? _self.n : n // ignore: cast_nullable_to_non_nullable
as int?,condition: freezed == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as EffectCondition?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,trigger: freezed == trigger ? _self.trigger : trigger // ignore: cast_nullable_to_non_nullable
as String?,maxStacks: freezed == maxStacks ? _self.maxStacks : maxStacks // ignore: cast_nullable_to_non_nullable
as int?,scope: freezed == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as String?,chance: freezed == chance ? _self.chance : chance // ignore: cast_nullable_to_non_nullable
as num?,action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String?,effect: freezed == effect ? _self.effect : effect // ignore: cast_nullable_to_non_nullable
as Effect?,handler: freezed == handler ? _self.handler : handler // ignore: cast_nullable_to_non_nullable
as String?,textKey: freezed == textKey ? _self.textKey : textKey // ignore: cast_nullable_to_non_nullable
as String?,params: freezed == params ? _self.params : params // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,statuses: freezed == statuses ? _self.statuses : statuses // ignore: cast_nullable_to_non_nullable
as List<String>?,enemy: freezed == enemy ? _self.enemy : enemy // ignore: cast_nullable_to_non_nullable
as String?,oncePer: freezed == oncePer ? _self.oncePer : oncePer // ignore: cast_nullable_to_non_nullable
as String?,per: freezed == per ? _self.per : per // ignore: cast_nullable_to_non_nullable
as String?,bossS: freezed == bossS ? _self.bossS : bossS // ignore: cast_nullable_to_non_nullable
as num?,bossPct: freezed == bossPct ? _self.bossPct : bossPct // ignore: cast_nullable_to_non_nullable
as num?,cooldownPerTargetS: freezed == cooldownPerTargetS ? _self.cooldownPerTargetS : cooldownPerTargetS // ignore: cast_nullable_to_non_nullable
as num?,scales: freezed == scales ? _self.scales : scales // ignore: cast_nullable_to_non_nullable
as bool?,whileHolderAlive: freezed == whileHolderAlive ? _self.whileHolderAlive : whileHolderAlive // ignore: cast_nullable_to_non_nullable
as bool?,cleansable: freezed == cleansable ? _self.cleansable : cleansable // ignore: cast_nullable_to_non_nullable
as bool?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,atkSource: freezed == atkSource ? _self.atkSource : atkSource // ignore: cast_nullable_to_non_nullable
as String?,ignore: freezed == ignore ? _self.ignore : ignore // ignore: cast_nullable_to_non_nullable
as num?,hp: freezed == hp ? _self.hp : hp // ignore: cast_nullable_to_non_nullable
as num?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,statPct: freezed == statPct ? _self.statPct : statPct // ignore: cast_nullable_to_non_nullable
as num?,maxAlive: freezed == maxAlive ? _self.maxAlive : maxAlive // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of Effect
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EffectConditionCopyWith<$Res>? get condition {
    if (_self.condition == null) {
    return null;
  }

  return $EffectConditionCopyWith<$Res>(_self.condition!, (value) {
    return _then(_self.copyWith(condition: value));
  });
}/// Create a copy of Effect
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EffectCopyWith<$Res>? get effect {
    if (_self.effect == null) {
    return null;
  }

  return $EffectCopyWith<$Res>(_self.effect!, (value) {
    return _then(_self.copyWith(effect: value));
  });
}
}


/// Adds pattern-matching-related methods to [Effect].
extension EffectPatterns on Effect {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Effect value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Effect() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Effect value)  $default,){
final _that = this;
switch (_that) {
case _Effect():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Effect value)?  $default,){
final _that = this;
switch (_that) {
case _Effect() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EffectType type,  String? target,  num? pct,  String? stat,  num? s, @JsonKey(name: 'no_expiry', readValue: _readNoExpiry, includeToJson: false)  bool noExpiry,  int? n,  EffectCondition? condition,  String? source,  String? trigger,  int? maxStacks,  String? scope,  num? chance,  String? action,  Effect? effect,  String? handler,  String? textKey,  Map<String, dynamic>? params,  List<String>? statuses,  String? enemy,  String? oncePer,  String? per,  num? bossS,  num? bossPct,  num? cooldownPerTargetS,  bool? scales,  bool? whileHolderAlive,  bool? cleansable,  String? status,  String? atkSource,  num? ignore,  num? hp,  String? unit,  num? statPct,  int? maxAlive)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Effect() when $default != null:
return $default(_that.type,_that.target,_that.pct,_that.stat,_that.s,_that.noExpiry,_that.n,_that.condition,_that.source,_that.trigger,_that.maxStacks,_that.scope,_that.chance,_that.action,_that.effect,_that.handler,_that.textKey,_that.params,_that.statuses,_that.enemy,_that.oncePer,_that.per,_that.bossS,_that.bossPct,_that.cooldownPerTargetS,_that.scales,_that.whileHolderAlive,_that.cleansable,_that.status,_that.atkSource,_that.ignore,_that.hp,_that.unit,_that.statPct,_that.maxAlive);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EffectType type,  String? target,  num? pct,  String? stat,  num? s, @JsonKey(name: 'no_expiry', readValue: _readNoExpiry, includeToJson: false)  bool noExpiry,  int? n,  EffectCondition? condition,  String? source,  String? trigger,  int? maxStacks,  String? scope,  num? chance,  String? action,  Effect? effect,  String? handler,  String? textKey,  Map<String, dynamic>? params,  List<String>? statuses,  String? enemy,  String? oncePer,  String? per,  num? bossS,  num? bossPct,  num? cooldownPerTargetS,  bool? scales,  bool? whileHolderAlive,  bool? cleansable,  String? status,  String? atkSource,  num? ignore,  num? hp,  String? unit,  num? statPct,  int? maxAlive)  $default,) {final _that = this;
switch (_that) {
case _Effect():
return $default(_that.type,_that.target,_that.pct,_that.stat,_that.s,_that.noExpiry,_that.n,_that.condition,_that.source,_that.trigger,_that.maxStacks,_that.scope,_that.chance,_that.action,_that.effect,_that.handler,_that.textKey,_that.params,_that.statuses,_that.enemy,_that.oncePer,_that.per,_that.bossS,_that.bossPct,_that.cooldownPerTargetS,_that.scales,_that.whileHolderAlive,_that.cleansable,_that.status,_that.atkSource,_that.ignore,_that.hp,_that.unit,_that.statPct,_that.maxAlive);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EffectType type,  String? target,  num? pct,  String? stat,  num? s, @JsonKey(name: 'no_expiry', readValue: _readNoExpiry, includeToJson: false)  bool noExpiry,  int? n,  EffectCondition? condition,  String? source,  String? trigger,  int? maxStacks,  String? scope,  num? chance,  String? action,  Effect? effect,  String? handler,  String? textKey,  Map<String, dynamic>? params,  List<String>? statuses,  String? enemy,  String? oncePer,  String? per,  num? bossS,  num? bossPct,  num? cooldownPerTargetS,  bool? scales,  bool? whileHolderAlive,  bool? cleansable,  String? status,  String? atkSource,  num? ignore,  num? hp,  String? unit,  num? statPct,  int? maxAlive)?  $default,) {final _that = this;
switch (_that) {
case _Effect() when $default != null:
return $default(_that.type,_that.target,_that.pct,_that.stat,_that.s,_that.noExpiry,_that.n,_that.condition,_that.source,_that.trigger,_that.maxStacks,_that.scope,_that.chance,_that.action,_that.effect,_that.handler,_that.textKey,_that.params,_that.statuses,_that.enemy,_that.oncePer,_that.per,_that.bossS,_that.bossPct,_that.cooldownPerTargetS,_that.scales,_that.whileHolderAlive,_that.cleansable,_that.status,_that.atkSource,_that.ignore,_that.hp,_that.unit,_that.statPct,_that.maxAlive);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Effect extends Effect {
  const _Effect({required this.type, this.target, this.pct, this.stat, this.s, @JsonKey(name: 'no_expiry', readValue: _readNoExpiry, includeToJson: false) this.noExpiry = false, this.n, this.condition, this.source, this.trigger, this.maxStacks, this.scope, this.chance, this.action, this.effect, this.handler, this.textKey,  Map<String, dynamic>? params,  List<String>? statuses, this.enemy, this.oncePer, this.per, this.bossS, this.bossPct, this.cooldownPerTargetS, this.scales, this.whileHolderAlive, this.cleansable, this.status, this.atkSource, this.ignore, this.hp, this.unit, this.statPct, this.maxAlive}): _params = params,_statuses = statuses,super._();
  factory _Effect.fromJson(Map<String, dynamic> json) => _$EffectFromJson(json);

@override final  EffectType type;
@override final  String? target;
@override final  num? pct;
@override final  String? stat;
@override final  num? s;
/// True when the data writes `"s": null`: the effect lasts until removed
/// (no expiry), unlike an absent `s`, which takes the type's default.
@override@JsonKey(name: 'no_expiry', readValue: _readNoExpiry, includeToJson: false) final  bool noExpiry;
@override final  int? n;
@override final  EffectCondition? condition;
@override final  String? source;
@override final  String? trigger;
@override final  int? maxStacks;
@override final  String? scope;
@override final  num? chance;
@override final  String? action;
@override final  Effect? effect;
@override final  String? handler;
@override final  String? textKey;
 final  Map<String, dynamic>? _params;
@override Map<String, dynamic>? get params {
  final value = _params;
  if (value == null) return null;
  if (_params is EqualUnmodifiableMapView) return _params;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  List<String>? _statuses;
@override List<String>? get statuses {
  final value = _statuses;
  if (value == null) return null;
  if (_statuses is EqualUnmodifiableListView) return _statuses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? enemy;
@override final  String? oncePer;
@override final  String? per;
@override final  num? bossS;
@override final  num? bossPct;
@override final  num? cooldownPerTargetS;
@override final  bool? scales;
@override final  bool? whileHolderAlive;
@override final  bool? cleansable;
@override final  String? status;
@override final  String? atkSource;
@override final  num? ignore;
@override final  num? hp;
@override final  String? unit;
@override final  num? statPct;
@override final  int? maxAlive;

/// Create a copy of Effect
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EffectCopyWith<_Effect> get copyWith => __$EffectCopyWithImpl<_Effect>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EffectToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Effect&&(identical(other.type, type) || other.type == type)&&(identical(other.target, target) || other.target == target)&&(identical(other.pct, pct) || other.pct == pct)&&(identical(other.stat, stat) || other.stat == stat)&&(identical(other.s, s) || other.s == s)&&(identical(other.noExpiry, noExpiry) || other.noExpiry == noExpiry)&&(identical(other.n, n) || other.n == n)&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.source, source) || other.source == source)&&(identical(other.trigger, trigger) || other.trigger == trigger)&&(identical(other.maxStacks, maxStacks) || other.maxStacks == maxStacks)&&(identical(other.scope, scope) || other.scope == scope)&&(identical(other.chance, chance) || other.chance == chance)&&(identical(other.action, action) || other.action == action)&&(identical(other.effect, effect) || other.effect == effect)&&(identical(other.handler, handler) || other.handler == handler)&&(identical(other.textKey, textKey) || other.textKey == textKey)&&const DeepCollectionEquality().equals(other.params, _params)&&const DeepCollectionEquality().equals(other.statuses, _statuses)&&(identical(other.enemy, enemy) || other.enemy == enemy)&&(identical(other.oncePer, oncePer) || other.oncePer == oncePer)&&(identical(other.per, per) || other.per == per)&&(identical(other.bossS, bossS) || other.bossS == bossS)&&(identical(other.bossPct, bossPct) || other.bossPct == bossPct)&&(identical(other.cooldownPerTargetS, cooldownPerTargetS) || other.cooldownPerTargetS == cooldownPerTargetS)&&(identical(other.scales, scales) || other.scales == scales)&&(identical(other.whileHolderAlive, whileHolderAlive) || other.whileHolderAlive == whileHolderAlive)&&(identical(other.cleansable, cleansable) || other.cleansable == cleansable)&&(identical(other.status, status) || other.status == status)&&(identical(other.atkSource, atkSource) || other.atkSource == atkSource)&&(identical(other.ignore, ignore) || other.ignore == ignore)&&(identical(other.hp, hp) || other.hp == hp)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.statPct, statPct) || other.statPct == statPct)&&(identical(other.maxAlive, maxAlive) || other.maxAlive == maxAlive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,type,target,pct,stat,s,noExpiry,n,condition,source,trigger,maxStacks,scope,chance,action,effect,handler,textKey,const DeepCollectionEquality().hash(_params),const DeepCollectionEquality().hash(_statuses),enemy,oncePer,per,bossS,bossPct,cooldownPerTargetS,scales,whileHolderAlive,cleansable,status,atkSource,ignore,hp,unit,statPct,maxAlive]);
}

@override
String toString() {
    return 'Effect(type: $type, target: $target, pct: $pct, stat: $stat, s: $s, noExpiry: $noExpiry, n: $n, condition: $condition, source: $source, trigger: $trigger, maxStacks: $maxStacks, scope: $scope, chance: $chance, action: $action, effect: $effect, handler: $handler, textKey: $textKey, params: $params, statuses: $statuses, enemy: $enemy, oncePer: $oncePer, per: $per, bossS: $bossS, bossPct: $bossPct, cooldownPerTargetS: $cooldownPerTargetS, scales: $scales, whileHolderAlive: $whileHolderAlive, cleansable: $cleansable, status: $status, atkSource: $atkSource, ignore: $ignore, hp: $hp, unit: $unit, statPct: $statPct, maxAlive: $maxAlive)';
}


}

/// @nodoc
abstract mixin class _$EffectCopyWith<$Res> implements $EffectCopyWith<$Res> {
  factory _$EffectCopyWith(_Effect value, $Res Function(_Effect) _then) = __$EffectCopyWithImpl;
@override @useResult
$Res call({
 EffectType type, String? target, num? pct, String? stat, num? s,@JsonKey(name: 'no_expiry', readValue: _readNoExpiry, includeToJson: false) bool noExpiry, int? n, EffectCondition? condition, String? source, String? trigger, int? maxStacks, String? scope, num? chance, String? action, Effect? effect, String? handler, String? textKey, Map<String, dynamic>? params, List<String>? statuses, String? enemy, String? oncePer, String? per, num? bossS, num? bossPct, num? cooldownPerTargetS, bool? scales, bool? whileHolderAlive, bool? cleansable, String? status, String? atkSource, num? ignore, num? hp, String? unit, num? statPct, int? maxAlive
});


@override $EffectConditionCopyWith<$Res>? get condition;@override $EffectCopyWith<$Res>? get effect;

}
/// @nodoc
class __$EffectCopyWithImpl<$Res>
    implements _$EffectCopyWith<$Res> {
  __$EffectCopyWithImpl(this._self, this._then);

  final _Effect _self;
  final $Res Function(_Effect) _then;

/// Create a copy of Effect
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? target = freezed,Object? pct = freezed,Object? stat = freezed,Object? s = freezed,Object? noExpiry = null,Object? n = freezed,Object? condition = freezed,Object? source = freezed,Object? trigger = freezed,Object? maxStacks = freezed,Object? scope = freezed,Object? chance = freezed,Object? action = freezed,Object? effect = freezed,Object? handler = freezed,Object? textKey = freezed,Object? params = freezed,Object? statuses = freezed,Object? enemy = freezed,Object? oncePer = freezed,Object? per = freezed,Object? bossS = freezed,Object? bossPct = freezed,Object? cooldownPerTargetS = freezed,Object? scales = freezed,Object? whileHolderAlive = freezed,Object? cleansable = freezed,Object? status = freezed,Object? atkSource = freezed,Object? ignore = freezed,Object? hp = freezed,Object? unit = freezed,Object? statPct = freezed,Object? maxAlive = freezed,}) {
  return _then(_Effect(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as EffectType,target: freezed == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as String?,pct: freezed == pct ? _self.pct : pct // ignore: cast_nullable_to_non_nullable
as num?,stat: freezed == stat ? _self.stat : stat // ignore: cast_nullable_to_non_nullable
as String?,s: freezed == s ? _self.s : s // ignore: cast_nullable_to_non_nullable
as num?,noExpiry: null == noExpiry ? _self.noExpiry : noExpiry // ignore: cast_nullable_to_non_nullable
as bool,n: freezed == n ? _self.n : n // ignore: cast_nullable_to_non_nullable
as int?,condition: freezed == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as EffectCondition?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,trigger: freezed == trigger ? _self.trigger : trigger // ignore: cast_nullable_to_non_nullable
as String?,maxStacks: freezed == maxStacks ? _self.maxStacks : maxStacks // ignore: cast_nullable_to_non_nullable
as int?,scope: freezed == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as String?,chance: freezed == chance ? _self.chance : chance // ignore: cast_nullable_to_non_nullable
as num?,action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String?,effect: freezed == effect ? _self.effect : effect // ignore: cast_nullable_to_non_nullable
as Effect?,handler: freezed == handler ? _self.handler : handler // ignore: cast_nullable_to_non_nullable
as String?,textKey: freezed == textKey ? _self.textKey : textKey // ignore: cast_nullable_to_non_nullable
as String?,params: freezed == params ? _self._params : params // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,statuses: freezed == statuses ? _self._statuses : statuses // ignore: cast_nullable_to_non_nullable
as List<String>?,enemy: freezed == enemy ? _self.enemy : enemy // ignore: cast_nullable_to_non_nullable
as String?,oncePer: freezed == oncePer ? _self.oncePer : oncePer // ignore: cast_nullable_to_non_nullable
as String?,per: freezed == per ? _self.per : per // ignore: cast_nullable_to_non_nullable
as String?,bossS: freezed == bossS ? _self.bossS : bossS // ignore: cast_nullable_to_non_nullable
as num?,bossPct: freezed == bossPct ? _self.bossPct : bossPct // ignore: cast_nullable_to_non_nullable
as num?,cooldownPerTargetS: freezed == cooldownPerTargetS ? _self.cooldownPerTargetS : cooldownPerTargetS // ignore: cast_nullable_to_non_nullable
as num?,scales: freezed == scales ? _self.scales : scales // ignore: cast_nullable_to_non_nullable
as bool?,whileHolderAlive: freezed == whileHolderAlive ? _self.whileHolderAlive : whileHolderAlive // ignore: cast_nullable_to_non_nullable
as bool?,cleansable: freezed == cleansable ? _self.cleansable : cleansable // ignore: cast_nullable_to_non_nullable
as bool?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,atkSource: freezed == atkSource ? _self.atkSource : atkSource // ignore: cast_nullable_to_non_nullable
as String?,ignore: freezed == ignore ? _self.ignore : ignore // ignore: cast_nullable_to_non_nullable
as num?,hp: freezed == hp ? _self.hp : hp // ignore: cast_nullable_to_non_nullable
as num?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,statPct: freezed == statPct ? _self.statPct : statPct // ignore: cast_nullable_to_non_nullable
as num?,maxAlive: freezed == maxAlive ? _self.maxAlive : maxAlive // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of Effect
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EffectConditionCopyWith<$Res>? get condition {
    if (_self.condition == null) {
    return null;
  }

  return $EffectConditionCopyWith<$Res>(_self.condition!, (value) {
    return _then(_self.copyWith(condition: value));
  });
}/// Create a copy of Effect
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EffectCopyWith<$Res>? get effect {
    if (_self.effect == null) {
    return null;
  }

  return $EffectCopyWith<$Res>(_self.effect!, (value) {
    return _then(_self.copyWith(effect: value));
  });
}
}


/// @nodoc
mixin _$EffectCondition {

 double? get selfHpBelow; double? get selfHpAbove; double? get targetHpBelow; List<String>? get targetStatusAny; String? get attackerIs; PerAlly? get perAlly; num? get maxPct; bool? get firstUltInWave; bool? get targetDies; bool? get whileAlive;
/// Create a copy of EffectCondition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EffectConditionCopyWith<EffectCondition> get copyWith => _$EffectConditionCopyWithImpl<EffectCondition>(this as EffectCondition, _$identity);

  /// Serializes this EffectCondition to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EffectCondition;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EffectCondition&&(identical(other.selfHpBelow, _this.selfHpBelow) || other.selfHpBelow == _this.selfHpBelow)&&(identical(other.selfHpAbove, _this.selfHpAbove) || other.selfHpAbove == _this.selfHpAbove)&&(identical(other.targetHpBelow, _this.targetHpBelow) || other.targetHpBelow == _this.targetHpBelow)&&const DeepCollectionEquality().equals(other.targetStatusAny, _this.targetStatusAny)&&(identical(other.attackerIs, _this.attackerIs) || other.attackerIs == _this.attackerIs)&&(identical(other.perAlly, _this.perAlly) || other.perAlly == _this.perAlly)&&(identical(other.maxPct, _this.maxPct) || other.maxPct == _this.maxPct)&&(identical(other.firstUltInWave, _this.firstUltInWave) || other.firstUltInWave == _this.firstUltInWave)&&(identical(other.targetDies, _this.targetDies) || other.targetDies == _this.targetDies)&&(identical(other.whileAlive, _this.whileAlive) || other.whileAlive == _this.whileAlive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EffectCondition;
  return Object.hash(runtimeType,_this.selfHpBelow,_this.selfHpAbove,_this.targetHpBelow,const DeepCollectionEquality().hash(_this.targetStatusAny),_this.attackerIs,_this.perAlly,_this.maxPct,_this.firstUltInWave,_this.targetDies,_this.whileAlive);
}

@override
String toString() {
  final _this = this as EffectCondition;
  return 'EffectCondition(selfHpBelow: ${_this.selfHpBelow}, selfHpAbove: ${_this.selfHpAbove}, targetHpBelow: ${_this.targetHpBelow}, targetStatusAny: ${_this.targetStatusAny}, attackerIs: ${_this.attackerIs}, perAlly: ${_this.perAlly}, maxPct: ${_this.maxPct}, firstUltInWave: ${_this.firstUltInWave}, targetDies: ${_this.targetDies}, whileAlive: ${_this.whileAlive})';
}


}

/// @nodoc
abstract mixin class $EffectConditionCopyWith<$Res>  {
  factory $EffectConditionCopyWith(EffectCondition value, $Res Function(EffectCondition) _then) = _$EffectConditionCopyWithImpl;
@useResult
$Res call({
 double? selfHpBelow, double? selfHpAbove, double? targetHpBelow, List<String>? targetStatusAny, String? attackerIs, PerAlly? perAlly, num? maxPct, bool? firstUltInWave, bool? targetDies, bool? whileAlive
});


$PerAllyCopyWith<$Res>? get perAlly;

}
/// @nodoc
class _$EffectConditionCopyWithImpl<$Res>
    implements $EffectConditionCopyWith<$Res> {
  _$EffectConditionCopyWithImpl(this._self, this._then);

  final EffectCondition _self;
  final $Res Function(EffectCondition) _then;

/// Create a copy of EffectCondition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? selfHpBelow = freezed,Object? selfHpAbove = freezed,Object? targetHpBelow = freezed,Object? targetStatusAny = freezed,Object? attackerIs = freezed,Object? perAlly = freezed,Object? maxPct = freezed,Object? firstUltInWave = freezed,Object? targetDies = freezed,Object? whileAlive = freezed,}) {
  return _then(EffectCondition(
selfHpBelow: freezed == selfHpBelow ? _self.selfHpBelow : selfHpBelow // ignore: cast_nullable_to_non_nullable
as double?,selfHpAbove: freezed == selfHpAbove ? _self.selfHpAbove : selfHpAbove // ignore: cast_nullable_to_non_nullable
as double?,targetHpBelow: freezed == targetHpBelow ? _self.targetHpBelow : targetHpBelow // ignore: cast_nullable_to_non_nullable
as double?,targetStatusAny: freezed == targetStatusAny ? _self.targetStatusAny : targetStatusAny // ignore: cast_nullable_to_non_nullable
as List<String>?,attackerIs: freezed == attackerIs ? _self.attackerIs : attackerIs // ignore: cast_nullable_to_non_nullable
as String?,perAlly: freezed == perAlly ? _self.perAlly : perAlly // ignore: cast_nullable_to_non_nullable
as PerAlly?,maxPct: freezed == maxPct ? _self.maxPct : maxPct // ignore: cast_nullable_to_non_nullable
as num?,firstUltInWave: freezed == firstUltInWave ? _self.firstUltInWave : firstUltInWave // ignore: cast_nullable_to_non_nullable
as bool?,targetDies: freezed == targetDies ? _self.targetDies : targetDies // ignore: cast_nullable_to_non_nullable
as bool?,whileAlive: freezed == whileAlive ? _self.whileAlive : whileAlive // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}
/// Create a copy of EffectCondition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PerAllyCopyWith<$Res>? get perAlly {
    if (_self.perAlly == null) {
    return null;
  }

  return $PerAllyCopyWith<$Res>(_self.perAlly!, (value) {
    return _then(_self.copyWith(perAlly: value));
  });
}
}


/// Adds pattern-matching-related methods to [EffectCondition].
extension EffectConditionPatterns on EffectCondition {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EffectCondition value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EffectCondition() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EffectCondition value)  $default,){
final _that = this;
switch (_that) {
case _EffectCondition():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EffectCondition value)?  $default,){
final _that = this;
switch (_that) {
case _EffectCondition() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double? selfHpBelow,  double? selfHpAbove,  double? targetHpBelow,  List<String>? targetStatusAny,  String? attackerIs,  PerAlly? perAlly,  num? maxPct,  bool? firstUltInWave,  bool? targetDies,  bool? whileAlive)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EffectCondition() when $default != null:
return $default(_that.selfHpBelow,_that.selfHpAbove,_that.targetHpBelow,_that.targetStatusAny,_that.attackerIs,_that.perAlly,_that.maxPct,_that.firstUltInWave,_that.targetDies,_that.whileAlive);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double? selfHpBelow,  double? selfHpAbove,  double? targetHpBelow,  List<String>? targetStatusAny,  String? attackerIs,  PerAlly? perAlly,  num? maxPct,  bool? firstUltInWave,  bool? targetDies,  bool? whileAlive)  $default,) {final _that = this;
switch (_that) {
case _EffectCondition():
return $default(_that.selfHpBelow,_that.selfHpAbove,_that.targetHpBelow,_that.targetStatusAny,_that.attackerIs,_that.perAlly,_that.maxPct,_that.firstUltInWave,_that.targetDies,_that.whileAlive);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double? selfHpBelow,  double? selfHpAbove,  double? targetHpBelow,  List<String>? targetStatusAny,  String? attackerIs,  PerAlly? perAlly,  num? maxPct,  bool? firstUltInWave,  bool? targetDies,  bool? whileAlive)?  $default,) {final _that = this;
switch (_that) {
case _EffectCondition() when $default != null:
return $default(_that.selfHpBelow,_that.selfHpAbove,_that.targetHpBelow,_that.targetStatusAny,_that.attackerIs,_that.perAlly,_that.maxPct,_that.firstUltInWave,_that.targetDies,_that.whileAlive);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EffectCondition implements EffectCondition {
  const _EffectCondition({this.selfHpBelow, this.selfHpAbove, this.targetHpBelow,  List<String>? targetStatusAny, this.attackerIs, this.perAlly, this.maxPct, this.firstUltInWave, this.targetDies, this.whileAlive}): _targetStatusAny = targetStatusAny;
  factory _EffectCondition.fromJson(Map<String, dynamic> json) => _$EffectConditionFromJson(json);

@override final  double? selfHpBelow;
@override final  double? selfHpAbove;
@override final  double? targetHpBelow;
 final  List<String>? _targetStatusAny;
@override List<String>? get targetStatusAny {
  final value = _targetStatusAny;
  if (value == null) return null;
  if (_targetStatusAny is EqualUnmodifiableListView) return _targetStatusAny;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? attackerIs;
@override final  PerAlly? perAlly;
@override final  num? maxPct;
@override final  bool? firstUltInWave;
@override final  bool? targetDies;
@override final  bool? whileAlive;

/// Create a copy of EffectCondition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EffectConditionCopyWith<_EffectCondition> get copyWith => __$EffectConditionCopyWithImpl<_EffectCondition>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EffectConditionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EffectCondition&&(identical(other.selfHpBelow, selfHpBelow) || other.selfHpBelow == selfHpBelow)&&(identical(other.selfHpAbove, selfHpAbove) || other.selfHpAbove == selfHpAbove)&&(identical(other.targetHpBelow, targetHpBelow) || other.targetHpBelow == targetHpBelow)&&const DeepCollectionEquality().equals(other.targetStatusAny, _targetStatusAny)&&(identical(other.attackerIs, attackerIs) || other.attackerIs == attackerIs)&&(identical(other.perAlly, perAlly) || other.perAlly == perAlly)&&(identical(other.maxPct, maxPct) || other.maxPct == maxPct)&&(identical(other.firstUltInWave, firstUltInWave) || other.firstUltInWave == firstUltInWave)&&(identical(other.targetDies, targetDies) || other.targetDies == targetDies)&&(identical(other.whileAlive, whileAlive) || other.whileAlive == whileAlive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,selfHpBelow,selfHpAbove,targetHpBelow,const DeepCollectionEquality().hash(_targetStatusAny),attackerIs,perAlly,maxPct,firstUltInWave,targetDies,whileAlive);
}

@override
String toString() {
    return 'EffectCondition(selfHpBelow: $selfHpBelow, selfHpAbove: $selfHpAbove, targetHpBelow: $targetHpBelow, targetStatusAny: $targetStatusAny, attackerIs: $attackerIs, perAlly: $perAlly, maxPct: $maxPct, firstUltInWave: $firstUltInWave, targetDies: $targetDies, whileAlive: $whileAlive)';
}


}

/// @nodoc
abstract mixin class _$EffectConditionCopyWith<$Res> implements $EffectConditionCopyWith<$Res> {
  factory _$EffectConditionCopyWith(_EffectCondition value, $Res Function(_EffectCondition) _then) = __$EffectConditionCopyWithImpl;
@override @useResult
$Res call({
 double? selfHpBelow, double? selfHpAbove, double? targetHpBelow, List<String>? targetStatusAny, String? attackerIs, PerAlly? perAlly, num? maxPct, bool? firstUltInWave, bool? targetDies, bool? whileAlive
});


@override $PerAllyCopyWith<$Res>? get perAlly;

}
/// @nodoc
class __$EffectConditionCopyWithImpl<$Res>
    implements _$EffectConditionCopyWith<$Res> {
  __$EffectConditionCopyWithImpl(this._self, this._then);

  final _EffectCondition _self;
  final $Res Function(_EffectCondition) _then;

/// Create a copy of EffectCondition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? selfHpBelow = freezed,Object? selfHpAbove = freezed,Object? targetHpBelow = freezed,Object? targetStatusAny = freezed,Object? attackerIs = freezed,Object? perAlly = freezed,Object? maxPct = freezed,Object? firstUltInWave = freezed,Object? targetDies = freezed,Object? whileAlive = freezed,}) {
  return _then(_EffectCondition(
selfHpBelow: freezed == selfHpBelow ? _self.selfHpBelow : selfHpBelow // ignore: cast_nullable_to_non_nullable
as double?,selfHpAbove: freezed == selfHpAbove ? _self.selfHpAbove : selfHpAbove // ignore: cast_nullable_to_non_nullable
as double?,targetHpBelow: freezed == targetHpBelow ? _self.targetHpBelow : targetHpBelow // ignore: cast_nullable_to_non_nullable
as double?,targetStatusAny: freezed == targetStatusAny ? _self._targetStatusAny : targetStatusAny // ignore: cast_nullable_to_non_nullable
as List<String>?,attackerIs: freezed == attackerIs ? _self.attackerIs : attackerIs // ignore: cast_nullable_to_non_nullable
as String?,perAlly: freezed == perAlly ? _self.perAlly : perAlly // ignore: cast_nullable_to_non_nullable
as PerAlly?,maxPct: freezed == maxPct ? _self.maxPct : maxPct // ignore: cast_nullable_to_non_nullable
as num?,firstUltInWave: freezed == firstUltInWave ? _self.firstUltInWave : firstUltInWave // ignore: cast_nullable_to_non_nullable
as bool?,targetDies: freezed == targetDies ? _self.targetDies : targetDies // ignore: cast_nullable_to_non_nullable
as bool?,whileAlive: freezed == whileAlive ? _self.whileAlive : whileAlive // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

/// Create a copy of EffectCondition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PerAllyCopyWith<$Res>? get perAlly {
    if (_self.perAlly == null) {
    return null;
  }

  return $PerAllyCopyWith<$Res>(_self.perAlly!, (value) {
    return _then(_self.copyWith(perAlly: value));
  });
}
}


/// @nodoc
mixin _$PerAlly {

 String? get row; AllyMatch? get anyOf;
/// Create a copy of PerAlly
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PerAllyCopyWith<PerAlly> get copyWith => _$PerAllyCopyWithImpl<PerAlly>(this as PerAlly, _$identity);

  /// Serializes this PerAlly to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PerAlly;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PerAlly&&(identical(other.row, _this.row) || other.row == _this.row)&&(identical(other.anyOf, _this.anyOf) || other.anyOf == _this.anyOf));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PerAlly;
  return Object.hash(runtimeType,_this.row,_this.anyOf);
}

@override
String toString() {
  final _this = this as PerAlly;
  return 'PerAlly(row: ${_this.row}, anyOf: ${_this.anyOf})';
}


}

/// @nodoc
abstract mixin class $PerAllyCopyWith<$Res>  {
  factory $PerAllyCopyWith(PerAlly value, $Res Function(PerAlly) _then) = _$PerAllyCopyWithImpl;
@useResult
$Res call({
 String? row, AllyMatch? anyOf
});


$AllyMatchCopyWith<$Res>? get anyOf;

}
/// @nodoc
class _$PerAllyCopyWithImpl<$Res>
    implements $PerAllyCopyWith<$Res> {
  _$PerAllyCopyWithImpl(this._self, this._then);

  final PerAlly _self;
  final $Res Function(PerAlly) _then;

/// Create a copy of PerAlly
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? row = freezed,Object? anyOf = freezed,}) {
  return _then(PerAlly(
row: freezed == row ? _self.row : row // ignore: cast_nullable_to_non_nullable
as String?,anyOf: freezed == anyOf ? _self.anyOf : anyOf // ignore: cast_nullable_to_non_nullable
as AllyMatch?,
  ));
}
/// Create a copy of PerAlly
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AllyMatchCopyWith<$Res>? get anyOf {
    if (_self.anyOf == null) {
    return null;
  }

  return $AllyMatchCopyWith<$Res>(_self.anyOf!, (value) {
    return _then(_self.copyWith(anyOf: value));
  });
}
}


/// Adds pattern-matching-related methods to [PerAlly].
extension PerAllyPatterns on PerAlly {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PerAlly value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PerAlly() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PerAlly value)  $default,){
final _that = this;
switch (_that) {
case _PerAlly():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PerAlly value)?  $default,){
final _that = this;
switch (_that) {
case _PerAlly() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? row,  AllyMatch? anyOf)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PerAlly() when $default != null:
return $default(_that.row,_that.anyOf);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? row,  AllyMatch? anyOf)  $default,) {final _that = this;
switch (_that) {
case _PerAlly():
return $default(_that.row,_that.anyOf);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? row,  AllyMatch? anyOf)?  $default,) {final _that = this;
switch (_that) {
case _PerAlly() when $default != null:
return $default(_that.row,_that.anyOf);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PerAlly implements PerAlly {
  const _PerAlly({this.row, this.anyOf});
  factory _PerAlly.fromJson(Map<String, dynamic> json) => _$PerAllyFromJson(json);

@override final  String? row;
@override final  AllyMatch? anyOf;

/// Create a copy of PerAlly
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PerAllyCopyWith<_PerAlly> get copyWith => __$PerAllyCopyWithImpl<_PerAlly>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PerAllyToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PerAlly&&(identical(other.row, row) || other.row == row)&&(identical(other.anyOf, anyOf) || other.anyOf == anyOf));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,row,anyOf);
}

@override
String toString() {
    return 'PerAlly(row: $row, anyOf: $anyOf)';
}


}

/// @nodoc
abstract mixin class _$PerAllyCopyWith<$Res> implements $PerAllyCopyWith<$Res> {
  factory _$PerAllyCopyWith(_PerAlly value, $Res Function(_PerAlly) _then) = __$PerAllyCopyWithImpl;
@override @useResult
$Res call({
 String? row, AllyMatch? anyOf
});


@override $AllyMatchCopyWith<$Res>? get anyOf;

}
/// @nodoc
class __$PerAllyCopyWithImpl<$Res>
    implements _$PerAllyCopyWith<$Res> {
  __$PerAllyCopyWithImpl(this._self, this._then);

  final _PerAlly _self;
  final $Res Function(_PerAlly) _then;

/// Create a copy of PerAlly
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? row = freezed,Object? anyOf = freezed,}) {
  return _then(_PerAlly(
row: freezed == row ? _self.row : row // ignore: cast_nullable_to_non_nullable
as String?,anyOf: freezed == anyOf ? _self.anyOf : anyOf // ignore: cast_nullable_to_non_nullable
as AllyMatch?,
  ));
}

/// Create a copy of PerAlly
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AllyMatchCopyWith<$Res>? get anyOf {
    if (_self.anyOf == null) {
    return null;
  }

  return $AllyMatchCopyWith<$Res>(_self.anyOf!, (value) {
    return _then(_self.copyWith(anyOf: value));
  });
}
}


/// @nodoc
mixin _$AllyMatch {

 String? get pantheon; String? get role;
/// Create a copy of AllyMatch
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AllyMatchCopyWith<AllyMatch> get copyWith => _$AllyMatchCopyWithImpl<AllyMatch>(this as AllyMatch, _$identity);

  /// Serializes this AllyMatch to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AllyMatch;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AllyMatch&&(identical(other.pantheon, _this.pantheon) || other.pantheon == _this.pantheon)&&(identical(other.role, _this.role) || other.role == _this.role));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AllyMatch;
  return Object.hash(runtimeType,_this.pantheon,_this.role);
}

@override
String toString() {
  final _this = this as AllyMatch;
  return 'AllyMatch(pantheon: ${_this.pantheon}, role: ${_this.role})';
}


}

/// @nodoc
abstract mixin class $AllyMatchCopyWith<$Res>  {
  factory $AllyMatchCopyWith(AllyMatch value, $Res Function(AllyMatch) _then) = _$AllyMatchCopyWithImpl;
@useResult
$Res call({
 String? pantheon, String? role
});




}
/// @nodoc
class _$AllyMatchCopyWithImpl<$Res>
    implements $AllyMatchCopyWith<$Res> {
  _$AllyMatchCopyWithImpl(this._self, this._then);

  final AllyMatch _self;
  final $Res Function(AllyMatch) _then;

/// Create a copy of AllyMatch
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pantheon = freezed,Object? role = freezed,}) {
  return _then(AllyMatch(
pantheon: freezed == pantheon ? _self.pantheon : pantheon // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AllyMatch].
extension AllyMatchPatterns on AllyMatch {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AllyMatch value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AllyMatch() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AllyMatch value)  $default,){
final _that = this;
switch (_that) {
case _AllyMatch():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AllyMatch value)?  $default,){
final _that = this;
switch (_that) {
case _AllyMatch() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? pantheon,  String? role)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AllyMatch() when $default != null:
return $default(_that.pantheon,_that.role);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? pantheon,  String? role)  $default,) {final _that = this;
switch (_that) {
case _AllyMatch():
return $default(_that.pantheon,_that.role);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? pantheon,  String? role)?  $default,) {final _that = this;
switch (_that) {
case _AllyMatch() when $default != null:
return $default(_that.pantheon,_that.role);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AllyMatch implements AllyMatch {
  const _AllyMatch({this.pantheon, this.role});
  factory _AllyMatch.fromJson(Map<String, dynamic> json) => _$AllyMatchFromJson(json);

@override final  String? pantheon;
@override final  String? role;

/// Create a copy of AllyMatch
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AllyMatchCopyWith<_AllyMatch> get copyWith => __$AllyMatchCopyWithImpl<_AllyMatch>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AllyMatchToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AllyMatch&&(identical(other.pantheon, pantheon) || other.pantheon == pantheon)&&(identical(other.role, role) || other.role == role));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,pantheon,role);
}

@override
String toString() {
    return 'AllyMatch(pantheon: $pantheon, role: $role)';
}


}

/// @nodoc
abstract mixin class _$AllyMatchCopyWith<$Res> implements $AllyMatchCopyWith<$Res> {
  factory _$AllyMatchCopyWith(_AllyMatch value, $Res Function(_AllyMatch) _then) = __$AllyMatchCopyWithImpl;
@override @useResult
$Res call({
 String? pantheon, String? role
});




}
/// @nodoc
class __$AllyMatchCopyWithImpl<$Res>
    implements _$AllyMatchCopyWith<$Res> {
  __$AllyMatchCopyWithImpl(this._self, this._then);

  final _AllyMatch _self;
  final $Res Function(_AllyMatch) _then;

/// Create a copy of AllyMatch
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pantheon = freezed,Object? role = freezed,}) {
  return _then(_AllyMatch(
pantheon: freezed == pantheon ? _self.pantheon : pantheon // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$SkillTrigger {

 String get on; String? get oncePer; num? get s; double? get threshold;
/// Create a copy of SkillTrigger
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SkillTriggerCopyWith<SkillTrigger> get copyWith => _$SkillTriggerCopyWithImpl<SkillTrigger>(this as SkillTrigger, _$identity);

  /// Serializes this SkillTrigger to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SkillTrigger;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SkillTrigger&&(identical(other.on, _this.on) || other.on == _this.on)&&(identical(other.oncePer, _this.oncePer) || other.oncePer == _this.oncePer)&&(identical(other.s, _this.s) || other.s == _this.s)&&(identical(other.threshold, _this.threshold) || other.threshold == _this.threshold));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SkillTrigger;
  return Object.hash(runtimeType,_this.on,_this.oncePer,_this.s,_this.threshold);
}

@override
String toString() {
  final _this = this as SkillTrigger;
  return 'SkillTrigger(on: ${_this.on}, oncePer: ${_this.oncePer}, s: ${_this.s}, threshold: ${_this.threshold})';
}


}

/// @nodoc
abstract mixin class $SkillTriggerCopyWith<$Res>  {
  factory $SkillTriggerCopyWith(SkillTrigger value, $Res Function(SkillTrigger) _then) = _$SkillTriggerCopyWithImpl;
@useResult
$Res call({
 String on, String? oncePer, num? s, double? threshold
});




}
/// @nodoc
class _$SkillTriggerCopyWithImpl<$Res>
    implements $SkillTriggerCopyWith<$Res> {
  _$SkillTriggerCopyWithImpl(this._self, this._then);

  final SkillTrigger _self;
  final $Res Function(SkillTrigger) _then;

/// Create a copy of SkillTrigger
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? on = null,Object? oncePer = freezed,Object? s = freezed,Object? threshold = freezed,}) {
  return _then(SkillTrigger(
on: null == on ? _self.on : on // ignore: cast_nullable_to_non_nullable
as String,oncePer: freezed == oncePer ? _self.oncePer : oncePer // ignore: cast_nullable_to_non_nullable
as String?,s: freezed == s ? _self.s : s // ignore: cast_nullable_to_non_nullable
as num?,threshold: freezed == threshold ? _self.threshold : threshold // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [SkillTrigger].
extension SkillTriggerPatterns on SkillTrigger {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SkillTrigger value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SkillTrigger() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SkillTrigger value)  $default,){
final _that = this;
switch (_that) {
case _SkillTrigger():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SkillTrigger value)?  $default,){
final _that = this;
switch (_that) {
case _SkillTrigger() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String on,  String? oncePer,  num? s,  double? threshold)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SkillTrigger() when $default != null:
return $default(_that.on,_that.oncePer,_that.s,_that.threshold);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String on,  String? oncePer,  num? s,  double? threshold)  $default,) {final _that = this;
switch (_that) {
case _SkillTrigger():
return $default(_that.on,_that.oncePer,_that.s,_that.threshold);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String on,  String? oncePer,  num? s,  double? threshold)?  $default,) {final _that = this;
switch (_that) {
case _SkillTrigger() when $default != null:
return $default(_that.on,_that.oncePer,_that.s,_that.threshold);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SkillTrigger implements SkillTrigger {
  const _SkillTrigger({required this.on, this.oncePer, this.s, this.threshold});
  factory _SkillTrigger.fromJson(Map<String, dynamic> json) => _$SkillTriggerFromJson(json);

@override final  String on;
@override final  String? oncePer;
@override final  num? s;
@override final  double? threshold;

/// Create a copy of SkillTrigger
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SkillTriggerCopyWith<_SkillTrigger> get copyWith => __$SkillTriggerCopyWithImpl<_SkillTrigger>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SkillTriggerToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SkillTrigger&&(identical(other.on, on) || other.on == on)&&(identical(other.oncePer, oncePer) || other.oncePer == oncePer)&&(identical(other.s, s) || other.s == s)&&(identical(other.threshold, threshold) || other.threshold == threshold));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,on,oncePer,s,threshold);
}

@override
String toString() {
    return 'SkillTrigger(on: $on, oncePer: $oncePer, s: $s, threshold: $threshold)';
}


}

/// @nodoc
abstract mixin class _$SkillTriggerCopyWith<$Res> implements $SkillTriggerCopyWith<$Res> {
  factory _$SkillTriggerCopyWith(_SkillTrigger value, $Res Function(_SkillTrigger) _then) = __$SkillTriggerCopyWithImpl;
@override @useResult
$Res call({
 String on, String? oncePer, num? s, double? threshold
});




}
/// @nodoc
class __$SkillTriggerCopyWithImpl<$Res>
    implements _$SkillTriggerCopyWith<$Res> {
  __$SkillTriggerCopyWithImpl(this._self, this._then);

  final _SkillTrigger _self;
  final $Res Function(_SkillTrigger) _then;

/// Create a copy of SkillTrigger
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? on = null,Object? oncePer = freezed,Object? s = freezed,Object? threshold = freezed,}) {
  return _then(_SkillTrigger(
on: null == on ? _self.on : on // ignore: cast_nullable_to_non_nullable
as String,oncePer: freezed == oncePer ? _self.oncePer : oncePer // ignore: cast_nullable_to_non_nullable
as String?,s: freezed == s ? _self.s : s // ignore: cast_nullable_to_non_nullable
as num?,threshold: freezed == threshold ? _self.threshold : threshold // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$Grant {

 String get item; int? get n; String? get id; bool? get shiny; int? get season; int? get days; int? get tier; String? get pool; bool? get paidOrigin; bool? get countsTowardCap;
/// Create a copy of Grant
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GrantCopyWith<Grant> get copyWith => _$GrantCopyWithImpl<Grant>(this as Grant, _$identity);

  /// Serializes this Grant to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Grant;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Grant&&(identical(other.item, _this.item) || other.item == _this.item)&&(identical(other.n, _this.n) || other.n == _this.n)&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.shiny, _this.shiny) || other.shiny == _this.shiny)&&(identical(other.season, _this.season) || other.season == _this.season)&&(identical(other.days, _this.days) || other.days == _this.days)&&(identical(other.tier, _this.tier) || other.tier == _this.tier)&&(identical(other.pool, _this.pool) || other.pool == _this.pool)&&(identical(other.paidOrigin, _this.paidOrigin) || other.paidOrigin == _this.paidOrigin)&&(identical(other.countsTowardCap, _this.countsTowardCap) || other.countsTowardCap == _this.countsTowardCap));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Grant;
  return Object.hash(runtimeType,_this.item,_this.n,_this.id,_this.shiny,_this.season,_this.days,_this.tier,_this.pool,_this.paidOrigin,_this.countsTowardCap);
}

@override
String toString() {
  final _this = this as Grant;
  return 'Grant(item: ${_this.item}, n: ${_this.n}, id: ${_this.id}, shiny: ${_this.shiny}, season: ${_this.season}, days: ${_this.days}, tier: ${_this.tier}, pool: ${_this.pool}, paidOrigin: ${_this.paidOrigin}, countsTowardCap: ${_this.countsTowardCap})';
}


}

/// @nodoc
abstract mixin class $GrantCopyWith<$Res>  {
  factory $GrantCopyWith(Grant value, $Res Function(Grant) _then) = _$GrantCopyWithImpl;
@useResult
$Res call({
 String item, int? n, String? id, bool? shiny, int? season, int? days, int? tier, String? pool, bool? paidOrigin, bool? countsTowardCap
});




}
/// @nodoc
class _$GrantCopyWithImpl<$Res>
    implements $GrantCopyWith<$Res> {
  _$GrantCopyWithImpl(this._self, this._then);

  final Grant _self;
  final $Res Function(Grant) _then;

/// Create a copy of Grant
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? item = null,Object? n = freezed,Object? id = freezed,Object? shiny = freezed,Object? season = freezed,Object? days = freezed,Object? tier = freezed,Object? pool = freezed,Object? paidOrigin = freezed,Object? countsTowardCap = freezed,}) {
  return _then(Grant(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as String,n: freezed == n ? _self.n : n // ignore: cast_nullable_to_non_nullable
as int?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,shiny: freezed == shiny ? _self.shiny : shiny // ignore: cast_nullable_to_non_nullable
as bool?,season: freezed == season ? _self.season : season // ignore: cast_nullable_to_non_nullable
as int?,days: freezed == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int?,tier: freezed == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as int?,pool: freezed == pool ? _self.pool : pool // ignore: cast_nullable_to_non_nullable
as String?,paidOrigin: freezed == paidOrigin ? _self.paidOrigin : paidOrigin // ignore: cast_nullable_to_non_nullable
as bool?,countsTowardCap: freezed == countsTowardCap ? _self.countsTowardCap : countsTowardCap // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [Grant].
extension GrantPatterns on Grant {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Grant value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Grant() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Grant value)  $default,){
final _that = this;
switch (_that) {
case _Grant():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Grant value)?  $default,){
final _that = this;
switch (_that) {
case _Grant() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String item,  int? n,  String? id,  bool? shiny,  int? season,  int? days,  int? tier,  String? pool,  bool? paidOrigin,  bool? countsTowardCap)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Grant() when $default != null:
return $default(_that.item,_that.n,_that.id,_that.shiny,_that.season,_that.days,_that.tier,_that.pool,_that.paidOrigin,_that.countsTowardCap);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String item,  int? n,  String? id,  bool? shiny,  int? season,  int? days,  int? tier,  String? pool,  bool? paidOrigin,  bool? countsTowardCap)  $default,) {final _that = this;
switch (_that) {
case _Grant():
return $default(_that.item,_that.n,_that.id,_that.shiny,_that.season,_that.days,_that.tier,_that.pool,_that.paidOrigin,_that.countsTowardCap);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String item,  int? n,  String? id,  bool? shiny,  int? season,  int? days,  int? tier,  String? pool,  bool? paidOrigin,  bool? countsTowardCap)?  $default,) {final _that = this;
switch (_that) {
case _Grant() when $default != null:
return $default(_that.item,_that.n,_that.id,_that.shiny,_that.season,_that.days,_that.tier,_that.pool,_that.paidOrigin,_that.countsTowardCap);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Grant implements Grant {
  const _Grant({required this.item, this.n, this.id, this.shiny, this.season, this.days, this.tier, this.pool, this.paidOrigin, this.countsTowardCap});
  factory _Grant.fromJson(Map<String, dynamic> json) => _$GrantFromJson(json);

@override final  String item;
@override final  int? n;
@override final  String? id;
@override final  bool? shiny;
@override final  int? season;
@override final  int? days;
@override final  int? tier;
@override final  String? pool;
@override final  bool? paidOrigin;
@override final  bool? countsTowardCap;

/// Create a copy of Grant
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GrantCopyWith<_Grant> get copyWith => __$GrantCopyWithImpl<_Grant>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GrantToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Grant&&(identical(other.item, item) || other.item == item)&&(identical(other.n, n) || other.n == n)&&(identical(other.id, id) || other.id == id)&&(identical(other.shiny, shiny) || other.shiny == shiny)&&(identical(other.season, season) || other.season == season)&&(identical(other.days, days) || other.days == days)&&(identical(other.tier, tier) || other.tier == tier)&&(identical(other.pool, pool) || other.pool == pool)&&(identical(other.paidOrigin, paidOrigin) || other.paidOrigin == paidOrigin)&&(identical(other.countsTowardCap, countsTowardCap) || other.countsTowardCap == countsTowardCap));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,item,n,id,shiny,season,days,tier,pool,paidOrigin,countsTowardCap);
}

@override
String toString() {
    return 'Grant(item: $item, n: $n, id: $id, shiny: $shiny, season: $season, days: $days, tier: $tier, pool: $pool, paidOrigin: $paidOrigin, countsTowardCap: $countsTowardCap)';
}


}

/// @nodoc
abstract mixin class _$GrantCopyWith<$Res> implements $GrantCopyWith<$Res> {
  factory _$GrantCopyWith(_Grant value, $Res Function(_Grant) _then) = __$GrantCopyWithImpl;
@override @useResult
$Res call({
 String item, int? n, String? id, bool? shiny, int? season, int? days, int? tier, String? pool, bool? paidOrigin, bool? countsTowardCap
});




}
/// @nodoc
class __$GrantCopyWithImpl<$Res>
    implements _$GrantCopyWith<$Res> {
  __$GrantCopyWithImpl(this._self, this._then);

  final _Grant _self;
  final $Res Function(_Grant) _then;

/// Create a copy of Grant
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? item = null,Object? n = freezed,Object? id = freezed,Object? shiny = freezed,Object? season = freezed,Object? days = freezed,Object? tier = freezed,Object? pool = freezed,Object? paidOrigin = freezed,Object? countsTowardCap = freezed,}) {
  return _then(_Grant(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as String,n: freezed == n ? _self.n : n // ignore: cast_nullable_to_non_nullable
as int?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,shiny: freezed == shiny ? _self.shiny : shiny // ignore: cast_nullable_to_non_nullable
as bool?,season: freezed == season ? _self.season : season // ignore: cast_nullable_to_non_nullable
as int?,days: freezed == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int?,tier: freezed == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as int?,pool: freezed == pool ? _self.pool : pool // ignore: cast_nullable_to_non_nullable
as String?,paidOrigin: freezed == paidOrigin ? _self.paidOrigin : paidOrigin // ignore: cast_nullable_to_non_nullable
as bool?,countsTowardCap: freezed == countsTowardCap ? _self.countsTowardCap : countsTowardCap // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on

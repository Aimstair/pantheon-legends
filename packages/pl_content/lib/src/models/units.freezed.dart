// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'units.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UnitsFile {

@JsonKey(name: r'$schema') String get schema; String get dataVersion; String get source; List<UnitDef> get units; Map<String, MinionDef> get minions;
/// Create a copy of UnitsFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnitsFileCopyWith<UnitsFile> get copyWith => _$UnitsFileCopyWithImpl<UnitsFile>(this as UnitsFile, _$identity);

  /// Serializes this UnitsFile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UnitsFile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UnitsFile&&(identical(other.schema, _this.schema) || other.schema == _this.schema)&&(identical(other.dataVersion, _this.dataVersion) || other.dataVersion == _this.dataVersion)&&(identical(other.source, _this.source) || other.source == _this.source)&&const DeepCollectionEquality().equals(other.units, _this.units)&&const DeepCollectionEquality().equals(other.minions, _this.minions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UnitsFile;
  return Object.hash(runtimeType,_this.schema,_this.dataVersion,_this.source,const DeepCollectionEquality().hash(_this.units),const DeepCollectionEquality().hash(_this.minions));
}

@override
String toString() {
  final _this = this as UnitsFile;
  return 'UnitsFile(schema: ${_this.schema}, dataVersion: ${_this.dataVersion}, source: ${_this.source}, units: ${_this.units}, minions: ${_this.minions})';
}


}

/// @nodoc
abstract mixin class $UnitsFileCopyWith<$Res>  {
  factory $UnitsFileCopyWith(UnitsFile value, $Res Function(UnitsFile) _then) = _$UnitsFileCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: r'$schema') String schema, String dataVersion, String source, List<UnitDef> units, Map<String, MinionDef> minions
});




}
/// @nodoc
class _$UnitsFileCopyWithImpl<$Res>
    implements $UnitsFileCopyWith<$Res> {
  _$UnitsFileCopyWithImpl(this._self, this._then);

  final UnitsFile _self;
  final $Res Function(UnitsFile) _then;

/// Create a copy of UnitsFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schema = null,Object? dataVersion = null,Object? source = null,Object? units = null,Object? minions = null,}) {
  return _then(UnitsFile(
schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,dataVersion: null == dataVersion ? _self.dataVersion : dataVersion // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,units: null == units ? _self.units : units // ignore: cast_nullable_to_non_nullable
as List<UnitDef>,minions: null == minions ? _self.minions : minions // ignore: cast_nullable_to_non_nullable
as Map<String, MinionDef>,
  ));
}

}


/// Adds pattern-matching-related methods to [UnitsFile].
extension UnitsFilePatterns on UnitsFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UnitsFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UnitsFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UnitsFile value)  $default,){
final _that = this;
switch (_that) {
case _UnitsFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UnitsFile value)?  $default,){
final _that = this;
switch (_that) {
case _UnitsFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  List<UnitDef> units,  Map<String, MinionDef> minions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UnitsFile() when $default != null:
return $default(_that.schema,_that.dataVersion,_that.source,_that.units,_that.minions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  List<UnitDef> units,  Map<String, MinionDef> minions)  $default,) {final _that = this;
switch (_that) {
case _UnitsFile():
return $default(_that.schema,_that.dataVersion,_that.source,_that.units,_that.minions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  List<UnitDef> units,  Map<String, MinionDef> minions)?  $default,) {final _that = this;
switch (_that) {
case _UnitsFile() when $default != null:
return $default(_that.schema,_that.dataVersion,_that.source,_that.units,_that.minions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UnitsFile implements UnitsFile {
  const _UnitsFile({@JsonKey(name: r'$schema') required this.schema, required this.dataVersion, required this.source, required  List<UnitDef> units, required  Map<String, MinionDef> minions}): _units = units,_minions = minions;
  factory _UnitsFile.fromJson(Map<String, dynamic> json) => _$UnitsFileFromJson(json);

@override@JsonKey(name: r'$schema') final  String schema;
@override final  String dataVersion;
@override final  String source;
 final  List<UnitDef> _units;
@override List<UnitDef> get units {
  if (_units is EqualUnmodifiableListView) return _units;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_units);
}

 final  Map<String, MinionDef> _minions;
@override Map<String, MinionDef> get minions {
  if (_minions is EqualUnmodifiableMapView) return _minions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_minions);
}


/// Create a copy of UnitsFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnitsFileCopyWith<_UnitsFile> get copyWith => __$UnitsFileCopyWithImpl<_UnitsFile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UnitsFileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnitsFile&&(identical(other.schema, schema) || other.schema == schema)&&(identical(other.dataVersion, dataVersion) || other.dataVersion == dataVersion)&&(identical(other.source, source) || other.source == source)&&const DeepCollectionEquality().equals(other.units, _units)&&const DeepCollectionEquality().equals(other.minions, _minions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,schema,dataVersion,source,const DeepCollectionEquality().hash(_units),const DeepCollectionEquality().hash(_minions));
}

@override
String toString() {
    return 'UnitsFile(schema: $schema, dataVersion: $dataVersion, source: $source, units: $units, minions: $minions)';
}


}

/// @nodoc
abstract mixin class _$UnitsFileCopyWith<$Res> implements $UnitsFileCopyWith<$Res> {
  factory _$UnitsFileCopyWith(_UnitsFile value, $Res Function(_UnitsFile) _then) = __$UnitsFileCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: r'$schema') String schema, String dataVersion, String source, List<UnitDef> units, Map<String, MinionDef> minions
});




}
/// @nodoc
class __$UnitsFileCopyWithImpl<$Res>
    implements _$UnitsFileCopyWith<$Res> {
  __$UnitsFileCopyWithImpl(this._self, this._then);

  final _UnitsFile _self;
  final $Res Function(_UnitsFile) _then;

/// Create a copy of UnitsFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schema = null,Object? dataVersion = null,Object? source = null,Object? units = null,Object? minions = null,}) {
  return _then(_UnitsFile(
schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,dataVersion: null == dataVersion ? _self.dataVersion : dataVersion // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,units: null == units ? _self._units : units // ignore: cast_nullable_to_non_nullable
as List<UnitDef>,minions: null == minions ? _self._minions : minions // ignore: cast_nullable_to_non_nullable
as Map<String, MinionDef>,
  ));
}


}


/// @nodoc
mixin _$UnitDef {

 String get id; String get nameKey; String get pantheon; int get tier;/// 1–2 roles; the first is primary.
 List<String> get roles; String get element;/// stat → fraction (±0.15); `crit_points` and `crit_dmg_points` are flat
/// points added to the template.
 Map<String, double> get tweak; String get pool; UnitSkills get skills; String? get line; bool get summonable; bool get evolved; String? get evolvesTo; String? get evolvedFrom; UnitArt get art; String? get tradableWhen; String? get event; UnitCutscene? get cutscene; UnitUnlock? get unlock; int? get season;
/// Create a copy of UnitDef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnitDefCopyWith<UnitDef> get copyWith => _$UnitDefCopyWithImpl<UnitDef>(this as UnitDef, _$identity);

  /// Serializes this UnitDef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UnitDef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UnitDef&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nameKey, _this.nameKey) || other.nameKey == _this.nameKey)&&(identical(other.pantheon, _this.pantheon) || other.pantheon == _this.pantheon)&&(identical(other.tier, _this.tier) || other.tier == _this.tier)&&const DeepCollectionEquality().equals(other.roles, _this.roles)&&(identical(other.element, _this.element) || other.element == _this.element)&&const DeepCollectionEquality().equals(other.tweak, _this.tweak)&&(identical(other.pool, _this.pool) || other.pool == _this.pool)&&(identical(other.skills, _this.skills) || other.skills == _this.skills)&&(identical(other.line, _this.line) || other.line == _this.line)&&(identical(other.summonable, _this.summonable) || other.summonable == _this.summonable)&&(identical(other.evolved, _this.evolved) || other.evolved == _this.evolved)&&(identical(other.evolvesTo, _this.evolvesTo) || other.evolvesTo == _this.evolvesTo)&&(identical(other.evolvedFrom, _this.evolvedFrom) || other.evolvedFrom == _this.evolvedFrom)&&(identical(other.art, _this.art) || other.art == _this.art)&&(identical(other.tradableWhen, _this.tradableWhen) || other.tradableWhen == _this.tradableWhen)&&(identical(other.event, _this.event) || other.event == _this.event)&&(identical(other.cutscene, _this.cutscene) || other.cutscene == _this.cutscene)&&(identical(other.unlock, _this.unlock) || other.unlock == _this.unlock)&&(identical(other.season, _this.season) || other.season == _this.season));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UnitDef;
  return Object.hashAll([runtimeType,_this.id,_this.nameKey,_this.pantheon,_this.tier,const DeepCollectionEquality().hash(_this.roles),_this.element,const DeepCollectionEquality().hash(_this.tweak),_this.pool,_this.skills,_this.line,_this.summonable,_this.evolved,_this.evolvesTo,_this.evolvedFrom,_this.art,_this.tradableWhen,_this.event,_this.cutscene,_this.unlock,_this.season]);
}

@override
String toString() {
  final _this = this as UnitDef;
  return 'UnitDef(id: ${_this.id}, nameKey: ${_this.nameKey}, pantheon: ${_this.pantheon}, tier: ${_this.tier}, roles: ${_this.roles}, element: ${_this.element}, tweak: ${_this.tweak}, pool: ${_this.pool}, skills: ${_this.skills}, line: ${_this.line}, summonable: ${_this.summonable}, evolved: ${_this.evolved}, evolvesTo: ${_this.evolvesTo}, evolvedFrom: ${_this.evolvedFrom}, art: ${_this.art}, tradableWhen: ${_this.tradableWhen}, event: ${_this.event}, cutscene: ${_this.cutscene}, unlock: ${_this.unlock}, season: ${_this.season})';
}


}

/// @nodoc
abstract mixin class $UnitDefCopyWith<$Res>  {
  factory $UnitDefCopyWith(UnitDef value, $Res Function(UnitDef) _then) = _$UnitDefCopyWithImpl;
@useResult
$Res call({
 String id, String nameKey, String pantheon, int tier, List<String> roles, String element, Map<String, double> tweak, String pool, UnitSkills skills, String? line, bool summonable, bool evolved, String? evolvesTo, String? evolvedFrom, UnitArt art, String? tradableWhen, String? event, UnitCutscene? cutscene, UnitUnlock? unlock, int? season
});


$UnitSkillsCopyWith<$Res> get skills;$UnitArtCopyWith<$Res> get art;$UnitCutsceneCopyWith<$Res>? get cutscene;$UnitUnlockCopyWith<$Res>? get unlock;

}
/// @nodoc
class _$UnitDefCopyWithImpl<$Res>
    implements $UnitDefCopyWith<$Res> {
  _$UnitDefCopyWithImpl(this._self, this._then);

  final UnitDef _self;
  final $Res Function(UnitDef) _then;

/// Create a copy of UnitDef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nameKey = null,Object? pantheon = null,Object? tier = null,Object? roles = null,Object? element = null,Object? tweak = null,Object? pool = null,Object? skills = null,Object? line = freezed,Object? summonable = null,Object? evolved = null,Object? evolvesTo = freezed,Object? evolvedFrom = freezed,Object? art = null,Object? tradableWhen = freezed,Object? event = freezed,Object? cutscene = freezed,Object? unlock = freezed,Object? season = freezed,}) {
  return _then(UnitDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameKey: null == nameKey ? _self.nameKey : nameKey // ignore: cast_nullable_to_non_nullable
as String,pantheon: null == pantheon ? _self.pantheon : pantheon // ignore: cast_nullable_to_non_nullable
as String,tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as int,roles: null == roles ? _self.roles : roles // ignore: cast_nullable_to_non_nullable
as List<String>,element: null == element ? _self.element : element // ignore: cast_nullable_to_non_nullable
as String,tweak: null == tweak ? _self.tweak : tweak // ignore: cast_nullable_to_non_nullable
as Map<String, double>,pool: null == pool ? _self.pool : pool // ignore: cast_nullable_to_non_nullable
as String,skills: null == skills ? _self.skills : skills // ignore: cast_nullable_to_non_nullable
as UnitSkills,line: freezed == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as String?,summonable: null == summonable ? _self.summonable : summonable // ignore: cast_nullable_to_non_nullable
as bool,evolved: null == evolved ? _self.evolved : evolved // ignore: cast_nullable_to_non_nullable
as bool,evolvesTo: freezed == evolvesTo ? _self.evolvesTo : evolvesTo // ignore: cast_nullable_to_non_nullable
as String?,evolvedFrom: freezed == evolvedFrom ? _self.evolvedFrom : evolvedFrom // ignore: cast_nullable_to_non_nullable
as String?,art: null == art ? _self.art : art // ignore: cast_nullable_to_non_nullable
as UnitArt,tradableWhen: freezed == tradableWhen ? _self.tradableWhen : tradableWhen // ignore: cast_nullable_to_non_nullable
as String?,event: freezed == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as String?,cutscene: freezed == cutscene ? _self.cutscene : cutscene // ignore: cast_nullable_to_non_nullable
as UnitCutscene?,unlock: freezed == unlock ? _self.unlock : unlock // ignore: cast_nullable_to_non_nullable
as UnitUnlock?,season: freezed == season ? _self.season : season // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of UnitDef
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UnitSkillsCopyWith<$Res> get skills {
  
  return $UnitSkillsCopyWith<$Res>(_self.skills, (value) {
    return _then(_self.copyWith(skills: value));
  });
}/// Create a copy of UnitDef
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UnitArtCopyWith<$Res> get art {
  
  return $UnitArtCopyWith<$Res>(_self.art, (value) {
    return _then(_self.copyWith(art: value));
  });
}/// Create a copy of UnitDef
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UnitCutsceneCopyWith<$Res>? get cutscene {
    if (_self.cutscene == null) {
    return null;
  }

  return $UnitCutsceneCopyWith<$Res>(_self.cutscene!, (value) {
    return _then(_self.copyWith(cutscene: value));
  });
}/// Create a copy of UnitDef
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UnitUnlockCopyWith<$Res>? get unlock {
    if (_self.unlock == null) {
    return null;
  }

  return $UnitUnlockCopyWith<$Res>(_self.unlock!, (value) {
    return _then(_self.copyWith(unlock: value));
  });
}
}


/// Adds pattern-matching-related methods to [UnitDef].
extension UnitDefPatterns on UnitDef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UnitDef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UnitDef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UnitDef value)  $default,){
final _that = this;
switch (_that) {
case _UnitDef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UnitDef value)?  $default,){
final _that = this;
switch (_that) {
case _UnitDef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String nameKey,  String pantheon,  int tier,  List<String> roles,  String element,  Map<String, double> tweak,  String pool,  UnitSkills skills,  String? line,  bool summonable,  bool evolved,  String? evolvesTo,  String? evolvedFrom,  UnitArt art,  String? tradableWhen,  String? event,  UnitCutscene? cutscene,  UnitUnlock? unlock,  int? season)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UnitDef() when $default != null:
return $default(_that.id,_that.nameKey,_that.pantheon,_that.tier,_that.roles,_that.element,_that.tweak,_that.pool,_that.skills,_that.line,_that.summonable,_that.evolved,_that.evolvesTo,_that.evolvedFrom,_that.art,_that.tradableWhen,_that.event,_that.cutscene,_that.unlock,_that.season);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String nameKey,  String pantheon,  int tier,  List<String> roles,  String element,  Map<String, double> tweak,  String pool,  UnitSkills skills,  String? line,  bool summonable,  bool evolved,  String? evolvesTo,  String? evolvedFrom,  UnitArt art,  String? tradableWhen,  String? event,  UnitCutscene? cutscene,  UnitUnlock? unlock,  int? season)  $default,) {final _that = this;
switch (_that) {
case _UnitDef():
return $default(_that.id,_that.nameKey,_that.pantheon,_that.tier,_that.roles,_that.element,_that.tweak,_that.pool,_that.skills,_that.line,_that.summonable,_that.evolved,_that.evolvesTo,_that.evolvedFrom,_that.art,_that.tradableWhen,_that.event,_that.cutscene,_that.unlock,_that.season);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String nameKey,  String pantheon,  int tier,  List<String> roles,  String element,  Map<String, double> tweak,  String pool,  UnitSkills skills,  String? line,  bool summonable,  bool evolved,  String? evolvesTo,  String? evolvedFrom,  UnitArt art,  String? tradableWhen,  String? event,  UnitCutscene? cutscene,  UnitUnlock? unlock,  int? season)?  $default,) {final _that = this;
switch (_that) {
case _UnitDef() when $default != null:
return $default(_that.id,_that.nameKey,_that.pantheon,_that.tier,_that.roles,_that.element,_that.tweak,_that.pool,_that.skills,_that.line,_that.summonable,_that.evolved,_that.evolvesTo,_that.evolvedFrom,_that.art,_that.tradableWhen,_that.event,_that.cutscene,_that.unlock,_that.season);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UnitDef extends UnitDef {
  const _UnitDef({required this.id, required this.nameKey, required this.pantheon, required this.tier, required  List<String> roles, required this.element, required  Map<String, double> tweak, required this.pool, required this.skills, this.line, required this.summonable, required this.evolved, this.evolvesTo, this.evolvedFrom, required this.art, this.tradableWhen, this.event, this.cutscene, this.unlock, this.season}): _roles = roles,_tweak = tweak,super._();
  factory _UnitDef.fromJson(Map<String, dynamic> json) => _$UnitDefFromJson(json);

@override final  String id;
@override final  String nameKey;
@override final  String pantheon;
@override final  int tier;
/// 1–2 roles; the first is primary.
 final  List<String> _roles;
/// 1–2 roles; the first is primary.
@override List<String> get roles {
  if (_roles is EqualUnmodifiableListView) return _roles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_roles);
}

@override final  String element;
/// stat → fraction (±0.15); `crit_points` and `crit_dmg_points` are flat
/// points added to the template.
 final  Map<String, double> _tweak;
/// stat → fraction (±0.15); `crit_points` and `crit_dmg_points` are flat
/// points added to the template.
@override Map<String, double> get tweak {
  if (_tweak is EqualUnmodifiableMapView) return _tweak;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_tweak);
}

@override final  String pool;
@override final  UnitSkills skills;
@override final  String? line;
@override final  bool summonable;
@override final  bool evolved;
@override final  String? evolvesTo;
@override final  String? evolvedFrom;
@override final  UnitArt art;
@override final  String? tradableWhen;
@override final  String? event;
@override final  UnitCutscene? cutscene;
@override final  UnitUnlock? unlock;
@override final  int? season;

/// Create a copy of UnitDef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnitDefCopyWith<_UnitDef> get copyWith => __$UnitDefCopyWithImpl<_UnitDef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UnitDefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnitDef&&(identical(other.id, id) || other.id == id)&&(identical(other.nameKey, nameKey) || other.nameKey == nameKey)&&(identical(other.pantheon, pantheon) || other.pantheon == pantheon)&&(identical(other.tier, tier) || other.tier == tier)&&const DeepCollectionEquality().equals(other.roles, _roles)&&(identical(other.element, element) || other.element == element)&&const DeepCollectionEquality().equals(other.tweak, _tweak)&&(identical(other.pool, pool) || other.pool == pool)&&(identical(other.skills, skills) || other.skills == skills)&&(identical(other.line, line) || other.line == line)&&(identical(other.summonable, summonable) || other.summonable == summonable)&&(identical(other.evolved, evolved) || other.evolved == evolved)&&(identical(other.evolvesTo, evolvesTo) || other.evolvesTo == evolvesTo)&&(identical(other.evolvedFrom, evolvedFrom) || other.evolvedFrom == evolvedFrom)&&(identical(other.art, art) || other.art == art)&&(identical(other.tradableWhen, tradableWhen) || other.tradableWhen == tradableWhen)&&(identical(other.event, event) || other.event == event)&&(identical(other.cutscene, cutscene) || other.cutscene == cutscene)&&(identical(other.unlock, unlock) || other.unlock == unlock)&&(identical(other.season, season) || other.season == season));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,nameKey,pantheon,tier,const DeepCollectionEquality().hash(_roles),element,const DeepCollectionEquality().hash(_tweak),pool,skills,line,summonable,evolved,evolvesTo,evolvedFrom,art,tradableWhen,event,cutscene,unlock,season]);
}

@override
String toString() {
    return 'UnitDef(id: $id, nameKey: $nameKey, pantheon: $pantheon, tier: $tier, roles: $roles, element: $element, tweak: $tweak, pool: $pool, skills: $skills, line: $line, summonable: $summonable, evolved: $evolved, evolvesTo: $evolvesTo, evolvedFrom: $evolvedFrom, art: $art, tradableWhen: $tradableWhen, event: $event, cutscene: $cutscene, unlock: $unlock, season: $season)';
}


}

/// @nodoc
abstract mixin class _$UnitDefCopyWith<$Res> implements $UnitDefCopyWith<$Res> {
  factory _$UnitDefCopyWith(_UnitDef value, $Res Function(_UnitDef) _then) = __$UnitDefCopyWithImpl;
@override @useResult
$Res call({
 String id, String nameKey, String pantheon, int tier, List<String> roles, String element, Map<String, double> tweak, String pool, UnitSkills skills, String? line, bool summonable, bool evolved, String? evolvesTo, String? evolvedFrom, UnitArt art, String? tradableWhen, String? event, UnitCutscene? cutscene, UnitUnlock? unlock, int? season
});


@override $UnitSkillsCopyWith<$Res> get skills;@override $UnitArtCopyWith<$Res> get art;@override $UnitCutsceneCopyWith<$Res>? get cutscene;@override $UnitUnlockCopyWith<$Res>? get unlock;

}
/// @nodoc
class __$UnitDefCopyWithImpl<$Res>
    implements _$UnitDefCopyWith<$Res> {
  __$UnitDefCopyWithImpl(this._self, this._then);

  final _UnitDef _self;
  final $Res Function(_UnitDef) _then;

/// Create a copy of UnitDef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nameKey = null,Object? pantheon = null,Object? tier = null,Object? roles = null,Object? element = null,Object? tweak = null,Object? pool = null,Object? skills = null,Object? line = freezed,Object? summonable = null,Object? evolved = null,Object? evolvesTo = freezed,Object? evolvedFrom = freezed,Object? art = null,Object? tradableWhen = freezed,Object? event = freezed,Object? cutscene = freezed,Object? unlock = freezed,Object? season = freezed,}) {
  return _then(_UnitDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameKey: null == nameKey ? _self.nameKey : nameKey // ignore: cast_nullable_to_non_nullable
as String,pantheon: null == pantheon ? _self.pantheon : pantheon // ignore: cast_nullable_to_non_nullable
as String,tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as int,roles: null == roles ? _self._roles : roles // ignore: cast_nullable_to_non_nullable
as List<String>,element: null == element ? _self.element : element // ignore: cast_nullable_to_non_nullable
as String,tweak: null == tweak ? _self._tweak : tweak // ignore: cast_nullable_to_non_nullable
as Map<String, double>,pool: null == pool ? _self.pool : pool // ignore: cast_nullable_to_non_nullable
as String,skills: null == skills ? _self.skills : skills // ignore: cast_nullable_to_non_nullable
as UnitSkills,line: freezed == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as String?,summonable: null == summonable ? _self.summonable : summonable // ignore: cast_nullable_to_non_nullable
as bool,evolved: null == evolved ? _self.evolved : evolved // ignore: cast_nullable_to_non_nullable
as bool,evolvesTo: freezed == evolvesTo ? _self.evolvesTo : evolvesTo // ignore: cast_nullable_to_non_nullable
as String?,evolvedFrom: freezed == evolvedFrom ? _self.evolvedFrom : evolvedFrom // ignore: cast_nullable_to_non_nullable
as String?,art: null == art ? _self.art : art // ignore: cast_nullable_to_non_nullable
as UnitArt,tradableWhen: freezed == tradableWhen ? _self.tradableWhen : tradableWhen // ignore: cast_nullable_to_non_nullable
as String?,event: freezed == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as String?,cutscene: freezed == cutscene ? _self.cutscene : cutscene // ignore: cast_nullable_to_non_nullable
as UnitCutscene?,unlock: freezed == unlock ? _self.unlock : unlock // ignore: cast_nullable_to_non_nullable
as UnitUnlock?,season: freezed == season ? _self.season : season // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of UnitDef
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UnitSkillsCopyWith<$Res> get skills {
  
  return $UnitSkillsCopyWith<$Res>(_self.skills, (value) {
    return _then(_self.copyWith(skills: value));
  });
}/// Create a copy of UnitDef
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UnitArtCopyWith<$Res> get art {
  
  return $UnitArtCopyWith<$Res>(_self.art, (value) {
    return _then(_self.copyWith(art: value));
  });
}/// Create a copy of UnitDef
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UnitCutsceneCopyWith<$Res>? get cutscene {
    if (_self.cutscene == null) {
    return null;
  }

  return $UnitCutsceneCopyWith<$Res>(_self.cutscene!, (value) {
    return _then(_self.copyWith(cutscene: value));
  });
}/// Create a copy of UnitDef
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UnitUnlockCopyWith<$Res>? get unlock {
    if (_self.unlock == null) {
    return null;
  }

  return $UnitUnlockCopyWith<$Res>(_self.unlock!, (value) {
    return _then(_self.copyWith(unlock: value));
  });
}
}


/// @nodoc
mixin _$UnitSkills {

 Skill get basic; List<Skill> get passives; Skill get ultimate;
/// Create a copy of UnitSkills
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnitSkillsCopyWith<UnitSkills> get copyWith => _$UnitSkillsCopyWithImpl<UnitSkills>(this as UnitSkills, _$identity);

  /// Serializes this UnitSkills to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UnitSkills;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UnitSkills&&(identical(other.basic, _this.basic) || other.basic == _this.basic)&&const DeepCollectionEquality().equals(other.passives, _this.passives)&&(identical(other.ultimate, _this.ultimate) || other.ultimate == _this.ultimate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UnitSkills;
  return Object.hash(runtimeType,_this.basic,const DeepCollectionEquality().hash(_this.passives),_this.ultimate);
}

@override
String toString() {
  final _this = this as UnitSkills;
  return 'UnitSkills(basic: ${_this.basic}, passives: ${_this.passives}, ultimate: ${_this.ultimate})';
}


}

/// @nodoc
abstract mixin class $UnitSkillsCopyWith<$Res>  {
  factory $UnitSkillsCopyWith(UnitSkills value, $Res Function(UnitSkills) _then) = _$UnitSkillsCopyWithImpl;
@useResult
$Res call({
 Skill basic, List<Skill> passives, Skill ultimate
});


$SkillCopyWith<$Res> get basic;$SkillCopyWith<$Res> get ultimate;

}
/// @nodoc
class _$UnitSkillsCopyWithImpl<$Res>
    implements $UnitSkillsCopyWith<$Res> {
  _$UnitSkillsCopyWithImpl(this._self, this._then);

  final UnitSkills _self;
  final $Res Function(UnitSkills) _then;

/// Create a copy of UnitSkills
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? basic = null,Object? passives = null,Object? ultimate = null,}) {
  return _then(UnitSkills(
basic: null == basic ? _self.basic : basic // ignore: cast_nullable_to_non_nullable
as Skill,passives: null == passives ? _self.passives : passives // ignore: cast_nullable_to_non_nullable
as List<Skill>,ultimate: null == ultimate ? _self.ultimate : ultimate // ignore: cast_nullable_to_non_nullable
as Skill,
  ));
}
/// Create a copy of UnitSkills
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SkillCopyWith<$Res> get basic {
  
  return $SkillCopyWith<$Res>(_self.basic, (value) {
    return _then(_self.copyWith(basic: value));
  });
}/// Create a copy of UnitSkills
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SkillCopyWith<$Res> get ultimate {
  
  return $SkillCopyWith<$Res>(_self.ultimate, (value) {
    return _then(_self.copyWith(ultimate: value));
  });
}
}


/// Adds pattern-matching-related methods to [UnitSkills].
extension UnitSkillsPatterns on UnitSkills {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UnitSkills value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UnitSkills() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UnitSkills value)  $default,){
final _that = this;
switch (_that) {
case _UnitSkills():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UnitSkills value)?  $default,){
final _that = this;
switch (_that) {
case _UnitSkills() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Skill basic,  List<Skill> passives,  Skill ultimate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UnitSkills() when $default != null:
return $default(_that.basic,_that.passives,_that.ultimate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Skill basic,  List<Skill> passives,  Skill ultimate)  $default,) {final _that = this;
switch (_that) {
case _UnitSkills():
return $default(_that.basic,_that.passives,_that.ultimate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Skill basic,  List<Skill> passives,  Skill ultimate)?  $default,) {final _that = this;
switch (_that) {
case _UnitSkills() when $default != null:
return $default(_that.basic,_that.passives,_that.ultimate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UnitSkills implements UnitSkills {
  const _UnitSkills({required this.basic, required  List<Skill> passives, required this.ultimate}): _passives = passives;
  factory _UnitSkills.fromJson(Map<String, dynamic> json) => _$UnitSkillsFromJson(json);

@override final  Skill basic;
 final  List<Skill> _passives;
@override List<Skill> get passives {
  if (_passives is EqualUnmodifiableListView) return _passives;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_passives);
}

@override final  Skill ultimate;

/// Create a copy of UnitSkills
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnitSkillsCopyWith<_UnitSkills> get copyWith => __$UnitSkillsCopyWithImpl<_UnitSkills>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UnitSkillsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnitSkills&&(identical(other.basic, basic) || other.basic == basic)&&const DeepCollectionEquality().equals(other.passives, _passives)&&(identical(other.ultimate, ultimate) || other.ultimate == ultimate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,basic,const DeepCollectionEquality().hash(_passives),ultimate);
}

@override
String toString() {
    return 'UnitSkills(basic: $basic, passives: $passives, ultimate: $ultimate)';
}


}

/// @nodoc
abstract mixin class _$UnitSkillsCopyWith<$Res> implements $UnitSkillsCopyWith<$Res> {
  factory _$UnitSkillsCopyWith(_UnitSkills value, $Res Function(_UnitSkills) _then) = __$UnitSkillsCopyWithImpl;
@override @useResult
$Res call({
 Skill basic, List<Skill> passives, Skill ultimate
});


@override $SkillCopyWith<$Res> get basic;@override $SkillCopyWith<$Res> get ultimate;

}
/// @nodoc
class __$UnitSkillsCopyWithImpl<$Res>
    implements _$UnitSkillsCopyWith<$Res> {
  __$UnitSkillsCopyWithImpl(this._self, this._then);

  final _UnitSkills _self;
  final $Res Function(_UnitSkills) _then;

/// Create a copy of UnitSkills
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? basic = null,Object? passives = null,Object? ultimate = null,}) {
  return _then(_UnitSkills(
basic: null == basic ? _self.basic : basic // ignore: cast_nullable_to_non_nullable
as Skill,passives: null == passives ? _self._passives : passives // ignore: cast_nullable_to_non_nullable
as List<Skill>,ultimate: null == ultimate ? _self.ultimate : ultimate // ignore: cast_nullable_to_non_nullable
as Skill,
  ));
}

/// Create a copy of UnitSkills
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SkillCopyWith<$Res> get basic {
  
  return $SkillCopyWith<$Res>(_self.basic, (value) {
    return _then(_self.copyWith(basic: value));
  });
}/// Create a copy of UnitSkills
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SkillCopyWith<$Res> get ultimate {
  
  return $SkillCopyWith<$Res>(_self.ultimate, (value) {
    return _then(_self.copyWith(ultimate: value));
  });
}
}


/// @nodoc
mixin _$Skill {

 String get id; String get kind; String get nameKey; List<Effect> get effects; SkillTrigger? get trigger; String? get vfx;
/// Create a copy of Skill
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SkillCopyWith<Skill> get copyWith => _$SkillCopyWithImpl<Skill>(this as Skill, _$identity);

  /// Serializes this Skill to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Skill;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Skill&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.nameKey, _this.nameKey) || other.nameKey == _this.nameKey)&&const DeepCollectionEquality().equals(other.effects, _this.effects)&&(identical(other.trigger, _this.trigger) || other.trigger == _this.trigger)&&(identical(other.vfx, _this.vfx) || other.vfx == _this.vfx));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Skill;
  return Object.hash(runtimeType,_this.id,_this.kind,_this.nameKey,const DeepCollectionEquality().hash(_this.effects),_this.trigger,_this.vfx);
}

@override
String toString() {
  final _this = this as Skill;
  return 'Skill(id: ${_this.id}, kind: ${_this.kind}, nameKey: ${_this.nameKey}, effects: ${_this.effects}, trigger: ${_this.trigger}, vfx: ${_this.vfx})';
}


}

/// @nodoc
abstract mixin class $SkillCopyWith<$Res>  {
  factory $SkillCopyWith(Skill value, $Res Function(Skill) _then) = _$SkillCopyWithImpl;
@useResult
$Res call({
 String id, String kind, String nameKey, List<Effect> effects, SkillTrigger? trigger, String? vfx
});


$SkillTriggerCopyWith<$Res>? get trigger;

}
/// @nodoc
class _$SkillCopyWithImpl<$Res>
    implements $SkillCopyWith<$Res> {
  _$SkillCopyWithImpl(this._self, this._then);

  final Skill _self;
  final $Res Function(Skill) _then;

/// Create a copy of Skill
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kind = null,Object? nameKey = null,Object? effects = null,Object? trigger = freezed,Object? vfx = freezed,}) {
  return _then(Skill(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,nameKey: null == nameKey ? _self.nameKey : nameKey // ignore: cast_nullable_to_non_nullable
as String,effects: null == effects ? _self.effects : effects // ignore: cast_nullable_to_non_nullable
as List<Effect>,trigger: freezed == trigger ? _self.trigger : trigger // ignore: cast_nullable_to_non_nullable
as SkillTrigger?,vfx: freezed == vfx ? _self.vfx : vfx // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of Skill
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SkillTriggerCopyWith<$Res>? get trigger {
    if (_self.trigger == null) {
    return null;
  }

  return $SkillTriggerCopyWith<$Res>(_self.trigger!, (value) {
    return _then(_self.copyWith(trigger: value));
  });
}
}


/// Adds pattern-matching-related methods to [Skill].
extension SkillPatterns on Skill {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Skill value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Skill() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Skill value)  $default,){
final _that = this;
switch (_that) {
case _Skill():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Skill value)?  $default,){
final _that = this;
switch (_that) {
case _Skill() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String kind,  String nameKey,  List<Effect> effects,  SkillTrigger? trigger,  String? vfx)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Skill() when $default != null:
return $default(_that.id,_that.kind,_that.nameKey,_that.effects,_that.trigger,_that.vfx);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String kind,  String nameKey,  List<Effect> effects,  SkillTrigger? trigger,  String? vfx)  $default,) {final _that = this;
switch (_that) {
case _Skill():
return $default(_that.id,_that.kind,_that.nameKey,_that.effects,_that.trigger,_that.vfx);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String kind,  String nameKey,  List<Effect> effects,  SkillTrigger? trigger,  String? vfx)?  $default,) {final _that = this;
switch (_that) {
case _Skill() when $default != null:
return $default(_that.id,_that.kind,_that.nameKey,_that.effects,_that.trigger,_that.vfx);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Skill implements Skill {
  const _Skill({required this.id, required this.kind, required this.nameKey, required  List<Effect> effects, this.trigger, this.vfx}): _effects = effects;
  factory _Skill.fromJson(Map<String, dynamic> json) => _$SkillFromJson(json);

@override final  String id;
@override final  String kind;
@override final  String nameKey;
 final  List<Effect> _effects;
@override List<Effect> get effects {
  if (_effects is EqualUnmodifiableListView) return _effects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_effects);
}

@override final  SkillTrigger? trigger;
@override final  String? vfx;

/// Create a copy of Skill
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SkillCopyWith<_Skill> get copyWith => __$SkillCopyWithImpl<_Skill>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SkillToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Skill&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.nameKey, nameKey) || other.nameKey == nameKey)&&const DeepCollectionEquality().equals(other.effects, _effects)&&(identical(other.trigger, trigger) || other.trigger == trigger)&&(identical(other.vfx, vfx) || other.vfx == vfx));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,kind,nameKey,const DeepCollectionEquality().hash(_effects),trigger,vfx);
}

@override
String toString() {
    return 'Skill(id: $id, kind: $kind, nameKey: $nameKey, effects: $effects, trigger: $trigger, vfx: $vfx)';
}


}

/// @nodoc
abstract mixin class _$SkillCopyWith<$Res> implements $SkillCopyWith<$Res> {
  factory _$SkillCopyWith(_Skill value, $Res Function(_Skill) _then) = __$SkillCopyWithImpl;
@override @useResult
$Res call({
 String id, String kind, String nameKey, List<Effect> effects, SkillTrigger? trigger, String? vfx
});


@override $SkillTriggerCopyWith<$Res>? get trigger;

}
/// @nodoc
class __$SkillCopyWithImpl<$Res>
    implements _$SkillCopyWith<$Res> {
  __$SkillCopyWithImpl(this._self, this._then);

  final _Skill _self;
  final $Res Function(_Skill) _then;

/// Create a copy of Skill
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kind = null,Object? nameKey = null,Object? effects = null,Object? trigger = freezed,Object? vfx = freezed,}) {
  return _then(_Skill(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,nameKey: null == nameKey ? _self.nameKey : nameKey // ignore: cast_nullable_to_non_nullable
as String,effects: null == effects ? _self._effects : effects // ignore: cast_nullable_to_non_nullable
as List<Effect>,trigger: freezed == trigger ? _self.trigger : trigger // ignore: cast_nullable_to_non_nullable
as SkillTrigger?,vfx: freezed == vfx ? _self.vfx : vfx // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of Skill
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SkillTriggerCopyWith<$Res>? get trigger {
    if (_self.trigger == null) {
    return null;
  }

  return $SkillTriggerCopyWith<$Res>(_self.trigger!, (value) {
    return _then(_self.copyWith(trigger: value));
  });
}
}


/// @nodoc
mixin _$UnitArt {

 String get sprite; String get shinySprite;/// Eye midpoint [x, y] in the 128 px sprite (UI spec §5.4).
 List<int> get face; String? get showcase; String? get shinyShowcase;
/// Create a copy of UnitArt
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnitArtCopyWith<UnitArt> get copyWith => _$UnitArtCopyWithImpl<UnitArt>(this as UnitArt, _$identity);

  /// Serializes this UnitArt to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UnitArt;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UnitArt&&(identical(other.sprite, _this.sprite) || other.sprite == _this.sprite)&&(identical(other.shinySprite, _this.shinySprite) || other.shinySprite == _this.shinySprite)&&const DeepCollectionEquality().equals(other.face, _this.face)&&(identical(other.showcase, _this.showcase) || other.showcase == _this.showcase)&&(identical(other.shinyShowcase, _this.shinyShowcase) || other.shinyShowcase == _this.shinyShowcase));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UnitArt;
  return Object.hash(runtimeType,_this.sprite,_this.shinySprite,const DeepCollectionEquality().hash(_this.face),_this.showcase,_this.shinyShowcase);
}

@override
String toString() {
  final _this = this as UnitArt;
  return 'UnitArt(sprite: ${_this.sprite}, shinySprite: ${_this.shinySprite}, face: ${_this.face}, showcase: ${_this.showcase}, shinyShowcase: ${_this.shinyShowcase})';
}


}

/// @nodoc
abstract mixin class $UnitArtCopyWith<$Res>  {
  factory $UnitArtCopyWith(UnitArt value, $Res Function(UnitArt) _then) = _$UnitArtCopyWithImpl;
@useResult
$Res call({
 String sprite, String shinySprite, List<int> face, String? showcase, String? shinyShowcase
});




}
/// @nodoc
class _$UnitArtCopyWithImpl<$Res>
    implements $UnitArtCopyWith<$Res> {
  _$UnitArtCopyWithImpl(this._self, this._then);

  final UnitArt _self;
  final $Res Function(UnitArt) _then;

/// Create a copy of UnitArt
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sprite = null,Object? shinySprite = null,Object? face = null,Object? showcase = freezed,Object? shinyShowcase = freezed,}) {
  return _then(UnitArt(
sprite: null == sprite ? _self.sprite : sprite // ignore: cast_nullable_to_non_nullable
as String,shinySprite: null == shinySprite ? _self.shinySprite : shinySprite // ignore: cast_nullable_to_non_nullable
as String,face: null == face ? _self.face : face // ignore: cast_nullable_to_non_nullable
as List<int>,showcase: freezed == showcase ? _self.showcase : showcase // ignore: cast_nullable_to_non_nullable
as String?,shinyShowcase: freezed == shinyShowcase ? _self.shinyShowcase : shinyShowcase // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [UnitArt].
extension UnitArtPatterns on UnitArt {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UnitArt value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UnitArt() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UnitArt value)  $default,){
final _that = this;
switch (_that) {
case _UnitArt():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UnitArt value)?  $default,){
final _that = this;
switch (_that) {
case _UnitArt() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sprite,  String shinySprite,  List<int> face,  String? showcase,  String? shinyShowcase)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UnitArt() when $default != null:
return $default(_that.sprite,_that.shinySprite,_that.face,_that.showcase,_that.shinyShowcase);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sprite,  String shinySprite,  List<int> face,  String? showcase,  String? shinyShowcase)  $default,) {final _that = this;
switch (_that) {
case _UnitArt():
return $default(_that.sprite,_that.shinySprite,_that.face,_that.showcase,_that.shinyShowcase);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sprite,  String shinySprite,  List<int> face,  String? showcase,  String? shinyShowcase)?  $default,) {final _that = this;
switch (_that) {
case _UnitArt() when $default != null:
return $default(_that.sprite,_that.shinySprite,_that.face,_that.showcase,_that.shinyShowcase);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UnitArt implements UnitArt {
  const _UnitArt({required this.sprite, required this.shinySprite, required  List<int> face, this.showcase, this.shinyShowcase}): _face = face;
  factory _UnitArt.fromJson(Map<String, dynamic> json) => _$UnitArtFromJson(json);

@override final  String sprite;
@override final  String shinySprite;
/// Eye midpoint [x, y] in the 128 px sprite (UI spec §5.4).
 final  List<int> _face;
/// Eye midpoint [x, y] in the 128 px sprite (UI spec §5.4).
@override List<int> get face {
  if (_face is EqualUnmodifiableListView) return _face;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_face);
}

@override final  String? showcase;
@override final  String? shinyShowcase;

/// Create a copy of UnitArt
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnitArtCopyWith<_UnitArt> get copyWith => __$UnitArtCopyWithImpl<_UnitArt>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UnitArtToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnitArt&&(identical(other.sprite, sprite) || other.sprite == sprite)&&(identical(other.shinySprite, shinySprite) || other.shinySprite == shinySprite)&&const DeepCollectionEquality().equals(other.face, _face)&&(identical(other.showcase, showcase) || other.showcase == showcase)&&(identical(other.shinyShowcase, shinyShowcase) || other.shinyShowcase == shinyShowcase));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,sprite,shinySprite,const DeepCollectionEquality().hash(_face),showcase,shinyShowcase);
}

@override
String toString() {
    return 'UnitArt(sprite: $sprite, shinySprite: $shinySprite, face: $face, showcase: $showcase, shinyShowcase: $shinyShowcase)';
}


}

/// @nodoc
abstract mixin class _$UnitArtCopyWith<$Res> implements $UnitArtCopyWith<$Res> {
  factory _$UnitArtCopyWith(_UnitArt value, $Res Function(_UnitArt) _then) = __$UnitArtCopyWithImpl;
@override @useResult
$Res call({
 String sprite, String shinySprite, List<int> face, String? showcase, String? shinyShowcase
});




}
/// @nodoc
class __$UnitArtCopyWithImpl<$Res>
    implements _$UnitArtCopyWith<$Res> {
  __$UnitArtCopyWithImpl(this._self, this._then);

  final _UnitArt _self;
  final $Res Function(_UnitArt) _then;

/// Create a copy of UnitArt
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sprite = null,Object? shinySprite = null,Object? face = null,Object? showcase = freezed,Object? shinyShowcase = freezed,}) {
  return _then(_UnitArt(
sprite: null == sprite ? _self.sprite : sprite // ignore: cast_nullable_to_non_nullable
as String,shinySprite: null == shinySprite ? _self.shinySprite : shinySprite // ignore: cast_nullable_to_non_nullable
as String,face: null == face ? _self._face : face // ignore: cast_nullable_to_non_nullable
as List<int>,showcase: freezed == showcase ? _self.showcase : showcase // ignore: cast_nullable_to_non_nullable
as String?,shinyShowcase: freezed == shinyShowcase ? _self.shinyShowcase : shinyShowcase // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$UnitCutscene {

 String get template; List<int>? get eyeBand; List<int>? get eyeGlint; Object? get eyeGlow; String get bg; String get signatureVfx; String? get eyesSource;
/// Create a copy of UnitCutscene
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnitCutsceneCopyWith<UnitCutscene> get copyWith => _$UnitCutsceneCopyWithImpl<UnitCutscene>(this as UnitCutscene, _$identity);

  /// Serializes this UnitCutscene to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UnitCutscene;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UnitCutscene&&(identical(other.template, _this.template) || other.template == _this.template)&&const DeepCollectionEquality().equals(other.eyeBand, _this.eyeBand)&&const DeepCollectionEquality().equals(other.eyeGlint, _this.eyeGlint)&&const DeepCollectionEquality().equals(other.eyeGlow, _this.eyeGlow)&&(identical(other.bg, _this.bg) || other.bg == _this.bg)&&(identical(other.signatureVfx, _this.signatureVfx) || other.signatureVfx == _this.signatureVfx)&&(identical(other.eyesSource, _this.eyesSource) || other.eyesSource == _this.eyesSource));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UnitCutscene;
  return Object.hash(runtimeType,_this.template,const DeepCollectionEquality().hash(_this.eyeBand),const DeepCollectionEquality().hash(_this.eyeGlint),const DeepCollectionEquality().hash(_this.eyeGlow),_this.bg,_this.signatureVfx,_this.eyesSource);
}

@override
String toString() {
  final _this = this as UnitCutscene;
  return 'UnitCutscene(template: ${_this.template}, eyeBand: ${_this.eyeBand}, eyeGlint: ${_this.eyeGlint}, eyeGlow: ${_this.eyeGlow}, bg: ${_this.bg}, signatureVfx: ${_this.signatureVfx}, eyesSource: ${_this.eyesSource})';
}


}

/// @nodoc
abstract mixin class $UnitCutsceneCopyWith<$Res>  {
  factory $UnitCutsceneCopyWith(UnitCutscene value, $Res Function(UnitCutscene) _then) = _$UnitCutsceneCopyWithImpl;
@useResult
$Res call({
 String template, List<int>? eyeBand, List<int>? eyeGlint, Object? eyeGlow, String bg, String signatureVfx, String? eyesSource
});




}
/// @nodoc
class _$UnitCutsceneCopyWithImpl<$Res>
    implements $UnitCutsceneCopyWith<$Res> {
  _$UnitCutsceneCopyWithImpl(this._self, this._then);

  final UnitCutscene _self;
  final $Res Function(UnitCutscene) _then;

/// Create a copy of UnitCutscene
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? template = null,Object? eyeBand = freezed,Object? eyeGlint = freezed,Object? eyeGlow = freezed,Object? bg = null,Object? signatureVfx = null,Object? eyesSource = freezed,}) {
  return _then(UnitCutscene(
template: null == template ? _self.template : template // ignore: cast_nullable_to_non_nullable
as String,eyeBand: freezed == eyeBand ? _self.eyeBand : eyeBand // ignore: cast_nullable_to_non_nullable
as List<int>?,eyeGlint: freezed == eyeGlint ? _self.eyeGlint : eyeGlint // ignore: cast_nullable_to_non_nullable
as List<int>?,eyeGlow: freezed == eyeGlow ? _self.eyeGlow : eyeGlow ,bg: null == bg ? _self.bg : bg // ignore: cast_nullable_to_non_nullable
as String,signatureVfx: null == signatureVfx ? _self.signatureVfx : signatureVfx // ignore: cast_nullable_to_non_nullable
as String,eyesSource: freezed == eyesSource ? _self.eyesSource : eyesSource // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [UnitCutscene].
extension UnitCutscenePatterns on UnitCutscene {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UnitCutscene value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UnitCutscene() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UnitCutscene value)  $default,){
final _that = this;
switch (_that) {
case _UnitCutscene():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UnitCutscene value)?  $default,){
final _that = this;
switch (_that) {
case _UnitCutscene() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String template,  List<int>? eyeBand,  List<int>? eyeGlint,  Object? eyeGlow,  String bg,  String signatureVfx,  String? eyesSource)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UnitCutscene() when $default != null:
return $default(_that.template,_that.eyeBand,_that.eyeGlint,_that.eyeGlow,_that.bg,_that.signatureVfx,_that.eyesSource);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String template,  List<int>? eyeBand,  List<int>? eyeGlint,  Object? eyeGlow,  String bg,  String signatureVfx,  String? eyesSource)  $default,) {final _that = this;
switch (_that) {
case _UnitCutscene():
return $default(_that.template,_that.eyeBand,_that.eyeGlint,_that.eyeGlow,_that.bg,_that.signatureVfx,_that.eyesSource);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String template,  List<int>? eyeBand,  List<int>? eyeGlint,  Object? eyeGlow,  String bg,  String signatureVfx,  String? eyesSource)?  $default,) {final _that = this;
switch (_that) {
case _UnitCutscene() when $default != null:
return $default(_that.template,_that.eyeBand,_that.eyeGlint,_that.eyeGlow,_that.bg,_that.signatureVfx,_that.eyesSource);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UnitCutscene implements UnitCutscene {
  const _UnitCutscene({required this.template,  List<int>? eyeBand,  List<int>? eyeGlint, this.eyeGlow, required this.bg, required this.signatureVfx, this.eyesSource}): _eyeBand = eyeBand,_eyeGlint = eyeGlint;
  factory _UnitCutscene.fromJson(Map<String, dynamic> json) => _$UnitCutsceneFromJson(json);

@override final  String template;
 final  List<int>? _eyeBand;
@override List<int>? get eyeBand {
  final value = _eyeBand;
  if (value == null) return null;
  if (_eyeBand is EqualUnmodifiableListView) return _eyeBand;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<int>? _eyeGlint;
@override List<int>? get eyeGlint {
  final value = _eyeGlint;
  if (value == null) return null;
  if (_eyeGlint is EqualUnmodifiableListView) return _eyeGlint;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  Object? eyeGlow;
@override final  String bg;
@override final  String signatureVfx;
@override final  String? eyesSource;

/// Create a copy of UnitCutscene
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnitCutsceneCopyWith<_UnitCutscene> get copyWith => __$UnitCutsceneCopyWithImpl<_UnitCutscene>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UnitCutsceneToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnitCutscene&&(identical(other.template, template) || other.template == template)&&const DeepCollectionEquality().equals(other.eyeBand, _eyeBand)&&const DeepCollectionEquality().equals(other.eyeGlint, _eyeGlint)&&const DeepCollectionEquality().equals(other.eyeGlow, eyeGlow)&&(identical(other.bg, bg) || other.bg == bg)&&(identical(other.signatureVfx, signatureVfx) || other.signatureVfx == signatureVfx)&&(identical(other.eyesSource, eyesSource) || other.eyesSource == eyesSource));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,template,const DeepCollectionEquality().hash(_eyeBand),const DeepCollectionEquality().hash(_eyeGlint),const DeepCollectionEquality().hash(eyeGlow),bg,signatureVfx,eyesSource);
}

@override
String toString() {
    return 'UnitCutscene(template: $template, eyeBand: $eyeBand, eyeGlint: $eyeGlint, eyeGlow: $eyeGlow, bg: $bg, signatureVfx: $signatureVfx, eyesSource: $eyesSource)';
}


}

/// @nodoc
abstract mixin class _$UnitCutsceneCopyWith<$Res> implements $UnitCutsceneCopyWith<$Res> {
  factory _$UnitCutsceneCopyWith(_UnitCutscene value, $Res Function(_UnitCutscene) _then) = __$UnitCutsceneCopyWithImpl;
@override @useResult
$Res call({
 String template, List<int>? eyeBand, List<int>? eyeGlint, Object? eyeGlow, String bg, String signatureVfx, String? eyesSource
});




}
/// @nodoc
class __$UnitCutsceneCopyWithImpl<$Res>
    implements _$UnitCutsceneCopyWith<$Res> {
  __$UnitCutsceneCopyWithImpl(this._self, this._then);

  final _UnitCutscene _self;
  final $Res Function(_UnitCutscene) _then;

/// Create a copy of UnitCutscene
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? template = null,Object? eyeBand = freezed,Object? eyeGlint = freezed,Object? eyeGlow = freezed,Object? bg = null,Object? signatureVfx = null,Object? eyesSource = freezed,}) {
  return _then(_UnitCutscene(
template: null == template ? _self.template : template // ignore: cast_nullable_to_non_nullable
as String,eyeBand: freezed == eyeBand ? _self._eyeBand : eyeBand // ignore: cast_nullable_to_non_nullable
as List<int>?,eyeGlint: freezed == eyeGlint ? _self._eyeGlint : eyeGlint // ignore: cast_nullable_to_non_nullable
as List<int>?,eyeGlow: freezed == eyeGlow ? _self.eyeGlow : eyeGlow ,bg: null == bg ? _self.bg : bg // ignore: cast_nullable_to_non_nullable
as String,signatureVfx: null == signatureVfx ? _self.signatureVfx : signatureVfx // ignore: cast_nullable_to_non_nullable
as String,eyesSource: freezed == eyesSource ? _self.eyesSource : eyesSource // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$UnitUnlock {

 String get boss;
/// Create a copy of UnitUnlock
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnitUnlockCopyWith<UnitUnlock> get copyWith => _$UnitUnlockCopyWithImpl<UnitUnlock>(this as UnitUnlock, _$identity);

  /// Serializes this UnitUnlock to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UnitUnlock;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UnitUnlock&&(identical(other.boss, _this.boss) || other.boss == _this.boss));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UnitUnlock;
  return Object.hash(runtimeType,_this.boss);
}

@override
String toString() {
  final _this = this as UnitUnlock;
  return 'UnitUnlock(boss: ${_this.boss})';
}


}

/// @nodoc
abstract mixin class $UnitUnlockCopyWith<$Res>  {
  factory $UnitUnlockCopyWith(UnitUnlock value, $Res Function(UnitUnlock) _then) = _$UnitUnlockCopyWithImpl;
@useResult
$Res call({
 String boss
});




}
/// @nodoc
class _$UnitUnlockCopyWithImpl<$Res>
    implements $UnitUnlockCopyWith<$Res> {
  _$UnitUnlockCopyWithImpl(this._self, this._then);

  final UnitUnlock _self;
  final $Res Function(UnitUnlock) _then;

/// Create a copy of UnitUnlock
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? boss = null,}) {
  return _then(UnitUnlock(
boss: null == boss ? _self.boss : boss // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [UnitUnlock].
extension UnitUnlockPatterns on UnitUnlock {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UnitUnlock value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UnitUnlock() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UnitUnlock value)  $default,){
final _that = this;
switch (_that) {
case _UnitUnlock():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UnitUnlock value)?  $default,){
final _that = this;
switch (_that) {
case _UnitUnlock() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String boss)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UnitUnlock() when $default != null:
return $default(_that.boss);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String boss)  $default,) {final _that = this;
switch (_that) {
case _UnitUnlock():
return $default(_that.boss);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String boss)?  $default,) {final _that = this;
switch (_that) {
case _UnitUnlock() when $default != null:
return $default(_that.boss);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UnitUnlock implements UnitUnlock {
  const _UnitUnlock({required this.boss});
  factory _UnitUnlock.fromJson(Map<String, dynamic> json) => _$UnitUnlockFromJson(json);

@override final  String boss;

/// Create a copy of UnitUnlock
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnitUnlockCopyWith<_UnitUnlock> get copyWith => __$UnitUnlockCopyWithImpl<_UnitUnlock>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UnitUnlockToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnitUnlock&&(identical(other.boss, boss) || other.boss == boss));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,boss);
}

@override
String toString() {
    return 'UnitUnlock(boss: $boss)';
}


}

/// @nodoc
abstract mixin class _$UnitUnlockCopyWith<$Res> implements $UnitUnlockCopyWith<$Res> {
  factory _$UnitUnlockCopyWith(_UnitUnlock value, $Res Function(_UnitUnlock) _then) = __$UnitUnlockCopyWithImpl;
@override @useResult
$Res call({
 String boss
});




}
/// @nodoc
class __$UnitUnlockCopyWithImpl<$Res>
    implements _$UnitUnlockCopyWith<$Res> {
  __$UnitUnlockCopyWithImpl(this._self, this._then);

  final _UnitUnlock _self;
  final $Res Function(_UnitUnlock) _then;

/// Create a copy of UnitUnlock
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? boss = null,}) {
  return _then(_UnitUnlock(
boss: null == boss ? _self.boss : boss // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$MinionDef {

 String get id; String get nameKey; String get archetype; String get row; double get attackIntervalS; num get basicPct; bool get countsForWipe; String get element;
/// Create a copy of MinionDef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MinionDefCopyWith<MinionDef> get copyWith => _$MinionDefCopyWithImpl<MinionDef>(this as MinionDef, _$identity);

  /// Serializes this MinionDef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MinionDef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MinionDef&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nameKey, _this.nameKey) || other.nameKey == _this.nameKey)&&(identical(other.archetype, _this.archetype) || other.archetype == _this.archetype)&&(identical(other.row, _this.row) || other.row == _this.row)&&(identical(other.attackIntervalS, _this.attackIntervalS) || other.attackIntervalS == _this.attackIntervalS)&&(identical(other.basicPct, _this.basicPct) || other.basicPct == _this.basicPct)&&(identical(other.countsForWipe, _this.countsForWipe) || other.countsForWipe == _this.countsForWipe)&&(identical(other.element, _this.element) || other.element == _this.element));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MinionDef;
  return Object.hash(runtimeType,_this.id,_this.nameKey,_this.archetype,_this.row,_this.attackIntervalS,_this.basicPct,_this.countsForWipe,_this.element);
}

@override
String toString() {
  final _this = this as MinionDef;
  return 'MinionDef(id: ${_this.id}, nameKey: ${_this.nameKey}, archetype: ${_this.archetype}, row: ${_this.row}, attackIntervalS: ${_this.attackIntervalS}, basicPct: ${_this.basicPct}, countsForWipe: ${_this.countsForWipe}, element: ${_this.element})';
}


}

/// @nodoc
abstract mixin class $MinionDefCopyWith<$Res>  {
  factory $MinionDefCopyWith(MinionDef value, $Res Function(MinionDef) _then) = _$MinionDefCopyWithImpl;
@useResult
$Res call({
 String id, String nameKey, String archetype, String row, double attackIntervalS, num basicPct, bool countsForWipe, String element
});




}
/// @nodoc
class _$MinionDefCopyWithImpl<$Res>
    implements $MinionDefCopyWith<$Res> {
  _$MinionDefCopyWithImpl(this._self, this._then);

  final MinionDef _self;
  final $Res Function(MinionDef) _then;

/// Create a copy of MinionDef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nameKey = null,Object? archetype = null,Object? row = null,Object? attackIntervalS = null,Object? basicPct = null,Object? countsForWipe = null,Object? element = null,}) {
  return _then(MinionDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameKey: null == nameKey ? _self.nameKey : nameKey // ignore: cast_nullable_to_non_nullable
as String,archetype: null == archetype ? _self.archetype : archetype // ignore: cast_nullable_to_non_nullable
as String,row: null == row ? _self.row : row // ignore: cast_nullable_to_non_nullable
as String,attackIntervalS: null == attackIntervalS ? _self.attackIntervalS : attackIntervalS // ignore: cast_nullable_to_non_nullable
as double,basicPct: null == basicPct ? _self.basicPct : basicPct // ignore: cast_nullable_to_non_nullable
as num,countsForWipe: null == countsForWipe ? _self.countsForWipe : countsForWipe // ignore: cast_nullable_to_non_nullable
as bool,element: null == element ? _self.element : element // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MinionDef].
extension MinionDefPatterns on MinionDef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MinionDef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MinionDef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MinionDef value)  $default,){
final _that = this;
switch (_that) {
case _MinionDef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MinionDef value)?  $default,){
final _that = this;
switch (_that) {
case _MinionDef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String nameKey,  String archetype,  String row,  double attackIntervalS,  num basicPct,  bool countsForWipe,  String element)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MinionDef() when $default != null:
return $default(_that.id,_that.nameKey,_that.archetype,_that.row,_that.attackIntervalS,_that.basicPct,_that.countsForWipe,_that.element);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String nameKey,  String archetype,  String row,  double attackIntervalS,  num basicPct,  bool countsForWipe,  String element)  $default,) {final _that = this;
switch (_that) {
case _MinionDef():
return $default(_that.id,_that.nameKey,_that.archetype,_that.row,_that.attackIntervalS,_that.basicPct,_that.countsForWipe,_that.element);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String nameKey,  String archetype,  String row,  double attackIntervalS,  num basicPct,  bool countsForWipe,  String element)?  $default,) {final _that = this;
switch (_that) {
case _MinionDef() when $default != null:
return $default(_that.id,_that.nameKey,_that.archetype,_that.row,_that.attackIntervalS,_that.basicPct,_that.countsForWipe,_that.element);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MinionDef implements MinionDef {
  const _MinionDef({required this.id, required this.nameKey, required this.archetype, required this.row, required this.attackIntervalS, required this.basicPct, required this.countsForWipe, required this.element});
  factory _MinionDef.fromJson(Map<String, dynamic> json) => _$MinionDefFromJson(json);

@override final  String id;
@override final  String nameKey;
@override final  String archetype;
@override final  String row;
@override final  double attackIntervalS;
@override final  num basicPct;
@override final  bool countsForWipe;
@override final  String element;

/// Create a copy of MinionDef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MinionDefCopyWith<_MinionDef> get copyWith => __$MinionDefCopyWithImpl<_MinionDef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MinionDefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MinionDef&&(identical(other.id, id) || other.id == id)&&(identical(other.nameKey, nameKey) || other.nameKey == nameKey)&&(identical(other.archetype, archetype) || other.archetype == archetype)&&(identical(other.row, row) || other.row == row)&&(identical(other.attackIntervalS, attackIntervalS) || other.attackIntervalS == attackIntervalS)&&(identical(other.basicPct, basicPct) || other.basicPct == basicPct)&&(identical(other.countsForWipe, countsForWipe) || other.countsForWipe == countsForWipe)&&(identical(other.element, element) || other.element == element));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,nameKey,archetype,row,attackIntervalS,basicPct,countsForWipe,element);
}

@override
String toString() {
    return 'MinionDef(id: $id, nameKey: $nameKey, archetype: $archetype, row: $row, attackIntervalS: $attackIntervalS, basicPct: $basicPct, countsForWipe: $countsForWipe, element: $element)';
}


}

/// @nodoc
abstract mixin class _$MinionDefCopyWith<$Res> implements $MinionDefCopyWith<$Res> {
  factory _$MinionDefCopyWith(_MinionDef value, $Res Function(_MinionDef) _then) = __$MinionDefCopyWithImpl;
@override @useResult
$Res call({
 String id, String nameKey, String archetype, String row, double attackIntervalS, num basicPct, bool countsForWipe, String element
});




}
/// @nodoc
class __$MinionDefCopyWithImpl<$Res>
    implements _$MinionDefCopyWith<$Res> {
  __$MinionDefCopyWithImpl(this._self, this._then);

  final _MinionDef _self;
  final $Res Function(_MinionDef) _then;

/// Create a copy of MinionDef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nameKey = null,Object? archetype = null,Object? row = null,Object? attackIntervalS = null,Object? basicPct = null,Object? countsForWipe = null,Object? element = null,}) {
  return _then(_MinionDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameKey: null == nameKey ? _self.nameKey : nameKey // ignore: cast_nullable_to_non_nullable
as String,archetype: null == archetype ? _self.archetype : archetype // ignore: cast_nullable_to_non_nullable
as String,row: null == row ? _self.row : row // ignore: cast_nullable_to_non_nullable
as String,attackIntervalS: null == attackIntervalS ? _self.attackIntervalS : attackIntervalS // ignore: cast_nullable_to_non_nullable
as double,basicPct: null == basicPct ? _self.basicPct : basicPct // ignore: cast_nullable_to_non_nullable
as num,countsForWipe: null == countsForWipe ? _self.countsForWipe : countsForWipe // ignore: cast_nullable_to_non_nullable
as bool,element: null == element ? _self.element : element // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$EvolutionsFile {

@JsonKey(name: r'$schema') String get schema; String get dataVersion; String get source; List<Evolution> get evolutions; List<String> get lines;
/// Create a copy of EvolutionsFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvolutionsFileCopyWith<EvolutionsFile> get copyWith => _$EvolutionsFileCopyWithImpl<EvolutionsFile>(this as EvolutionsFile, _$identity);

  /// Serializes this EvolutionsFile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EvolutionsFile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvolutionsFile&&(identical(other.schema, _this.schema) || other.schema == _this.schema)&&(identical(other.dataVersion, _this.dataVersion) || other.dataVersion == _this.dataVersion)&&(identical(other.source, _this.source) || other.source == _this.source)&&const DeepCollectionEquality().equals(other.evolutions, _this.evolutions)&&const DeepCollectionEquality().equals(other.lines, _this.lines));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EvolutionsFile;
  return Object.hash(runtimeType,_this.schema,_this.dataVersion,_this.source,const DeepCollectionEquality().hash(_this.evolutions),const DeepCollectionEquality().hash(_this.lines));
}

@override
String toString() {
  final _this = this as EvolutionsFile;
  return 'EvolutionsFile(schema: ${_this.schema}, dataVersion: ${_this.dataVersion}, source: ${_this.source}, evolutions: ${_this.evolutions}, lines: ${_this.lines})';
}


}

/// @nodoc
abstract mixin class $EvolutionsFileCopyWith<$Res>  {
  factory $EvolutionsFileCopyWith(EvolutionsFile value, $Res Function(EvolutionsFile) _then) = _$EvolutionsFileCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: r'$schema') String schema, String dataVersion, String source, List<Evolution> evolutions, List<String> lines
});




}
/// @nodoc
class _$EvolutionsFileCopyWithImpl<$Res>
    implements $EvolutionsFileCopyWith<$Res> {
  _$EvolutionsFileCopyWithImpl(this._self, this._then);

  final EvolutionsFile _self;
  final $Res Function(EvolutionsFile) _then;

/// Create a copy of EvolutionsFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schema = null,Object? dataVersion = null,Object? source = null,Object? evolutions = null,Object? lines = null,}) {
  return _then(EvolutionsFile(
schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,dataVersion: null == dataVersion ? _self.dataVersion : dataVersion // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,evolutions: null == evolutions ? _self.evolutions : evolutions // ignore: cast_nullable_to_non_nullable
as List<Evolution>,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [EvolutionsFile].
extension EvolutionsFilePatterns on EvolutionsFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvolutionsFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvolutionsFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvolutionsFile value)  $default,){
final _that = this;
switch (_that) {
case _EvolutionsFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvolutionsFile value)?  $default,){
final _that = this;
switch (_that) {
case _EvolutionsFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  List<Evolution> evolutions,  List<String> lines)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EvolutionsFile() when $default != null:
return $default(_that.schema,_that.dataVersion,_that.source,_that.evolutions,_that.lines);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  List<Evolution> evolutions,  List<String> lines)  $default,) {final _that = this;
switch (_that) {
case _EvolutionsFile():
return $default(_that.schema,_that.dataVersion,_that.source,_that.evolutions,_that.lines);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  List<Evolution> evolutions,  List<String> lines)?  $default,) {final _that = this;
switch (_that) {
case _EvolutionsFile() when $default != null:
return $default(_that.schema,_that.dataVersion,_that.source,_that.evolutions,_that.lines);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EvolutionsFile implements EvolutionsFile {
  const _EvolutionsFile({@JsonKey(name: r'$schema') required this.schema, required this.dataVersion, required this.source, required  List<Evolution> evolutions, required  List<String> lines}): _evolutions = evolutions,_lines = lines;
  factory _EvolutionsFile.fromJson(Map<String, dynamic> json) => _$EvolutionsFileFromJson(json);

@override@JsonKey(name: r'$schema') final  String schema;
@override final  String dataVersion;
@override final  String source;
 final  List<Evolution> _evolutions;
@override List<Evolution> get evolutions {
  if (_evolutions is EqualUnmodifiableListView) return _evolutions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_evolutions);
}

 final  List<String> _lines;
@override List<String> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}


/// Create a copy of EvolutionsFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvolutionsFileCopyWith<_EvolutionsFile> get copyWith => __$EvolutionsFileCopyWithImpl<_EvolutionsFile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EvolutionsFileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvolutionsFile&&(identical(other.schema, schema) || other.schema == schema)&&(identical(other.dataVersion, dataVersion) || other.dataVersion == dataVersion)&&(identical(other.source, source) || other.source == source)&&const DeepCollectionEquality().equals(other.evolutions, _evolutions)&&const DeepCollectionEquality().equals(other.lines, _lines));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,schema,dataVersion,source,const DeepCollectionEquality().hash(_evolutions),const DeepCollectionEquality().hash(_lines));
}

@override
String toString() {
    return 'EvolutionsFile(schema: $schema, dataVersion: $dataVersion, source: $source, evolutions: $evolutions, lines: $lines)';
}


}

/// @nodoc
abstract mixin class _$EvolutionsFileCopyWith<$Res> implements $EvolutionsFileCopyWith<$Res> {
  factory _$EvolutionsFileCopyWith(_EvolutionsFile value, $Res Function(_EvolutionsFile) _then) = __$EvolutionsFileCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: r'$schema') String schema, String dataVersion, String source, List<Evolution> evolutions, List<String> lines
});




}
/// @nodoc
class __$EvolutionsFileCopyWithImpl<$Res>
    implements _$EvolutionsFileCopyWith<$Res> {
  __$EvolutionsFileCopyWithImpl(this._self, this._then);

  final _EvolutionsFile _self;
  final $Res Function(_EvolutionsFile) _then;

/// Create a copy of EvolutionsFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schema = null,Object? dataVersion = null,Object? source = null,Object? evolutions = null,Object? lines = null,}) {
  return _then(_EvolutionsFile(
schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,dataVersion: null == dataVersion ? _self.dataVersion : dataVersion // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,evolutions: null == evolutions ? _self._evolutions : evolutions // ignore: cast_nullable_to_non_nullable
as List<Evolution>,lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$Evolution {

 String get line; String get from; String get to; int get toTier; EvolutionCost get cost; EvolutionRequires get requires; String? get vfx;
/// Create a copy of Evolution
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvolutionCopyWith<Evolution> get copyWith => _$EvolutionCopyWithImpl<Evolution>(this as Evolution, _$identity);

  /// Serializes this Evolution to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Evolution;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Evolution&&(identical(other.line, _this.line) || other.line == _this.line)&&(identical(other.from, _this.from) || other.from == _this.from)&&(identical(other.to, _this.to) || other.to == _this.to)&&(identical(other.toTier, _this.toTier) || other.toTier == _this.toTier)&&(identical(other.cost, _this.cost) || other.cost == _this.cost)&&(identical(other.requires, _this.requires) || other.requires == _this.requires)&&(identical(other.vfx, _this.vfx) || other.vfx == _this.vfx));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Evolution;
  return Object.hash(runtimeType,_this.line,_this.from,_this.to,_this.toTier,_this.cost,_this.requires,_this.vfx);
}

@override
String toString() {
  final _this = this as Evolution;
  return 'Evolution(line: ${_this.line}, from: ${_this.from}, to: ${_this.to}, toTier: ${_this.toTier}, cost: ${_this.cost}, requires: ${_this.requires}, vfx: ${_this.vfx})';
}


}

/// @nodoc
abstract mixin class $EvolutionCopyWith<$Res>  {
  factory $EvolutionCopyWith(Evolution value, $Res Function(Evolution) _then) = _$EvolutionCopyWithImpl;
@useResult
$Res call({
 String line, String from, String to, int toTier, EvolutionCost cost, EvolutionRequires requires, String? vfx
});


$EvolutionCostCopyWith<$Res> get cost;$EvolutionRequiresCopyWith<$Res> get requires;

}
/// @nodoc
class _$EvolutionCopyWithImpl<$Res>
    implements $EvolutionCopyWith<$Res> {
  _$EvolutionCopyWithImpl(this._self, this._then);

  final Evolution _self;
  final $Res Function(Evolution) _then;

/// Create a copy of Evolution
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? line = null,Object? from = null,Object? to = null,Object? toTier = null,Object? cost = null,Object? requires = null,Object? vfx = freezed,}) {
  return _then(Evolution(
line: null == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as String,from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String,toTier: null == toTier ? _self.toTier : toTier // ignore: cast_nullable_to_non_nullable
as int,cost: null == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as EvolutionCost,requires: null == requires ? _self.requires : requires // ignore: cast_nullable_to_non_nullable
as EvolutionRequires,vfx: freezed == vfx ? _self.vfx : vfx // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of Evolution
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EvolutionCostCopyWith<$Res> get cost {
  
  return $EvolutionCostCopyWith<$Res>(_self.cost, (value) {
    return _then(_self.copyWith(cost: value));
  });
}/// Create a copy of Evolution
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EvolutionRequiresCopyWith<$Res> get requires {
  
  return $EvolutionRequiresCopyWith<$Res>(_self.requires, (value) {
    return _then(_self.copyWith(requires: value));
  });
}
}


/// Adds pattern-matching-related methods to [Evolution].
extension EvolutionPatterns on Evolution {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Evolution value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Evolution() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Evolution value)  $default,){
final _that = this;
switch (_that) {
case _Evolution():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Evolution value)?  $default,){
final _that = this;
switch (_that) {
case _Evolution() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String line,  String from,  String to,  int toTier,  EvolutionCost cost,  EvolutionRequires requires,  String? vfx)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Evolution() when $default != null:
return $default(_that.line,_that.from,_that.to,_that.toTier,_that.cost,_that.requires,_that.vfx);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String line,  String from,  String to,  int toTier,  EvolutionCost cost,  EvolutionRequires requires,  String? vfx)  $default,) {final _that = this;
switch (_that) {
case _Evolution():
return $default(_that.line,_that.from,_that.to,_that.toTier,_that.cost,_that.requires,_that.vfx);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String line,  String from,  String to,  int toTier,  EvolutionCost cost,  EvolutionRequires requires,  String? vfx)?  $default,) {final _that = this;
switch (_that) {
case _Evolution() when $default != null:
return $default(_that.line,_that.from,_that.to,_that.toTier,_that.cost,_that.requires,_that.vfx);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Evolution implements Evolution {
  const _Evolution({required this.line, required this.from, required this.to, required this.toTier, required this.cost, required this.requires, this.vfx});
  factory _Evolution.fromJson(Map<String, dynamic> json) => _$EvolutionFromJson(json);

@override final  String line;
@override final  String from;
@override final  String to;
@override final  int toTier;
@override final  EvolutionCost cost;
@override final  EvolutionRequires requires;
@override final  String? vfx;

/// Create a copy of Evolution
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvolutionCopyWith<_Evolution> get copyWith => __$EvolutionCopyWithImpl<_Evolution>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EvolutionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Evolution&&(identical(other.line, line) || other.line == line)&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.toTier, toTier) || other.toTier == toTier)&&(identical(other.cost, cost) || other.cost == cost)&&(identical(other.requires, requires) || other.requires == requires)&&(identical(other.vfx, vfx) || other.vfx == vfx));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,line,from,to,toTier,cost,requires,vfx);
}

@override
String toString() {
    return 'Evolution(line: $line, from: $from, to: $to, toTier: $toTier, cost: $cost, requires: $requires, vfx: $vfx)';
}


}

/// @nodoc
abstract mixin class _$EvolutionCopyWith<$Res> implements $EvolutionCopyWith<$Res> {
  factory _$EvolutionCopyWith(_Evolution value, $Res Function(_Evolution) _then) = __$EvolutionCopyWithImpl;
@override @useResult
$Res call({
 String line, String from, String to, int toTier, EvolutionCost cost, EvolutionRequires requires, String? vfx
});


@override $EvolutionCostCopyWith<$Res> get cost;@override $EvolutionRequiresCopyWith<$Res> get requires;

}
/// @nodoc
class __$EvolutionCopyWithImpl<$Res>
    implements _$EvolutionCopyWith<$Res> {
  __$EvolutionCopyWithImpl(this._self, this._then);

  final _Evolution _self;
  final $Res Function(_Evolution) _then;

/// Create a copy of Evolution
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? line = null,Object? from = null,Object? to = null,Object? toTier = null,Object? cost = null,Object? requires = null,Object? vfx = freezed,}) {
  return _then(_Evolution(
line: null == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as String,from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String,toTier: null == toTier ? _self.toTier : toTier // ignore: cast_nullable_to_non_nullable
as int,cost: null == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as EvolutionCost,requires: null == requires ? _self.requires : requires // ignore: cast_nullable_to_non_nullable
as EvolutionRequires,vfx: freezed == vfx ? _self.vfx : vfx // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of Evolution
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EvolutionCostCopyWith<$Res> get cost {
  
  return $EvolutionCostCopyWith<$Res>(_self.cost, (value) {
    return _then(_self.copyWith(cost: value));
  });
}/// Create a copy of Evolution
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EvolutionRequiresCopyWith<$Res> get requires {
  
  return $EvolutionRequiresCopyWith<$Res>(_self.requires, (value) {
    return _then(_self.copyWith(requires: value));
  });
}
}


/// @nodoc
mixin _$EvolutionCost {

 int? get sigils; int? get crests; int? get dust; int? get cores; int? get gold; String? get sigilMyth; String? get crestLine; String? get event; int? get eventRelics;
/// Create a copy of EvolutionCost
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvolutionCostCopyWith<EvolutionCost> get copyWith => _$EvolutionCostCopyWithImpl<EvolutionCost>(this as EvolutionCost, _$identity);

  /// Serializes this EvolutionCost to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EvolutionCost;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvolutionCost&&(identical(other.sigils, _this.sigils) || other.sigils == _this.sigils)&&(identical(other.crests, _this.crests) || other.crests == _this.crests)&&(identical(other.dust, _this.dust) || other.dust == _this.dust)&&(identical(other.cores, _this.cores) || other.cores == _this.cores)&&(identical(other.gold, _this.gold) || other.gold == _this.gold)&&(identical(other.sigilMyth, _this.sigilMyth) || other.sigilMyth == _this.sigilMyth)&&(identical(other.crestLine, _this.crestLine) || other.crestLine == _this.crestLine)&&(identical(other.event, _this.event) || other.event == _this.event)&&(identical(other.eventRelics, _this.eventRelics) || other.eventRelics == _this.eventRelics));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EvolutionCost;
  return Object.hash(runtimeType,_this.sigils,_this.crests,_this.dust,_this.cores,_this.gold,_this.sigilMyth,_this.crestLine,_this.event,_this.eventRelics);
}

@override
String toString() {
  final _this = this as EvolutionCost;
  return 'EvolutionCost(sigils: ${_this.sigils}, crests: ${_this.crests}, dust: ${_this.dust}, cores: ${_this.cores}, gold: ${_this.gold}, sigilMyth: ${_this.sigilMyth}, crestLine: ${_this.crestLine}, event: ${_this.event}, eventRelics: ${_this.eventRelics})';
}


}

/// @nodoc
abstract mixin class $EvolutionCostCopyWith<$Res>  {
  factory $EvolutionCostCopyWith(EvolutionCost value, $Res Function(EvolutionCost) _then) = _$EvolutionCostCopyWithImpl;
@useResult
$Res call({
 int? sigils, int? crests, int? dust, int? cores, int? gold, String? sigilMyth, String? crestLine, String? event, int? eventRelics
});




}
/// @nodoc
class _$EvolutionCostCopyWithImpl<$Res>
    implements $EvolutionCostCopyWith<$Res> {
  _$EvolutionCostCopyWithImpl(this._self, this._then);

  final EvolutionCost _self;
  final $Res Function(EvolutionCost) _then;

/// Create a copy of EvolutionCost
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sigils = freezed,Object? crests = freezed,Object? dust = freezed,Object? cores = freezed,Object? gold = freezed,Object? sigilMyth = freezed,Object? crestLine = freezed,Object? event = freezed,Object? eventRelics = freezed,}) {
  return _then(EvolutionCost(
sigils: freezed == sigils ? _self.sigils : sigils // ignore: cast_nullable_to_non_nullable
as int?,crests: freezed == crests ? _self.crests : crests // ignore: cast_nullable_to_non_nullable
as int?,dust: freezed == dust ? _self.dust : dust // ignore: cast_nullable_to_non_nullable
as int?,cores: freezed == cores ? _self.cores : cores // ignore: cast_nullable_to_non_nullable
as int?,gold: freezed == gold ? _self.gold : gold // ignore: cast_nullable_to_non_nullable
as int?,sigilMyth: freezed == sigilMyth ? _self.sigilMyth : sigilMyth // ignore: cast_nullable_to_non_nullable
as String?,crestLine: freezed == crestLine ? _self.crestLine : crestLine // ignore: cast_nullable_to_non_nullable
as String?,event: freezed == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as String?,eventRelics: freezed == eventRelics ? _self.eventRelics : eventRelics // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [EvolutionCost].
extension EvolutionCostPatterns on EvolutionCost {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvolutionCost value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvolutionCost() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvolutionCost value)  $default,){
final _that = this;
switch (_that) {
case _EvolutionCost():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvolutionCost value)?  $default,){
final _that = this;
switch (_that) {
case _EvolutionCost() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? sigils,  int? crests,  int? dust,  int? cores,  int? gold,  String? sigilMyth,  String? crestLine,  String? event,  int? eventRelics)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EvolutionCost() when $default != null:
return $default(_that.sigils,_that.crests,_that.dust,_that.cores,_that.gold,_that.sigilMyth,_that.crestLine,_that.event,_that.eventRelics);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? sigils,  int? crests,  int? dust,  int? cores,  int? gold,  String? sigilMyth,  String? crestLine,  String? event,  int? eventRelics)  $default,) {final _that = this;
switch (_that) {
case _EvolutionCost():
return $default(_that.sigils,_that.crests,_that.dust,_that.cores,_that.gold,_that.sigilMyth,_that.crestLine,_that.event,_that.eventRelics);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? sigils,  int? crests,  int? dust,  int? cores,  int? gold,  String? sigilMyth,  String? crestLine,  String? event,  int? eventRelics)?  $default,) {final _that = this;
switch (_that) {
case _EvolutionCost() when $default != null:
return $default(_that.sigils,_that.crests,_that.dust,_that.cores,_that.gold,_that.sigilMyth,_that.crestLine,_that.event,_that.eventRelics);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EvolutionCost implements EvolutionCost {
  const _EvolutionCost({this.sigils, this.crests, this.dust, this.cores, this.gold, this.sigilMyth, this.crestLine, this.event, this.eventRelics});
  factory _EvolutionCost.fromJson(Map<String, dynamic> json) => _$EvolutionCostFromJson(json);

@override final  int? sigils;
@override final  int? crests;
@override final  int? dust;
@override final  int? cores;
@override final  int? gold;
@override final  String? sigilMyth;
@override final  String? crestLine;
@override final  String? event;
@override final  int? eventRelics;

/// Create a copy of EvolutionCost
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvolutionCostCopyWith<_EvolutionCost> get copyWith => __$EvolutionCostCopyWithImpl<_EvolutionCost>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EvolutionCostToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvolutionCost&&(identical(other.sigils, sigils) || other.sigils == sigils)&&(identical(other.crests, crests) || other.crests == crests)&&(identical(other.dust, dust) || other.dust == dust)&&(identical(other.cores, cores) || other.cores == cores)&&(identical(other.gold, gold) || other.gold == gold)&&(identical(other.sigilMyth, sigilMyth) || other.sigilMyth == sigilMyth)&&(identical(other.crestLine, crestLine) || other.crestLine == crestLine)&&(identical(other.event, event) || other.event == event)&&(identical(other.eventRelics, eventRelics) || other.eventRelics == eventRelics));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,sigils,crests,dust,cores,gold,sigilMyth,crestLine,event,eventRelics);
}

@override
String toString() {
    return 'EvolutionCost(sigils: $sigils, crests: $crests, dust: $dust, cores: $cores, gold: $gold, sigilMyth: $sigilMyth, crestLine: $crestLine, event: $event, eventRelics: $eventRelics)';
}


}

/// @nodoc
abstract mixin class _$EvolutionCostCopyWith<$Res> implements $EvolutionCostCopyWith<$Res> {
  factory _$EvolutionCostCopyWith(_EvolutionCost value, $Res Function(_EvolutionCost) _then) = __$EvolutionCostCopyWithImpl;
@override @useResult
$Res call({
 int? sigils, int? crests, int? dust, int? cores, int? gold, String? sigilMyth, String? crestLine, String? event, int? eventRelics
});




}
/// @nodoc
class __$EvolutionCostCopyWithImpl<$Res>
    implements _$EvolutionCostCopyWith<$Res> {
  __$EvolutionCostCopyWithImpl(this._self, this._then);

  final _EvolutionCost _self;
  final $Res Function(_EvolutionCost) _then;

/// Create a copy of EvolutionCost
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sigils = freezed,Object? crests = freezed,Object? dust = freezed,Object? cores = freezed,Object? gold = freezed,Object? sigilMyth = freezed,Object? crestLine = freezed,Object? event = freezed,Object? eventRelics = freezed,}) {
  return _then(_EvolutionCost(
sigils: freezed == sigils ? _self.sigils : sigils // ignore: cast_nullable_to_non_nullable
as int?,crests: freezed == crests ? _self.crests : crests // ignore: cast_nullable_to_non_nullable
as int?,dust: freezed == dust ? _self.dust : dust // ignore: cast_nullable_to_non_nullable
as int?,cores: freezed == cores ? _self.cores : cores // ignore: cast_nullable_to_non_nullable
as int?,gold: freezed == gold ? _self.gold : gold // ignore: cast_nullable_to_non_nullable
as int?,sigilMyth: freezed == sigilMyth ? _self.sigilMyth : sigilMyth // ignore: cast_nullable_to_non_nullable
as String?,crestLine: freezed == crestLine ? _self.crestLine : crestLine // ignore: cast_nullable_to_non_nullable
as String?,event: freezed == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as String?,eventRelics: freezed == eventRelics ? _self.eventRelics : eventRelics // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$EvolutionRequires {

 bool get atLevelCap; int get minAscension;
/// Create a copy of EvolutionRequires
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvolutionRequiresCopyWith<EvolutionRequires> get copyWith => _$EvolutionRequiresCopyWithImpl<EvolutionRequires>(this as EvolutionRequires, _$identity);

  /// Serializes this EvolutionRequires to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EvolutionRequires;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvolutionRequires&&(identical(other.atLevelCap, _this.atLevelCap) || other.atLevelCap == _this.atLevelCap)&&(identical(other.minAscension, _this.minAscension) || other.minAscension == _this.minAscension));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EvolutionRequires;
  return Object.hash(runtimeType,_this.atLevelCap,_this.minAscension);
}

@override
String toString() {
  final _this = this as EvolutionRequires;
  return 'EvolutionRequires(atLevelCap: ${_this.atLevelCap}, minAscension: ${_this.minAscension})';
}


}

/// @nodoc
abstract mixin class $EvolutionRequiresCopyWith<$Res>  {
  factory $EvolutionRequiresCopyWith(EvolutionRequires value, $Res Function(EvolutionRequires) _then) = _$EvolutionRequiresCopyWithImpl;
@useResult
$Res call({
 bool atLevelCap, int minAscension
});




}
/// @nodoc
class _$EvolutionRequiresCopyWithImpl<$Res>
    implements $EvolutionRequiresCopyWith<$Res> {
  _$EvolutionRequiresCopyWithImpl(this._self, this._then);

  final EvolutionRequires _self;
  final $Res Function(EvolutionRequires) _then;

/// Create a copy of EvolutionRequires
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? atLevelCap = null,Object? minAscension = null,}) {
  return _then(EvolutionRequires(
atLevelCap: null == atLevelCap ? _self.atLevelCap : atLevelCap // ignore: cast_nullable_to_non_nullable
as bool,minAscension: null == minAscension ? _self.minAscension : minAscension // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [EvolutionRequires].
extension EvolutionRequiresPatterns on EvolutionRequires {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvolutionRequires value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvolutionRequires() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvolutionRequires value)  $default,){
final _that = this;
switch (_that) {
case _EvolutionRequires():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvolutionRequires value)?  $default,){
final _that = this;
switch (_that) {
case _EvolutionRequires() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool atLevelCap,  int minAscension)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EvolutionRequires() when $default != null:
return $default(_that.atLevelCap,_that.minAscension);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool atLevelCap,  int minAscension)  $default,) {final _that = this;
switch (_that) {
case _EvolutionRequires():
return $default(_that.atLevelCap,_that.minAscension);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool atLevelCap,  int minAscension)?  $default,) {final _that = this;
switch (_that) {
case _EvolutionRequires() when $default != null:
return $default(_that.atLevelCap,_that.minAscension);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EvolutionRequires implements EvolutionRequires {
  const _EvolutionRequires({required this.atLevelCap, required this.minAscension});
  factory _EvolutionRequires.fromJson(Map<String, dynamic> json) => _$EvolutionRequiresFromJson(json);

@override final  bool atLevelCap;
@override final  int minAscension;

/// Create a copy of EvolutionRequires
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvolutionRequiresCopyWith<_EvolutionRequires> get copyWith => __$EvolutionRequiresCopyWithImpl<_EvolutionRequires>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EvolutionRequiresToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvolutionRequires&&(identical(other.atLevelCap, atLevelCap) || other.atLevelCap == atLevelCap)&&(identical(other.minAscension, minAscension) || other.minAscension == minAscension));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,atLevelCap,minAscension);
}

@override
String toString() {
    return 'EvolutionRequires(atLevelCap: $atLevelCap, minAscension: $minAscension)';
}


}

/// @nodoc
abstract mixin class _$EvolutionRequiresCopyWith<$Res> implements $EvolutionRequiresCopyWith<$Res> {
  factory _$EvolutionRequiresCopyWith(_EvolutionRequires value, $Res Function(_EvolutionRequires) _then) = __$EvolutionRequiresCopyWithImpl;
@override @useResult
$Res call({
 bool atLevelCap, int minAscension
});




}
/// @nodoc
class __$EvolutionRequiresCopyWithImpl<$Res>
    implements _$EvolutionRequiresCopyWith<$Res> {
  __$EvolutionRequiresCopyWithImpl(this._self, this._then);

  final _EvolutionRequires _self;
  final $Res Function(_EvolutionRequires) _then;

/// Create a copy of EvolutionRequires
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? atLevelCap = null,Object? minAscension = null,}) {
  return _then(_EvolutionRequires(
atLevelCap: null == atLevelCap ? _self.atLevelCap : atLevelCap // ignore: cast_nullable_to_non_nullable
as bool,minAscension: null == minAscension ? _self.minAscension : minAscension // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$SynergiesFile {

@JsonKey(name: r'$schema') String get schema; String get dataVersion; String get source; Map<String, PantheonBonus> get pantheon; Map<String, List<String>> get tabletByRole; BalancedCourt get balancedCourt; String get counts;
/// Create a copy of SynergiesFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SynergiesFileCopyWith<SynergiesFile> get copyWith => _$SynergiesFileCopyWithImpl<SynergiesFile>(this as SynergiesFile, _$identity);

  /// Serializes this SynergiesFile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SynergiesFile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SynergiesFile&&(identical(other.schema, _this.schema) || other.schema == _this.schema)&&(identical(other.dataVersion, _this.dataVersion) || other.dataVersion == _this.dataVersion)&&(identical(other.source, _this.source) || other.source == _this.source)&&const DeepCollectionEquality().equals(other.pantheon, _this.pantheon)&&const DeepCollectionEquality().equals(other.tabletByRole, _this.tabletByRole)&&(identical(other.balancedCourt, _this.balancedCourt) || other.balancedCourt == _this.balancedCourt)&&(identical(other.counts, _this.counts) || other.counts == _this.counts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SynergiesFile;
  return Object.hash(runtimeType,_this.schema,_this.dataVersion,_this.source,const DeepCollectionEquality().hash(_this.pantheon),const DeepCollectionEquality().hash(_this.tabletByRole),_this.balancedCourt,_this.counts);
}

@override
String toString() {
  final _this = this as SynergiesFile;
  return 'SynergiesFile(schema: ${_this.schema}, dataVersion: ${_this.dataVersion}, source: ${_this.source}, pantheon: ${_this.pantheon}, tabletByRole: ${_this.tabletByRole}, balancedCourt: ${_this.balancedCourt}, counts: ${_this.counts})';
}


}

/// @nodoc
abstract mixin class $SynergiesFileCopyWith<$Res>  {
  factory $SynergiesFileCopyWith(SynergiesFile value, $Res Function(SynergiesFile) _then) = _$SynergiesFileCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: r'$schema') String schema, String dataVersion, String source, Map<String, PantheonBonus> pantheon, Map<String, List<String>> tabletByRole, BalancedCourt balancedCourt, String counts
});


$BalancedCourtCopyWith<$Res> get balancedCourt;

}
/// @nodoc
class _$SynergiesFileCopyWithImpl<$Res>
    implements $SynergiesFileCopyWith<$Res> {
  _$SynergiesFileCopyWithImpl(this._self, this._then);

  final SynergiesFile _self;
  final $Res Function(SynergiesFile) _then;

/// Create a copy of SynergiesFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schema = null,Object? dataVersion = null,Object? source = null,Object? pantheon = null,Object? tabletByRole = null,Object? balancedCourt = null,Object? counts = null,}) {
  return _then(SynergiesFile(
schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,dataVersion: null == dataVersion ? _self.dataVersion : dataVersion // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,pantheon: null == pantheon ? _self.pantheon : pantheon // ignore: cast_nullable_to_non_nullable
as Map<String, PantheonBonus>,tabletByRole: null == tabletByRole ? _self.tabletByRole : tabletByRole // ignore: cast_nullable_to_non_nullable
as Map<String, List<String>>,balancedCourt: null == balancedCourt ? _self.balancedCourt : balancedCourt // ignore: cast_nullable_to_non_nullable
as BalancedCourt,counts: null == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of SynergiesFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BalancedCourtCopyWith<$Res> get balancedCourt {
  
  return $BalancedCourtCopyWith<$Res>(_self.balancedCourt, (value) {
    return _then(_self.copyWith(balancedCourt: value));
  });
}
}


/// Adds pattern-matching-related methods to [SynergiesFile].
extension SynergiesFilePatterns on SynergiesFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SynergiesFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SynergiesFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SynergiesFile value)  $default,){
final _that = this;
switch (_that) {
case _SynergiesFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SynergiesFile value)?  $default,){
final _that = this;
switch (_that) {
case _SynergiesFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  Map<String, PantheonBonus> pantheon,  Map<String, List<String>> tabletByRole,  BalancedCourt balancedCourt,  String counts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SynergiesFile() when $default != null:
return $default(_that.schema,_that.dataVersion,_that.source,_that.pantheon,_that.tabletByRole,_that.balancedCourt,_that.counts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  Map<String, PantheonBonus> pantheon,  Map<String, List<String>> tabletByRole,  BalancedCourt balancedCourt,  String counts)  $default,) {final _that = this;
switch (_that) {
case _SynergiesFile():
return $default(_that.schema,_that.dataVersion,_that.source,_that.pantheon,_that.tabletByRole,_that.balancedCourt,_that.counts);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  Map<String, PantheonBonus> pantheon,  Map<String, List<String>> tabletByRole,  BalancedCourt balancedCourt,  String counts)?  $default,) {final _that = this;
switch (_that) {
case _SynergiesFile() when $default != null:
return $default(_that.schema,_that.dataVersion,_that.source,_that.pantheon,_that.tabletByRole,_that.balancedCourt,_that.counts);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SynergiesFile implements SynergiesFile {
  const _SynergiesFile({@JsonKey(name: r'$schema') required this.schema, required this.dataVersion, required this.source, required  Map<String, PantheonBonus> pantheon, required  Map<String, List<String>> tabletByRole, required this.balancedCourt, required this.counts}): _pantheon = pantheon,_tabletByRole = tabletByRole;
  factory _SynergiesFile.fromJson(Map<String, dynamic> json) => _$SynergiesFileFromJson(json);

@override@JsonKey(name: r'$schema') final  String schema;
@override final  String dataVersion;
@override final  String source;
 final  Map<String, PantheonBonus> _pantheon;
@override Map<String, PantheonBonus> get pantheon {
  if (_pantheon is EqualUnmodifiableMapView) return _pantheon;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_pantheon);
}

 final  Map<String, List<String>> _tabletByRole;
@override Map<String, List<String>> get tabletByRole {
  if (_tabletByRole is EqualUnmodifiableMapView) return _tabletByRole;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_tabletByRole);
}

@override final  BalancedCourt balancedCourt;
@override final  String counts;

/// Create a copy of SynergiesFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SynergiesFileCopyWith<_SynergiesFile> get copyWith => __$SynergiesFileCopyWithImpl<_SynergiesFile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SynergiesFileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SynergiesFile&&(identical(other.schema, schema) || other.schema == schema)&&(identical(other.dataVersion, dataVersion) || other.dataVersion == dataVersion)&&(identical(other.source, source) || other.source == source)&&const DeepCollectionEquality().equals(other.pantheon, _pantheon)&&const DeepCollectionEquality().equals(other.tabletByRole, _tabletByRole)&&(identical(other.balancedCourt, balancedCourt) || other.balancedCourt == balancedCourt)&&(identical(other.counts, counts) || other.counts == counts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,schema,dataVersion,source,const DeepCollectionEquality().hash(_pantheon),const DeepCollectionEquality().hash(_tabletByRole),balancedCourt,counts);
}

@override
String toString() {
    return 'SynergiesFile(schema: $schema, dataVersion: $dataVersion, source: $source, pantheon: $pantheon, tabletByRole: $tabletByRole, balancedCourt: $balancedCourt, counts: $counts)';
}


}

/// @nodoc
abstract mixin class _$SynergiesFileCopyWith<$Res> implements $SynergiesFileCopyWith<$Res> {
  factory _$SynergiesFileCopyWith(_SynergiesFile value, $Res Function(_SynergiesFile) _then) = __$SynergiesFileCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: r'$schema') String schema, String dataVersion, String source, Map<String, PantheonBonus> pantheon, Map<String, List<String>> tabletByRole, BalancedCourt balancedCourt, String counts
});


@override $BalancedCourtCopyWith<$Res> get balancedCourt;

}
/// @nodoc
class __$SynergiesFileCopyWithImpl<$Res>
    implements _$SynergiesFileCopyWith<$Res> {
  __$SynergiesFileCopyWithImpl(this._self, this._then);

  final _SynergiesFile _self;
  final $Res Function(_SynergiesFile) _then;

/// Create a copy of SynergiesFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schema = null,Object? dataVersion = null,Object? source = null,Object? pantheon = null,Object? tabletByRole = null,Object? balancedCourt = null,Object? counts = null,}) {
  return _then(_SynergiesFile(
schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,dataVersion: null == dataVersion ? _self.dataVersion : dataVersion // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,pantheon: null == pantheon ? _self._pantheon : pantheon // ignore: cast_nullable_to_non_nullable
as Map<String, PantheonBonus>,tabletByRole: null == tabletByRole ? _self._tabletByRole : tabletByRole // ignore: cast_nullable_to_non_nullable
as Map<String, List<String>>,balancedCourt: null == balancedCourt ? _self.balancedCourt : balancedCourt // ignore: cast_nullable_to_non_nullable
as BalancedCourt,counts: null == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of SynergiesFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BalancedCourtCopyWith<$Res> get balancedCourt {
  
  return $BalancedCourtCopyWith<$Res>(_self.balancedCourt, (value) {
    return _then(_self.copyWith(balancedCourt: value));
  });
}
}


/// @nodoc
mixin _$PantheonBonus {

 String get stat;/// Units of the pantheon in the squad (2, 3, 4) → percent points.
 Map<int, num> get pct; Map<int, SynergyPassive> get passive;
/// Create a copy of PantheonBonus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PantheonBonusCopyWith<PantheonBonus> get copyWith => _$PantheonBonusCopyWithImpl<PantheonBonus>(this as PantheonBonus, _$identity);

  /// Serializes this PantheonBonus to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PantheonBonus;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PantheonBonus&&(identical(other.stat, _this.stat) || other.stat == _this.stat)&&const DeepCollectionEquality().equals(other.pct, _this.pct)&&const DeepCollectionEquality().equals(other.passive, _this.passive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PantheonBonus;
  return Object.hash(runtimeType,_this.stat,const DeepCollectionEquality().hash(_this.pct),const DeepCollectionEquality().hash(_this.passive));
}

@override
String toString() {
  final _this = this as PantheonBonus;
  return 'PantheonBonus(stat: ${_this.stat}, pct: ${_this.pct}, passive: ${_this.passive})';
}


}

/// @nodoc
abstract mixin class $PantheonBonusCopyWith<$Res>  {
  factory $PantheonBonusCopyWith(PantheonBonus value, $Res Function(PantheonBonus) _then) = _$PantheonBonusCopyWithImpl;
@useResult
$Res call({
 String stat, Map<int, num> pct, Map<int, SynergyPassive> passive
});




}
/// @nodoc
class _$PantheonBonusCopyWithImpl<$Res>
    implements $PantheonBonusCopyWith<$Res> {
  _$PantheonBonusCopyWithImpl(this._self, this._then);

  final PantheonBonus _self;
  final $Res Function(PantheonBonus) _then;

/// Create a copy of PantheonBonus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stat = null,Object? pct = null,Object? passive = null,}) {
  return _then(PantheonBonus(
stat: null == stat ? _self.stat : stat // ignore: cast_nullable_to_non_nullable
as String,pct: null == pct ? _self.pct : pct // ignore: cast_nullable_to_non_nullable
as Map<int, num>,passive: null == passive ? _self.passive : passive // ignore: cast_nullable_to_non_nullable
as Map<int, SynergyPassive>,
  ));
}

}


/// Adds pattern-matching-related methods to [PantheonBonus].
extension PantheonBonusPatterns on PantheonBonus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PantheonBonus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PantheonBonus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PantheonBonus value)  $default,){
final _that = this;
switch (_that) {
case _PantheonBonus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PantheonBonus value)?  $default,){
final _that = this;
switch (_that) {
case _PantheonBonus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String stat,  Map<int, num> pct,  Map<int, SynergyPassive> passive)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PantheonBonus() when $default != null:
return $default(_that.stat,_that.pct,_that.passive);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String stat,  Map<int, num> pct,  Map<int, SynergyPassive> passive)  $default,) {final _that = this;
switch (_that) {
case _PantheonBonus():
return $default(_that.stat,_that.pct,_that.passive);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String stat,  Map<int, num> pct,  Map<int, SynergyPassive> passive)?  $default,) {final _that = this;
switch (_that) {
case _PantheonBonus() when $default != null:
return $default(_that.stat,_that.pct,_that.passive);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PantheonBonus implements PantheonBonus {
  const _PantheonBonus({required this.stat, required  Map<int, num> pct, required  Map<int, SynergyPassive> passive}): _pct = pct,_passive = passive;
  factory _PantheonBonus.fromJson(Map<String, dynamic> json) => _$PantheonBonusFromJson(json);

@override final  String stat;
/// Units of the pantheon in the squad (2, 3, 4) → percent points.
 final  Map<int, num> _pct;
/// Units of the pantheon in the squad (2, 3, 4) → percent points.
@override Map<int, num> get pct {
  if (_pct is EqualUnmodifiableMapView) return _pct;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_pct);
}

 final  Map<int, SynergyPassive> _passive;
@override Map<int, SynergyPassive> get passive {
  if (_passive is EqualUnmodifiableMapView) return _passive;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_passive);
}


/// Create a copy of PantheonBonus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PantheonBonusCopyWith<_PantheonBonus> get copyWith => __$PantheonBonusCopyWithImpl<_PantheonBonus>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PantheonBonusToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PantheonBonus&&(identical(other.stat, stat) || other.stat == stat)&&const DeepCollectionEquality().equals(other.pct, _pct)&&const DeepCollectionEquality().equals(other.passive, _passive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,stat,const DeepCollectionEquality().hash(_pct),const DeepCollectionEquality().hash(_passive));
}

@override
String toString() {
    return 'PantheonBonus(stat: $stat, pct: $pct, passive: $passive)';
}


}

/// @nodoc
abstract mixin class _$PantheonBonusCopyWith<$Res> implements $PantheonBonusCopyWith<$Res> {
  factory _$PantheonBonusCopyWith(_PantheonBonus value, $Res Function(_PantheonBonus) _then) = __$PantheonBonusCopyWithImpl;
@override @useResult
$Res call({
 String stat, Map<int, num> pct, Map<int, SynergyPassive> passive
});




}
/// @nodoc
class __$PantheonBonusCopyWithImpl<$Res>
    implements _$PantheonBonusCopyWith<$Res> {
  __$PantheonBonusCopyWithImpl(this._self, this._then);

  final _PantheonBonus _self;
  final $Res Function(_PantheonBonus) _then;

/// Create a copy of PantheonBonus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stat = null,Object? pct = null,Object? passive = null,}) {
  return _then(_PantheonBonus(
stat: null == stat ? _self.stat : stat // ignore: cast_nullable_to_non_nullable
as String,pct: null == pct ? _self._pct : pct // ignore: cast_nullable_to_non_nullable
as Map<int, num>,passive: null == passive ? _self._passive : passive // ignore: cast_nullable_to_non_nullable
as Map<int, SynergyPassive>,
  ));
}


}


/// @nodoc
mixin _$SynergyPassive {

 String get id; List<Effect> get effects;
/// Create a copy of SynergyPassive
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SynergyPassiveCopyWith<SynergyPassive> get copyWith => _$SynergyPassiveCopyWithImpl<SynergyPassive>(this as SynergyPassive, _$identity);

  /// Serializes this SynergyPassive to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SynergyPassive;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SynergyPassive&&(identical(other.id, _this.id) || other.id == _this.id)&&const DeepCollectionEquality().equals(other.effects, _this.effects));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SynergyPassive;
  return Object.hash(runtimeType,_this.id,const DeepCollectionEquality().hash(_this.effects));
}

@override
String toString() {
  final _this = this as SynergyPassive;
  return 'SynergyPassive(id: ${_this.id}, effects: ${_this.effects})';
}


}

/// @nodoc
abstract mixin class $SynergyPassiveCopyWith<$Res>  {
  factory $SynergyPassiveCopyWith(SynergyPassive value, $Res Function(SynergyPassive) _then) = _$SynergyPassiveCopyWithImpl;
@useResult
$Res call({
 String id, List<Effect> effects
});




}
/// @nodoc
class _$SynergyPassiveCopyWithImpl<$Res>
    implements $SynergyPassiveCopyWith<$Res> {
  _$SynergyPassiveCopyWithImpl(this._self, this._then);

  final SynergyPassive _self;
  final $Res Function(SynergyPassive) _then;

/// Create a copy of SynergyPassive
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? effects = null,}) {
  return _then(SynergyPassive(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,effects: null == effects ? _self.effects : effects // ignore: cast_nullable_to_non_nullable
as List<Effect>,
  ));
}

}


/// Adds pattern-matching-related methods to [SynergyPassive].
extension SynergyPassivePatterns on SynergyPassive {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SynergyPassive value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SynergyPassive() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SynergyPassive value)  $default,){
final _that = this;
switch (_that) {
case _SynergyPassive():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SynergyPassive value)?  $default,){
final _that = this;
switch (_that) {
case _SynergyPassive() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  List<Effect> effects)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SynergyPassive() when $default != null:
return $default(_that.id,_that.effects);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  List<Effect> effects)  $default,) {final _that = this;
switch (_that) {
case _SynergyPassive():
return $default(_that.id,_that.effects);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  List<Effect> effects)?  $default,) {final _that = this;
switch (_that) {
case _SynergyPassive() when $default != null:
return $default(_that.id,_that.effects);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SynergyPassive implements SynergyPassive {
  const _SynergyPassive({required this.id, required  List<Effect> effects}): _effects = effects;
  factory _SynergyPassive.fromJson(Map<String, dynamic> json) => _$SynergyPassiveFromJson(json);

@override final  String id;
 final  List<Effect> _effects;
@override List<Effect> get effects {
  if (_effects is EqualUnmodifiableListView) return _effects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_effects);
}


/// Create a copy of SynergyPassive
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SynergyPassiveCopyWith<_SynergyPassive> get copyWith => __$SynergyPassiveCopyWithImpl<_SynergyPassive>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SynergyPassiveToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SynergyPassive&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.effects, _effects));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,const DeepCollectionEquality().hash(_effects));
}

@override
String toString() {
    return 'SynergyPassive(id: $id, effects: $effects)';
}


}

/// @nodoc
abstract mixin class _$SynergyPassiveCopyWith<$Res> implements $SynergyPassiveCopyWith<$Res> {
  factory _$SynergyPassiveCopyWith(_SynergyPassive value, $Res Function(_SynergyPassive) _then) = __$SynergyPassiveCopyWithImpl;
@override @useResult
$Res call({
 String id, List<Effect> effects
});




}
/// @nodoc
class __$SynergyPassiveCopyWithImpl<$Res>
    implements _$SynergyPassiveCopyWith<$Res> {
  __$SynergyPassiveCopyWithImpl(this._self, this._then);

  final _SynergyPassive _self;
  final $Res Function(_SynergyPassive) _then;

/// Create a copy of SynergyPassive
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? effects = null,}) {
  return _then(_SynergyPassive(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,effects: null == effects ? _self._effects : effects // ignore: cast_nullable_to_non_nullable
as List<Effect>,
  ));
}


}


/// @nodoc
mixin _$BalancedCourt {

 num get pctAllStats; List<String> get requiresRoles; String get hybridCountsAs;
/// Create a copy of BalancedCourt
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BalancedCourtCopyWith<BalancedCourt> get copyWith => _$BalancedCourtCopyWithImpl<BalancedCourt>(this as BalancedCourt, _$identity);

  /// Serializes this BalancedCourt to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BalancedCourt;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BalancedCourt&&(identical(other.pctAllStats, _this.pctAllStats) || other.pctAllStats == _this.pctAllStats)&&const DeepCollectionEquality().equals(other.requiresRoles, _this.requiresRoles)&&(identical(other.hybridCountsAs, _this.hybridCountsAs) || other.hybridCountsAs == _this.hybridCountsAs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BalancedCourt;
  return Object.hash(runtimeType,_this.pctAllStats,const DeepCollectionEquality().hash(_this.requiresRoles),_this.hybridCountsAs);
}

@override
String toString() {
  final _this = this as BalancedCourt;
  return 'BalancedCourt(pctAllStats: ${_this.pctAllStats}, requiresRoles: ${_this.requiresRoles}, hybridCountsAs: ${_this.hybridCountsAs})';
}


}

/// @nodoc
abstract mixin class $BalancedCourtCopyWith<$Res>  {
  factory $BalancedCourtCopyWith(BalancedCourt value, $Res Function(BalancedCourt) _then) = _$BalancedCourtCopyWithImpl;
@useResult
$Res call({
 num pctAllStats, List<String> requiresRoles, String hybridCountsAs
});




}
/// @nodoc
class _$BalancedCourtCopyWithImpl<$Res>
    implements $BalancedCourtCopyWith<$Res> {
  _$BalancedCourtCopyWithImpl(this._self, this._then);

  final BalancedCourt _self;
  final $Res Function(BalancedCourt) _then;

/// Create a copy of BalancedCourt
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pctAllStats = null,Object? requiresRoles = null,Object? hybridCountsAs = null,}) {
  return _then(BalancedCourt(
pctAllStats: null == pctAllStats ? _self.pctAllStats : pctAllStats // ignore: cast_nullable_to_non_nullable
as num,requiresRoles: null == requiresRoles ? _self.requiresRoles : requiresRoles // ignore: cast_nullable_to_non_nullable
as List<String>,hybridCountsAs: null == hybridCountsAs ? _self.hybridCountsAs : hybridCountsAs // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BalancedCourt].
extension BalancedCourtPatterns on BalancedCourt {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BalancedCourt value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BalancedCourt() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BalancedCourt value)  $default,){
final _that = this;
switch (_that) {
case _BalancedCourt():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BalancedCourt value)?  $default,){
final _that = this;
switch (_that) {
case _BalancedCourt() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( num pctAllStats,  List<String> requiresRoles,  String hybridCountsAs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BalancedCourt() when $default != null:
return $default(_that.pctAllStats,_that.requiresRoles,_that.hybridCountsAs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( num pctAllStats,  List<String> requiresRoles,  String hybridCountsAs)  $default,) {final _that = this;
switch (_that) {
case _BalancedCourt():
return $default(_that.pctAllStats,_that.requiresRoles,_that.hybridCountsAs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( num pctAllStats,  List<String> requiresRoles,  String hybridCountsAs)?  $default,) {final _that = this;
switch (_that) {
case _BalancedCourt() when $default != null:
return $default(_that.pctAllStats,_that.requiresRoles,_that.hybridCountsAs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BalancedCourt implements BalancedCourt {
  const _BalancedCourt({required this.pctAllStats, required  List<String> requiresRoles, required this.hybridCountsAs}): _requiresRoles = requiresRoles;
  factory _BalancedCourt.fromJson(Map<String, dynamic> json) => _$BalancedCourtFromJson(json);

@override final  num pctAllStats;
 final  List<String> _requiresRoles;
@override List<String> get requiresRoles {
  if (_requiresRoles is EqualUnmodifiableListView) return _requiresRoles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_requiresRoles);
}

@override final  String hybridCountsAs;

/// Create a copy of BalancedCourt
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BalancedCourtCopyWith<_BalancedCourt> get copyWith => __$BalancedCourtCopyWithImpl<_BalancedCourt>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BalancedCourtToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BalancedCourt&&(identical(other.pctAllStats, pctAllStats) || other.pctAllStats == pctAllStats)&&const DeepCollectionEquality().equals(other.requiresRoles, _requiresRoles)&&(identical(other.hybridCountsAs, hybridCountsAs) || other.hybridCountsAs == hybridCountsAs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,pctAllStats,const DeepCollectionEquality().hash(_requiresRoles),hybridCountsAs);
}

@override
String toString() {
    return 'BalancedCourt(pctAllStats: $pctAllStats, requiresRoles: $requiresRoles, hybridCountsAs: $hybridCountsAs)';
}


}

/// @nodoc
abstract mixin class _$BalancedCourtCopyWith<$Res> implements $BalancedCourtCopyWith<$Res> {
  factory _$BalancedCourtCopyWith(_BalancedCourt value, $Res Function(_BalancedCourt) _then) = __$BalancedCourtCopyWithImpl;
@override @useResult
$Res call({
 num pctAllStats, List<String> requiresRoles, String hybridCountsAs
});




}
/// @nodoc
class __$BalancedCourtCopyWithImpl<$Res>
    implements _$BalancedCourtCopyWith<$Res> {
  __$BalancedCourtCopyWithImpl(this._self, this._then);

  final _BalancedCourt _self;
  final $Res Function(_BalancedCourt) _then;

/// Create a copy of BalancedCourt
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pctAllStats = null,Object? requiresRoles = null,Object? hybridCountsAs = null,}) {
  return _then(_BalancedCourt(
pctAllStats: null == pctAllStats ? _self.pctAllStats : pctAllStats // ignore: cast_nullable_to_non_nullable
as num,requiresRoles: null == requiresRoles ? _self._requiresRoles : requiresRoles // ignore: cast_nullable_to_non_nullable
as List<String>,hybridCountsAs: null == hybridCountsAs ? _self.hybridCountsAs : hybridCountsAs // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$BlessingsFile {

@JsonKey(name: r'$schema') String get schema; String get dataVersion; String get source; List<BlessingDef> get blessings; BlessingRules get rules;
/// Create a copy of BlessingsFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BlessingsFileCopyWith<BlessingsFile> get copyWith => _$BlessingsFileCopyWithImpl<BlessingsFile>(this as BlessingsFile, _$identity);

  /// Serializes this BlessingsFile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BlessingsFile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BlessingsFile&&(identical(other.schema, _this.schema) || other.schema == _this.schema)&&(identical(other.dataVersion, _this.dataVersion) || other.dataVersion == _this.dataVersion)&&(identical(other.source, _this.source) || other.source == _this.source)&&const DeepCollectionEquality().equals(other.blessings, _this.blessings)&&(identical(other.rules, _this.rules) || other.rules == _this.rules));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BlessingsFile;
  return Object.hash(runtimeType,_this.schema,_this.dataVersion,_this.source,const DeepCollectionEquality().hash(_this.blessings),_this.rules);
}

@override
String toString() {
  final _this = this as BlessingsFile;
  return 'BlessingsFile(schema: ${_this.schema}, dataVersion: ${_this.dataVersion}, source: ${_this.source}, blessings: ${_this.blessings}, rules: ${_this.rules})';
}


}

/// @nodoc
abstract mixin class $BlessingsFileCopyWith<$Res>  {
  factory $BlessingsFileCopyWith(BlessingsFile value, $Res Function(BlessingsFile) _then) = _$BlessingsFileCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: r'$schema') String schema, String dataVersion, String source, List<BlessingDef> blessings, BlessingRules rules
});


$BlessingRulesCopyWith<$Res> get rules;

}
/// @nodoc
class _$BlessingsFileCopyWithImpl<$Res>
    implements $BlessingsFileCopyWith<$Res> {
  _$BlessingsFileCopyWithImpl(this._self, this._then);

  final BlessingsFile _self;
  final $Res Function(BlessingsFile) _then;

/// Create a copy of BlessingsFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schema = null,Object? dataVersion = null,Object? source = null,Object? blessings = null,Object? rules = null,}) {
  return _then(BlessingsFile(
schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,dataVersion: null == dataVersion ? _self.dataVersion : dataVersion // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,blessings: null == blessings ? _self.blessings : blessings // ignore: cast_nullable_to_non_nullable
as List<BlessingDef>,rules: null == rules ? _self.rules : rules // ignore: cast_nullable_to_non_nullable
as BlessingRules,
  ));
}
/// Create a copy of BlessingsFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BlessingRulesCopyWith<$Res> get rules {
  
  return $BlessingRulesCopyWith<$Res>(_self.rules, (value) {
    return _then(_self.copyWith(rules: value));
  });
}
}


/// Adds pattern-matching-related methods to [BlessingsFile].
extension BlessingsFilePatterns on BlessingsFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BlessingsFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BlessingsFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BlessingsFile value)  $default,){
final _that = this;
switch (_that) {
case _BlessingsFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BlessingsFile value)?  $default,){
final _that = this;
switch (_that) {
case _BlessingsFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  List<BlessingDef> blessings,  BlessingRules rules)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BlessingsFile() when $default != null:
return $default(_that.schema,_that.dataVersion,_that.source,_that.blessings,_that.rules);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  List<BlessingDef> blessings,  BlessingRules rules)  $default,) {final _that = this;
switch (_that) {
case _BlessingsFile():
return $default(_that.schema,_that.dataVersion,_that.source,_that.blessings,_that.rules);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  List<BlessingDef> blessings,  BlessingRules rules)?  $default,) {final _that = this;
switch (_that) {
case _BlessingsFile() when $default != null:
return $default(_that.schema,_that.dataVersion,_that.source,_that.blessings,_that.rules);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BlessingsFile implements BlessingsFile {
  const _BlessingsFile({@JsonKey(name: r'$schema') required this.schema, required this.dataVersion, required this.source, required  List<BlessingDef> blessings, required this.rules}): _blessings = blessings;
  factory _BlessingsFile.fromJson(Map<String, dynamic> json) => _$BlessingsFileFromJson(json);

@override@JsonKey(name: r'$schema') final  String schema;
@override final  String dataVersion;
@override final  String source;
 final  List<BlessingDef> _blessings;
@override List<BlessingDef> get blessings {
  if (_blessings is EqualUnmodifiableListView) return _blessings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_blessings);
}

@override final  BlessingRules rules;

/// Create a copy of BlessingsFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BlessingsFileCopyWith<_BlessingsFile> get copyWith => __$BlessingsFileCopyWithImpl<_BlessingsFile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BlessingsFileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BlessingsFile&&(identical(other.schema, schema) || other.schema == schema)&&(identical(other.dataVersion, dataVersion) || other.dataVersion == dataVersion)&&(identical(other.source, source) || other.source == source)&&const DeepCollectionEquality().equals(other.blessings, _blessings)&&(identical(other.rules, rules) || other.rules == rules));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,schema,dataVersion,source,const DeepCollectionEquality().hash(_blessings),rules);
}

@override
String toString() {
    return 'BlessingsFile(schema: $schema, dataVersion: $dataVersion, source: $source, blessings: $blessings, rules: $rules)';
}


}

/// @nodoc
abstract mixin class _$BlessingsFileCopyWith<$Res> implements $BlessingsFileCopyWith<$Res> {
  factory _$BlessingsFileCopyWith(_BlessingsFile value, $Res Function(_BlessingsFile) _then) = __$BlessingsFileCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: r'$schema') String schema, String dataVersion, String source, List<BlessingDef> blessings, BlessingRules rules
});


@override $BlessingRulesCopyWith<$Res> get rules;

}
/// @nodoc
class __$BlessingsFileCopyWithImpl<$Res>
    implements _$BlessingsFileCopyWith<$Res> {
  __$BlessingsFileCopyWithImpl(this._self, this._then);

  final _BlessingsFile _self;
  final $Res Function(_BlessingsFile) _then;

/// Create a copy of BlessingsFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schema = null,Object? dataVersion = null,Object? source = null,Object? blessings = null,Object? rules = null,}) {
  return _then(_BlessingsFile(
schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,dataVersion: null == dataVersion ? _self.dataVersion : dataVersion // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,blessings: null == blessings ? _self._blessings : blessings // ignore: cast_nullable_to_non_nullable
as List<BlessingDef>,rules: null == rules ? _self.rules : rules // ignore: cast_nullable_to_non_nullable
as BlessingRules,
  ));
}

/// Create a copy of BlessingsFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BlessingRulesCopyWith<$Res> get rules {
  
  return $BlessingRulesCopyWith<$Res>(_self.rules, (value) {
    return _then(_self.copyWith(rules: value));
  });
}
}


/// @nodoc
mixin _$BlessingDef {

 String get id; String get nameKey; String get rarity; List<String> get tags; List<Effect> get effects;
/// Create a copy of BlessingDef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BlessingDefCopyWith<BlessingDef> get copyWith => _$BlessingDefCopyWithImpl<BlessingDef>(this as BlessingDef, _$identity);

  /// Serializes this BlessingDef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BlessingDef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BlessingDef&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nameKey, _this.nameKey) || other.nameKey == _this.nameKey)&&(identical(other.rarity, _this.rarity) || other.rarity == _this.rarity)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&const DeepCollectionEquality().equals(other.effects, _this.effects));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BlessingDef;
  return Object.hash(runtimeType,_this.id,_this.nameKey,_this.rarity,const DeepCollectionEquality().hash(_this.tags),const DeepCollectionEquality().hash(_this.effects));
}

@override
String toString() {
  final _this = this as BlessingDef;
  return 'BlessingDef(id: ${_this.id}, nameKey: ${_this.nameKey}, rarity: ${_this.rarity}, tags: ${_this.tags}, effects: ${_this.effects})';
}


}

/// @nodoc
abstract mixin class $BlessingDefCopyWith<$Res>  {
  factory $BlessingDefCopyWith(BlessingDef value, $Res Function(BlessingDef) _then) = _$BlessingDefCopyWithImpl;
@useResult
$Res call({
 String id, String nameKey, String rarity, List<String> tags, List<Effect> effects
});




}
/// @nodoc
class _$BlessingDefCopyWithImpl<$Res>
    implements $BlessingDefCopyWith<$Res> {
  _$BlessingDefCopyWithImpl(this._self, this._then);

  final BlessingDef _self;
  final $Res Function(BlessingDef) _then;

/// Create a copy of BlessingDef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nameKey = null,Object? rarity = null,Object? tags = null,Object? effects = null,}) {
  return _then(BlessingDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameKey: null == nameKey ? _self.nameKey : nameKey // ignore: cast_nullable_to_non_nullable
as String,rarity: null == rarity ? _self.rarity : rarity // ignore: cast_nullable_to_non_nullable
as String,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,effects: null == effects ? _self.effects : effects // ignore: cast_nullable_to_non_nullable
as List<Effect>,
  ));
}

}


/// Adds pattern-matching-related methods to [BlessingDef].
extension BlessingDefPatterns on BlessingDef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BlessingDef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BlessingDef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BlessingDef value)  $default,){
final _that = this;
switch (_that) {
case _BlessingDef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BlessingDef value)?  $default,){
final _that = this;
switch (_that) {
case _BlessingDef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String nameKey,  String rarity,  List<String> tags,  List<Effect> effects)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BlessingDef() when $default != null:
return $default(_that.id,_that.nameKey,_that.rarity,_that.tags,_that.effects);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String nameKey,  String rarity,  List<String> tags,  List<Effect> effects)  $default,) {final _that = this;
switch (_that) {
case _BlessingDef():
return $default(_that.id,_that.nameKey,_that.rarity,_that.tags,_that.effects);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String nameKey,  String rarity,  List<String> tags,  List<Effect> effects)?  $default,) {final _that = this;
switch (_that) {
case _BlessingDef() when $default != null:
return $default(_that.id,_that.nameKey,_that.rarity,_that.tags,_that.effects);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BlessingDef implements BlessingDef {
  const _BlessingDef({required this.id, required this.nameKey, required this.rarity, required  List<String> tags, required  List<Effect> effects}): _tags = tags,_effects = effects;
  factory _BlessingDef.fromJson(Map<String, dynamic> json) => _$BlessingDefFromJson(json);

@override final  String id;
@override final  String nameKey;
@override final  String rarity;
 final  List<String> _tags;
@override List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

 final  List<Effect> _effects;
@override List<Effect> get effects {
  if (_effects is EqualUnmodifiableListView) return _effects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_effects);
}


/// Create a copy of BlessingDef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BlessingDefCopyWith<_BlessingDef> get copyWith => __$BlessingDefCopyWithImpl<_BlessingDef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BlessingDefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BlessingDef&&(identical(other.id, id) || other.id == id)&&(identical(other.nameKey, nameKey) || other.nameKey == nameKey)&&(identical(other.rarity, rarity) || other.rarity == rarity)&&const DeepCollectionEquality().equals(other.tags, _tags)&&const DeepCollectionEquality().equals(other.effects, _effects));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,nameKey,rarity,const DeepCollectionEquality().hash(_tags),const DeepCollectionEquality().hash(_effects));
}

@override
String toString() {
    return 'BlessingDef(id: $id, nameKey: $nameKey, rarity: $rarity, tags: $tags, effects: $effects)';
}


}

/// @nodoc
abstract mixin class _$BlessingDefCopyWith<$Res> implements $BlessingDefCopyWith<$Res> {
  factory _$BlessingDefCopyWith(_BlessingDef value, $Res Function(_BlessingDef) _then) = __$BlessingDefCopyWithImpl;
@override @useResult
$Res call({
 String id, String nameKey, String rarity, List<String> tags, List<Effect> effects
});




}
/// @nodoc
class __$BlessingDefCopyWithImpl<$Res>
    implements _$BlessingDefCopyWith<$Res> {
  __$BlessingDefCopyWithImpl(this._self, this._then);

  final _BlessingDef _self;
  final $Res Function(_BlessingDef) _then;

/// Create a copy of BlessingDef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nameKey = null,Object? rarity = null,Object? tags = null,Object? effects = null,}) {
  return _then(_BlessingDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameKey: null == nameKey ? _self.nameKey : nameKey // ignore: cast_nullable_to_non_nullable
as String,rarity: null == rarity ? _self.rarity : rarity // ignore: cast_nullable_to_non_nullable
as String,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,effects: null == effects ? _self._effects : effects // ignore: cast_nullable_to_non_nullable
as List<Effect>,
  ));
}


}


/// @nodoc
mixin _$BlessingRules {

 Map<String, double> get rarityOdds; Map<String, int> get cost; Attunement get attunement; List<String> get unscaled; List<String> get parked;
/// Create a copy of BlessingRules
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BlessingRulesCopyWith<BlessingRules> get copyWith => _$BlessingRulesCopyWithImpl<BlessingRules>(this as BlessingRules, _$identity);

  /// Serializes this BlessingRules to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BlessingRules;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BlessingRules&&const DeepCollectionEquality().equals(other.rarityOdds, _this.rarityOdds)&&const DeepCollectionEquality().equals(other.cost, _this.cost)&&(identical(other.attunement, _this.attunement) || other.attunement == _this.attunement)&&const DeepCollectionEquality().equals(other.unscaled, _this.unscaled)&&const DeepCollectionEquality().equals(other.parked, _this.parked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BlessingRules;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.rarityOdds),const DeepCollectionEquality().hash(_this.cost),_this.attunement,const DeepCollectionEquality().hash(_this.unscaled),const DeepCollectionEquality().hash(_this.parked));
}

@override
String toString() {
  final _this = this as BlessingRules;
  return 'BlessingRules(rarityOdds: ${_this.rarityOdds}, cost: ${_this.cost}, attunement: ${_this.attunement}, unscaled: ${_this.unscaled}, parked: ${_this.parked})';
}


}

/// @nodoc
abstract mixin class $BlessingRulesCopyWith<$Res>  {
  factory $BlessingRulesCopyWith(BlessingRules value, $Res Function(BlessingRules) _then) = _$BlessingRulesCopyWithImpl;
@useResult
$Res call({
 Map<String, double> rarityOdds, Map<String, int> cost, Attunement attunement, List<String> unscaled, List<String> parked
});


$AttunementCopyWith<$Res> get attunement;

}
/// @nodoc
class _$BlessingRulesCopyWithImpl<$Res>
    implements $BlessingRulesCopyWith<$Res> {
  _$BlessingRulesCopyWithImpl(this._self, this._then);

  final BlessingRules _self;
  final $Res Function(BlessingRules) _then;

/// Create a copy of BlessingRules
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rarityOdds = null,Object? cost = null,Object? attunement = null,Object? unscaled = null,Object? parked = null,}) {
  return _then(BlessingRules(
rarityOdds: null == rarityOdds ? _self.rarityOdds : rarityOdds // ignore: cast_nullable_to_non_nullable
as Map<String, double>,cost: null == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as Map<String, int>,attunement: null == attunement ? _self.attunement : attunement // ignore: cast_nullable_to_non_nullable
as Attunement,unscaled: null == unscaled ? _self.unscaled : unscaled // ignore: cast_nullable_to_non_nullable
as List<String>,parked: null == parked ? _self.parked : parked // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}
/// Create a copy of BlessingRules
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AttunementCopyWith<$Res> get attunement {
  
  return $AttunementCopyWith<$Res>(_self.attunement, (value) {
    return _then(_self.copyWith(attunement: value));
  });
}
}


/// Adds pattern-matching-related methods to [BlessingRules].
extension BlessingRulesPatterns on BlessingRules {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BlessingRules value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BlessingRules() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BlessingRules value)  $default,){
final _that = this;
switch (_that) {
case _BlessingRules():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BlessingRules value)?  $default,){
final _that = this;
switch (_that) {
case _BlessingRules() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, double> rarityOdds,  Map<String, int> cost,  Attunement attunement,  List<String> unscaled,  List<String> parked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BlessingRules() when $default != null:
return $default(_that.rarityOdds,_that.cost,_that.attunement,_that.unscaled,_that.parked);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, double> rarityOdds,  Map<String, int> cost,  Attunement attunement,  List<String> unscaled,  List<String> parked)  $default,) {final _that = this;
switch (_that) {
case _BlessingRules():
return $default(_that.rarityOdds,_that.cost,_that.attunement,_that.unscaled,_that.parked);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, double> rarityOdds,  Map<String, int> cost,  Attunement attunement,  List<String> unscaled,  List<String> parked)?  $default,) {final _that = this;
switch (_that) {
case _BlessingRules() when $default != null:
return $default(_that.rarityOdds,_that.cost,_that.attunement,_that.unscaled,_that.parked);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BlessingRules implements BlessingRules {
  const _BlessingRules({required  Map<String, double> rarityOdds, required  Map<String, int> cost, required this.attunement, required  List<String> unscaled, required  List<String> parked}): _rarityOdds = rarityOdds,_cost = cost,_unscaled = unscaled,_parked = parked;
  factory _BlessingRules.fromJson(Map<String, dynamic> json) => _$BlessingRulesFromJson(json);

 final  Map<String, double> _rarityOdds;
@override Map<String, double> get rarityOdds {
  if (_rarityOdds is EqualUnmodifiableMapView) return _rarityOdds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_rarityOdds);
}

 final  Map<String, int> _cost;
@override Map<String, int> get cost {
  if (_cost is EqualUnmodifiableMapView) return _cost;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_cost);
}

@override final  Attunement attunement;
 final  List<String> _unscaled;
@override List<String> get unscaled {
  if (_unscaled is EqualUnmodifiableListView) return _unscaled;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_unscaled);
}

 final  List<String> _parked;
@override List<String> get parked {
  if (_parked is EqualUnmodifiableListView) return _parked;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_parked);
}


/// Create a copy of BlessingRules
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BlessingRulesCopyWith<_BlessingRules> get copyWith => __$BlessingRulesCopyWithImpl<_BlessingRules>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BlessingRulesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BlessingRules&&const DeepCollectionEquality().equals(other.rarityOdds, _rarityOdds)&&const DeepCollectionEquality().equals(other.cost, _cost)&&(identical(other.attunement, attunement) || other.attunement == attunement)&&const DeepCollectionEquality().equals(other.unscaled, _unscaled)&&const DeepCollectionEquality().equals(other.parked, _parked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_rarityOdds),const DeepCollectionEquality().hash(_cost),attunement,const DeepCollectionEquality().hash(_unscaled),const DeepCollectionEquality().hash(_parked));
}

@override
String toString() {
    return 'BlessingRules(rarityOdds: $rarityOdds, cost: $cost, attunement: $attunement, unscaled: $unscaled, parked: $parked)';
}


}

/// @nodoc
abstract mixin class _$BlessingRulesCopyWith<$Res> implements $BlessingRulesCopyWith<$Res> {
  factory _$BlessingRulesCopyWith(_BlessingRules value, $Res Function(_BlessingRules) _then) = __$BlessingRulesCopyWithImpl;
@override @useResult
$Res call({
 Map<String, double> rarityOdds, Map<String, int> cost, Attunement attunement, List<String> unscaled, List<String> parked
});


@override $AttunementCopyWith<$Res> get attunement;

}
/// @nodoc
class __$BlessingRulesCopyWithImpl<$Res>
    implements _$BlessingRulesCopyWith<$Res> {
  __$BlessingRulesCopyWithImpl(this._self, this._then);

  final _BlessingRules _self;
  final $Res Function(_BlessingRules) _then;

/// Create a copy of BlessingRules
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rarityOdds = null,Object? cost = null,Object? attunement = null,Object? unscaled = null,Object? parked = null,}) {
  return _then(_BlessingRules(
rarityOdds: null == rarityOdds ? _self._rarityOdds : rarityOdds // ignore: cast_nullable_to_non_nullable
as Map<String, double>,cost: null == cost ? _self._cost : cost // ignore: cast_nullable_to_non_nullable
as Map<String, int>,attunement: null == attunement ? _self.attunement : attunement // ignore: cast_nullable_to_non_nullable
as Attunement,unscaled: null == unscaled ? _self._unscaled : unscaled // ignore: cast_nullable_to_non_nullable
as List<String>,parked: null == parked ? _self._parked : parked // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

/// Create a copy of BlessingRules
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AttunementCopyWith<$Res> get attunement {
  
  return $AttunementCopyWith<$Res>(_self.attunement, (value) {
    return _then(_self.copyWith(attunement: value));
  });
}
}


/// @nodoc
mixin _$Attunement {

 double get single; double get hybridBoth; bool get tempoAttunes;
/// Create a copy of Attunement
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttunementCopyWith<Attunement> get copyWith => _$AttunementCopyWithImpl<Attunement>(this as Attunement, _$identity);

  /// Serializes this Attunement to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Attunement;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Attunement&&(identical(other.single, _this.single) || other.single == _this.single)&&(identical(other.hybridBoth, _this.hybridBoth) || other.hybridBoth == _this.hybridBoth)&&(identical(other.tempoAttunes, _this.tempoAttunes) || other.tempoAttunes == _this.tempoAttunes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Attunement;
  return Object.hash(runtimeType,_this.single,_this.hybridBoth,_this.tempoAttunes);
}

@override
String toString() {
  final _this = this as Attunement;
  return 'Attunement(single: ${_this.single}, hybridBoth: ${_this.hybridBoth}, tempoAttunes: ${_this.tempoAttunes})';
}


}

/// @nodoc
abstract mixin class $AttunementCopyWith<$Res>  {
  factory $AttunementCopyWith(Attunement value, $Res Function(Attunement) _then) = _$AttunementCopyWithImpl;
@useResult
$Res call({
 double single, double hybridBoth, bool tempoAttunes
});




}
/// @nodoc
class _$AttunementCopyWithImpl<$Res>
    implements $AttunementCopyWith<$Res> {
  _$AttunementCopyWithImpl(this._self, this._then);

  final Attunement _self;
  final $Res Function(Attunement) _then;

/// Create a copy of Attunement
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? single = null,Object? hybridBoth = null,Object? tempoAttunes = null,}) {
  return _then(Attunement(
single: null == single ? _self.single : single // ignore: cast_nullable_to_non_nullable
as double,hybridBoth: null == hybridBoth ? _self.hybridBoth : hybridBoth // ignore: cast_nullable_to_non_nullable
as double,tempoAttunes: null == tempoAttunes ? _self.tempoAttunes : tempoAttunes // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Attunement].
extension AttunementPatterns on Attunement {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Attunement value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Attunement() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Attunement value)  $default,){
final _that = this;
switch (_that) {
case _Attunement():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Attunement value)?  $default,){
final _that = this;
switch (_that) {
case _Attunement() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double single,  double hybridBoth,  bool tempoAttunes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Attunement() when $default != null:
return $default(_that.single,_that.hybridBoth,_that.tempoAttunes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double single,  double hybridBoth,  bool tempoAttunes)  $default,) {final _that = this;
switch (_that) {
case _Attunement():
return $default(_that.single,_that.hybridBoth,_that.tempoAttunes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double single,  double hybridBoth,  bool tempoAttunes)?  $default,) {final _that = this;
switch (_that) {
case _Attunement() when $default != null:
return $default(_that.single,_that.hybridBoth,_that.tempoAttunes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Attunement implements Attunement {
  const _Attunement({required this.single, required this.hybridBoth, required this.tempoAttunes});
  factory _Attunement.fromJson(Map<String, dynamic> json) => _$AttunementFromJson(json);

@override final  double single;
@override final  double hybridBoth;
@override final  bool tempoAttunes;

/// Create a copy of Attunement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttunementCopyWith<_Attunement> get copyWith => __$AttunementCopyWithImpl<_Attunement>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AttunementToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Attunement&&(identical(other.single, single) || other.single == single)&&(identical(other.hybridBoth, hybridBoth) || other.hybridBoth == hybridBoth)&&(identical(other.tempoAttunes, tempoAttunes) || other.tempoAttunes == tempoAttunes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,single,hybridBoth,tempoAttunes);
}

@override
String toString() {
    return 'Attunement(single: $single, hybridBoth: $hybridBoth, tempoAttunes: $tempoAttunes)';
}


}

/// @nodoc
abstract mixin class _$AttunementCopyWith<$Res> implements $AttunementCopyWith<$Res> {
  factory _$AttunementCopyWith(_Attunement value, $Res Function(_Attunement) _then) = __$AttunementCopyWithImpl;
@override @useResult
$Res call({
 double single, double hybridBoth, bool tempoAttunes
});




}
/// @nodoc
class __$AttunementCopyWithImpl<$Res>
    implements _$AttunementCopyWith<$Res> {
  __$AttunementCopyWithImpl(this._self, this._then);

  final _Attunement _self;
  final $Res Function(_Attunement) _then;

/// Create a copy of Attunement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? single = null,Object? hybridBoth = null,Object? tempoAttunes = null,}) {
  return _then(_Attunement(
single: null == single ? _self.single : single // ignore: cast_nullable_to_non_nullable
as double,hybridBoth: null == hybridBoth ? _self.hybridBoth : hybridBoth // ignore: cast_nullable_to_non_nullable
as double,tempoAttunes: null == tempoAttunes ? _self.tempoAttunes : tempoAttunes // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$PetsFile {

@JsonKey(name: r'$schema') String get schema; String get dataVersion; String get source; List<PetDef> get pets; PetRules get rules; Map<String, EggDef> get eggs;
/// Create a copy of PetsFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PetsFileCopyWith<PetsFile> get copyWith => _$PetsFileCopyWithImpl<PetsFile>(this as PetsFile, _$identity);

  /// Serializes this PetsFile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PetsFile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PetsFile&&(identical(other.schema, _this.schema) || other.schema == _this.schema)&&(identical(other.dataVersion, _this.dataVersion) || other.dataVersion == _this.dataVersion)&&(identical(other.source, _this.source) || other.source == _this.source)&&const DeepCollectionEquality().equals(other.pets, _this.pets)&&(identical(other.rules, _this.rules) || other.rules == _this.rules)&&const DeepCollectionEquality().equals(other.eggs, _this.eggs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PetsFile;
  return Object.hash(runtimeType,_this.schema,_this.dataVersion,_this.source,const DeepCollectionEquality().hash(_this.pets),_this.rules,const DeepCollectionEquality().hash(_this.eggs));
}

@override
String toString() {
  final _this = this as PetsFile;
  return 'PetsFile(schema: ${_this.schema}, dataVersion: ${_this.dataVersion}, source: ${_this.source}, pets: ${_this.pets}, rules: ${_this.rules}, eggs: ${_this.eggs})';
}


}

/// @nodoc
abstract mixin class $PetsFileCopyWith<$Res>  {
  factory $PetsFileCopyWith(PetsFile value, $Res Function(PetsFile) _then) = _$PetsFileCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: r'$schema') String schema, String dataVersion, String source, List<PetDef> pets, PetRules rules, Map<String, EggDef> eggs
});


$PetRulesCopyWith<$Res> get rules;

}
/// @nodoc
class _$PetsFileCopyWithImpl<$Res>
    implements $PetsFileCopyWith<$Res> {
  _$PetsFileCopyWithImpl(this._self, this._then);

  final PetsFile _self;
  final $Res Function(PetsFile) _then;

/// Create a copy of PetsFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schema = null,Object? dataVersion = null,Object? source = null,Object? pets = null,Object? rules = null,Object? eggs = null,}) {
  return _then(PetsFile(
schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,dataVersion: null == dataVersion ? _self.dataVersion : dataVersion // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,pets: null == pets ? _self.pets : pets // ignore: cast_nullable_to_non_nullable
as List<PetDef>,rules: null == rules ? _self.rules : rules // ignore: cast_nullable_to_non_nullable
as PetRules,eggs: null == eggs ? _self.eggs : eggs // ignore: cast_nullable_to_non_nullable
as Map<String, EggDef>,
  ));
}
/// Create a copy of PetsFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetRulesCopyWith<$Res> get rules {
  
  return $PetRulesCopyWith<$Res>(_self.rules, (value) {
    return _then(_self.copyWith(rules: value));
  });
}
}


/// Adds pattern-matching-related methods to [PetsFile].
extension PetsFilePatterns on PetsFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PetsFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PetsFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PetsFile value)  $default,){
final _that = this;
switch (_that) {
case _PetsFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PetsFile value)?  $default,){
final _that = this;
switch (_that) {
case _PetsFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  List<PetDef> pets,  PetRules rules,  Map<String, EggDef> eggs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PetsFile() when $default != null:
return $default(_that.schema,_that.dataVersion,_that.source,_that.pets,_that.rules,_that.eggs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  List<PetDef> pets,  PetRules rules,  Map<String, EggDef> eggs)  $default,) {final _that = this;
switch (_that) {
case _PetsFile():
return $default(_that.schema,_that.dataVersion,_that.source,_that.pets,_that.rules,_that.eggs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  List<PetDef> pets,  PetRules rules,  Map<String, EggDef> eggs)?  $default,) {final _that = this;
switch (_that) {
case _PetsFile() when $default != null:
return $default(_that.schema,_that.dataVersion,_that.source,_that.pets,_that.rules,_that.eggs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PetsFile implements PetsFile {
  const _PetsFile({@JsonKey(name: r'$schema') required this.schema, required this.dataVersion, required this.source, required  List<PetDef> pets, required this.rules, required  Map<String, EggDef> eggs}): _pets = pets,_eggs = eggs;
  factory _PetsFile.fromJson(Map<String, dynamic> json) => _$PetsFileFromJson(json);

@override@JsonKey(name: r'$schema') final  String schema;
@override final  String dataVersion;
@override final  String source;
 final  List<PetDef> _pets;
@override List<PetDef> get pets {
  if (_pets is EqualUnmodifiableListView) return _pets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pets);
}

@override final  PetRules rules;
 final  Map<String, EggDef> _eggs;
@override Map<String, EggDef> get eggs {
  if (_eggs is EqualUnmodifiableMapView) return _eggs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_eggs);
}


/// Create a copy of PetsFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PetsFileCopyWith<_PetsFile> get copyWith => __$PetsFileCopyWithImpl<_PetsFile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PetsFileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PetsFile&&(identical(other.schema, schema) || other.schema == schema)&&(identical(other.dataVersion, dataVersion) || other.dataVersion == dataVersion)&&(identical(other.source, source) || other.source == source)&&const DeepCollectionEquality().equals(other.pets, _pets)&&(identical(other.rules, rules) || other.rules == rules)&&const DeepCollectionEquality().equals(other.eggs, _eggs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,schema,dataVersion,source,const DeepCollectionEquality().hash(_pets),rules,const DeepCollectionEquality().hash(_eggs));
}

@override
String toString() {
    return 'PetsFile(schema: $schema, dataVersion: $dataVersion, source: $source, pets: $pets, rules: $rules, eggs: $eggs)';
}


}

/// @nodoc
abstract mixin class _$PetsFileCopyWith<$Res> implements $PetsFileCopyWith<$Res> {
  factory _$PetsFileCopyWith(_PetsFile value, $Res Function(_PetsFile) _then) = __$PetsFileCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: r'$schema') String schema, String dataVersion, String source, List<PetDef> pets, PetRules rules, Map<String, EggDef> eggs
});


@override $PetRulesCopyWith<$Res> get rules;

}
/// @nodoc
class __$PetsFileCopyWithImpl<$Res>
    implements _$PetsFileCopyWith<$Res> {
  __$PetsFileCopyWithImpl(this._self, this._then);

  final _PetsFile _self;
  final $Res Function(_PetsFile) _then;

/// Create a copy of PetsFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schema = null,Object? dataVersion = null,Object? source = null,Object? pets = null,Object? rules = null,Object? eggs = null,}) {
  return _then(_PetsFile(
schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,dataVersion: null == dataVersion ? _self.dataVersion : dataVersion // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,pets: null == pets ? _self._pets : pets // ignore: cast_nullable_to_non_nullable
as List<PetDef>,rules: null == rules ? _self.rules : rules // ignore: cast_nullable_to_non_nullable
as PetRules,eggs: null == eggs ? _self._eggs : eggs // ignore: cast_nullable_to_non_nullable
as Map<String, EggDef>,
  ));
}

/// Create a copy of PetsFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PetRulesCopyWith<$Res> get rules {
  
  return $PetRulesCopyWith<$Res>(_self.rules, (value) {
    return _then(_self.copyWith(rules: value));
  });
}
}


/// @nodoc
mixin _$PetDef {

 String get id; String get nameKey; String get sprite; String get shinySprite; String get skillNameKey; int get tier; String get element; String get myth; Effect get passive; List<Effect> get active; String get vfx;
/// Create a copy of PetDef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PetDefCopyWith<PetDef> get copyWith => _$PetDefCopyWithImpl<PetDef>(this as PetDef, _$identity);

  /// Serializes this PetDef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PetDef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PetDef&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nameKey, _this.nameKey) || other.nameKey == _this.nameKey)&&(identical(other.sprite, _this.sprite) || other.sprite == _this.sprite)&&(identical(other.shinySprite, _this.shinySprite) || other.shinySprite == _this.shinySprite)&&(identical(other.skillNameKey, _this.skillNameKey) || other.skillNameKey == _this.skillNameKey)&&(identical(other.tier, _this.tier) || other.tier == _this.tier)&&(identical(other.element, _this.element) || other.element == _this.element)&&(identical(other.myth, _this.myth) || other.myth == _this.myth)&&(identical(other.passive, _this.passive) || other.passive == _this.passive)&&const DeepCollectionEquality().equals(other.active, _this.active)&&(identical(other.vfx, _this.vfx) || other.vfx == _this.vfx));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PetDef;
  return Object.hash(runtimeType,_this.id,_this.nameKey,_this.sprite,_this.shinySprite,_this.skillNameKey,_this.tier,_this.element,_this.myth,_this.passive,const DeepCollectionEquality().hash(_this.active),_this.vfx);
}

@override
String toString() {
  final _this = this as PetDef;
  return 'PetDef(id: ${_this.id}, nameKey: ${_this.nameKey}, sprite: ${_this.sprite}, shinySprite: ${_this.shinySprite}, skillNameKey: ${_this.skillNameKey}, tier: ${_this.tier}, element: ${_this.element}, myth: ${_this.myth}, passive: ${_this.passive}, active: ${_this.active}, vfx: ${_this.vfx})';
}


}

/// @nodoc
abstract mixin class $PetDefCopyWith<$Res>  {
  factory $PetDefCopyWith(PetDef value, $Res Function(PetDef) _then) = _$PetDefCopyWithImpl;
@useResult
$Res call({
 String id, String nameKey, String sprite, String shinySprite, String skillNameKey, int tier, String element, String myth, Effect passive, List<Effect> active, String vfx
});


$EffectCopyWith<$Res> get passive;

}
/// @nodoc
class _$PetDefCopyWithImpl<$Res>
    implements $PetDefCopyWith<$Res> {
  _$PetDefCopyWithImpl(this._self, this._then);

  final PetDef _self;
  final $Res Function(PetDef) _then;

/// Create a copy of PetDef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nameKey = null,Object? sprite = null,Object? shinySprite = null,Object? skillNameKey = null,Object? tier = null,Object? element = null,Object? myth = null,Object? passive = null,Object? active = null,Object? vfx = null,}) {
  return _then(PetDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameKey: null == nameKey ? _self.nameKey : nameKey // ignore: cast_nullable_to_non_nullable
as String,sprite: null == sprite ? _self.sprite : sprite // ignore: cast_nullable_to_non_nullable
as String,shinySprite: null == shinySprite ? _self.shinySprite : shinySprite // ignore: cast_nullable_to_non_nullable
as String,skillNameKey: null == skillNameKey ? _self.skillNameKey : skillNameKey // ignore: cast_nullable_to_non_nullable
as String,tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as int,element: null == element ? _self.element : element // ignore: cast_nullable_to_non_nullable
as String,myth: null == myth ? _self.myth : myth // ignore: cast_nullable_to_non_nullable
as String,passive: null == passive ? _self.passive : passive // ignore: cast_nullable_to_non_nullable
as Effect,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as List<Effect>,vfx: null == vfx ? _self.vfx : vfx // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of PetDef
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EffectCopyWith<$Res> get passive {
  
  return $EffectCopyWith<$Res>(_self.passive, (value) {
    return _then(_self.copyWith(passive: value));
  });
}
}


/// Adds pattern-matching-related methods to [PetDef].
extension PetDefPatterns on PetDef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PetDef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PetDef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PetDef value)  $default,){
final _that = this;
switch (_that) {
case _PetDef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PetDef value)?  $default,){
final _that = this;
switch (_that) {
case _PetDef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String nameKey,  String sprite,  String shinySprite,  String skillNameKey,  int tier,  String element,  String myth,  Effect passive,  List<Effect> active,  String vfx)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PetDef() when $default != null:
return $default(_that.id,_that.nameKey,_that.sprite,_that.shinySprite,_that.skillNameKey,_that.tier,_that.element,_that.myth,_that.passive,_that.active,_that.vfx);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String nameKey,  String sprite,  String shinySprite,  String skillNameKey,  int tier,  String element,  String myth,  Effect passive,  List<Effect> active,  String vfx)  $default,) {final _that = this;
switch (_that) {
case _PetDef():
return $default(_that.id,_that.nameKey,_that.sprite,_that.shinySprite,_that.skillNameKey,_that.tier,_that.element,_that.myth,_that.passive,_that.active,_that.vfx);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String nameKey,  String sprite,  String shinySprite,  String skillNameKey,  int tier,  String element,  String myth,  Effect passive,  List<Effect> active,  String vfx)?  $default,) {final _that = this;
switch (_that) {
case _PetDef() when $default != null:
return $default(_that.id,_that.nameKey,_that.sprite,_that.shinySprite,_that.skillNameKey,_that.tier,_that.element,_that.myth,_that.passive,_that.active,_that.vfx);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PetDef implements PetDef {
  const _PetDef({required this.id, required this.nameKey, required this.sprite, required this.shinySprite, required this.skillNameKey, required this.tier, required this.element, required this.myth, required this.passive, required  List<Effect> active, required this.vfx}): _active = active;
  factory _PetDef.fromJson(Map<String, dynamic> json) => _$PetDefFromJson(json);

@override final  String id;
@override final  String nameKey;
@override final  String sprite;
@override final  String shinySprite;
@override final  String skillNameKey;
@override final  int tier;
@override final  String element;
@override final  String myth;
@override final  Effect passive;
 final  List<Effect> _active;
@override List<Effect> get active {
  if (_active is EqualUnmodifiableListView) return _active;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_active);
}

@override final  String vfx;

/// Create a copy of PetDef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PetDefCopyWith<_PetDef> get copyWith => __$PetDefCopyWithImpl<_PetDef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PetDefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PetDef&&(identical(other.id, id) || other.id == id)&&(identical(other.nameKey, nameKey) || other.nameKey == nameKey)&&(identical(other.sprite, sprite) || other.sprite == sprite)&&(identical(other.shinySprite, shinySprite) || other.shinySprite == shinySprite)&&(identical(other.skillNameKey, skillNameKey) || other.skillNameKey == skillNameKey)&&(identical(other.tier, tier) || other.tier == tier)&&(identical(other.element, element) || other.element == element)&&(identical(other.myth, myth) || other.myth == myth)&&(identical(other.passive, passive) || other.passive == passive)&&const DeepCollectionEquality().equals(other.active, _active)&&(identical(other.vfx, vfx) || other.vfx == vfx));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,nameKey,sprite,shinySprite,skillNameKey,tier,element,myth,passive,const DeepCollectionEquality().hash(_active),vfx);
}

@override
String toString() {
    return 'PetDef(id: $id, nameKey: $nameKey, sprite: $sprite, shinySprite: $shinySprite, skillNameKey: $skillNameKey, tier: $tier, element: $element, myth: $myth, passive: $passive, active: $active, vfx: $vfx)';
}


}

/// @nodoc
abstract mixin class _$PetDefCopyWith<$Res> implements $PetDefCopyWith<$Res> {
  factory _$PetDefCopyWith(_PetDef value, $Res Function(_PetDef) _then) = __$PetDefCopyWithImpl;
@override @useResult
$Res call({
 String id, String nameKey, String sprite, String shinySprite, String skillNameKey, int tier, String element, String myth, Effect passive, List<Effect> active, String vfx
});


@override $EffectCopyWith<$Res> get passive;

}
/// @nodoc
class __$PetDefCopyWithImpl<$Res>
    implements _$PetDefCopyWith<$Res> {
  __$PetDefCopyWithImpl(this._self, this._then);

  final _PetDef _self;
  final $Res Function(_PetDef) _then;

/// Create a copy of PetDef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nameKey = null,Object? sprite = null,Object? shinySprite = null,Object? skillNameKey = null,Object? tier = null,Object? element = null,Object? myth = null,Object? passive = null,Object? active = null,Object? vfx = null,}) {
  return _then(_PetDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameKey: null == nameKey ? _self.nameKey : nameKey // ignore: cast_nullable_to_non_nullable
as String,sprite: null == sprite ? _self.sprite : sprite // ignore: cast_nullable_to_non_nullable
as String,shinySprite: null == shinySprite ? _self.shinySprite : shinySprite // ignore: cast_nullable_to_non_nullable
as String,skillNameKey: null == skillNameKey ? _self.skillNameKey : skillNameKey // ignore: cast_nullable_to_non_nullable
as String,tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as int,element: null == element ? _self.element : element // ignore: cast_nullable_to_non_nullable
as String,myth: null == myth ? _self.myth : myth // ignore: cast_nullable_to_non_nullable
as String,passive: null == passive ? _self.passive : passive // ignore: cast_nullable_to_non_nullable
as Effect,active: null == active ? _self._active : active // ignore: cast_nullable_to_non_nullable
as List<Effect>,vfx: null == vfx ? _self.vfx : vfx // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of PetDef
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EffectCopyWith<$Res> get passive {
  
  return $EffectCopyWith<$Res>(_self.passive, (value) {
    return _then(_self.copyWith(passive: value));
  });
}
}


/// @nodoc
mixin _$PetRules {

 int get levelMax; double get levelScaleAtMax; Map<int, double> get ascensionMult; double get shinyMult; num get firstCastS; num get cooldownS; bool get canCrit; int get storageSlots;
/// Create a copy of PetRules
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PetRulesCopyWith<PetRules> get copyWith => _$PetRulesCopyWithImpl<PetRules>(this as PetRules, _$identity);

  /// Serializes this PetRules to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PetRules;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PetRules&&(identical(other.levelMax, _this.levelMax) || other.levelMax == _this.levelMax)&&(identical(other.levelScaleAtMax, _this.levelScaleAtMax) || other.levelScaleAtMax == _this.levelScaleAtMax)&&const DeepCollectionEquality().equals(other.ascensionMult, _this.ascensionMult)&&(identical(other.shinyMult, _this.shinyMult) || other.shinyMult == _this.shinyMult)&&(identical(other.firstCastS, _this.firstCastS) || other.firstCastS == _this.firstCastS)&&(identical(other.cooldownS, _this.cooldownS) || other.cooldownS == _this.cooldownS)&&(identical(other.canCrit, _this.canCrit) || other.canCrit == _this.canCrit)&&(identical(other.storageSlots, _this.storageSlots) || other.storageSlots == _this.storageSlots));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PetRules;
  return Object.hash(runtimeType,_this.levelMax,_this.levelScaleAtMax,const DeepCollectionEquality().hash(_this.ascensionMult),_this.shinyMult,_this.firstCastS,_this.cooldownS,_this.canCrit,_this.storageSlots);
}

@override
String toString() {
  final _this = this as PetRules;
  return 'PetRules(levelMax: ${_this.levelMax}, levelScaleAtMax: ${_this.levelScaleAtMax}, ascensionMult: ${_this.ascensionMult}, shinyMult: ${_this.shinyMult}, firstCastS: ${_this.firstCastS}, cooldownS: ${_this.cooldownS}, canCrit: ${_this.canCrit}, storageSlots: ${_this.storageSlots})';
}


}

/// @nodoc
abstract mixin class $PetRulesCopyWith<$Res>  {
  factory $PetRulesCopyWith(PetRules value, $Res Function(PetRules) _then) = _$PetRulesCopyWithImpl;
@useResult
$Res call({
 int levelMax, double levelScaleAtMax, Map<int, double> ascensionMult, double shinyMult, num firstCastS, num cooldownS, bool canCrit, int storageSlots
});




}
/// @nodoc
class _$PetRulesCopyWithImpl<$Res>
    implements $PetRulesCopyWith<$Res> {
  _$PetRulesCopyWithImpl(this._self, this._then);

  final PetRules _self;
  final $Res Function(PetRules) _then;

/// Create a copy of PetRules
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? levelMax = null,Object? levelScaleAtMax = null,Object? ascensionMult = null,Object? shinyMult = null,Object? firstCastS = null,Object? cooldownS = null,Object? canCrit = null,Object? storageSlots = null,}) {
  return _then(PetRules(
levelMax: null == levelMax ? _self.levelMax : levelMax // ignore: cast_nullable_to_non_nullable
as int,levelScaleAtMax: null == levelScaleAtMax ? _self.levelScaleAtMax : levelScaleAtMax // ignore: cast_nullable_to_non_nullable
as double,ascensionMult: null == ascensionMult ? _self.ascensionMult : ascensionMult // ignore: cast_nullable_to_non_nullable
as Map<int, double>,shinyMult: null == shinyMult ? _self.shinyMult : shinyMult // ignore: cast_nullable_to_non_nullable
as double,firstCastS: null == firstCastS ? _self.firstCastS : firstCastS // ignore: cast_nullable_to_non_nullable
as num,cooldownS: null == cooldownS ? _self.cooldownS : cooldownS // ignore: cast_nullable_to_non_nullable
as num,canCrit: null == canCrit ? _self.canCrit : canCrit // ignore: cast_nullable_to_non_nullable
as bool,storageSlots: null == storageSlots ? _self.storageSlots : storageSlots // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PetRules].
extension PetRulesPatterns on PetRules {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PetRules value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PetRules() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PetRules value)  $default,){
final _that = this;
switch (_that) {
case _PetRules():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PetRules value)?  $default,){
final _that = this;
switch (_that) {
case _PetRules() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int levelMax,  double levelScaleAtMax,  Map<int, double> ascensionMult,  double shinyMult,  num firstCastS,  num cooldownS,  bool canCrit,  int storageSlots)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PetRules() when $default != null:
return $default(_that.levelMax,_that.levelScaleAtMax,_that.ascensionMult,_that.shinyMult,_that.firstCastS,_that.cooldownS,_that.canCrit,_that.storageSlots);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int levelMax,  double levelScaleAtMax,  Map<int, double> ascensionMult,  double shinyMult,  num firstCastS,  num cooldownS,  bool canCrit,  int storageSlots)  $default,) {final _that = this;
switch (_that) {
case _PetRules():
return $default(_that.levelMax,_that.levelScaleAtMax,_that.ascensionMult,_that.shinyMult,_that.firstCastS,_that.cooldownS,_that.canCrit,_that.storageSlots);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int levelMax,  double levelScaleAtMax,  Map<int, double> ascensionMult,  double shinyMult,  num firstCastS,  num cooldownS,  bool canCrit,  int storageSlots)?  $default,) {final _that = this;
switch (_that) {
case _PetRules() when $default != null:
return $default(_that.levelMax,_that.levelScaleAtMax,_that.ascensionMult,_that.shinyMult,_that.firstCastS,_that.cooldownS,_that.canCrit,_that.storageSlots);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PetRules implements PetRules {
  const _PetRules({required this.levelMax, required this.levelScaleAtMax, required  Map<int, double> ascensionMult, required this.shinyMult, required this.firstCastS, required this.cooldownS, required this.canCrit, required this.storageSlots}): _ascensionMult = ascensionMult;
  factory _PetRules.fromJson(Map<String, dynamic> json) => _$PetRulesFromJson(json);

@override final  int levelMax;
@override final  double levelScaleAtMax;
 final  Map<int, double> _ascensionMult;
@override Map<int, double> get ascensionMult {
  if (_ascensionMult is EqualUnmodifiableMapView) return _ascensionMult;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_ascensionMult);
}

@override final  double shinyMult;
@override final  num firstCastS;
@override final  num cooldownS;
@override final  bool canCrit;
@override final  int storageSlots;

/// Create a copy of PetRules
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PetRulesCopyWith<_PetRules> get copyWith => __$PetRulesCopyWithImpl<_PetRules>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PetRulesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PetRules&&(identical(other.levelMax, levelMax) || other.levelMax == levelMax)&&(identical(other.levelScaleAtMax, levelScaleAtMax) || other.levelScaleAtMax == levelScaleAtMax)&&const DeepCollectionEquality().equals(other.ascensionMult, _ascensionMult)&&(identical(other.shinyMult, shinyMult) || other.shinyMult == shinyMult)&&(identical(other.firstCastS, firstCastS) || other.firstCastS == firstCastS)&&(identical(other.cooldownS, cooldownS) || other.cooldownS == cooldownS)&&(identical(other.canCrit, canCrit) || other.canCrit == canCrit)&&(identical(other.storageSlots, storageSlots) || other.storageSlots == storageSlots));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,levelMax,levelScaleAtMax,const DeepCollectionEquality().hash(_ascensionMult),shinyMult,firstCastS,cooldownS,canCrit,storageSlots);
}

@override
String toString() {
    return 'PetRules(levelMax: $levelMax, levelScaleAtMax: $levelScaleAtMax, ascensionMult: $ascensionMult, shinyMult: $shinyMult, firstCastS: $firstCastS, cooldownS: $cooldownS, canCrit: $canCrit, storageSlots: $storageSlots)';
}


}

/// @nodoc
abstract mixin class _$PetRulesCopyWith<$Res> implements $PetRulesCopyWith<$Res> {
  factory _$PetRulesCopyWith(_PetRules value, $Res Function(_PetRules) _then) = __$PetRulesCopyWithImpl;
@override @useResult
$Res call({
 int levelMax, double levelScaleAtMax, Map<int, double> ascensionMult, double shinyMult, num firstCastS, num cooldownS, bool canCrit, int storageSlots
});




}
/// @nodoc
class __$PetRulesCopyWithImpl<$Res>
    implements _$PetRulesCopyWith<$Res> {
  __$PetRulesCopyWithImpl(this._self, this._then);

  final _PetRules _self;
  final $Res Function(_PetRules) _then;

/// Create a copy of PetRules
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? levelMax = null,Object? levelScaleAtMax = null,Object? ascensionMult = null,Object? shinyMult = null,Object? firstCastS = null,Object? cooldownS = null,Object? canCrit = null,Object? storageSlots = null,}) {
  return _then(_PetRules(
levelMax: null == levelMax ? _self.levelMax : levelMax // ignore: cast_nullable_to_non_nullable
as int,levelScaleAtMax: null == levelScaleAtMax ? _self.levelScaleAtMax : levelScaleAtMax // ignore: cast_nullable_to_non_nullable
as double,ascensionMult: null == ascensionMult ? _self._ascensionMult : ascensionMult // ignore: cast_nullable_to_non_nullable
as Map<int, double>,shinyMult: null == shinyMult ? _self.shinyMult : shinyMult // ignore: cast_nullable_to_non_nullable
as double,firstCastS: null == firstCastS ? _self.firstCastS : firstCastS // ignore: cast_nullable_to_non_nullable
as num,cooldownS: null == cooldownS ? _self.cooldownS : cooldownS // ignore: cast_nullable_to_non_nullable
as num,canCrit: null == canCrit ? _self.canCrit : canCrit // ignore: cast_nullable_to_non_nullable
as bool,storageSlots: null == storageSlots ? _self.storageSlots : storageSlots // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$EggDef {

 int get chapter;/// pet id → hatch weight (sums to 1).
 Map<String, double> get pets; double get shinyChance;
/// Create a copy of EggDef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EggDefCopyWith<EggDef> get copyWith => _$EggDefCopyWithImpl<EggDef>(this as EggDef, _$identity);

  /// Serializes this EggDef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EggDef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EggDef&&(identical(other.chapter, _this.chapter) || other.chapter == _this.chapter)&&const DeepCollectionEquality().equals(other.pets, _this.pets)&&(identical(other.shinyChance, _this.shinyChance) || other.shinyChance == _this.shinyChance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EggDef;
  return Object.hash(runtimeType,_this.chapter,const DeepCollectionEquality().hash(_this.pets),_this.shinyChance);
}

@override
String toString() {
  final _this = this as EggDef;
  return 'EggDef(chapter: ${_this.chapter}, pets: ${_this.pets}, shinyChance: ${_this.shinyChance})';
}


}

/// @nodoc
abstract mixin class $EggDefCopyWith<$Res>  {
  factory $EggDefCopyWith(EggDef value, $Res Function(EggDef) _then) = _$EggDefCopyWithImpl;
@useResult
$Res call({
 int chapter, Map<String, double> pets, double shinyChance
});




}
/// @nodoc
class _$EggDefCopyWithImpl<$Res>
    implements $EggDefCopyWith<$Res> {
  _$EggDefCopyWithImpl(this._self, this._then);

  final EggDef _self;
  final $Res Function(EggDef) _then;

/// Create a copy of EggDef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chapter = null,Object? pets = null,Object? shinyChance = null,}) {
  return _then(EggDef(
chapter: null == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as int,pets: null == pets ? _self.pets : pets // ignore: cast_nullable_to_non_nullable
as Map<String, double>,shinyChance: null == shinyChance ? _self.shinyChance : shinyChance // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [EggDef].
extension EggDefPatterns on EggDef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EggDef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EggDef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EggDef value)  $default,){
final _that = this;
switch (_that) {
case _EggDef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EggDef value)?  $default,){
final _that = this;
switch (_that) {
case _EggDef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int chapter,  Map<String, double> pets,  double shinyChance)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EggDef() when $default != null:
return $default(_that.chapter,_that.pets,_that.shinyChance);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int chapter,  Map<String, double> pets,  double shinyChance)  $default,) {final _that = this;
switch (_that) {
case _EggDef():
return $default(_that.chapter,_that.pets,_that.shinyChance);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int chapter,  Map<String, double> pets,  double shinyChance)?  $default,) {final _that = this;
switch (_that) {
case _EggDef() when $default != null:
return $default(_that.chapter,_that.pets,_that.shinyChance);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EggDef implements EggDef {
  const _EggDef({required this.chapter, required  Map<String, double> pets, required this.shinyChance}): _pets = pets;
  factory _EggDef.fromJson(Map<String, dynamic> json) => _$EggDefFromJson(json);

@override final  int chapter;
/// pet id → hatch weight (sums to 1).
 final  Map<String, double> _pets;
/// pet id → hatch weight (sums to 1).
@override Map<String, double> get pets {
  if (_pets is EqualUnmodifiableMapView) return _pets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_pets);
}

@override final  double shinyChance;

/// Create a copy of EggDef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EggDefCopyWith<_EggDef> get copyWith => __$EggDefCopyWithImpl<_EggDef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EggDefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EggDef&&(identical(other.chapter, chapter) || other.chapter == chapter)&&const DeepCollectionEquality().equals(other.pets, _pets)&&(identical(other.shinyChance, shinyChance) || other.shinyChance == shinyChance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,chapter,const DeepCollectionEquality().hash(_pets),shinyChance);
}

@override
String toString() {
    return 'EggDef(chapter: $chapter, pets: $pets, shinyChance: $shinyChance)';
}


}

/// @nodoc
abstract mixin class _$EggDefCopyWith<$Res> implements $EggDefCopyWith<$Res> {
  factory _$EggDefCopyWith(_EggDef value, $Res Function(_EggDef) _then) = __$EggDefCopyWithImpl;
@override @useResult
$Res call({
 int chapter, Map<String, double> pets, double shinyChance
});




}
/// @nodoc
class __$EggDefCopyWithImpl<$Res>
    implements _$EggDefCopyWith<$Res> {
  __$EggDefCopyWithImpl(this._self, this._then);

  final _EggDef _self;
  final $Res Function(_EggDef) _then;

/// Create a copy of EggDef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chapter = null,Object? pets = null,Object? shinyChance = null,}) {
  return _then(_EggDef(
chapter: null == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as int,pets: null == pets ? _self._pets : pets // ignore: cast_nullable_to_non_nullable
as Map<String, double>,shinyChance: null == shinyChance ? _self.shinyChance : shinyChance // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on

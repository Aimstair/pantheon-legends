// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'world.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EnemiesFile {

@JsonKey(name: r'$schema') String get schema; String get dataVersion; String get source; Map<String, Archetype> get archetypes; EliteRules get elite; Map<String, List<Effect>> get eliteSkills; List<EnemyDef> get enemies; Map<int, double> get chapterTweak;
/// Create a copy of EnemiesFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnemiesFileCopyWith<EnemiesFile> get copyWith => _$EnemiesFileCopyWithImpl<EnemiesFile>(this as EnemiesFile, _$identity);

  /// Serializes this EnemiesFile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EnemiesFile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EnemiesFile&&(identical(other.schema, _this.schema) || other.schema == _this.schema)&&(identical(other.dataVersion, _this.dataVersion) || other.dataVersion == _this.dataVersion)&&(identical(other.source, _this.source) || other.source == _this.source)&&const DeepCollectionEquality().equals(other.archetypes, _this.archetypes)&&(identical(other.elite, _this.elite) || other.elite == _this.elite)&&const DeepCollectionEquality().equals(other.eliteSkills, _this.eliteSkills)&&const DeepCollectionEquality().equals(other.enemies, _this.enemies)&&const DeepCollectionEquality().equals(other.chapterTweak, _this.chapterTweak));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EnemiesFile;
  return Object.hash(runtimeType,_this.schema,_this.dataVersion,_this.source,const DeepCollectionEquality().hash(_this.archetypes),_this.elite,const DeepCollectionEquality().hash(_this.eliteSkills),const DeepCollectionEquality().hash(_this.enemies),const DeepCollectionEquality().hash(_this.chapterTweak));
}

@override
String toString() {
  final _this = this as EnemiesFile;
  return 'EnemiesFile(schema: ${_this.schema}, dataVersion: ${_this.dataVersion}, source: ${_this.source}, archetypes: ${_this.archetypes}, elite: ${_this.elite}, eliteSkills: ${_this.eliteSkills}, enemies: ${_this.enemies}, chapterTweak: ${_this.chapterTweak})';
}


}

/// @nodoc
abstract mixin class $EnemiesFileCopyWith<$Res>  {
  factory $EnemiesFileCopyWith(EnemiesFile value, $Res Function(EnemiesFile) _then) = _$EnemiesFileCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: r'$schema') String schema, String dataVersion, String source, Map<String, Archetype> archetypes, EliteRules elite, Map<String, List<Effect>> eliteSkills, List<EnemyDef> enemies, Map<int, double> chapterTweak
});


$EliteRulesCopyWith<$Res> get elite;

}
/// @nodoc
class _$EnemiesFileCopyWithImpl<$Res>
    implements $EnemiesFileCopyWith<$Res> {
  _$EnemiesFileCopyWithImpl(this._self, this._then);

  final EnemiesFile _self;
  final $Res Function(EnemiesFile) _then;

/// Create a copy of EnemiesFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schema = null,Object? dataVersion = null,Object? source = null,Object? archetypes = null,Object? elite = null,Object? eliteSkills = null,Object? enemies = null,Object? chapterTweak = null,}) {
  return _then(EnemiesFile(
schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,dataVersion: null == dataVersion ? _self.dataVersion : dataVersion // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,archetypes: null == archetypes ? _self.archetypes : archetypes // ignore: cast_nullable_to_non_nullable
as Map<String, Archetype>,elite: null == elite ? _self.elite : elite // ignore: cast_nullable_to_non_nullable
as EliteRules,eliteSkills: null == eliteSkills ? _self.eliteSkills : eliteSkills // ignore: cast_nullable_to_non_nullable
as Map<String, List<Effect>>,enemies: null == enemies ? _self.enemies : enemies // ignore: cast_nullable_to_non_nullable
as List<EnemyDef>,chapterTweak: null == chapterTweak ? _self.chapterTweak : chapterTweak // ignore: cast_nullable_to_non_nullable
as Map<int, double>,
  ));
}
/// Create a copy of EnemiesFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EliteRulesCopyWith<$Res> get elite {
  
  return $EliteRulesCopyWith<$Res>(_self.elite, (value) {
    return _then(_self.copyWith(elite: value));
  });
}
}


/// Adds pattern-matching-related methods to [EnemiesFile].
extension EnemiesFilePatterns on EnemiesFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EnemiesFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EnemiesFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EnemiesFile value)  $default,){
final _that = this;
switch (_that) {
case _EnemiesFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EnemiesFile value)?  $default,){
final _that = this;
switch (_that) {
case _EnemiesFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  Map<String, Archetype> archetypes,  EliteRules elite,  Map<String, List<Effect>> eliteSkills,  List<EnemyDef> enemies,  Map<int, double> chapterTweak)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EnemiesFile() when $default != null:
return $default(_that.schema,_that.dataVersion,_that.source,_that.archetypes,_that.elite,_that.eliteSkills,_that.enemies,_that.chapterTweak);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  Map<String, Archetype> archetypes,  EliteRules elite,  Map<String, List<Effect>> eliteSkills,  List<EnemyDef> enemies,  Map<int, double> chapterTweak)  $default,) {final _that = this;
switch (_that) {
case _EnemiesFile():
return $default(_that.schema,_that.dataVersion,_that.source,_that.archetypes,_that.elite,_that.eliteSkills,_that.enemies,_that.chapterTweak);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  Map<String, Archetype> archetypes,  EliteRules elite,  Map<String, List<Effect>> eliteSkills,  List<EnemyDef> enemies,  Map<int, double> chapterTweak)?  $default,) {final _that = this;
switch (_that) {
case _EnemiesFile() when $default != null:
return $default(_that.schema,_that.dataVersion,_that.source,_that.archetypes,_that.elite,_that.eliteSkills,_that.enemies,_that.chapterTweak);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EnemiesFile implements EnemiesFile {
  const _EnemiesFile({@JsonKey(name: r'$schema') required this.schema, required this.dataVersion, required this.source, required  Map<String, Archetype> archetypes, required this.elite, required  Map<String, List<Effect>> eliteSkills, required  List<EnemyDef> enemies, required  Map<int, double> chapterTweak}): _archetypes = archetypes,_eliteSkills = eliteSkills,_enemies = enemies,_chapterTweak = chapterTweak;
  factory _EnemiesFile.fromJson(Map<String, dynamic> json) => _$EnemiesFileFromJson(json);

@override@JsonKey(name: r'$schema') final  String schema;
@override final  String dataVersion;
@override final  String source;
 final  Map<String, Archetype> _archetypes;
@override Map<String, Archetype> get archetypes {
  if (_archetypes is EqualUnmodifiableMapView) return _archetypes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_archetypes);
}

@override final  EliteRules elite;
 final  Map<String, List<Effect>> _eliteSkills;
@override Map<String, List<Effect>> get eliteSkills {
  if (_eliteSkills is EqualUnmodifiableMapView) return _eliteSkills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_eliteSkills);
}

 final  List<EnemyDef> _enemies;
@override List<EnemyDef> get enemies {
  if (_enemies is EqualUnmodifiableListView) return _enemies;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_enemies);
}

 final  Map<int, double> _chapterTweak;
@override Map<int, double> get chapterTweak {
  if (_chapterTweak is EqualUnmodifiableMapView) return _chapterTweak;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_chapterTweak);
}


/// Create a copy of EnemiesFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EnemiesFileCopyWith<_EnemiesFile> get copyWith => __$EnemiesFileCopyWithImpl<_EnemiesFile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EnemiesFileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EnemiesFile&&(identical(other.schema, schema) || other.schema == schema)&&(identical(other.dataVersion, dataVersion) || other.dataVersion == dataVersion)&&(identical(other.source, source) || other.source == source)&&const DeepCollectionEquality().equals(other.archetypes, _archetypes)&&(identical(other.elite, elite) || other.elite == elite)&&const DeepCollectionEquality().equals(other.eliteSkills, _eliteSkills)&&const DeepCollectionEquality().equals(other.enemies, _enemies)&&const DeepCollectionEquality().equals(other.chapterTweak, _chapterTweak));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,schema,dataVersion,source,const DeepCollectionEquality().hash(_archetypes),elite,const DeepCollectionEquality().hash(_eliteSkills),const DeepCollectionEquality().hash(_enemies),const DeepCollectionEquality().hash(_chapterTweak));
}

@override
String toString() {
    return 'EnemiesFile(schema: $schema, dataVersion: $dataVersion, source: $source, archetypes: $archetypes, elite: $elite, eliteSkills: $eliteSkills, enemies: $enemies, chapterTweak: $chapterTweak)';
}


}

/// @nodoc
abstract mixin class _$EnemiesFileCopyWith<$Res> implements $EnemiesFileCopyWith<$Res> {
  factory _$EnemiesFileCopyWith(_EnemiesFile value, $Res Function(_EnemiesFile) _then) = __$EnemiesFileCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: r'$schema') String schema, String dataVersion, String source, Map<String, Archetype> archetypes, EliteRules elite, Map<String, List<Effect>> eliteSkills, List<EnemyDef> enemies, Map<int, double> chapterTweak
});


@override $EliteRulesCopyWith<$Res> get elite;

}
/// @nodoc
class __$EnemiesFileCopyWithImpl<$Res>
    implements _$EnemiesFileCopyWith<$Res> {
  __$EnemiesFileCopyWithImpl(this._self, this._then);

  final _EnemiesFile _self;
  final $Res Function(_EnemiesFile) _then;

/// Create a copy of EnemiesFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schema = null,Object? dataVersion = null,Object? source = null,Object? archetypes = null,Object? elite = null,Object? eliteSkills = null,Object? enemies = null,Object? chapterTweak = null,}) {
  return _then(_EnemiesFile(
schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,dataVersion: null == dataVersion ? _self.dataVersion : dataVersion // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,archetypes: null == archetypes ? _self._archetypes : archetypes // ignore: cast_nullable_to_non_nullable
as Map<String, Archetype>,elite: null == elite ? _self.elite : elite // ignore: cast_nullable_to_non_nullable
as EliteRules,eliteSkills: null == eliteSkills ? _self._eliteSkills : eliteSkills // ignore: cast_nullable_to_non_nullable
as Map<String, List<Effect>>,enemies: null == enemies ? _self._enemies : enemies // ignore: cast_nullable_to_non_nullable
as List<EnemyDef>,chapterTweak: null == chapterTweak ? _self._chapterTweak : chapterTweak // ignore: cast_nullable_to_non_nullable
as Map<int, double>,
  ));
}

/// Create a copy of EnemiesFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EliteRulesCopyWith<$Res> get elite {
  
  return $EliteRulesCopyWith<$Res>(_self.elite, (value) {
    return _then(_self.copyWith(elite: value));
  });
}
}


/// @nodoc
mixin _$Archetype {

 double get hp; double get atk; double get def; double get spd; String get targeting; String get row; double? get dodge; EveryN? get everyN;
/// Create a copy of Archetype
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArchetypeCopyWith<Archetype> get copyWith => _$ArchetypeCopyWithImpl<Archetype>(this as Archetype, _$identity);

  /// Serializes this Archetype to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Archetype;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Archetype&&(identical(other.hp, _this.hp) || other.hp == _this.hp)&&(identical(other.atk, _this.atk) || other.atk == _this.atk)&&(identical(other.def, _this.def) || other.def == _this.def)&&(identical(other.spd, _this.spd) || other.spd == _this.spd)&&(identical(other.targeting, _this.targeting) || other.targeting == _this.targeting)&&(identical(other.row, _this.row) || other.row == _this.row)&&(identical(other.dodge, _this.dodge) || other.dodge == _this.dodge)&&(identical(other.everyN, _this.everyN) || other.everyN == _this.everyN));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Archetype;
  return Object.hash(runtimeType,_this.hp,_this.atk,_this.def,_this.spd,_this.targeting,_this.row,_this.dodge,_this.everyN);
}

@override
String toString() {
  final _this = this as Archetype;
  return 'Archetype(hp: ${_this.hp}, atk: ${_this.atk}, def: ${_this.def}, spd: ${_this.spd}, targeting: ${_this.targeting}, row: ${_this.row}, dodge: ${_this.dodge}, everyN: ${_this.everyN})';
}


}

/// @nodoc
abstract mixin class $ArchetypeCopyWith<$Res>  {
  factory $ArchetypeCopyWith(Archetype value, $Res Function(Archetype) _then) = _$ArchetypeCopyWithImpl;
@useResult
$Res call({
 double hp, double atk, double def, double spd, String targeting, String row, double? dodge, EveryN? everyN
});


$EveryNCopyWith<$Res>? get everyN;

}
/// @nodoc
class _$ArchetypeCopyWithImpl<$Res>
    implements $ArchetypeCopyWith<$Res> {
  _$ArchetypeCopyWithImpl(this._self, this._then);

  final Archetype _self;
  final $Res Function(Archetype) _then;

/// Create a copy of Archetype
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? hp = null,Object? atk = null,Object? def = null,Object? spd = null,Object? targeting = null,Object? row = null,Object? dodge = freezed,Object? everyN = freezed,}) {
  return _then(Archetype(
hp: null == hp ? _self.hp : hp // ignore: cast_nullable_to_non_nullable
as double,atk: null == atk ? _self.atk : atk // ignore: cast_nullable_to_non_nullable
as double,def: null == def ? _self.def : def // ignore: cast_nullable_to_non_nullable
as double,spd: null == spd ? _self.spd : spd // ignore: cast_nullable_to_non_nullable
as double,targeting: null == targeting ? _self.targeting : targeting // ignore: cast_nullable_to_non_nullable
as String,row: null == row ? _self.row : row // ignore: cast_nullable_to_non_nullable
as String,dodge: freezed == dodge ? _self.dodge : dodge // ignore: cast_nullable_to_non_nullable
as double?,everyN: freezed == everyN ? _self.everyN : everyN // ignore: cast_nullable_to_non_nullable
as EveryN?,
  ));
}
/// Create a copy of Archetype
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EveryNCopyWith<$Res>? get everyN {
    if (_self.everyN == null) {
    return null;
  }

  return $EveryNCopyWith<$Res>(_self.everyN!, (value) {
    return _then(_self.copyWith(everyN: value));
  });
}
}


/// Adds pattern-matching-related methods to [Archetype].
extension ArchetypePatterns on Archetype {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Archetype value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Archetype() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Archetype value)  $default,){
final _that = this;
switch (_that) {
case _Archetype():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Archetype value)?  $default,){
final _that = this;
switch (_that) {
case _Archetype() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double hp,  double atk,  double def,  double spd,  String targeting,  String row,  double? dodge,  EveryN? everyN)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Archetype() when $default != null:
return $default(_that.hp,_that.atk,_that.def,_that.spd,_that.targeting,_that.row,_that.dodge,_that.everyN);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double hp,  double atk,  double def,  double spd,  String targeting,  String row,  double? dodge,  EveryN? everyN)  $default,) {final _that = this;
switch (_that) {
case _Archetype():
return $default(_that.hp,_that.atk,_that.def,_that.spd,_that.targeting,_that.row,_that.dodge,_that.everyN);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double hp,  double atk,  double def,  double spd,  String targeting,  String row,  double? dodge,  EveryN? everyN)?  $default,) {final _that = this;
switch (_that) {
case _Archetype() when $default != null:
return $default(_that.hp,_that.atk,_that.def,_that.spd,_that.targeting,_that.row,_that.dodge,_that.everyN);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Archetype implements Archetype {
  const _Archetype({required this.hp, required this.atk, required this.def, required this.spd, required this.targeting, required this.row, this.dodge, this.everyN});
  factory _Archetype.fromJson(Map<String, dynamic> json) => _$ArchetypeFromJson(json);

@override final  double hp;
@override final  double atk;
@override final  double def;
@override final  double spd;
@override final  String targeting;
@override final  String row;
@override final  double? dodge;
@override final  EveryN? everyN;

/// Create a copy of Archetype
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ArchetypeCopyWith<_Archetype> get copyWith => __$ArchetypeCopyWithImpl<_Archetype>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ArchetypeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Archetype&&(identical(other.hp, hp) || other.hp == hp)&&(identical(other.atk, atk) || other.atk == atk)&&(identical(other.def, def) || other.def == def)&&(identical(other.spd, spd) || other.spd == spd)&&(identical(other.targeting, targeting) || other.targeting == targeting)&&(identical(other.row, row) || other.row == row)&&(identical(other.dodge, dodge) || other.dodge == dodge)&&(identical(other.everyN, everyN) || other.everyN == everyN));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,hp,atk,def,spd,targeting,row,dodge,everyN);
}

@override
String toString() {
    return 'Archetype(hp: $hp, atk: $atk, def: $def, spd: $spd, targeting: $targeting, row: $row, dodge: $dodge, everyN: $everyN)';
}


}

/// @nodoc
abstract mixin class _$ArchetypeCopyWith<$Res> implements $ArchetypeCopyWith<$Res> {
  factory _$ArchetypeCopyWith(_Archetype value, $Res Function(_Archetype) _then) = __$ArchetypeCopyWithImpl;
@override @useResult
$Res call({
 double hp, double atk, double def, double spd, String targeting, String row, double? dodge, EveryN? everyN
});


@override $EveryNCopyWith<$Res>? get everyN;

}
/// @nodoc
class __$ArchetypeCopyWithImpl<$Res>
    implements _$ArchetypeCopyWith<$Res> {
  __$ArchetypeCopyWithImpl(this._self, this._then);

  final _Archetype _self;
  final $Res Function(_Archetype) _then;

/// Create a copy of Archetype
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? hp = null,Object? atk = null,Object? def = null,Object? spd = null,Object? targeting = null,Object? row = null,Object? dodge = freezed,Object? everyN = freezed,}) {
  return _then(_Archetype(
hp: null == hp ? _self.hp : hp // ignore: cast_nullable_to_non_nullable
as double,atk: null == atk ? _self.atk : atk // ignore: cast_nullable_to_non_nullable
as double,def: null == def ? _self.def : def // ignore: cast_nullable_to_non_nullable
as double,spd: null == spd ? _self.spd : spd // ignore: cast_nullable_to_non_nullable
as double,targeting: null == targeting ? _self.targeting : targeting // ignore: cast_nullable_to_non_nullable
as String,row: null == row ? _self.row : row // ignore: cast_nullable_to_non_nullable
as String,dodge: freezed == dodge ? _self.dodge : dodge // ignore: cast_nullable_to_non_nullable
as double?,everyN: freezed == everyN ? _self.everyN : everyN // ignore: cast_nullable_to_non_nullable
as EveryN?,
  ));
}

/// Create a copy of Archetype
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EveryNCopyWith<$Res>? get everyN {
    if (_self.everyN == null) {
    return null;
  }

  return $EveryNCopyWith<$Res>(_self.everyN!, (value) {
    return _then(_self.copyWith(everyN: value));
  });
}
}


/// @nodoc
mixin _$EveryN {

 int get n; Effect get effect;
/// Create a copy of EveryN
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EveryNCopyWith<EveryN> get copyWith => _$EveryNCopyWithImpl<EveryN>(this as EveryN, _$identity);

  /// Serializes this EveryN to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EveryN;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EveryN&&(identical(other.n, _this.n) || other.n == _this.n)&&(identical(other.effect, _this.effect) || other.effect == _this.effect));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EveryN;
  return Object.hash(runtimeType,_this.n,_this.effect);
}

@override
String toString() {
  final _this = this as EveryN;
  return 'EveryN(n: ${_this.n}, effect: ${_this.effect})';
}


}

/// @nodoc
abstract mixin class $EveryNCopyWith<$Res>  {
  factory $EveryNCopyWith(EveryN value, $Res Function(EveryN) _then) = _$EveryNCopyWithImpl;
@useResult
$Res call({
 int n, Effect effect
});


$EffectCopyWith<$Res> get effect;

}
/// @nodoc
class _$EveryNCopyWithImpl<$Res>
    implements $EveryNCopyWith<$Res> {
  _$EveryNCopyWithImpl(this._self, this._then);

  final EveryN _self;
  final $Res Function(EveryN) _then;

/// Create a copy of EveryN
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? n = null,Object? effect = null,}) {
  return _then(EveryN(
n: null == n ? _self.n : n // ignore: cast_nullable_to_non_nullable
as int,effect: null == effect ? _self.effect : effect // ignore: cast_nullable_to_non_nullable
as Effect,
  ));
}
/// Create a copy of EveryN
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EffectCopyWith<$Res> get effect {
  
  return $EffectCopyWith<$Res>(_self.effect, (value) {
    return _then(_self.copyWith(effect: value));
  });
}
}


/// Adds pattern-matching-related methods to [EveryN].
extension EveryNPatterns on EveryN {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EveryN value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EveryN() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EveryN value)  $default,){
final _that = this;
switch (_that) {
case _EveryN():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EveryN value)?  $default,){
final _that = this;
switch (_that) {
case _EveryN() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int n,  Effect effect)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EveryN() when $default != null:
return $default(_that.n,_that.effect);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int n,  Effect effect)  $default,) {final _that = this;
switch (_that) {
case _EveryN():
return $default(_that.n,_that.effect);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int n,  Effect effect)?  $default,) {final _that = this;
switch (_that) {
case _EveryN() when $default != null:
return $default(_that.n,_that.effect);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EveryN implements EveryN {
  const _EveryN({required this.n, required this.effect});
  factory _EveryN.fromJson(Map<String, dynamic> json) => _$EveryNFromJson(json);

@override final  int n;
@override final  Effect effect;

/// Create a copy of EveryN
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EveryNCopyWith<_EveryN> get copyWith => __$EveryNCopyWithImpl<_EveryN>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EveryNToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EveryN&&(identical(other.n, n) || other.n == n)&&(identical(other.effect, effect) || other.effect == effect));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,n,effect);
}

@override
String toString() {
    return 'EveryN(n: $n, effect: $effect)';
}


}

/// @nodoc
abstract mixin class _$EveryNCopyWith<$Res> implements $EveryNCopyWith<$Res> {
  factory _$EveryNCopyWith(_EveryN value, $Res Function(_EveryN) _then) = __$EveryNCopyWithImpl;
@override @useResult
$Res call({
 int n, Effect effect
});


@override $EffectCopyWith<$Res> get effect;

}
/// @nodoc
class __$EveryNCopyWithImpl<$Res>
    implements _$EveryNCopyWith<$Res> {
  __$EveryNCopyWithImpl(this._self, this._then);

  final _EveryN _self;
  final $Res Function(_EveryN) _then;

/// Create a copy of EveryN
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? n = null,Object? effect = null,}) {
  return _then(_EveryN(
n: null == n ? _self.n : n // ignore: cast_nullable_to_non_nullable
as int,effect: null == effect ? _self.effect : effect // ignore: cast_nullable_to_non_nullable
as Effect,
  ));
}

/// Create a copy of EveryN
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EffectCopyWith<$Res> get effect {
  
  return $EffectCopyWith<$Res>(_self.effect, (value) {
    return _then(_self.copyWith(effect: value));
  });
}
}


/// @nodoc
mixin _$EliteRules {

 double get hpMult; double get atkMult; double get spriteScale; bool get aura;
/// Create a copy of EliteRules
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EliteRulesCopyWith<EliteRules> get copyWith => _$EliteRulesCopyWithImpl<EliteRules>(this as EliteRules, _$identity);

  /// Serializes this EliteRules to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EliteRules;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EliteRules&&(identical(other.hpMult, _this.hpMult) || other.hpMult == _this.hpMult)&&(identical(other.atkMult, _this.atkMult) || other.atkMult == _this.atkMult)&&(identical(other.spriteScale, _this.spriteScale) || other.spriteScale == _this.spriteScale)&&(identical(other.aura, _this.aura) || other.aura == _this.aura));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EliteRules;
  return Object.hash(runtimeType,_this.hpMult,_this.atkMult,_this.spriteScale,_this.aura);
}

@override
String toString() {
  final _this = this as EliteRules;
  return 'EliteRules(hpMult: ${_this.hpMult}, atkMult: ${_this.atkMult}, spriteScale: ${_this.spriteScale}, aura: ${_this.aura})';
}


}

/// @nodoc
abstract mixin class $EliteRulesCopyWith<$Res>  {
  factory $EliteRulesCopyWith(EliteRules value, $Res Function(EliteRules) _then) = _$EliteRulesCopyWithImpl;
@useResult
$Res call({
 double hpMult, double atkMult, double spriteScale, bool aura
});




}
/// @nodoc
class _$EliteRulesCopyWithImpl<$Res>
    implements $EliteRulesCopyWith<$Res> {
  _$EliteRulesCopyWithImpl(this._self, this._then);

  final EliteRules _self;
  final $Res Function(EliteRules) _then;

/// Create a copy of EliteRules
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? hpMult = null,Object? atkMult = null,Object? spriteScale = null,Object? aura = null,}) {
  return _then(EliteRules(
hpMult: null == hpMult ? _self.hpMult : hpMult // ignore: cast_nullable_to_non_nullable
as double,atkMult: null == atkMult ? _self.atkMult : atkMult // ignore: cast_nullable_to_non_nullable
as double,spriteScale: null == spriteScale ? _self.spriteScale : spriteScale // ignore: cast_nullable_to_non_nullable
as double,aura: null == aura ? _self.aura : aura // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [EliteRules].
extension EliteRulesPatterns on EliteRules {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EliteRules value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EliteRules() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EliteRules value)  $default,){
final _that = this;
switch (_that) {
case _EliteRules():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EliteRules value)?  $default,){
final _that = this;
switch (_that) {
case _EliteRules() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double hpMult,  double atkMult,  double spriteScale,  bool aura)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EliteRules() when $default != null:
return $default(_that.hpMult,_that.atkMult,_that.spriteScale,_that.aura);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double hpMult,  double atkMult,  double spriteScale,  bool aura)  $default,) {final _that = this;
switch (_that) {
case _EliteRules():
return $default(_that.hpMult,_that.atkMult,_that.spriteScale,_that.aura);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double hpMult,  double atkMult,  double spriteScale,  bool aura)?  $default,) {final _that = this;
switch (_that) {
case _EliteRules() when $default != null:
return $default(_that.hpMult,_that.atkMult,_that.spriteScale,_that.aura);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EliteRules implements EliteRules {
  const _EliteRules({required this.hpMult, required this.atkMult, required this.spriteScale, required this.aura});
  factory _EliteRules.fromJson(Map<String, dynamic> json) => _$EliteRulesFromJson(json);

@override final  double hpMult;
@override final  double atkMult;
@override final  double spriteScale;
@override final  bool aura;

/// Create a copy of EliteRules
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EliteRulesCopyWith<_EliteRules> get copyWith => __$EliteRulesCopyWithImpl<_EliteRules>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EliteRulesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EliteRules&&(identical(other.hpMult, hpMult) || other.hpMult == hpMult)&&(identical(other.atkMult, atkMult) || other.atkMult == atkMult)&&(identical(other.spriteScale, spriteScale) || other.spriteScale == spriteScale)&&(identical(other.aura, aura) || other.aura == aura));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,hpMult,atkMult,spriteScale,aura);
}

@override
String toString() {
    return 'EliteRules(hpMult: $hpMult, atkMult: $atkMult, spriteScale: $spriteScale, aura: $aura)';
}


}

/// @nodoc
abstract mixin class _$EliteRulesCopyWith<$Res> implements $EliteRulesCopyWith<$Res> {
  factory _$EliteRulesCopyWith(_EliteRules value, $Res Function(_EliteRules) _then) = __$EliteRulesCopyWithImpl;
@override @useResult
$Res call({
 double hpMult, double atkMult, double spriteScale, bool aura
});




}
/// @nodoc
class __$EliteRulesCopyWithImpl<$Res>
    implements _$EliteRulesCopyWith<$Res> {
  __$EliteRulesCopyWithImpl(this._self, this._then);

  final _EliteRules _self;
  final $Res Function(_EliteRules) _then;

/// Create a copy of EliteRules
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? hpMult = null,Object? atkMult = null,Object? spriteScale = null,Object? aura = null,}) {
  return _then(_EliteRules(
hpMult: null == hpMult ? _self.hpMult : hpMult // ignore: cast_nullable_to_non_nullable
as double,atkMult: null == atkMult ? _self.atkMult : atkMult // ignore: cast_nullable_to_non_nullable
as double,spriteScale: null == spriteScale ? _self.spriteScale : spriteScale // ignore: cast_nullable_to_non_nullable
as double,aura: null == aura ? _self.aura : aura // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$EnemyDef {

 String get id; String get nameKey; int? get chapter; String get archetype; String get element; String get sprite; double get tweak;/// Per-type stat tweaks against the archetype (fractions; owner Q57):
/// its own SPD, with ATK traded so damage per second is unchanged.
 Map<String, double> get statTweak; List<Effect>? get basicEffects; bool? get elite; String? get eliteSkill;
/// Create a copy of EnemyDef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnemyDefCopyWith<EnemyDef> get copyWith => _$EnemyDefCopyWithImpl<EnemyDef>(this as EnemyDef, _$identity);

  /// Serializes this EnemyDef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EnemyDef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EnemyDef&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nameKey, _this.nameKey) || other.nameKey == _this.nameKey)&&(identical(other.chapter, _this.chapter) || other.chapter == _this.chapter)&&(identical(other.archetype, _this.archetype) || other.archetype == _this.archetype)&&(identical(other.element, _this.element) || other.element == _this.element)&&(identical(other.sprite, _this.sprite) || other.sprite == _this.sprite)&&(identical(other.tweak, _this.tweak) || other.tweak == _this.tweak)&&const DeepCollectionEquality().equals(other.statTweak, _this.statTweak)&&const DeepCollectionEquality().equals(other.basicEffects, _this.basicEffects)&&(identical(other.elite, _this.elite) || other.elite == _this.elite)&&(identical(other.eliteSkill, _this.eliteSkill) || other.eliteSkill == _this.eliteSkill));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EnemyDef;
  return Object.hash(runtimeType,_this.id,_this.nameKey,_this.chapter,_this.archetype,_this.element,_this.sprite,_this.tweak,const DeepCollectionEquality().hash(_this.statTweak),const DeepCollectionEquality().hash(_this.basicEffects),_this.elite,_this.eliteSkill);
}

@override
String toString() {
  final _this = this as EnemyDef;
  return 'EnemyDef(id: ${_this.id}, nameKey: ${_this.nameKey}, chapter: ${_this.chapter}, archetype: ${_this.archetype}, element: ${_this.element}, sprite: ${_this.sprite}, tweak: ${_this.tweak}, statTweak: ${_this.statTweak}, basicEffects: ${_this.basicEffects}, elite: ${_this.elite}, eliteSkill: ${_this.eliteSkill})';
}


}

/// @nodoc
abstract mixin class $EnemyDefCopyWith<$Res>  {
  factory $EnemyDefCopyWith(EnemyDef value, $Res Function(EnemyDef) _then) = _$EnemyDefCopyWithImpl;
@useResult
$Res call({
 String id, String nameKey, int? chapter, String archetype, String element, String sprite, double tweak, Map<String, double> statTweak, List<Effect>? basicEffects, bool? elite, String? eliteSkill
});




}
/// @nodoc
class _$EnemyDefCopyWithImpl<$Res>
    implements $EnemyDefCopyWith<$Res> {
  _$EnemyDefCopyWithImpl(this._self, this._then);

  final EnemyDef _self;
  final $Res Function(EnemyDef) _then;

/// Create a copy of EnemyDef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nameKey = null,Object? chapter = freezed,Object? archetype = null,Object? element = null,Object? sprite = null,Object? tweak = null,Object? statTweak = null,Object? basicEffects = freezed,Object? elite = freezed,Object? eliteSkill = freezed,}) {
  return _then(EnemyDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameKey: null == nameKey ? _self.nameKey : nameKey // ignore: cast_nullable_to_non_nullable
as String,chapter: freezed == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as int?,archetype: null == archetype ? _self.archetype : archetype // ignore: cast_nullable_to_non_nullable
as String,element: null == element ? _self.element : element // ignore: cast_nullable_to_non_nullable
as String,sprite: null == sprite ? _self.sprite : sprite // ignore: cast_nullable_to_non_nullable
as String,tweak: null == tweak ? _self.tweak : tweak // ignore: cast_nullable_to_non_nullable
as double,statTweak: null == statTweak ? _self.statTweak : statTweak // ignore: cast_nullable_to_non_nullable
as Map<String, double>,basicEffects: freezed == basicEffects ? _self.basicEffects : basicEffects // ignore: cast_nullable_to_non_nullable
as List<Effect>?,elite: freezed == elite ? _self.elite : elite // ignore: cast_nullable_to_non_nullable
as bool?,eliteSkill: freezed == eliteSkill ? _self.eliteSkill : eliteSkill // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [EnemyDef].
extension EnemyDefPatterns on EnemyDef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EnemyDef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EnemyDef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EnemyDef value)  $default,){
final _that = this;
switch (_that) {
case _EnemyDef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EnemyDef value)?  $default,){
final _that = this;
switch (_that) {
case _EnemyDef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String nameKey,  int? chapter,  String archetype,  String element,  String sprite,  double tweak,  Map<String, double> statTweak,  List<Effect>? basicEffects,  bool? elite,  String? eliteSkill)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EnemyDef() when $default != null:
return $default(_that.id,_that.nameKey,_that.chapter,_that.archetype,_that.element,_that.sprite,_that.tweak,_that.statTweak,_that.basicEffects,_that.elite,_that.eliteSkill);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String nameKey,  int? chapter,  String archetype,  String element,  String sprite,  double tweak,  Map<String, double> statTweak,  List<Effect>? basicEffects,  bool? elite,  String? eliteSkill)  $default,) {final _that = this;
switch (_that) {
case _EnemyDef():
return $default(_that.id,_that.nameKey,_that.chapter,_that.archetype,_that.element,_that.sprite,_that.tweak,_that.statTweak,_that.basicEffects,_that.elite,_that.eliteSkill);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String nameKey,  int? chapter,  String archetype,  String element,  String sprite,  double tweak,  Map<String, double> statTweak,  List<Effect>? basicEffects,  bool? elite,  String? eliteSkill)?  $default,) {final _that = this;
switch (_that) {
case _EnemyDef() when $default != null:
return $default(_that.id,_that.nameKey,_that.chapter,_that.archetype,_that.element,_that.sprite,_that.tweak,_that.statTweak,_that.basicEffects,_that.elite,_that.eliteSkill);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EnemyDef implements EnemyDef {
  const _EnemyDef({required this.id, required this.nameKey, this.chapter, required this.archetype, required this.element, required this.sprite, required this.tweak,  Map<String, double> statTweak = const <String, double>{},  List<Effect>? basicEffects, this.elite, this.eliteSkill}): _statTweak = statTweak,_basicEffects = basicEffects;
  factory _EnemyDef.fromJson(Map<String, dynamic> json) => _$EnemyDefFromJson(json);

@override final  String id;
@override final  String nameKey;
@override final  int? chapter;
@override final  String archetype;
@override final  String element;
@override final  String sprite;
@override final  double tweak;
/// Per-type stat tweaks against the archetype (fractions; owner Q57):
/// its own SPD, with ATK traded so damage per second is unchanged.
 final  Map<String, double> _statTweak;
/// Per-type stat tweaks against the archetype (fractions; owner Q57):
/// its own SPD, with ATK traded so damage per second is unchanged.
@override@JsonKey() Map<String, double> get statTweak {
  if (_statTweak is EqualUnmodifiableMapView) return _statTweak;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_statTweak);
}

 final  List<Effect>? _basicEffects;
@override List<Effect>? get basicEffects {
  final value = _basicEffects;
  if (value == null) return null;
  if (_basicEffects is EqualUnmodifiableListView) return _basicEffects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  bool? elite;
@override final  String? eliteSkill;

/// Create a copy of EnemyDef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EnemyDefCopyWith<_EnemyDef> get copyWith => __$EnemyDefCopyWithImpl<_EnemyDef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EnemyDefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EnemyDef&&(identical(other.id, id) || other.id == id)&&(identical(other.nameKey, nameKey) || other.nameKey == nameKey)&&(identical(other.chapter, chapter) || other.chapter == chapter)&&(identical(other.archetype, archetype) || other.archetype == archetype)&&(identical(other.element, element) || other.element == element)&&(identical(other.sprite, sprite) || other.sprite == sprite)&&(identical(other.tweak, tweak) || other.tweak == tweak)&&const DeepCollectionEquality().equals(other.statTweak, _statTweak)&&const DeepCollectionEquality().equals(other.basicEffects, _basicEffects)&&(identical(other.elite, elite) || other.elite == elite)&&(identical(other.eliteSkill, eliteSkill) || other.eliteSkill == eliteSkill));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,nameKey,chapter,archetype,element,sprite,tweak,const DeepCollectionEquality().hash(_statTweak),const DeepCollectionEquality().hash(_basicEffects),elite,eliteSkill);
}

@override
String toString() {
    return 'EnemyDef(id: $id, nameKey: $nameKey, chapter: $chapter, archetype: $archetype, element: $element, sprite: $sprite, tweak: $tweak, statTweak: $statTweak, basicEffects: $basicEffects, elite: $elite, eliteSkill: $eliteSkill)';
}


}

/// @nodoc
abstract mixin class _$EnemyDefCopyWith<$Res> implements $EnemyDefCopyWith<$Res> {
  factory _$EnemyDefCopyWith(_EnemyDef value, $Res Function(_EnemyDef) _then) = __$EnemyDefCopyWithImpl;
@override @useResult
$Res call({
 String id, String nameKey, int? chapter, String archetype, String element, String sprite, double tweak, Map<String, double> statTweak, List<Effect>? basicEffects, bool? elite, String? eliteSkill
});




}
/// @nodoc
class __$EnemyDefCopyWithImpl<$Res>
    implements _$EnemyDefCopyWith<$Res> {
  __$EnemyDefCopyWithImpl(this._self, this._then);

  final _EnemyDef _self;
  final $Res Function(_EnemyDef) _then;

/// Create a copy of EnemyDef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nameKey = null,Object? chapter = freezed,Object? archetype = null,Object? element = null,Object? sprite = null,Object? tweak = null,Object? statTweak = null,Object? basicEffects = freezed,Object? elite = freezed,Object? eliteSkill = freezed,}) {
  return _then(_EnemyDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameKey: null == nameKey ? _self.nameKey : nameKey // ignore: cast_nullable_to_non_nullable
as String,chapter: freezed == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as int?,archetype: null == archetype ? _self.archetype : archetype // ignore: cast_nullable_to_non_nullable
as String,element: null == element ? _self.element : element // ignore: cast_nullable_to_non_nullable
as String,sprite: null == sprite ? _self.sprite : sprite // ignore: cast_nullable_to_non_nullable
as String,tweak: null == tweak ? _self.tweak : tweak // ignore: cast_nullable_to_non_nullable
as double,statTweak: null == statTweak ? _self._statTweak : statTweak // ignore: cast_nullable_to_non_nullable
as Map<String, double>,basicEffects: freezed == basicEffects ? _self._basicEffects : basicEffects // ignore: cast_nullable_to_non_nullable
as List<Effect>?,elite: freezed == elite ? _self.elite : elite // ignore: cast_nullable_to_non_nullable
as bool?,eliteSkill: freezed == eliteSkill ? _self.eliteSkill : eliteSkill // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BossesFile {

@JsonKey(name: r'$schema') String get schema; String get dataVersion; String get source; BossTemplate get template; List<BossDef> get bosses;
/// Create a copy of BossesFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BossesFileCopyWith<BossesFile> get copyWith => _$BossesFileCopyWithImpl<BossesFile>(this as BossesFile, _$identity);

  /// Serializes this BossesFile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BossesFile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BossesFile&&(identical(other.schema, _this.schema) || other.schema == _this.schema)&&(identical(other.dataVersion, _this.dataVersion) || other.dataVersion == _this.dataVersion)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.template, _this.template) || other.template == _this.template)&&const DeepCollectionEquality().equals(other.bosses, _this.bosses));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BossesFile;
  return Object.hash(runtimeType,_this.schema,_this.dataVersion,_this.source,_this.template,const DeepCollectionEquality().hash(_this.bosses));
}

@override
String toString() {
  final _this = this as BossesFile;
  return 'BossesFile(schema: ${_this.schema}, dataVersion: ${_this.dataVersion}, source: ${_this.source}, template: ${_this.template}, bosses: ${_this.bosses})';
}


}

/// @nodoc
abstract mixin class $BossesFileCopyWith<$Res>  {
  factory $BossesFileCopyWith(BossesFile value, $Res Function(BossesFile) _then) = _$BossesFileCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: r'$schema') String schema, String dataVersion, String source, BossTemplate template, List<BossDef> bosses
});


$BossTemplateCopyWith<$Res> get template;

}
/// @nodoc
class _$BossesFileCopyWithImpl<$Res>
    implements $BossesFileCopyWith<$Res> {
  _$BossesFileCopyWithImpl(this._self, this._then);

  final BossesFile _self;
  final $Res Function(BossesFile) _then;

/// Create a copy of BossesFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schema = null,Object? dataVersion = null,Object? source = null,Object? template = null,Object? bosses = null,}) {
  return _then(BossesFile(
schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,dataVersion: null == dataVersion ? _self.dataVersion : dataVersion // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,template: null == template ? _self.template : template // ignore: cast_nullable_to_non_nullable
as BossTemplate,bosses: null == bosses ? _self.bosses : bosses // ignore: cast_nullable_to_non_nullable
as List<BossDef>,
  ));
}
/// Create a copy of BossesFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BossTemplateCopyWith<$Res> get template {
  
  return $BossTemplateCopyWith<$Res>(_self.template, (value) {
    return _then(_self.copyWith(template: value));
  });
}
}


/// Adds pattern-matching-related methods to [BossesFile].
extension BossesFilePatterns on BossesFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BossesFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BossesFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BossesFile value)  $default,){
final _that = this;
switch (_that) {
case _BossesFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BossesFile value)?  $default,){
final _that = this;
switch (_that) {
case _BossesFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  BossTemplate template,  List<BossDef> bosses)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BossesFile() when $default != null:
return $default(_that.schema,_that.dataVersion,_that.source,_that.template,_that.bosses);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  BossTemplate template,  List<BossDef> bosses)  $default,) {final _that = this;
switch (_that) {
case _BossesFile():
return $default(_that.schema,_that.dataVersion,_that.source,_that.template,_that.bosses);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  BossTemplate template,  List<BossDef> bosses)?  $default,) {final _that = this;
switch (_that) {
case _BossesFile() when $default != null:
return $default(_that.schema,_that.dataVersion,_that.source,_that.template,_that.bosses);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BossesFile implements BossesFile {
  const _BossesFile({@JsonKey(name: r'$schema') required this.schema, required this.dataVersion, required this.source, required this.template, required  List<BossDef> bosses}): _bosses = bosses;
  factory _BossesFile.fromJson(Map<String, dynamic> json) => _$BossesFileFromJson(json);

@override@JsonKey(name: r'$schema') final  String schema;
@override final  String dataVersion;
@override final  String source;
@override final  BossTemplate template;
 final  List<BossDef> _bosses;
@override List<BossDef> get bosses {
  if (_bosses is EqualUnmodifiableListView) return _bosses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bosses);
}


/// Create a copy of BossesFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BossesFileCopyWith<_BossesFile> get copyWith => __$BossesFileCopyWithImpl<_BossesFile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BossesFileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BossesFile&&(identical(other.schema, schema) || other.schema == schema)&&(identical(other.dataVersion, dataVersion) || other.dataVersion == dataVersion)&&(identical(other.source, source) || other.source == source)&&(identical(other.template, template) || other.template == template)&&const DeepCollectionEquality().equals(other.bosses, _bosses));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,schema,dataVersion,source,template,const DeepCollectionEquality().hash(_bosses));
}

@override
String toString() {
    return 'BossesFile(schema: $schema, dataVersion: $dataVersion, source: $source, template: $template, bosses: $bosses)';
}


}

/// @nodoc
abstract mixin class _$BossesFileCopyWith<$Res> implements $BossesFileCopyWith<$Res> {
  factory _$BossesFileCopyWith(_BossesFile value, $Res Function(_BossesFile) _then) = __$BossesFileCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: r'$schema') String schema, String dataVersion, String source, BossTemplate template, List<BossDef> bosses
});


@override $BossTemplateCopyWith<$Res> get template;

}
/// @nodoc
class __$BossesFileCopyWithImpl<$Res>
    implements _$BossesFileCopyWith<$Res> {
  __$BossesFileCopyWithImpl(this._self, this._then);

  final _BossesFile _self;
  final $Res Function(_BossesFile) _then;

/// Create a copy of BossesFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schema = null,Object? dataVersion = null,Object? source = null,Object? template = null,Object? bosses = null,}) {
  return _then(_BossesFile(
schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,dataVersion: null == dataVersion ? _self.dataVersion : dataVersion // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,template: null == template ? _self.template : template // ignore: cast_nullable_to_non_nullable
as BossTemplate,bosses: null == bosses ? _self._bosses : bosses // ignore: cast_nullable_to_non_nullable
as List<BossDef>,
  ));
}

/// Create a copy of BossesFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BossTemplateCopyWith<$Res> get template {
  
  return $BossTemplateCopyWith<$Res>(_self.template, (value) {
    return _then(_self.copyWith(template: value));
  });
}
}


/// @nodoc
mixin _$BossTemplate {

 double get hpXGrunt; double get atkXGrunt; double get defXGrunt; double get spd; double get act10HpMult;
/// Create a copy of BossTemplate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BossTemplateCopyWith<BossTemplate> get copyWith => _$BossTemplateCopyWithImpl<BossTemplate>(this as BossTemplate, _$identity);

  /// Serializes this BossTemplate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BossTemplate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BossTemplate&&(identical(other.hpXGrunt, _this.hpXGrunt) || other.hpXGrunt == _this.hpXGrunt)&&(identical(other.atkXGrunt, _this.atkXGrunt) || other.atkXGrunt == _this.atkXGrunt)&&(identical(other.defXGrunt, _this.defXGrunt) || other.defXGrunt == _this.defXGrunt)&&(identical(other.spd, _this.spd) || other.spd == _this.spd)&&(identical(other.act10HpMult, _this.act10HpMult) || other.act10HpMult == _this.act10HpMult));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BossTemplate;
  return Object.hash(runtimeType,_this.hpXGrunt,_this.atkXGrunt,_this.defXGrunt,_this.spd,_this.act10HpMult);
}

@override
String toString() {
  final _this = this as BossTemplate;
  return 'BossTemplate(hpXGrunt: ${_this.hpXGrunt}, atkXGrunt: ${_this.atkXGrunt}, defXGrunt: ${_this.defXGrunt}, spd: ${_this.spd}, act10HpMult: ${_this.act10HpMult})';
}


}

/// @nodoc
abstract mixin class $BossTemplateCopyWith<$Res>  {
  factory $BossTemplateCopyWith(BossTemplate value, $Res Function(BossTemplate) _then) = _$BossTemplateCopyWithImpl;
@useResult
$Res call({
 double hpXGrunt, double atkXGrunt, double defXGrunt, double spd, double act10HpMult
});




}
/// @nodoc
class _$BossTemplateCopyWithImpl<$Res>
    implements $BossTemplateCopyWith<$Res> {
  _$BossTemplateCopyWithImpl(this._self, this._then);

  final BossTemplate _self;
  final $Res Function(BossTemplate) _then;

/// Create a copy of BossTemplate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? hpXGrunt = null,Object? atkXGrunt = null,Object? defXGrunt = null,Object? spd = null,Object? act10HpMult = null,}) {
  return _then(BossTemplate(
hpXGrunt: null == hpXGrunt ? _self.hpXGrunt : hpXGrunt // ignore: cast_nullable_to_non_nullable
as double,atkXGrunt: null == atkXGrunt ? _self.atkXGrunt : atkXGrunt // ignore: cast_nullable_to_non_nullable
as double,defXGrunt: null == defXGrunt ? _self.defXGrunt : defXGrunt // ignore: cast_nullable_to_non_nullable
as double,spd: null == spd ? _self.spd : spd // ignore: cast_nullable_to_non_nullable
as double,act10HpMult: null == act10HpMult ? _self.act10HpMult : act10HpMult // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [BossTemplate].
extension BossTemplatePatterns on BossTemplate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BossTemplate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BossTemplate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BossTemplate value)  $default,){
final _that = this;
switch (_that) {
case _BossTemplate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BossTemplate value)?  $default,){
final _that = this;
switch (_that) {
case _BossTemplate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double hpXGrunt,  double atkXGrunt,  double defXGrunt,  double spd,  double act10HpMult)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BossTemplate() when $default != null:
return $default(_that.hpXGrunt,_that.atkXGrunt,_that.defXGrunt,_that.spd,_that.act10HpMult);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double hpXGrunt,  double atkXGrunt,  double defXGrunt,  double spd,  double act10HpMult)  $default,) {final _that = this;
switch (_that) {
case _BossTemplate():
return $default(_that.hpXGrunt,_that.atkXGrunt,_that.defXGrunt,_that.spd,_that.act10HpMult);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double hpXGrunt,  double atkXGrunt,  double defXGrunt,  double spd,  double act10HpMult)?  $default,) {final _that = this;
switch (_that) {
case _BossTemplate() when $default != null:
return $default(_that.hpXGrunt,_that.atkXGrunt,_that.defXGrunt,_that.spd,_that.act10HpMult);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BossTemplate implements BossTemplate {
  const _BossTemplate({required this.hpXGrunt, required this.atkXGrunt, required this.defXGrunt, required this.spd, required this.act10HpMult});
  factory _BossTemplate.fromJson(Map<String, dynamic> json) => _$BossTemplateFromJson(json);

@override final  double hpXGrunt;
@override final  double atkXGrunt;
@override final  double defXGrunt;
@override final  double spd;
@override final  double act10HpMult;

/// Create a copy of BossTemplate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BossTemplateCopyWith<_BossTemplate> get copyWith => __$BossTemplateCopyWithImpl<_BossTemplate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BossTemplateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BossTemplate&&(identical(other.hpXGrunt, hpXGrunt) || other.hpXGrunt == hpXGrunt)&&(identical(other.atkXGrunt, atkXGrunt) || other.atkXGrunt == atkXGrunt)&&(identical(other.defXGrunt, defXGrunt) || other.defXGrunt == defXGrunt)&&(identical(other.spd, spd) || other.spd == spd)&&(identical(other.act10HpMult, act10HpMult) || other.act10HpMult == act10HpMult));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,hpXGrunt,atkXGrunt,defXGrunt,spd,act10HpMult);
}

@override
String toString() {
    return 'BossTemplate(hpXGrunt: $hpXGrunt, atkXGrunt: $atkXGrunt, defXGrunt: $defXGrunt, spd: $spd, act10HpMult: $act10HpMult)';
}


}

/// @nodoc
abstract mixin class _$BossTemplateCopyWith<$Res> implements $BossTemplateCopyWith<$Res> {
  factory _$BossTemplateCopyWith(_BossTemplate value, $Res Function(_BossTemplate) _then) = __$BossTemplateCopyWithImpl;
@override @useResult
$Res call({
 double hpXGrunt, double atkXGrunt, double defXGrunt, double spd, double act10HpMult
});




}
/// @nodoc
class __$BossTemplateCopyWithImpl<$Res>
    implements _$BossTemplateCopyWith<$Res> {
  __$BossTemplateCopyWithImpl(this._self, this._then);

  final _BossTemplate _self;
  final $Res Function(_BossTemplate) _then;

/// Create a copy of BossTemplate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? hpXGrunt = null,Object? atkXGrunt = null,Object? defXGrunt = null,Object? spd = null,Object? act10HpMult = null,}) {
  return _then(_BossTemplate(
hpXGrunt: null == hpXGrunt ? _self.hpXGrunt : hpXGrunt // ignore: cast_nullable_to_non_nullable
as double,atkXGrunt: null == atkXGrunt ? _self.atkXGrunt : atkXGrunt // ignore: cast_nullable_to_non_nullable
as double,defXGrunt: null == defXGrunt ? _self.defXGrunt : defXGrunt // ignore: cast_nullable_to_non_nullable
as double,spd: null == spd ? _self.spd : spd // ignore: cast_nullable_to_non_nullable
as double,act10HpMult: null == act10HpMult ? _self.act10HpMult : act10HpMult // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$BossDef {

 String get id; String get nameKey;/// `story` or `raid`.
 String get kind; int? get chapter; int? get act; String get element; String get sprite; List<BossMechanic> get mechanics; String? get unlocksUnit; String? get targeting; String? get raid; num? get d; num? get hpMult;/// Per-boss stat tweaks against the boss template (fractions; owner
/// Q57): its own SPD, with ATK traded so damage per second is unchanged.
 Map<String, double> get statTweak;
/// Create a copy of BossDef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BossDefCopyWith<BossDef> get copyWith => _$BossDefCopyWithImpl<BossDef>(this as BossDef, _$identity);

  /// Serializes this BossDef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BossDef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BossDef&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nameKey, _this.nameKey) || other.nameKey == _this.nameKey)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.chapter, _this.chapter) || other.chapter == _this.chapter)&&(identical(other.act, _this.act) || other.act == _this.act)&&(identical(other.element, _this.element) || other.element == _this.element)&&(identical(other.sprite, _this.sprite) || other.sprite == _this.sprite)&&const DeepCollectionEquality().equals(other.mechanics, _this.mechanics)&&(identical(other.unlocksUnit, _this.unlocksUnit) || other.unlocksUnit == _this.unlocksUnit)&&(identical(other.targeting, _this.targeting) || other.targeting == _this.targeting)&&(identical(other.raid, _this.raid) || other.raid == _this.raid)&&(identical(other.d, _this.d) || other.d == _this.d)&&(identical(other.hpMult, _this.hpMult) || other.hpMult == _this.hpMult)&&const DeepCollectionEquality().equals(other.statTweak, _this.statTweak));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BossDef;
  return Object.hash(runtimeType,_this.id,_this.nameKey,_this.kind,_this.chapter,_this.act,_this.element,_this.sprite,const DeepCollectionEquality().hash(_this.mechanics),_this.unlocksUnit,_this.targeting,_this.raid,_this.d,_this.hpMult,const DeepCollectionEquality().hash(_this.statTweak));
}

@override
String toString() {
  final _this = this as BossDef;
  return 'BossDef(id: ${_this.id}, nameKey: ${_this.nameKey}, kind: ${_this.kind}, chapter: ${_this.chapter}, act: ${_this.act}, element: ${_this.element}, sprite: ${_this.sprite}, mechanics: ${_this.mechanics}, unlocksUnit: ${_this.unlocksUnit}, targeting: ${_this.targeting}, raid: ${_this.raid}, d: ${_this.d}, hpMult: ${_this.hpMult}, statTweak: ${_this.statTweak})';
}


}

/// @nodoc
abstract mixin class $BossDefCopyWith<$Res>  {
  factory $BossDefCopyWith(BossDef value, $Res Function(BossDef) _then) = _$BossDefCopyWithImpl;
@useResult
$Res call({
 String id, String nameKey, String kind, int? chapter, int? act, String element, String sprite, List<BossMechanic> mechanics, String? unlocksUnit, String? targeting, String? raid, num? d, num? hpMult, Map<String, double> statTweak
});




}
/// @nodoc
class _$BossDefCopyWithImpl<$Res>
    implements $BossDefCopyWith<$Res> {
  _$BossDefCopyWithImpl(this._self, this._then);

  final BossDef _self;
  final $Res Function(BossDef) _then;

/// Create a copy of BossDef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nameKey = null,Object? kind = null,Object? chapter = freezed,Object? act = freezed,Object? element = null,Object? sprite = null,Object? mechanics = null,Object? unlocksUnit = freezed,Object? targeting = freezed,Object? raid = freezed,Object? d = freezed,Object? hpMult = freezed,Object? statTweak = null,}) {
  return _then(BossDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameKey: null == nameKey ? _self.nameKey : nameKey // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,chapter: freezed == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as int?,act: freezed == act ? _self.act : act // ignore: cast_nullable_to_non_nullable
as int?,element: null == element ? _self.element : element // ignore: cast_nullable_to_non_nullable
as String,sprite: null == sprite ? _self.sprite : sprite // ignore: cast_nullable_to_non_nullable
as String,mechanics: null == mechanics ? _self.mechanics : mechanics // ignore: cast_nullable_to_non_nullable
as List<BossMechanic>,unlocksUnit: freezed == unlocksUnit ? _self.unlocksUnit : unlocksUnit // ignore: cast_nullable_to_non_nullable
as String?,targeting: freezed == targeting ? _self.targeting : targeting // ignore: cast_nullable_to_non_nullable
as String?,raid: freezed == raid ? _self.raid : raid // ignore: cast_nullable_to_non_nullable
as String?,d: freezed == d ? _self.d : d // ignore: cast_nullable_to_non_nullable
as num?,hpMult: freezed == hpMult ? _self.hpMult : hpMult // ignore: cast_nullable_to_non_nullable
as num?,statTweak: null == statTweak ? _self.statTweak : statTweak // ignore: cast_nullable_to_non_nullable
as Map<String, double>,
  ));
}

}


/// Adds pattern-matching-related methods to [BossDef].
extension BossDefPatterns on BossDef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BossDef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BossDef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BossDef value)  $default,){
final _that = this;
switch (_that) {
case _BossDef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BossDef value)?  $default,){
final _that = this;
switch (_that) {
case _BossDef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String nameKey,  String kind,  int? chapter,  int? act,  String element,  String sprite,  List<BossMechanic> mechanics,  String? unlocksUnit,  String? targeting,  String? raid,  num? d,  num? hpMult,  Map<String, double> statTweak)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BossDef() when $default != null:
return $default(_that.id,_that.nameKey,_that.kind,_that.chapter,_that.act,_that.element,_that.sprite,_that.mechanics,_that.unlocksUnit,_that.targeting,_that.raid,_that.d,_that.hpMult,_that.statTweak);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String nameKey,  String kind,  int? chapter,  int? act,  String element,  String sprite,  List<BossMechanic> mechanics,  String? unlocksUnit,  String? targeting,  String? raid,  num? d,  num? hpMult,  Map<String, double> statTweak)  $default,) {final _that = this;
switch (_that) {
case _BossDef():
return $default(_that.id,_that.nameKey,_that.kind,_that.chapter,_that.act,_that.element,_that.sprite,_that.mechanics,_that.unlocksUnit,_that.targeting,_that.raid,_that.d,_that.hpMult,_that.statTweak);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String nameKey,  String kind,  int? chapter,  int? act,  String element,  String sprite,  List<BossMechanic> mechanics,  String? unlocksUnit,  String? targeting,  String? raid,  num? d,  num? hpMult,  Map<String, double> statTweak)?  $default,) {final _that = this;
switch (_that) {
case _BossDef() when $default != null:
return $default(_that.id,_that.nameKey,_that.kind,_that.chapter,_that.act,_that.element,_that.sprite,_that.mechanics,_that.unlocksUnit,_that.targeting,_that.raid,_that.d,_that.hpMult,_that.statTweak);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BossDef implements BossDef {
  const _BossDef({required this.id, required this.nameKey, required this.kind, this.chapter, this.act, required this.element, required this.sprite, required  List<BossMechanic> mechanics, this.unlocksUnit, this.targeting, this.raid, this.d, this.hpMult,  Map<String, double> statTweak = const <String, double>{}}): _mechanics = mechanics,_statTweak = statTweak;
  factory _BossDef.fromJson(Map<String, dynamic> json) => _$BossDefFromJson(json);

@override final  String id;
@override final  String nameKey;
/// `story` or `raid`.
@override final  String kind;
@override final  int? chapter;
@override final  int? act;
@override final  String element;
@override final  String sprite;
 final  List<BossMechanic> _mechanics;
@override List<BossMechanic> get mechanics {
  if (_mechanics is EqualUnmodifiableListView) return _mechanics;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_mechanics);
}

@override final  String? unlocksUnit;
@override final  String? targeting;
@override final  String? raid;
@override final  num? d;
@override final  num? hpMult;
/// Per-boss stat tweaks against the boss template (fractions; owner
/// Q57): its own SPD, with ATK traded so damage per second is unchanged.
 final  Map<String, double> _statTweak;
/// Per-boss stat tweaks against the boss template (fractions; owner
/// Q57): its own SPD, with ATK traded so damage per second is unchanged.
@override@JsonKey() Map<String, double> get statTweak {
  if (_statTweak is EqualUnmodifiableMapView) return _statTweak;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_statTweak);
}


/// Create a copy of BossDef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BossDefCopyWith<_BossDef> get copyWith => __$BossDefCopyWithImpl<_BossDef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BossDefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BossDef&&(identical(other.id, id) || other.id == id)&&(identical(other.nameKey, nameKey) || other.nameKey == nameKey)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.chapter, chapter) || other.chapter == chapter)&&(identical(other.act, act) || other.act == act)&&(identical(other.element, element) || other.element == element)&&(identical(other.sprite, sprite) || other.sprite == sprite)&&const DeepCollectionEquality().equals(other.mechanics, _mechanics)&&(identical(other.unlocksUnit, unlocksUnit) || other.unlocksUnit == unlocksUnit)&&(identical(other.targeting, targeting) || other.targeting == targeting)&&(identical(other.raid, raid) || other.raid == raid)&&(identical(other.d, d) || other.d == d)&&(identical(other.hpMult, hpMult) || other.hpMult == hpMult)&&const DeepCollectionEquality().equals(other.statTweak, _statTweak));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,nameKey,kind,chapter,act,element,sprite,const DeepCollectionEquality().hash(_mechanics),unlocksUnit,targeting,raid,d,hpMult,const DeepCollectionEquality().hash(_statTweak));
}

@override
String toString() {
    return 'BossDef(id: $id, nameKey: $nameKey, kind: $kind, chapter: $chapter, act: $act, element: $element, sprite: $sprite, mechanics: $mechanics, unlocksUnit: $unlocksUnit, targeting: $targeting, raid: $raid, d: $d, hpMult: $hpMult, statTweak: $statTweak)';
}


}

/// @nodoc
abstract mixin class _$BossDefCopyWith<$Res> implements $BossDefCopyWith<$Res> {
  factory _$BossDefCopyWith(_BossDef value, $Res Function(_BossDef) _then) = __$BossDefCopyWithImpl;
@override @useResult
$Res call({
 String id, String nameKey, String kind, int? chapter, int? act, String element, String sprite, List<BossMechanic> mechanics, String? unlocksUnit, String? targeting, String? raid, num? d, num? hpMult, Map<String, double> statTweak
});




}
/// @nodoc
class __$BossDefCopyWithImpl<$Res>
    implements _$BossDefCopyWith<$Res> {
  __$BossDefCopyWithImpl(this._self, this._then);

  final _BossDef _self;
  final $Res Function(_BossDef) _then;

/// Create a copy of BossDef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nameKey = null,Object? kind = null,Object? chapter = freezed,Object? act = freezed,Object? element = null,Object? sprite = null,Object? mechanics = null,Object? unlocksUnit = freezed,Object? targeting = freezed,Object? raid = freezed,Object? d = freezed,Object? hpMult = freezed,Object? statTweak = null,}) {
  return _then(_BossDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameKey: null == nameKey ? _self.nameKey : nameKey // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,chapter: freezed == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as int?,act: freezed == act ? _self.act : act // ignore: cast_nullable_to_non_nullable
as int?,element: null == element ? _self.element : element // ignore: cast_nullable_to_non_nullable
as String,sprite: null == sprite ? _self.sprite : sprite // ignore: cast_nullable_to_non_nullable
as String,mechanics: null == mechanics ? _self._mechanics : mechanics // ignore: cast_nullable_to_non_nullable
as List<BossMechanic>,unlocksUnit: freezed == unlocksUnit ? _self.unlocksUnit : unlocksUnit // ignore: cast_nullable_to_non_nullable
as String?,targeting: freezed == targeting ? _self.targeting : targeting // ignore: cast_nullable_to_non_nullable
as String?,raid: freezed == raid ? _self.raid : raid // ignore: cast_nullable_to_non_nullable
as String?,d: freezed == d ? _self.d : d // ignore: cast_nullable_to_non_nullable
as num?,hpMult: freezed == hpMult ? _self.hpMult : hpMult // ignore: cast_nullable_to_non_nullable
as num?,statTweak: null == statTweak ? _self._statTweak : statTweak // ignore: cast_nullable_to_non_nullable
as Map<String, double>,
  ));
}


}


/// @nodoc
mixin _$BossMechanic {

 String get id; num? get everyS; num? get everySBelowHalf;/// Active from the start of the fight.
 bool? get start; num? get thenEveryS; double? get atHpBelow; bool? get once; num? get warnS; String? get warnKey; String? get vfx; List<Effect> get effects;
/// Create a copy of BossMechanic
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BossMechanicCopyWith<BossMechanic> get copyWith => _$BossMechanicCopyWithImpl<BossMechanic>(this as BossMechanic, _$identity);

  /// Serializes this BossMechanic to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BossMechanic;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BossMechanic&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.everyS, _this.everyS) || other.everyS == _this.everyS)&&(identical(other.everySBelowHalf, _this.everySBelowHalf) || other.everySBelowHalf == _this.everySBelowHalf)&&(identical(other.start, _this.start) || other.start == _this.start)&&(identical(other.thenEveryS, _this.thenEveryS) || other.thenEveryS == _this.thenEveryS)&&(identical(other.atHpBelow, _this.atHpBelow) || other.atHpBelow == _this.atHpBelow)&&(identical(other.once, _this.once) || other.once == _this.once)&&(identical(other.warnS, _this.warnS) || other.warnS == _this.warnS)&&(identical(other.warnKey, _this.warnKey) || other.warnKey == _this.warnKey)&&(identical(other.vfx, _this.vfx) || other.vfx == _this.vfx)&&const DeepCollectionEquality().equals(other.effects, _this.effects));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BossMechanic;
  return Object.hash(runtimeType,_this.id,_this.everyS,_this.everySBelowHalf,_this.start,_this.thenEveryS,_this.atHpBelow,_this.once,_this.warnS,_this.warnKey,_this.vfx,const DeepCollectionEquality().hash(_this.effects));
}

@override
String toString() {
  final _this = this as BossMechanic;
  return 'BossMechanic(id: ${_this.id}, everyS: ${_this.everyS}, everySBelowHalf: ${_this.everySBelowHalf}, start: ${_this.start}, thenEveryS: ${_this.thenEveryS}, atHpBelow: ${_this.atHpBelow}, once: ${_this.once}, warnS: ${_this.warnS}, warnKey: ${_this.warnKey}, vfx: ${_this.vfx}, effects: ${_this.effects})';
}


}

/// @nodoc
abstract mixin class $BossMechanicCopyWith<$Res>  {
  factory $BossMechanicCopyWith(BossMechanic value, $Res Function(BossMechanic) _then) = _$BossMechanicCopyWithImpl;
@useResult
$Res call({
 String id, num? everyS, num? everySBelowHalf, bool? start, num? thenEveryS, double? atHpBelow, bool? once, num? warnS, String? warnKey, String? vfx, List<Effect> effects
});




}
/// @nodoc
class _$BossMechanicCopyWithImpl<$Res>
    implements $BossMechanicCopyWith<$Res> {
  _$BossMechanicCopyWithImpl(this._self, this._then);

  final BossMechanic _self;
  final $Res Function(BossMechanic) _then;

/// Create a copy of BossMechanic
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? everyS = freezed,Object? everySBelowHalf = freezed,Object? start = freezed,Object? thenEveryS = freezed,Object? atHpBelow = freezed,Object? once = freezed,Object? warnS = freezed,Object? warnKey = freezed,Object? vfx = freezed,Object? effects = null,}) {
  return _then(BossMechanic(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,everyS: freezed == everyS ? _self.everyS : everyS // ignore: cast_nullable_to_non_nullable
as num?,everySBelowHalf: freezed == everySBelowHalf ? _self.everySBelowHalf : everySBelowHalf // ignore: cast_nullable_to_non_nullable
as num?,start: freezed == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as bool?,thenEveryS: freezed == thenEveryS ? _self.thenEveryS : thenEveryS // ignore: cast_nullable_to_non_nullable
as num?,atHpBelow: freezed == atHpBelow ? _self.atHpBelow : atHpBelow // ignore: cast_nullable_to_non_nullable
as double?,once: freezed == once ? _self.once : once // ignore: cast_nullable_to_non_nullable
as bool?,warnS: freezed == warnS ? _self.warnS : warnS // ignore: cast_nullable_to_non_nullable
as num?,warnKey: freezed == warnKey ? _self.warnKey : warnKey // ignore: cast_nullable_to_non_nullable
as String?,vfx: freezed == vfx ? _self.vfx : vfx // ignore: cast_nullable_to_non_nullable
as String?,effects: null == effects ? _self.effects : effects // ignore: cast_nullable_to_non_nullable
as List<Effect>,
  ));
}

}


/// Adds pattern-matching-related methods to [BossMechanic].
extension BossMechanicPatterns on BossMechanic {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BossMechanic value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BossMechanic() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BossMechanic value)  $default,){
final _that = this;
switch (_that) {
case _BossMechanic():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BossMechanic value)?  $default,){
final _that = this;
switch (_that) {
case _BossMechanic() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  num? everyS,  num? everySBelowHalf,  bool? start,  num? thenEveryS,  double? atHpBelow,  bool? once,  num? warnS,  String? warnKey,  String? vfx,  List<Effect> effects)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BossMechanic() when $default != null:
return $default(_that.id,_that.everyS,_that.everySBelowHalf,_that.start,_that.thenEveryS,_that.atHpBelow,_that.once,_that.warnS,_that.warnKey,_that.vfx,_that.effects);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  num? everyS,  num? everySBelowHalf,  bool? start,  num? thenEveryS,  double? atHpBelow,  bool? once,  num? warnS,  String? warnKey,  String? vfx,  List<Effect> effects)  $default,) {final _that = this;
switch (_that) {
case _BossMechanic():
return $default(_that.id,_that.everyS,_that.everySBelowHalf,_that.start,_that.thenEveryS,_that.atHpBelow,_that.once,_that.warnS,_that.warnKey,_that.vfx,_that.effects);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  num? everyS,  num? everySBelowHalf,  bool? start,  num? thenEveryS,  double? atHpBelow,  bool? once,  num? warnS,  String? warnKey,  String? vfx,  List<Effect> effects)?  $default,) {final _that = this;
switch (_that) {
case _BossMechanic() when $default != null:
return $default(_that.id,_that.everyS,_that.everySBelowHalf,_that.start,_that.thenEveryS,_that.atHpBelow,_that.once,_that.warnS,_that.warnKey,_that.vfx,_that.effects);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BossMechanic implements BossMechanic {
  const _BossMechanic({required this.id, this.everyS, this.everySBelowHalf, this.start, this.thenEveryS, this.atHpBelow, this.once, this.warnS, this.warnKey, this.vfx, required  List<Effect> effects}): _effects = effects;
  factory _BossMechanic.fromJson(Map<String, dynamic> json) => _$BossMechanicFromJson(json);

@override final  String id;
@override final  num? everyS;
@override final  num? everySBelowHalf;
/// Active from the start of the fight.
@override final  bool? start;
@override final  num? thenEveryS;
@override final  double? atHpBelow;
@override final  bool? once;
@override final  num? warnS;
@override final  String? warnKey;
@override final  String? vfx;
 final  List<Effect> _effects;
@override List<Effect> get effects {
  if (_effects is EqualUnmodifiableListView) return _effects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_effects);
}


/// Create a copy of BossMechanic
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BossMechanicCopyWith<_BossMechanic> get copyWith => __$BossMechanicCopyWithImpl<_BossMechanic>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BossMechanicToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BossMechanic&&(identical(other.id, id) || other.id == id)&&(identical(other.everyS, everyS) || other.everyS == everyS)&&(identical(other.everySBelowHalf, everySBelowHalf) || other.everySBelowHalf == everySBelowHalf)&&(identical(other.start, start) || other.start == start)&&(identical(other.thenEveryS, thenEveryS) || other.thenEveryS == thenEveryS)&&(identical(other.atHpBelow, atHpBelow) || other.atHpBelow == atHpBelow)&&(identical(other.once, once) || other.once == once)&&(identical(other.warnS, warnS) || other.warnS == warnS)&&(identical(other.warnKey, warnKey) || other.warnKey == warnKey)&&(identical(other.vfx, vfx) || other.vfx == vfx)&&const DeepCollectionEquality().equals(other.effects, _effects));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,everyS,everySBelowHalf,start,thenEveryS,atHpBelow,once,warnS,warnKey,vfx,const DeepCollectionEquality().hash(_effects));
}

@override
String toString() {
    return 'BossMechanic(id: $id, everyS: $everyS, everySBelowHalf: $everySBelowHalf, start: $start, thenEveryS: $thenEveryS, atHpBelow: $atHpBelow, once: $once, warnS: $warnS, warnKey: $warnKey, vfx: $vfx, effects: $effects)';
}


}

/// @nodoc
abstract mixin class _$BossMechanicCopyWith<$Res> implements $BossMechanicCopyWith<$Res> {
  factory _$BossMechanicCopyWith(_BossMechanic value, $Res Function(_BossMechanic) _then) = __$BossMechanicCopyWithImpl;
@override @useResult
$Res call({
 String id, num? everyS, num? everySBelowHalf, bool? start, num? thenEveryS, double? atHpBelow, bool? once, num? warnS, String? warnKey, String? vfx, List<Effect> effects
});




}
/// @nodoc
class __$BossMechanicCopyWithImpl<$Res>
    implements _$BossMechanicCopyWith<$Res> {
  __$BossMechanicCopyWithImpl(this._self, this._then);

  final _BossMechanic _self;
  final $Res Function(_BossMechanic) _then;

/// Create a copy of BossMechanic
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? everyS = freezed,Object? everySBelowHalf = freezed,Object? start = freezed,Object? thenEveryS = freezed,Object? atHpBelow = freezed,Object? once = freezed,Object? warnS = freezed,Object? warnKey = freezed,Object? vfx = freezed,Object? effects = null,}) {
  return _then(_BossMechanic(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,everyS: freezed == everyS ? _self.everyS : everyS // ignore: cast_nullable_to_non_nullable
as num?,everySBelowHalf: freezed == everySBelowHalf ? _self.everySBelowHalf : everySBelowHalf // ignore: cast_nullable_to_non_nullable
as num?,start: freezed == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as bool?,thenEveryS: freezed == thenEveryS ? _self.thenEveryS : thenEveryS // ignore: cast_nullable_to_non_nullable
as num?,atHpBelow: freezed == atHpBelow ? _self.atHpBelow : atHpBelow // ignore: cast_nullable_to_non_nullable
as double?,once: freezed == once ? _self.once : once // ignore: cast_nullable_to_non_nullable
as bool?,warnS: freezed == warnS ? _self.warnS : warnS // ignore: cast_nullable_to_non_nullable
as num?,warnKey: freezed == warnKey ? _self.warnKey : warnKey // ignore: cast_nullable_to_non_nullable
as String?,vfx: freezed == vfx ? _self.vfx : vfx // ignore: cast_nullable_to_non_nullable
as String?,effects: null == effects ? _self._effects : effects // ignore: cast_nullable_to_non_nullable
as List<Effect>,
  ));
}


}


/// @nodoc
mixin _$StagesFile {

@JsonKey(name: r'$schema') String get schema; String get dataVersion; String get source; DFormulas get dFormulas; List<ChapterDef> get chapters; List<RaidDef> get raids; StoryRules get story; LegendRules get legend; TutorialDef get tutorial; InfiniteRules get infinite; RecommendedPower get recommendedPower;
/// Create a copy of StagesFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StagesFileCopyWith<StagesFile> get copyWith => _$StagesFileCopyWithImpl<StagesFile>(this as StagesFile, _$identity);

  /// Serializes this StagesFile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StagesFile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StagesFile&&(identical(other.schema, _this.schema) || other.schema == _this.schema)&&(identical(other.dataVersion, _this.dataVersion) || other.dataVersion == _this.dataVersion)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.dFormulas, _this.dFormulas) || other.dFormulas == _this.dFormulas)&&const DeepCollectionEquality().equals(other.chapters, _this.chapters)&&const DeepCollectionEquality().equals(other.raids, _this.raids)&&(identical(other.story, _this.story) || other.story == _this.story)&&(identical(other.legend, _this.legend) || other.legend == _this.legend)&&(identical(other.tutorial, _this.tutorial) || other.tutorial == _this.tutorial)&&(identical(other.infinite, _this.infinite) || other.infinite == _this.infinite)&&(identical(other.recommendedPower, _this.recommendedPower) || other.recommendedPower == _this.recommendedPower));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StagesFile;
  return Object.hash(runtimeType,_this.schema,_this.dataVersion,_this.source,_this.dFormulas,const DeepCollectionEquality().hash(_this.chapters),const DeepCollectionEquality().hash(_this.raids),_this.story,_this.legend,_this.tutorial,_this.infinite,_this.recommendedPower);
}

@override
String toString() {
  final _this = this as StagesFile;
  return 'StagesFile(schema: ${_this.schema}, dataVersion: ${_this.dataVersion}, source: ${_this.source}, dFormulas: ${_this.dFormulas}, chapters: ${_this.chapters}, raids: ${_this.raids}, story: ${_this.story}, legend: ${_this.legend}, tutorial: ${_this.tutorial}, infinite: ${_this.infinite}, recommendedPower: ${_this.recommendedPower})';
}


}

/// @nodoc
abstract mixin class $StagesFileCopyWith<$Res>  {
  factory $StagesFileCopyWith(StagesFile value, $Res Function(StagesFile) _then) = _$StagesFileCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: r'$schema') String schema, String dataVersion, String source, DFormulas dFormulas, List<ChapterDef> chapters, List<RaidDef> raids, StoryRules story, LegendRules legend, TutorialDef tutorial, InfiniteRules infinite, RecommendedPower recommendedPower
});


$DFormulasCopyWith<$Res> get dFormulas;$StoryRulesCopyWith<$Res> get story;$LegendRulesCopyWith<$Res> get legend;$TutorialDefCopyWith<$Res> get tutorial;$InfiniteRulesCopyWith<$Res> get infinite;$RecommendedPowerCopyWith<$Res> get recommendedPower;

}
/// @nodoc
class _$StagesFileCopyWithImpl<$Res>
    implements $StagesFileCopyWith<$Res> {
  _$StagesFileCopyWithImpl(this._self, this._then);

  final StagesFile _self;
  final $Res Function(StagesFile) _then;

/// Create a copy of StagesFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schema = null,Object? dataVersion = null,Object? source = null,Object? dFormulas = null,Object? chapters = null,Object? raids = null,Object? story = null,Object? legend = null,Object? tutorial = null,Object? infinite = null,Object? recommendedPower = null,}) {
  return _then(StagesFile(
schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,dataVersion: null == dataVersion ? _self.dataVersion : dataVersion // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,dFormulas: null == dFormulas ? _self.dFormulas : dFormulas // ignore: cast_nullable_to_non_nullable
as DFormulas,chapters: null == chapters ? _self.chapters : chapters // ignore: cast_nullable_to_non_nullable
as List<ChapterDef>,raids: null == raids ? _self.raids : raids // ignore: cast_nullable_to_non_nullable
as List<RaidDef>,story: null == story ? _self.story : story // ignore: cast_nullable_to_non_nullable
as StoryRules,legend: null == legend ? _self.legend : legend // ignore: cast_nullable_to_non_nullable
as LegendRules,tutorial: null == tutorial ? _self.tutorial : tutorial // ignore: cast_nullable_to_non_nullable
as TutorialDef,infinite: null == infinite ? _self.infinite : infinite // ignore: cast_nullable_to_non_nullable
as InfiniteRules,recommendedPower: null == recommendedPower ? _self.recommendedPower : recommendedPower // ignore: cast_nullable_to_non_nullable
as RecommendedPower,
  ));
}
/// Create a copy of StagesFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DFormulasCopyWith<$Res> get dFormulas {
  
  return $DFormulasCopyWith<$Res>(_self.dFormulas, (value) {
    return _then(_self.copyWith(dFormulas: value));
  });
}/// Create a copy of StagesFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StoryRulesCopyWith<$Res> get story {
  
  return $StoryRulesCopyWith<$Res>(_self.story, (value) {
    return _then(_self.copyWith(story: value));
  });
}/// Create a copy of StagesFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LegendRulesCopyWith<$Res> get legend {
  
  return $LegendRulesCopyWith<$Res>(_self.legend, (value) {
    return _then(_self.copyWith(legend: value));
  });
}/// Create a copy of StagesFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TutorialDefCopyWith<$Res> get tutorial {
  
  return $TutorialDefCopyWith<$Res>(_self.tutorial, (value) {
    return _then(_self.copyWith(tutorial: value));
  });
}/// Create a copy of StagesFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InfiniteRulesCopyWith<$Res> get infinite {
  
  return $InfiniteRulesCopyWith<$Res>(_self.infinite, (value) {
    return _then(_self.copyWith(infinite: value));
  });
}/// Create a copy of StagesFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecommendedPowerCopyWith<$Res> get recommendedPower {
  
  return $RecommendedPowerCopyWith<$Res>(_self.recommendedPower, (value) {
    return _then(_self.copyWith(recommendedPower: value));
  });
}
}


/// Adds pattern-matching-related methods to [StagesFile].
extension StagesFilePatterns on StagesFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StagesFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StagesFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StagesFile value)  $default,){
final _that = this;
switch (_that) {
case _StagesFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StagesFile value)?  $default,){
final _that = this;
switch (_that) {
case _StagesFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  DFormulas dFormulas,  List<ChapterDef> chapters,  List<RaidDef> raids,  StoryRules story,  LegendRules legend,  TutorialDef tutorial,  InfiniteRules infinite,  RecommendedPower recommendedPower)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StagesFile() when $default != null:
return $default(_that.schema,_that.dataVersion,_that.source,_that.dFormulas,_that.chapters,_that.raids,_that.story,_that.legend,_that.tutorial,_that.infinite,_that.recommendedPower);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  DFormulas dFormulas,  List<ChapterDef> chapters,  List<RaidDef> raids,  StoryRules story,  LegendRules legend,  TutorialDef tutorial,  InfiniteRules infinite,  RecommendedPower recommendedPower)  $default,) {final _that = this;
switch (_that) {
case _StagesFile():
return $default(_that.schema,_that.dataVersion,_that.source,_that.dFormulas,_that.chapters,_that.raids,_that.story,_that.legend,_that.tutorial,_that.infinite,_that.recommendedPower);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  DFormulas dFormulas,  List<ChapterDef> chapters,  List<RaidDef> raids,  StoryRules story,  LegendRules legend,  TutorialDef tutorial,  InfiniteRules infinite,  RecommendedPower recommendedPower)?  $default,) {final _that = this;
switch (_that) {
case _StagesFile() when $default != null:
return $default(_that.schema,_that.dataVersion,_that.source,_that.dFormulas,_that.chapters,_that.raids,_that.story,_that.legend,_that.tutorial,_that.infinite,_that.recommendedPower);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StagesFile implements StagesFile {
  const _StagesFile({@JsonKey(name: r'$schema') required this.schema, required this.dataVersion, required this.source, required this.dFormulas, required  List<ChapterDef> chapters, required  List<RaidDef> raids, required this.story, required this.legend, required this.tutorial, required this.infinite, required this.recommendedPower}): _chapters = chapters,_raids = raids;
  factory _StagesFile.fromJson(Map<String, dynamic> json) => _$StagesFileFromJson(json);

@override@JsonKey(name: r'$schema') final  String schema;
@override final  String dataVersion;
@override final  String source;
@override final  DFormulas dFormulas;
 final  List<ChapterDef> _chapters;
@override List<ChapterDef> get chapters {
  if (_chapters is EqualUnmodifiableListView) return _chapters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_chapters);
}

 final  List<RaidDef> _raids;
@override List<RaidDef> get raids {
  if (_raids is EqualUnmodifiableListView) return _raids;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_raids);
}

@override final  StoryRules story;
@override final  LegendRules legend;
@override final  TutorialDef tutorial;
@override final  InfiniteRules infinite;
@override final  RecommendedPower recommendedPower;

/// Create a copy of StagesFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StagesFileCopyWith<_StagesFile> get copyWith => __$StagesFileCopyWithImpl<_StagesFile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StagesFileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StagesFile&&(identical(other.schema, schema) || other.schema == schema)&&(identical(other.dataVersion, dataVersion) || other.dataVersion == dataVersion)&&(identical(other.source, source) || other.source == source)&&(identical(other.dFormulas, dFormulas) || other.dFormulas == dFormulas)&&const DeepCollectionEquality().equals(other.chapters, _chapters)&&const DeepCollectionEquality().equals(other.raids, _raids)&&(identical(other.story, story) || other.story == story)&&(identical(other.legend, legend) || other.legend == legend)&&(identical(other.tutorial, tutorial) || other.tutorial == tutorial)&&(identical(other.infinite, infinite) || other.infinite == infinite)&&(identical(other.recommendedPower, recommendedPower) || other.recommendedPower == recommendedPower));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,schema,dataVersion,source,dFormulas,const DeepCollectionEquality().hash(_chapters),const DeepCollectionEquality().hash(_raids),story,legend,tutorial,infinite,recommendedPower);
}

@override
String toString() {
    return 'StagesFile(schema: $schema, dataVersion: $dataVersion, source: $source, dFormulas: $dFormulas, chapters: $chapters, raids: $raids, story: $story, legend: $legend, tutorial: $tutorial, infinite: $infinite, recommendedPower: $recommendedPower)';
}


}

/// @nodoc
abstract mixin class _$StagesFileCopyWith<$Res> implements $StagesFileCopyWith<$Res> {
  factory _$StagesFileCopyWith(_StagesFile value, $Res Function(_StagesFile) _then) = __$StagesFileCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: r'$schema') String schema, String dataVersion, String source, DFormulas dFormulas, List<ChapterDef> chapters, List<RaidDef> raids, StoryRules story, LegendRules legend, TutorialDef tutorial, InfiniteRules infinite, RecommendedPower recommendedPower
});


@override $DFormulasCopyWith<$Res> get dFormulas;@override $StoryRulesCopyWith<$Res> get story;@override $LegendRulesCopyWith<$Res> get legend;@override $TutorialDefCopyWith<$Res> get tutorial;@override $InfiniteRulesCopyWith<$Res> get infinite;@override $RecommendedPowerCopyWith<$Res> get recommendedPower;

}
/// @nodoc
class __$StagesFileCopyWithImpl<$Res>
    implements _$StagesFileCopyWith<$Res> {
  __$StagesFileCopyWithImpl(this._self, this._then);

  final _StagesFile _self;
  final $Res Function(_StagesFile) _then;

/// Create a copy of StagesFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schema = null,Object? dataVersion = null,Object? source = null,Object? dFormulas = null,Object? chapters = null,Object? raids = null,Object? story = null,Object? legend = null,Object? tutorial = null,Object? infinite = null,Object? recommendedPower = null,}) {
  return _then(_StagesFile(
schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,dataVersion: null == dataVersion ? _self.dataVersion : dataVersion // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,dFormulas: null == dFormulas ? _self.dFormulas : dFormulas // ignore: cast_nullable_to_non_nullable
as DFormulas,chapters: null == chapters ? _self._chapters : chapters // ignore: cast_nullable_to_non_nullable
as List<ChapterDef>,raids: null == raids ? _self._raids : raids // ignore: cast_nullable_to_non_nullable
as List<RaidDef>,story: null == story ? _self.story : story // ignore: cast_nullable_to_non_nullable
as StoryRules,legend: null == legend ? _self.legend : legend // ignore: cast_nullable_to_non_nullable
as LegendRules,tutorial: null == tutorial ? _self.tutorial : tutorial // ignore: cast_nullable_to_non_nullable
as TutorialDef,infinite: null == infinite ? _self.infinite : infinite // ignore: cast_nullable_to_non_nullable
as InfiniteRules,recommendedPower: null == recommendedPower ? _self.recommendedPower : recommendedPower // ignore: cast_nullable_to_non_nullable
as RecommendedPower,
  ));
}

/// Create a copy of StagesFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DFormulasCopyWith<$Res> get dFormulas {
  
  return $DFormulasCopyWith<$Res>(_self.dFormulas, (value) {
    return _then(_self.copyWith(dFormulas: value));
  });
}/// Create a copy of StagesFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StoryRulesCopyWith<$Res> get story {
  
  return $StoryRulesCopyWith<$Res>(_self.story, (value) {
    return _then(_self.copyWith(story: value));
  });
}/// Create a copy of StagesFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LegendRulesCopyWith<$Res> get legend {
  
  return $LegendRulesCopyWith<$Res>(_self.legend, (value) {
    return _then(_self.copyWith(legend: value));
  });
}/// Create a copy of StagesFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TutorialDefCopyWith<$Res> get tutorial {
  
  return $TutorialDefCopyWith<$Res>(_self.tutorial, (value) {
    return _then(_self.copyWith(tutorial: value));
  });
}/// Create a copy of StagesFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InfiniteRulesCopyWith<$Res> get infinite {
  
  return $InfiniteRulesCopyWith<$Res>(_self.infinite, (value) {
    return _then(_self.copyWith(infinite: value));
  });
}/// Create a copy of StagesFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecommendedPowerCopyWith<$Res> get recommendedPower {
  
  return $RecommendedPowerCopyWith<$Res>(_self.recommendedPower, (value) {
    return _then(_self.copyWith(recommendedPower: value));
  });
}
}


/// @nodoc
mixin _$DFormulas {

 StoryD get story; InfiniteD get infinite; LegendD get legend;
/// Create a copy of DFormulas
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DFormulasCopyWith<DFormulas> get copyWith => _$DFormulasCopyWithImpl<DFormulas>(this as DFormulas, _$identity);

  /// Serializes this DFormulas to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DFormulas;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DFormulas&&(identical(other.story, _this.story) || other.story == _this.story)&&(identical(other.infinite, _this.infinite) || other.infinite == _this.infinite)&&(identical(other.legend, _this.legend) || other.legend == _this.legend));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DFormulas;
  return Object.hash(runtimeType,_this.story,_this.infinite,_this.legend);
}

@override
String toString() {
  final _this = this as DFormulas;
  return 'DFormulas(story: ${_this.story}, infinite: ${_this.infinite}, legend: ${_this.legend})';
}


}

/// @nodoc
abstract mixin class $DFormulasCopyWith<$Res>  {
  factory $DFormulasCopyWith(DFormulas value, $Res Function(DFormulas) _then) = _$DFormulasCopyWithImpl;
@useResult
$Res call({
 StoryD story, InfiniteD infinite, LegendD legend
});


$StoryDCopyWith<$Res> get story;$InfiniteDCopyWith<$Res> get infinite;$LegendDCopyWith<$Res> get legend;

}
/// @nodoc
class _$DFormulasCopyWithImpl<$Res>
    implements $DFormulasCopyWith<$Res> {
  _$DFormulasCopyWithImpl(this._self, this._then);

  final DFormulas _self;
  final $Res Function(DFormulas) _then;

/// Create a copy of DFormulas
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? story = null,Object? infinite = null,Object? legend = null,}) {
  return _then(DFormulas(
story: null == story ? _self.story : story // ignore: cast_nullable_to_non_nullable
as StoryD,infinite: null == infinite ? _self.infinite : infinite // ignore: cast_nullable_to_non_nullable
as InfiniteD,legend: null == legend ? _self.legend : legend // ignore: cast_nullable_to_non_nullable
as LegendD,
  ));
}
/// Create a copy of DFormulas
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StoryDCopyWith<$Res> get story {
  
  return $StoryDCopyWith<$Res>(_self.story, (value) {
    return _then(_self.copyWith(story: value));
  });
}/// Create a copy of DFormulas
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InfiniteDCopyWith<$Res> get infinite {
  
  return $InfiniteDCopyWith<$Res>(_self.infinite, (value) {
    return _then(_self.copyWith(infinite: value));
  });
}/// Create a copy of DFormulas
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LegendDCopyWith<$Res> get legend {
  
  return $LegendDCopyWith<$Res>(_self.legend, (value) {
    return _then(_self.copyWith(legend: value));
  });
}
}


/// Adds pattern-matching-related methods to [DFormulas].
extension DFormulasPatterns on DFormulas {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DFormulas value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DFormulas() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DFormulas value)  $default,){
final _that = this;
switch (_that) {
case _DFormulas():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DFormulas value)?  $default,){
final _that = this;
switch (_that) {
case _DFormulas() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StoryD story,  InfiniteD infinite,  LegendD legend)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DFormulas() when $default != null:
return $default(_that.story,_that.infinite,_that.legend);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StoryD story,  InfiniteD infinite,  LegendD legend)  $default,) {final _that = this;
switch (_that) {
case _DFormulas():
return $default(_that.story,_that.infinite,_that.legend);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StoryD story,  InfiniteD infinite,  LegendD legend)?  $default,) {final _that = this;
switch (_that) {
case _DFormulas() when $default != null:
return $default(_that.story,_that.infinite,_that.legend);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DFormulas implements DFormulas {
  const _DFormulas({required this.story, required this.infinite, required this.legend});
  factory _DFormulas.fromJson(Map<String, dynamic> json) => _$DFormulasFromJson(json);

@override final  StoryD story;
@override final  InfiniteD infinite;
@override final  LegendD legend;

/// Create a copy of DFormulas
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DFormulasCopyWith<_DFormulas> get copyWith => __$DFormulasCopyWithImpl<_DFormulas>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DFormulasToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DFormulas&&(identical(other.story, story) || other.story == story)&&(identical(other.infinite, infinite) || other.infinite == infinite)&&(identical(other.legend, legend) || other.legend == legend));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,story,infinite,legend);
}

@override
String toString() {
    return 'DFormulas(story: $story, infinite: $infinite, legend: $legend)';
}


}

/// @nodoc
abstract mixin class _$DFormulasCopyWith<$Res> implements $DFormulasCopyWith<$Res> {
  factory _$DFormulasCopyWith(_DFormulas value, $Res Function(_DFormulas) _then) = __$DFormulasCopyWithImpl;
@override @useResult
$Res call({
 StoryD story, InfiniteD infinite, LegendD legend
});


@override $StoryDCopyWith<$Res> get story;@override $InfiniteDCopyWith<$Res> get infinite;@override $LegendDCopyWith<$Res> get legend;

}
/// @nodoc
class __$DFormulasCopyWithImpl<$Res>
    implements _$DFormulasCopyWith<$Res> {
  __$DFormulasCopyWithImpl(this._self, this._then);

  final _DFormulas _self;
  final $Res Function(_DFormulas) _then;

/// Create a copy of DFormulas
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? story = null,Object? infinite = null,Object? legend = null,}) {
  return _then(_DFormulas(
story: null == story ? _self.story : story // ignore: cast_nullable_to_non_nullable
as StoryD,infinite: null == infinite ? _self.infinite : infinite // ignore: cast_nullable_to_non_nullable
as InfiniteD,legend: null == legend ? _self.legend : legend // ignore: cast_nullable_to_non_nullable
as LegendD,
  ));
}

/// Create a copy of DFormulas
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StoryDCopyWith<$Res> get story {
  
  return $StoryDCopyWith<$Res>(_self.story, (value) {
    return _then(_self.copyWith(story: value));
  });
}/// Create a copy of DFormulas
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InfiniteDCopyWith<$Res> get infinite {
  
  return $InfiniteDCopyWith<$Res>(_self.infinite, (value) {
    return _then(_self.copyWith(infinite: value));
  });
}/// Create a copy of DFormulas
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LegendDCopyWith<$Res> get legend {
  
  return $LegendDCopyWith<$Res>(_self.legend, (value) {
    return _then(_self.copyWith(legend: value));
  });
}
}


/// @nodoc
mixin _$StoryD {

 double get chapter; double get act; double get wave;
/// Create a copy of StoryD
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoryDCopyWith<StoryD> get copyWith => _$StoryDCopyWithImpl<StoryD>(this as StoryD, _$identity);

  /// Serializes this StoryD to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StoryD;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoryD&&(identical(other.chapter, _this.chapter) || other.chapter == _this.chapter)&&(identical(other.act, _this.act) || other.act == _this.act)&&(identical(other.wave, _this.wave) || other.wave == _this.wave));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StoryD;
  return Object.hash(runtimeType,_this.chapter,_this.act,_this.wave);
}

@override
String toString() {
  final _this = this as StoryD;
  return 'StoryD(chapter: ${_this.chapter}, act: ${_this.act}, wave: ${_this.wave})';
}


}

/// @nodoc
abstract mixin class $StoryDCopyWith<$Res>  {
  factory $StoryDCopyWith(StoryD value, $Res Function(StoryD) _then) = _$StoryDCopyWithImpl;
@useResult
$Res call({
 double chapter, double act, double wave
});




}
/// @nodoc
class _$StoryDCopyWithImpl<$Res>
    implements $StoryDCopyWith<$Res> {
  _$StoryDCopyWithImpl(this._self, this._then);

  final StoryD _self;
  final $Res Function(StoryD) _then;

/// Create a copy of StoryD
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chapter = null,Object? act = null,Object? wave = null,}) {
  return _then(StoryD(
chapter: null == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as double,act: null == act ? _self.act : act // ignore: cast_nullable_to_non_nullable
as double,wave: null == wave ? _self.wave : wave // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [StoryD].
extension StoryDPatterns on StoryD {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoryD value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoryD() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoryD value)  $default,){
final _that = this;
switch (_that) {
case _StoryD():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoryD value)?  $default,){
final _that = this;
switch (_that) {
case _StoryD() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double chapter,  double act,  double wave)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoryD() when $default != null:
return $default(_that.chapter,_that.act,_that.wave);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double chapter,  double act,  double wave)  $default,) {final _that = this;
switch (_that) {
case _StoryD():
return $default(_that.chapter,_that.act,_that.wave);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double chapter,  double act,  double wave)?  $default,) {final _that = this;
switch (_that) {
case _StoryD() when $default != null:
return $default(_that.chapter,_that.act,_that.wave);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StoryD implements StoryD {
  const _StoryD({required this.chapter, required this.act, required this.wave});
  factory _StoryD.fromJson(Map<String, dynamic> json) => _$StoryDFromJson(json);

@override final  double chapter;
@override final  double act;
@override final  double wave;

/// Create a copy of StoryD
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoryDCopyWith<_StoryD> get copyWith => __$StoryDCopyWithImpl<_StoryD>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StoryDToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoryD&&(identical(other.chapter, chapter) || other.chapter == chapter)&&(identical(other.act, act) || other.act == act)&&(identical(other.wave, wave) || other.wave == wave));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,chapter,act,wave);
}

@override
String toString() {
    return 'StoryD(chapter: $chapter, act: $act, wave: $wave)';
}


}

/// @nodoc
abstract mixin class _$StoryDCopyWith<$Res> implements $StoryDCopyWith<$Res> {
  factory _$StoryDCopyWith(_StoryD value, $Res Function(_StoryD) _then) = __$StoryDCopyWithImpl;
@override @useResult
$Res call({
 double chapter, double act, double wave
});




}
/// @nodoc
class __$StoryDCopyWithImpl<$Res>
    implements _$StoryDCopyWith<$Res> {
  __$StoryDCopyWithImpl(this._self, this._then);

  final _StoryD _self;
  final $Res Function(_StoryD) _then;

/// Create a copy of StoryD
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chapter = null,Object? act = null,Object? wave = null,}) {
  return _then(_StoryD(
chapter: null == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as double,act: null == act ? _self.act : act // ignore: cast_nullable_to_non_nullable
as double,wave: null == wave ? _self.wave : wave // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$InfiniteD {

 double get chapter; double get wave;
/// Create a copy of InfiniteD
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InfiniteDCopyWith<InfiniteD> get copyWith => _$InfiniteDCopyWithImpl<InfiniteD>(this as InfiniteD, _$identity);

  /// Serializes this InfiniteD to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InfiniteD;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InfiniteD&&(identical(other.chapter, _this.chapter) || other.chapter == _this.chapter)&&(identical(other.wave, _this.wave) || other.wave == _this.wave));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InfiniteD;
  return Object.hash(runtimeType,_this.chapter,_this.wave);
}

@override
String toString() {
  final _this = this as InfiniteD;
  return 'InfiniteD(chapter: ${_this.chapter}, wave: ${_this.wave})';
}


}

/// @nodoc
abstract mixin class $InfiniteDCopyWith<$Res>  {
  factory $InfiniteDCopyWith(InfiniteD value, $Res Function(InfiniteD) _then) = _$InfiniteDCopyWithImpl;
@useResult
$Res call({
 double chapter, double wave
});




}
/// @nodoc
class _$InfiniteDCopyWithImpl<$Res>
    implements $InfiniteDCopyWith<$Res> {
  _$InfiniteDCopyWithImpl(this._self, this._then);

  final InfiniteD _self;
  final $Res Function(InfiniteD) _then;

/// Create a copy of InfiniteD
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chapter = null,Object? wave = null,}) {
  return _then(InfiniteD(
chapter: null == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as double,wave: null == wave ? _self.wave : wave // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [InfiniteD].
extension InfiniteDPatterns on InfiniteD {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InfiniteD value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InfiniteD() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InfiniteD value)  $default,){
final _that = this;
switch (_that) {
case _InfiniteD():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InfiniteD value)?  $default,){
final _that = this;
switch (_that) {
case _InfiniteD() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double chapter,  double wave)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InfiniteD() when $default != null:
return $default(_that.chapter,_that.wave);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double chapter,  double wave)  $default,) {final _that = this;
switch (_that) {
case _InfiniteD():
return $default(_that.chapter,_that.wave);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double chapter,  double wave)?  $default,) {final _that = this;
switch (_that) {
case _InfiniteD() when $default != null:
return $default(_that.chapter,_that.wave);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InfiniteD implements InfiniteD {
  const _InfiniteD({required this.chapter, required this.wave});
  factory _InfiniteD.fromJson(Map<String, dynamic> json) => _$InfiniteDFromJson(json);

@override final  double chapter;
@override final  double wave;

/// Create a copy of InfiniteD
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InfiniteDCopyWith<_InfiniteD> get copyWith => __$InfiniteDCopyWithImpl<_InfiniteD>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InfiniteDToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InfiniteD&&(identical(other.chapter, chapter) || other.chapter == chapter)&&(identical(other.wave, wave) || other.wave == wave));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,chapter,wave);
}

@override
String toString() {
    return 'InfiniteD(chapter: $chapter, wave: $wave)';
}


}

/// @nodoc
abstract mixin class _$InfiniteDCopyWith<$Res> implements $InfiniteDCopyWith<$Res> {
  factory _$InfiniteDCopyWith(_InfiniteD value, $Res Function(_InfiniteD) _then) = __$InfiniteDCopyWithImpl;
@override @useResult
$Res call({
 double chapter, double wave
});




}
/// @nodoc
class __$InfiniteDCopyWithImpl<$Res>
    implements _$InfiniteDCopyWith<$Res> {
  __$InfiniteDCopyWithImpl(this._self, this._then);

  final _InfiniteD _self;
  final $Res Function(_InfiniteD) _then;

/// Create a copy of InfiniteD
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chapter = null,Object? wave = null,}) {
  return _then(_InfiniteD(
chapter: null == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as double,wave: null == wave ? _self.wave : wave // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$LegendD {

 double get chapter; double get offset; double get stage;
/// Create a copy of LegendD
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LegendDCopyWith<LegendD> get copyWith => _$LegendDCopyWithImpl<LegendD>(this as LegendD, _$identity);

  /// Serializes this LegendD to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LegendD;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LegendD&&(identical(other.chapter, _this.chapter) || other.chapter == _this.chapter)&&(identical(other.offset, _this.offset) || other.offset == _this.offset)&&(identical(other.stage, _this.stage) || other.stage == _this.stage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LegendD;
  return Object.hash(runtimeType,_this.chapter,_this.offset,_this.stage);
}

@override
String toString() {
  final _this = this as LegendD;
  return 'LegendD(chapter: ${_this.chapter}, offset: ${_this.offset}, stage: ${_this.stage})';
}


}

/// @nodoc
abstract mixin class $LegendDCopyWith<$Res>  {
  factory $LegendDCopyWith(LegendD value, $Res Function(LegendD) _then) = _$LegendDCopyWithImpl;
@useResult
$Res call({
 double chapter, double offset, double stage
});




}
/// @nodoc
class _$LegendDCopyWithImpl<$Res>
    implements $LegendDCopyWith<$Res> {
  _$LegendDCopyWithImpl(this._self, this._then);

  final LegendD _self;
  final $Res Function(LegendD) _then;

/// Create a copy of LegendD
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chapter = null,Object? offset = null,Object? stage = null,}) {
  return _then(LegendD(
chapter: null == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as double,offset: null == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as double,stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [LegendD].
extension LegendDPatterns on LegendD {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LegendD value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LegendD() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LegendD value)  $default,){
final _that = this;
switch (_that) {
case _LegendD():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LegendD value)?  $default,){
final _that = this;
switch (_that) {
case _LegendD() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double chapter,  double offset,  double stage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LegendD() when $default != null:
return $default(_that.chapter,_that.offset,_that.stage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double chapter,  double offset,  double stage)  $default,) {final _that = this;
switch (_that) {
case _LegendD():
return $default(_that.chapter,_that.offset,_that.stage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double chapter,  double offset,  double stage)?  $default,) {final _that = this;
switch (_that) {
case _LegendD() when $default != null:
return $default(_that.chapter,_that.offset,_that.stage);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LegendD implements LegendD {
  const _LegendD({required this.chapter, required this.offset, required this.stage});
  factory _LegendD.fromJson(Map<String, dynamic> json) => _$LegendDFromJson(json);

@override final  double chapter;
@override final  double offset;
@override final  double stage;

/// Create a copy of LegendD
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LegendDCopyWith<_LegendD> get copyWith => __$LegendDCopyWithImpl<_LegendD>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LegendDToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LegendD&&(identical(other.chapter, chapter) || other.chapter == chapter)&&(identical(other.offset, offset) || other.offset == offset)&&(identical(other.stage, stage) || other.stage == stage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,chapter,offset,stage);
}

@override
String toString() {
    return 'LegendD(chapter: $chapter, offset: $offset, stage: $stage)';
}


}

/// @nodoc
abstract mixin class _$LegendDCopyWith<$Res> implements $LegendDCopyWith<$Res> {
  factory _$LegendDCopyWith(_LegendD value, $Res Function(_LegendD) _then) = __$LegendDCopyWithImpl;
@override @useResult
$Res call({
 double chapter, double offset, double stage
});




}
/// @nodoc
class __$LegendDCopyWithImpl<$Res>
    implements _$LegendDCopyWith<$Res> {
  __$LegendDCopyWithImpl(this._self, this._then);

  final _LegendD _self;
  final $Res Function(_LegendD) _then;

/// Create a copy of LegendD
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chapter = null,Object? offset = null,Object? stage = null,}) {
  return _then(_LegendD(
chapter: null == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as double,offset: null == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as double,stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$ChapterDef {

 int get id; String get nameKey; String get myth; int get part; String get short; List<String> get bg; String get bossBg; String get music; String get act5Boss; String get act10Boss; String? get egg; bool get raidTickets; List<String> get legendLines; List<String> get elementLean;
/// Create a copy of ChapterDef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChapterDefCopyWith<ChapterDef> get copyWith => _$ChapterDefCopyWithImpl<ChapterDef>(this as ChapterDef, _$identity);

  /// Serializes this ChapterDef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChapterDef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChapterDef&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nameKey, _this.nameKey) || other.nameKey == _this.nameKey)&&(identical(other.myth, _this.myth) || other.myth == _this.myth)&&(identical(other.part, _this.part) || other.part == _this.part)&&(identical(other.short, _this.short) || other.short == _this.short)&&const DeepCollectionEquality().equals(other.bg, _this.bg)&&(identical(other.bossBg, _this.bossBg) || other.bossBg == _this.bossBg)&&(identical(other.music, _this.music) || other.music == _this.music)&&(identical(other.act5Boss, _this.act5Boss) || other.act5Boss == _this.act5Boss)&&(identical(other.act10Boss, _this.act10Boss) || other.act10Boss == _this.act10Boss)&&(identical(other.egg, _this.egg) || other.egg == _this.egg)&&(identical(other.raidTickets, _this.raidTickets) || other.raidTickets == _this.raidTickets)&&const DeepCollectionEquality().equals(other.legendLines, _this.legendLines)&&const DeepCollectionEquality().equals(other.elementLean, _this.elementLean));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChapterDef;
  return Object.hash(runtimeType,_this.id,_this.nameKey,_this.myth,_this.part,_this.short,const DeepCollectionEquality().hash(_this.bg),_this.bossBg,_this.music,_this.act5Boss,_this.act10Boss,_this.egg,_this.raidTickets,const DeepCollectionEquality().hash(_this.legendLines),const DeepCollectionEquality().hash(_this.elementLean));
}

@override
String toString() {
  final _this = this as ChapterDef;
  return 'ChapterDef(id: ${_this.id}, nameKey: ${_this.nameKey}, myth: ${_this.myth}, part: ${_this.part}, short: ${_this.short}, bg: ${_this.bg}, bossBg: ${_this.bossBg}, music: ${_this.music}, act5Boss: ${_this.act5Boss}, act10Boss: ${_this.act10Boss}, egg: ${_this.egg}, raidTickets: ${_this.raidTickets}, legendLines: ${_this.legendLines}, elementLean: ${_this.elementLean})';
}


}

/// @nodoc
abstract mixin class $ChapterDefCopyWith<$Res>  {
  factory $ChapterDefCopyWith(ChapterDef value, $Res Function(ChapterDef) _then) = _$ChapterDefCopyWithImpl;
@useResult
$Res call({
 int id, String nameKey, String myth, int part, String short, List<String> bg, String bossBg, String music, String act5Boss, String act10Boss, String? egg, bool raidTickets, List<String> legendLines, List<String> elementLean
});




}
/// @nodoc
class _$ChapterDefCopyWithImpl<$Res>
    implements $ChapterDefCopyWith<$Res> {
  _$ChapterDefCopyWithImpl(this._self, this._then);

  final ChapterDef _self;
  final $Res Function(ChapterDef) _then;

/// Create a copy of ChapterDef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nameKey = null,Object? myth = null,Object? part = null,Object? short = null,Object? bg = null,Object? bossBg = null,Object? music = null,Object? act5Boss = null,Object? act10Boss = null,Object? egg = freezed,Object? raidTickets = null,Object? legendLines = null,Object? elementLean = null,}) {
  return _then(ChapterDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nameKey: null == nameKey ? _self.nameKey : nameKey // ignore: cast_nullable_to_non_nullable
as String,myth: null == myth ? _self.myth : myth // ignore: cast_nullable_to_non_nullable
as String,part: null == part ? _self.part : part // ignore: cast_nullable_to_non_nullable
as int,short: null == short ? _self.short : short // ignore: cast_nullable_to_non_nullable
as String,bg: null == bg ? _self.bg : bg // ignore: cast_nullable_to_non_nullable
as List<String>,bossBg: null == bossBg ? _self.bossBg : bossBg // ignore: cast_nullable_to_non_nullable
as String,music: null == music ? _self.music : music // ignore: cast_nullable_to_non_nullable
as String,act5Boss: null == act5Boss ? _self.act5Boss : act5Boss // ignore: cast_nullable_to_non_nullable
as String,act10Boss: null == act10Boss ? _self.act10Boss : act10Boss // ignore: cast_nullable_to_non_nullable
as String,egg: freezed == egg ? _self.egg : egg // ignore: cast_nullable_to_non_nullable
as String?,raidTickets: null == raidTickets ? _self.raidTickets : raidTickets // ignore: cast_nullable_to_non_nullable
as bool,legendLines: null == legendLines ? _self.legendLines : legendLines // ignore: cast_nullable_to_non_nullable
as List<String>,elementLean: null == elementLean ? _self.elementLean : elementLean // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [ChapterDef].
extension ChapterDefPatterns on ChapterDef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChapterDef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChapterDef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChapterDef value)  $default,){
final _that = this;
switch (_that) {
case _ChapterDef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChapterDef value)?  $default,){
final _that = this;
switch (_that) {
case _ChapterDef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String nameKey,  String myth,  int part,  String short,  List<String> bg,  String bossBg,  String music,  String act5Boss,  String act10Boss,  String? egg,  bool raidTickets,  List<String> legendLines,  List<String> elementLean)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChapterDef() when $default != null:
return $default(_that.id,_that.nameKey,_that.myth,_that.part,_that.short,_that.bg,_that.bossBg,_that.music,_that.act5Boss,_that.act10Boss,_that.egg,_that.raidTickets,_that.legendLines,_that.elementLean);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String nameKey,  String myth,  int part,  String short,  List<String> bg,  String bossBg,  String music,  String act5Boss,  String act10Boss,  String? egg,  bool raidTickets,  List<String> legendLines,  List<String> elementLean)  $default,) {final _that = this;
switch (_that) {
case _ChapterDef():
return $default(_that.id,_that.nameKey,_that.myth,_that.part,_that.short,_that.bg,_that.bossBg,_that.music,_that.act5Boss,_that.act10Boss,_that.egg,_that.raidTickets,_that.legendLines,_that.elementLean);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String nameKey,  String myth,  int part,  String short,  List<String> bg,  String bossBg,  String music,  String act5Boss,  String act10Boss,  String? egg,  bool raidTickets,  List<String> legendLines,  List<String> elementLean)?  $default,) {final _that = this;
switch (_that) {
case _ChapterDef() when $default != null:
return $default(_that.id,_that.nameKey,_that.myth,_that.part,_that.short,_that.bg,_that.bossBg,_that.music,_that.act5Boss,_that.act10Boss,_that.egg,_that.raidTickets,_that.legendLines,_that.elementLean);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChapterDef implements ChapterDef {
  const _ChapterDef({required this.id, required this.nameKey, required this.myth, required this.part, required this.short, required  List<String> bg, required this.bossBg, required this.music, required this.act5Boss, required this.act10Boss, this.egg, required this.raidTickets, required  List<String> legendLines, required  List<String> elementLean}): _bg = bg,_legendLines = legendLines,_elementLean = elementLean;
  factory _ChapterDef.fromJson(Map<String, dynamic> json) => _$ChapterDefFromJson(json);

@override final  int id;
@override final  String nameKey;
@override final  String myth;
@override final  int part;
@override final  String short;
 final  List<String> _bg;
@override List<String> get bg {
  if (_bg is EqualUnmodifiableListView) return _bg;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bg);
}

@override final  String bossBg;
@override final  String music;
@override final  String act5Boss;
@override final  String act10Boss;
@override final  String? egg;
@override final  bool raidTickets;
 final  List<String> _legendLines;
@override List<String> get legendLines {
  if (_legendLines is EqualUnmodifiableListView) return _legendLines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_legendLines);
}

 final  List<String> _elementLean;
@override List<String> get elementLean {
  if (_elementLean is EqualUnmodifiableListView) return _elementLean;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_elementLean);
}


/// Create a copy of ChapterDef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChapterDefCopyWith<_ChapterDef> get copyWith => __$ChapterDefCopyWithImpl<_ChapterDef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChapterDefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChapterDef&&(identical(other.id, id) || other.id == id)&&(identical(other.nameKey, nameKey) || other.nameKey == nameKey)&&(identical(other.myth, myth) || other.myth == myth)&&(identical(other.part, part) || other.part == part)&&(identical(other.short, short) || other.short == short)&&const DeepCollectionEquality().equals(other.bg, _bg)&&(identical(other.bossBg, bossBg) || other.bossBg == bossBg)&&(identical(other.music, music) || other.music == music)&&(identical(other.act5Boss, act5Boss) || other.act5Boss == act5Boss)&&(identical(other.act10Boss, act10Boss) || other.act10Boss == act10Boss)&&(identical(other.egg, egg) || other.egg == egg)&&(identical(other.raidTickets, raidTickets) || other.raidTickets == raidTickets)&&const DeepCollectionEquality().equals(other.legendLines, _legendLines)&&const DeepCollectionEquality().equals(other.elementLean, _elementLean));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,nameKey,myth,part,short,const DeepCollectionEquality().hash(_bg),bossBg,music,act5Boss,act10Boss,egg,raidTickets,const DeepCollectionEquality().hash(_legendLines),const DeepCollectionEquality().hash(_elementLean));
}

@override
String toString() {
    return 'ChapterDef(id: $id, nameKey: $nameKey, myth: $myth, part: $part, short: $short, bg: $bg, bossBg: $bossBg, music: $music, act5Boss: $act5Boss, act10Boss: $act10Boss, egg: $egg, raidTickets: $raidTickets, legendLines: $legendLines, elementLean: $elementLean)';
}


}

/// @nodoc
abstract mixin class _$ChapterDefCopyWith<$Res> implements $ChapterDefCopyWith<$Res> {
  factory _$ChapterDefCopyWith(_ChapterDef value, $Res Function(_ChapterDef) _then) = __$ChapterDefCopyWithImpl;
@override @useResult
$Res call({
 int id, String nameKey, String myth, int part, String short, List<String> bg, String bossBg, String music, String act5Boss, String act10Boss, String? egg, bool raidTickets, List<String> legendLines, List<String> elementLean
});




}
/// @nodoc
class __$ChapterDefCopyWithImpl<$Res>
    implements _$ChapterDefCopyWith<$Res> {
  __$ChapterDefCopyWithImpl(this._self, this._then);

  final _ChapterDef _self;
  final $Res Function(_ChapterDef) _then;

/// Create a copy of ChapterDef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nameKey = null,Object? myth = null,Object? part = null,Object? short = null,Object? bg = null,Object? bossBg = null,Object? music = null,Object? act5Boss = null,Object? act10Boss = null,Object? egg = freezed,Object? raidTickets = null,Object? legendLines = null,Object? elementLean = null,}) {
  return _then(_ChapterDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nameKey: null == nameKey ? _self.nameKey : nameKey // ignore: cast_nullable_to_non_nullable
as String,myth: null == myth ? _self.myth : myth // ignore: cast_nullable_to_non_nullable
as String,part: null == part ? _self.part : part // ignore: cast_nullable_to_non_nullable
as int,short: null == short ? _self.short : short // ignore: cast_nullable_to_non_nullable
as String,bg: null == bg ? _self._bg : bg // ignore: cast_nullable_to_non_nullable
as List<String>,bossBg: null == bossBg ? _self.bossBg : bossBg // ignore: cast_nullable_to_non_nullable
as String,music: null == music ? _self.music : music // ignore: cast_nullable_to_non_nullable
as String,act5Boss: null == act5Boss ? _self.act5Boss : act5Boss // ignore: cast_nullable_to_non_nullable
as String,act10Boss: null == act10Boss ? _self.act10Boss : act10Boss // ignore: cast_nullable_to_non_nullable
as String,egg: freezed == egg ? _self.egg : egg // ignore: cast_nullable_to_non_nullable
as String?,raidTickets: null == raidTickets ? _self.raidTickets : raidTickets // ignore: cast_nullable_to_non_nullable
as bool,legendLines: null == legendLines ? _self._legendLines : legendLines // ignore: cast_nullable_to_non_nullable
as List<String>,elementLean: null == elementLean ? _self._elementLean : elementLean // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$RaidDef {

 String get id; String get nameKey; String get boss; UnlockRule get unlock; String get bg; String get set; List<String> get relicMyths; num get durationS; Map<String, RaidTier> get tiers;
/// Create a copy of RaidDef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RaidDefCopyWith<RaidDef> get copyWith => _$RaidDefCopyWithImpl<RaidDef>(this as RaidDef, _$identity);

  /// Serializes this RaidDef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RaidDef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RaidDef&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nameKey, _this.nameKey) || other.nameKey == _this.nameKey)&&(identical(other.boss, _this.boss) || other.boss == _this.boss)&&(identical(other.unlock, _this.unlock) || other.unlock == _this.unlock)&&(identical(other.bg, _this.bg) || other.bg == _this.bg)&&(identical(other.set, _this.set) || other.set == _this.set)&&const DeepCollectionEquality().equals(other.relicMyths, _this.relicMyths)&&(identical(other.durationS, _this.durationS) || other.durationS == _this.durationS)&&const DeepCollectionEquality().equals(other.tiers, _this.tiers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RaidDef;
  return Object.hash(runtimeType,_this.id,_this.nameKey,_this.boss,_this.unlock,_this.bg,_this.set,const DeepCollectionEquality().hash(_this.relicMyths),_this.durationS,const DeepCollectionEquality().hash(_this.tiers));
}

@override
String toString() {
  final _this = this as RaidDef;
  return 'RaidDef(id: ${_this.id}, nameKey: ${_this.nameKey}, boss: ${_this.boss}, unlock: ${_this.unlock}, bg: ${_this.bg}, set: ${_this.set}, relicMyths: ${_this.relicMyths}, durationS: ${_this.durationS}, tiers: ${_this.tiers})';
}


}

/// @nodoc
abstract mixin class $RaidDefCopyWith<$Res>  {
  factory $RaidDefCopyWith(RaidDef value, $Res Function(RaidDef) _then) = _$RaidDefCopyWithImpl;
@useResult
$Res call({
 String id, String nameKey, String boss, UnlockRule unlock, String bg, String set, List<String> relicMyths, num durationS, Map<String, RaidTier> tiers
});




}
/// @nodoc
class _$RaidDefCopyWithImpl<$Res>
    implements $RaidDefCopyWith<$Res> {
  _$RaidDefCopyWithImpl(this._self, this._then);

  final RaidDef _self;
  final $Res Function(RaidDef) _then;

/// Create a copy of RaidDef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nameKey = null,Object? boss = null,Object? unlock = null,Object? bg = null,Object? set = null,Object? relicMyths = null,Object? durationS = null,Object? tiers = null,}) {
  return _then(RaidDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameKey: null == nameKey ? _self.nameKey : nameKey // ignore: cast_nullable_to_non_nullable
as String,boss: null == boss ? _self.boss : boss // ignore: cast_nullable_to_non_nullable
as String,unlock: null == unlock ? _self.unlock : unlock // ignore: cast_nullable_to_non_nullable
as UnlockRule,bg: null == bg ? _self.bg : bg // ignore: cast_nullable_to_non_nullable
as String,set: null == set ? _self.set : set // ignore: cast_nullable_to_non_nullable
as String,relicMyths: null == relicMyths ? _self.relicMyths : relicMyths // ignore: cast_nullable_to_non_nullable
as List<String>,durationS: null == durationS ? _self.durationS : durationS // ignore: cast_nullable_to_non_nullable
as num,tiers: null == tiers ? _self.tiers : tiers // ignore: cast_nullable_to_non_nullable
as Map<String, RaidTier>,
  ));
}

}


/// Adds pattern-matching-related methods to [RaidDef].
extension RaidDefPatterns on RaidDef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RaidDef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RaidDef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RaidDef value)  $default,){
final _that = this;
switch (_that) {
case _RaidDef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RaidDef value)?  $default,){
final _that = this;
switch (_that) {
case _RaidDef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String nameKey,  String boss,  UnlockRule unlock,  String bg,  String set,  List<String> relicMyths,  num durationS,  Map<String, RaidTier> tiers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RaidDef() when $default != null:
return $default(_that.id,_that.nameKey,_that.boss,_that.unlock,_that.bg,_that.set,_that.relicMyths,_that.durationS,_that.tiers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String nameKey,  String boss,  UnlockRule unlock,  String bg,  String set,  List<String> relicMyths,  num durationS,  Map<String, RaidTier> tiers)  $default,) {final _that = this;
switch (_that) {
case _RaidDef():
return $default(_that.id,_that.nameKey,_that.boss,_that.unlock,_that.bg,_that.set,_that.relicMyths,_that.durationS,_that.tiers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String nameKey,  String boss,  UnlockRule unlock,  String bg,  String set,  List<String> relicMyths,  num durationS,  Map<String, RaidTier> tiers)?  $default,) {final _that = this;
switch (_that) {
case _RaidDef() when $default != null:
return $default(_that.id,_that.nameKey,_that.boss,_that.unlock,_that.bg,_that.set,_that.relicMyths,_that.durationS,_that.tiers);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RaidDef implements RaidDef {
  const _RaidDef({required this.id, required this.nameKey, required this.boss, required this.unlock, required this.bg, required this.set, required  List<String> relicMyths, required this.durationS, required  Map<String, RaidTier> tiers}): _relicMyths = relicMyths,_tiers = tiers;
  factory _RaidDef.fromJson(Map<String, dynamic> json) => _$RaidDefFromJson(json);

@override final  String id;
@override final  String nameKey;
@override final  String boss;
@override final  UnlockRule unlock;
@override final  String bg;
@override final  String set;
 final  List<String> _relicMyths;
@override List<String> get relicMyths {
  if (_relicMyths is EqualUnmodifiableListView) return _relicMyths;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_relicMyths);
}

@override final  num durationS;
 final  Map<String, RaidTier> _tiers;
@override Map<String, RaidTier> get tiers {
  if (_tiers is EqualUnmodifiableMapView) return _tiers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_tiers);
}


/// Create a copy of RaidDef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RaidDefCopyWith<_RaidDef> get copyWith => __$RaidDefCopyWithImpl<_RaidDef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RaidDefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RaidDef&&(identical(other.id, id) || other.id == id)&&(identical(other.nameKey, nameKey) || other.nameKey == nameKey)&&(identical(other.boss, boss) || other.boss == boss)&&(identical(other.unlock, unlock) || other.unlock == unlock)&&(identical(other.bg, bg) || other.bg == bg)&&(identical(other.set, set) || other.set == set)&&const DeepCollectionEquality().equals(other.relicMyths, _relicMyths)&&(identical(other.durationS, durationS) || other.durationS == durationS)&&const DeepCollectionEquality().equals(other.tiers, _tiers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,nameKey,boss,unlock,bg,set,const DeepCollectionEquality().hash(_relicMyths),durationS,const DeepCollectionEquality().hash(_tiers));
}

@override
String toString() {
    return 'RaidDef(id: $id, nameKey: $nameKey, boss: $boss, unlock: $unlock, bg: $bg, set: $set, relicMyths: $relicMyths, durationS: $durationS, tiers: $tiers)';
}


}

/// @nodoc
abstract mixin class _$RaidDefCopyWith<$Res> implements $RaidDefCopyWith<$Res> {
  factory _$RaidDefCopyWith(_RaidDef value, $Res Function(_RaidDef) _then) = __$RaidDefCopyWithImpl;
@override @useResult
$Res call({
 String id, String nameKey, String boss, UnlockRule unlock, String bg, String set, List<String> relicMyths, num durationS, Map<String, RaidTier> tiers
});




}
/// @nodoc
class __$RaidDefCopyWithImpl<$Res>
    implements _$RaidDefCopyWith<$Res> {
  __$RaidDefCopyWithImpl(this._self, this._then);

  final _RaidDef _self;
  final $Res Function(_RaidDef) _then;

/// Create a copy of RaidDef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nameKey = null,Object? boss = null,Object? unlock = null,Object? bg = null,Object? set = null,Object? relicMyths = null,Object? durationS = null,Object? tiers = null,}) {
  return _then(_RaidDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameKey: null == nameKey ? _self.nameKey : nameKey // ignore: cast_nullable_to_non_nullable
as String,boss: null == boss ? _self.boss : boss // ignore: cast_nullable_to_non_nullable
as String,unlock: null == unlock ? _self.unlock : unlock // ignore: cast_nullable_to_non_nullable
as UnlockRule,bg: null == bg ? _self.bg : bg // ignore: cast_nullable_to_non_nullable
as String,set: null == set ? _self.set : set // ignore: cast_nullable_to_non_nullable
as String,relicMyths: null == relicMyths ? _self._relicMyths : relicMyths // ignore: cast_nullable_to_non_nullable
as List<String>,durationS: null == durationS ? _self.durationS : durationS // ignore: cast_nullable_to_non_nullable
as num,tiers: null == tiers ? _self._tiers : tiers // ignore: cast_nullable_to_non_nullable
as Map<String, RaidTier>,
  ));
}


}


/// @nodoc
mixin _$RaidTier {

 num get d; String get gear;
/// Create a copy of RaidTier
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RaidTierCopyWith<RaidTier> get copyWith => _$RaidTierCopyWithImpl<RaidTier>(this as RaidTier, _$identity);

  /// Serializes this RaidTier to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RaidTier;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RaidTier&&(identical(other.d, _this.d) || other.d == _this.d)&&(identical(other.gear, _this.gear) || other.gear == _this.gear));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RaidTier;
  return Object.hash(runtimeType,_this.d,_this.gear);
}

@override
String toString() {
  final _this = this as RaidTier;
  return 'RaidTier(d: ${_this.d}, gear: ${_this.gear})';
}


}

/// @nodoc
abstract mixin class $RaidTierCopyWith<$Res>  {
  factory $RaidTierCopyWith(RaidTier value, $Res Function(RaidTier) _then) = _$RaidTierCopyWithImpl;
@useResult
$Res call({
 num d, String gear
});




}
/// @nodoc
class _$RaidTierCopyWithImpl<$Res>
    implements $RaidTierCopyWith<$Res> {
  _$RaidTierCopyWithImpl(this._self, this._then);

  final RaidTier _self;
  final $Res Function(RaidTier) _then;

/// Create a copy of RaidTier
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? d = null,Object? gear = null,}) {
  return _then(RaidTier(
d: null == d ? _self.d : d // ignore: cast_nullable_to_non_nullable
as num,gear: null == gear ? _self.gear : gear // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RaidTier].
extension RaidTierPatterns on RaidTier {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RaidTier value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RaidTier() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RaidTier value)  $default,){
final _that = this;
switch (_that) {
case _RaidTier():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RaidTier value)?  $default,){
final _that = this;
switch (_that) {
case _RaidTier() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( num d,  String gear)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RaidTier() when $default != null:
return $default(_that.d,_that.gear);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( num d,  String gear)  $default,) {final _that = this;
switch (_that) {
case _RaidTier():
return $default(_that.d,_that.gear);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( num d,  String gear)?  $default,) {final _that = this;
switch (_that) {
case _RaidTier() when $default != null:
return $default(_that.d,_that.gear);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RaidTier implements RaidTier {
  const _RaidTier({required this.d, required this.gear});
  factory _RaidTier.fromJson(Map<String, dynamic> json) => _$RaidTierFromJson(json);

@override final  num d;
@override final  String gear;

/// Create a copy of RaidTier
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RaidTierCopyWith<_RaidTier> get copyWith => __$RaidTierCopyWithImpl<_RaidTier>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RaidTierToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RaidTier&&(identical(other.d, d) || other.d == d)&&(identical(other.gear, gear) || other.gear == gear));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,d,gear);
}

@override
String toString() {
    return 'RaidTier(d: $d, gear: $gear)';
}


}

/// @nodoc
abstract mixin class _$RaidTierCopyWith<$Res> implements $RaidTierCopyWith<$Res> {
  factory _$RaidTierCopyWith(_RaidTier value, $Res Function(_RaidTier) _then) = __$RaidTierCopyWithImpl;
@override @useResult
$Res call({
 num d, String gear
});




}
/// @nodoc
class __$RaidTierCopyWithImpl<$Res>
    implements _$RaidTierCopyWith<$Res> {
  __$RaidTierCopyWithImpl(this._self, this._then);

  final _RaidTier _self;
  final $Res Function(_RaidTier) _then;

/// Create a copy of RaidTier
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? d = null,Object? gear = null,}) {
  return _then(_RaidTier(
d: null == d ? _self.d : d // ignore: cast_nullable_to_non_nullable
as num,gear: null == gear ? _self.gear : gear // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$StoryRules {

 int get actsPerChapter; int get wavesPerAct; int get revivesPerAct; List<int> get bossActs;
/// Create a copy of StoryRules
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoryRulesCopyWith<StoryRules> get copyWith => _$StoryRulesCopyWithImpl<StoryRules>(this as StoryRules, _$identity);

  /// Serializes this StoryRules to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StoryRules;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoryRules&&(identical(other.actsPerChapter, _this.actsPerChapter) || other.actsPerChapter == _this.actsPerChapter)&&(identical(other.wavesPerAct, _this.wavesPerAct) || other.wavesPerAct == _this.wavesPerAct)&&(identical(other.revivesPerAct, _this.revivesPerAct) || other.revivesPerAct == _this.revivesPerAct)&&const DeepCollectionEquality().equals(other.bossActs, _this.bossActs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StoryRules;
  return Object.hash(runtimeType,_this.actsPerChapter,_this.wavesPerAct,_this.revivesPerAct,const DeepCollectionEquality().hash(_this.bossActs));
}

@override
String toString() {
  final _this = this as StoryRules;
  return 'StoryRules(actsPerChapter: ${_this.actsPerChapter}, wavesPerAct: ${_this.wavesPerAct}, revivesPerAct: ${_this.revivesPerAct}, bossActs: ${_this.bossActs})';
}


}

/// @nodoc
abstract mixin class $StoryRulesCopyWith<$Res>  {
  factory $StoryRulesCopyWith(StoryRules value, $Res Function(StoryRules) _then) = _$StoryRulesCopyWithImpl;
@useResult
$Res call({
 int actsPerChapter, int wavesPerAct, int revivesPerAct, List<int> bossActs
});




}
/// @nodoc
class _$StoryRulesCopyWithImpl<$Res>
    implements $StoryRulesCopyWith<$Res> {
  _$StoryRulesCopyWithImpl(this._self, this._then);

  final StoryRules _self;
  final $Res Function(StoryRules) _then;

/// Create a copy of StoryRules
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? actsPerChapter = null,Object? wavesPerAct = null,Object? revivesPerAct = null,Object? bossActs = null,}) {
  return _then(StoryRules(
actsPerChapter: null == actsPerChapter ? _self.actsPerChapter : actsPerChapter // ignore: cast_nullable_to_non_nullable
as int,wavesPerAct: null == wavesPerAct ? _self.wavesPerAct : wavesPerAct // ignore: cast_nullable_to_non_nullable
as int,revivesPerAct: null == revivesPerAct ? _self.revivesPerAct : revivesPerAct // ignore: cast_nullable_to_non_nullable
as int,bossActs: null == bossActs ? _self.bossActs : bossActs // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [StoryRules].
extension StoryRulesPatterns on StoryRules {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoryRules value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoryRules() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoryRules value)  $default,){
final _that = this;
switch (_that) {
case _StoryRules():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoryRules value)?  $default,){
final _that = this;
switch (_that) {
case _StoryRules() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int actsPerChapter,  int wavesPerAct,  int revivesPerAct,  List<int> bossActs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoryRules() when $default != null:
return $default(_that.actsPerChapter,_that.wavesPerAct,_that.revivesPerAct,_that.bossActs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int actsPerChapter,  int wavesPerAct,  int revivesPerAct,  List<int> bossActs)  $default,) {final _that = this;
switch (_that) {
case _StoryRules():
return $default(_that.actsPerChapter,_that.wavesPerAct,_that.revivesPerAct,_that.bossActs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int actsPerChapter,  int wavesPerAct,  int revivesPerAct,  List<int> bossActs)?  $default,) {final _that = this;
switch (_that) {
case _StoryRules() when $default != null:
return $default(_that.actsPerChapter,_that.wavesPerAct,_that.revivesPerAct,_that.bossActs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StoryRules implements StoryRules {
  const _StoryRules({required this.actsPerChapter, required this.wavesPerAct, required this.revivesPerAct, required  List<int> bossActs}): _bossActs = bossActs;
  factory _StoryRules.fromJson(Map<String, dynamic> json) => _$StoryRulesFromJson(json);

@override final  int actsPerChapter;
@override final  int wavesPerAct;
@override final  int revivesPerAct;
 final  List<int> _bossActs;
@override List<int> get bossActs {
  if (_bossActs is EqualUnmodifiableListView) return _bossActs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bossActs);
}


/// Create a copy of StoryRules
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoryRulesCopyWith<_StoryRules> get copyWith => __$StoryRulesCopyWithImpl<_StoryRules>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StoryRulesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoryRules&&(identical(other.actsPerChapter, actsPerChapter) || other.actsPerChapter == actsPerChapter)&&(identical(other.wavesPerAct, wavesPerAct) || other.wavesPerAct == wavesPerAct)&&(identical(other.revivesPerAct, revivesPerAct) || other.revivesPerAct == revivesPerAct)&&const DeepCollectionEquality().equals(other.bossActs, _bossActs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,actsPerChapter,wavesPerAct,revivesPerAct,const DeepCollectionEquality().hash(_bossActs));
}

@override
String toString() {
    return 'StoryRules(actsPerChapter: $actsPerChapter, wavesPerAct: $wavesPerAct, revivesPerAct: $revivesPerAct, bossActs: $bossActs)';
}


}

/// @nodoc
abstract mixin class _$StoryRulesCopyWith<$Res> implements $StoryRulesCopyWith<$Res> {
  factory _$StoryRulesCopyWith(_StoryRules value, $Res Function(_StoryRules) _then) = __$StoryRulesCopyWithImpl;
@override @useResult
$Res call({
 int actsPerChapter, int wavesPerAct, int revivesPerAct, List<int> bossActs
});




}
/// @nodoc
class __$StoryRulesCopyWithImpl<$Res>
    implements _$StoryRulesCopyWith<$Res> {
  __$StoryRulesCopyWithImpl(this._self, this._then);

  final _StoryRules _self;
  final $Res Function(_StoryRules) _then;

/// Create a copy of StoryRules
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? actsPerChapter = null,Object? wavesPerAct = null,Object? revivesPerAct = null,Object? bossActs = null,}) {
  return _then(_StoryRules(
actsPerChapter: null == actsPerChapter ? _self.actsPerChapter : actsPerChapter // ignore: cast_nullable_to_non_nullable
as int,wavesPerAct: null == wavesPerAct ? _self.wavesPerAct : wavesPerAct // ignore: cast_nullable_to_non_nullable
as int,revivesPerAct: null == revivesPerAct ? _self.revivesPerAct : revivesPerAct // ignore: cast_nullable_to_non_nullable
as int,bossActs: null == bossActs ? _self._bossActs : bossActs // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}


/// @nodoc
mixin _$LegendRules {

 int get attemptsPerDay; int get adAttempts; List<LegendTrial> get trials; List<LegendStage> get stages;
/// Create a copy of LegendRules
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LegendRulesCopyWith<LegendRules> get copyWith => _$LegendRulesCopyWithImpl<LegendRules>(this as LegendRules, _$identity);

  /// Serializes this LegendRules to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LegendRules;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LegendRules&&(identical(other.attemptsPerDay, _this.attemptsPerDay) || other.attemptsPerDay == _this.attemptsPerDay)&&(identical(other.adAttempts, _this.adAttempts) || other.adAttempts == _this.adAttempts)&&const DeepCollectionEquality().equals(other.trials, _this.trials)&&const DeepCollectionEquality().equals(other.stages, _this.stages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LegendRules;
  return Object.hash(runtimeType,_this.attemptsPerDay,_this.adAttempts,const DeepCollectionEquality().hash(_this.trials),const DeepCollectionEquality().hash(_this.stages));
}

@override
String toString() {
  final _this = this as LegendRules;
  return 'LegendRules(attemptsPerDay: ${_this.attemptsPerDay}, adAttempts: ${_this.adAttempts}, trials: ${_this.trials}, stages: ${_this.stages})';
}


}

/// @nodoc
abstract mixin class $LegendRulesCopyWith<$Res>  {
  factory $LegendRulesCopyWith(LegendRules value, $Res Function(LegendRules) _then) = _$LegendRulesCopyWithImpl;
@useResult
$Res call({
 int attemptsPerDay, int adAttempts, List<LegendTrial> trials, List<LegendStage> stages
});




}
/// @nodoc
class _$LegendRulesCopyWithImpl<$Res>
    implements $LegendRulesCopyWith<$Res> {
  _$LegendRulesCopyWithImpl(this._self, this._then);

  final LegendRules _self;
  final $Res Function(LegendRules) _then;

/// Create a copy of LegendRules
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? attemptsPerDay = null,Object? adAttempts = null,Object? trials = null,Object? stages = null,}) {
  return _then(LegendRules(
attemptsPerDay: null == attemptsPerDay ? _self.attemptsPerDay : attemptsPerDay // ignore: cast_nullable_to_non_nullable
as int,adAttempts: null == adAttempts ? _self.adAttempts : adAttempts // ignore: cast_nullable_to_non_nullable
as int,trials: null == trials ? _self.trials : trials // ignore: cast_nullable_to_non_nullable
as List<LegendTrial>,stages: null == stages ? _self.stages : stages // ignore: cast_nullable_to_non_nullable
as List<LegendStage>,
  ));
}

}


/// Adds pattern-matching-related methods to [LegendRules].
extension LegendRulesPatterns on LegendRules {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LegendRules value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LegendRules() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LegendRules value)  $default,){
final _that = this;
switch (_that) {
case _LegendRules():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LegendRules value)?  $default,){
final _that = this;
switch (_that) {
case _LegendRules() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int attemptsPerDay,  int adAttempts,  List<LegendTrial> trials,  List<LegendStage> stages)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LegendRules() when $default != null:
return $default(_that.attemptsPerDay,_that.adAttempts,_that.trials,_that.stages);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int attemptsPerDay,  int adAttempts,  List<LegendTrial> trials,  List<LegendStage> stages)  $default,) {final _that = this;
switch (_that) {
case _LegendRules():
return $default(_that.attemptsPerDay,_that.adAttempts,_that.trials,_that.stages);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int attemptsPerDay,  int adAttempts,  List<LegendTrial> trials,  List<LegendStage> stages)?  $default,) {final _that = this;
switch (_that) {
case _LegendRules() when $default != null:
return $default(_that.attemptsPerDay,_that.adAttempts,_that.trials,_that.stages);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LegendRules implements LegendRules {
  const _LegendRules({required this.attemptsPerDay, required this.adAttempts, required  List<LegendTrial> trials, required  List<LegendStage> stages}): _trials = trials,_stages = stages;
  factory _LegendRules.fromJson(Map<String, dynamic> json) => _$LegendRulesFromJson(json);

@override final  int attemptsPerDay;
@override final  int adAttempts;
 final  List<LegendTrial> _trials;
@override List<LegendTrial> get trials {
  if (_trials is EqualUnmodifiableListView) return _trials;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_trials);
}

 final  List<LegendStage> _stages;
@override List<LegendStage> get stages {
  if (_stages is EqualUnmodifiableListView) return _stages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stages);
}


/// Create a copy of LegendRules
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LegendRulesCopyWith<_LegendRules> get copyWith => __$LegendRulesCopyWithImpl<_LegendRules>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LegendRulesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LegendRules&&(identical(other.attemptsPerDay, attemptsPerDay) || other.attemptsPerDay == attemptsPerDay)&&(identical(other.adAttempts, adAttempts) || other.adAttempts == adAttempts)&&const DeepCollectionEquality().equals(other.trials, _trials)&&const DeepCollectionEquality().equals(other.stages, _stages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,attemptsPerDay,adAttempts,const DeepCollectionEquality().hash(_trials),const DeepCollectionEquality().hash(_stages));
}

@override
String toString() {
    return 'LegendRules(attemptsPerDay: $attemptsPerDay, adAttempts: $adAttempts, trials: $trials, stages: $stages)';
}


}

/// @nodoc
abstract mixin class _$LegendRulesCopyWith<$Res> implements $LegendRulesCopyWith<$Res> {
  factory _$LegendRulesCopyWith(_LegendRules value, $Res Function(_LegendRules) _then) = __$LegendRulesCopyWithImpl;
@override @useResult
$Res call({
 int attemptsPerDay, int adAttempts, List<LegendTrial> trials, List<LegendStage> stages
});




}
/// @nodoc
class __$LegendRulesCopyWithImpl<$Res>
    implements _$LegendRulesCopyWith<$Res> {
  __$LegendRulesCopyWithImpl(this._self, this._then);

  final _LegendRules _self;
  final $Res Function(_LegendRules) _then;

/// Create a copy of LegendRules
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? attemptsPerDay = null,Object? adAttempts = null,Object? trials = null,Object? stages = null,}) {
  return _then(_LegendRules(
attemptsPerDay: null == attemptsPerDay ? _self.attemptsPerDay : attemptsPerDay // ignore: cast_nullable_to_non_nullable
as int,adAttempts: null == adAttempts ? _self.adAttempts : adAttempts // ignore: cast_nullable_to_non_nullable
as int,trials: null == trials ? _self._trials : trials // ignore: cast_nullable_to_non_nullable
as List<LegendTrial>,stages: null == stages ? _self._stages : stages // ignore: cast_nullable_to_non_nullable
as List<LegendStage>,
  ));
}


}


/// @nodoc
mixin _$LegendTrial {

 String get id; String get line; String get nameKey;
/// Create a copy of LegendTrial
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LegendTrialCopyWith<LegendTrial> get copyWith => _$LegendTrialCopyWithImpl<LegendTrial>(this as LegendTrial, _$identity);

  /// Serializes this LegendTrial to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LegendTrial;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LegendTrial&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.line, _this.line) || other.line == _this.line)&&(identical(other.nameKey, _this.nameKey) || other.nameKey == _this.nameKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LegendTrial;
  return Object.hash(runtimeType,_this.id,_this.line,_this.nameKey);
}

@override
String toString() {
  final _this = this as LegendTrial;
  return 'LegendTrial(id: ${_this.id}, line: ${_this.line}, nameKey: ${_this.nameKey})';
}


}

/// @nodoc
abstract mixin class $LegendTrialCopyWith<$Res>  {
  factory $LegendTrialCopyWith(LegendTrial value, $Res Function(LegendTrial) _then) = _$LegendTrialCopyWithImpl;
@useResult
$Res call({
 String id, String line, String nameKey
});




}
/// @nodoc
class _$LegendTrialCopyWithImpl<$Res>
    implements $LegendTrialCopyWith<$Res> {
  _$LegendTrialCopyWithImpl(this._self, this._then);

  final LegendTrial _self;
  final $Res Function(LegendTrial) _then;

/// Create a copy of LegendTrial
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? line = null,Object? nameKey = null,}) {
  return _then(LegendTrial(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,line: null == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as String,nameKey: null == nameKey ? _self.nameKey : nameKey // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LegendTrial].
extension LegendTrialPatterns on LegendTrial {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LegendTrial value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LegendTrial() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LegendTrial value)  $default,){
final _that = this;
switch (_that) {
case _LegendTrial():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LegendTrial value)?  $default,){
final _that = this;
switch (_that) {
case _LegendTrial() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String line,  String nameKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LegendTrial() when $default != null:
return $default(_that.id,_that.line,_that.nameKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String line,  String nameKey)  $default,) {final _that = this;
switch (_that) {
case _LegendTrial():
return $default(_that.id,_that.line,_that.nameKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String line,  String nameKey)?  $default,) {final _that = this;
switch (_that) {
case _LegendTrial() when $default != null:
return $default(_that.id,_that.line,_that.nameKey);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LegendTrial implements LegendTrial {
  const _LegendTrial({required this.id, required this.line, required this.nameKey});
  factory _LegendTrial.fromJson(Map<String, dynamic> json) => _$LegendTrialFromJson(json);

@override final  String id;
@override final  String line;
@override final  String nameKey;

/// Create a copy of LegendTrial
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LegendTrialCopyWith<_LegendTrial> get copyWith => __$LegendTrialCopyWithImpl<_LegendTrial>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LegendTrialToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LegendTrial&&(identical(other.id, id) || other.id == id)&&(identical(other.line, line) || other.line == line)&&(identical(other.nameKey, nameKey) || other.nameKey == nameKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,line,nameKey);
}

@override
String toString() {
    return 'LegendTrial(id: $id, line: $line, nameKey: $nameKey)';
}


}

/// @nodoc
abstract mixin class _$LegendTrialCopyWith<$Res> implements $LegendTrialCopyWith<$Res> {
  factory _$LegendTrialCopyWith(_LegendTrial value, $Res Function(_LegendTrial) _then) = __$LegendTrialCopyWithImpl;
@override @useResult
$Res call({
 String id, String line, String nameKey
});




}
/// @nodoc
class __$LegendTrialCopyWithImpl<$Res>
    implements _$LegendTrialCopyWith<$Res> {
  __$LegendTrialCopyWithImpl(this._self, this._then);

  final _LegendTrial _self;
  final $Res Function(_LegendTrial) _then;

/// Create a copy of LegendTrial
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? line = null,Object? nameKey = null,}) {
  return _then(_LegendTrial(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,line: null == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as String,nameKey: null == nameKey ? _self.nameKey : nameKey // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$LegendStage {

 String get id; String get trial; String get line; int get chapter; int get stage; String get nameKey; num get d; LegendTwist? get twist; List<WaveDef> get waves;
/// Create a copy of LegendStage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LegendStageCopyWith<LegendStage> get copyWith => _$LegendStageCopyWithImpl<LegendStage>(this as LegendStage, _$identity);

  /// Serializes this LegendStage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LegendStage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LegendStage&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.trial, _this.trial) || other.trial == _this.trial)&&(identical(other.line, _this.line) || other.line == _this.line)&&(identical(other.chapter, _this.chapter) || other.chapter == _this.chapter)&&(identical(other.stage, _this.stage) || other.stage == _this.stage)&&(identical(other.nameKey, _this.nameKey) || other.nameKey == _this.nameKey)&&(identical(other.d, _this.d) || other.d == _this.d)&&(identical(other.twist, _this.twist) || other.twist == _this.twist)&&const DeepCollectionEquality().equals(other.waves, _this.waves));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LegendStage;
  return Object.hash(runtimeType,_this.id,_this.trial,_this.line,_this.chapter,_this.stage,_this.nameKey,_this.d,_this.twist,const DeepCollectionEquality().hash(_this.waves));
}

@override
String toString() {
  final _this = this as LegendStage;
  return 'LegendStage(id: ${_this.id}, trial: ${_this.trial}, line: ${_this.line}, chapter: ${_this.chapter}, stage: ${_this.stage}, nameKey: ${_this.nameKey}, d: ${_this.d}, twist: ${_this.twist}, waves: ${_this.waves})';
}


}

/// @nodoc
abstract mixin class $LegendStageCopyWith<$Res>  {
  factory $LegendStageCopyWith(LegendStage value, $Res Function(LegendStage) _then) = _$LegendStageCopyWithImpl;
@useResult
$Res call({
 String id, String trial, String line, int chapter, int stage, String nameKey, num d, LegendTwist? twist, List<WaveDef> waves
});


$LegendTwistCopyWith<$Res>? get twist;

}
/// @nodoc
class _$LegendStageCopyWithImpl<$Res>
    implements $LegendStageCopyWith<$Res> {
  _$LegendStageCopyWithImpl(this._self, this._then);

  final LegendStage _self;
  final $Res Function(LegendStage) _then;

/// Create a copy of LegendStage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? trial = null,Object? line = null,Object? chapter = null,Object? stage = null,Object? nameKey = null,Object? d = null,Object? twist = freezed,Object? waves = null,}) {
  return _then(LegendStage(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,trial: null == trial ? _self.trial : trial // ignore: cast_nullable_to_non_nullable
as String,line: null == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as String,chapter: null == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as int,stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as int,nameKey: null == nameKey ? _self.nameKey : nameKey // ignore: cast_nullable_to_non_nullable
as String,d: null == d ? _self.d : d // ignore: cast_nullable_to_non_nullable
as num,twist: freezed == twist ? _self.twist : twist // ignore: cast_nullable_to_non_nullable
as LegendTwist?,waves: null == waves ? _self.waves : waves // ignore: cast_nullable_to_non_nullable
as List<WaveDef>,
  ));
}
/// Create a copy of LegendStage
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LegendTwistCopyWith<$Res>? get twist {
    if (_self.twist == null) {
    return null;
  }

  return $LegendTwistCopyWith<$Res>(_self.twist!, (value) {
    return _then(_self.copyWith(twist: value));
  });
}
}


/// Adds pattern-matching-related methods to [LegendStage].
extension LegendStagePatterns on LegendStage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LegendStage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LegendStage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LegendStage value)  $default,){
final _that = this;
switch (_that) {
case _LegendStage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LegendStage value)?  $default,){
final _that = this;
switch (_that) {
case _LegendStage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String trial,  String line,  int chapter,  int stage,  String nameKey,  num d,  LegendTwist? twist,  List<WaveDef> waves)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LegendStage() when $default != null:
return $default(_that.id,_that.trial,_that.line,_that.chapter,_that.stage,_that.nameKey,_that.d,_that.twist,_that.waves);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String trial,  String line,  int chapter,  int stage,  String nameKey,  num d,  LegendTwist? twist,  List<WaveDef> waves)  $default,) {final _that = this;
switch (_that) {
case _LegendStage():
return $default(_that.id,_that.trial,_that.line,_that.chapter,_that.stage,_that.nameKey,_that.d,_that.twist,_that.waves);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String trial,  String line,  int chapter,  int stage,  String nameKey,  num d,  LegendTwist? twist,  List<WaveDef> waves)?  $default,) {final _that = this;
switch (_that) {
case _LegendStage() when $default != null:
return $default(_that.id,_that.trial,_that.line,_that.chapter,_that.stage,_that.nameKey,_that.d,_that.twist,_that.waves);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LegendStage implements LegendStage {
  const _LegendStage({required this.id, required this.trial, required this.line, required this.chapter, required this.stage, required this.nameKey, required this.d, this.twist, required  List<WaveDef> waves}): _waves = waves;
  factory _LegendStage.fromJson(Map<String, dynamic> json) => _$LegendStageFromJson(json);

@override final  String id;
@override final  String trial;
@override final  String line;
@override final  int chapter;
@override final  int stage;
@override final  String nameKey;
@override final  num d;
@override final  LegendTwist? twist;
 final  List<WaveDef> _waves;
@override List<WaveDef> get waves {
  if (_waves is EqualUnmodifiableListView) return _waves;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_waves);
}


/// Create a copy of LegendStage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LegendStageCopyWith<_LegendStage> get copyWith => __$LegendStageCopyWithImpl<_LegendStage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LegendStageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LegendStage&&(identical(other.id, id) || other.id == id)&&(identical(other.trial, trial) || other.trial == trial)&&(identical(other.line, line) || other.line == line)&&(identical(other.chapter, chapter) || other.chapter == chapter)&&(identical(other.stage, stage) || other.stage == stage)&&(identical(other.nameKey, nameKey) || other.nameKey == nameKey)&&(identical(other.d, d) || other.d == d)&&(identical(other.twist, twist) || other.twist == twist)&&const DeepCollectionEquality().equals(other.waves, _waves));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,trial,line,chapter,stage,nameKey,d,twist,const DeepCollectionEquality().hash(_waves));
}

@override
String toString() {
    return 'LegendStage(id: $id, trial: $trial, line: $line, chapter: $chapter, stage: $stage, nameKey: $nameKey, d: $d, twist: $twist, waves: $waves)';
}


}

/// @nodoc
abstract mixin class _$LegendStageCopyWith<$Res> implements $LegendStageCopyWith<$Res> {
  factory _$LegendStageCopyWith(_LegendStage value, $Res Function(_LegendStage) _then) = __$LegendStageCopyWithImpl;
@override @useResult
$Res call({
 String id, String trial, String line, int chapter, int stage, String nameKey, num d, LegendTwist? twist, List<WaveDef> waves
});


@override $LegendTwistCopyWith<$Res>? get twist;

}
/// @nodoc
class __$LegendStageCopyWithImpl<$Res>
    implements _$LegendStageCopyWith<$Res> {
  __$LegendStageCopyWithImpl(this._self, this._then);

  final _LegendStage _self;
  final $Res Function(_LegendStage) _then;

/// Create a copy of LegendStage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? trial = null,Object? line = null,Object? chapter = null,Object? stage = null,Object? nameKey = null,Object? d = null,Object? twist = freezed,Object? waves = null,}) {
  return _then(_LegendStage(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,trial: null == trial ? _self.trial : trial // ignore: cast_nullable_to_non_nullable
as String,line: null == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as String,chapter: null == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as int,stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as int,nameKey: null == nameKey ? _self.nameKey : nameKey // ignore: cast_nullable_to_non_nullable
as String,d: null == d ? _self.d : d // ignore: cast_nullable_to_non_nullable
as num,twist: freezed == twist ? _self.twist : twist // ignore: cast_nullable_to_non_nullable
as LegendTwist?,waves: null == waves ? _self._waves : waves // ignore: cast_nullable_to_non_nullable
as List<WaveDef>,
  ));
}

/// Create a copy of LegendStage
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LegendTwistCopyWith<$Res>? get twist {
    if (_self.twist == null) {
    return null;
  }

  return $LegendTwistCopyWith<$Res>(_self.twist!, (value) {
    return _then(_self.copyWith(twist: value));
  });
}
}


/// @nodoc
mixin _$LegendTwist {

 String get id;/// Rule switches read by the engine (C2), e.g. `enemy_targeting`.
 Map<String, dynamic> get rule; String get hintKey;
/// Create a copy of LegendTwist
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LegendTwistCopyWith<LegendTwist> get copyWith => _$LegendTwistCopyWithImpl<LegendTwist>(this as LegendTwist, _$identity);

  /// Serializes this LegendTwist to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LegendTwist;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LegendTwist&&(identical(other.id, _this.id) || other.id == _this.id)&&const DeepCollectionEquality().equals(other.rule, _this.rule)&&(identical(other.hintKey, _this.hintKey) || other.hintKey == _this.hintKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LegendTwist;
  return Object.hash(runtimeType,_this.id,const DeepCollectionEquality().hash(_this.rule),_this.hintKey);
}

@override
String toString() {
  final _this = this as LegendTwist;
  return 'LegendTwist(id: ${_this.id}, rule: ${_this.rule}, hintKey: ${_this.hintKey})';
}


}

/// @nodoc
abstract mixin class $LegendTwistCopyWith<$Res>  {
  factory $LegendTwistCopyWith(LegendTwist value, $Res Function(LegendTwist) _then) = _$LegendTwistCopyWithImpl;
@useResult
$Res call({
 String id, Map<String, dynamic> rule, String hintKey
});




}
/// @nodoc
class _$LegendTwistCopyWithImpl<$Res>
    implements $LegendTwistCopyWith<$Res> {
  _$LegendTwistCopyWithImpl(this._self, this._then);

  final LegendTwist _self;
  final $Res Function(LegendTwist) _then;

/// Create a copy of LegendTwist
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? rule = null,Object? hintKey = null,}) {
  return _then(LegendTwist(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,rule: null == rule ? _self.rule : rule // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,hintKey: null == hintKey ? _self.hintKey : hintKey // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LegendTwist].
extension LegendTwistPatterns on LegendTwist {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LegendTwist value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LegendTwist() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LegendTwist value)  $default,){
final _that = this;
switch (_that) {
case _LegendTwist():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LegendTwist value)?  $default,){
final _that = this;
switch (_that) {
case _LegendTwist() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  Map<String, dynamic> rule,  String hintKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LegendTwist() when $default != null:
return $default(_that.id,_that.rule,_that.hintKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  Map<String, dynamic> rule,  String hintKey)  $default,) {final _that = this;
switch (_that) {
case _LegendTwist():
return $default(_that.id,_that.rule,_that.hintKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  Map<String, dynamic> rule,  String hintKey)?  $default,) {final _that = this;
switch (_that) {
case _LegendTwist() when $default != null:
return $default(_that.id,_that.rule,_that.hintKey);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LegendTwist implements LegendTwist {
  const _LegendTwist({required this.id, required  Map<String, dynamic> rule, required this.hintKey}): _rule = rule;
  factory _LegendTwist.fromJson(Map<String, dynamic> json) => _$LegendTwistFromJson(json);

@override final  String id;
/// Rule switches read by the engine (C2), e.g. `enemy_targeting`.
 final  Map<String, dynamic> _rule;
/// Rule switches read by the engine (C2), e.g. `enemy_targeting`.
@override Map<String, dynamic> get rule {
  if (_rule is EqualUnmodifiableMapView) return _rule;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_rule);
}

@override final  String hintKey;

/// Create a copy of LegendTwist
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LegendTwistCopyWith<_LegendTwist> get copyWith => __$LegendTwistCopyWithImpl<_LegendTwist>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LegendTwistToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LegendTwist&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.rule, _rule)&&(identical(other.hintKey, hintKey) || other.hintKey == hintKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,const DeepCollectionEquality().hash(_rule),hintKey);
}

@override
String toString() {
    return 'LegendTwist(id: $id, rule: $rule, hintKey: $hintKey)';
}


}

/// @nodoc
abstract mixin class _$LegendTwistCopyWith<$Res> implements $LegendTwistCopyWith<$Res> {
  factory _$LegendTwistCopyWith(_LegendTwist value, $Res Function(_LegendTwist) _then) = __$LegendTwistCopyWithImpl;
@override @useResult
$Res call({
 String id, Map<String, dynamic> rule, String hintKey
});




}
/// @nodoc
class __$LegendTwistCopyWithImpl<$Res>
    implements _$LegendTwistCopyWith<$Res> {
  __$LegendTwistCopyWithImpl(this._self, this._then);

  final _LegendTwist _self;
  final $Res Function(_LegendTwist) _then;

/// Create a copy of LegendTwist
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? rule = null,Object? hintKey = null,}) {
  return _then(_LegendTwist(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,rule: null == rule ? _self._rule : rule // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,hintKey: null == hintKey ? _self.hintKey : hintKey // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WaveDef {

 int get wave; num? get d; double? get enemyHpMult; List<WaveSlot> get slots;
/// Create a copy of WaveDef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaveDefCopyWith<WaveDef> get copyWith => _$WaveDefCopyWithImpl<WaveDef>(this as WaveDef, _$identity);

  /// Serializes this WaveDef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WaveDef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaveDef&&(identical(other.wave, _this.wave) || other.wave == _this.wave)&&(identical(other.d, _this.d) || other.d == _this.d)&&(identical(other.enemyHpMult, _this.enemyHpMult) || other.enemyHpMult == _this.enemyHpMult)&&const DeepCollectionEquality().equals(other.slots, _this.slots));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WaveDef;
  return Object.hash(runtimeType,_this.wave,_this.d,_this.enemyHpMult,const DeepCollectionEquality().hash(_this.slots));
}

@override
String toString() {
  final _this = this as WaveDef;
  return 'WaveDef(wave: ${_this.wave}, d: ${_this.d}, enemyHpMult: ${_this.enemyHpMult}, slots: ${_this.slots})';
}


}

/// @nodoc
abstract mixin class $WaveDefCopyWith<$Res>  {
  factory $WaveDefCopyWith(WaveDef value, $Res Function(WaveDef) _then) = _$WaveDefCopyWithImpl;
@useResult
$Res call({
 int wave, num? d, double? enemyHpMult, List<WaveSlot> slots
});




}
/// @nodoc
class _$WaveDefCopyWithImpl<$Res>
    implements $WaveDefCopyWith<$Res> {
  _$WaveDefCopyWithImpl(this._self, this._then);

  final WaveDef _self;
  final $Res Function(WaveDef) _then;

/// Create a copy of WaveDef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? wave = null,Object? d = freezed,Object? enemyHpMult = freezed,Object? slots = null,}) {
  return _then(WaveDef(
wave: null == wave ? _self.wave : wave // ignore: cast_nullable_to_non_nullable
as int,d: freezed == d ? _self.d : d // ignore: cast_nullable_to_non_nullable
as num?,enemyHpMult: freezed == enemyHpMult ? _self.enemyHpMult : enemyHpMult // ignore: cast_nullable_to_non_nullable
as double?,slots: null == slots ? _self.slots : slots // ignore: cast_nullable_to_non_nullable
as List<WaveSlot>,
  ));
}

}


/// Adds pattern-matching-related methods to [WaveDef].
extension WaveDefPatterns on WaveDef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WaveDef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WaveDef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WaveDef value)  $default,){
final _that = this;
switch (_that) {
case _WaveDef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WaveDef value)?  $default,){
final _that = this;
switch (_that) {
case _WaveDef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int wave,  num? d,  double? enemyHpMult,  List<WaveSlot> slots)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WaveDef() when $default != null:
return $default(_that.wave,_that.d,_that.enemyHpMult,_that.slots);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int wave,  num? d,  double? enemyHpMult,  List<WaveSlot> slots)  $default,) {final _that = this;
switch (_that) {
case _WaveDef():
return $default(_that.wave,_that.d,_that.enemyHpMult,_that.slots);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int wave,  num? d,  double? enemyHpMult,  List<WaveSlot> slots)?  $default,) {final _that = this;
switch (_that) {
case _WaveDef() when $default != null:
return $default(_that.wave,_that.d,_that.enemyHpMult,_that.slots);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WaveDef implements WaveDef {
  const _WaveDef({required this.wave, this.d, this.enemyHpMult, required  List<WaveSlot> slots}): _slots = slots;
  factory _WaveDef.fromJson(Map<String, dynamic> json) => _$WaveDefFromJson(json);

@override final  int wave;
@override final  num? d;
@override final  double? enemyHpMult;
 final  List<WaveSlot> _slots;
@override List<WaveSlot> get slots {
  if (_slots is EqualUnmodifiableListView) return _slots;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_slots);
}


/// Create a copy of WaveDef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WaveDefCopyWith<_WaveDef> get copyWith => __$WaveDefCopyWithImpl<_WaveDef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WaveDefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WaveDef&&(identical(other.wave, wave) || other.wave == wave)&&(identical(other.d, d) || other.d == d)&&(identical(other.enemyHpMult, enemyHpMult) || other.enemyHpMult == enemyHpMult)&&const DeepCollectionEquality().equals(other.slots, _slots));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,wave,d,enemyHpMult,const DeepCollectionEquality().hash(_slots));
}

@override
String toString() {
    return 'WaveDef(wave: $wave, d: $d, enemyHpMult: $enemyHpMult, slots: $slots)';
}


}

/// @nodoc
abstract mixin class _$WaveDefCopyWith<$Res> implements $WaveDefCopyWith<$Res> {
  factory _$WaveDefCopyWith(_WaveDef value, $Res Function(_WaveDef) _then) = __$WaveDefCopyWithImpl;
@override @useResult
$Res call({
 int wave, num? d, double? enemyHpMult, List<WaveSlot> slots
});




}
/// @nodoc
class __$WaveDefCopyWithImpl<$Res>
    implements _$WaveDefCopyWith<$Res> {
  __$WaveDefCopyWithImpl(this._self, this._then);

  final _WaveDef _self;
  final $Res Function(_WaveDef) _then;

/// Create a copy of WaveDef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? wave = null,Object? d = freezed,Object? enemyHpMult = freezed,Object? slots = null,}) {
  return _then(_WaveDef(
wave: null == wave ? _self.wave : wave // ignore: cast_nullable_to_non_nullable
as int,d: freezed == d ? _self.d : d // ignore: cast_nullable_to_non_nullable
as num?,enemyHpMult: freezed == enemyHpMult ? _self.enemyHpMult : enemyHpMult // ignore: cast_nullable_to_non_nullable
as double?,slots: null == slots ? _self._slots : slots // ignore: cast_nullable_to_non_nullable
as List<WaveSlot>,
  ));
}


}


/// @nodoc
mixin _$WaveSlot {

 String? get enemy; String? get boss; String get row; int get pos; bool? get elite; String? get eliteSkill; bool? get actBoss;
/// Create a copy of WaveSlot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaveSlotCopyWith<WaveSlot> get copyWith => _$WaveSlotCopyWithImpl<WaveSlot>(this as WaveSlot, _$identity);

  /// Serializes this WaveSlot to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WaveSlot;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaveSlot&&(identical(other.enemy, _this.enemy) || other.enemy == _this.enemy)&&(identical(other.boss, _this.boss) || other.boss == _this.boss)&&(identical(other.row, _this.row) || other.row == _this.row)&&(identical(other.pos, _this.pos) || other.pos == _this.pos)&&(identical(other.elite, _this.elite) || other.elite == _this.elite)&&(identical(other.eliteSkill, _this.eliteSkill) || other.eliteSkill == _this.eliteSkill)&&(identical(other.actBoss, _this.actBoss) || other.actBoss == _this.actBoss));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WaveSlot;
  return Object.hash(runtimeType,_this.enemy,_this.boss,_this.row,_this.pos,_this.elite,_this.eliteSkill,_this.actBoss);
}

@override
String toString() {
  final _this = this as WaveSlot;
  return 'WaveSlot(enemy: ${_this.enemy}, boss: ${_this.boss}, row: ${_this.row}, pos: ${_this.pos}, elite: ${_this.elite}, eliteSkill: ${_this.eliteSkill}, actBoss: ${_this.actBoss})';
}


}

/// @nodoc
abstract mixin class $WaveSlotCopyWith<$Res>  {
  factory $WaveSlotCopyWith(WaveSlot value, $Res Function(WaveSlot) _then) = _$WaveSlotCopyWithImpl;
@useResult
$Res call({
 String? enemy, String? boss, String row, int pos, bool? elite, String? eliteSkill, bool? actBoss
});




}
/// @nodoc
class _$WaveSlotCopyWithImpl<$Res>
    implements $WaveSlotCopyWith<$Res> {
  _$WaveSlotCopyWithImpl(this._self, this._then);

  final WaveSlot _self;
  final $Res Function(WaveSlot) _then;

/// Create a copy of WaveSlot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enemy = freezed,Object? boss = freezed,Object? row = null,Object? pos = null,Object? elite = freezed,Object? eliteSkill = freezed,Object? actBoss = freezed,}) {
  return _then(WaveSlot(
enemy: freezed == enemy ? _self.enemy : enemy // ignore: cast_nullable_to_non_nullable
as String?,boss: freezed == boss ? _self.boss : boss // ignore: cast_nullable_to_non_nullable
as String?,row: null == row ? _self.row : row // ignore: cast_nullable_to_non_nullable
as String,pos: null == pos ? _self.pos : pos // ignore: cast_nullable_to_non_nullable
as int,elite: freezed == elite ? _self.elite : elite // ignore: cast_nullable_to_non_nullable
as bool?,eliteSkill: freezed == eliteSkill ? _self.eliteSkill : eliteSkill // ignore: cast_nullable_to_non_nullable
as String?,actBoss: freezed == actBoss ? _self.actBoss : actBoss // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [WaveSlot].
extension WaveSlotPatterns on WaveSlot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WaveSlot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WaveSlot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WaveSlot value)  $default,){
final _that = this;
switch (_that) {
case _WaveSlot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WaveSlot value)?  $default,){
final _that = this;
switch (_that) {
case _WaveSlot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? enemy,  String? boss,  String row,  int pos,  bool? elite,  String? eliteSkill,  bool? actBoss)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WaveSlot() when $default != null:
return $default(_that.enemy,_that.boss,_that.row,_that.pos,_that.elite,_that.eliteSkill,_that.actBoss);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? enemy,  String? boss,  String row,  int pos,  bool? elite,  String? eliteSkill,  bool? actBoss)  $default,) {final _that = this;
switch (_that) {
case _WaveSlot():
return $default(_that.enemy,_that.boss,_that.row,_that.pos,_that.elite,_that.eliteSkill,_that.actBoss);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? enemy,  String? boss,  String row,  int pos,  bool? elite,  String? eliteSkill,  bool? actBoss)?  $default,) {final _that = this;
switch (_that) {
case _WaveSlot() when $default != null:
return $default(_that.enemy,_that.boss,_that.row,_that.pos,_that.elite,_that.eliteSkill,_that.actBoss);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WaveSlot implements WaveSlot {
  const _WaveSlot({this.enemy, this.boss, required this.row, required this.pos, this.elite, this.eliteSkill, this.actBoss});
  factory _WaveSlot.fromJson(Map<String, dynamic> json) => _$WaveSlotFromJson(json);

@override final  String? enemy;
@override final  String? boss;
@override final  String row;
@override final  int pos;
@override final  bool? elite;
@override final  String? eliteSkill;
@override final  bool? actBoss;

/// Create a copy of WaveSlot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WaveSlotCopyWith<_WaveSlot> get copyWith => __$WaveSlotCopyWithImpl<_WaveSlot>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WaveSlotToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WaveSlot&&(identical(other.enemy, enemy) || other.enemy == enemy)&&(identical(other.boss, boss) || other.boss == boss)&&(identical(other.row, row) || other.row == row)&&(identical(other.pos, pos) || other.pos == pos)&&(identical(other.elite, elite) || other.elite == elite)&&(identical(other.eliteSkill, eliteSkill) || other.eliteSkill == eliteSkill)&&(identical(other.actBoss, actBoss) || other.actBoss == actBoss));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,enemy,boss,row,pos,elite,eliteSkill,actBoss);
}

@override
String toString() {
    return 'WaveSlot(enemy: $enemy, boss: $boss, row: $row, pos: $pos, elite: $elite, eliteSkill: $eliteSkill, actBoss: $actBoss)';
}


}

/// @nodoc
abstract mixin class _$WaveSlotCopyWith<$Res> implements $WaveSlotCopyWith<$Res> {
  factory _$WaveSlotCopyWith(_WaveSlot value, $Res Function(_WaveSlot) _then) = __$WaveSlotCopyWithImpl;
@override @useResult
$Res call({
 String? enemy, String? boss, String row, int pos, bool? elite, String? eliteSkill, bool? actBoss
});




}
/// @nodoc
class __$WaveSlotCopyWithImpl<$Res>
    implements _$WaveSlotCopyWith<$Res> {
  __$WaveSlotCopyWithImpl(this._self, this._then);

  final _WaveSlot _self;
  final $Res Function(_WaveSlot) _then;

/// Create a copy of WaveSlot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enemy = freezed,Object? boss = freezed,Object? row = null,Object? pos = null,Object? elite = freezed,Object? eliteSkill = freezed,Object? actBoss = freezed,}) {
  return _then(_WaveSlot(
enemy: freezed == enemy ? _self.enemy : enemy // ignore: cast_nullable_to_non_nullable
as String?,boss: freezed == boss ? _self.boss : boss // ignore: cast_nullable_to_non_nullable
as String?,row: null == row ? _self.row : row // ignore: cast_nullable_to_non_nullable
as String,pos: null == pos ? _self.pos : pos // ignore: cast_nullable_to_non_nullable
as int,elite: freezed == elite ? _self.elite : elite // ignore: cast_nullable_to_non_nullable
as bool?,eliteSkill: freezed == eliteSkill ? _self.eliteSkill : eliteSkill // ignore: cast_nullable_to_non_nullable
as String?,actBoss: freezed == actBoss ? _self.actBoss : actBoss // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$TutorialDef {

 ColdOpen get coldOpen;
/// Create a copy of TutorialDef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TutorialDefCopyWith<TutorialDef> get copyWith => _$TutorialDefCopyWithImpl<TutorialDef>(this as TutorialDef, _$identity);

  /// Serializes this TutorialDef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TutorialDef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TutorialDef&&(identical(other.coldOpen, _this.coldOpen) || other.coldOpen == _this.coldOpen));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TutorialDef;
  return Object.hash(runtimeType,_this.coldOpen);
}

@override
String toString() {
  final _this = this as TutorialDef;
  return 'TutorialDef(coldOpen: ${_this.coldOpen})';
}


}

/// @nodoc
abstract mixin class $TutorialDefCopyWith<$Res>  {
  factory $TutorialDefCopyWith(TutorialDef value, $Res Function(TutorialDef) _then) = _$TutorialDefCopyWithImpl;
@useResult
$Res call({
 ColdOpen coldOpen
});


$ColdOpenCopyWith<$Res> get coldOpen;

}
/// @nodoc
class _$TutorialDefCopyWithImpl<$Res>
    implements $TutorialDefCopyWith<$Res> {
  _$TutorialDefCopyWithImpl(this._self, this._then);

  final TutorialDef _self;
  final $Res Function(TutorialDef) _then;

/// Create a copy of TutorialDef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? coldOpen = null,}) {
  return _then(TutorialDef(
coldOpen: null == coldOpen ? _self.coldOpen : coldOpen // ignore: cast_nullable_to_non_nullable
as ColdOpen,
  ));
}
/// Create a copy of TutorialDef
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ColdOpenCopyWith<$Res> get coldOpen {
  
  return $ColdOpenCopyWith<$Res>(_self.coldOpen, (value) {
    return _then(_self.copyWith(coldOpen: value));
  });
}
}


/// Adds pattern-matching-related methods to [TutorialDef].
extension TutorialDefPatterns on TutorialDef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TutorialDef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TutorialDef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TutorialDef value)  $default,){
final _that = this;
switch (_that) {
case _TutorialDef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TutorialDef value)?  $default,){
final _that = this;
switch (_that) {
case _TutorialDef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ColdOpen coldOpen)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TutorialDef() when $default != null:
return $default(_that.coldOpen);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ColdOpen coldOpen)  $default,) {final _that = this;
switch (_that) {
case _TutorialDef():
return $default(_that.coldOpen);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ColdOpen coldOpen)?  $default,) {final _that = this;
switch (_that) {
case _TutorialDef() when $default != null:
return $default(_that.coldOpen);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TutorialDef implements TutorialDef {
  const _TutorialDef({required this.coldOpen});
  factory _TutorialDef.fromJson(Map<String, dynamic> json) => _$TutorialDefFromJson(json);

@override final  ColdOpen coldOpen;

/// Create a copy of TutorialDef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TutorialDefCopyWith<_TutorialDef> get copyWith => __$TutorialDefCopyWithImpl<_TutorialDef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TutorialDefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TutorialDef&&(identical(other.coldOpen, coldOpen) || other.coldOpen == coldOpen));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,coldOpen);
}

@override
String toString() {
    return 'TutorialDef(coldOpen: $coldOpen)';
}


}

/// @nodoc
abstract mixin class _$TutorialDefCopyWith<$Res> implements $TutorialDefCopyWith<$Res> {
  factory _$TutorialDefCopyWith(_TutorialDef value, $Res Function(_TutorialDef) _then) = __$TutorialDefCopyWithImpl;
@override @useResult
$Res call({
 ColdOpen coldOpen
});


@override $ColdOpenCopyWith<$Res> get coldOpen;

}
/// @nodoc
class __$TutorialDefCopyWithImpl<$Res>
    implements _$TutorialDefCopyWith<$Res> {
  __$TutorialDefCopyWithImpl(this._self, this._then);

  final _TutorialDef _self;
  final $Res Function(_TutorialDef) _then;

/// Create a copy of TutorialDef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? coldOpen = null,}) {
  return _then(_TutorialDef(
coldOpen: null == coldOpen ? _self.coldOpen : coldOpen // ignore: cast_nullable_to_non_nullable
as ColdOpen,
  ));
}

/// Create a copy of TutorialDef
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ColdOpenCopyWith<$Res> get coldOpen {
  
  return $ColdOpenCopyWith<$Res>(_self.coldOpen, (value) {
    return _then(_self.copyWith(coldOpen: value));
  });
}
}


/// @nodoc
mixin _$ColdOpen {

 String get bg; String get music; ColdOpenSquad get squad; ColdOpenRules get rules; List<WaveDef> get waves; UltPrompt get ultPrompt;/// Timeline steps `{t, do | sfx, ...}`; each kind has its own fields.
 List<Map<String, dynamic>> get tiamatRise; String get resumeRule;
/// Create a copy of ColdOpen
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ColdOpenCopyWith<ColdOpen> get copyWith => _$ColdOpenCopyWithImpl<ColdOpen>(this as ColdOpen, _$identity);

  /// Serializes this ColdOpen to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ColdOpen;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ColdOpen&&(identical(other.bg, _this.bg) || other.bg == _this.bg)&&(identical(other.music, _this.music) || other.music == _this.music)&&(identical(other.squad, _this.squad) || other.squad == _this.squad)&&(identical(other.rules, _this.rules) || other.rules == _this.rules)&&const DeepCollectionEquality().equals(other.waves, _this.waves)&&(identical(other.ultPrompt, _this.ultPrompt) || other.ultPrompt == _this.ultPrompt)&&const DeepCollectionEquality().equals(other.tiamatRise, _this.tiamatRise)&&(identical(other.resumeRule, _this.resumeRule) || other.resumeRule == _this.resumeRule));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ColdOpen;
  return Object.hash(runtimeType,_this.bg,_this.music,_this.squad,_this.rules,const DeepCollectionEquality().hash(_this.waves),_this.ultPrompt,const DeepCollectionEquality().hash(_this.tiamatRise),_this.resumeRule);
}

@override
String toString() {
  final _this = this as ColdOpen;
  return 'ColdOpen(bg: ${_this.bg}, music: ${_this.music}, squad: ${_this.squad}, rules: ${_this.rules}, waves: ${_this.waves}, ultPrompt: ${_this.ultPrompt}, tiamatRise: ${_this.tiamatRise}, resumeRule: ${_this.resumeRule})';
}


}

/// @nodoc
abstract mixin class $ColdOpenCopyWith<$Res>  {
  factory $ColdOpenCopyWith(ColdOpen value, $Res Function(ColdOpen) _then) = _$ColdOpenCopyWithImpl;
@useResult
$Res call({
 String bg, String music, ColdOpenSquad squad, ColdOpenRules rules, List<WaveDef> waves, UltPrompt ultPrompt, List<Map<String, dynamic>> tiamatRise, String resumeRule
});


$ColdOpenSquadCopyWith<$Res> get squad;$ColdOpenRulesCopyWith<$Res> get rules;$UltPromptCopyWith<$Res> get ultPrompt;

}
/// @nodoc
class _$ColdOpenCopyWithImpl<$Res>
    implements $ColdOpenCopyWith<$Res> {
  _$ColdOpenCopyWithImpl(this._self, this._then);

  final ColdOpen _self;
  final $Res Function(ColdOpen) _then;

/// Create a copy of ColdOpen
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bg = null,Object? music = null,Object? squad = null,Object? rules = null,Object? waves = null,Object? ultPrompt = null,Object? tiamatRise = null,Object? resumeRule = null,}) {
  return _then(ColdOpen(
bg: null == bg ? _self.bg : bg // ignore: cast_nullable_to_non_nullable
as String,music: null == music ? _self.music : music // ignore: cast_nullable_to_non_nullable
as String,squad: null == squad ? _self.squad : squad // ignore: cast_nullable_to_non_nullable
as ColdOpenSquad,rules: null == rules ? _self.rules : rules // ignore: cast_nullable_to_non_nullable
as ColdOpenRules,waves: null == waves ? _self.waves : waves // ignore: cast_nullable_to_non_nullable
as List<WaveDef>,ultPrompt: null == ultPrompt ? _self.ultPrompt : ultPrompt // ignore: cast_nullable_to_non_nullable
as UltPrompt,tiamatRise: null == tiamatRise ? _self.tiamatRise : tiamatRise // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,resumeRule: null == resumeRule ? _self.resumeRule : resumeRule // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of ColdOpen
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ColdOpenSquadCopyWith<$Res> get squad {
  
  return $ColdOpenSquadCopyWith<$Res>(_self.squad, (value) {
    return _then(_self.copyWith(squad: value));
  });
}/// Create a copy of ColdOpen
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ColdOpenRulesCopyWith<$Res> get rules {
  
  return $ColdOpenRulesCopyWith<$Res>(_self.rules, (value) {
    return _then(_self.copyWith(rules: value));
  });
}/// Create a copy of ColdOpen
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UltPromptCopyWith<$Res> get ultPrompt {
  
  return $UltPromptCopyWith<$Res>(_self.ultPrompt, (value) {
    return _then(_self.copyWith(ultPrompt: value));
  });
}
}


/// Adds pattern-matching-related methods to [ColdOpen].
extension ColdOpenPatterns on ColdOpen {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ColdOpen value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ColdOpen() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ColdOpen value)  $default,){
final _that = this;
switch (_that) {
case _ColdOpen():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ColdOpen value)?  $default,){
final _that = this;
switch (_that) {
case _ColdOpen() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String bg,  String music,  ColdOpenSquad squad,  ColdOpenRules rules,  List<WaveDef> waves,  UltPrompt ultPrompt,  List<Map<String, dynamic>> tiamatRise,  String resumeRule)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ColdOpen() when $default != null:
return $default(_that.bg,_that.music,_that.squad,_that.rules,_that.waves,_that.ultPrompt,_that.tiamatRise,_that.resumeRule);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String bg,  String music,  ColdOpenSquad squad,  ColdOpenRules rules,  List<WaveDef> waves,  UltPrompt ultPrompt,  List<Map<String, dynamic>> tiamatRise,  String resumeRule)  $default,) {final _that = this;
switch (_that) {
case _ColdOpen():
return $default(_that.bg,_that.music,_that.squad,_that.rules,_that.waves,_that.ultPrompt,_that.tiamatRise,_that.resumeRule);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String bg,  String music,  ColdOpenSquad squad,  ColdOpenRules rules,  List<WaveDef> waves,  UltPrompt ultPrompt,  List<Map<String, dynamic>> tiamatRise,  String resumeRule)?  $default,) {final _that = this;
switch (_that) {
case _ColdOpen() when $default != null:
return $default(_that.bg,_that.music,_that.squad,_that.rules,_that.waves,_that.ultPrompt,_that.tiamatRise,_that.resumeRule);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ColdOpen implements ColdOpen {
  const _ColdOpen({required this.bg, required this.music, required this.squad, required this.rules, required  List<WaveDef> waves, required this.ultPrompt, required  List<Map<String, dynamic>> tiamatRise, required this.resumeRule}): _waves = waves,_tiamatRise = tiamatRise;
  factory _ColdOpen.fromJson(Map<String, dynamic> json) => _$ColdOpenFromJson(json);

@override final  String bg;
@override final  String music;
@override final  ColdOpenSquad squad;
@override final  ColdOpenRules rules;
 final  List<WaveDef> _waves;
@override List<WaveDef> get waves {
  if (_waves is EqualUnmodifiableListView) return _waves;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_waves);
}

@override final  UltPrompt ultPrompt;
/// Timeline steps `{t, do | sfx, ...}`; each kind has its own fields.
 final  List<Map<String, dynamic>> _tiamatRise;
/// Timeline steps `{t, do | sfx, ...}`; each kind has its own fields.
@override List<Map<String, dynamic>> get tiamatRise {
  if (_tiamatRise is EqualUnmodifiableListView) return _tiamatRise;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tiamatRise);
}

@override final  String resumeRule;

/// Create a copy of ColdOpen
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ColdOpenCopyWith<_ColdOpen> get copyWith => __$ColdOpenCopyWithImpl<_ColdOpen>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ColdOpenToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ColdOpen&&(identical(other.bg, bg) || other.bg == bg)&&(identical(other.music, music) || other.music == music)&&(identical(other.squad, squad) || other.squad == squad)&&(identical(other.rules, rules) || other.rules == rules)&&const DeepCollectionEquality().equals(other.waves, _waves)&&(identical(other.ultPrompt, ultPrompt) || other.ultPrompt == ultPrompt)&&const DeepCollectionEquality().equals(other.tiamatRise, _tiamatRise)&&(identical(other.resumeRule, resumeRule) || other.resumeRule == resumeRule));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,bg,music,squad,rules,const DeepCollectionEquality().hash(_waves),ultPrompt,const DeepCollectionEquality().hash(_tiamatRise),resumeRule);
}

@override
String toString() {
    return 'ColdOpen(bg: $bg, music: $music, squad: $squad, rules: $rules, waves: $waves, ultPrompt: $ultPrompt, tiamatRise: $tiamatRise, resumeRule: $resumeRule)';
}


}

/// @nodoc
abstract mixin class _$ColdOpenCopyWith<$Res> implements $ColdOpenCopyWith<$Res> {
  factory _$ColdOpenCopyWith(_ColdOpen value, $Res Function(_ColdOpen) _then) = __$ColdOpenCopyWithImpl;
@override @useResult
$Res call({
 String bg, String music, ColdOpenSquad squad, ColdOpenRules rules, List<WaveDef> waves, UltPrompt ultPrompt, List<Map<String, dynamic>> tiamatRise, String resumeRule
});


@override $ColdOpenSquadCopyWith<$Res> get squad;@override $ColdOpenRulesCopyWith<$Res> get rules;@override $UltPromptCopyWith<$Res> get ultPrompt;

}
/// @nodoc
class __$ColdOpenCopyWithImpl<$Res>
    implements _$ColdOpenCopyWith<$Res> {
  __$ColdOpenCopyWithImpl(this._self, this._then);

  final _ColdOpen _self;
  final $Res Function(_ColdOpen) _then;

/// Create a copy of ColdOpen
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bg = null,Object? music = null,Object? squad = null,Object? rules = null,Object? waves = null,Object? ultPrompt = null,Object? tiamatRise = null,Object? resumeRule = null,}) {
  return _then(_ColdOpen(
bg: null == bg ? _self.bg : bg // ignore: cast_nullable_to_non_nullable
as String,music: null == music ? _self.music : music // ignore: cast_nullable_to_non_nullable
as String,squad: null == squad ? _self.squad : squad // ignore: cast_nullable_to_non_nullable
as ColdOpenSquad,rules: null == rules ? _self.rules : rules // ignore: cast_nullable_to_non_nullable
as ColdOpenRules,waves: null == waves ? _self._waves : waves // ignore: cast_nullable_to_non_nullable
as List<WaveDef>,ultPrompt: null == ultPrompt ? _self.ultPrompt : ultPrompt // ignore: cast_nullable_to_non_nullable
as UltPrompt,tiamatRise: null == tiamatRise ? _self._tiamatRise : tiamatRise // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,resumeRule: null == resumeRule ? _self.resumeRule : resumeRule // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of ColdOpen
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ColdOpenSquadCopyWith<$Res> get squad {
  
  return $ColdOpenSquadCopyWith<$Res>(_self.squad, (value) {
    return _then(_self.copyWith(squad: value));
  });
}/// Create a copy of ColdOpen
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ColdOpenRulesCopyWith<$Res> get rules {
  
  return $ColdOpenRulesCopyWith<$Res>(_self.rules, (value) {
    return _then(_self.copyWith(rules: value));
  });
}/// Create a copy of ColdOpen
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UltPromptCopyWith<$Res> get ultPrompt {
  
  return $UltPromptCopyWith<$Res>(_self.ultPrompt, (value) {
    return _then(_self.copyWith(ultPrompt: value));
  });
}
}


/// @nodoc
mixin _$ColdOpenSquad {

/// Slot (`fl`, `fr`, `bl`, `br`) → unit id.
 Map<String, String> get units; int get level; int get ascension; bool get shiny;
/// Create a copy of ColdOpenSquad
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ColdOpenSquadCopyWith<ColdOpenSquad> get copyWith => _$ColdOpenSquadCopyWithImpl<ColdOpenSquad>(this as ColdOpenSquad, _$identity);

  /// Serializes this ColdOpenSquad to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ColdOpenSquad;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ColdOpenSquad&&const DeepCollectionEquality().equals(other.units, _this.units)&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.ascension, _this.ascension) || other.ascension == _this.ascension)&&(identical(other.shiny, _this.shiny) || other.shiny == _this.shiny));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ColdOpenSquad;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.units),_this.level,_this.ascension,_this.shiny);
}

@override
String toString() {
  final _this = this as ColdOpenSquad;
  return 'ColdOpenSquad(units: ${_this.units}, level: ${_this.level}, ascension: ${_this.ascension}, shiny: ${_this.shiny})';
}


}

/// @nodoc
abstract mixin class $ColdOpenSquadCopyWith<$Res>  {
  factory $ColdOpenSquadCopyWith(ColdOpenSquad value, $Res Function(ColdOpenSquad) _then) = _$ColdOpenSquadCopyWithImpl;
@useResult
$Res call({
 Map<String, String> units, int level, int ascension, bool shiny
});




}
/// @nodoc
class _$ColdOpenSquadCopyWithImpl<$Res>
    implements $ColdOpenSquadCopyWith<$Res> {
  _$ColdOpenSquadCopyWithImpl(this._self, this._then);

  final ColdOpenSquad _self;
  final $Res Function(ColdOpenSquad) _then;

/// Create a copy of ColdOpenSquad
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? units = null,Object? level = null,Object? ascension = null,Object? shiny = null,}) {
  return _then(ColdOpenSquad(
units: null == units ? _self.units : units // ignore: cast_nullable_to_non_nullable
as Map<String, String>,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,ascension: null == ascension ? _self.ascension : ascension // ignore: cast_nullable_to_non_nullable
as int,shiny: null == shiny ? _self.shiny : shiny // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ColdOpenSquad].
extension ColdOpenSquadPatterns on ColdOpenSquad {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ColdOpenSquad value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ColdOpenSquad() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ColdOpenSquad value)  $default,){
final _that = this;
switch (_that) {
case _ColdOpenSquad():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ColdOpenSquad value)?  $default,){
final _that = this;
switch (_that) {
case _ColdOpenSquad() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, String> units,  int level,  int ascension,  bool shiny)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ColdOpenSquad() when $default != null:
return $default(_that.units,_that.level,_that.ascension,_that.shiny);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, String> units,  int level,  int ascension,  bool shiny)  $default,) {final _that = this;
switch (_that) {
case _ColdOpenSquad():
return $default(_that.units,_that.level,_that.ascension,_that.shiny);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, String> units,  int level,  int ascension,  bool shiny)?  $default,) {final _that = this;
switch (_that) {
case _ColdOpenSquad() when $default != null:
return $default(_that.units,_that.level,_that.ascension,_that.shiny);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ColdOpenSquad implements ColdOpenSquad {
  const _ColdOpenSquad({required  Map<String, String> units, required this.level, required this.ascension, required this.shiny}): _units = units;
  factory _ColdOpenSquad.fromJson(Map<String, dynamic> json) => _$ColdOpenSquadFromJson(json);

/// Slot (`fl`, `fr`, `bl`, `br`) → unit id.
 final  Map<String, String> _units;
/// Slot (`fl`, `fr`, `bl`, `br`) → unit id.
@override Map<String, String> get units {
  if (_units is EqualUnmodifiableMapView) return _units;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_units);
}

@override final  int level;
@override final  int ascension;
@override final  bool shiny;

/// Create a copy of ColdOpenSquad
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ColdOpenSquadCopyWith<_ColdOpenSquad> get copyWith => __$ColdOpenSquadCopyWithImpl<_ColdOpenSquad>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ColdOpenSquadToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ColdOpenSquad&&const DeepCollectionEquality().equals(other.units, _units)&&(identical(other.level, level) || other.level == level)&&(identical(other.ascension, ascension) || other.ascension == ascension)&&(identical(other.shiny, shiny) || other.shiny == shiny));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_units),level,ascension,shiny);
}

@override
String toString() {
    return 'ColdOpenSquad(units: $units, level: $level, ascension: $ascension, shiny: $shiny)';
}


}

/// @nodoc
abstract mixin class _$ColdOpenSquadCopyWith<$Res> implements $ColdOpenSquadCopyWith<$Res> {
  factory _$ColdOpenSquadCopyWith(_ColdOpenSquad value, $Res Function(_ColdOpenSquad) _then) = __$ColdOpenSquadCopyWithImpl;
@override @useResult
$Res call({
 Map<String, String> units, int level, int ascension, bool shiny
});




}
/// @nodoc
class __$ColdOpenSquadCopyWithImpl<$Res>
    implements _$ColdOpenSquadCopyWith<$Res> {
  __$ColdOpenSquadCopyWithImpl(this._self, this._then);

  final _ColdOpenSquad _self;
  final $Res Function(_ColdOpenSquad) _then;

/// Create a copy of ColdOpenSquad
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? units = null,Object? level = null,Object? ascension = null,Object? shiny = null,}) {
  return _then(_ColdOpenSquad(
units: null == units ? _self._units : units // ignore: cast_nullable_to_non_nullable
as Map<String, String>,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,ascension: null == ascension ? _self.ascension : ascension // ignore: cast_nullable_to_non_nullable
as int,shiny: null == shiny ? _self.shiny : shiny // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$ColdOpenRules {

 bool get alliesInvulnerable; bool get autoUlt; String get manualUltOnly; num get speedLocked; num get zeusStartEnergy; double get energyGainMult; bool get reviveOffer;
/// Create a copy of ColdOpenRules
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ColdOpenRulesCopyWith<ColdOpenRules> get copyWith => _$ColdOpenRulesCopyWithImpl<ColdOpenRules>(this as ColdOpenRules, _$identity);

  /// Serializes this ColdOpenRules to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ColdOpenRules;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ColdOpenRules&&(identical(other.alliesInvulnerable, _this.alliesInvulnerable) || other.alliesInvulnerable == _this.alliesInvulnerable)&&(identical(other.autoUlt, _this.autoUlt) || other.autoUlt == _this.autoUlt)&&(identical(other.manualUltOnly, _this.manualUltOnly) || other.manualUltOnly == _this.manualUltOnly)&&(identical(other.speedLocked, _this.speedLocked) || other.speedLocked == _this.speedLocked)&&(identical(other.zeusStartEnergy, _this.zeusStartEnergy) || other.zeusStartEnergy == _this.zeusStartEnergy)&&(identical(other.energyGainMult, _this.energyGainMult) || other.energyGainMult == _this.energyGainMult)&&(identical(other.reviveOffer, _this.reviveOffer) || other.reviveOffer == _this.reviveOffer));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ColdOpenRules;
  return Object.hash(runtimeType,_this.alliesInvulnerable,_this.autoUlt,_this.manualUltOnly,_this.speedLocked,_this.zeusStartEnergy,_this.energyGainMult,_this.reviveOffer);
}

@override
String toString() {
  final _this = this as ColdOpenRules;
  return 'ColdOpenRules(alliesInvulnerable: ${_this.alliesInvulnerable}, autoUlt: ${_this.autoUlt}, manualUltOnly: ${_this.manualUltOnly}, speedLocked: ${_this.speedLocked}, zeusStartEnergy: ${_this.zeusStartEnergy}, energyGainMult: ${_this.energyGainMult}, reviveOffer: ${_this.reviveOffer})';
}


}

/// @nodoc
abstract mixin class $ColdOpenRulesCopyWith<$Res>  {
  factory $ColdOpenRulesCopyWith(ColdOpenRules value, $Res Function(ColdOpenRules) _then) = _$ColdOpenRulesCopyWithImpl;
@useResult
$Res call({
 bool alliesInvulnerable, bool autoUlt, String manualUltOnly, num speedLocked, num zeusStartEnergy, double energyGainMult, bool reviveOffer
});




}
/// @nodoc
class _$ColdOpenRulesCopyWithImpl<$Res>
    implements $ColdOpenRulesCopyWith<$Res> {
  _$ColdOpenRulesCopyWithImpl(this._self, this._then);

  final ColdOpenRules _self;
  final $Res Function(ColdOpenRules) _then;

/// Create a copy of ColdOpenRules
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? alliesInvulnerable = null,Object? autoUlt = null,Object? manualUltOnly = null,Object? speedLocked = null,Object? zeusStartEnergy = null,Object? energyGainMult = null,Object? reviveOffer = null,}) {
  return _then(ColdOpenRules(
alliesInvulnerable: null == alliesInvulnerable ? _self.alliesInvulnerable : alliesInvulnerable // ignore: cast_nullable_to_non_nullable
as bool,autoUlt: null == autoUlt ? _self.autoUlt : autoUlt // ignore: cast_nullable_to_non_nullable
as bool,manualUltOnly: null == manualUltOnly ? _self.manualUltOnly : manualUltOnly // ignore: cast_nullable_to_non_nullable
as String,speedLocked: null == speedLocked ? _self.speedLocked : speedLocked // ignore: cast_nullable_to_non_nullable
as num,zeusStartEnergy: null == zeusStartEnergy ? _self.zeusStartEnergy : zeusStartEnergy // ignore: cast_nullable_to_non_nullable
as num,energyGainMult: null == energyGainMult ? _self.energyGainMult : energyGainMult // ignore: cast_nullable_to_non_nullable
as double,reviveOffer: null == reviveOffer ? _self.reviveOffer : reviveOffer // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ColdOpenRules].
extension ColdOpenRulesPatterns on ColdOpenRules {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ColdOpenRules value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ColdOpenRules() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ColdOpenRules value)  $default,){
final _that = this;
switch (_that) {
case _ColdOpenRules():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ColdOpenRules value)?  $default,){
final _that = this;
switch (_that) {
case _ColdOpenRules() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool alliesInvulnerable,  bool autoUlt,  String manualUltOnly,  num speedLocked,  num zeusStartEnergy,  double energyGainMult,  bool reviveOffer)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ColdOpenRules() when $default != null:
return $default(_that.alliesInvulnerable,_that.autoUlt,_that.manualUltOnly,_that.speedLocked,_that.zeusStartEnergy,_that.energyGainMult,_that.reviveOffer);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool alliesInvulnerable,  bool autoUlt,  String manualUltOnly,  num speedLocked,  num zeusStartEnergy,  double energyGainMult,  bool reviveOffer)  $default,) {final _that = this;
switch (_that) {
case _ColdOpenRules():
return $default(_that.alliesInvulnerable,_that.autoUlt,_that.manualUltOnly,_that.speedLocked,_that.zeusStartEnergy,_that.energyGainMult,_that.reviveOffer);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool alliesInvulnerable,  bool autoUlt,  String manualUltOnly,  num speedLocked,  num zeusStartEnergy,  double energyGainMult,  bool reviveOffer)?  $default,) {final _that = this;
switch (_that) {
case _ColdOpenRules() when $default != null:
return $default(_that.alliesInvulnerable,_that.autoUlt,_that.manualUltOnly,_that.speedLocked,_that.zeusStartEnergy,_that.energyGainMult,_that.reviveOffer);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ColdOpenRules implements ColdOpenRules {
  const _ColdOpenRules({required this.alliesInvulnerable, required this.autoUlt, required this.manualUltOnly, required this.speedLocked, required this.zeusStartEnergy, required this.energyGainMult, required this.reviveOffer});
  factory _ColdOpenRules.fromJson(Map<String, dynamic> json) => _$ColdOpenRulesFromJson(json);

@override final  bool alliesInvulnerable;
@override final  bool autoUlt;
@override final  String manualUltOnly;
@override final  num speedLocked;
@override final  num zeusStartEnergy;
@override final  double energyGainMult;
@override final  bool reviveOffer;

/// Create a copy of ColdOpenRules
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ColdOpenRulesCopyWith<_ColdOpenRules> get copyWith => __$ColdOpenRulesCopyWithImpl<_ColdOpenRules>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ColdOpenRulesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ColdOpenRules&&(identical(other.alliesInvulnerable, alliesInvulnerable) || other.alliesInvulnerable == alliesInvulnerable)&&(identical(other.autoUlt, autoUlt) || other.autoUlt == autoUlt)&&(identical(other.manualUltOnly, manualUltOnly) || other.manualUltOnly == manualUltOnly)&&(identical(other.speedLocked, speedLocked) || other.speedLocked == speedLocked)&&(identical(other.zeusStartEnergy, zeusStartEnergy) || other.zeusStartEnergy == zeusStartEnergy)&&(identical(other.energyGainMult, energyGainMult) || other.energyGainMult == energyGainMult)&&(identical(other.reviveOffer, reviveOffer) || other.reviveOffer == reviveOffer));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,alliesInvulnerable,autoUlt,manualUltOnly,speedLocked,zeusStartEnergy,energyGainMult,reviveOffer);
}

@override
String toString() {
    return 'ColdOpenRules(alliesInvulnerable: $alliesInvulnerable, autoUlt: $autoUlt, manualUltOnly: $manualUltOnly, speedLocked: $speedLocked, zeusStartEnergy: $zeusStartEnergy, energyGainMult: $energyGainMult, reviveOffer: $reviveOffer)';
}


}

/// @nodoc
abstract mixin class _$ColdOpenRulesCopyWith<$Res> implements $ColdOpenRulesCopyWith<$Res> {
  factory _$ColdOpenRulesCopyWith(_ColdOpenRules value, $Res Function(_ColdOpenRules) _then) = __$ColdOpenRulesCopyWithImpl;
@override @useResult
$Res call({
 bool alliesInvulnerable, bool autoUlt, String manualUltOnly, num speedLocked, num zeusStartEnergy, double energyGainMult, bool reviveOffer
});




}
/// @nodoc
class __$ColdOpenRulesCopyWithImpl<$Res>
    implements _$ColdOpenRulesCopyWith<$Res> {
  __$ColdOpenRulesCopyWithImpl(this._self, this._then);

  final _ColdOpenRules _self;
  final $Res Function(_ColdOpenRules) _then;

/// Create a copy of ColdOpenRules
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? alliesInvulnerable = null,Object? autoUlt = null,Object? manualUltOnly = null,Object? speedLocked = null,Object? zeusStartEnergy = null,Object? energyGainMult = null,Object? reviveOffer = null,}) {
  return _then(_ColdOpenRules(
alliesInvulnerable: null == alliesInvulnerable ? _self.alliesInvulnerable : alliesInvulnerable // ignore: cast_nullable_to_non_nullable
as bool,autoUlt: null == autoUlt ? _self.autoUlt : autoUlt // ignore: cast_nullable_to_non_nullable
as bool,manualUltOnly: null == manualUltOnly ? _self.manualUltOnly : manualUltOnly // ignore: cast_nullable_to_non_nullable
as String,speedLocked: null == speedLocked ? _self.speedLocked : speedLocked // ignore: cast_nullable_to_non_nullable
as num,zeusStartEnergy: null == zeusStartEnergy ? _self.zeusStartEnergy : zeusStartEnergy // ignore: cast_nullable_to_non_nullable
as num,energyGainMult: null == energyGainMult ? _self.energyGainMult : energyGainMult // ignore: cast_nullable_to_non_nullable
as double,reviveOffer: null == reviveOffer ? _self.reviveOffer : reviveOffer // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$UltPrompt {

 String get when; int get inWave; double get slowTo; bool get waitForTap; String get pointerOn; String get hintKey;
/// Create a copy of UltPrompt
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UltPromptCopyWith<UltPrompt> get copyWith => _$UltPromptCopyWithImpl<UltPrompt>(this as UltPrompt, _$identity);

  /// Serializes this UltPrompt to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UltPrompt;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UltPrompt&&(identical(other.when, _this.when) || other.when == _this.when)&&(identical(other.inWave, _this.inWave) || other.inWave == _this.inWave)&&(identical(other.slowTo, _this.slowTo) || other.slowTo == _this.slowTo)&&(identical(other.waitForTap, _this.waitForTap) || other.waitForTap == _this.waitForTap)&&(identical(other.pointerOn, _this.pointerOn) || other.pointerOn == _this.pointerOn)&&(identical(other.hintKey, _this.hintKey) || other.hintKey == _this.hintKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UltPrompt;
  return Object.hash(runtimeType,_this.when,_this.inWave,_this.slowTo,_this.waitForTap,_this.pointerOn,_this.hintKey);
}

@override
String toString() {
  final _this = this as UltPrompt;
  return 'UltPrompt(when: ${_this.when}, inWave: ${_this.inWave}, slowTo: ${_this.slowTo}, waitForTap: ${_this.waitForTap}, pointerOn: ${_this.pointerOn}, hintKey: ${_this.hintKey})';
}


}

/// @nodoc
abstract mixin class $UltPromptCopyWith<$Res>  {
  factory $UltPromptCopyWith(UltPrompt value, $Res Function(UltPrompt) _then) = _$UltPromptCopyWithImpl;
@useResult
$Res call({
 String when, int inWave, double slowTo, bool waitForTap, String pointerOn, String hintKey
});




}
/// @nodoc
class _$UltPromptCopyWithImpl<$Res>
    implements $UltPromptCopyWith<$Res> {
  _$UltPromptCopyWithImpl(this._self, this._then);

  final UltPrompt _self;
  final $Res Function(UltPrompt) _then;

/// Create a copy of UltPrompt
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? when = null,Object? inWave = null,Object? slowTo = null,Object? waitForTap = null,Object? pointerOn = null,Object? hintKey = null,}) {
  return _then(UltPrompt(
when: null == when ? _self.when : when // ignore: cast_nullable_to_non_nullable
as String,inWave: null == inWave ? _self.inWave : inWave // ignore: cast_nullable_to_non_nullable
as int,slowTo: null == slowTo ? _self.slowTo : slowTo // ignore: cast_nullable_to_non_nullable
as double,waitForTap: null == waitForTap ? _self.waitForTap : waitForTap // ignore: cast_nullable_to_non_nullable
as bool,pointerOn: null == pointerOn ? _self.pointerOn : pointerOn // ignore: cast_nullable_to_non_nullable
as String,hintKey: null == hintKey ? _self.hintKey : hintKey // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [UltPrompt].
extension UltPromptPatterns on UltPrompt {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UltPrompt value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UltPrompt() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UltPrompt value)  $default,){
final _that = this;
switch (_that) {
case _UltPrompt():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UltPrompt value)?  $default,){
final _that = this;
switch (_that) {
case _UltPrompt() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String when,  int inWave,  double slowTo,  bool waitForTap,  String pointerOn,  String hintKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UltPrompt() when $default != null:
return $default(_that.when,_that.inWave,_that.slowTo,_that.waitForTap,_that.pointerOn,_that.hintKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String when,  int inWave,  double slowTo,  bool waitForTap,  String pointerOn,  String hintKey)  $default,) {final _that = this;
switch (_that) {
case _UltPrompt():
return $default(_that.when,_that.inWave,_that.slowTo,_that.waitForTap,_that.pointerOn,_that.hintKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String when,  int inWave,  double slowTo,  bool waitForTap,  String pointerOn,  String hintKey)?  $default,) {final _that = this;
switch (_that) {
case _UltPrompt() when $default != null:
return $default(_that.when,_that.inWave,_that.slowTo,_that.waitForTap,_that.pointerOn,_that.hintKey);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UltPrompt implements UltPrompt {
  const _UltPrompt({required this.when, required this.inWave, required this.slowTo, required this.waitForTap, required this.pointerOn, required this.hintKey});
  factory _UltPrompt.fromJson(Map<String, dynamic> json) => _$UltPromptFromJson(json);

@override final  String when;
@override final  int inWave;
@override final  double slowTo;
@override final  bool waitForTap;
@override final  String pointerOn;
@override final  String hintKey;

/// Create a copy of UltPrompt
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UltPromptCopyWith<_UltPrompt> get copyWith => __$UltPromptCopyWithImpl<_UltPrompt>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UltPromptToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UltPrompt&&(identical(other.when, when) || other.when == when)&&(identical(other.inWave, inWave) || other.inWave == inWave)&&(identical(other.slowTo, slowTo) || other.slowTo == slowTo)&&(identical(other.waitForTap, waitForTap) || other.waitForTap == waitForTap)&&(identical(other.pointerOn, pointerOn) || other.pointerOn == pointerOn)&&(identical(other.hintKey, hintKey) || other.hintKey == hintKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,when,inWave,slowTo,waitForTap,pointerOn,hintKey);
}

@override
String toString() {
    return 'UltPrompt(when: $when, inWave: $inWave, slowTo: $slowTo, waitForTap: $waitForTap, pointerOn: $pointerOn, hintKey: $hintKey)';
}


}

/// @nodoc
abstract mixin class _$UltPromptCopyWith<$Res> implements $UltPromptCopyWith<$Res> {
  factory _$UltPromptCopyWith(_UltPrompt value, $Res Function(_UltPrompt) _then) = __$UltPromptCopyWithImpl;
@override @useResult
$Res call({
 String when, int inWave, double slowTo, bool waitForTap, String pointerOn, String hintKey
});




}
/// @nodoc
class __$UltPromptCopyWithImpl<$Res>
    implements _$UltPromptCopyWith<$Res> {
  __$UltPromptCopyWithImpl(this._self, this._then);

  final _UltPrompt _self;
  final $Res Function(_UltPrompt) _then;

/// Create a copy of UltPrompt
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? when = null,Object? inWave = null,Object? slowTo = null,Object? waitForTap = null,Object? pointerOn = null,Object? hintKey = null,}) {
  return _then(_UltPrompt(
when: null == when ? _self.when : when // ignore: cast_nullable_to_non_nullable
as String,inWave: null == inWave ? _self.inWave : inWave // ignore: cast_nullable_to_non_nullable
as int,slowTo: null == slowTo ? _self.slowTo : slowTo // ignore: cast_nullable_to_non_nullable
as double,waitForTap: null == waitForTap ? _self.waitForTap : waitForTap // ignore: cast_nullable_to_non_nullable
as bool,pointerOn: null == pointerOn ? _self.pointerOn : pointerOn // ignore: cast_nullable_to_non_nullable
as String,hintKey: null == hintKey ? _self.hintKey : hintKey // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$InfiniteRules {

 Map<int, InfiniteChapter> get perChapter;/// Wave range (`1-19`, `20-99`, `100+`) → enemy count.
 Map<String, int> get waveSize; EliteChance get eliteChance; BossWave get bossWave; String get seedRule; String get placement;
/// Create a copy of InfiniteRules
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InfiniteRulesCopyWith<InfiniteRules> get copyWith => _$InfiniteRulesCopyWithImpl<InfiniteRules>(this as InfiniteRules, _$identity);

  /// Serializes this InfiniteRules to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InfiniteRules;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InfiniteRules&&const DeepCollectionEquality().equals(other.perChapter, _this.perChapter)&&const DeepCollectionEquality().equals(other.waveSize, _this.waveSize)&&(identical(other.eliteChance, _this.eliteChance) || other.eliteChance == _this.eliteChance)&&(identical(other.bossWave, _this.bossWave) || other.bossWave == _this.bossWave)&&(identical(other.seedRule, _this.seedRule) || other.seedRule == _this.seedRule)&&(identical(other.placement, _this.placement) || other.placement == _this.placement));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InfiniteRules;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.perChapter),const DeepCollectionEquality().hash(_this.waveSize),_this.eliteChance,_this.bossWave,_this.seedRule,_this.placement);
}

@override
String toString() {
  final _this = this as InfiniteRules;
  return 'InfiniteRules(perChapter: ${_this.perChapter}, waveSize: ${_this.waveSize}, eliteChance: ${_this.eliteChance}, bossWave: ${_this.bossWave}, seedRule: ${_this.seedRule}, placement: ${_this.placement})';
}


}

/// @nodoc
abstract mixin class $InfiniteRulesCopyWith<$Res>  {
  factory $InfiniteRulesCopyWith(InfiniteRules value, $Res Function(InfiniteRules) _then) = _$InfiniteRulesCopyWithImpl;
@useResult
$Res call({
 Map<int, InfiniteChapter> perChapter, Map<String, int> waveSize, EliteChance eliteChance, BossWave bossWave, String seedRule, String placement
});


$EliteChanceCopyWith<$Res> get eliteChance;$BossWaveCopyWith<$Res> get bossWave;

}
/// @nodoc
class _$InfiniteRulesCopyWithImpl<$Res>
    implements $InfiniteRulesCopyWith<$Res> {
  _$InfiniteRulesCopyWithImpl(this._self, this._then);

  final InfiniteRules _self;
  final $Res Function(InfiniteRules) _then;

/// Create a copy of InfiniteRules
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? perChapter = null,Object? waveSize = null,Object? eliteChance = null,Object? bossWave = null,Object? seedRule = null,Object? placement = null,}) {
  return _then(InfiniteRules(
perChapter: null == perChapter ? _self.perChapter : perChapter // ignore: cast_nullable_to_non_nullable
as Map<int, InfiniteChapter>,waveSize: null == waveSize ? _self.waveSize : waveSize // ignore: cast_nullable_to_non_nullable
as Map<String, int>,eliteChance: null == eliteChance ? _self.eliteChance : eliteChance // ignore: cast_nullable_to_non_nullable
as EliteChance,bossWave: null == bossWave ? _self.bossWave : bossWave // ignore: cast_nullable_to_non_nullable
as BossWave,seedRule: null == seedRule ? _self.seedRule : seedRule // ignore: cast_nullable_to_non_nullable
as String,placement: null == placement ? _self.placement : placement // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of InfiniteRules
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EliteChanceCopyWith<$Res> get eliteChance {
  
  return $EliteChanceCopyWith<$Res>(_self.eliteChance, (value) {
    return _then(_self.copyWith(eliteChance: value));
  });
}/// Create a copy of InfiniteRules
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BossWaveCopyWith<$Res> get bossWave {
  
  return $BossWaveCopyWith<$Res>(_self.bossWave, (value) {
    return _then(_self.copyWith(bossWave: value));
  });
}
}


/// Adds pattern-matching-related methods to [InfiniteRules].
extension InfiniteRulesPatterns on InfiniteRules {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InfiniteRules value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InfiniteRules() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InfiniteRules value)  $default,){
final _that = this;
switch (_that) {
case _InfiniteRules():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InfiniteRules value)?  $default,){
final _that = this;
switch (_that) {
case _InfiniteRules() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<int, InfiniteChapter> perChapter,  Map<String, int> waveSize,  EliteChance eliteChance,  BossWave bossWave,  String seedRule,  String placement)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InfiniteRules() when $default != null:
return $default(_that.perChapter,_that.waveSize,_that.eliteChance,_that.bossWave,_that.seedRule,_that.placement);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<int, InfiniteChapter> perChapter,  Map<String, int> waveSize,  EliteChance eliteChance,  BossWave bossWave,  String seedRule,  String placement)  $default,) {final _that = this;
switch (_that) {
case _InfiniteRules():
return $default(_that.perChapter,_that.waveSize,_that.eliteChance,_that.bossWave,_that.seedRule,_that.placement);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<int, InfiniteChapter> perChapter,  Map<String, int> waveSize,  EliteChance eliteChance,  BossWave bossWave,  String seedRule,  String placement)?  $default,) {final _that = this;
switch (_that) {
case _InfiniteRules() when $default != null:
return $default(_that.perChapter,_that.waveSize,_that.eliteChance,_that.bossWave,_that.seedRule,_that.placement);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InfiniteRules implements InfiniteRules {
  const _InfiniteRules({required  Map<int, InfiniteChapter> perChapter, required  Map<String, int> waveSize, required this.eliteChance, required this.bossWave, required this.seedRule, required this.placement}): _perChapter = perChapter,_waveSize = waveSize;
  factory _InfiniteRules.fromJson(Map<String, dynamic> json) => _$InfiniteRulesFromJson(json);

 final  Map<int, InfiniteChapter> _perChapter;
@override Map<int, InfiniteChapter> get perChapter {
  if (_perChapter is EqualUnmodifiableMapView) return _perChapter;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_perChapter);
}

/// Wave range (`1-19`, `20-99`, `100+`) → enemy count.
 final  Map<String, int> _waveSize;
/// Wave range (`1-19`, `20-99`, `100+`) → enemy count.
@override Map<String, int> get waveSize {
  if (_waveSize is EqualUnmodifiableMapView) return _waveSize;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_waveSize);
}

@override final  EliteChance eliteChance;
@override final  BossWave bossWave;
@override final  String seedRule;
@override final  String placement;

/// Create a copy of InfiniteRules
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InfiniteRulesCopyWith<_InfiniteRules> get copyWith => __$InfiniteRulesCopyWithImpl<_InfiniteRules>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InfiniteRulesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InfiniteRules&&const DeepCollectionEquality().equals(other.perChapter, _perChapter)&&const DeepCollectionEquality().equals(other.waveSize, _waveSize)&&(identical(other.eliteChance, eliteChance) || other.eliteChance == eliteChance)&&(identical(other.bossWave, bossWave) || other.bossWave == bossWave)&&(identical(other.seedRule, seedRule) || other.seedRule == seedRule)&&(identical(other.placement, placement) || other.placement == placement));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_perChapter),const DeepCollectionEquality().hash(_waveSize),eliteChance,bossWave,seedRule,placement);
}

@override
String toString() {
    return 'InfiniteRules(perChapter: $perChapter, waveSize: $waveSize, eliteChance: $eliteChance, bossWave: $bossWave, seedRule: $seedRule, placement: $placement)';
}


}

/// @nodoc
abstract mixin class _$InfiniteRulesCopyWith<$Res> implements $InfiniteRulesCopyWith<$Res> {
  factory _$InfiniteRulesCopyWith(_InfiniteRules value, $Res Function(_InfiniteRules) _then) = __$InfiniteRulesCopyWithImpl;
@override @useResult
$Res call({
 Map<int, InfiniteChapter> perChapter, Map<String, int> waveSize, EliteChance eliteChance, BossWave bossWave, String seedRule, String placement
});


@override $EliteChanceCopyWith<$Res> get eliteChance;@override $BossWaveCopyWith<$Res> get bossWave;

}
/// @nodoc
class __$InfiniteRulesCopyWithImpl<$Res>
    implements _$InfiniteRulesCopyWith<$Res> {
  __$InfiniteRulesCopyWithImpl(this._self, this._then);

  final _InfiniteRules _self;
  final $Res Function(_InfiniteRules) _then;

/// Create a copy of InfiniteRules
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? perChapter = null,Object? waveSize = null,Object? eliteChance = null,Object? bossWave = null,Object? seedRule = null,Object? placement = null,}) {
  return _then(_InfiniteRules(
perChapter: null == perChapter ? _self._perChapter : perChapter // ignore: cast_nullable_to_non_nullable
as Map<int, InfiniteChapter>,waveSize: null == waveSize ? _self._waveSize : waveSize // ignore: cast_nullable_to_non_nullable
as Map<String, int>,eliteChance: null == eliteChance ? _self.eliteChance : eliteChance // ignore: cast_nullable_to_non_nullable
as EliteChance,bossWave: null == bossWave ? _self.bossWave : bossWave // ignore: cast_nullable_to_non_nullable
as BossWave,seedRule: null == seedRule ? _self.seedRule : seedRule // ignore: cast_nullable_to_non_nullable
as String,placement: null == placement ? _self.placement : placement // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of InfiniteRules
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EliteChanceCopyWith<$Res> get eliteChance {
  
  return $EliteChanceCopyWith<$Res>(_self.eliteChance, (value) {
    return _then(_self.copyWith(eliteChance: value));
  });
}/// Create a copy of InfiniteRules
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BossWaveCopyWith<$Res> get bossWave {
  
  return $BossWaveCopyWith<$Res>(_self.bossWave, (value) {
    return _then(_self.copyWith(bossWave: value));
  });
}
}


/// @nodoc
mixin _$InfiniteChapter {

 List<String> get enemies; num get dStart; double get dPerWave; int get bossEvery; List<String> get bossPool; List<String> get bg;
/// Create a copy of InfiniteChapter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InfiniteChapterCopyWith<InfiniteChapter> get copyWith => _$InfiniteChapterCopyWithImpl<InfiniteChapter>(this as InfiniteChapter, _$identity);

  /// Serializes this InfiniteChapter to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InfiniteChapter;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InfiniteChapter&&const DeepCollectionEquality().equals(other.enemies, _this.enemies)&&(identical(other.dStart, _this.dStart) || other.dStart == _this.dStart)&&(identical(other.dPerWave, _this.dPerWave) || other.dPerWave == _this.dPerWave)&&(identical(other.bossEvery, _this.bossEvery) || other.bossEvery == _this.bossEvery)&&const DeepCollectionEquality().equals(other.bossPool, _this.bossPool)&&const DeepCollectionEquality().equals(other.bg, _this.bg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InfiniteChapter;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.enemies),_this.dStart,_this.dPerWave,_this.bossEvery,const DeepCollectionEquality().hash(_this.bossPool),const DeepCollectionEquality().hash(_this.bg));
}

@override
String toString() {
  final _this = this as InfiniteChapter;
  return 'InfiniteChapter(enemies: ${_this.enemies}, dStart: ${_this.dStart}, dPerWave: ${_this.dPerWave}, bossEvery: ${_this.bossEvery}, bossPool: ${_this.bossPool}, bg: ${_this.bg})';
}


}

/// @nodoc
abstract mixin class $InfiniteChapterCopyWith<$Res>  {
  factory $InfiniteChapterCopyWith(InfiniteChapter value, $Res Function(InfiniteChapter) _then) = _$InfiniteChapterCopyWithImpl;
@useResult
$Res call({
 List<String> enemies, num dStart, double dPerWave, int bossEvery, List<String> bossPool, List<String> bg
});




}
/// @nodoc
class _$InfiniteChapterCopyWithImpl<$Res>
    implements $InfiniteChapterCopyWith<$Res> {
  _$InfiniteChapterCopyWithImpl(this._self, this._then);

  final InfiniteChapter _self;
  final $Res Function(InfiniteChapter) _then;

/// Create a copy of InfiniteChapter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enemies = null,Object? dStart = null,Object? dPerWave = null,Object? bossEvery = null,Object? bossPool = null,Object? bg = null,}) {
  return _then(InfiniteChapter(
enemies: null == enemies ? _self.enemies : enemies // ignore: cast_nullable_to_non_nullable
as List<String>,dStart: null == dStart ? _self.dStart : dStart // ignore: cast_nullable_to_non_nullable
as num,dPerWave: null == dPerWave ? _self.dPerWave : dPerWave // ignore: cast_nullable_to_non_nullable
as double,bossEvery: null == bossEvery ? _self.bossEvery : bossEvery // ignore: cast_nullable_to_non_nullable
as int,bossPool: null == bossPool ? _self.bossPool : bossPool // ignore: cast_nullable_to_non_nullable
as List<String>,bg: null == bg ? _self.bg : bg // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [InfiniteChapter].
extension InfiniteChapterPatterns on InfiniteChapter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InfiniteChapter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InfiniteChapter() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InfiniteChapter value)  $default,){
final _that = this;
switch (_that) {
case _InfiniteChapter():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InfiniteChapter value)?  $default,){
final _that = this;
switch (_that) {
case _InfiniteChapter() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> enemies,  num dStart,  double dPerWave,  int bossEvery,  List<String> bossPool,  List<String> bg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InfiniteChapter() when $default != null:
return $default(_that.enemies,_that.dStart,_that.dPerWave,_that.bossEvery,_that.bossPool,_that.bg);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> enemies,  num dStart,  double dPerWave,  int bossEvery,  List<String> bossPool,  List<String> bg)  $default,) {final _that = this;
switch (_that) {
case _InfiniteChapter():
return $default(_that.enemies,_that.dStart,_that.dPerWave,_that.bossEvery,_that.bossPool,_that.bg);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> enemies,  num dStart,  double dPerWave,  int bossEvery,  List<String> bossPool,  List<String> bg)?  $default,) {final _that = this;
switch (_that) {
case _InfiniteChapter() when $default != null:
return $default(_that.enemies,_that.dStart,_that.dPerWave,_that.bossEvery,_that.bossPool,_that.bg);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InfiniteChapter implements InfiniteChapter {
  const _InfiniteChapter({required  List<String> enemies, required this.dStart, required this.dPerWave, required this.bossEvery, required  List<String> bossPool, required  List<String> bg}): _enemies = enemies,_bossPool = bossPool,_bg = bg;
  factory _InfiniteChapter.fromJson(Map<String, dynamic> json) => _$InfiniteChapterFromJson(json);

 final  List<String> _enemies;
@override List<String> get enemies {
  if (_enemies is EqualUnmodifiableListView) return _enemies;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_enemies);
}

@override final  num dStart;
@override final  double dPerWave;
@override final  int bossEvery;
 final  List<String> _bossPool;
@override List<String> get bossPool {
  if (_bossPool is EqualUnmodifiableListView) return _bossPool;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bossPool);
}

 final  List<String> _bg;
@override List<String> get bg {
  if (_bg is EqualUnmodifiableListView) return _bg;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bg);
}


/// Create a copy of InfiniteChapter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InfiniteChapterCopyWith<_InfiniteChapter> get copyWith => __$InfiniteChapterCopyWithImpl<_InfiniteChapter>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InfiniteChapterToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InfiniteChapter&&const DeepCollectionEquality().equals(other.enemies, _enemies)&&(identical(other.dStart, dStart) || other.dStart == dStart)&&(identical(other.dPerWave, dPerWave) || other.dPerWave == dPerWave)&&(identical(other.bossEvery, bossEvery) || other.bossEvery == bossEvery)&&const DeepCollectionEquality().equals(other.bossPool, _bossPool)&&const DeepCollectionEquality().equals(other.bg, _bg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_enemies),dStart,dPerWave,bossEvery,const DeepCollectionEquality().hash(_bossPool),const DeepCollectionEquality().hash(_bg));
}

@override
String toString() {
    return 'InfiniteChapter(enemies: $enemies, dStart: $dStart, dPerWave: $dPerWave, bossEvery: $bossEvery, bossPool: $bossPool, bg: $bg)';
}


}

/// @nodoc
abstract mixin class _$InfiniteChapterCopyWith<$Res> implements $InfiniteChapterCopyWith<$Res> {
  factory _$InfiniteChapterCopyWith(_InfiniteChapter value, $Res Function(_InfiniteChapter) _then) = __$InfiniteChapterCopyWithImpl;
@override @useResult
$Res call({
 List<String> enemies, num dStart, double dPerWave, int bossEvery, List<String> bossPool, List<String> bg
});




}
/// @nodoc
class __$InfiniteChapterCopyWithImpl<$Res>
    implements _$InfiniteChapterCopyWith<$Res> {
  __$InfiniteChapterCopyWithImpl(this._self, this._then);

  final _InfiniteChapter _self;
  final $Res Function(_InfiniteChapter) _then;

/// Create a copy of InfiniteChapter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enemies = null,Object? dStart = null,Object? dPerWave = null,Object? bossEvery = null,Object? bossPool = null,Object? bg = null,}) {
  return _then(_InfiniteChapter(
enemies: null == enemies ? _self._enemies : enemies // ignore: cast_nullable_to_non_nullable
as List<String>,dStart: null == dStart ? _self.dStart : dStart // ignore: cast_nullable_to_non_nullable
as num,dPerWave: null == dPerWave ? _self.dPerWave : dPerWave // ignore: cast_nullable_to_non_nullable
as double,bossEvery: null == bossEvery ? _self.bossEvery : bossEvery // ignore: cast_nullable_to_non_nullable
as int,bossPool: null == bossPool ? _self._bossPool : bossPool // ignore: cast_nullable_to_non_nullable
as List<String>,bg: null == bg ? _self._bg : bg // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$EliteChance {

 int get fromWave; double get chance;
/// Create a copy of EliteChance
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EliteChanceCopyWith<EliteChance> get copyWith => _$EliteChanceCopyWithImpl<EliteChance>(this as EliteChance, _$identity);

  /// Serializes this EliteChance to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EliteChance;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EliteChance&&(identical(other.fromWave, _this.fromWave) || other.fromWave == _this.fromWave)&&(identical(other.chance, _this.chance) || other.chance == _this.chance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EliteChance;
  return Object.hash(runtimeType,_this.fromWave,_this.chance);
}

@override
String toString() {
  final _this = this as EliteChance;
  return 'EliteChance(fromWave: ${_this.fromWave}, chance: ${_this.chance})';
}


}

/// @nodoc
abstract mixin class $EliteChanceCopyWith<$Res>  {
  factory $EliteChanceCopyWith(EliteChance value, $Res Function(EliteChance) _then) = _$EliteChanceCopyWithImpl;
@useResult
$Res call({
 int fromWave, double chance
});




}
/// @nodoc
class _$EliteChanceCopyWithImpl<$Res>
    implements $EliteChanceCopyWith<$Res> {
  _$EliteChanceCopyWithImpl(this._self, this._then);

  final EliteChance _self;
  final $Res Function(EliteChance) _then;

/// Create a copy of EliteChance
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fromWave = null,Object? chance = null,}) {
  return _then(EliteChance(
fromWave: null == fromWave ? _self.fromWave : fromWave // ignore: cast_nullable_to_non_nullable
as int,chance: null == chance ? _self.chance : chance // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [EliteChance].
extension EliteChancePatterns on EliteChance {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EliteChance value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EliteChance() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EliteChance value)  $default,){
final _that = this;
switch (_that) {
case _EliteChance():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EliteChance value)?  $default,){
final _that = this;
switch (_that) {
case _EliteChance() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int fromWave,  double chance)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EliteChance() when $default != null:
return $default(_that.fromWave,_that.chance);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int fromWave,  double chance)  $default,) {final _that = this;
switch (_that) {
case _EliteChance():
return $default(_that.fromWave,_that.chance);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int fromWave,  double chance)?  $default,) {final _that = this;
switch (_that) {
case _EliteChance() when $default != null:
return $default(_that.fromWave,_that.chance);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EliteChance implements EliteChance {
  const _EliteChance({required this.fromWave, required this.chance});
  factory _EliteChance.fromJson(Map<String, dynamic> json) => _$EliteChanceFromJson(json);

@override final  int fromWave;
@override final  double chance;

/// Create a copy of EliteChance
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EliteChanceCopyWith<_EliteChance> get copyWith => __$EliteChanceCopyWithImpl<_EliteChance>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EliteChanceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EliteChance&&(identical(other.fromWave, fromWave) || other.fromWave == fromWave)&&(identical(other.chance, chance) || other.chance == chance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,fromWave,chance);
}

@override
String toString() {
    return 'EliteChance(fromWave: $fromWave, chance: $chance)';
}


}

/// @nodoc
abstract mixin class _$EliteChanceCopyWith<$Res> implements $EliteChanceCopyWith<$Res> {
  factory _$EliteChanceCopyWith(_EliteChance value, $Res Function(_EliteChance) _then) = __$EliteChanceCopyWithImpl;
@override @useResult
$Res call({
 int fromWave, double chance
});




}
/// @nodoc
class __$EliteChanceCopyWithImpl<$Res>
    implements _$EliteChanceCopyWith<$Res> {
  __$EliteChanceCopyWithImpl(this._self, this._then);

  final _EliteChance _self;
  final $Res Function(_EliteChance) _then;

/// Create a copy of EliteChance
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fromWave = null,Object? chance = null,}) {
  return _then(_EliteChance(
fromWave: null == fromWave ? _self.fromWave : fromWave // ignore: cast_nullable_to_non_nullable
as int,chance: null == chance ? _self.chance : chance // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$BossWave {

 double get bossHpMult; int get adds;
/// Create a copy of BossWave
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BossWaveCopyWith<BossWave> get copyWith => _$BossWaveCopyWithImpl<BossWave>(this as BossWave, _$identity);

  /// Serializes this BossWave to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BossWave;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BossWave&&(identical(other.bossHpMult, _this.bossHpMult) || other.bossHpMult == _this.bossHpMult)&&(identical(other.adds, _this.adds) || other.adds == _this.adds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BossWave;
  return Object.hash(runtimeType,_this.bossHpMult,_this.adds);
}

@override
String toString() {
  final _this = this as BossWave;
  return 'BossWave(bossHpMult: ${_this.bossHpMult}, adds: ${_this.adds})';
}


}

/// @nodoc
abstract mixin class $BossWaveCopyWith<$Res>  {
  factory $BossWaveCopyWith(BossWave value, $Res Function(BossWave) _then) = _$BossWaveCopyWithImpl;
@useResult
$Res call({
 double bossHpMult, int adds
});




}
/// @nodoc
class _$BossWaveCopyWithImpl<$Res>
    implements $BossWaveCopyWith<$Res> {
  _$BossWaveCopyWithImpl(this._self, this._then);

  final BossWave _self;
  final $Res Function(BossWave) _then;

/// Create a copy of BossWave
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bossHpMult = null,Object? adds = null,}) {
  return _then(BossWave(
bossHpMult: null == bossHpMult ? _self.bossHpMult : bossHpMult // ignore: cast_nullable_to_non_nullable
as double,adds: null == adds ? _self.adds : adds // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [BossWave].
extension BossWavePatterns on BossWave {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BossWave value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BossWave() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BossWave value)  $default,){
final _that = this;
switch (_that) {
case _BossWave():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BossWave value)?  $default,){
final _that = this;
switch (_that) {
case _BossWave() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double bossHpMult,  int adds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BossWave() when $default != null:
return $default(_that.bossHpMult,_that.adds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double bossHpMult,  int adds)  $default,) {final _that = this;
switch (_that) {
case _BossWave():
return $default(_that.bossHpMult,_that.adds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double bossHpMult,  int adds)?  $default,) {final _that = this;
switch (_that) {
case _BossWave() when $default != null:
return $default(_that.bossHpMult,_that.adds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BossWave implements BossWave {
  const _BossWave({required this.bossHpMult, required this.adds});
  factory _BossWave.fromJson(Map<String, dynamic> json) => _$BossWaveFromJson(json);

@override final  double bossHpMult;
@override final  int adds;

/// Create a copy of BossWave
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BossWaveCopyWith<_BossWave> get copyWith => __$BossWaveCopyWithImpl<_BossWave>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BossWaveToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BossWave&&(identical(other.bossHpMult, bossHpMult) || other.bossHpMult == bossHpMult)&&(identical(other.adds, adds) || other.adds == adds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,bossHpMult,adds);
}

@override
String toString() {
    return 'BossWave(bossHpMult: $bossHpMult, adds: $adds)';
}


}

/// @nodoc
abstract mixin class _$BossWaveCopyWith<$Res> implements $BossWaveCopyWith<$Res> {
  factory _$BossWaveCopyWith(_BossWave value, $Res Function(_BossWave) _then) = __$BossWaveCopyWithImpl;
@override @useResult
$Res call({
 double bossHpMult, int adds
});




}
/// @nodoc
class __$BossWaveCopyWithImpl<$Res>
    implements _$BossWaveCopyWith<$Res> {
  __$BossWaveCopyWithImpl(this._self, this._then);

  final _BossWave _self;
  final $Res Function(_BossWave) _then;

/// Create a copy of BossWave
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bossHpMult = null,Object? adds = null,}) {
  return _then(_BossWave(
bossHpMult: null == bossHpMult ? _self.bossHpMult : bossHpMult // ignore: cast_nullable_to_non_nullable
as double,adds: null == adds ? _self.adds : adds // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$RecommendedPower {

 Map<int, double> get perChapterBase; double get growth; bool get fitted;
/// Create a copy of RecommendedPower
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecommendedPowerCopyWith<RecommendedPower> get copyWith => _$RecommendedPowerCopyWithImpl<RecommendedPower>(this as RecommendedPower, _$identity);

  /// Serializes this RecommendedPower to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RecommendedPower;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecommendedPower&&const DeepCollectionEquality().equals(other.perChapterBase, _this.perChapterBase)&&(identical(other.growth, _this.growth) || other.growth == _this.growth)&&(identical(other.fitted, _this.fitted) || other.fitted == _this.fitted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RecommendedPower;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.perChapterBase),_this.growth,_this.fitted);
}

@override
String toString() {
  final _this = this as RecommendedPower;
  return 'RecommendedPower(perChapterBase: ${_this.perChapterBase}, growth: ${_this.growth}, fitted: ${_this.fitted})';
}


}

/// @nodoc
abstract mixin class $RecommendedPowerCopyWith<$Res>  {
  factory $RecommendedPowerCopyWith(RecommendedPower value, $Res Function(RecommendedPower) _then) = _$RecommendedPowerCopyWithImpl;
@useResult
$Res call({
 Map<int, double> perChapterBase, double growth, bool fitted
});




}
/// @nodoc
class _$RecommendedPowerCopyWithImpl<$Res>
    implements $RecommendedPowerCopyWith<$Res> {
  _$RecommendedPowerCopyWithImpl(this._self, this._then);

  final RecommendedPower _self;
  final $Res Function(RecommendedPower) _then;

/// Create a copy of RecommendedPower
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? perChapterBase = null,Object? growth = null,Object? fitted = null,}) {
  return _then(RecommendedPower(
perChapterBase: null == perChapterBase ? _self.perChapterBase : perChapterBase // ignore: cast_nullable_to_non_nullable
as Map<int, double>,growth: null == growth ? _self.growth : growth // ignore: cast_nullable_to_non_nullable
as double,fitted: null == fitted ? _self.fitted : fitted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [RecommendedPower].
extension RecommendedPowerPatterns on RecommendedPower {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecommendedPower value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecommendedPower() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecommendedPower value)  $default,){
final _that = this;
switch (_that) {
case _RecommendedPower():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecommendedPower value)?  $default,){
final _that = this;
switch (_that) {
case _RecommendedPower() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<int, double> perChapterBase,  double growth,  bool fitted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecommendedPower() when $default != null:
return $default(_that.perChapterBase,_that.growth,_that.fitted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<int, double> perChapterBase,  double growth,  bool fitted)  $default,) {final _that = this;
switch (_that) {
case _RecommendedPower():
return $default(_that.perChapterBase,_that.growth,_that.fitted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<int, double> perChapterBase,  double growth,  bool fitted)?  $default,) {final _that = this;
switch (_that) {
case _RecommendedPower() when $default != null:
return $default(_that.perChapterBase,_that.growth,_that.fitted);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RecommendedPower implements RecommendedPower {
  const _RecommendedPower({required  Map<int, double> perChapterBase, required this.growth, required this.fitted}): _perChapterBase = perChapterBase;
  factory _RecommendedPower.fromJson(Map<String, dynamic> json) => _$RecommendedPowerFromJson(json);

 final  Map<int, double> _perChapterBase;
@override Map<int, double> get perChapterBase {
  if (_perChapterBase is EqualUnmodifiableMapView) return _perChapterBase;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_perChapterBase);
}

@override final  double growth;
@override final  bool fitted;

/// Create a copy of RecommendedPower
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecommendedPowerCopyWith<_RecommendedPower> get copyWith => __$RecommendedPowerCopyWithImpl<_RecommendedPower>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecommendedPowerToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecommendedPower&&const DeepCollectionEquality().equals(other.perChapterBase, _perChapterBase)&&(identical(other.growth, growth) || other.growth == growth)&&(identical(other.fitted, fitted) || other.fitted == fitted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_perChapterBase),growth,fitted);
}

@override
String toString() {
    return 'RecommendedPower(perChapterBase: $perChapterBase, growth: $growth, fitted: $fitted)';
}


}

/// @nodoc
abstract mixin class _$RecommendedPowerCopyWith<$Res> implements $RecommendedPowerCopyWith<$Res> {
  factory _$RecommendedPowerCopyWith(_RecommendedPower value, $Res Function(_RecommendedPower) _then) = __$RecommendedPowerCopyWithImpl;
@override @useResult
$Res call({
 Map<int, double> perChapterBase, double growth, bool fitted
});




}
/// @nodoc
class __$RecommendedPowerCopyWithImpl<$Res>
    implements _$RecommendedPowerCopyWith<$Res> {
  __$RecommendedPowerCopyWithImpl(this._self, this._then);

  final _RecommendedPower _self;
  final $Res Function(_RecommendedPower) _then;

/// Create a copy of RecommendedPower
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? perChapterBase = null,Object? growth = null,Object? fitted = null,}) {
  return _then(_RecommendedPower(
perChapterBase: null == perChapterBase ? _self._perChapterBase : perChapterBase // ignore: cast_nullable_to_non_nullable
as Map<int, double>,growth: null == growth ? _self.growth : growth // ignore: cast_nullable_to_non_nullable
as double,fitted: null == fitted ? _self.fitted : fitted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$WavesFile {

@JsonKey(name: r'$schema') String get schema; String get dataVersion; String get source; List<StoryAct> get acts; String get generator;
/// Create a copy of WavesFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WavesFileCopyWith<WavesFile> get copyWith => _$WavesFileCopyWithImpl<WavesFile>(this as WavesFile, _$identity);

  /// Serializes this WavesFile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WavesFile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WavesFile&&(identical(other.schema, _this.schema) || other.schema == _this.schema)&&(identical(other.dataVersion, _this.dataVersion) || other.dataVersion == _this.dataVersion)&&(identical(other.source, _this.source) || other.source == _this.source)&&const DeepCollectionEquality().equals(other.acts, _this.acts)&&(identical(other.generator, _this.generator) || other.generator == _this.generator));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WavesFile;
  return Object.hash(runtimeType,_this.schema,_this.dataVersion,_this.source,const DeepCollectionEquality().hash(_this.acts),_this.generator);
}

@override
String toString() {
  final _this = this as WavesFile;
  return 'WavesFile(schema: ${_this.schema}, dataVersion: ${_this.dataVersion}, source: ${_this.source}, acts: ${_this.acts}, generator: ${_this.generator})';
}


}

/// @nodoc
abstract mixin class $WavesFileCopyWith<$Res>  {
  factory $WavesFileCopyWith(WavesFile value, $Res Function(WavesFile) _then) = _$WavesFileCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: r'$schema') String schema, String dataVersion, String source, List<StoryAct> acts, String generator
});




}
/// @nodoc
class _$WavesFileCopyWithImpl<$Res>
    implements $WavesFileCopyWith<$Res> {
  _$WavesFileCopyWithImpl(this._self, this._then);

  final WavesFile _self;
  final $Res Function(WavesFile) _then;

/// Create a copy of WavesFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schema = null,Object? dataVersion = null,Object? source = null,Object? acts = null,Object? generator = null,}) {
  return _then(WavesFile(
schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,dataVersion: null == dataVersion ? _self.dataVersion : dataVersion // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,acts: null == acts ? _self.acts : acts // ignore: cast_nullable_to_non_nullable
as List<StoryAct>,generator: null == generator ? _self.generator : generator // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WavesFile].
extension WavesFilePatterns on WavesFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WavesFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WavesFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WavesFile value)  $default,){
final _that = this;
switch (_that) {
case _WavesFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WavesFile value)?  $default,){
final _that = this;
switch (_that) {
case _WavesFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  List<StoryAct> acts,  String generator)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WavesFile() when $default != null:
return $default(_that.schema,_that.dataVersion,_that.source,_that.acts,_that.generator);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  List<StoryAct> acts,  String generator)  $default,) {final _that = this;
switch (_that) {
case _WavesFile():
return $default(_that.schema,_that.dataVersion,_that.source,_that.acts,_that.generator);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  List<StoryAct> acts,  String generator)?  $default,) {final _that = this;
switch (_that) {
case _WavesFile() when $default != null:
return $default(_that.schema,_that.dataVersion,_that.source,_that.acts,_that.generator);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WavesFile implements WavesFile {
  const _WavesFile({@JsonKey(name: r'$schema') required this.schema, required this.dataVersion, required this.source, required  List<StoryAct> acts, required this.generator}): _acts = acts;
  factory _WavesFile.fromJson(Map<String, dynamic> json) => _$WavesFileFromJson(json);

@override@JsonKey(name: r'$schema') final  String schema;
@override final  String dataVersion;
@override final  String source;
 final  List<StoryAct> _acts;
@override List<StoryAct> get acts {
  if (_acts is EqualUnmodifiableListView) return _acts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_acts);
}

@override final  String generator;

/// Create a copy of WavesFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WavesFileCopyWith<_WavesFile> get copyWith => __$WavesFileCopyWithImpl<_WavesFile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WavesFileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WavesFile&&(identical(other.schema, schema) || other.schema == schema)&&(identical(other.dataVersion, dataVersion) || other.dataVersion == dataVersion)&&(identical(other.source, source) || other.source == source)&&const DeepCollectionEquality().equals(other.acts, _acts)&&(identical(other.generator, generator) || other.generator == generator));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,schema,dataVersion,source,const DeepCollectionEquality().hash(_acts),generator);
}

@override
String toString() {
    return 'WavesFile(schema: $schema, dataVersion: $dataVersion, source: $source, acts: $acts, generator: $generator)';
}


}

/// @nodoc
abstract mixin class _$WavesFileCopyWith<$Res> implements $WavesFileCopyWith<$Res> {
  factory _$WavesFileCopyWith(_WavesFile value, $Res Function(_WavesFile) _then) = __$WavesFileCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: r'$schema') String schema, String dataVersion, String source, List<StoryAct> acts, String generator
});




}
/// @nodoc
class __$WavesFileCopyWithImpl<$Res>
    implements _$WavesFileCopyWith<$Res> {
  __$WavesFileCopyWithImpl(this._self, this._then);

  final _WavesFile _self;
  final $Res Function(_WavesFile) _then;

/// Create a copy of WavesFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schema = null,Object? dataVersion = null,Object? source = null,Object? acts = null,Object? generator = null,}) {
  return _then(_WavesFile(
schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,dataVersion: null == dataVersion ? _self.dataVersion : dataVersion // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,acts: null == acts ? _self._acts : acts // ignore: cast_nullable_to_non_nullable
as List<StoryAct>,generator: null == generator ? _self.generator : generator // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$StoryAct {

 String get id; int get chapter; int get act; List<String> get lean; List<WaveDef> get waves;
/// Create a copy of StoryAct
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoryActCopyWith<StoryAct> get copyWith => _$StoryActCopyWithImpl<StoryAct>(this as StoryAct, _$identity);

  /// Serializes this StoryAct to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StoryAct;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoryAct&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.chapter, _this.chapter) || other.chapter == _this.chapter)&&(identical(other.act, _this.act) || other.act == _this.act)&&const DeepCollectionEquality().equals(other.lean, _this.lean)&&const DeepCollectionEquality().equals(other.waves, _this.waves));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StoryAct;
  return Object.hash(runtimeType,_this.id,_this.chapter,_this.act,const DeepCollectionEquality().hash(_this.lean),const DeepCollectionEquality().hash(_this.waves));
}

@override
String toString() {
  final _this = this as StoryAct;
  return 'StoryAct(id: ${_this.id}, chapter: ${_this.chapter}, act: ${_this.act}, lean: ${_this.lean}, waves: ${_this.waves})';
}


}

/// @nodoc
abstract mixin class $StoryActCopyWith<$Res>  {
  factory $StoryActCopyWith(StoryAct value, $Res Function(StoryAct) _then) = _$StoryActCopyWithImpl;
@useResult
$Res call({
 String id, int chapter, int act, List<String> lean, List<WaveDef> waves
});




}
/// @nodoc
class _$StoryActCopyWithImpl<$Res>
    implements $StoryActCopyWith<$Res> {
  _$StoryActCopyWithImpl(this._self, this._then);

  final StoryAct _self;
  final $Res Function(StoryAct) _then;

/// Create a copy of StoryAct
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? chapter = null,Object? act = null,Object? lean = null,Object? waves = null,}) {
  return _then(StoryAct(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,chapter: null == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as int,act: null == act ? _self.act : act // ignore: cast_nullable_to_non_nullable
as int,lean: null == lean ? _self.lean : lean // ignore: cast_nullable_to_non_nullable
as List<String>,waves: null == waves ? _self.waves : waves // ignore: cast_nullable_to_non_nullable
as List<WaveDef>,
  ));
}

}


/// Adds pattern-matching-related methods to [StoryAct].
extension StoryActPatterns on StoryAct {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoryAct value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoryAct() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoryAct value)  $default,){
final _that = this;
switch (_that) {
case _StoryAct():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoryAct value)?  $default,){
final _that = this;
switch (_that) {
case _StoryAct() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int chapter,  int act,  List<String> lean,  List<WaveDef> waves)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoryAct() when $default != null:
return $default(_that.id,_that.chapter,_that.act,_that.lean,_that.waves);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int chapter,  int act,  List<String> lean,  List<WaveDef> waves)  $default,) {final _that = this;
switch (_that) {
case _StoryAct():
return $default(_that.id,_that.chapter,_that.act,_that.lean,_that.waves);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int chapter,  int act,  List<String> lean,  List<WaveDef> waves)?  $default,) {final _that = this;
switch (_that) {
case _StoryAct() when $default != null:
return $default(_that.id,_that.chapter,_that.act,_that.lean,_that.waves);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StoryAct implements StoryAct {
  const _StoryAct({required this.id, required this.chapter, required this.act, required  List<String> lean, required  List<WaveDef> waves}): _lean = lean,_waves = waves;
  factory _StoryAct.fromJson(Map<String, dynamic> json) => _$StoryActFromJson(json);

@override final  String id;
@override final  int chapter;
@override final  int act;
 final  List<String> _lean;
@override List<String> get lean {
  if (_lean is EqualUnmodifiableListView) return _lean;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lean);
}

 final  List<WaveDef> _waves;
@override List<WaveDef> get waves {
  if (_waves is EqualUnmodifiableListView) return _waves;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_waves);
}


/// Create a copy of StoryAct
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoryActCopyWith<_StoryAct> get copyWith => __$StoryActCopyWithImpl<_StoryAct>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StoryActToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoryAct&&(identical(other.id, id) || other.id == id)&&(identical(other.chapter, chapter) || other.chapter == chapter)&&(identical(other.act, act) || other.act == act)&&const DeepCollectionEquality().equals(other.lean, _lean)&&const DeepCollectionEquality().equals(other.waves, _waves));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,chapter,act,const DeepCollectionEquality().hash(_lean),const DeepCollectionEquality().hash(_waves));
}

@override
String toString() {
    return 'StoryAct(id: $id, chapter: $chapter, act: $act, lean: $lean, waves: $waves)';
}


}

/// @nodoc
abstract mixin class _$StoryActCopyWith<$Res> implements $StoryActCopyWith<$Res> {
  factory _$StoryActCopyWith(_StoryAct value, $Res Function(_StoryAct) _then) = __$StoryActCopyWithImpl;
@override @useResult
$Res call({
 String id, int chapter, int act, List<String> lean, List<WaveDef> waves
});




}
/// @nodoc
class __$StoryActCopyWithImpl<$Res>
    implements _$StoryActCopyWith<$Res> {
  __$StoryActCopyWithImpl(this._self, this._then);

  final _StoryAct _self;
  final $Res Function(_StoryAct) _then;

/// Create a copy of StoryAct
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? chapter = null,Object? act = null,Object? lean = null,Object? waves = null,}) {
  return _then(_StoryAct(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,chapter: null == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as int,act: null == act ? _self.act : act // ignore: cast_nullable_to_non_nullable
as int,lean: null == lean ? _self._lean : lean // ignore: cast_nullable_to_non_nullable
as List<String>,waves: null == waves ? _self._waves : waves // ignore: cast_nullable_to_non_nullable
as List<WaveDef>,
  ));
}


}


/// @nodoc
mixin _$UnlocksFile {

@JsonKey(name: r'$schema') String get schema; String get dataVersion; String get source; List<SystemUnlock> get unlocks;
/// Create a copy of UnlocksFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnlocksFileCopyWith<UnlocksFile> get copyWith => _$UnlocksFileCopyWithImpl<UnlocksFile>(this as UnlocksFile, _$identity);

  /// Serializes this UnlocksFile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UnlocksFile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UnlocksFile&&(identical(other.schema, _this.schema) || other.schema == _this.schema)&&(identical(other.dataVersion, _this.dataVersion) || other.dataVersion == _this.dataVersion)&&(identical(other.source, _this.source) || other.source == _this.source)&&const DeepCollectionEquality().equals(other.unlocks, _this.unlocks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UnlocksFile;
  return Object.hash(runtimeType,_this.schema,_this.dataVersion,_this.source,const DeepCollectionEquality().hash(_this.unlocks));
}

@override
String toString() {
  final _this = this as UnlocksFile;
  return 'UnlocksFile(schema: ${_this.schema}, dataVersion: ${_this.dataVersion}, source: ${_this.source}, unlocks: ${_this.unlocks})';
}


}

/// @nodoc
abstract mixin class $UnlocksFileCopyWith<$Res>  {
  factory $UnlocksFileCopyWith(UnlocksFile value, $Res Function(UnlocksFile) _then) = _$UnlocksFileCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: r'$schema') String schema, String dataVersion, String source, List<SystemUnlock> unlocks
});




}
/// @nodoc
class _$UnlocksFileCopyWithImpl<$Res>
    implements $UnlocksFileCopyWith<$Res> {
  _$UnlocksFileCopyWithImpl(this._self, this._then);

  final UnlocksFile _self;
  final $Res Function(UnlocksFile) _then;

/// Create a copy of UnlocksFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schema = null,Object? dataVersion = null,Object? source = null,Object? unlocks = null,}) {
  return _then(UnlocksFile(
schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,dataVersion: null == dataVersion ? _self.dataVersion : dataVersion // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,unlocks: null == unlocks ? _self.unlocks : unlocks // ignore: cast_nullable_to_non_nullable
as List<SystemUnlock>,
  ));
}

}


/// Adds pattern-matching-related methods to [UnlocksFile].
extension UnlocksFilePatterns on UnlocksFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UnlocksFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UnlocksFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UnlocksFile value)  $default,){
final _that = this;
switch (_that) {
case _UnlocksFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UnlocksFile value)?  $default,){
final _that = this;
switch (_that) {
case _UnlocksFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  List<SystemUnlock> unlocks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UnlocksFile() when $default != null:
return $default(_that.schema,_that.dataVersion,_that.source,_that.unlocks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  List<SystemUnlock> unlocks)  $default,) {final _that = this;
switch (_that) {
case _UnlocksFile():
return $default(_that.schema,_that.dataVersion,_that.source,_that.unlocks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  List<SystemUnlock> unlocks)?  $default,) {final _that = this;
switch (_that) {
case _UnlocksFile() when $default != null:
return $default(_that.schema,_that.dataVersion,_that.source,_that.unlocks);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UnlocksFile implements UnlocksFile {
  const _UnlocksFile({@JsonKey(name: r'$schema') required this.schema, required this.dataVersion, required this.source, required  List<SystemUnlock> unlocks}): _unlocks = unlocks;
  factory _UnlocksFile.fromJson(Map<String, dynamic> json) => _$UnlocksFileFromJson(json);

@override@JsonKey(name: r'$schema') final  String schema;
@override final  String dataVersion;
@override final  String source;
 final  List<SystemUnlock> _unlocks;
@override List<SystemUnlock> get unlocks {
  if (_unlocks is EqualUnmodifiableListView) return _unlocks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_unlocks);
}


/// Create a copy of UnlocksFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnlocksFileCopyWith<_UnlocksFile> get copyWith => __$UnlocksFileCopyWithImpl<_UnlocksFile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UnlocksFileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnlocksFile&&(identical(other.schema, schema) || other.schema == schema)&&(identical(other.dataVersion, dataVersion) || other.dataVersion == dataVersion)&&(identical(other.source, source) || other.source == source)&&const DeepCollectionEquality().equals(other.unlocks, _unlocks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,schema,dataVersion,source,const DeepCollectionEquality().hash(_unlocks));
}

@override
String toString() {
    return 'UnlocksFile(schema: $schema, dataVersion: $dataVersion, source: $source, unlocks: $unlocks)';
}


}

/// @nodoc
abstract mixin class _$UnlocksFileCopyWith<$Res> implements $UnlocksFileCopyWith<$Res> {
  factory _$UnlocksFileCopyWith(_UnlocksFile value, $Res Function(_UnlocksFile) _then) = __$UnlocksFileCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: r'$schema') String schema, String dataVersion, String source, List<SystemUnlock> unlocks
});




}
/// @nodoc
class __$UnlocksFileCopyWithImpl<$Res>
    implements _$UnlocksFileCopyWith<$Res> {
  __$UnlocksFileCopyWithImpl(this._self, this._then);

  final _UnlocksFile _self;
  final $Res Function(_UnlocksFile) _then;

/// Create a copy of UnlocksFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schema = null,Object? dataVersion = null,Object? source = null,Object? unlocks = null,}) {
  return _then(_UnlocksFile(
schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,dataVersion: null == dataVersion ? _self.dataVersion : dataVersion // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,unlocks: null == unlocks ? _self._unlocks : unlocks // ignore: cast_nullable_to_non_nullable
as List<SystemUnlock>,
  ));
}


}


/// @nodoc
mixin _$SystemUnlock {

 String get system; UnlockRule get at; String? get version; bool? get perChapter;
/// Create a copy of SystemUnlock
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SystemUnlockCopyWith<SystemUnlock> get copyWith => _$SystemUnlockCopyWithImpl<SystemUnlock>(this as SystemUnlock, _$identity);

  /// Serializes this SystemUnlock to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SystemUnlock;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SystemUnlock&&(identical(other.system, _this.system) || other.system == _this.system)&&(identical(other.at, _this.at) || other.at == _this.at)&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.perChapter, _this.perChapter) || other.perChapter == _this.perChapter));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SystemUnlock;
  return Object.hash(runtimeType,_this.system,_this.at,_this.version,_this.perChapter);
}

@override
String toString() {
  final _this = this as SystemUnlock;
  return 'SystemUnlock(system: ${_this.system}, at: ${_this.at}, version: ${_this.version}, perChapter: ${_this.perChapter})';
}


}

/// @nodoc
abstract mixin class $SystemUnlockCopyWith<$Res>  {
  factory $SystemUnlockCopyWith(SystemUnlock value, $Res Function(SystemUnlock) _then) = _$SystemUnlockCopyWithImpl;
@useResult
$Res call({
 String system, UnlockRule at, String? version, bool? perChapter
});




}
/// @nodoc
class _$SystemUnlockCopyWithImpl<$Res>
    implements $SystemUnlockCopyWith<$Res> {
  _$SystemUnlockCopyWithImpl(this._self, this._then);

  final SystemUnlock _self;
  final $Res Function(SystemUnlock) _then;

/// Create a copy of SystemUnlock
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? system = null,Object? at = null,Object? version = freezed,Object? perChapter = freezed,}) {
  return _then(SystemUnlock(
system: null == system ? _self.system : system // ignore: cast_nullable_to_non_nullable
as String,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as UnlockRule,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String?,perChapter: freezed == perChapter ? _self.perChapter : perChapter // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [SystemUnlock].
extension SystemUnlockPatterns on SystemUnlock {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SystemUnlock value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SystemUnlock() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SystemUnlock value)  $default,){
final _that = this;
switch (_that) {
case _SystemUnlock():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SystemUnlock value)?  $default,){
final _that = this;
switch (_that) {
case _SystemUnlock() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String system,  UnlockRule at,  String? version,  bool? perChapter)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SystemUnlock() when $default != null:
return $default(_that.system,_that.at,_that.version,_that.perChapter);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String system,  UnlockRule at,  String? version,  bool? perChapter)  $default,) {final _that = this;
switch (_that) {
case _SystemUnlock():
return $default(_that.system,_that.at,_that.version,_that.perChapter);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String system,  UnlockRule at,  String? version,  bool? perChapter)?  $default,) {final _that = this;
switch (_that) {
case _SystemUnlock() when $default != null:
return $default(_that.system,_that.at,_that.version,_that.perChapter);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SystemUnlock implements SystemUnlock {
  const _SystemUnlock({required this.system, required this.at, this.version, this.perChapter});
  factory _SystemUnlock.fromJson(Map<String, dynamic> json) => _$SystemUnlockFromJson(json);

@override final  String system;
@override final  UnlockRule at;
@override final  String? version;
@override final  bool? perChapter;

/// Create a copy of SystemUnlock
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SystemUnlockCopyWith<_SystemUnlock> get copyWith => __$SystemUnlockCopyWithImpl<_SystemUnlock>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SystemUnlockToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SystemUnlock&&(identical(other.system, system) || other.system == system)&&(identical(other.at, at) || other.at == at)&&(identical(other.version, version) || other.version == version)&&(identical(other.perChapter, perChapter) || other.perChapter == perChapter));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,system,at,version,perChapter);
}

@override
String toString() {
    return 'SystemUnlock(system: $system, at: $at, version: $version, perChapter: $perChapter)';
}


}

/// @nodoc
abstract mixin class _$SystemUnlockCopyWith<$Res> implements $SystemUnlockCopyWith<$Res> {
  factory _$SystemUnlockCopyWith(_SystemUnlock value, $Res Function(_SystemUnlock) _then) = __$SystemUnlockCopyWithImpl;
@override @useResult
$Res call({
 String system, UnlockRule at, String? version, bool? perChapter
});




}
/// @nodoc
class __$SystemUnlockCopyWithImpl<$Res>
    implements _$SystemUnlockCopyWith<$Res> {
  __$SystemUnlockCopyWithImpl(this._self, this._then);

  final _SystemUnlock _self;
  final $Res Function(_SystemUnlock) _then;

/// Create a copy of SystemUnlock
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? system = null,Object? at = null,Object? version = freezed,Object? perChapter = freezed,}) {
  return _then(_SystemUnlock(
system: null == system ? _self.system : system // ignore: cast_nullable_to_non_nullable
as String,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as UnlockRule,version: freezed == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String?,perChapter: freezed == perChapter ? _self.perChapter : perChapter // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on

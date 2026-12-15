// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'combat.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CombatFile {

@JsonKey(name: r'$schema') String get schema; String get dataVersion; String get source; CombatConstants get constants; Map<String, ElementRelation> get elements; Map<String, StatusRule> get statuses;
/// Create a copy of CombatFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CombatFileCopyWith<CombatFile> get copyWith => _$CombatFileCopyWithImpl<CombatFile>(this as CombatFile, _$identity);

  /// Serializes this CombatFile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CombatFile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CombatFile&&(identical(other.schema, _this.schema) || other.schema == _this.schema)&&(identical(other.dataVersion, _this.dataVersion) || other.dataVersion == _this.dataVersion)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.constants, _this.constants) || other.constants == _this.constants)&&const DeepCollectionEquality().equals(other.elements, _this.elements)&&const DeepCollectionEquality().equals(other.statuses, _this.statuses));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CombatFile;
  return Object.hash(runtimeType,_this.schema,_this.dataVersion,_this.source,_this.constants,const DeepCollectionEquality().hash(_this.elements),const DeepCollectionEquality().hash(_this.statuses));
}

@override
String toString() {
  final _this = this as CombatFile;
  return 'CombatFile(schema: ${_this.schema}, dataVersion: ${_this.dataVersion}, source: ${_this.source}, constants: ${_this.constants}, elements: ${_this.elements}, statuses: ${_this.statuses})';
}


}

/// @nodoc
abstract mixin class $CombatFileCopyWith<$Res>  {
  factory $CombatFileCopyWith(CombatFile value, $Res Function(CombatFile) _then) = _$CombatFileCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: r'$schema') String schema, String dataVersion, String source, CombatConstants constants, Map<String, ElementRelation> elements, Map<String, StatusRule> statuses
});


$CombatConstantsCopyWith<$Res> get constants;

}
/// @nodoc
class _$CombatFileCopyWithImpl<$Res>
    implements $CombatFileCopyWith<$Res> {
  _$CombatFileCopyWithImpl(this._self, this._then);

  final CombatFile _self;
  final $Res Function(CombatFile) _then;

/// Create a copy of CombatFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schema = null,Object? dataVersion = null,Object? source = null,Object? constants = null,Object? elements = null,Object? statuses = null,}) {
  return _then(CombatFile(
schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,dataVersion: null == dataVersion ? _self.dataVersion : dataVersion // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,constants: null == constants ? _self.constants : constants // ignore: cast_nullable_to_non_nullable
as CombatConstants,elements: null == elements ? _self.elements : elements // ignore: cast_nullable_to_non_nullable
as Map<String, ElementRelation>,statuses: null == statuses ? _self.statuses : statuses // ignore: cast_nullable_to_non_nullable
as Map<String, StatusRule>,
  ));
}
/// Create a copy of CombatFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CombatConstantsCopyWith<$Res> get constants {
  
  return $CombatConstantsCopyWith<$Res>(_self.constants, (value) {
    return _then(_self.copyWith(constants: value));
  });
}
}


/// Adds pattern-matching-related methods to [CombatFile].
extension CombatFilePatterns on CombatFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CombatFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CombatFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CombatFile value)  $default,){
final _that = this;
switch (_that) {
case _CombatFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CombatFile value)?  $default,){
final _that = this;
switch (_that) {
case _CombatFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  CombatConstants constants,  Map<String, ElementRelation> elements,  Map<String, StatusRule> statuses)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CombatFile() when $default != null:
return $default(_that.schema,_that.dataVersion,_that.source,_that.constants,_that.elements,_that.statuses);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  CombatConstants constants,  Map<String, ElementRelation> elements,  Map<String, StatusRule> statuses)  $default,) {final _that = this;
switch (_that) {
case _CombatFile():
return $default(_that.schema,_that.dataVersion,_that.source,_that.constants,_that.elements,_that.statuses);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  CombatConstants constants,  Map<String, ElementRelation> elements,  Map<String, StatusRule> statuses)?  $default,) {final _that = this;
switch (_that) {
case _CombatFile() when $default != null:
return $default(_that.schema,_that.dataVersion,_that.source,_that.constants,_that.elements,_that.statuses);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CombatFile implements CombatFile {
  const _CombatFile({@JsonKey(name: r'$schema') required this.schema, required this.dataVersion, required this.source, required this.constants, required  Map<String, ElementRelation> elements, required  Map<String, StatusRule> statuses}): _elements = elements,_statuses = statuses;
  factory _CombatFile.fromJson(Map<String, dynamic> json) => _$CombatFileFromJson(json);

@override@JsonKey(name: r'$schema') final  String schema;
@override final  String dataVersion;
@override final  String source;
@override final  CombatConstants constants;
 final  Map<String, ElementRelation> _elements;
@override Map<String, ElementRelation> get elements {
  if (_elements is EqualUnmodifiableMapView) return _elements;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_elements);
}

 final  Map<String, StatusRule> _statuses;
@override Map<String, StatusRule> get statuses {
  if (_statuses is EqualUnmodifiableMapView) return _statuses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_statuses);
}


/// Create a copy of CombatFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CombatFileCopyWith<_CombatFile> get copyWith => __$CombatFileCopyWithImpl<_CombatFile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CombatFileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CombatFile&&(identical(other.schema, schema) || other.schema == schema)&&(identical(other.dataVersion, dataVersion) || other.dataVersion == dataVersion)&&(identical(other.source, source) || other.source == source)&&(identical(other.constants, constants) || other.constants == constants)&&const DeepCollectionEquality().equals(other.elements, _elements)&&const DeepCollectionEquality().equals(other.statuses, _statuses));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,schema,dataVersion,source,constants,const DeepCollectionEquality().hash(_elements),const DeepCollectionEquality().hash(_statuses));
}

@override
String toString() {
    return 'CombatFile(schema: $schema, dataVersion: $dataVersion, source: $source, constants: $constants, elements: $elements, statuses: $statuses)';
}


}

/// @nodoc
abstract mixin class _$CombatFileCopyWith<$Res> implements $CombatFileCopyWith<$Res> {
  factory _$CombatFileCopyWith(_CombatFile value, $Res Function(_CombatFile) _then) = __$CombatFileCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: r'$schema') String schema, String dataVersion, String source, CombatConstants constants, Map<String, ElementRelation> elements, Map<String, StatusRule> statuses
});


@override $CombatConstantsCopyWith<$Res> get constants;

}
/// @nodoc
class __$CombatFileCopyWithImpl<$Res>
    implements _$CombatFileCopyWith<$Res> {
  __$CombatFileCopyWithImpl(this._self, this._then);

  final _CombatFile _self;
  final $Res Function(_CombatFile) _then;

/// Create a copy of CombatFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schema = null,Object? dataVersion = null,Object? source = null,Object? constants = null,Object? elements = null,Object? statuses = null,}) {
  return _then(_CombatFile(
schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,dataVersion: null == dataVersion ? _self.dataVersion : dataVersion // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,constants: null == constants ? _self.constants : constants // ignore: cast_nullable_to_non_nullable
as CombatConstants,elements: null == elements ? _self._elements : elements // ignore: cast_nullable_to_non_nullable
as Map<String, ElementRelation>,statuses: null == statuses ? _self._statuses : statuses // ignore: cast_nullable_to_non_nullable
as Map<String, StatusRule>,
  ));
}

/// Create a copy of CombatFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CombatConstantsCopyWith<$Res> get constants {
  
  return $CombatConstantsCopyWith<$Res>(_self.constants, (value) {
    return _then(_self.copyWith(constants: value));
  });
}
}


/// @nodoc
mixin _$RoleTemplate {

 double get hp; double get atk; double get def; double get spd; double get crit; double get critDmg; double get energyGain;
/// Create a copy of RoleTemplate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RoleTemplateCopyWith<RoleTemplate> get copyWith => _$RoleTemplateCopyWithImpl<RoleTemplate>(this as RoleTemplate, _$identity);

  /// Serializes this RoleTemplate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RoleTemplate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RoleTemplate&&(identical(other.hp, _this.hp) || other.hp == _this.hp)&&(identical(other.atk, _this.atk) || other.atk == _this.atk)&&(identical(other.def, _this.def) || other.def == _this.def)&&(identical(other.spd, _this.spd) || other.spd == _this.spd)&&(identical(other.crit, _this.crit) || other.crit == _this.crit)&&(identical(other.critDmg, _this.critDmg) || other.critDmg == _this.critDmg)&&(identical(other.energyGain, _this.energyGain) || other.energyGain == _this.energyGain));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RoleTemplate;
  return Object.hash(runtimeType,_this.hp,_this.atk,_this.def,_this.spd,_this.crit,_this.critDmg,_this.energyGain);
}

@override
String toString() {
  final _this = this as RoleTemplate;
  return 'RoleTemplate(hp: ${_this.hp}, atk: ${_this.atk}, def: ${_this.def}, spd: ${_this.spd}, crit: ${_this.crit}, critDmg: ${_this.critDmg}, energyGain: ${_this.energyGain})';
}


}

/// @nodoc
abstract mixin class $RoleTemplateCopyWith<$Res>  {
  factory $RoleTemplateCopyWith(RoleTemplate value, $Res Function(RoleTemplate) _then) = _$RoleTemplateCopyWithImpl;
@useResult
$Res call({
 double hp, double atk, double def, double spd, double crit, double critDmg, double energyGain
});




}
/// @nodoc
class _$RoleTemplateCopyWithImpl<$Res>
    implements $RoleTemplateCopyWith<$Res> {
  _$RoleTemplateCopyWithImpl(this._self, this._then);

  final RoleTemplate _self;
  final $Res Function(RoleTemplate) _then;

/// Create a copy of RoleTemplate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? hp = null,Object? atk = null,Object? def = null,Object? spd = null,Object? crit = null,Object? critDmg = null,Object? energyGain = null,}) {
  return _then(RoleTemplate(
hp: null == hp ? _self.hp : hp // ignore: cast_nullable_to_non_nullable
as double,atk: null == atk ? _self.atk : atk // ignore: cast_nullable_to_non_nullable
as double,def: null == def ? _self.def : def // ignore: cast_nullable_to_non_nullable
as double,spd: null == spd ? _self.spd : spd // ignore: cast_nullable_to_non_nullable
as double,crit: null == crit ? _self.crit : crit // ignore: cast_nullable_to_non_nullable
as double,critDmg: null == critDmg ? _self.critDmg : critDmg // ignore: cast_nullable_to_non_nullable
as double,energyGain: null == energyGain ? _self.energyGain : energyGain // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [RoleTemplate].
extension RoleTemplatePatterns on RoleTemplate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RoleTemplate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RoleTemplate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RoleTemplate value)  $default,){
final _that = this;
switch (_that) {
case _RoleTemplate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RoleTemplate value)?  $default,){
final _that = this;
switch (_that) {
case _RoleTemplate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double hp,  double atk,  double def,  double spd,  double crit,  double critDmg,  double energyGain)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RoleTemplate() when $default != null:
return $default(_that.hp,_that.atk,_that.def,_that.spd,_that.crit,_that.critDmg,_that.energyGain);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double hp,  double atk,  double def,  double spd,  double crit,  double critDmg,  double energyGain)  $default,) {final _that = this;
switch (_that) {
case _RoleTemplate():
return $default(_that.hp,_that.atk,_that.def,_that.spd,_that.crit,_that.critDmg,_that.energyGain);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double hp,  double atk,  double def,  double spd,  double crit,  double critDmg,  double energyGain)?  $default,) {final _that = this;
switch (_that) {
case _RoleTemplate() when $default != null:
return $default(_that.hp,_that.atk,_that.def,_that.spd,_that.crit,_that.critDmg,_that.energyGain);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RoleTemplate implements RoleTemplate {
  const _RoleTemplate({required this.hp, required this.atk, required this.def, required this.spd, required this.crit, required this.critDmg, required this.energyGain});
  factory _RoleTemplate.fromJson(Map<String, dynamic> json) => _$RoleTemplateFromJson(json);

@override final  double hp;
@override final  double atk;
@override final  double def;
@override final  double spd;
@override final  double crit;
@override final  double critDmg;
@override final  double energyGain;

/// Create a copy of RoleTemplate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RoleTemplateCopyWith<_RoleTemplate> get copyWith => __$RoleTemplateCopyWithImpl<_RoleTemplate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RoleTemplateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RoleTemplate&&(identical(other.hp, hp) || other.hp == hp)&&(identical(other.atk, atk) || other.atk == atk)&&(identical(other.def, def) || other.def == def)&&(identical(other.spd, spd) || other.spd == spd)&&(identical(other.crit, crit) || other.crit == crit)&&(identical(other.critDmg, critDmg) || other.critDmg == critDmg)&&(identical(other.energyGain, energyGain) || other.energyGain == energyGain));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,hp,atk,def,spd,crit,critDmg,energyGain);
}

@override
String toString() {
    return 'RoleTemplate(hp: $hp, atk: $atk, def: $def, spd: $spd, crit: $crit, critDmg: $critDmg, energyGain: $energyGain)';
}


}

/// @nodoc
abstract mixin class _$RoleTemplateCopyWith<$Res> implements $RoleTemplateCopyWith<$Res> {
  factory _$RoleTemplateCopyWith(_RoleTemplate value, $Res Function(_RoleTemplate) _then) = __$RoleTemplateCopyWithImpl;
@override @useResult
$Res call({
 double hp, double atk, double def, double spd, double crit, double critDmg, double energyGain
});




}
/// @nodoc
class __$RoleTemplateCopyWithImpl<$Res>
    implements _$RoleTemplateCopyWith<$Res> {
  __$RoleTemplateCopyWithImpl(this._self, this._then);

  final _RoleTemplate _self;
  final $Res Function(_RoleTemplate) _then;

/// Create a copy of RoleTemplate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? hp = null,Object? atk = null,Object? def = null,Object? spd = null,Object? crit = null,Object? critDmg = null,Object? energyGain = null,}) {
  return _then(_RoleTemplate(
hp: null == hp ? _self.hp : hp // ignore: cast_nullable_to_non_nullable
as double,atk: null == atk ? _self.atk : atk // ignore: cast_nullable_to_non_nullable
as double,def: null == def ? _self.def : def // ignore: cast_nullable_to_non_nullable
as double,spd: null == spd ? _self.spd : spd // ignore: cast_nullable_to_non_nullable
as double,crit: null == crit ? _self.crit : crit // ignore: cast_nullable_to_non_nullable
as double,critDmg: null == critDmg ? _self.critDmg : critDmg // ignore: cast_nullable_to_non_nullable
as double,energyGain: null == energyGain ? _self.energyGain : energyGain // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$HybridBlend {

 double get primary; double get secondary;
/// Create a copy of HybridBlend
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HybridBlendCopyWith<HybridBlend> get copyWith => _$HybridBlendCopyWithImpl<HybridBlend>(this as HybridBlend, _$identity);

  /// Serializes this HybridBlend to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HybridBlend;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HybridBlend&&(identical(other.primary, _this.primary) || other.primary == _this.primary)&&(identical(other.secondary, _this.secondary) || other.secondary == _this.secondary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HybridBlend;
  return Object.hash(runtimeType,_this.primary,_this.secondary);
}

@override
String toString() {
  final _this = this as HybridBlend;
  return 'HybridBlend(primary: ${_this.primary}, secondary: ${_this.secondary})';
}


}

/// @nodoc
abstract mixin class $HybridBlendCopyWith<$Res>  {
  factory $HybridBlendCopyWith(HybridBlend value, $Res Function(HybridBlend) _then) = _$HybridBlendCopyWithImpl;
@useResult
$Res call({
 double primary, double secondary
});




}
/// @nodoc
class _$HybridBlendCopyWithImpl<$Res>
    implements $HybridBlendCopyWith<$Res> {
  _$HybridBlendCopyWithImpl(this._self, this._then);

  final HybridBlend _self;
  final $Res Function(HybridBlend) _then;

/// Create a copy of HybridBlend
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? primary = null,Object? secondary = null,}) {
  return _then(HybridBlend(
primary: null == primary ? _self.primary : primary // ignore: cast_nullable_to_non_nullable
as double,secondary: null == secondary ? _self.secondary : secondary // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [HybridBlend].
extension HybridBlendPatterns on HybridBlend {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HybridBlend value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HybridBlend() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HybridBlend value)  $default,){
final _that = this;
switch (_that) {
case _HybridBlend():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HybridBlend value)?  $default,){
final _that = this;
switch (_that) {
case _HybridBlend() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double primary,  double secondary)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HybridBlend() when $default != null:
return $default(_that.primary,_that.secondary);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double primary,  double secondary)  $default,) {final _that = this;
switch (_that) {
case _HybridBlend():
return $default(_that.primary,_that.secondary);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double primary,  double secondary)?  $default,) {final _that = this;
switch (_that) {
case _HybridBlend() when $default != null:
return $default(_that.primary,_that.secondary);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HybridBlend implements HybridBlend {
  const _HybridBlend({required this.primary, required this.secondary});
  factory _HybridBlend.fromJson(Map<String, dynamic> json) => _$HybridBlendFromJson(json);

@override final  double primary;
@override final  double secondary;

/// Create a copy of HybridBlend
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HybridBlendCopyWith<_HybridBlend> get copyWith => __$HybridBlendCopyWithImpl<_HybridBlend>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HybridBlendToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HybridBlend&&(identical(other.primary, primary) || other.primary == primary)&&(identical(other.secondary, secondary) || other.secondary == secondary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,primary,secondary);
}

@override
String toString() {
    return 'HybridBlend(primary: $primary, secondary: $secondary)';
}


}

/// @nodoc
abstract mixin class _$HybridBlendCopyWith<$Res> implements $HybridBlendCopyWith<$Res> {
  factory _$HybridBlendCopyWith(_HybridBlend value, $Res Function(_HybridBlend) _then) = __$HybridBlendCopyWithImpl;
@override @useResult
$Res call({
 double primary, double secondary
});




}
/// @nodoc
class __$HybridBlendCopyWithImpl<$Res>
    implements _$HybridBlendCopyWith<$Res> {
  __$HybridBlendCopyWithImpl(this._self, this._then);

  final _HybridBlend _self;
  final $Res Function(_HybridBlend) _then;

/// Create a copy of HybridBlend
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? primary = null,Object? secondary = null,}) {
  return _then(_HybridBlend(
primary: null == primary ? _self.primary : primary // ignore: cast_nullable_to_non_nullable
as double,secondary: null == secondary ? _self.secondary : secondary // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$TierInfo {

 String get nameKey; double get mult; int get levelCap;
/// Create a copy of TierInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TierInfoCopyWith<TierInfo> get copyWith => _$TierInfoCopyWithImpl<TierInfo>(this as TierInfo, _$identity);

  /// Serializes this TierInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TierInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TierInfo&&(identical(other.nameKey, _this.nameKey) || other.nameKey == _this.nameKey)&&(identical(other.mult, _this.mult) || other.mult == _this.mult)&&(identical(other.levelCap, _this.levelCap) || other.levelCap == _this.levelCap));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TierInfo;
  return Object.hash(runtimeType,_this.nameKey,_this.mult,_this.levelCap);
}

@override
String toString() {
  final _this = this as TierInfo;
  return 'TierInfo(nameKey: ${_this.nameKey}, mult: ${_this.mult}, levelCap: ${_this.levelCap})';
}


}

/// @nodoc
abstract mixin class $TierInfoCopyWith<$Res>  {
  factory $TierInfoCopyWith(TierInfo value, $Res Function(TierInfo) _then) = _$TierInfoCopyWithImpl;
@useResult
$Res call({
 String nameKey, double mult, int levelCap
});




}
/// @nodoc
class _$TierInfoCopyWithImpl<$Res>
    implements $TierInfoCopyWith<$Res> {
  _$TierInfoCopyWithImpl(this._self, this._then);

  final TierInfo _self;
  final $Res Function(TierInfo) _then;

/// Create a copy of TierInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nameKey = null,Object? mult = null,Object? levelCap = null,}) {
  return _then(TierInfo(
nameKey: null == nameKey ? _self.nameKey : nameKey // ignore: cast_nullable_to_non_nullable
as String,mult: null == mult ? _self.mult : mult // ignore: cast_nullable_to_non_nullable
as double,levelCap: null == levelCap ? _self.levelCap : levelCap // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TierInfo].
extension TierInfoPatterns on TierInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TierInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TierInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TierInfo value)  $default,){
final _that = this;
switch (_that) {
case _TierInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TierInfo value)?  $default,){
final _that = this;
switch (_that) {
case _TierInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String nameKey,  double mult,  int levelCap)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TierInfo() when $default != null:
return $default(_that.nameKey,_that.mult,_that.levelCap);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String nameKey,  double mult,  int levelCap)  $default,) {final _that = this;
switch (_that) {
case _TierInfo():
return $default(_that.nameKey,_that.mult,_that.levelCap);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String nameKey,  double mult,  int levelCap)?  $default,) {final _that = this;
switch (_that) {
case _TierInfo() when $default != null:
return $default(_that.nameKey,_that.mult,_that.levelCap);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TierInfo implements TierInfo {
  const _TierInfo({required this.nameKey, required this.mult, required this.levelCap});
  factory _TierInfo.fromJson(Map<String, dynamic> json) => _$TierInfoFromJson(json);

@override final  String nameKey;
@override final  double mult;
@override final  int levelCap;

/// Create a copy of TierInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TierInfoCopyWith<_TierInfo> get copyWith => __$TierInfoCopyWithImpl<_TierInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TierInfoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TierInfo&&(identical(other.nameKey, nameKey) || other.nameKey == nameKey)&&(identical(other.mult, mult) || other.mult == mult)&&(identical(other.levelCap, levelCap) || other.levelCap == levelCap));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,nameKey,mult,levelCap);
}

@override
String toString() {
    return 'TierInfo(nameKey: $nameKey, mult: $mult, levelCap: $levelCap)';
}


}

/// @nodoc
abstract mixin class _$TierInfoCopyWith<$Res> implements $TierInfoCopyWith<$Res> {
  factory _$TierInfoCopyWith(_TierInfo value, $Res Function(_TierInfo) _then) = __$TierInfoCopyWithImpl;
@override @useResult
$Res call({
 String nameKey, double mult, int levelCap
});




}
/// @nodoc
class __$TierInfoCopyWithImpl<$Res>
    implements _$TierInfoCopyWith<$Res> {
  __$TierInfoCopyWithImpl(this._self, this._then);

  final _TierInfo _self;
  final $Res Function(_TierInfo) _then;

/// Create a copy of TierInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nameKey = null,Object? mult = null,Object? levelCap = null,}) {
  return _then(_TierInfo(
nameKey: null == nameKey ? _self.nameKey : nameKey // ignore: cast_nullable_to_non_nullable
as String,mult: null == mult ? _self.mult : mult // ignore: cast_nullable_to_non_nullable
as double,levelCap: null == levelCap ? _self.levelCap : levelCap // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$StatCaps {

 double get crit; double get dodge; double get damageReduction;
/// Create a copy of StatCaps
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatCapsCopyWith<StatCaps> get copyWith => _$StatCapsCopyWithImpl<StatCaps>(this as StatCaps, _$identity);

  /// Serializes this StatCaps to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StatCaps;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatCaps&&(identical(other.crit, _this.crit) || other.crit == _this.crit)&&(identical(other.dodge, _this.dodge) || other.dodge == _this.dodge)&&(identical(other.damageReduction, _this.damageReduction) || other.damageReduction == _this.damageReduction));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StatCaps;
  return Object.hash(runtimeType,_this.crit,_this.dodge,_this.damageReduction);
}

@override
String toString() {
  final _this = this as StatCaps;
  return 'StatCaps(crit: ${_this.crit}, dodge: ${_this.dodge}, damageReduction: ${_this.damageReduction})';
}


}

/// @nodoc
abstract mixin class $StatCapsCopyWith<$Res>  {
  factory $StatCapsCopyWith(StatCaps value, $Res Function(StatCaps) _then) = _$StatCapsCopyWithImpl;
@useResult
$Res call({
 double crit, double dodge, double damageReduction
});




}
/// @nodoc
class _$StatCapsCopyWithImpl<$Res>
    implements $StatCapsCopyWith<$Res> {
  _$StatCapsCopyWithImpl(this._self, this._then);

  final StatCaps _self;
  final $Res Function(StatCaps) _then;

/// Create a copy of StatCaps
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? crit = null,Object? dodge = null,Object? damageReduction = null,}) {
  return _then(StatCaps(
crit: null == crit ? _self.crit : crit // ignore: cast_nullable_to_non_nullable
as double,dodge: null == dodge ? _self.dodge : dodge // ignore: cast_nullable_to_non_nullable
as double,damageReduction: null == damageReduction ? _self.damageReduction : damageReduction // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [StatCaps].
extension StatCapsPatterns on StatCaps {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatCaps value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatCaps() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatCaps value)  $default,){
final _that = this;
switch (_that) {
case _StatCaps():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatCaps value)?  $default,){
final _that = this;
switch (_that) {
case _StatCaps() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double crit,  double dodge,  double damageReduction)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatCaps() when $default != null:
return $default(_that.crit,_that.dodge,_that.damageReduction);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double crit,  double dodge,  double damageReduction)  $default,) {final _that = this;
switch (_that) {
case _StatCaps():
return $default(_that.crit,_that.dodge,_that.damageReduction);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double crit,  double dodge,  double damageReduction)?  $default,) {final _that = this;
switch (_that) {
case _StatCaps() when $default != null:
return $default(_that.crit,_that.dodge,_that.damageReduction);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StatCaps implements StatCaps {
  const _StatCaps({required this.crit, required this.dodge, required this.damageReduction});
  factory _StatCaps.fromJson(Map<String, dynamic> json) => _$StatCapsFromJson(json);

@override final  double crit;
@override final  double dodge;
@override final  double damageReduction;

/// Create a copy of StatCaps
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatCapsCopyWith<_StatCaps> get copyWith => __$StatCapsCopyWithImpl<_StatCaps>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StatCapsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatCaps&&(identical(other.crit, crit) || other.crit == crit)&&(identical(other.dodge, dodge) || other.dodge == dodge)&&(identical(other.damageReduction, damageReduction) || other.damageReduction == damageReduction));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,crit,dodge,damageReduction);
}

@override
String toString() {
    return 'StatCaps(crit: $crit, dodge: $dodge, damageReduction: $damageReduction)';
}


}

/// @nodoc
abstract mixin class _$StatCapsCopyWith<$Res> implements $StatCapsCopyWith<$Res> {
  factory _$StatCapsCopyWith(_StatCaps value, $Res Function(_StatCaps) _then) = __$StatCapsCopyWithImpl;
@override @useResult
$Res call({
 double crit, double dodge, double damageReduction
});




}
/// @nodoc
class __$StatCapsCopyWithImpl<$Res>
    implements _$StatCapsCopyWith<$Res> {
  __$StatCapsCopyWithImpl(this._self, this._then);

  final _StatCaps _self;
  final $Res Function(_StatCaps) _then;

/// Create a copy of StatCaps
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? crit = null,Object? dodge = null,Object? damageReduction = null,}) {
  return _then(_StatCaps(
crit: null == crit ? _self.crit : crit // ignore: cast_nullable_to_non_nullable
as double,dodge: null == dodge ? _self.dodge : dodge // ignore: cast_nullable_to_non_nullable
as double,damageReduction: null == damageReduction ? _self.damageReduction : damageReduction // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$Mitigation {

 double get defRatioK; double get min;
/// Create a copy of Mitigation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MitigationCopyWith<Mitigation> get copyWith => _$MitigationCopyWithImpl<Mitigation>(this as Mitigation, _$identity);

  /// Serializes this Mitigation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Mitigation;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Mitigation&&(identical(other.defRatioK, _this.defRatioK) || other.defRatioK == _this.defRatioK)&&(identical(other.min, _this.min) || other.min == _this.min));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Mitigation;
  return Object.hash(runtimeType,_this.defRatioK,_this.min);
}

@override
String toString() {
  final _this = this as Mitigation;
  return 'Mitigation(defRatioK: ${_this.defRatioK}, min: ${_this.min})';
}


}

/// @nodoc
abstract mixin class $MitigationCopyWith<$Res>  {
  factory $MitigationCopyWith(Mitigation value, $Res Function(Mitigation) _then) = _$MitigationCopyWithImpl;
@useResult
$Res call({
 double defRatioK, double min
});




}
/// @nodoc
class _$MitigationCopyWithImpl<$Res>
    implements $MitigationCopyWith<$Res> {
  _$MitigationCopyWithImpl(this._self, this._then);

  final Mitigation _self;
  final $Res Function(Mitigation) _then;

/// Create a copy of Mitigation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? defRatioK = null,Object? min = null,}) {
  return _then(Mitigation(
defRatioK: null == defRatioK ? _self.defRatioK : defRatioK // ignore: cast_nullable_to_non_nullable
as double,min: null == min ? _self.min : min // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [Mitigation].
extension MitigationPatterns on Mitigation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Mitigation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Mitigation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Mitigation value)  $default,){
final _that = this;
switch (_that) {
case _Mitigation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Mitigation value)?  $default,){
final _that = this;
switch (_that) {
case _Mitigation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double defRatioK,  double min)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Mitigation() when $default != null:
return $default(_that.defRatioK,_that.min);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double defRatioK,  double min)  $default,) {final _that = this;
switch (_that) {
case _Mitigation():
return $default(_that.defRatioK,_that.min);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double defRatioK,  double min)?  $default,) {final _that = this;
switch (_that) {
case _Mitigation() when $default != null:
return $default(_that.defRatioK,_that.min);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Mitigation implements Mitigation {
  const _Mitigation({required this.defRatioK, required this.min});
  factory _Mitigation.fromJson(Map<String, dynamic> json) => _$MitigationFromJson(json);

@override final  double defRatioK;
@override final  double min;

/// Create a copy of Mitigation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MitigationCopyWith<_Mitigation> get copyWith => __$MitigationCopyWithImpl<_Mitigation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MitigationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Mitigation&&(identical(other.defRatioK, defRatioK) || other.defRatioK == defRatioK)&&(identical(other.min, min) || other.min == min));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,defRatioK,min);
}

@override
String toString() {
    return 'Mitigation(defRatioK: $defRatioK, min: $min)';
}


}

/// @nodoc
abstract mixin class _$MitigationCopyWith<$Res> implements $MitigationCopyWith<$Res> {
  factory _$MitigationCopyWith(_Mitigation value, $Res Function(_Mitigation) _then) = __$MitigationCopyWithImpl;
@override @useResult
$Res call({
 double defRatioK, double min
});




}
/// @nodoc
class __$MitigationCopyWithImpl<$Res>
    implements _$MitigationCopyWith<$Res> {
  __$MitigationCopyWithImpl(this._self, this._then);

  final _Mitigation _self;
  final $Res Function(_Mitigation) _then;

/// Create a copy of Mitigation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? defRatioK = null,Object? min = null,}) {
  return _then(_Mitigation(
defRatioK: null == defRatioK ? _self.defRatioK : defRatioK // ignore: cast_nullable_to_non_nullable
as double,min: null == min ? _self.min : min // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$ElementMult {

 double get advantage; double get disadvantage; double get neutral;
/// Create a copy of ElementMult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ElementMultCopyWith<ElementMult> get copyWith => _$ElementMultCopyWithImpl<ElementMult>(this as ElementMult, _$identity);

  /// Serializes this ElementMult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ElementMult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ElementMult&&(identical(other.advantage, _this.advantage) || other.advantage == _this.advantage)&&(identical(other.disadvantage, _this.disadvantage) || other.disadvantage == _this.disadvantage)&&(identical(other.neutral, _this.neutral) || other.neutral == _this.neutral));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ElementMult;
  return Object.hash(runtimeType,_this.advantage,_this.disadvantage,_this.neutral);
}

@override
String toString() {
  final _this = this as ElementMult;
  return 'ElementMult(advantage: ${_this.advantage}, disadvantage: ${_this.disadvantage}, neutral: ${_this.neutral})';
}


}

/// @nodoc
abstract mixin class $ElementMultCopyWith<$Res>  {
  factory $ElementMultCopyWith(ElementMult value, $Res Function(ElementMult) _then) = _$ElementMultCopyWithImpl;
@useResult
$Res call({
 double advantage, double disadvantage, double neutral
});




}
/// @nodoc
class _$ElementMultCopyWithImpl<$Res>
    implements $ElementMultCopyWith<$Res> {
  _$ElementMultCopyWithImpl(this._self, this._then);

  final ElementMult _self;
  final $Res Function(ElementMult) _then;

/// Create a copy of ElementMult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? advantage = null,Object? disadvantage = null,Object? neutral = null,}) {
  return _then(ElementMult(
advantage: null == advantage ? _self.advantage : advantage // ignore: cast_nullable_to_non_nullable
as double,disadvantage: null == disadvantage ? _self.disadvantage : disadvantage // ignore: cast_nullable_to_non_nullable
as double,neutral: null == neutral ? _self.neutral : neutral // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [ElementMult].
extension ElementMultPatterns on ElementMult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ElementMult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ElementMult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ElementMult value)  $default,){
final _that = this;
switch (_that) {
case _ElementMult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ElementMult value)?  $default,){
final _that = this;
switch (_that) {
case _ElementMult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double advantage,  double disadvantage,  double neutral)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ElementMult() when $default != null:
return $default(_that.advantage,_that.disadvantage,_that.neutral);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double advantage,  double disadvantage,  double neutral)  $default,) {final _that = this;
switch (_that) {
case _ElementMult():
return $default(_that.advantage,_that.disadvantage,_that.neutral);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double advantage,  double disadvantage,  double neutral)?  $default,) {final _that = this;
switch (_that) {
case _ElementMult() when $default != null:
return $default(_that.advantage,_that.disadvantage,_that.neutral);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ElementMult implements ElementMult {
  const _ElementMult({required this.advantage, required this.disadvantage, required this.neutral});
  factory _ElementMult.fromJson(Map<String, dynamic> json) => _$ElementMultFromJson(json);

@override final  double advantage;
@override final  double disadvantage;
@override final  double neutral;

/// Create a copy of ElementMult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ElementMultCopyWith<_ElementMult> get copyWith => __$ElementMultCopyWithImpl<_ElementMult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ElementMultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ElementMult&&(identical(other.advantage, advantage) || other.advantage == advantage)&&(identical(other.disadvantage, disadvantage) || other.disadvantage == disadvantage)&&(identical(other.neutral, neutral) || other.neutral == neutral));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,advantage,disadvantage,neutral);
}

@override
String toString() {
    return 'ElementMult(advantage: $advantage, disadvantage: $disadvantage, neutral: $neutral)';
}


}

/// @nodoc
abstract mixin class _$ElementMultCopyWith<$Res> implements $ElementMultCopyWith<$Res> {
  factory _$ElementMultCopyWith(_ElementMult value, $Res Function(_ElementMult) _then) = __$ElementMultCopyWithImpl;
@override @useResult
$Res call({
 double advantage, double disadvantage, double neutral
});




}
/// @nodoc
class __$ElementMultCopyWithImpl<$Res>
    implements _$ElementMultCopyWith<$Res> {
  __$ElementMultCopyWithImpl(this._self, this._then);

  final _ElementMult _self;
  final $Res Function(_ElementMult) _then;

/// Create a copy of ElementMult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? advantage = null,Object? disadvantage = null,Object? neutral = null,}) {
  return _then(_ElementMult(
advantage: null == advantage ? _self.advantage : advantage // ignore: cast_nullable_to_non_nullable
as double,disadvantage: null == disadvantage ? _self.disadvantage : disadvantage // ignore: cast_nullable_to_non_nullable
as double,neutral: null == neutral ? _self.neutral : neutral // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$EnergyRules {

 num get basicHit; num get hitTaken; num get kill; num get max;
/// Create a copy of EnergyRules
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnergyRulesCopyWith<EnergyRules> get copyWith => _$EnergyRulesCopyWithImpl<EnergyRules>(this as EnergyRules, _$identity);

  /// Serializes this EnergyRules to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EnergyRules;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EnergyRules&&(identical(other.basicHit, _this.basicHit) || other.basicHit == _this.basicHit)&&(identical(other.hitTaken, _this.hitTaken) || other.hitTaken == _this.hitTaken)&&(identical(other.kill, _this.kill) || other.kill == _this.kill)&&(identical(other.max, _this.max) || other.max == _this.max));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EnergyRules;
  return Object.hash(runtimeType,_this.basicHit,_this.hitTaken,_this.kill,_this.max);
}

@override
String toString() {
  final _this = this as EnergyRules;
  return 'EnergyRules(basicHit: ${_this.basicHit}, hitTaken: ${_this.hitTaken}, kill: ${_this.kill}, max: ${_this.max})';
}


}

/// @nodoc
abstract mixin class $EnergyRulesCopyWith<$Res>  {
  factory $EnergyRulesCopyWith(EnergyRules value, $Res Function(EnergyRules) _then) = _$EnergyRulesCopyWithImpl;
@useResult
$Res call({
 num basicHit, num hitTaken, num kill, num max
});




}
/// @nodoc
class _$EnergyRulesCopyWithImpl<$Res>
    implements $EnergyRulesCopyWith<$Res> {
  _$EnergyRulesCopyWithImpl(this._self, this._then);

  final EnergyRules _self;
  final $Res Function(EnergyRules) _then;

/// Create a copy of EnergyRules
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? basicHit = null,Object? hitTaken = null,Object? kill = null,Object? max = null,}) {
  return _then(EnergyRules(
basicHit: null == basicHit ? _self.basicHit : basicHit // ignore: cast_nullable_to_non_nullable
as num,hitTaken: null == hitTaken ? _self.hitTaken : hitTaken // ignore: cast_nullable_to_non_nullable
as num,kill: null == kill ? _self.kill : kill // ignore: cast_nullable_to_non_nullable
as num,max: null == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as num,
  ));
}

}


/// Adds pattern-matching-related methods to [EnergyRules].
extension EnergyRulesPatterns on EnergyRules {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EnergyRules value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EnergyRules() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EnergyRules value)  $default,){
final _that = this;
switch (_that) {
case _EnergyRules():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EnergyRules value)?  $default,){
final _that = this;
switch (_that) {
case _EnergyRules() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( num basicHit,  num hitTaken,  num kill,  num max)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EnergyRules() when $default != null:
return $default(_that.basicHit,_that.hitTaken,_that.kill,_that.max);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( num basicHit,  num hitTaken,  num kill,  num max)  $default,) {final _that = this;
switch (_that) {
case _EnergyRules():
return $default(_that.basicHit,_that.hitTaken,_that.kill,_that.max);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( num basicHit,  num hitTaken,  num kill,  num max)?  $default,) {final _that = this;
switch (_that) {
case _EnergyRules() when $default != null:
return $default(_that.basicHit,_that.hitTaken,_that.kill,_that.max);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EnergyRules implements EnergyRules {
  const _EnergyRules({required this.basicHit, required this.hitTaken, required this.kill, required this.max});
  factory _EnergyRules.fromJson(Map<String, dynamic> json) => _$EnergyRulesFromJson(json);

@override final  num basicHit;
@override final  num hitTaken;
@override final  num kill;
@override final  num max;

/// Create a copy of EnergyRules
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EnergyRulesCopyWith<_EnergyRules> get copyWith => __$EnergyRulesCopyWithImpl<_EnergyRules>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EnergyRulesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EnergyRules&&(identical(other.basicHit, basicHit) || other.basicHit == basicHit)&&(identical(other.hitTaken, hitTaken) || other.hitTaken == hitTaken)&&(identical(other.kill, kill) || other.kill == kill)&&(identical(other.max, max) || other.max == max));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,basicHit,hitTaken,kill,max);
}

@override
String toString() {
    return 'EnergyRules(basicHit: $basicHit, hitTaken: $hitTaken, kill: $kill, max: $max)';
}


}

/// @nodoc
abstract mixin class _$EnergyRulesCopyWith<$Res> implements $EnergyRulesCopyWith<$Res> {
  factory _$EnergyRulesCopyWith(_EnergyRules value, $Res Function(_EnergyRules) _then) = __$EnergyRulesCopyWithImpl;
@override @useResult
$Res call({
 num basicHit, num hitTaken, num kill, num max
});




}
/// @nodoc
class __$EnergyRulesCopyWithImpl<$Res>
    implements _$EnergyRulesCopyWith<$Res> {
  __$EnergyRulesCopyWithImpl(this._self, this._then);

  final _EnergyRules _self;
  final $Res Function(_EnergyRules) _then;

/// Create a copy of EnergyRules
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? basicHit = null,Object? hitTaken = null,Object? kill = null,Object? max = null,}) {
  return _then(_EnergyRules(
basicHit: null == basicHit ? _self.basicHit : basicHit // ignore: cast_nullable_to_non_nullable
as num,hitTaken: null == hitTaken ? _self.hitTaken : hitTaken // ignore: cast_nullable_to_non_nullable
as num,kill: null == kill ? _self.kill : kill // ignore: cast_nullable_to_non_nullable
as num,max: null == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as num,
  ));
}


}


/// @nodoc
mixin _$AutoUlt {

 double get healerHpThreshold; num get healerMaxWaitS;
/// Create a copy of AutoUlt
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AutoUltCopyWith<AutoUlt> get copyWith => _$AutoUltCopyWithImpl<AutoUlt>(this as AutoUlt, _$identity);

  /// Serializes this AutoUlt to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AutoUlt;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AutoUlt&&(identical(other.healerHpThreshold, _this.healerHpThreshold) || other.healerHpThreshold == _this.healerHpThreshold)&&(identical(other.healerMaxWaitS, _this.healerMaxWaitS) || other.healerMaxWaitS == _this.healerMaxWaitS));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AutoUlt;
  return Object.hash(runtimeType,_this.healerHpThreshold,_this.healerMaxWaitS);
}

@override
String toString() {
  final _this = this as AutoUlt;
  return 'AutoUlt(healerHpThreshold: ${_this.healerHpThreshold}, healerMaxWaitS: ${_this.healerMaxWaitS})';
}


}

/// @nodoc
abstract mixin class $AutoUltCopyWith<$Res>  {
  factory $AutoUltCopyWith(AutoUlt value, $Res Function(AutoUlt) _then) = _$AutoUltCopyWithImpl;
@useResult
$Res call({
 double healerHpThreshold, num healerMaxWaitS
});




}
/// @nodoc
class _$AutoUltCopyWithImpl<$Res>
    implements $AutoUltCopyWith<$Res> {
  _$AutoUltCopyWithImpl(this._self, this._then);

  final AutoUlt _self;
  final $Res Function(AutoUlt) _then;

/// Create a copy of AutoUlt
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? healerHpThreshold = null,Object? healerMaxWaitS = null,}) {
  return _then(AutoUlt(
healerHpThreshold: null == healerHpThreshold ? _self.healerHpThreshold : healerHpThreshold // ignore: cast_nullable_to_non_nullable
as double,healerMaxWaitS: null == healerMaxWaitS ? _self.healerMaxWaitS : healerMaxWaitS // ignore: cast_nullable_to_non_nullable
as num,
  ));
}

}


/// Adds pattern-matching-related methods to [AutoUlt].
extension AutoUltPatterns on AutoUlt {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AutoUlt value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AutoUlt() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AutoUlt value)  $default,){
final _that = this;
switch (_that) {
case _AutoUlt():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AutoUlt value)?  $default,){
final _that = this;
switch (_that) {
case _AutoUlt() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double healerHpThreshold,  num healerMaxWaitS)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AutoUlt() when $default != null:
return $default(_that.healerHpThreshold,_that.healerMaxWaitS);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double healerHpThreshold,  num healerMaxWaitS)  $default,) {final _that = this;
switch (_that) {
case _AutoUlt():
return $default(_that.healerHpThreshold,_that.healerMaxWaitS);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double healerHpThreshold,  num healerMaxWaitS)?  $default,) {final _that = this;
switch (_that) {
case _AutoUlt() when $default != null:
return $default(_that.healerHpThreshold,_that.healerMaxWaitS);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AutoUlt implements AutoUlt {
  const _AutoUlt({required this.healerHpThreshold, required this.healerMaxWaitS});
  factory _AutoUlt.fromJson(Map<String, dynamic> json) => _$AutoUltFromJson(json);

@override final  double healerHpThreshold;
@override final  num healerMaxWaitS;

/// Create a copy of AutoUlt
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AutoUltCopyWith<_AutoUlt> get copyWith => __$AutoUltCopyWithImpl<_AutoUlt>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AutoUltToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AutoUlt&&(identical(other.healerHpThreshold, healerHpThreshold) || other.healerHpThreshold == healerHpThreshold)&&(identical(other.healerMaxWaitS, healerMaxWaitS) || other.healerMaxWaitS == healerMaxWaitS));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,healerHpThreshold,healerMaxWaitS);
}

@override
String toString() {
    return 'AutoUlt(healerHpThreshold: $healerHpThreshold, healerMaxWaitS: $healerMaxWaitS)';
}


}

/// @nodoc
abstract mixin class _$AutoUltCopyWith<$Res> implements $AutoUltCopyWith<$Res> {
  factory _$AutoUltCopyWith(_AutoUlt value, $Res Function(_AutoUlt) _then) = __$AutoUltCopyWithImpl;
@override @useResult
$Res call({
 double healerHpThreshold, num healerMaxWaitS
});




}
/// @nodoc
class __$AutoUltCopyWithImpl<$Res>
    implements _$AutoUltCopyWith<$Res> {
  __$AutoUltCopyWithImpl(this._self, this._then);

  final _AutoUlt _self;
  final $Res Function(_AutoUlt) _then;

/// Create a copy of AutoUlt
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? healerHpThreshold = null,Object? healerMaxWaitS = null,}) {
  return _then(_AutoUlt(
healerHpThreshold: null == healerHpThreshold ? _self.healerHpThreshold : healerHpThreshold // ignore: cast_nullable_to_non_nullable
as double,healerMaxWaitS: null == healerMaxWaitS ? _self.healerMaxWaitS : healerMaxWaitS // ignore: cast_nullable_to_non_nullable
as num,
  ));
}


}


/// @nodoc
mixin _$ChainRules {

 double get windowS; double get bonusPerLink; int get maxLinks;
/// Create a copy of ChainRules
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChainRulesCopyWith<ChainRules> get copyWith => _$ChainRulesCopyWithImpl<ChainRules>(this as ChainRules, _$identity);

  /// Serializes this ChainRules to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChainRules;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChainRules&&(identical(other.windowS, _this.windowS) || other.windowS == _this.windowS)&&(identical(other.bonusPerLink, _this.bonusPerLink) || other.bonusPerLink == _this.bonusPerLink)&&(identical(other.maxLinks, _this.maxLinks) || other.maxLinks == _this.maxLinks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChainRules;
  return Object.hash(runtimeType,_this.windowS,_this.bonusPerLink,_this.maxLinks);
}

@override
String toString() {
  final _this = this as ChainRules;
  return 'ChainRules(windowS: ${_this.windowS}, bonusPerLink: ${_this.bonusPerLink}, maxLinks: ${_this.maxLinks})';
}


}

/// @nodoc
abstract mixin class $ChainRulesCopyWith<$Res>  {
  factory $ChainRulesCopyWith(ChainRules value, $Res Function(ChainRules) _then) = _$ChainRulesCopyWithImpl;
@useResult
$Res call({
 double windowS, double bonusPerLink, int maxLinks
});




}
/// @nodoc
class _$ChainRulesCopyWithImpl<$Res>
    implements $ChainRulesCopyWith<$Res> {
  _$ChainRulesCopyWithImpl(this._self, this._then);

  final ChainRules _self;
  final $Res Function(ChainRules) _then;

/// Create a copy of ChainRules
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? windowS = null,Object? bonusPerLink = null,Object? maxLinks = null,}) {
  return _then(ChainRules(
windowS: null == windowS ? _self.windowS : windowS // ignore: cast_nullable_to_non_nullable
as double,bonusPerLink: null == bonusPerLink ? _self.bonusPerLink : bonusPerLink // ignore: cast_nullable_to_non_nullable
as double,maxLinks: null == maxLinks ? _self.maxLinks : maxLinks // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ChainRules].
extension ChainRulesPatterns on ChainRules {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChainRules value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChainRules() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChainRules value)  $default,){
final _that = this;
switch (_that) {
case _ChainRules():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChainRules value)?  $default,){
final _that = this;
switch (_that) {
case _ChainRules() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double windowS,  double bonusPerLink,  int maxLinks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChainRules() when $default != null:
return $default(_that.windowS,_that.bonusPerLink,_that.maxLinks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double windowS,  double bonusPerLink,  int maxLinks)  $default,) {final _that = this;
switch (_that) {
case _ChainRules():
return $default(_that.windowS,_that.bonusPerLink,_that.maxLinks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double windowS,  double bonusPerLink,  int maxLinks)?  $default,) {final _that = this;
switch (_that) {
case _ChainRules() when $default != null:
return $default(_that.windowS,_that.bonusPerLink,_that.maxLinks);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChainRules implements ChainRules {
  const _ChainRules({required this.windowS, required this.bonusPerLink, required this.maxLinks});
  factory _ChainRules.fromJson(Map<String, dynamic> json) => _$ChainRulesFromJson(json);

@override final  double windowS;
@override final  double bonusPerLink;
@override final  int maxLinks;

/// Create a copy of ChainRules
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChainRulesCopyWith<_ChainRules> get copyWith => __$ChainRulesCopyWithImpl<_ChainRules>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChainRulesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChainRules&&(identical(other.windowS, windowS) || other.windowS == windowS)&&(identical(other.bonusPerLink, bonusPerLink) || other.bonusPerLink == bonusPerLink)&&(identical(other.maxLinks, maxLinks) || other.maxLinks == maxLinks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,windowS,bonusPerLink,maxLinks);
}

@override
String toString() {
    return 'ChainRules(windowS: $windowS, bonusPerLink: $bonusPerLink, maxLinks: $maxLinks)';
}


}

/// @nodoc
abstract mixin class _$ChainRulesCopyWith<$Res> implements $ChainRulesCopyWith<$Res> {
  factory _$ChainRulesCopyWith(_ChainRules value, $Res Function(_ChainRules) _then) = __$ChainRulesCopyWithImpl;
@override @useResult
$Res call({
 double windowS, double bonusPerLink, int maxLinks
});




}
/// @nodoc
class __$ChainRulesCopyWithImpl<$Res>
    implements _$ChainRulesCopyWith<$Res> {
  __$ChainRulesCopyWithImpl(this._self, this._then);

  final _ChainRules _self;
  final $Res Function(_ChainRules) _then;

/// Create a copy of ChainRules
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? windowS = null,Object? bonusPerLink = null,Object? maxLinks = null,}) {
  return _then(_ChainRules(
windowS: null == windowS ? _self.windowS : windowS // ignore: cast_nullable_to_non_nullable
as double,bonusPerLink: null == bonusPerLink ? _self.bonusPerLink : bonusPerLink // ignore: cast_nullable_to_non_nullable
as double,maxLinks: null == maxLinks ? _self.maxLinks : maxLinks // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$WaveTransition {

 double get durationS; double get healPctMaxHp;
/// Create a copy of WaveTransition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaveTransitionCopyWith<WaveTransition> get copyWith => _$WaveTransitionCopyWithImpl<WaveTransition>(this as WaveTransition, _$identity);

  /// Serializes this WaveTransition to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WaveTransition;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaveTransition&&(identical(other.durationS, _this.durationS) || other.durationS == _this.durationS)&&(identical(other.healPctMaxHp, _this.healPctMaxHp) || other.healPctMaxHp == _this.healPctMaxHp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WaveTransition;
  return Object.hash(runtimeType,_this.durationS,_this.healPctMaxHp);
}

@override
String toString() {
  final _this = this as WaveTransition;
  return 'WaveTransition(durationS: ${_this.durationS}, healPctMaxHp: ${_this.healPctMaxHp})';
}


}

/// @nodoc
abstract mixin class $WaveTransitionCopyWith<$Res>  {
  factory $WaveTransitionCopyWith(WaveTransition value, $Res Function(WaveTransition) _then) = _$WaveTransitionCopyWithImpl;
@useResult
$Res call({
 double durationS, double healPctMaxHp
});




}
/// @nodoc
class _$WaveTransitionCopyWithImpl<$Res>
    implements $WaveTransitionCopyWith<$Res> {
  _$WaveTransitionCopyWithImpl(this._self, this._then);

  final WaveTransition _self;
  final $Res Function(WaveTransition) _then;

/// Create a copy of WaveTransition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? durationS = null,Object? healPctMaxHp = null,}) {
  return _then(WaveTransition(
durationS: null == durationS ? _self.durationS : durationS // ignore: cast_nullable_to_non_nullable
as double,healPctMaxHp: null == healPctMaxHp ? _self.healPctMaxHp : healPctMaxHp // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [WaveTransition].
extension WaveTransitionPatterns on WaveTransition {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WaveTransition value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WaveTransition() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WaveTransition value)  $default,){
final _that = this;
switch (_that) {
case _WaveTransition():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WaveTransition value)?  $default,){
final _that = this;
switch (_that) {
case _WaveTransition() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double durationS,  double healPctMaxHp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WaveTransition() when $default != null:
return $default(_that.durationS,_that.healPctMaxHp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double durationS,  double healPctMaxHp)  $default,) {final _that = this;
switch (_that) {
case _WaveTransition():
return $default(_that.durationS,_that.healPctMaxHp);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double durationS,  double healPctMaxHp)?  $default,) {final _that = this;
switch (_that) {
case _WaveTransition() when $default != null:
return $default(_that.durationS,_that.healPctMaxHp);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WaveTransition implements WaveTransition {
  const _WaveTransition({required this.durationS, required this.healPctMaxHp});
  factory _WaveTransition.fromJson(Map<String, dynamic> json) => _$WaveTransitionFromJson(json);

@override final  double durationS;
@override final  double healPctMaxHp;

/// Create a copy of WaveTransition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WaveTransitionCopyWith<_WaveTransition> get copyWith => __$WaveTransitionCopyWithImpl<_WaveTransition>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WaveTransitionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WaveTransition&&(identical(other.durationS, durationS) || other.durationS == durationS)&&(identical(other.healPctMaxHp, healPctMaxHp) || other.healPctMaxHp == healPctMaxHp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,durationS,healPctMaxHp);
}

@override
String toString() {
    return 'WaveTransition(durationS: $durationS, healPctMaxHp: $healPctMaxHp)';
}


}

/// @nodoc
abstract mixin class _$WaveTransitionCopyWith<$Res> implements $WaveTransitionCopyWith<$Res> {
  factory _$WaveTransitionCopyWith(_WaveTransition value, $Res Function(_WaveTransition) _then) = __$WaveTransitionCopyWithImpl;
@override @useResult
$Res call({
 double durationS, double healPctMaxHp
});




}
/// @nodoc
class __$WaveTransitionCopyWithImpl<$Res>
    implements _$WaveTransitionCopyWith<$Res> {
  __$WaveTransitionCopyWithImpl(this._self, this._then);

  final _WaveTransition _self;
  final $Res Function(_WaveTransition) _then;

/// Create a copy of WaveTransition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? durationS = null,Object? healPctMaxHp = null,}) {
  return _then(_WaveTransition(
durationS: null == durationS ? _self.durationS : durationS // ignore: cast_nullable_to_non_nullable
as double,healPctMaxHp: null == healPctMaxHp ? _self.healPctMaxHp : healPctMaxHp // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$ReviveRules {

 double get hpPct; num get energy;
/// Create a copy of ReviveRules
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReviveRulesCopyWith<ReviveRules> get copyWith => _$ReviveRulesCopyWithImpl<ReviveRules>(this as ReviveRules, _$identity);

  /// Serializes this ReviveRules to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReviveRules;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviveRules&&(identical(other.hpPct, _this.hpPct) || other.hpPct == _this.hpPct)&&(identical(other.energy, _this.energy) || other.energy == _this.energy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReviveRules;
  return Object.hash(runtimeType,_this.hpPct,_this.energy);
}

@override
String toString() {
  final _this = this as ReviveRules;
  return 'ReviveRules(hpPct: ${_this.hpPct}, energy: ${_this.energy})';
}


}

/// @nodoc
abstract mixin class $ReviveRulesCopyWith<$Res>  {
  factory $ReviveRulesCopyWith(ReviveRules value, $Res Function(ReviveRules) _then) = _$ReviveRulesCopyWithImpl;
@useResult
$Res call({
 double hpPct, num energy
});




}
/// @nodoc
class _$ReviveRulesCopyWithImpl<$Res>
    implements $ReviveRulesCopyWith<$Res> {
  _$ReviveRulesCopyWithImpl(this._self, this._then);

  final ReviveRules _self;
  final $Res Function(ReviveRules) _then;

/// Create a copy of ReviveRules
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? hpPct = null,Object? energy = null,}) {
  return _then(ReviveRules(
hpPct: null == hpPct ? _self.hpPct : hpPct // ignore: cast_nullable_to_non_nullable
as double,energy: null == energy ? _self.energy : energy // ignore: cast_nullable_to_non_nullable
as num,
  ));
}

}


/// Adds pattern-matching-related methods to [ReviveRules].
extension ReviveRulesPatterns on ReviveRules {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReviveRules value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReviveRules() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReviveRules value)  $default,){
final _that = this;
switch (_that) {
case _ReviveRules():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReviveRules value)?  $default,){
final _that = this;
switch (_that) {
case _ReviveRules() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double hpPct,  num energy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReviveRules() when $default != null:
return $default(_that.hpPct,_that.energy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double hpPct,  num energy)  $default,) {final _that = this;
switch (_that) {
case _ReviveRules():
return $default(_that.hpPct,_that.energy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double hpPct,  num energy)?  $default,) {final _that = this;
switch (_that) {
case _ReviveRules() when $default != null:
return $default(_that.hpPct,_that.energy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReviveRules implements ReviveRules {
  const _ReviveRules({required this.hpPct, required this.energy});
  factory _ReviveRules.fromJson(Map<String, dynamic> json) => _$ReviveRulesFromJson(json);

@override final  double hpPct;
@override final  num energy;

/// Create a copy of ReviveRules
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReviveRulesCopyWith<_ReviveRules> get copyWith => __$ReviveRulesCopyWithImpl<_ReviveRules>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReviveRulesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReviveRules&&(identical(other.hpPct, hpPct) || other.hpPct == hpPct)&&(identical(other.energy, energy) || other.energy == energy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,hpPct,energy);
}

@override
String toString() {
    return 'ReviveRules(hpPct: $hpPct, energy: $energy)';
}


}

/// @nodoc
abstract mixin class _$ReviveRulesCopyWith<$Res> implements $ReviveRulesCopyWith<$Res> {
  factory _$ReviveRulesCopyWith(_ReviveRules value, $Res Function(_ReviveRules) _then) = __$ReviveRulesCopyWithImpl;
@override @useResult
$Res call({
 double hpPct, num energy
});




}
/// @nodoc
class __$ReviveRulesCopyWithImpl<$Res>
    implements _$ReviveRulesCopyWith<$Res> {
  __$ReviveRulesCopyWithImpl(this._self, this._then);

  final _ReviveRules _self;
  final $Res Function(_ReviveRules) _then;

/// Create a copy of ReviveRules
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? hpPct = null,Object? energy = null,}) {
  return _then(_ReviveRules(
hpPct: null == hpPct ? _self.hpPct : hpPct // ignore: cast_nullable_to_non_nullable
as double,energy: null == energy ? _self.energy : energy // ignore: cast_nullable_to_non_nullable
as num,
  ));
}


}


/// @nodoc
mixin _$PowerConstants {

 double get hpDiv; double get atkMult; double get defMult; double get skillLevelBonus; double get petFactorL1; double get petFactorL60;
/// Create a copy of PowerConstants
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PowerConstantsCopyWith<PowerConstants> get copyWith => _$PowerConstantsCopyWithImpl<PowerConstants>(this as PowerConstants, _$identity);

  /// Serializes this PowerConstants to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PowerConstants;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PowerConstants&&(identical(other.hpDiv, _this.hpDiv) || other.hpDiv == _this.hpDiv)&&(identical(other.atkMult, _this.atkMult) || other.atkMult == _this.atkMult)&&(identical(other.defMult, _this.defMult) || other.defMult == _this.defMult)&&(identical(other.skillLevelBonus, _this.skillLevelBonus) || other.skillLevelBonus == _this.skillLevelBonus)&&(identical(other.petFactorL1, _this.petFactorL1) || other.petFactorL1 == _this.petFactorL1)&&(identical(other.petFactorL60, _this.petFactorL60) || other.petFactorL60 == _this.petFactorL60));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PowerConstants;
  return Object.hash(runtimeType,_this.hpDiv,_this.atkMult,_this.defMult,_this.skillLevelBonus,_this.petFactorL1,_this.petFactorL60);
}

@override
String toString() {
  final _this = this as PowerConstants;
  return 'PowerConstants(hpDiv: ${_this.hpDiv}, atkMult: ${_this.atkMult}, defMult: ${_this.defMult}, skillLevelBonus: ${_this.skillLevelBonus}, petFactorL1: ${_this.petFactorL1}, petFactorL60: ${_this.petFactorL60})';
}


}

/// @nodoc
abstract mixin class $PowerConstantsCopyWith<$Res>  {
  factory $PowerConstantsCopyWith(PowerConstants value, $Res Function(PowerConstants) _then) = _$PowerConstantsCopyWithImpl;
@useResult
$Res call({
 double hpDiv, double atkMult, double defMult, double skillLevelBonus, double petFactorL1, double petFactorL60
});




}
/// @nodoc
class _$PowerConstantsCopyWithImpl<$Res>
    implements $PowerConstantsCopyWith<$Res> {
  _$PowerConstantsCopyWithImpl(this._self, this._then);

  final PowerConstants _self;
  final $Res Function(PowerConstants) _then;

/// Create a copy of PowerConstants
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? hpDiv = null,Object? atkMult = null,Object? defMult = null,Object? skillLevelBonus = null,Object? petFactorL1 = null,Object? petFactorL60 = null,}) {
  return _then(PowerConstants(
hpDiv: null == hpDiv ? _self.hpDiv : hpDiv // ignore: cast_nullable_to_non_nullable
as double,atkMult: null == atkMult ? _self.atkMult : atkMult // ignore: cast_nullable_to_non_nullable
as double,defMult: null == defMult ? _self.defMult : defMult // ignore: cast_nullable_to_non_nullable
as double,skillLevelBonus: null == skillLevelBonus ? _self.skillLevelBonus : skillLevelBonus // ignore: cast_nullable_to_non_nullable
as double,petFactorL1: null == petFactorL1 ? _self.petFactorL1 : petFactorL1 // ignore: cast_nullable_to_non_nullable
as double,petFactorL60: null == petFactorL60 ? _self.petFactorL60 : petFactorL60 // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [PowerConstants].
extension PowerConstantsPatterns on PowerConstants {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PowerConstants value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PowerConstants() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PowerConstants value)  $default,){
final _that = this;
switch (_that) {
case _PowerConstants():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PowerConstants value)?  $default,){
final _that = this;
switch (_that) {
case _PowerConstants() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double hpDiv,  double atkMult,  double defMult,  double skillLevelBonus,  double petFactorL1,  double petFactorL60)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PowerConstants() when $default != null:
return $default(_that.hpDiv,_that.atkMult,_that.defMult,_that.skillLevelBonus,_that.petFactorL1,_that.petFactorL60);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double hpDiv,  double atkMult,  double defMult,  double skillLevelBonus,  double petFactorL1,  double petFactorL60)  $default,) {final _that = this;
switch (_that) {
case _PowerConstants():
return $default(_that.hpDiv,_that.atkMult,_that.defMult,_that.skillLevelBonus,_that.petFactorL1,_that.petFactorL60);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double hpDiv,  double atkMult,  double defMult,  double skillLevelBonus,  double petFactorL1,  double petFactorL60)?  $default,) {final _that = this;
switch (_that) {
case _PowerConstants() when $default != null:
return $default(_that.hpDiv,_that.atkMult,_that.defMult,_that.skillLevelBonus,_that.petFactorL1,_that.petFactorL60);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PowerConstants implements PowerConstants {
  const _PowerConstants({required this.hpDiv, required this.atkMult, required this.defMult, required this.skillLevelBonus, required this.petFactorL1, required this.petFactorL60});
  factory _PowerConstants.fromJson(Map<String, dynamic> json) => _$PowerConstantsFromJson(json);

@override final  double hpDiv;
@override final  double atkMult;
@override final  double defMult;
@override final  double skillLevelBonus;
@override final  double petFactorL1;
@override final  double petFactorL60;

/// Create a copy of PowerConstants
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PowerConstantsCopyWith<_PowerConstants> get copyWith => __$PowerConstantsCopyWithImpl<_PowerConstants>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PowerConstantsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PowerConstants&&(identical(other.hpDiv, hpDiv) || other.hpDiv == hpDiv)&&(identical(other.atkMult, atkMult) || other.atkMult == atkMult)&&(identical(other.defMult, defMult) || other.defMult == defMult)&&(identical(other.skillLevelBonus, skillLevelBonus) || other.skillLevelBonus == skillLevelBonus)&&(identical(other.petFactorL1, petFactorL1) || other.petFactorL1 == petFactorL1)&&(identical(other.petFactorL60, petFactorL60) || other.petFactorL60 == petFactorL60));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,hpDiv,atkMult,defMult,skillLevelBonus,petFactorL1,petFactorL60);
}

@override
String toString() {
    return 'PowerConstants(hpDiv: $hpDiv, atkMult: $atkMult, defMult: $defMult, skillLevelBonus: $skillLevelBonus, petFactorL1: $petFactorL1, petFactorL60: $petFactorL60)';
}


}

/// @nodoc
abstract mixin class _$PowerConstantsCopyWith<$Res> implements $PowerConstantsCopyWith<$Res> {
  factory _$PowerConstantsCopyWith(_PowerConstants value, $Res Function(_PowerConstants) _then) = __$PowerConstantsCopyWithImpl;
@override @useResult
$Res call({
 double hpDiv, double atkMult, double defMult, double skillLevelBonus, double petFactorL1, double petFactorL60
});




}
/// @nodoc
class __$PowerConstantsCopyWithImpl<$Res>
    implements _$PowerConstantsCopyWith<$Res> {
  __$PowerConstantsCopyWithImpl(this._self, this._then);

  final _PowerConstants _self;
  final $Res Function(_PowerConstants) _then;

/// Create a copy of PowerConstants
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? hpDiv = null,Object? atkMult = null,Object? defMult = null,Object? skillLevelBonus = null,Object? petFactorL1 = null,Object? petFactorL60 = null,}) {
  return _then(_PowerConstants(
hpDiv: null == hpDiv ? _self.hpDiv : hpDiv // ignore: cast_nullable_to_non_nullable
as double,atkMult: null == atkMult ? _self.atkMult : atkMult // ignore: cast_nullable_to_non_nullable
as double,defMult: null == defMult ? _self.defMult : defMult // ignore: cast_nullable_to_non_nullable
as double,skillLevelBonus: null == skillLevelBonus ? _self.skillLevelBonus : skillLevelBonus // ignore: cast_nullable_to_non_nullable
as double,petFactorL1: null == petFactorL1 ? _self.petFactorL1 : petFactorL1 // ignore: cast_nullable_to_non_nullable
as double,petFactorL60: null == petFactorL60 ? _self.petFactorL60 : petFactorL60 // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$SourceRef {

 String get source;
/// Create a copy of SourceRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SourceRefCopyWith<SourceRef> get copyWith => _$SourceRefCopyWithImpl<SourceRef>(this as SourceRef, _$identity);

  /// Serializes this SourceRef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SourceRef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SourceRef&&(identical(other.source, _this.source) || other.source == _this.source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SourceRef;
  return Object.hash(runtimeType,_this.source);
}

@override
String toString() {
  final _this = this as SourceRef;
  return 'SourceRef(source: ${_this.source})';
}


}

/// @nodoc
abstract mixin class $SourceRefCopyWith<$Res>  {
  factory $SourceRefCopyWith(SourceRef value, $Res Function(SourceRef) _then) = _$SourceRefCopyWithImpl;
@useResult
$Res call({
 String source
});




}
/// @nodoc
class _$SourceRefCopyWithImpl<$Res>
    implements $SourceRefCopyWith<$Res> {
  _$SourceRefCopyWithImpl(this._self, this._then);

  final SourceRef _self;
  final $Res Function(SourceRef) _then;

/// Create a copy of SourceRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? source = null,}) {
  return _then(SourceRef(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SourceRef].
extension SourceRefPatterns on SourceRef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SourceRef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SourceRef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SourceRef value)  $default,){
final _that = this;
switch (_that) {
case _SourceRef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SourceRef value)?  $default,){
final _that = this;
switch (_that) {
case _SourceRef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String source)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SourceRef() when $default != null:
return $default(_that.source);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String source)  $default,) {final _that = this;
switch (_that) {
case _SourceRef():
return $default(_that.source);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String source)?  $default,) {final _that = this;
switch (_that) {
case _SourceRef() when $default != null:
return $default(_that.source);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SourceRef implements SourceRef {
  const _SourceRef({required this.source});
  factory _SourceRef.fromJson(Map<String, dynamic> json) => _$SourceRefFromJson(json);

@override final  String source;

/// Create a copy of SourceRef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SourceRefCopyWith<_SourceRef> get copyWith => __$SourceRefCopyWithImpl<_SourceRef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SourceRefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SourceRef&&(identical(other.source, source) || other.source == source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,source);
}

@override
String toString() {
    return 'SourceRef(source: $source)';
}


}

/// @nodoc
abstract mixin class _$SourceRefCopyWith<$Res> implements $SourceRefCopyWith<$Res> {
  factory _$SourceRefCopyWith(_SourceRef value, $Res Function(_SourceRef) _then) = __$SourceRefCopyWithImpl;
@override @useResult
$Res call({
 String source
});




}
/// @nodoc
class __$SourceRefCopyWithImpl<$Res>
    implements _$SourceRefCopyWith<$Res> {
  __$SourceRefCopyWithImpl(this._self, this._then);

  final _SourceRef _self;
  final $Res Function(_SourceRef) _then;

/// Create a copy of SourceRef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? source = null,}) {
  return _then(_SourceRef(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PowerColours {

 double get greenAt; double get yellowAt;
/// Create a copy of PowerColours
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PowerColoursCopyWith<PowerColours> get copyWith => _$PowerColoursCopyWithImpl<PowerColours>(this as PowerColours, _$identity);

  /// Serializes this PowerColours to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PowerColours;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PowerColours&&(identical(other.greenAt, _this.greenAt) || other.greenAt == _this.greenAt)&&(identical(other.yellowAt, _this.yellowAt) || other.yellowAt == _this.yellowAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PowerColours;
  return Object.hash(runtimeType,_this.greenAt,_this.yellowAt);
}

@override
String toString() {
  final _this = this as PowerColours;
  return 'PowerColours(greenAt: ${_this.greenAt}, yellowAt: ${_this.yellowAt})';
}


}

/// @nodoc
abstract mixin class $PowerColoursCopyWith<$Res>  {
  factory $PowerColoursCopyWith(PowerColours value, $Res Function(PowerColours) _then) = _$PowerColoursCopyWithImpl;
@useResult
$Res call({
 double greenAt, double yellowAt
});




}
/// @nodoc
class _$PowerColoursCopyWithImpl<$Res>
    implements $PowerColoursCopyWith<$Res> {
  _$PowerColoursCopyWithImpl(this._self, this._then);

  final PowerColours _self;
  final $Res Function(PowerColours) _then;

/// Create a copy of PowerColours
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? greenAt = null,Object? yellowAt = null,}) {
  return _then(PowerColours(
greenAt: null == greenAt ? _self.greenAt : greenAt // ignore: cast_nullable_to_non_nullable
as double,yellowAt: null == yellowAt ? _self.yellowAt : yellowAt // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [PowerColours].
extension PowerColoursPatterns on PowerColours {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PowerColours value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PowerColours() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PowerColours value)  $default,){
final _that = this;
switch (_that) {
case _PowerColours():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PowerColours value)?  $default,){
final _that = this;
switch (_that) {
case _PowerColours() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double greenAt,  double yellowAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PowerColours() when $default != null:
return $default(_that.greenAt,_that.yellowAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double greenAt,  double yellowAt)  $default,) {final _that = this;
switch (_that) {
case _PowerColours():
return $default(_that.greenAt,_that.yellowAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double greenAt,  double yellowAt)?  $default,) {final _that = this;
switch (_that) {
case _PowerColours() when $default != null:
return $default(_that.greenAt,_that.yellowAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PowerColours implements PowerColours {
  const _PowerColours({required this.greenAt, required this.yellowAt});
  factory _PowerColours.fromJson(Map<String, dynamic> json) => _$PowerColoursFromJson(json);

@override final  double greenAt;
@override final  double yellowAt;

/// Create a copy of PowerColours
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PowerColoursCopyWith<_PowerColours> get copyWith => __$PowerColoursCopyWithImpl<_PowerColours>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PowerColoursToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PowerColours&&(identical(other.greenAt, greenAt) || other.greenAt == greenAt)&&(identical(other.yellowAt, yellowAt) || other.yellowAt == yellowAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,greenAt,yellowAt);
}

@override
String toString() {
    return 'PowerColours(greenAt: $greenAt, yellowAt: $yellowAt)';
}


}

/// @nodoc
abstract mixin class _$PowerColoursCopyWith<$Res> implements $PowerColoursCopyWith<$Res> {
  factory _$PowerColoursCopyWith(_PowerColours value, $Res Function(_PowerColours) _then) = __$PowerColoursCopyWithImpl;
@override @useResult
$Res call({
 double greenAt, double yellowAt
});




}
/// @nodoc
class __$PowerColoursCopyWithImpl<$Res>
    implements _$PowerColoursCopyWith<$Res> {
  __$PowerColoursCopyWithImpl(this._self, this._then);

  final _PowerColours _self;
  final $Res Function(_PowerColours) _then;

/// Create a copy of PowerColours
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? greenAt = null,Object? yellowAt = null,}) {
  return _then(_PowerColours(
greenAt: null == greenAt ? _self.greenAt : greenAt // ignore: cast_nullable_to_non_nullable
as double,yellowAt: null == yellowAt ? _self.yellowAt : yellowAt // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$CombatConstants {

 int get version; String get source; Map<String, RoleTemplate> get roles; HybridBlend get hybridBlend; double get tweakLimit; Map<int, TierInfo> get tiers; double get levelFactorPerLevel; Map<int, double> get ascensionMult; Map<int, double> get ascensionPassiveMult; double get shinyMult; StatCaps get caps; double get attackIntervalBaseS; List<double> get firstAttackJitterS; Mitigation get mitigation; ElementMult get elementMult; double get elementCritBonus; num get shieldDefaultS; EnergyRules get energy; AutoUlt get autoUlt;/// Keys are tiers "1"–"5" plus "chain" and "auto".
 Map<String, double> get hitStopS; ChainRules get chain; WaveTransition get waveTransition; ReviveRules get revive; double get bossControlDurationMult; double get skillLevelBonusPerLevel; int get skillLevelMax; PowerConstants get power; SourceRef get recommendedPower; PowerColours get powerColours; double get enemyGrowth; double get enemyCrit; String get enemyMechanicCharge;
/// Create a copy of CombatConstants
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CombatConstantsCopyWith<CombatConstants> get copyWith => _$CombatConstantsCopyWithImpl<CombatConstants>(this as CombatConstants, _$identity);

  /// Serializes this CombatConstants to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CombatConstants;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CombatConstants&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.source, _this.source) || other.source == _this.source)&&const DeepCollectionEquality().equals(other.roles, _this.roles)&&(identical(other.hybridBlend, _this.hybridBlend) || other.hybridBlend == _this.hybridBlend)&&(identical(other.tweakLimit, _this.tweakLimit) || other.tweakLimit == _this.tweakLimit)&&const DeepCollectionEquality().equals(other.tiers, _this.tiers)&&(identical(other.levelFactorPerLevel, _this.levelFactorPerLevel) || other.levelFactorPerLevel == _this.levelFactorPerLevel)&&const DeepCollectionEquality().equals(other.ascensionMult, _this.ascensionMult)&&const DeepCollectionEquality().equals(other.ascensionPassiveMult, _this.ascensionPassiveMult)&&(identical(other.shinyMult, _this.shinyMult) || other.shinyMult == _this.shinyMult)&&(identical(other.caps, _this.caps) || other.caps == _this.caps)&&(identical(other.attackIntervalBaseS, _this.attackIntervalBaseS) || other.attackIntervalBaseS == _this.attackIntervalBaseS)&&const DeepCollectionEquality().equals(other.firstAttackJitterS, _this.firstAttackJitterS)&&(identical(other.mitigation, _this.mitigation) || other.mitigation == _this.mitigation)&&(identical(other.elementMult, _this.elementMult) || other.elementMult == _this.elementMult)&&(identical(other.elementCritBonus, _this.elementCritBonus) || other.elementCritBonus == _this.elementCritBonus)&&(identical(other.shieldDefaultS, _this.shieldDefaultS) || other.shieldDefaultS == _this.shieldDefaultS)&&(identical(other.energy, _this.energy) || other.energy == _this.energy)&&(identical(other.autoUlt, _this.autoUlt) || other.autoUlt == _this.autoUlt)&&const DeepCollectionEquality().equals(other.hitStopS, _this.hitStopS)&&(identical(other.chain, _this.chain) || other.chain == _this.chain)&&(identical(other.waveTransition, _this.waveTransition) || other.waveTransition == _this.waveTransition)&&(identical(other.revive, _this.revive) || other.revive == _this.revive)&&(identical(other.bossControlDurationMult, _this.bossControlDurationMult) || other.bossControlDurationMult == _this.bossControlDurationMult)&&(identical(other.skillLevelBonusPerLevel, _this.skillLevelBonusPerLevel) || other.skillLevelBonusPerLevel == _this.skillLevelBonusPerLevel)&&(identical(other.skillLevelMax, _this.skillLevelMax) || other.skillLevelMax == _this.skillLevelMax)&&(identical(other.power, _this.power) || other.power == _this.power)&&(identical(other.recommendedPower, _this.recommendedPower) || other.recommendedPower == _this.recommendedPower)&&(identical(other.powerColours, _this.powerColours) || other.powerColours == _this.powerColours)&&(identical(other.enemyGrowth, _this.enemyGrowth) || other.enemyGrowth == _this.enemyGrowth)&&(identical(other.enemyCrit, _this.enemyCrit) || other.enemyCrit == _this.enemyCrit)&&(identical(other.enemyMechanicCharge, _this.enemyMechanicCharge) || other.enemyMechanicCharge == _this.enemyMechanicCharge));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CombatConstants;
  return Object.hashAll([runtimeType,_this.version,_this.source,const DeepCollectionEquality().hash(_this.roles),_this.hybridBlend,_this.tweakLimit,const DeepCollectionEquality().hash(_this.tiers),_this.levelFactorPerLevel,const DeepCollectionEquality().hash(_this.ascensionMult),const DeepCollectionEquality().hash(_this.ascensionPassiveMult),_this.shinyMult,_this.caps,_this.attackIntervalBaseS,const DeepCollectionEquality().hash(_this.firstAttackJitterS),_this.mitigation,_this.elementMult,_this.elementCritBonus,_this.shieldDefaultS,_this.energy,_this.autoUlt,const DeepCollectionEquality().hash(_this.hitStopS),_this.chain,_this.waveTransition,_this.revive,_this.bossControlDurationMult,_this.skillLevelBonusPerLevel,_this.skillLevelMax,_this.power,_this.recommendedPower,_this.powerColours,_this.enemyGrowth,_this.enemyCrit,_this.enemyMechanicCharge]);
}

@override
String toString() {
  final _this = this as CombatConstants;
  return 'CombatConstants(version: ${_this.version}, source: ${_this.source}, roles: ${_this.roles}, hybridBlend: ${_this.hybridBlend}, tweakLimit: ${_this.tweakLimit}, tiers: ${_this.tiers}, levelFactorPerLevel: ${_this.levelFactorPerLevel}, ascensionMult: ${_this.ascensionMult}, ascensionPassiveMult: ${_this.ascensionPassiveMult}, shinyMult: ${_this.shinyMult}, caps: ${_this.caps}, attackIntervalBaseS: ${_this.attackIntervalBaseS}, firstAttackJitterS: ${_this.firstAttackJitterS}, mitigation: ${_this.mitigation}, elementMult: ${_this.elementMult}, elementCritBonus: ${_this.elementCritBonus}, shieldDefaultS: ${_this.shieldDefaultS}, energy: ${_this.energy}, autoUlt: ${_this.autoUlt}, hitStopS: ${_this.hitStopS}, chain: ${_this.chain}, waveTransition: ${_this.waveTransition}, revive: ${_this.revive}, bossControlDurationMult: ${_this.bossControlDurationMult}, skillLevelBonusPerLevel: ${_this.skillLevelBonusPerLevel}, skillLevelMax: ${_this.skillLevelMax}, power: ${_this.power}, recommendedPower: ${_this.recommendedPower}, powerColours: ${_this.powerColours}, enemyGrowth: ${_this.enemyGrowth}, enemyCrit: ${_this.enemyCrit}, enemyMechanicCharge: ${_this.enemyMechanicCharge})';
}


}

/// @nodoc
abstract mixin class $CombatConstantsCopyWith<$Res>  {
  factory $CombatConstantsCopyWith(CombatConstants value, $Res Function(CombatConstants) _then) = _$CombatConstantsCopyWithImpl;
@useResult
$Res call({
 int version, String source, Map<String, RoleTemplate> roles, HybridBlend hybridBlend, double tweakLimit, Map<int, TierInfo> tiers, double levelFactorPerLevel, Map<int, double> ascensionMult, Map<int, double> ascensionPassiveMult, double shinyMult, StatCaps caps, double attackIntervalBaseS, List<double> firstAttackJitterS, Mitigation mitigation, ElementMult elementMult, double elementCritBonus, num shieldDefaultS, EnergyRules energy, AutoUlt autoUlt, Map<String, double> hitStopS, ChainRules chain, WaveTransition waveTransition, ReviveRules revive, double bossControlDurationMult, double skillLevelBonusPerLevel, int skillLevelMax, PowerConstants power, SourceRef recommendedPower, PowerColours powerColours, double enemyGrowth, double enemyCrit, String enemyMechanicCharge
});


$HybridBlendCopyWith<$Res> get hybridBlend;$StatCapsCopyWith<$Res> get caps;$MitigationCopyWith<$Res> get mitigation;$ElementMultCopyWith<$Res> get elementMult;$EnergyRulesCopyWith<$Res> get energy;$AutoUltCopyWith<$Res> get autoUlt;$ChainRulesCopyWith<$Res> get chain;$WaveTransitionCopyWith<$Res> get waveTransition;$ReviveRulesCopyWith<$Res> get revive;$PowerConstantsCopyWith<$Res> get power;$SourceRefCopyWith<$Res> get recommendedPower;$PowerColoursCopyWith<$Res> get powerColours;

}
/// @nodoc
class _$CombatConstantsCopyWithImpl<$Res>
    implements $CombatConstantsCopyWith<$Res> {
  _$CombatConstantsCopyWithImpl(this._self, this._then);

  final CombatConstants _self;
  final $Res Function(CombatConstants) _then;

/// Create a copy of CombatConstants
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? version = null,Object? source = null,Object? roles = null,Object? hybridBlend = null,Object? tweakLimit = null,Object? tiers = null,Object? levelFactorPerLevel = null,Object? ascensionMult = null,Object? ascensionPassiveMult = null,Object? shinyMult = null,Object? caps = null,Object? attackIntervalBaseS = null,Object? firstAttackJitterS = null,Object? mitigation = null,Object? elementMult = null,Object? elementCritBonus = null,Object? shieldDefaultS = null,Object? energy = null,Object? autoUlt = null,Object? hitStopS = null,Object? chain = null,Object? waveTransition = null,Object? revive = null,Object? bossControlDurationMult = null,Object? skillLevelBonusPerLevel = null,Object? skillLevelMax = null,Object? power = null,Object? recommendedPower = null,Object? powerColours = null,Object? enemyGrowth = null,Object? enemyCrit = null,Object? enemyMechanicCharge = null,}) {
  return _then(CombatConstants(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,roles: null == roles ? _self.roles : roles // ignore: cast_nullable_to_non_nullable
as Map<String, RoleTemplate>,hybridBlend: null == hybridBlend ? _self.hybridBlend : hybridBlend // ignore: cast_nullable_to_non_nullable
as HybridBlend,tweakLimit: null == tweakLimit ? _self.tweakLimit : tweakLimit // ignore: cast_nullable_to_non_nullable
as double,tiers: null == tiers ? _self.tiers : tiers // ignore: cast_nullable_to_non_nullable
as Map<int, TierInfo>,levelFactorPerLevel: null == levelFactorPerLevel ? _self.levelFactorPerLevel : levelFactorPerLevel // ignore: cast_nullable_to_non_nullable
as double,ascensionMult: null == ascensionMult ? _self.ascensionMult : ascensionMult // ignore: cast_nullable_to_non_nullable
as Map<int, double>,ascensionPassiveMult: null == ascensionPassiveMult ? _self.ascensionPassiveMult : ascensionPassiveMult // ignore: cast_nullable_to_non_nullable
as Map<int, double>,shinyMult: null == shinyMult ? _self.shinyMult : shinyMult // ignore: cast_nullable_to_non_nullable
as double,caps: null == caps ? _self.caps : caps // ignore: cast_nullable_to_non_nullable
as StatCaps,attackIntervalBaseS: null == attackIntervalBaseS ? _self.attackIntervalBaseS : attackIntervalBaseS // ignore: cast_nullable_to_non_nullable
as double,firstAttackJitterS: null == firstAttackJitterS ? _self.firstAttackJitterS : firstAttackJitterS // ignore: cast_nullable_to_non_nullable
as List<double>,mitigation: null == mitigation ? _self.mitigation : mitigation // ignore: cast_nullable_to_non_nullable
as Mitigation,elementMult: null == elementMult ? _self.elementMult : elementMult // ignore: cast_nullable_to_non_nullable
as ElementMult,elementCritBonus: null == elementCritBonus ? _self.elementCritBonus : elementCritBonus // ignore: cast_nullable_to_non_nullable
as double,shieldDefaultS: null == shieldDefaultS ? _self.shieldDefaultS : shieldDefaultS // ignore: cast_nullable_to_non_nullable
as num,energy: null == energy ? _self.energy : energy // ignore: cast_nullable_to_non_nullable
as EnergyRules,autoUlt: null == autoUlt ? _self.autoUlt : autoUlt // ignore: cast_nullable_to_non_nullable
as AutoUlt,hitStopS: null == hitStopS ? _self.hitStopS : hitStopS // ignore: cast_nullable_to_non_nullable
as Map<String, double>,chain: null == chain ? _self.chain : chain // ignore: cast_nullable_to_non_nullable
as ChainRules,waveTransition: null == waveTransition ? _self.waveTransition : waveTransition // ignore: cast_nullable_to_non_nullable
as WaveTransition,revive: null == revive ? _self.revive : revive // ignore: cast_nullable_to_non_nullable
as ReviveRules,bossControlDurationMult: null == bossControlDurationMult ? _self.bossControlDurationMult : bossControlDurationMult // ignore: cast_nullable_to_non_nullable
as double,skillLevelBonusPerLevel: null == skillLevelBonusPerLevel ? _self.skillLevelBonusPerLevel : skillLevelBonusPerLevel // ignore: cast_nullable_to_non_nullable
as double,skillLevelMax: null == skillLevelMax ? _self.skillLevelMax : skillLevelMax // ignore: cast_nullable_to_non_nullable
as int,power: null == power ? _self.power : power // ignore: cast_nullable_to_non_nullable
as PowerConstants,recommendedPower: null == recommendedPower ? _self.recommendedPower : recommendedPower // ignore: cast_nullable_to_non_nullable
as SourceRef,powerColours: null == powerColours ? _self.powerColours : powerColours // ignore: cast_nullable_to_non_nullable
as PowerColours,enemyGrowth: null == enemyGrowth ? _self.enemyGrowth : enemyGrowth // ignore: cast_nullable_to_non_nullable
as double,enemyCrit: null == enemyCrit ? _self.enemyCrit : enemyCrit // ignore: cast_nullable_to_non_nullable
as double,enemyMechanicCharge: null == enemyMechanicCharge ? _self.enemyMechanicCharge : enemyMechanicCharge // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of CombatConstants
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HybridBlendCopyWith<$Res> get hybridBlend {
  
  return $HybridBlendCopyWith<$Res>(_self.hybridBlend, (value) {
    return _then(_self.copyWith(hybridBlend: value));
  });
}/// Create a copy of CombatConstants
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatCapsCopyWith<$Res> get caps {
  
  return $StatCapsCopyWith<$Res>(_self.caps, (value) {
    return _then(_self.copyWith(caps: value));
  });
}/// Create a copy of CombatConstants
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MitigationCopyWith<$Res> get mitigation {
  
  return $MitigationCopyWith<$Res>(_self.mitigation, (value) {
    return _then(_self.copyWith(mitigation: value));
  });
}/// Create a copy of CombatConstants
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ElementMultCopyWith<$Res> get elementMult {
  
  return $ElementMultCopyWith<$Res>(_self.elementMult, (value) {
    return _then(_self.copyWith(elementMult: value));
  });
}/// Create a copy of CombatConstants
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EnergyRulesCopyWith<$Res> get energy {
  
  return $EnergyRulesCopyWith<$Res>(_self.energy, (value) {
    return _then(_self.copyWith(energy: value));
  });
}/// Create a copy of CombatConstants
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AutoUltCopyWith<$Res> get autoUlt {
  
  return $AutoUltCopyWith<$Res>(_self.autoUlt, (value) {
    return _then(_self.copyWith(autoUlt: value));
  });
}/// Create a copy of CombatConstants
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChainRulesCopyWith<$Res> get chain {
  
  return $ChainRulesCopyWith<$Res>(_self.chain, (value) {
    return _then(_self.copyWith(chain: value));
  });
}/// Create a copy of CombatConstants
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WaveTransitionCopyWith<$Res> get waveTransition {
  
  return $WaveTransitionCopyWith<$Res>(_self.waveTransition, (value) {
    return _then(_self.copyWith(waveTransition: value));
  });
}/// Create a copy of CombatConstants
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReviveRulesCopyWith<$Res> get revive {
  
  return $ReviveRulesCopyWith<$Res>(_self.revive, (value) {
    return _then(_self.copyWith(revive: value));
  });
}/// Create a copy of CombatConstants
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PowerConstantsCopyWith<$Res> get power {
  
  return $PowerConstantsCopyWith<$Res>(_self.power, (value) {
    return _then(_self.copyWith(power: value));
  });
}/// Create a copy of CombatConstants
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SourceRefCopyWith<$Res> get recommendedPower {
  
  return $SourceRefCopyWith<$Res>(_self.recommendedPower, (value) {
    return _then(_self.copyWith(recommendedPower: value));
  });
}/// Create a copy of CombatConstants
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PowerColoursCopyWith<$Res> get powerColours {
  
  return $PowerColoursCopyWith<$Res>(_self.powerColours, (value) {
    return _then(_self.copyWith(powerColours: value));
  });
}
}


/// Adds pattern-matching-related methods to [CombatConstants].
extension CombatConstantsPatterns on CombatConstants {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CombatConstants value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CombatConstants() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CombatConstants value)  $default,){
final _that = this;
switch (_that) {
case _CombatConstants():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CombatConstants value)?  $default,){
final _that = this;
switch (_that) {
case _CombatConstants() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int version,  String source,  Map<String, RoleTemplate> roles,  HybridBlend hybridBlend,  double tweakLimit,  Map<int, TierInfo> tiers,  double levelFactorPerLevel,  Map<int, double> ascensionMult,  Map<int, double> ascensionPassiveMult,  double shinyMult,  StatCaps caps,  double attackIntervalBaseS,  List<double> firstAttackJitterS,  Mitigation mitigation,  ElementMult elementMult,  double elementCritBonus,  num shieldDefaultS,  EnergyRules energy,  AutoUlt autoUlt,  Map<String, double> hitStopS,  ChainRules chain,  WaveTransition waveTransition,  ReviveRules revive,  double bossControlDurationMult,  double skillLevelBonusPerLevel,  int skillLevelMax,  PowerConstants power,  SourceRef recommendedPower,  PowerColours powerColours,  double enemyGrowth,  double enemyCrit,  String enemyMechanicCharge)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CombatConstants() when $default != null:
return $default(_that.version,_that.source,_that.roles,_that.hybridBlend,_that.tweakLimit,_that.tiers,_that.levelFactorPerLevel,_that.ascensionMult,_that.ascensionPassiveMult,_that.shinyMult,_that.caps,_that.attackIntervalBaseS,_that.firstAttackJitterS,_that.mitigation,_that.elementMult,_that.elementCritBonus,_that.shieldDefaultS,_that.energy,_that.autoUlt,_that.hitStopS,_that.chain,_that.waveTransition,_that.revive,_that.bossControlDurationMult,_that.skillLevelBonusPerLevel,_that.skillLevelMax,_that.power,_that.recommendedPower,_that.powerColours,_that.enemyGrowth,_that.enemyCrit,_that.enemyMechanicCharge);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int version,  String source,  Map<String, RoleTemplate> roles,  HybridBlend hybridBlend,  double tweakLimit,  Map<int, TierInfo> tiers,  double levelFactorPerLevel,  Map<int, double> ascensionMult,  Map<int, double> ascensionPassiveMult,  double shinyMult,  StatCaps caps,  double attackIntervalBaseS,  List<double> firstAttackJitterS,  Mitigation mitigation,  ElementMult elementMult,  double elementCritBonus,  num shieldDefaultS,  EnergyRules energy,  AutoUlt autoUlt,  Map<String, double> hitStopS,  ChainRules chain,  WaveTransition waveTransition,  ReviveRules revive,  double bossControlDurationMult,  double skillLevelBonusPerLevel,  int skillLevelMax,  PowerConstants power,  SourceRef recommendedPower,  PowerColours powerColours,  double enemyGrowth,  double enemyCrit,  String enemyMechanicCharge)  $default,) {final _that = this;
switch (_that) {
case _CombatConstants():
return $default(_that.version,_that.source,_that.roles,_that.hybridBlend,_that.tweakLimit,_that.tiers,_that.levelFactorPerLevel,_that.ascensionMult,_that.ascensionPassiveMult,_that.shinyMult,_that.caps,_that.attackIntervalBaseS,_that.firstAttackJitterS,_that.mitigation,_that.elementMult,_that.elementCritBonus,_that.shieldDefaultS,_that.energy,_that.autoUlt,_that.hitStopS,_that.chain,_that.waveTransition,_that.revive,_that.bossControlDurationMult,_that.skillLevelBonusPerLevel,_that.skillLevelMax,_that.power,_that.recommendedPower,_that.powerColours,_that.enemyGrowth,_that.enemyCrit,_that.enemyMechanicCharge);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int version,  String source,  Map<String, RoleTemplate> roles,  HybridBlend hybridBlend,  double tweakLimit,  Map<int, TierInfo> tiers,  double levelFactorPerLevel,  Map<int, double> ascensionMult,  Map<int, double> ascensionPassiveMult,  double shinyMult,  StatCaps caps,  double attackIntervalBaseS,  List<double> firstAttackJitterS,  Mitigation mitigation,  ElementMult elementMult,  double elementCritBonus,  num shieldDefaultS,  EnergyRules energy,  AutoUlt autoUlt,  Map<String, double> hitStopS,  ChainRules chain,  WaveTransition waveTransition,  ReviveRules revive,  double bossControlDurationMult,  double skillLevelBonusPerLevel,  int skillLevelMax,  PowerConstants power,  SourceRef recommendedPower,  PowerColours powerColours,  double enemyGrowth,  double enemyCrit,  String enemyMechanicCharge)?  $default,) {final _that = this;
switch (_that) {
case _CombatConstants() when $default != null:
return $default(_that.version,_that.source,_that.roles,_that.hybridBlend,_that.tweakLimit,_that.tiers,_that.levelFactorPerLevel,_that.ascensionMult,_that.ascensionPassiveMult,_that.shinyMult,_that.caps,_that.attackIntervalBaseS,_that.firstAttackJitterS,_that.mitigation,_that.elementMult,_that.elementCritBonus,_that.shieldDefaultS,_that.energy,_that.autoUlt,_that.hitStopS,_that.chain,_that.waveTransition,_that.revive,_that.bossControlDurationMult,_that.skillLevelBonusPerLevel,_that.skillLevelMax,_that.power,_that.recommendedPower,_that.powerColours,_that.enemyGrowth,_that.enemyCrit,_that.enemyMechanicCharge);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CombatConstants implements CombatConstants {
  const _CombatConstants({required this.version, required this.source, required  Map<String, RoleTemplate> roles, required this.hybridBlend, required this.tweakLimit, required  Map<int, TierInfo> tiers, required this.levelFactorPerLevel, required  Map<int, double> ascensionMult, required  Map<int, double> ascensionPassiveMult, required this.shinyMult, required this.caps, required this.attackIntervalBaseS, required  List<double> firstAttackJitterS, required this.mitigation, required this.elementMult, required this.elementCritBonus, required this.shieldDefaultS, required this.energy, required this.autoUlt, required  Map<String, double> hitStopS, required this.chain, required this.waveTransition, required this.revive, required this.bossControlDurationMult, required this.skillLevelBonusPerLevel, required this.skillLevelMax, required this.power, required this.recommendedPower, required this.powerColours, required this.enemyGrowth, required this.enemyCrit, required this.enemyMechanicCharge}): _roles = roles,_tiers = tiers,_ascensionMult = ascensionMult,_ascensionPassiveMult = ascensionPassiveMult,_firstAttackJitterS = firstAttackJitterS,_hitStopS = hitStopS;
  factory _CombatConstants.fromJson(Map<String, dynamic> json) => _$CombatConstantsFromJson(json);

@override final  int version;
@override final  String source;
 final  Map<String, RoleTemplate> _roles;
@override Map<String, RoleTemplate> get roles {
  if (_roles is EqualUnmodifiableMapView) return _roles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_roles);
}

@override final  HybridBlend hybridBlend;
@override final  double tweakLimit;
 final  Map<int, TierInfo> _tiers;
@override Map<int, TierInfo> get tiers {
  if (_tiers is EqualUnmodifiableMapView) return _tiers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_tiers);
}

@override final  double levelFactorPerLevel;
 final  Map<int, double> _ascensionMult;
@override Map<int, double> get ascensionMult {
  if (_ascensionMult is EqualUnmodifiableMapView) return _ascensionMult;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_ascensionMult);
}

 final  Map<int, double> _ascensionPassiveMult;
@override Map<int, double> get ascensionPassiveMult {
  if (_ascensionPassiveMult is EqualUnmodifiableMapView) return _ascensionPassiveMult;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_ascensionPassiveMult);
}

@override final  double shinyMult;
@override final  StatCaps caps;
@override final  double attackIntervalBaseS;
 final  List<double> _firstAttackJitterS;
@override List<double> get firstAttackJitterS {
  if (_firstAttackJitterS is EqualUnmodifiableListView) return _firstAttackJitterS;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_firstAttackJitterS);
}

@override final  Mitigation mitigation;
@override final  ElementMult elementMult;
@override final  double elementCritBonus;
@override final  num shieldDefaultS;
@override final  EnergyRules energy;
@override final  AutoUlt autoUlt;
/// Keys are tiers "1"–"5" plus "chain" and "auto".
 final  Map<String, double> _hitStopS;
/// Keys are tiers "1"–"5" plus "chain" and "auto".
@override Map<String, double> get hitStopS {
  if (_hitStopS is EqualUnmodifiableMapView) return _hitStopS;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_hitStopS);
}

@override final  ChainRules chain;
@override final  WaveTransition waveTransition;
@override final  ReviveRules revive;
@override final  double bossControlDurationMult;
@override final  double skillLevelBonusPerLevel;
@override final  int skillLevelMax;
@override final  PowerConstants power;
@override final  SourceRef recommendedPower;
@override final  PowerColours powerColours;
@override final  double enemyGrowth;
@override final  double enemyCrit;
@override final  String enemyMechanicCharge;

/// Create a copy of CombatConstants
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CombatConstantsCopyWith<_CombatConstants> get copyWith => __$CombatConstantsCopyWithImpl<_CombatConstants>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CombatConstantsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CombatConstants&&(identical(other.version, version) || other.version == version)&&(identical(other.source, source) || other.source == source)&&const DeepCollectionEquality().equals(other.roles, _roles)&&(identical(other.hybridBlend, hybridBlend) || other.hybridBlend == hybridBlend)&&(identical(other.tweakLimit, tweakLimit) || other.tweakLimit == tweakLimit)&&const DeepCollectionEquality().equals(other.tiers, _tiers)&&(identical(other.levelFactorPerLevel, levelFactorPerLevel) || other.levelFactorPerLevel == levelFactorPerLevel)&&const DeepCollectionEquality().equals(other.ascensionMult, _ascensionMult)&&const DeepCollectionEquality().equals(other.ascensionPassiveMult, _ascensionPassiveMult)&&(identical(other.shinyMult, shinyMult) || other.shinyMult == shinyMult)&&(identical(other.caps, caps) || other.caps == caps)&&(identical(other.attackIntervalBaseS, attackIntervalBaseS) || other.attackIntervalBaseS == attackIntervalBaseS)&&const DeepCollectionEquality().equals(other.firstAttackJitterS, _firstAttackJitterS)&&(identical(other.mitigation, mitigation) || other.mitigation == mitigation)&&(identical(other.elementMult, elementMult) || other.elementMult == elementMult)&&(identical(other.elementCritBonus, elementCritBonus) || other.elementCritBonus == elementCritBonus)&&(identical(other.shieldDefaultS, shieldDefaultS) || other.shieldDefaultS == shieldDefaultS)&&(identical(other.energy, energy) || other.energy == energy)&&(identical(other.autoUlt, autoUlt) || other.autoUlt == autoUlt)&&const DeepCollectionEquality().equals(other.hitStopS, _hitStopS)&&(identical(other.chain, chain) || other.chain == chain)&&(identical(other.waveTransition, waveTransition) || other.waveTransition == waveTransition)&&(identical(other.revive, revive) || other.revive == revive)&&(identical(other.bossControlDurationMult, bossControlDurationMult) || other.bossControlDurationMult == bossControlDurationMult)&&(identical(other.skillLevelBonusPerLevel, skillLevelBonusPerLevel) || other.skillLevelBonusPerLevel == skillLevelBonusPerLevel)&&(identical(other.skillLevelMax, skillLevelMax) || other.skillLevelMax == skillLevelMax)&&(identical(other.power, power) || other.power == power)&&(identical(other.recommendedPower, recommendedPower) || other.recommendedPower == recommendedPower)&&(identical(other.powerColours, powerColours) || other.powerColours == powerColours)&&(identical(other.enemyGrowth, enemyGrowth) || other.enemyGrowth == enemyGrowth)&&(identical(other.enemyCrit, enemyCrit) || other.enemyCrit == enemyCrit)&&(identical(other.enemyMechanicCharge, enemyMechanicCharge) || other.enemyMechanicCharge == enemyMechanicCharge));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,version,source,const DeepCollectionEquality().hash(_roles),hybridBlend,tweakLimit,const DeepCollectionEquality().hash(_tiers),levelFactorPerLevel,const DeepCollectionEquality().hash(_ascensionMult),const DeepCollectionEquality().hash(_ascensionPassiveMult),shinyMult,caps,attackIntervalBaseS,const DeepCollectionEquality().hash(_firstAttackJitterS),mitigation,elementMult,elementCritBonus,shieldDefaultS,energy,autoUlt,const DeepCollectionEquality().hash(_hitStopS),chain,waveTransition,revive,bossControlDurationMult,skillLevelBonusPerLevel,skillLevelMax,power,recommendedPower,powerColours,enemyGrowth,enemyCrit,enemyMechanicCharge]);
}

@override
String toString() {
    return 'CombatConstants(version: $version, source: $source, roles: $roles, hybridBlend: $hybridBlend, tweakLimit: $tweakLimit, tiers: $tiers, levelFactorPerLevel: $levelFactorPerLevel, ascensionMult: $ascensionMult, ascensionPassiveMult: $ascensionPassiveMult, shinyMult: $shinyMult, caps: $caps, attackIntervalBaseS: $attackIntervalBaseS, firstAttackJitterS: $firstAttackJitterS, mitigation: $mitigation, elementMult: $elementMult, elementCritBonus: $elementCritBonus, shieldDefaultS: $shieldDefaultS, energy: $energy, autoUlt: $autoUlt, hitStopS: $hitStopS, chain: $chain, waveTransition: $waveTransition, revive: $revive, bossControlDurationMult: $bossControlDurationMult, skillLevelBonusPerLevel: $skillLevelBonusPerLevel, skillLevelMax: $skillLevelMax, power: $power, recommendedPower: $recommendedPower, powerColours: $powerColours, enemyGrowth: $enemyGrowth, enemyCrit: $enemyCrit, enemyMechanicCharge: $enemyMechanicCharge)';
}


}

/// @nodoc
abstract mixin class _$CombatConstantsCopyWith<$Res> implements $CombatConstantsCopyWith<$Res> {
  factory _$CombatConstantsCopyWith(_CombatConstants value, $Res Function(_CombatConstants) _then) = __$CombatConstantsCopyWithImpl;
@override @useResult
$Res call({
 int version, String source, Map<String, RoleTemplate> roles, HybridBlend hybridBlend, double tweakLimit, Map<int, TierInfo> tiers, double levelFactorPerLevel, Map<int, double> ascensionMult, Map<int, double> ascensionPassiveMult, double shinyMult, StatCaps caps, double attackIntervalBaseS, List<double> firstAttackJitterS, Mitigation mitigation, ElementMult elementMult, double elementCritBonus, num shieldDefaultS, EnergyRules energy, AutoUlt autoUlt, Map<String, double> hitStopS, ChainRules chain, WaveTransition waveTransition, ReviveRules revive, double bossControlDurationMult, double skillLevelBonusPerLevel, int skillLevelMax, PowerConstants power, SourceRef recommendedPower, PowerColours powerColours, double enemyGrowth, double enemyCrit, String enemyMechanicCharge
});


@override $HybridBlendCopyWith<$Res> get hybridBlend;@override $StatCapsCopyWith<$Res> get caps;@override $MitigationCopyWith<$Res> get mitigation;@override $ElementMultCopyWith<$Res> get elementMult;@override $EnergyRulesCopyWith<$Res> get energy;@override $AutoUltCopyWith<$Res> get autoUlt;@override $ChainRulesCopyWith<$Res> get chain;@override $WaveTransitionCopyWith<$Res> get waveTransition;@override $ReviveRulesCopyWith<$Res> get revive;@override $PowerConstantsCopyWith<$Res> get power;@override $SourceRefCopyWith<$Res> get recommendedPower;@override $PowerColoursCopyWith<$Res> get powerColours;

}
/// @nodoc
class __$CombatConstantsCopyWithImpl<$Res>
    implements _$CombatConstantsCopyWith<$Res> {
  __$CombatConstantsCopyWithImpl(this._self, this._then);

  final _CombatConstants _self;
  final $Res Function(_CombatConstants) _then;

/// Create a copy of CombatConstants
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? version = null,Object? source = null,Object? roles = null,Object? hybridBlend = null,Object? tweakLimit = null,Object? tiers = null,Object? levelFactorPerLevel = null,Object? ascensionMult = null,Object? ascensionPassiveMult = null,Object? shinyMult = null,Object? caps = null,Object? attackIntervalBaseS = null,Object? firstAttackJitterS = null,Object? mitigation = null,Object? elementMult = null,Object? elementCritBonus = null,Object? shieldDefaultS = null,Object? energy = null,Object? autoUlt = null,Object? hitStopS = null,Object? chain = null,Object? waveTransition = null,Object? revive = null,Object? bossControlDurationMult = null,Object? skillLevelBonusPerLevel = null,Object? skillLevelMax = null,Object? power = null,Object? recommendedPower = null,Object? powerColours = null,Object? enemyGrowth = null,Object? enemyCrit = null,Object? enemyMechanicCharge = null,}) {
  return _then(_CombatConstants(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,roles: null == roles ? _self._roles : roles // ignore: cast_nullable_to_non_nullable
as Map<String, RoleTemplate>,hybridBlend: null == hybridBlend ? _self.hybridBlend : hybridBlend // ignore: cast_nullable_to_non_nullable
as HybridBlend,tweakLimit: null == tweakLimit ? _self.tweakLimit : tweakLimit // ignore: cast_nullable_to_non_nullable
as double,tiers: null == tiers ? _self._tiers : tiers // ignore: cast_nullable_to_non_nullable
as Map<int, TierInfo>,levelFactorPerLevel: null == levelFactorPerLevel ? _self.levelFactorPerLevel : levelFactorPerLevel // ignore: cast_nullable_to_non_nullable
as double,ascensionMult: null == ascensionMult ? _self._ascensionMult : ascensionMult // ignore: cast_nullable_to_non_nullable
as Map<int, double>,ascensionPassiveMult: null == ascensionPassiveMult ? _self._ascensionPassiveMult : ascensionPassiveMult // ignore: cast_nullable_to_non_nullable
as Map<int, double>,shinyMult: null == shinyMult ? _self.shinyMult : shinyMult // ignore: cast_nullable_to_non_nullable
as double,caps: null == caps ? _self.caps : caps // ignore: cast_nullable_to_non_nullable
as StatCaps,attackIntervalBaseS: null == attackIntervalBaseS ? _self.attackIntervalBaseS : attackIntervalBaseS // ignore: cast_nullable_to_non_nullable
as double,firstAttackJitterS: null == firstAttackJitterS ? _self._firstAttackJitterS : firstAttackJitterS // ignore: cast_nullable_to_non_nullable
as List<double>,mitigation: null == mitigation ? _self.mitigation : mitigation // ignore: cast_nullable_to_non_nullable
as Mitigation,elementMult: null == elementMult ? _self.elementMult : elementMult // ignore: cast_nullable_to_non_nullable
as ElementMult,elementCritBonus: null == elementCritBonus ? _self.elementCritBonus : elementCritBonus // ignore: cast_nullable_to_non_nullable
as double,shieldDefaultS: null == shieldDefaultS ? _self.shieldDefaultS : shieldDefaultS // ignore: cast_nullable_to_non_nullable
as num,energy: null == energy ? _self.energy : energy // ignore: cast_nullable_to_non_nullable
as EnergyRules,autoUlt: null == autoUlt ? _self.autoUlt : autoUlt // ignore: cast_nullable_to_non_nullable
as AutoUlt,hitStopS: null == hitStopS ? _self._hitStopS : hitStopS // ignore: cast_nullable_to_non_nullable
as Map<String, double>,chain: null == chain ? _self.chain : chain // ignore: cast_nullable_to_non_nullable
as ChainRules,waveTransition: null == waveTransition ? _self.waveTransition : waveTransition // ignore: cast_nullable_to_non_nullable
as WaveTransition,revive: null == revive ? _self.revive : revive // ignore: cast_nullable_to_non_nullable
as ReviveRules,bossControlDurationMult: null == bossControlDurationMult ? _self.bossControlDurationMult : bossControlDurationMult // ignore: cast_nullable_to_non_nullable
as double,skillLevelBonusPerLevel: null == skillLevelBonusPerLevel ? _self.skillLevelBonusPerLevel : skillLevelBonusPerLevel // ignore: cast_nullable_to_non_nullable
as double,skillLevelMax: null == skillLevelMax ? _self.skillLevelMax : skillLevelMax // ignore: cast_nullable_to_non_nullable
as int,power: null == power ? _self.power : power // ignore: cast_nullable_to_non_nullable
as PowerConstants,recommendedPower: null == recommendedPower ? _self.recommendedPower : recommendedPower // ignore: cast_nullable_to_non_nullable
as SourceRef,powerColours: null == powerColours ? _self.powerColours : powerColours // ignore: cast_nullable_to_non_nullable
as PowerColours,enemyGrowth: null == enemyGrowth ? _self.enemyGrowth : enemyGrowth // ignore: cast_nullable_to_non_nullable
as double,enemyCrit: null == enemyCrit ? _self.enemyCrit : enemyCrit // ignore: cast_nullable_to_non_nullable
as double,enemyMechanicCharge: null == enemyMechanicCharge ? _self.enemyMechanicCharge : enemyMechanicCharge // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of CombatConstants
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HybridBlendCopyWith<$Res> get hybridBlend {
  
  return $HybridBlendCopyWith<$Res>(_self.hybridBlend, (value) {
    return _then(_self.copyWith(hybridBlend: value));
  });
}/// Create a copy of CombatConstants
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatCapsCopyWith<$Res> get caps {
  
  return $StatCapsCopyWith<$Res>(_self.caps, (value) {
    return _then(_self.copyWith(caps: value));
  });
}/// Create a copy of CombatConstants
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MitigationCopyWith<$Res> get mitigation {
  
  return $MitigationCopyWith<$Res>(_self.mitigation, (value) {
    return _then(_self.copyWith(mitigation: value));
  });
}/// Create a copy of CombatConstants
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ElementMultCopyWith<$Res> get elementMult {
  
  return $ElementMultCopyWith<$Res>(_self.elementMult, (value) {
    return _then(_self.copyWith(elementMult: value));
  });
}/// Create a copy of CombatConstants
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EnergyRulesCopyWith<$Res> get energy {
  
  return $EnergyRulesCopyWith<$Res>(_self.energy, (value) {
    return _then(_self.copyWith(energy: value));
  });
}/// Create a copy of CombatConstants
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AutoUltCopyWith<$Res> get autoUlt {
  
  return $AutoUltCopyWith<$Res>(_self.autoUlt, (value) {
    return _then(_self.copyWith(autoUlt: value));
  });
}/// Create a copy of CombatConstants
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChainRulesCopyWith<$Res> get chain {
  
  return $ChainRulesCopyWith<$Res>(_self.chain, (value) {
    return _then(_self.copyWith(chain: value));
  });
}/// Create a copy of CombatConstants
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WaveTransitionCopyWith<$Res> get waveTransition {
  
  return $WaveTransitionCopyWith<$Res>(_self.waveTransition, (value) {
    return _then(_self.copyWith(waveTransition: value));
  });
}/// Create a copy of CombatConstants
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReviveRulesCopyWith<$Res> get revive {
  
  return $ReviveRulesCopyWith<$Res>(_self.revive, (value) {
    return _then(_self.copyWith(revive: value));
  });
}/// Create a copy of CombatConstants
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PowerConstantsCopyWith<$Res> get power {
  
  return $PowerConstantsCopyWith<$Res>(_self.power, (value) {
    return _then(_self.copyWith(power: value));
  });
}/// Create a copy of CombatConstants
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SourceRefCopyWith<$Res> get recommendedPower {
  
  return $SourceRefCopyWith<$Res>(_self.recommendedPower, (value) {
    return _then(_self.copyWith(recommendedPower: value));
  });
}/// Create a copy of CombatConstants
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PowerColoursCopyWith<$Res> get powerColours {
  
  return $PowerColoursCopyWith<$Res>(_self.powerColours, (value) {
    return _then(_self.copyWith(powerColours: value));
  });
}
}


/// @nodoc
mixin _$ElementRelation {

 List<String> get strongVs; List<String> get weakVs;
/// Create a copy of ElementRelation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ElementRelationCopyWith<ElementRelation> get copyWith => _$ElementRelationCopyWithImpl<ElementRelation>(this as ElementRelation, _$identity);

  /// Serializes this ElementRelation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ElementRelation;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ElementRelation&&const DeepCollectionEquality().equals(other.strongVs, _this.strongVs)&&const DeepCollectionEquality().equals(other.weakVs, _this.weakVs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ElementRelation;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.strongVs),const DeepCollectionEquality().hash(_this.weakVs));
}

@override
String toString() {
  final _this = this as ElementRelation;
  return 'ElementRelation(strongVs: ${_this.strongVs}, weakVs: ${_this.weakVs})';
}


}

/// @nodoc
abstract mixin class $ElementRelationCopyWith<$Res>  {
  factory $ElementRelationCopyWith(ElementRelation value, $Res Function(ElementRelation) _then) = _$ElementRelationCopyWithImpl;
@useResult
$Res call({
 List<String> strongVs, List<String> weakVs
});




}
/// @nodoc
class _$ElementRelationCopyWithImpl<$Res>
    implements $ElementRelationCopyWith<$Res> {
  _$ElementRelationCopyWithImpl(this._self, this._then);

  final ElementRelation _self;
  final $Res Function(ElementRelation) _then;

/// Create a copy of ElementRelation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? strongVs = null,Object? weakVs = null,}) {
  return _then(ElementRelation(
strongVs: null == strongVs ? _self.strongVs : strongVs // ignore: cast_nullable_to_non_nullable
as List<String>,weakVs: null == weakVs ? _self.weakVs : weakVs // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [ElementRelation].
extension ElementRelationPatterns on ElementRelation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ElementRelation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ElementRelation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ElementRelation value)  $default,){
final _that = this;
switch (_that) {
case _ElementRelation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ElementRelation value)?  $default,){
final _that = this;
switch (_that) {
case _ElementRelation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> strongVs,  List<String> weakVs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ElementRelation() when $default != null:
return $default(_that.strongVs,_that.weakVs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> strongVs,  List<String> weakVs)  $default,) {final _that = this;
switch (_that) {
case _ElementRelation():
return $default(_that.strongVs,_that.weakVs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> strongVs,  List<String> weakVs)?  $default,) {final _that = this;
switch (_that) {
case _ElementRelation() when $default != null:
return $default(_that.strongVs,_that.weakVs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ElementRelation implements ElementRelation {
  const _ElementRelation({required  List<String> strongVs, required  List<String> weakVs}): _strongVs = strongVs,_weakVs = weakVs;
  factory _ElementRelation.fromJson(Map<String, dynamic> json) => _$ElementRelationFromJson(json);

 final  List<String> _strongVs;
@override List<String> get strongVs {
  if (_strongVs is EqualUnmodifiableListView) return _strongVs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_strongVs);
}

 final  List<String> _weakVs;
@override List<String> get weakVs {
  if (_weakVs is EqualUnmodifiableListView) return _weakVs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_weakVs);
}


/// Create a copy of ElementRelation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ElementRelationCopyWith<_ElementRelation> get copyWith => __$ElementRelationCopyWithImpl<_ElementRelation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ElementRelationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ElementRelation&&const DeepCollectionEquality().equals(other.strongVs, _strongVs)&&const DeepCollectionEquality().equals(other.weakVs, _weakVs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_strongVs),const DeepCollectionEquality().hash(_weakVs));
}

@override
String toString() {
    return 'ElementRelation(strongVs: $strongVs, weakVs: $weakVs)';
}


}

/// @nodoc
abstract mixin class _$ElementRelationCopyWith<$Res> implements $ElementRelationCopyWith<$Res> {
  factory _$ElementRelationCopyWith(_ElementRelation value, $Res Function(_ElementRelation) _then) = __$ElementRelationCopyWithImpl;
@override @useResult
$Res call({
 List<String> strongVs, List<String> weakVs
});




}
/// @nodoc
class __$ElementRelationCopyWithImpl<$Res>
    implements _$ElementRelationCopyWith<$Res> {
  __$ElementRelationCopyWithImpl(this._self, this._then);

  final _ElementRelation _self;
  final $Res Function(_ElementRelation) _then;

/// Create a copy of ElementRelation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? strongVs = null,Object? weakVs = null,}) {
  return _then(_ElementRelation(
strongVs: null == strongVs ? _self._strongVs : strongVs // ignore: cast_nullable_to_non_nullable
as List<String>,weakVs: null == weakVs ? _self._weakVs : weakVs // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$StatusRule {

 bool get control; String get stack; double? get damageTakenMult; double? get damageTakenBonus; String? get until; int? get maxStacks; double? get rampPerS; double? get healingMult;
/// Create a copy of StatusRule
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatusRuleCopyWith<StatusRule> get copyWith => _$StatusRuleCopyWithImpl<StatusRule>(this as StatusRule, _$identity);

  /// Serializes this StatusRule to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StatusRule;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatusRule&&(identical(other.control, _this.control) || other.control == _this.control)&&(identical(other.stack, _this.stack) || other.stack == _this.stack)&&(identical(other.damageTakenMult, _this.damageTakenMult) || other.damageTakenMult == _this.damageTakenMult)&&(identical(other.damageTakenBonus, _this.damageTakenBonus) || other.damageTakenBonus == _this.damageTakenBonus)&&(identical(other.until, _this.until) || other.until == _this.until)&&(identical(other.maxStacks, _this.maxStacks) || other.maxStacks == _this.maxStacks)&&(identical(other.rampPerS, _this.rampPerS) || other.rampPerS == _this.rampPerS)&&(identical(other.healingMult, _this.healingMult) || other.healingMult == _this.healingMult));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StatusRule;
  return Object.hash(runtimeType,_this.control,_this.stack,_this.damageTakenMult,_this.damageTakenBonus,_this.until,_this.maxStacks,_this.rampPerS,_this.healingMult);
}

@override
String toString() {
  final _this = this as StatusRule;
  return 'StatusRule(control: ${_this.control}, stack: ${_this.stack}, damageTakenMult: ${_this.damageTakenMult}, damageTakenBonus: ${_this.damageTakenBonus}, until: ${_this.until}, maxStacks: ${_this.maxStacks}, rampPerS: ${_this.rampPerS}, healingMult: ${_this.healingMult})';
}


}

/// @nodoc
abstract mixin class $StatusRuleCopyWith<$Res>  {
  factory $StatusRuleCopyWith(StatusRule value, $Res Function(StatusRule) _then) = _$StatusRuleCopyWithImpl;
@useResult
$Res call({
 bool control, String stack, double? damageTakenMult, double? damageTakenBonus, String? until, int? maxStacks, double? rampPerS, double? healingMult
});




}
/// @nodoc
class _$StatusRuleCopyWithImpl<$Res>
    implements $StatusRuleCopyWith<$Res> {
  _$StatusRuleCopyWithImpl(this._self, this._then);

  final StatusRule _self;
  final $Res Function(StatusRule) _then;

/// Create a copy of StatusRule
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? control = null,Object? stack = null,Object? damageTakenMult = freezed,Object? damageTakenBonus = freezed,Object? until = freezed,Object? maxStacks = freezed,Object? rampPerS = freezed,Object? healingMult = freezed,}) {
  return _then(StatusRule(
control: null == control ? _self.control : control // ignore: cast_nullable_to_non_nullable
as bool,stack: null == stack ? _self.stack : stack // ignore: cast_nullable_to_non_nullable
as String,damageTakenMult: freezed == damageTakenMult ? _self.damageTakenMult : damageTakenMult // ignore: cast_nullable_to_non_nullable
as double?,damageTakenBonus: freezed == damageTakenBonus ? _self.damageTakenBonus : damageTakenBonus // ignore: cast_nullable_to_non_nullable
as double?,until: freezed == until ? _self.until : until // ignore: cast_nullable_to_non_nullable
as String?,maxStacks: freezed == maxStacks ? _self.maxStacks : maxStacks // ignore: cast_nullable_to_non_nullable
as int?,rampPerS: freezed == rampPerS ? _self.rampPerS : rampPerS // ignore: cast_nullable_to_non_nullable
as double?,healingMult: freezed == healingMult ? _self.healingMult : healingMult // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [StatusRule].
extension StatusRulePatterns on StatusRule {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatusRule value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatusRule() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatusRule value)  $default,){
final _that = this;
switch (_that) {
case _StatusRule():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatusRule value)?  $default,){
final _that = this;
switch (_that) {
case _StatusRule() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool control,  String stack,  double? damageTakenMult,  double? damageTakenBonus,  String? until,  int? maxStacks,  double? rampPerS,  double? healingMult)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatusRule() when $default != null:
return $default(_that.control,_that.stack,_that.damageTakenMult,_that.damageTakenBonus,_that.until,_that.maxStacks,_that.rampPerS,_that.healingMult);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool control,  String stack,  double? damageTakenMult,  double? damageTakenBonus,  String? until,  int? maxStacks,  double? rampPerS,  double? healingMult)  $default,) {final _that = this;
switch (_that) {
case _StatusRule():
return $default(_that.control,_that.stack,_that.damageTakenMult,_that.damageTakenBonus,_that.until,_that.maxStacks,_that.rampPerS,_that.healingMult);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool control,  String stack,  double? damageTakenMult,  double? damageTakenBonus,  String? until,  int? maxStacks,  double? rampPerS,  double? healingMult)?  $default,) {final _that = this;
switch (_that) {
case _StatusRule() when $default != null:
return $default(_that.control,_that.stack,_that.damageTakenMult,_that.damageTakenBonus,_that.until,_that.maxStacks,_that.rampPerS,_that.healingMult);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StatusRule implements StatusRule {
  const _StatusRule({required this.control, required this.stack, this.damageTakenMult, this.damageTakenBonus, this.until, this.maxStacks, this.rampPerS, this.healingMult});
  factory _StatusRule.fromJson(Map<String, dynamic> json) => _$StatusRuleFromJson(json);

@override final  bool control;
@override final  String stack;
@override final  double? damageTakenMult;
@override final  double? damageTakenBonus;
@override final  String? until;
@override final  int? maxStacks;
@override final  double? rampPerS;
@override final  double? healingMult;

/// Create a copy of StatusRule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatusRuleCopyWith<_StatusRule> get copyWith => __$StatusRuleCopyWithImpl<_StatusRule>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StatusRuleToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatusRule&&(identical(other.control, control) || other.control == control)&&(identical(other.stack, stack) || other.stack == stack)&&(identical(other.damageTakenMult, damageTakenMult) || other.damageTakenMult == damageTakenMult)&&(identical(other.damageTakenBonus, damageTakenBonus) || other.damageTakenBonus == damageTakenBonus)&&(identical(other.until, until) || other.until == until)&&(identical(other.maxStacks, maxStacks) || other.maxStacks == maxStacks)&&(identical(other.rampPerS, rampPerS) || other.rampPerS == rampPerS)&&(identical(other.healingMult, healingMult) || other.healingMult == healingMult));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,control,stack,damageTakenMult,damageTakenBonus,until,maxStacks,rampPerS,healingMult);
}

@override
String toString() {
    return 'StatusRule(control: $control, stack: $stack, damageTakenMult: $damageTakenMult, damageTakenBonus: $damageTakenBonus, until: $until, maxStacks: $maxStacks, rampPerS: $rampPerS, healingMult: $healingMult)';
}


}

/// @nodoc
abstract mixin class _$StatusRuleCopyWith<$Res> implements $StatusRuleCopyWith<$Res> {
  factory _$StatusRuleCopyWith(_StatusRule value, $Res Function(_StatusRule) _then) = __$StatusRuleCopyWithImpl;
@override @useResult
$Res call({
 bool control, String stack, double? damageTakenMult, double? damageTakenBonus, String? until, int? maxStacks, double? rampPerS, double? healingMult
});




}
/// @nodoc
class __$StatusRuleCopyWithImpl<$Res>
    implements _$StatusRuleCopyWith<$Res> {
  __$StatusRuleCopyWithImpl(this._self, this._then);

  final _StatusRule _self;
  final $Res Function(_StatusRule) _then;

/// Create a copy of StatusRule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? control = null,Object? stack = null,Object? damageTakenMult = freezed,Object? damageTakenBonus = freezed,Object? until = freezed,Object? maxStacks = freezed,Object? rampPerS = freezed,Object? healingMult = freezed,}) {
  return _then(_StatusRule(
control: null == control ? _self.control : control // ignore: cast_nullable_to_non_nullable
as bool,stack: null == stack ? _self.stack : stack // ignore: cast_nullable_to_non_nullable
as String,damageTakenMult: freezed == damageTakenMult ? _self.damageTakenMult : damageTakenMult // ignore: cast_nullable_to_non_nullable
as double?,damageTakenBonus: freezed == damageTakenBonus ? _self.damageTakenBonus : damageTakenBonus // ignore: cast_nullable_to_non_nullable
as double?,until: freezed == until ? _self.until : until // ignore: cast_nullable_to_non_nullable
as String?,maxStacks: freezed == maxStacks ? _self.maxStacks : maxStacks // ignore: cast_nullable_to_non_nullable
as int?,rampPerS: freezed == rampPerS ? _self.rampPerS : rampPerS // ignore: cast_nullable_to_non_nullable
as double?,healingMult: freezed == healingMult ? _self.healingMult : healingMult // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on

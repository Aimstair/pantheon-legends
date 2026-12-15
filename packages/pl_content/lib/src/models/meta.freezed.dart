// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meta.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GachaFile {

@JsonKey(name: r'$schema') String get schema; String get dataVersion; String get source; int get version; SummonPrice get price;/// Tier → rate (fractions, sum to 1).
 Map<int, double> get tierRates; double get shinyRate;/// Tier → Essence from a duplicate.
 Map<int, int> get essence; Pity get pity; String get primordialPoolRule; SummonPools get pools; Banners get banners; Altar get altar; AutoSummon get autoSummon; AutoRelease get autoRelease; double get consolidatedGodRateShown; Map<int, int> get ascensionCopies; CutsceneRules get cutscenes; SourceTag get summonSkip;
/// Create a copy of GachaFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GachaFileCopyWith<GachaFile> get copyWith => _$GachaFileCopyWithImpl<GachaFile>(this as GachaFile, _$identity);

  /// Serializes this GachaFile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GachaFile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GachaFile&&(identical(other.schema, _this.schema) || other.schema == _this.schema)&&(identical(other.dataVersion, _this.dataVersion) || other.dataVersion == _this.dataVersion)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.price, _this.price) || other.price == _this.price)&&const DeepCollectionEquality().equals(other.tierRates, _this.tierRates)&&(identical(other.shinyRate, _this.shinyRate) || other.shinyRate == _this.shinyRate)&&const DeepCollectionEquality().equals(other.essence, _this.essence)&&(identical(other.pity, _this.pity) || other.pity == _this.pity)&&(identical(other.primordialPoolRule, _this.primordialPoolRule) || other.primordialPoolRule == _this.primordialPoolRule)&&(identical(other.pools, _this.pools) || other.pools == _this.pools)&&(identical(other.banners, _this.banners) || other.banners == _this.banners)&&(identical(other.altar, _this.altar) || other.altar == _this.altar)&&(identical(other.autoSummon, _this.autoSummon) || other.autoSummon == _this.autoSummon)&&(identical(other.autoRelease, _this.autoRelease) || other.autoRelease == _this.autoRelease)&&(identical(other.consolidatedGodRateShown, _this.consolidatedGodRateShown) || other.consolidatedGodRateShown == _this.consolidatedGodRateShown)&&const DeepCollectionEquality().equals(other.ascensionCopies, _this.ascensionCopies)&&(identical(other.cutscenes, _this.cutscenes) || other.cutscenes == _this.cutscenes)&&(identical(other.summonSkip, _this.summonSkip) || other.summonSkip == _this.summonSkip));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GachaFile;
  return Object.hashAll([runtimeType,_this.schema,_this.dataVersion,_this.source,_this.version,_this.price,const DeepCollectionEquality().hash(_this.tierRates),_this.shinyRate,const DeepCollectionEquality().hash(_this.essence),_this.pity,_this.primordialPoolRule,_this.pools,_this.banners,_this.altar,_this.autoSummon,_this.autoRelease,_this.consolidatedGodRateShown,const DeepCollectionEquality().hash(_this.ascensionCopies),_this.cutscenes,_this.summonSkip]);
}

@override
String toString() {
  final _this = this as GachaFile;
  return 'GachaFile(schema: ${_this.schema}, dataVersion: ${_this.dataVersion}, source: ${_this.source}, version: ${_this.version}, price: ${_this.price}, tierRates: ${_this.tierRates}, shinyRate: ${_this.shinyRate}, essence: ${_this.essence}, pity: ${_this.pity}, primordialPoolRule: ${_this.primordialPoolRule}, pools: ${_this.pools}, banners: ${_this.banners}, altar: ${_this.altar}, autoSummon: ${_this.autoSummon}, autoRelease: ${_this.autoRelease}, consolidatedGodRateShown: ${_this.consolidatedGodRateShown}, ascensionCopies: ${_this.ascensionCopies}, cutscenes: ${_this.cutscenes}, summonSkip: ${_this.summonSkip})';
}


}

/// @nodoc
abstract mixin class $GachaFileCopyWith<$Res>  {
  factory $GachaFileCopyWith(GachaFile value, $Res Function(GachaFile) _then) = _$GachaFileCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: r'$schema') String schema, String dataVersion, String source, int version, SummonPrice price, Map<int, double> tierRates, double shinyRate, Map<int, int> essence, Pity pity, String primordialPoolRule, SummonPools pools, Banners banners, Altar altar, AutoSummon autoSummon, AutoRelease autoRelease, double consolidatedGodRateShown, Map<int, int> ascensionCopies, CutsceneRules cutscenes, SourceTag summonSkip
});


$SummonPriceCopyWith<$Res> get price;$PityCopyWith<$Res> get pity;$SummonPoolsCopyWith<$Res> get pools;$BannersCopyWith<$Res> get banners;$AltarCopyWith<$Res> get altar;$AutoSummonCopyWith<$Res> get autoSummon;$AutoReleaseCopyWith<$Res> get autoRelease;$CutsceneRulesCopyWith<$Res> get cutscenes;$SourceTagCopyWith<$Res> get summonSkip;

}
/// @nodoc
class _$GachaFileCopyWithImpl<$Res>
    implements $GachaFileCopyWith<$Res> {
  _$GachaFileCopyWithImpl(this._self, this._then);

  final GachaFile _self;
  final $Res Function(GachaFile) _then;

/// Create a copy of GachaFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schema = null,Object? dataVersion = null,Object? source = null,Object? version = null,Object? price = null,Object? tierRates = null,Object? shinyRate = null,Object? essence = null,Object? pity = null,Object? primordialPoolRule = null,Object? pools = null,Object? banners = null,Object? altar = null,Object? autoSummon = null,Object? autoRelease = null,Object? consolidatedGodRateShown = null,Object? ascensionCopies = null,Object? cutscenes = null,Object? summonSkip = null,}) {
  return _then(GachaFile(
schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,dataVersion: null == dataVersion ? _self.dataVersion : dataVersion // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as SummonPrice,tierRates: null == tierRates ? _self.tierRates : tierRates // ignore: cast_nullable_to_non_nullable
as Map<int, double>,shinyRate: null == shinyRate ? _self.shinyRate : shinyRate // ignore: cast_nullable_to_non_nullable
as double,essence: null == essence ? _self.essence : essence // ignore: cast_nullable_to_non_nullable
as Map<int, int>,pity: null == pity ? _self.pity : pity // ignore: cast_nullable_to_non_nullable
as Pity,primordialPoolRule: null == primordialPoolRule ? _self.primordialPoolRule : primordialPoolRule // ignore: cast_nullable_to_non_nullable
as String,pools: null == pools ? _self.pools : pools // ignore: cast_nullable_to_non_nullable
as SummonPools,banners: null == banners ? _self.banners : banners // ignore: cast_nullable_to_non_nullable
as Banners,altar: null == altar ? _self.altar : altar // ignore: cast_nullable_to_non_nullable
as Altar,autoSummon: null == autoSummon ? _self.autoSummon : autoSummon // ignore: cast_nullable_to_non_nullable
as AutoSummon,autoRelease: null == autoRelease ? _self.autoRelease : autoRelease // ignore: cast_nullable_to_non_nullable
as AutoRelease,consolidatedGodRateShown: null == consolidatedGodRateShown ? _self.consolidatedGodRateShown : consolidatedGodRateShown // ignore: cast_nullable_to_non_nullable
as double,ascensionCopies: null == ascensionCopies ? _self.ascensionCopies : ascensionCopies // ignore: cast_nullable_to_non_nullable
as Map<int, int>,cutscenes: null == cutscenes ? _self.cutscenes : cutscenes // ignore: cast_nullable_to_non_nullable
as CutsceneRules,summonSkip: null == summonSkip ? _self.summonSkip : summonSkip // ignore: cast_nullable_to_non_nullable
as SourceTag,
  ));
}
/// Create a copy of GachaFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SummonPriceCopyWith<$Res> get price {
  
  return $SummonPriceCopyWith<$Res>(_self.price, (value) {
    return _then(_self.copyWith(price: value));
  });
}/// Create a copy of GachaFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PityCopyWith<$Res> get pity {
  
  return $PityCopyWith<$Res>(_self.pity, (value) {
    return _then(_self.copyWith(pity: value));
  });
}/// Create a copy of GachaFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SummonPoolsCopyWith<$Res> get pools {
  
  return $SummonPoolsCopyWith<$Res>(_self.pools, (value) {
    return _then(_self.copyWith(pools: value));
  });
}/// Create a copy of GachaFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BannersCopyWith<$Res> get banners {
  
  return $BannersCopyWith<$Res>(_self.banners, (value) {
    return _then(_self.copyWith(banners: value));
  });
}/// Create a copy of GachaFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AltarCopyWith<$Res> get altar {
  
  return $AltarCopyWith<$Res>(_self.altar, (value) {
    return _then(_self.copyWith(altar: value));
  });
}/// Create a copy of GachaFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AutoSummonCopyWith<$Res> get autoSummon {
  
  return $AutoSummonCopyWith<$Res>(_self.autoSummon, (value) {
    return _then(_self.copyWith(autoSummon: value));
  });
}/// Create a copy of GachaFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AutoReleaseCopyWith<$Res> get autoRelease {
  
  return $AutoReleaseCopyWith<$Res>(_self.autoRelease, (value) {
    return _then(_self.copyWith(autoRelease: value));
  });
}/// Create a copy of GachaFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CutsceneRulesCopyWith<$Res> get cutscenes {
  
  return $CutsceneRulesCopyWith<$Res>(_self.cutscenes, (value) {
    return _then(_self.copyWith(cutscenes: value));
  });
}/// Create a copy of GachaFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SourceTagCopyWith<$Res> get summonSkip {
  
  return $SourceTagCopyWith<$Res>(_self.summonSkip, (value) {
    return _then(_self.copyWith(summonSkip: value));
  });
}
}


/// Adds pattern-matching-related methods to [GachaFile].
extension GachaFilePatterns on GachaFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GachaFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GachaFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GachaFile value)  $default,){
final _that = this;
switch (_that) {
case _GachaFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GachaFile value)?  $default,){
final _that = this;
switch (_that) {
case _GachaFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  int version,  SummonPrice price,  Map<int, double> tierRates,  double shinyRate,  Map<int, int> essence,  Pity pity,  String primordialPoolRule,  SummonPools pools,  Banners banners,  Altar altar,  AutoSummon autoSummon,  AutoRelease autoRelease,  double consolidatedGodRateShown,  Map<int, int> ascensionCopies,  CutsceneRules cutscenes,  SourceTag summonSkip)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GachaFile() when $default != null:
return $default(_that.schema,_that.dataVersion,_that.source,_that.version,_that.price,_that.tierRates,_that.shinyRate,_that.essence,_that.pity,_that.primordialPoolRule,_that.pools,_that.banners,_that.altar,_that.autoSummon,_that.autoRelease,_that.consolidatedGodRateShown,_that.ascensionCopies,_that.cutscenes,_that.summonSkip);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  int version,  SummonPrice price,  Map<int, double> tierRates,  double shinyRate,  Map<int, int> essence,  Pity pity,  String primordialPoolRule,  SummonPools pools,  Banners banners,  Altar altar,  AutoSummon autoSummon,  AutoRelease autoRelease,  double consolidatedGodRateShown,  Map<int, int> ascensionCopies,  CutsceneRules cutscenes,  SourceTag summonSkip)  $default,) {final _that = this;
switch (_that) {
case _GachaFile():
return $default(_that.schema,_that.dataVersion,_that.source,_that.version,_that.price,_that.tierRates,_that.shinyRate,_that.essence,_that.pity,_that.primordialPoolRule,_that.pools,_that.banners,_that.altar,_that.autoSummon,_that.autoRelease,_that.consolidatedGodRateShown,_that.ascensionCopies,_that.cutscenes,_that.summonSkip);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  int version,  SummonPrice price,  Map<int, double> tierRates,  double shinyRate,  Map<int, int> essence,  Pity pity,  String primordialPoolRule,  SummonPools pools,  Banners banners,  Altar altar,  AutoSummon autoSummon,  AutoRelease autoRelease,  double consolidatedGodRateShown,  Map<int, int> ascensionCopies,  CutsceneRules cutscenes,  SourceTag summonSkip)?  $default,) {final _that = this;
switch (_that) {
case _GachaFile() when $default != null:
return $default(_that.schema,_that.dataVersion,_that.source,_that.version,_that.price,_that.tierRates,_that.shinyRate,_that.essence,_that.pity,_that.primordialPoolRule,_that.pools,_that.banners,_that.altar,_that.autoSummon,_that.autoRelease,_that.consolidatedGodRateShown,_that.ascensionCopies,_that.cutscenes,_that.summonSkip);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GachaFile implements GachaFile {
  const _GachaFile({@JsonKey(name: r'$schema') required this.schema, required this.dataVersion, required this.source, required this.version, required this.price, required  Map<int, double> tierRates, required this.shinyRate, required  Map<int, int> essence, required this.pity, required this.primordialPoolRule, required this.pools, required this.banners, required this.altar, required this.autoSummon, required this.autoRelease, required this.consolidatedGodRateShown, required  Map<int, int> ascensionCopies, required this.cutscenes, required this.summonSkip}): _tierRates = tierRates,_essence = essence,_ascensionCopies = ascensionCopies;
  factory _GachaFile.fromJson(Map<String, dynamic> json) => _$GachaFileFromJson(json);

@override@JsonKey(name: r'$schema') final  String schema;
@override final  String dataVersion;
@override final  String source;
@override final  int version;
@override final  SummonPrice price;
/// Tier → rate (fractions, sum to 1).
 final  Map<int, double> _tierRates;
/// Tier → rate (fractions, sum to 1).
@override Map<int, double> get tierRates {
  if (_tierRates is EqualUnmodifiableMapView) return _tierRates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_tierRates);
}

@override final  double shinyRate;
/// Tier → Essence from a duplicate.
 final  Map<int, int> _essence;
/// Tier → Essence from a duplicate.
@override Map<int, int> get essence {
  if (_essence is EqualUnmodifiableMapView) return _essence;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_essence);
}

@override final  Pity pity;
@override final  String primordialPoolRule;
@override final  SummonPools pools;
@override final  Banners banners;
@override final  Altar altar;
@override final  AutoSummon autoSummon;
@override final  AutoRelease autoRelease;
@override final  double consolidatedGodRateShown;
 final  Map<int, int> _ascensionCopies;
@override Map<int, int> get ascensionCopies {
  if (_ascensionCopies is EqualUnmodifiableMapView) return _ascensionCopies;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_ascensionCopies);
}

@override final  CutsceneRules cutscenes;
@override final  SourceTag summonSkip;

/// Create a copy of GachaFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GachaFileCopyWith<_GachaFile> get copyWith => __$GachaFileCopyWithImpl<_GachaFile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GachaFileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GachaFile&&(identical(other.schema, schema) || other.schema == schema)&&(identical(other.dataVersion, dataVersion) || other.dataVersion == dataVersion)&&(identical(other.source, source) || other.source == source)&&(identical(other.version, version) || other.version == version)&&(identical(other.price, price) || other.price == price)&&const DeepCollectionEquality().equals(other.tierRates, _tierRates)&&(identical(other.shinyRate, shinyRate) || other.shinyRate == shinyRate)&&const DeepCollectionEquality().equals(other.essence, _essence)&&(identical(other.pity, pity) || other.pity == pity)&&(identical(other.primordialPoolRule, primordialPoolRule) || other.primordialPoolRule == primordialPoolRule)&&(identical(other.pools, pools) || other.pools == pools)&&(identical(other.banners, banners) || other.banners == banners)&&(identical(other.altar, altar) || other.altar == altar)&&(identical(other.autoSummon, autoSummon) || other.autoSummon == autoSummon)&&(identical(other.autoRelease, autoRelease) || other.autoRelease == autoRelease)&&(identical(other.consolidatedGodRateShown, consolidatedGodRateShown) || other.consolidatedGodRateShown == consolidatedGodRateShown)&&const DeepCollectionEquality().equals(other.ascensionCopies, _ascensionCopies)&&(identical(other.cutscenes, cutscenes) || other.cutscenes == cutscenes)&&(identical(other.summonSkip, summonSkip) || other.summonSkip == summonSkip));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,schema,dataVersion,source,version,price,const DeepCollectionEquality().hash(_tierRates),shinyRate,const DeepCollectionEquality().hash(_essence),pity,primordialPoolRule,pools,banners,altar,autoSummon,autoRelease,consolidatedGodRateShown,const DeepCollectionEquality().hash(_ascensionCopies),cutscenes,summonSkip]);
}

@override
String toString() {
    return 'GachaFile(schema: $schema, dataVersion: $dataVersion, source: $source, version: $version, price: $price, tierRates: $tierRates, shinyRate: $shinyRate, essence: $essence, pity: $pity, primordialPoolRule: $primordialPoolRule, pools: $pools, banners: $banners, altar: $altar, autoSummon: $autoSummon, autoRelease: $autoRelease, consolidatedGodRateShown: $consolidatedGodRateShown, ascensionCopies: $ascensionCopies, cutscenes: $cutscenes, summonSkip: $summonSkip)';
}


}

/// @nodoc
abstract mixin class _$GachaFileCopyWith<$Res> implements $GachaFileCopyWith<$Res> {
  factory _$GachaFileCopyWith(_GachaFile value, $Res Function(_GachaFile) _then) = __$GachaFileCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: r'$schema') String schema, String dataVersion, String source, int version, SummonPrice price, Map<int, double> tierRates, double shinyRate, Map<int, int> essence, Pity pity, String primordialPoolRule, SummonPools pools, Banners banners, Altar altar, AutoSummon autoSummon, AutoRelease autoRelease, double consolidatedGodRateShown, Map<int, int> ascensionCopies, CutsceneRules cutscenes, SourceTag summonSkip
});


@override $SummonPriceCopyWith<$Res> get price;@override $PityCopyWith<$Res> get pity;@override $SummonPoolsCopyWith<$Res> get pools;@override $BannersCopyWith<$Res> get banners;@override $AltarCopyWith<$Res> get altar;@override $AutoSummonCopyWith<$Res> get autoSummon;@override $AutoReleaseCopyWith<$Res> get autoRelease;@override $CutsceneRulesCopyWith<$Res> get cutscenes;@override $SourceTagCopyWith<$Res> get summonSkip;

}
/// @nodoc
class __$GachaFileCopyWithImpl<$Res>
    implements _$GachaFileCopyWith<$Res> {
  __$GachaFileCopyWithImpl(this._self, this._then);

  final _GachaFile _self;
  final $Res Function(_GachaFile) _then;

/// Create a copy of GachaFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schema = null,Object? dataVersion = null,Object? source = null,Object? version = null,Object? price = null,Object? tierRates = null,Object? shinyRate = null,Object? essence = null,Object? pity = null,Object? primordialPoolRule = null,Object? pools = null,Object? banners = null,Object? altar = null,Object? autoSummon = null,Object? autoRelease = null,Object? consolidatedGodRateShown = null,Object? ascensionCopies = null,Object? cutscenes = null,Object? summonSkip = null,}) {
  return _then(_GachaFile(
schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,dataVersion: null == dataVersion ? _self.dataVersion : dataVersion // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as SummonPrice,tierRates: null == tierRates ? _self._tierRates : tierRates // ignore: cast_nullable_to_non_nullable
as Map<int, double>,shinyRate: null == shinyRate ? _self.shinyRate : shinyRate // ignore: cast_nullable_to_non_nullable
as double,essence: null == essence ? _self._essence : essence // ignore: cast_nullable_to_non_nullable
as Map<int, int>,pity: null == pity ? _self.pity : pity // ignore: cast_nullable_to_non_nullable
as Pity,primordialPoolRule: null == primordialPoolRule ? _self.primordialPoolRule : primordialPoolRule // ignore: cast_nullable_to_non_nullable
as String,pools: null == pools ? _self.pools : pools // ignore: cast_nullable_to_non_nullable
as SummonPools,banners: null == banners ? _self.banners : banners // ignore: cast_nullable_to_non_nullable
as Banners,altar: null == altar ? _self.altar : altar // ignore: cast_nullable_to_non_nullable
as Altar,autoSummon: null == autoSummon ? _self.autoSummon : autoSummon // ignore: cast_nullable_to_non_nullable
as AutoSummon,autoRelease: null == autoRelease ? _self.autoRelease : autoRelease // ignore: cast_nullable_to_non_nullable
as AutoRelease,consolidatedGodRateShown: null == consolidatedGodRateShown ? _self.consolidatedGodRateShown : consolidatedGodRateShown // ignore: cast_nullable_to_non_nullable
as double,ascensionCopies: null == ascensionCopies ? _self._ascensionCopies : ascensionCopies // ignore: cast_nullable_to_non_nullable
as Map<int, int>,cutscenes: null == cutscenes ? _self.cutscenes : cutscenes // ignore: cast_nullable_to_non_nullable
as CutsceneRules,summonSkip: null == summonSkip ? _self.summonSkip : summonSkip // ignore: cast_nullable_to_non_nullable
as SourceTag,
  ));
}

/// Create a copy of GachaFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SummonPriceCopyWith<$Res> get price {
  
  return $SummonPriceCopyWith<$Res>(_self.price, (value) {
    return _then(_self.copyWith(price: value));
  });
}/// Create a copy of GachaFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PityCopyWith<$Res> get pity {
  
  return $PityCopyWith<$Res>(_self.pity, (value) {
    return _then(_self.copyWith(pity: value));
  });
}/// Create a copy of GachaFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SummonPoolsCopyWith<$Res> get pools {
  
  return $SummonPoolsCopyWith<$Res>(_self.pools, (value) {
    return _then(_self.copyWith(pools: value));
  });
}/// Create a copy of GachaFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BannersCopyWith<$Res> get banners {
  
  return $BannersCopyWith<$Res>(_self.banners, (value) {
    return _then(_self.copyWith(banners: value));
  });
}/// Create a copy of GachaFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AltarCopyWith<$Res> get altar {
  
  return $AltarCopyWith<$Res>(_self.altar, (value) {
    return _then(_self.copyWith(altar: value));
  });
}/// Create a copy of GachaFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AutoSummonCopyWith<$Res> get autoSummon {
  
  return $AutoSummonCopyWith<$Res>(_self.autoSummon, (value) {
    return _then(_self.copyWith(autoSummon: value));
  });
}/// Create a copy of GachaFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AutoReleaseCopyWith<$Res> get autoRelease {
  
  return $AutoReleaseCopyWith<$Res>(_self.autoRelease, (value) {
    return _then(_self.copyWith(autoRelease: value));
  });
}/// Create a copy of GachaFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CutsceneRulesCopyWith<$Res> get cutscenes {
  
  return $CutsceneRulesCopyWith<$Res>(_self.cutscenes, (value) {
    return _then(_self.copyWith(cutscenes: value));
  });
}/// Create a copy of GachaFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SourceTagCopyWith<$Res> get summonSkip {
  
  return $SourceTagCopyWith<$Res>(_self.summonSkip, (value) {
    return _then(_self.copyWith(summonSkip: value));
  });
}
}


/// @nodoc
mixin _$SummonPrice {

 int get offeringsPerSummon; List<int> get buttons;
/// Create a copy of SummonPrice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SummonPriceCopyWith<SummonPrice> get copyWith => _$SummonPriceCopyWithImpl<SummonPrice>(this as SummonPrice, _$identity);

  /// Serializes this SummonPrice to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SummonPrice;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SummonPrice&&(identical(other.offeringsPerSummon, _this.offeringsPerSummon) || other.offeringsPerSummon == _this.offeringsPerSummon)&&const DeepCollectionEquality().equals(other.buttons, _this.buttons));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SummonPrice;
  return Object.hash(runtimeType,_this.offeringsPerSummon,const DeepCollectionEquality().hash(_this.buttons));
}

@override
String toString() {
  final _this = this as SummonPrice;
  return 'SummonPrice(offeringsPerSummon: ${_this.offeringsPerSummon}, buttons: ${_this.buttons})';
}


}

/// @nodoc
abstract mixin class $SummonPriceCopyWith<$Res>  {
  factory $SummonPriceCopyWith(SummonPrice value, $Res Function(SummonPrice) _then) = _$SummonPriceCopyWithImpl;
@useResult
$Res call({
 int offeringsPerSummon, List<int> buttons
});




}
/// @nodoc
class _$SummonPriceCopyWithImpl<$Res>
    implements $SummonPriceCopyWith<$Res> {
  _$SummonPriceCopyWithImpl(this._self, this._then);

  final SummonPrice _self;
  final $Res Function(SummonPrice) _then;

/// Create a copy of SummonPrice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? offeringsPerSummon = null,Object? buttons = null,}) {
  return _then(SummonPrice(
offeringsPerSummon: null == offeringsPerSummon ? _self.offeringsPerSummon : offeringsPerSummon // ignore: cast_nullable_to_non_nullable
as int,buttons: null == buttons ? _self.buttons : buttons // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [SummonPrice].
extension SummonPricePatterns on SummonPrice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SummonPrice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SummonPrice() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SummonPrice value)  $default,){
final _that = this;
switch (_that) {
case _SummonPrice():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SummonPrice value)?  $default,){
final _that = this;
switch (_that) {
case _SummonPrice() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int offeringsPerSummon,  List<int> buttons)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SummonPrice() when $default != null:
return $default(_that.offeringsPerSummon,_that.buttons);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int offeringsPerSummon,  List<int> buttons)  $default,) {final _that = this;
switch (_that) {
case _SummonPrice():
return $default(_that.offeringsPerSummon,_that.buttons);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int offeringsPerSummon,  List<int> buttons)?  $default,) {final _that = this;
switch (_that) {
case _SummonPrice() when $default != null:
return $default(_that.offeringsPerSummon,_that.buttons);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SummonPrice implements SummonPrice {
  const _SummonPrice({required this.offeringsPerSummon, required  List<int> buttons}): _buttons = buttons;
  factory _SummonPrice.fromJson(Map<String, dynamic> json) => _$SummonPriceFromJson(json);

@override final  int offeringsPerSummon;
 final  List<int> _buttons;
@override List<int> get buttons {
  if (_buttons is EqualUnmodifiableListView) return _buttons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_buttons);
}


/// Create a copy of SummonPrice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SummonPriceCopyWith<_SummonPrice> get copyWith => __$SummonPriceCopyWithImpl<_SummonPrice>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SummonPriceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SummonPrice&&(identical(other.offeringsPerSummon, offeringsPerSummon) || other.offeringsPerSummon == offeringsPerSummon)&&const DeepCollectionEquality().equals(other.buttons, _buttons));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,offeringsPerSummon,const DeepCollectionEquality().hash(_buttons));
}

@override
String toString() {
    return 'SummonPrice(offeringsPerSummon: $offeringsPerSummon, buttons: $buttons)';
}


}

/// @nodoc
abstract mixin class _$SummonPriceCopyWith<$Res> implements $SummonPriceCopyWith<$Res> {
  factory _$SummonPriceCopyWith(_SummonPrice value, $Res Function(_SummonPrice) _then) = __$SummonPriceCopyWithImpl;
@override @useResult
$Res call({
 int offeringsPerSummon, List<int> buttons
});




}
/// @nodoc
class __$SummonPriceCopyWithImpl<$Res>
    implements _$SummonPriceCopyWith<$Res> {
  __$SummonPriceCopyWithImpl(this._self, this._then);

  final _SummonPrice _self;
  final $Res Function(_SummonPrice) _then;

/// Create a copy of SummonPrice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? offeringsPerSummon = null,Object? buttons = null,}) {
  return _then(_SummonPrice(
offeringsPerSummon: null == offeringsPerSummon ? _self.offeringsPerSummon : offeringsPerSummon // ignore: cast_nullable_to_non_nullable
as int,buttons: null == buttons ? _self._buttons : buttons // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}


/// @nodoc
mixin _$Pity {

 int get tier; int get at; List<int> get resetOnTiers; bool get sharedBanners;
/// Create a copy of Pity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PityCopyWith<Pity> get copyWith => _$PityCopyWithImpl<Pity>(this as Pity, _$identity);

  /// Serializes this Pity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Pity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Pity&&(identical(other.tier, _this.tier) || other.tier == _this.tier)&&(identical(other.at, _this.at) || other.at == _this.at)&&const DeepCollectionEquality().equals(other.resetOnTiers, _this.resetOnTiers)&&(identical(other.sharedBanners, _this.sharedBanners) || other.sharedBanners == _this.sharedBanners));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Pity;
  return Object.hash(runtimeType,_this.tier,_this.at,const DeepCollectionEquality().hash(_this.resetOnTiers),_this.sharedBanners);
}

@override
String toString() {
  final _this = this as Pity;
  return 'Pity(tier: ${_this.tier}, at: ${_this.at}, resetOnTiers: ${_this.resetOnTiers}, sharedBanners: ${_this.sharedBanners})';
}


}

/// @nodoc
abstract mixin class $PityCopyWith<$Res>  {
  factory $PityCopyWith(Pity value, $Res Function(Pity) _then) = _$PityCopyWithImpl;
@useResult
$Res call({
 int tier, int at, List<int> resetOnTiers, bool sharedBanners
});




}
/// @nodoc
class _$PityCopyWithImpl<$Res>
    implements $PityCopyWith<$Res> {
  _$PityCopyWithImpl(this._self, this._then);

  final Pity _self;
  final $Res Function(Pity) _then;

/// Create a copy of Pity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tier = null,Object? at = null,Object? resetOnTiers = null,Object? sharedBanners = null,}) {
  return _then(Pity(
tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as int,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as int,resetOnTiers: null == resetOnTiers ? _self.resetOnTiers : resetOnTiers // ignore: cast_nullable_to_non_nullable
as List<int>,sharedBanners: null == sharedBanners ? _self.sharedBanners : sharedBanners // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Pity].
extension PityPatterns on Pity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Pity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Pity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Pity value)  $default,){
final _that = this;
switch (_that) {
case _Pity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Pity value)?  $default,){
final _that = this;
switch (_that) {
case _Pity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int tier,  int at,  List<int> resetOnTiers,  bool sharedBanners)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Pity() when $default != null:
return $default(_that.tier,_that.at,_that.resetOnTiers,_that.sharedBanners);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int tier,  int at,  List<int> resetOnTiers,  bool sharedBanners)  $default,) {final _that = this;
switch (_that) {
case _Pity():
return $default(_that.tier,_that.at,_that.resetOnTiers,_that.sharedBanners);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int tier,  int at,  List<int> resetOnTiers,  bool sharedBanners)?  $default,) {final _that = this;
switch (_that) {
case _Pity() when $default != null:
return $default(_that.tier,_that.at,_that.resetOnTiers,_that.sharedBanners);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Pity implements Pity {
  const _Pity({required this.tier, required this.at, required  List<int> resetOnTiers, required this.sharedBanners}): _resetOnTiers = resetOnTiers;
  factory _Pity.fromJson(Map<String, dynamic> json) => _$PityFromJson(json);

@override final  int tier;
@override final  int at;
 final  List<int> _resetOnTiers;
@override List<int> get resetOnTiers {
  if (_resetOnTiers is EqualUnmodifiableListView) return _resetOnTiers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_resetOnTiers);
}

@override final  bool sharedBanners;

/// Create a copy of Pity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PityCopyWith<_Pity> get copyWith => __$PityCopyWithImpl<_Pity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PityToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Pity&&(identical(other.tier, tier) || other.tier == tier)&&(identical(other.at, at) || other.at == at)&&const DeepCollectionEquality().equals(other.resetOnTiers, _resetOnTiers)&&(identical(other.sharedBanners, sharedBanners) || other.sharedBanners == sharedBanners));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,tier,at,const DeepCollectionEquality().hash(_resetOnTiers),sharedBanners);
}

@override
String toString() {
    return 'Pity(tier: $tier, at: $at, resetOnTiers: $resetOnTiers, sharedBanners: $sharedBanners)';
}


}

/// @nodoc
abstract mixin class _$PityCopyWith<$Res> implements $PityCopyWith<$Res> {
  factory _$PityCopyWith(_Pity value, $Res Function(_Pity) _then) = __$PityCopyWithImpl;
@override @useResult
$Res call({
 int tier, int at, List<int> resetOnTiers, bool sharedBanners
});




}
/// @nodoc
class __$PityCopyWithImpl<$Res>
    implements _$PityCopyWith<$Res> {
  __$PityCopyWithImpl(this._self, this._then);

  final _Pity _self;
  final $Res Function(_Pity) _then;

/// Create a copy of Pity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tier = null,Object? at = null,Object? resetOnTiers = null,Object? sharedBanners = null,}) {
  return _then(_Pity(
tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as int,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as int,resetOnTiers: null == resetOnTiers ? _self._resetOnTiers : resetOnTiers // ignore: cast_nullable_to_non_nullable
as List<int>,sharedBanners: null == sharedBanners ? _self.sharedBanners : sharedBanners // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$SummonPools {

 List<String> get launchGods; HookSlice get hookSlice; List<String> get tutorialDemigods;
/// Create a copy of SummonPools
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SummonPoolsCopyWith<SummonPools> get copyWith => _$SummonPoolsCopyWithImpl<SummonPools>(this as SummonPools, _$identity);

  /// Serializes this SummonPools to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SummonPools;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SummonPools&&const DeepCollectionEquality().equals(other.launchGods, _this.launchGods)&&(identical(other.hookSlice, _this.hookSlice) || other.hookSlice == _this.hookSlice)&&const DeepCollectionEquality().equals(other.tutorialDemigods, _this.tutorialDemigods));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SummonPools;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.launchGods),_this.hookSlice,const DeepCollectionEquality().hash(_this.tutorialDemigods));
}

@override
String toString() {
  final _this = this as SummonPools;
  return 'SummonPools(launchGods: ${_this.launchGods}, hookSlice: ${_this.hookSlice}, tutorialDemigods: ${_this.tutorialDemigods})';
}


}

/// @nodoc
abstract mixin class $SummonPoolsCopyWith<$Res>  {
  factory $SummonPoolsCopyWith(SummonPools value, $Res Function(SummonPools) _then) = _$SummonPoolsCopyWithImpl;
@useResult
$Res call({
 List<String> launchGods, HookSlice hookSlice, List<String> tutorialDemigods
});


$HookSliceCopyWith<$Res> get hookSlice;

}
/// @nodoc
class _$SummonPoolsCopyWithImpl<$Res>
    implements $SummonPoolsCopyWith<$Res> {
  _$SummonPoolsCopyWithImpl(this._self, this._then);

  final SummonPools _self;
  final $Res Function(SummonPools) _then;

/// Create a copy of SummonPools
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? launchGods = null,Object? hookSlice = null,Object? tutorialDemigods = null,}) {
  return _then(SummonPools(
launchGods: null == launchGods ? _self.launchGods : launchGods // ignore: cast_nullable_to_non_nullable
as List<String>,hookSlice: null == hookSlice ? _self.hookSlice : hookSlice // ignore: cast_nullable_to_non_nullable
as HookSlice,tutorialDemigods: null == tutorialDemigods ? _self.tutorialDemigods : tutorialDemigods // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}
/// Create a copy of SummonPools
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HookSliceCopyWith<$Res> get hookSlice {
  
  return $HookSliceCopyWith<$Res>(_self.hookSlice, (value) {
    return _then(_self.copyWith(hookSlice: value));
  });
}
}


/// Adds pattern-matching-related methods to [SummonPools].
extension SummonPoolsPatterns on SummonPools {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SummonPools value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SummonPools() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SummonPools value)  $default,){
final _that = this;
switch (_that) {
case _SummonPools():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SummonPools value)?  $default,){
final _that = this;
switch (_that) {
case _SummonPools() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> launchGods,  HookSlice hookSlice,  List<String> tutorialDemigods)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SummonPools() when $default != null:
return $default(_that.launchGods,_that.hookSlice,_that.tutorialDemigods);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> launchGods,  HookSlice hookSlice,  List<String> tutorialDemigods)  $default,) {final _that = this;
switch (_that) {
case _SummonPools():
return $default(_that.launchGods,_that.hookSlice,_that.tutorialDemigods);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> launchGods,  HookSlice hookSlice,  List<String> tutorialDemigods)?  $default,) {final _that = this;
switch (_that) {
case _SummonPools() when $default != null:
return $default(_that.launchGods,_that.hookSlice,_that.tutorialDemigods);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SummonPools implements SummonPools {
  const _SummonPools({required  List<String> launchGods, required this.hookSlice, required  List<String> tutorialDemigods}): _launchGods = launchGods,_tutorialDemigods = tutorialDemigods;
  factory _SummonPools.fromJson(Map<String, dynamic> json) => _$SummonPoolsFromJson(json);

 final  List<String> _launchGods;
@override List<String> get launchGods {
  if (_launchGods is EqualUnmodifiableListView) return _launchGods;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_launchGods);
}

@override final  HookSlice hookSlice;
 final  List<String> _tutorialDemigods;
@override List<String> get tutorialDemigods {
  if (_tutorialDemigods is EqualUnmodifiableListView) return _tutorialDemigods;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tutorialDemigods);
}


/// Create a copy of SummonPools
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SummonPoolsCopyWith<_SummonPools> get copyWith => __$SummonPoolsCopyWithImpl<_SummonPools>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SummonPoolsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SummonPools&&const DeepCollectionEquality().equals(other.launchGods, _launchGods)&&(identical(other.hookSlice, hookSlice) || other.hookSlice == hookSlice)&&const DeepCollectionEquality().equals(other.tutorialDemigods, _tutorialDemigods));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_launchGods),hookSlice,const DeepCollectionEquality().hash(_tutorialDemigods));
}

@override
String toString() {
    return 'SummonPools(launchGods: $launchGods, hookSlice: $hookSlice, tutorialDemigods: $tutorialDemigods)';
}


}

/// @nodoc
abstract mixin class _$SummonPoolsCopyWith<$Res> implements $SummonPoolsCopyWith<$Res> {
  factory _$SummonPoolsCopyWith(_SummonPools value, $Res Function(_SummonPools) _then) = __$SummonPoolsCopyWithImpl;
@override @useResult
$Res call({
 List<String> launchGods, HookSlice hookSlice, List<String> tutorialDemigods
});


@override $HookSliceCopyWith<$Res> get hookSlice;

}
/// @nodoc
class __$SummonPoolsCopyWithImpl<$Res>
    implements _$SummonPoolsCopyWith<$Res> {
  __$SummonPoolsCopyWithImpl(this._self, this._then);

  final _SummonPools _self;
  final $Res Function(_SummonPools) _then;

/// Create a copy of SummonPools
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? launchGods = null,Object? hookSlice = null,Object? tutorialDemigods = null,}) {
  return _then(_SummonPools(
launchGods: null == launchGods ? _self._launchGods : launchGods // ignore: cast_nullable_to_non_nullable
as List<String>,hookSlice: null == hookSlice ? _self.hookSlice : hookSlice // ignore: cast_nullable_to_non_nullable
as HookSlice,tutorialDemigods: null == tutorialDemigods ? _self._tutorialDemigods : tutorialDemigods // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

/// Create a copy of SummonPools
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HookSliceCopyWith<$Res> get hookSlice {
  
  return $HookSliceCopyWith<$Res>(_self.hookSlice, (value) {
    return _then(_self.copyWith(hookSlice: value));
  });
}
}


/// @nodoc
mixin _$HookSlice {

 List<String> get pantheons; String get note;
/// Create a copy of HookSlice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HookSliceCopyWith<HookSlice> get copyWith => _$HookSliceCopyWithImpl<HookSlice>(this as HookSlice, _$identity);

  /// Serializes this HookSlice to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HookSlice;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HookSlice&&const DeepCollectionEquality().equals(other.pantheons, _this.pantheons)&&(identical(other.note, _this.note) || other.note == _this.note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HookSlice;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.pantheons),_this.note);
}

@override
String toString() {
  final _this = this as HookSlice;
  return 'HookSlice(pantheons: ${_this.pantheons}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $HookSliceCopyWith<$Res>  {
  factory $HookSliceCopyWith(HookSlice value, $Res Function(HookSlice) _then) = _$HookSliceCopyWithImpl;
@useResult
$Res call({
 List<String> pantheons, String note
});




}
/// @nodoc
class _$HookSliceCopyWithImpl<$Res>
    implements $HookSliceCopyWith<$Res> {
  _$HookSliceCopyWithImpl(this._self, this._then);

  final HookSlice _self;
  final $Res Function(HookSlice) _then;

/// Create a copy of HookSlice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pantheons = null,Object? note = null,}) {
  return _then(HookSlice(
pantheons: null == pantheons ? _self.pantheons : pantheons // ignore: cast_nullable_to_non_nullable
as List<String>,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [HookSlice].
extension HookSlicePatterns on HookSlice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HookSlice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HookSlice() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HookSlice value)  $default,){
final _that = this;
switch (_that) {
case _HookSlice():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HookSlice value)?  $default,){
final _that = this;
switch (_that) {
case _HookSlice() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> pantheons,  String note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HookSlice() when $default != null:
return $default(_that.pantheons,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> pantheons,  String note)  $default,) {final _that = this;
switch (_that) {
case _HookSlice():
return $default(_that.pantheons,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> pantheons,  String note)?  $default,) {final _that = this;
switch (_that) {
case _HookSlice() when $default != null:
return $default(_that.pantheons,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HookSlice implements HookSlice {
  const _HookSlice({required  List<String> pantheons, required this.note}): _pantheons = pantheons;
  factory _HookSlice.fromJson(Map<String, dynamic> json) => _$HookSliceFromJson(json);

 final  List<String> _pantheons;
@override List<String> get pantheons {
  if (_pantheons is EqualUnmodifiableListView) return _pantheons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pantheons);
}

@override final  String note;

/// Create a copy of HookSlice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HookSliceCopyWith<_HookSlice> get copyWith => __$HookSliceCopyWithImpl<_HookSlice>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HookSliceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HookSlice&&const DeepCollectionEquality().equals(other.pantheons, _pantheons)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_pantheons),note);
}

@override
String toString() {
    return 'HookSlice(pantheons: $pantheons, note: $note)';
}


}

/// @nodoc
abstract mixin class _$HookSliceCopyWith<$Res> implements $HookSliceCopyWith<$Res> {
  factory _$HookSliceCopyWith(_HookSlice value, $Res Function(_HookSlice) _then) = __$HookSliceCopyWithImpl;
@override @useResult
$Res call({
 List<String> pantheons, String note
});




}
/// @nodoc
class __$HookSliceCopyWithImpl<$Res>
    implements _$HookSliceCopyWith<$Res> {
  __$HookSliceCopyWithImpl(this._self, this._then);

  final _HookSlice _self;
  final $Res Function(_HookSlice) _then;

/// Create a copy of HookSlice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pantheons = null,Object? note = null,}) {
  return _then(_HookSlice(
pantheons: null == pantheons ? _self._pantheons : pantheons // ignore: cast_nullable_to_non_nullable
as List<String>,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$Banners {

 BannerDef get standard; BannerDef get featured;
/// Create a copy of Banners
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BannersCopyWith<Banners> get copyWith => _$BannersCopyWithImpl<Banners>(this as Banners, _$identity);

  /// Serializes this Banners to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Banners;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Banners&&(identical(other.standard, _this.standard) || other.standard == _this.standard)&&(identical(other.featured, _this.featured) || other.featured == _this.featured));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Banners;
  return Object.hash(runtimeType,_this.standard,_this.featured);
}

@override
String toString() {
  final _this = this as Banners;
  return 'Banners(standard: ${_this.standard}, featured: ${_this.featured})';
}


}

/// @nodoc
abstract mixin class $BannersCopyWith<$Res>  {
  factory $BannersCopyWith(Banners value, $Res Function(Banners) _then) = _$BannersCopyWithImpl;
@useResult
$Res call({
 BannerDef standard, BannerDef featured
});


$BannerDefCopyWith<$Res> get standard;$BannerDefCopyWith<$Res> get featured;

}
/// @nodoc
class _$BannersCopyWithImpl<$Res>
    implements $BannersCopyWith<$Res> {
  _$BannersCopyWithImpl(this._self, this._then);

  final Banners _self;
  final $Res Function(Banners) _then;

/// Create a copy of Banners
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? standard = null,Object? featured = null,}) {
  return _then(Banners(
standard: null == standard ? _self.standard : standard // ignore: cast_nullable_to_non_nullable
as BannerDef,featured: null == featured ? _self.featured : featured // ignore: cast_nullable_to_non_nullable
as BannerDef,
  ));
}
/// Create a copy of Banners
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BannerDefCopyWith<$Res> get standard {
  
  return $BannerDefCopyWith<$Res>(_self.standard, (value) {
    return _then(_self.copyWith(standard: value));
  });
}/// Create a copy of Banners
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BannerDefCopyWith<$Res> get featured {
  
  return $BannerDefCopyWith<$Res>(_self.featured, (value) {
    return _then(_self.copyWith(featured: value));
  });
}
}


/// Adds pattern-matching-related methods to [Banners].
extension BannersPatterns on Banners {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Banners value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Banners() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Banners value)  $default,){
final _that = this;
switch (_that) {
case _Banners():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Banners value)?  $default,){
final _that = this;
switch (_that) {
case _Banners() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BannerDef standard,  BannerDef featured)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Banners() when $default != null:
return $default(_that.standard,_that.featured);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BannerDef standard,  BannerDef featured)  $default,) {final _that = this;
switch (_that) {
case _Banners():
return $default(_that.standard,_that.featured);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BannerDef standard,  BannerDef featured)?  $default,) {final _that = this;
switch (_that) {
case _Banners() when $default != null:
return $default(_that.standard,_that.featured);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Banners implements Banners {
  const _Banners({required this.standard, required this.featured});
  factory _Banners.fromJson(Map<String, dynamic> json) => _$BannersFromJson(json);

@override final  BannerDef standard;
@override final  BannerDef featured;

/// Create a copy of Banners
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BannersCopyWith<_Banners> get copyWith => __$BannersCopyWithImpl<_Banners>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BannersToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Banners&&(identical(other.standard, standard) || other.standard == standard)&&(identical(other.featured, featured) || other.featured == featured));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,standard,featured);
}

@override
String toString() {
    return 'Banners(standard: $standard, featured: $featured)';
}


}

/// @nodoc
abstract mixin class _$BannersCopyWith<$Res> implements $BannersCopyWith<$Res> {
  factory _$BannersCopyWith(_Banners value, $Res Function(_Banners) _then) = __$BannersCopyWithImpl;
@override @useResult
$Res call({
 BannerDef standard, BannerDef featured
});


@override $BannerDefCopyWith<$Res> get standard;@override $BannerDefCopyWith<$Res> get featured;

}
/// @nodoc
class __$BannersCopyWithImpl<$Res>
    implements _$BannersCopyWith<$Res> {
  __$BannersCopyWithImpl(this._self, this._then);

  final _Banners _self;
  final $Res Function(_Banners) _then;

/// Create a copy of Banners
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? standard = null,Object? featured = null,}) {
  return _then(_Banners(
standard: null == standard ? _self.standard : standard // ignore: cast_nullable_to_non_nullable
as BannerDef,featured: null == featured ? _self.featured : featured // ignore: cast_nullable_to_non_nullable
as BannerDef,
  ));
}

/// Create a copy of Banners
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BannerDefCopyWith<$Res> get standard {
  
  return $BannerDefCopyWith<$Res>(_self.standard, (value) {
    return _then(_self.copyWith(standard: value));
  });
}/// Create a copy of Banners
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BannerDefCopyWith<$Res> get featured {
  
  return $BannerDefCopyWith<$Res>(_self.featured, (value) {
    return _then(_self.copyWith(featured: value));
  });
}
}


/// @nodoc
mixin _$BannerDef {

 String get nameKey; UnlockRule get unlock; int? get rotationDays; double? get featuredShareOfGod; bool? get featuredGuarantee; List<String>? get rotation;
/// Create a copy of BannerDef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BannerDefCopyWith<BannerDef> get copyWith => _$BannerDefCopyWithImpl<BannerDef>(this as BannerDef, _$identity);

  /// Serializes this BannerDef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BannerDef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BannerDef&&(identical(other.nameKey, _this.nameKey) || other.nameKey == _this.nameKey)&&(identical(other.unlock, _this.unlock) || other.unlock == _this.unlock)&&(identical(other.rotationDays, _this.rotationDays) || other.rotationDays == _this.rotationDays)&&(identical(other.featuredShareOfGod, _this.featuredShareOfGod) || other.featuredShareOfGod == _this.featuredShareOfGod)&&(identical(other.featuredGuarantee, _this.featuredGuarantee) || other.featuredGuarantee == _this.featuredGuarantee)&&const DeepCollectionEquality().equals(other.rotation, _this.rotation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BannerDef;
  return Object.hash(runtimeType,_this.nameKey,_this.unlock,_this.rotationDays,_this.featuredShareOfGod,_this.featuredGuarantee,const DeepCollectionEquality().hash(_this.rotation));
}

@override
String toString() {
  final _this = this as BannerDef;
  return 'BannerDef(nameKey: ${_this.nameKey}, unlock: ${_this.unlock}, rotationDays: ${_this.rotationDays}, featuredShareOfGod: ${_this.featuredShareOfGod}, featuredGuarantee: ${_this.featuredGuarantee}, rotation: ${_this.rotation})';
}


}

/// @nodoc
abstract mixin class $BannerDefCopyWith<$Res>  {
  factory $BannerDefCopyWith(BannerDef value, $Res Function(BannerDef) _then) = _$BannerDefCopyWithImpl;
@useResult
$Res call({
 String nameKey, UnlockRule unlock, int? rotationDays, double? featuredShareOfGod, bool? featuredGuarantee, List<String>? rotation
});




}
/// @nodoc
class _$BannerDefCopyWithImpl<$Res>
    implements $BannerDefCopyWith<$Res> {
  _$BannerDefCopyWithImpl(this._self, this._then);

  final BannerDef _self;
  final $Res Function(BannerDef) _then;

/// Create a copy of BannerDef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nameKey = null,Object? unlock = null,Object? rotationDays = freezed,Object? featuredShareOfGod = freezed,Object? featuredGuarantee = freezed,Object? rotation = freezed,}) {
  return _then(BannerDef(
nameKey: null == nameKey ? _self.nameKey : nameKey // ignore: cast_nullable_to_non_nullable
as String,unlock: null == unlock ? _self.unlock : unlock // ignore: cast_nullable_to_non_nullable
as UnlockRule,rotationDays: freezed == rotationDays ? _self.rotationDays : rotationDays // ignore: cast_nullable_to_non_nullable
as int?,featuredShareOfGod: freezed == featuredShareOfGod ? _self.featuredShareOfGod : featuredShareOfGod // ignore: cast_nullable_to_non_nullable
as double?,featuredGuarantee: freezed == featuredGuarantee ? _self.featuredGuarantee : featuredGuarantee // ignore: cast_nullable_to_non_nullable
as bool?,rotation: freezed == rotation ? _self.rotation : rotation // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}

}


/// Adds pattern-matching-related methods to [BannerDef].
extension BannerDefPatterns on BannerDef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BannerDef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BannerDef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BannerDef value)  $default,){
final _that = this;
switch (_that) {
case _BannerDef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BannerDef value)?  $default,){
final _that = this;
switch (_that) {
case _BannerDef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String nameKey,  UnlockRule unlock,  int? rotationDays,  double? featuredShareOfGod,  bool? featuredGuarantee,  List<String>? rotation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BannerDef() when $default != null:
return $default(_that.nameKey,_that.unlock,_that.rotationDays,_that.featuredShareOfGod,_that.featuredGuarantee,_that.rotation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String nameKey,  UnlockRule unlock,  int? rotationDays,  double? featuredShareOfGod,  bool? featuredGuarantee,  List<String>? rotation)  $default,) {final _that = this;
switch (_that) {
case _BannerDef():
return $default(_that.nameKey,_that.unlock,_that.rotationDays,_that.featuredShareOfGod,_that.featuredGuarantee,_that.rotation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String nameKey,  UnlockRule unlock,  int? rotationDays,  double? featuredShareOfGod,  bool? featuredGuarantee,  List<String>? rotation)?  $default,) {final _that = this;
switch (_that) {
case _BannerDef() when $default != null:
return $default(_that.nameKey,_that.unlock,_that.rotationDays,_that.featuredShareOfGod,_that.featuredGuarantee,_that.rotation);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BannerDef implements BannerDef {
  const _BannerDef({required this.nameKey, required this.unlock, this.rotationDays, this.featuredShareOfGod, this.featuredGuarantee,  List<String>? rotation}): _rotation = rotation;
  factory _BannerDef.fromJson(Map<String, dynamic> json) => _$BannerDefFromJson(json);

@override final  String nameKey;
@override final  UnlockRule unlock;
@override final  int? rotationDays;
@override final  double? featuredShareOfGod;
@override final  bool? featuredGuarantee;
 final  List<String>? _rotation;
@override List<String>? get rotation {
  final value = _rotation;
  if (value == null) return null;
  if (_rotation is EqualUnmodifiableListView) return _rotation;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of BannerDef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BannerDefCopyWith<_BannerDef> get copyWith => __$BannerDefCopyWithImpl<_BannerDef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BannerDefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BannerDef&&(identical(other.nameKey, nameKey) || other.nameKey == nameKey)&&(identical(other.unlock, unlock) || other.unlock == unlock)&&(identical(other.rotationDays, rotationDays) || other.rotationDays == rotationDays)&&(identical(other.featuredShareOfGod, featuredShareOfGod) || other.featuredShareOfGod == featuredShareOfGod)&&(identical(other.featuredGuarantee, featuredGuarantee) || other.featuredGuarantee == featuredGuarantee)&&const DeepCollectionEquality().equals(other.rotation, _rotation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,nameKey,unlock,rotationDays,featuredShareOfGod,featuredGuarantee,const DeepCollectionEquality().hash(_rotation));
}

@override
String toString() {
    return 'BannerDef(nameKey: $nameKey, unlock: $unlock, rotationDays: $rotationDays, featuredShareOfGod: $featuredShareOfGod, featuredGuarantee: $featuredGuarantee, rotation: $rotation)';
}


}

/// @nodoc
abstract mixin class _$BannerDefCopyWith<$Res> implements $BannerDefCopyWith<$Res> {
  factory _$BannerDefCopyWith(_BannerDef value, $Res Function(_BannerDef) _then) = __$BannerDefCopyWithImpl;
@override @useResult
$Res call({
 String nameKey, UnlockRule unlock, int? rotationDays, double? featuredShareOfGod, bool? featuredGuarantee, List<String>? rotation
});




}
/// @nodoc
class __$BannerDefCopyWithImpl<$Res>
    implements _$BannerDefCopyWith<$Res> {
  __$BannerDefCopyWithImpl(this._self, this._then);

  final _BannerDef _self;
  final $Res Function(_BannerDef) _then;

/// Create a copy of BannerDef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nameKey = null,Object? unlock = null,Object? rotationDays = freezed,Object? featuredShareOfGod = freezed,Object? featuredGuarantee = freezed,Object? rotation = freezed,}) {
  return _then(_BannerDef(
nameKey: null == nameKey ? _self.nameKey : nameKey // ignore: cast_nullable_to_non_nullable
as String,unlock: null == unlock ? _self.unlock : unlock // ignore: cast_nullable_to_non_nullable
as UnlockRule,rotationDays: freezed == rotationDays ? _self.rotationDays : rotationDays // ignore: cast_nullable_to_non_nullable
as int?,featuredShareOfGod: freezed == featuredShareOfGod ? _self.featuredShareOfGod : featuredShareOfGod // ignore: cast_nullable_to_non_nullable
as double?,featuredGuarantee: freezed == featuredGuarantee ? _self.featuredGuarantee : featuredGuarantee // ignore: cast_nullable_to_non_nullable
as bool?,rotation: freezed == rotation ? _self._rotation : rotation // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}


}


/// @nodoc
mixin _$Altar {

 int get god; int get primordial; UnlockRule get unlock; bool get neverShiny; String get requirement;
/// Create a copy of Altar
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AltarCopyWith<Altar> get copyWith => _$AltarCopyWithImpl<Altar>(this as Altar, _$identity);

  /// Serializes this Altar to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Altar;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Altar&&(identical(other.god, _this.god) || other.god == _this.god)&&(identical(other.primordial, _this.primordial) || other.primordial == _this.primordial)&&(identical(other.unlock, _this.unlock) || other.unlock == _this.unlock)&&(identical(other.neverShiny, _this.neverShiny) || other.neverShiny == _this.neverShiny)&&(identical(other.requirement, _this.requirement) || other.requirement == _this.requirement));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Altar;
  return Object.hash(runtimeType,_this.god,_this.primordial,_this.unlock,_this.neverShiny,_this.requirement);
}

@override
String toString() {
  final _this = this as Altar;
  return 'Altar(god: ${_this.god}, primordial: ${_this.primordial}, unlock: ${_this.unlock}, neverShiny: ${_this.neverShiny}, requirement: ${_this.requirement})';
}


}

/// @nodoc
abstract mixin class $AltarCopyWith<$Res>  {
  factory $AltarCopyWith(Altar value, $Res Function(Altar) _then) = _$AltarCopyWithImpl;
@useResult
$Res call({
 int god, int primordial, UnlockRule unlock, bool neverShiny, String requirement
});




}
/// @nodoc
class _$AltarCopyWithImpl<$Res>
    implements $AltarCopyWith<$Res> {
  _$AltarCopyWithImpl(this._self, this._then);

  final Altar _self;
  final $Res Function(Altar) _then;

/// Create a copy of Altar
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? god = null,Object? primordial = null,Object? unlock = null,Object? neverShiny = null,Object? requirement = null,}) {
  return _then(Altar(
god: null == god ? _self.god : god // ignore: cast_nullable_to_non_nullable
as int,primordial: null == primordial ? _self.primordial : primordial // ignore: cast_nullable_to_non_nullable
as int,unlock: null == unlock ? _self.unlock : unlock // ignore: cast_nullable_to_non_nullable
as UnlockRule,neverShiny: null == neverShiny ? _self.neverShiny : neverShiny // ignore: cast_nullable_to_non_nullable
as bool,requirement: null == requirement ? _self.requirement : requirement // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Altar].
extension AltarPatterns on Altar {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Altar value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Altar() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Altar value)  $default,){
final _that = this;
switch (_that) {
case _Altar():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Altar value)?  $default,){
final _that = this;
switch (_that) {
case _Altar() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int god,  int primordial,  UnlockRule unlock,  bool neverShiny,  String requirement)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Altar() when $default != null:
return $default(_that.god,_that.primordial,_that.unlock,_that.neverShiny,_that.requirement);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int god,  int primordial,  UnlockRule unlock,  bool neverShiny,  String requirement)  $default,) {final _that = this;
switch (_that) {
case _Altar():
return $default(_that.god,_that.primordial,_that.unlock,_that.neverShiny,_that.requirement);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int god,  int primordial,  UnlockRule unlock,  bool neverShiny,  String requirement)?  $default,) {final _that = this;
switch (_that) {
case _Altar() when $default != null:
return $default(_that.god,_that.primordial,_that.unlock,_that.neverShiny,_that.requirement);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Altar implements Altar {
  const _Altar({required this.god, required this.primordial, required this.unlock, required this.neverShiny, required this.requirement});
  factory _Altar.fromJson(Map<String, dynamic> json) => _$AltarFromJson(json);

@override final  int god;
@override final  int primordial;
@override final  UnlockRule unlock;
@override final  bool neverShiny;
@override final  String requirement;

/// Create a copy of Altar
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AltarCopyWith<_Altar> get copyWith => __$AltarCopyWithImpl<_Altar>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AltarToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Altar&&(identical(other.god, god) || other.god == god)&&(identical(other.primordial, primordial) || other.primordial == primordial)&&(identical(other.unlock, unlock) || other.unlock == unlock)&&(identical(other.neverShiny, neverShiny) || other.neverShiny == neverShiny)&&(identical(other.requirement, requirement) || other.requirement == requirement));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,god,primordial,unlock,neverShiny,requirement);
}

@override
String toString() {
    return 'Altar(god: $god, primordial: $primordial, unlock: $unlock, neverShiny: $neverShiny, requirement: $requirement)';
}


}

/// @nodoc
abstract mixin class _$AltarCopyWith<$Res> implements $AltarCopyWith<$Res> {
  factory _$AltarCopyWith(_Altar value, $Res Function(_Altar) _then) = __$AltarCopyWithImpl;
@override @useResult
$Res call({
 int god, int primordial, UnlockRule unlock, bool neverShiny, String requirement
});




}
/// @nodoc
class __$AltarCopyWithImpl<$Res>
    implements _$AltarCopyWith<$Res> {
  __$AltarCopyWithImpl(this._self, this._then);

  final _Altar _self;
  final $Res Function(_Altar) _then;

/// Create a copy of Altar
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? god = null,Object? primordial = null,Object? unlock = null,Object? neverShiny = null,Object? requirement = null,}) {
  return _then(_Altar(
god: null == god ? _self.god : god // ignore: cast_nullable_to_non_nullable
as int,primordial: null == primordial ? _self.primordial : primordial // ignore: cast_nullable_to_non_nullable
as int,unlock: null == unlock ? _self.unlock : unlock // ignore: cast_nullable_to_non_nullable
as UnlockRule,neverShiny: null == neverShiny ? _self.neverShiny : neverShiny // ignore: cast_nullable_to_non_nullable
as bool,requirement: null == requirement ? _self.requirement : requirement // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$AutoSummon {

 List<String> get stops;
/// Create a copy of AutoSummon
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AutoSummonCopyWith<AutoSummon> get copyWith => _$AutoSummonCopyWithImpl<AutoSummon>(this as AutoSummon, _$identity);

  /// Serializes this AutoSummon to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AutoSummon;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AutoSummon&&const DeepCollectionEquality().equals(other.stops, _this.stops));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AutoSummon;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.stops));
}

@override
String toString() {
  final _this = this as AutoSummon;
  return 'AutoSummon(stops: ${_this.stops})';
}


}

/// @nodoc
abstract mixin class $AutoSummonCopyWith<$Res>  {
  factory $AutoSummonCopyWith(AutoSummon value, $Res Function(AutoSummon) _then) = _$AutoSummonCopyWithImpl;
@useResult
$Res call({
 List<String> stops
});




}
/// @nodoc
class _$AutoSummonCopyWithImpl<$Res>
    implements $AutoSummonCopyWith<$Res> {
  _$AutoSummonCopyWithImpl(this._self, this._then);

  final AutoSummon _self;
  final $Res Function(AutoSummon) _then;

/// Create a copy of AutoSummon
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stops = null,}) {
  return _then(AutoSummon(
stops: null == stops ? _self.stops : stops // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [AutoSummon].
extension AutoSummonPatterns on AutoSummon {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AutoSummon value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AutoSummon() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AutoSummon value)  $default,){
final _that = this;
switch (_that) {
case _AutoSummon():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AutoSummon value)?  $default,){
final _that = this;
switch (_that) {
case _AutoSummon() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> stops)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AutoSummon() when $default != null:
return $default(_that.stops);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> stops)  $default,) {final _that = this;
switch (_that) {
case _AutoSummon():
return $default(_that.stops);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> stops)?  $default,) {final _that = this;
switch (_that) {
case _AutoSummon() when $default != null:
return $default(_that.stops);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AutoSummon implements AutoSummon {
  const _AutoSummon({required  List<String> stops}): _stops = stops;
  factory _AutoSummon.fromJson(Map<String, dynamic> json) => _$AutoSummonFromJson(json);

 final  List<String> _stops;
@override List<String> get stops {
  if (_stops is EqualUnmodifiableListView) return _stops;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stops);
}


/// Create a copy of AutoSummon
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AutoSummonCopyWith<_AutoSummon> get copyWith => __$AutoSummonCopyWithImpl<_AutoSummon>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AutoSummonToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AutoSummon&&const DeepCollectionEquality().equals(other.stops, _stops));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_stops));
}

@override
String toString() {
    return 'AutoSummon(stops: $stops)';
}


}

/// @nodoc
abstract mixin class _$AutoSummonCopyWith<$Res> implements $AutoSummonCopyWith<$Res> {
  factory _$AutoSummonCopyWith(_AutoSummon value, $Res Function(_AutoSummon) _then) = __$AutoSummonCopyWithImpl;
@override @useResult
$Res call({
 List<String> stops
});




}
/// @nodoc
class __$AutoSummonCopyWithImpl<$Res>
    implements _$AutoSummonCopyWith<$Res> {
  __$AutoSummonCopyWithImpl(this._self, this._then);

  final _AutoSummon _self;
  final $Res Function(_AutoSummon) _then;

/// Create a copy of AutoSummon
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stops = null,}) {
  return _then(_AutoSummon(
stops: null == stops ? _self._stops : stops // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$AutoRelease {

 List<int> get tiers; bool get defaultOn; bool get shinyOption; List<String> get never;
/// Create a copy of AutoRelease
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AutoReleaseCopyWith<AutoRelease> get copyWith => _$AutoReleaseCopyWithImpl<AutoRelease>(this as AutoRelease, _$identity);

  /// Serializes this AutoRelease to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AutoRelease;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AutoRelease&&const DeepCollectionEquality().equals(other.tiers, _this.tiers)&&(identical(other.defaultOn, _this.defaultOn) || other.defaultOn == _this.defaultOn)&&(identical(other.shinyOption, _this.shinyOption) || other.shinyOption == _this.shinyOption)&&const DeepCollectionEquality().equals(other.never, _this.never));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AutoRelease;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.tiers),_this.defaultOn,_this.shinyOption,const DeepCollectionEquality().hash(_this.never));
}

@override
String toString() {
  final _this = this as AutoRelease;
  return 'AutoRelease(tiers: ${_this.tiers}, defaultOn: ${_this.defaultOn}, shinyOption: ${_this.shinyOption}, never: ${_this.never})';
}


}

/// @nodoc
abstract mixin class $AutoReleaseCopyWith<$Res>  {
  factory $AutoReleaseCopyWith(AutoRelease value, $Res Function(AutoRelease) _then) = _$AutoReleaseCopyWithImpl;
@useResult
$Res call({
 List<int> tiers, bool defaultOn, bool shinyOption, List<String> never
});




}
/// @nodoc
class _$AutoReleaseCopyWithImpl<$Res>
    implements $AutoReleaseCopyWith<$Res> {
  _$AutoReleaseCopyWithImpl(this._self, this._then);

  final AutoRelease _self;
  final $Res Function(AutoRelease) _then;

/// Create a copy of AutoRelease
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tiers = null,Object? defaultOn = null,Object? shinyOption = null,Object? never = null,}) {
  return _then(AutoRelease(
tiers: null == tiers ? _self.tiers : tiers // ignore: cast_nullable_to_non_nullable
as List<int>,defaultOn: null == defaultOn ? _self.defaultOn : defaultOn // ignore: cast_nullable_to_non_nullable
as bool,shinyOption: null == shinyOption ? _self.shinyOption : shinyOption // ignore: cast_nullable_to_non_nullable
as bool,never: null == never ? _self.never : never // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [AutoRelease].
extension AutoReleasePatterns on AutoRelease {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AutoRelease value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AutoRelease() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AutoRelease value)  $default,){
final _that = this;
switch (_that) {
case _AutoRelease():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AutoRelease value)?  $default,){
final _that = this;
switch (_that) {
case _AutoRelease() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<int> tiers,  bool defaultOn,  bool shinyOption,  List<String> never)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AutoRelease() when $default != null:
return $default(_that.tiers,_that.defaultOn,_that.shinyOption,_that.never);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<int> tiers,  bool defaultOn,  bool shinyOption,  List<String> never)  $default,) {final _that = this;
switch (_that) {
case _AutoRelease():
return $default(_that.tiers,_that.defaultOn,_that.shinyOption,_that.never);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<int> tiers,  bool defaultOn,  bool shinyOption,  List<String> never)?  $default,) {final _that = this;
switch (_that) {
case _AutoRelease() when $default != null:
return $default(_that.tiers,_that.defaultOn,_that.shinyOption,_that.never);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AutoRelease implements AutoRelease {
  const _AutoRelease({required  List<int> tiers, required this.defaultOn, required this.shinyOption, required  List<String> never}): _tiers = tiers,_never = never;
  factory _AutoRelease.fromJson(Map<String, dynamic> json) => _$AutoReleaseFromJson(json);

 final  List<int> _tiers;
@override List<int> get tiers {
  if (_tiers is EqualUnmodifiableListView) return _tiers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tiers);
}

@override final  bool defaultOn;
@override final  bool shinyOption;
 final  List<String> _never;
@override List<String> get never {
  if (_never is EqualUnmodifiableListView) return _never;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_never);
}


/// Create a copy of AutoRelease
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AutoReleaseCopyWith<_AutoRelease> get copyWith => __$AutoReleaseCopyWithImpl<_AutoRelease>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AutoReleaseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AutoRelease&&const DeepCollectionEquality().equals(other.tiers, _tiers)&&(identical(other.defaultOn, defaultOn) || other.defaultOn == defaultOn)&&(identical(other.shinyOption, shinyOption) || other.shinyOption == shinyOption)&&const DeepCollectionEquality().equals(other.never, _never));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_tiers),defaultOn,shinyOption,const DeepCollectionEquality().hash(_never));
}

@override
String toString() {
    return 'AutoRelease(tiers: $tiers, defaultOn: $defaultOn, shinyOption: $shinyOption, never: $never)';
}


}

/// @nodoc
abstract mixin class _$AutoReleaseCopyWith<$Res> implements $AutoReleaseCopyWith<$Res> {
  factory _$AutoReleaseCopyWith(_AutoRelease value, $Res Function(_AutoRelease) _then) = __$AutoReleaseCopyWithImpl;
@override @useResult
$Res call({
 List<int> tiers, bool defaultOn, bool shinyOption, List<String> never
});




}
/// @nodoc
class __$AutoReleaseCopyWithImpl<$Res>
    implements _$AutoReleaseCopyWith<$Res> {
  __$AutoReleaseCopyWithImpl(this._self, this._then);

  final _AutoRelease _self;
  final $Res Function(_AutoRelease) _then;

/// Create a copy of AutoRelease
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tiers = null,Object? defaultOn = null,Object? shinyOption = null,Object? never = null,}) {
  return _then(_AutoRelease(
tiers: null == tiers ? _self._tiers : tiers // ignore: cast_nullable_to_non_nullable
as List<int>,defaultOn: null == defaultOn ? _self.defaultOn : defaultOn // ignore: cast_nullable_to_non_nullable
as bool,shinyOption: null == shinyOption ? _self.shinyOption : shinyOption // ignore: cast_nullable_to_non_nullable
as bool,never: null == never ? _self._never : never // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$CutsceneRules {

 List<int> get tiers; double get skipAfterS; List<String> get setting;
/// Create a copy of CutsceneRules
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CutsceneRulesCopyWith<CutsceneRules> get copyWith => _$CutsceneRulesCopyWithImpl<CutsceneRules>(this as CutsceneRules, _$identity);

  /// Serializes this CutsceneRules to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CutsceneRules;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CutsceneRules&&const DeepCollectionEquality().equals(other.tiers, _this.tiers)&&(identical(other.skipAfterS, _this.skipAfterS) || other.skipAfterS == _this.skipAfterS)&&const DeepCollectionEquality().equals(other.setting, _this.setting));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CutsceneRules;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.tiers),_this.skipAfterS,const DeepCollectionEquality().hash(_this.setting));
}

@override
String toString() {
  final _this = this as CutsceneRules;
  return 'CutsceneRules(tiers: ${_this.tiers}, skipAfterS: ${_this.skipAfterS}, setting: ${_this.setting})';
}


}

/// @nodoc
abstract mixin class $CutsceneRulesCopyWith<$Res>  {
  factory $CutsceneRulesCopyWith(CutsceneRules value, $Res Function(CutsceneRules) _then) = _$CutsceneRulesCopyWithImpl;
@useResult
$Res call({
 List<int> tiers, double skipAfterS, List<String> setting
});




}
/// @nodoc
class _$CutsceneRulesCopyWithImpl<$Res>
    implements $CutsceneRulesCopyWith<$Res> {
  _$CutsceneRulesCopyWithImpl(this._self, this._then);

  final CutsceneRules _self;
  final $Res Function(CutsceneRules) _then;

/// Create a copy of CutsceneRules
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tiers = null,Object? skipAfterS = null,Object? setting = null,}) {
  return _then(CutsceneRules(
tiers: null == tiers ? _self.tiers : tiers // ignore: cast_nullable_to_non_nullable
as List<int>,skipAfterS: null == skipAfterS ? _self.skipAfterS : skipAfterS // ignore: cast_nullable_to_non_nullable
as double,setting: null == setting ? _self.setting : setting // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [CutsceneRules].
extension CutsceneRulesPatterns on CutsceneRules {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CutsceneRules value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CutsceneRules() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CutsceneRules value)  $default,){
final _that = this;
switch (_that) {
case _CutsceneRules():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CutsceneRules value)?  $default,){
final _that = this;
switch (_that) {
case _CutsceneRules() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<int> tiers,  double skipAfterS,  List<String> setting)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CutsceneRules() when $default != null:
return $default(_that.tiers,_that.skipAfterS,_that.setting);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<int> tiers,  double skipAfterS,  List<String> setting)  $default,) {final _that = this;
switch (_that) {
case _CutsceneRules():
return $default(_that.tiers,_that.skipAfterS,_that.setting);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<int> tiers,  double skipAfterS,  List<String> setting)?  $default,) {final _that = this;
switch (_that) {
case _CutsceneRules() when $default != null:
return $default(_that.tiers,_that.skipAfterS,_that.setting);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CutsceneRules implements CutsceneRules {
  const _CutsceneRules({required  List<int> tiers, required this.skipAfterS, required  List<String> setting}): _tiers = tiers,_setting = setting;
  factory _CutsceneRules.fromJson(Map<String, dynamic> json) => _$CutsceneRulesFromJson(json);

 final  List<int> _tiers;
@override List<int> get tiers {
  if (_tiers is EqualUnmodifiableListView) return _tiers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tiers);
}

@override final  double skipAfterS;
 final  List<String> _setting;
@override List<String> get setting {
  if (_setting is EqualUnmodifiableListView) return _setting;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_setting);
}


/// Create a copy of CutsceneRules
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CutsceneRulesCopyWith<_CutsceneRules> get copyWith => __$CutsceneRulesCopyWithImpl<_CutsceneRules>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CutsceneRulesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CutsceneRules&&const DeepCollectionEquality().equals(other.tiers, _tiers)&&(identical(other.skipAfterS, skipAfterS) || other.skipAfterS == skipAfterS)&&const DeepCollectionEquality().equals(other.setting, _setting));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_tiers),skipAfterS,const DeepCollectionEquality().hash(_setting));
}

@override
String toString() {
    return 'CutsceneRules(tiers: $tiers, skipAfterS: $skipAfterS, setting: $setting)';
}


}

/// @nodoc
abstract mixin class _$CutsceneRulesCopyWith<$Res> implements $CutsceneRulesCopyWith<$Res> {
  factory _$CutsceneRulesCopyWith(_CutsceneRules value, $Res Function(_CutsceneRules) _then) = __$CutsceneRulesCopyWithImpl;
@override @useResult
$Res call({
 List<int> tiers, double skipAfterS, List<String> setting
});




}
/// @nodoc
class __$CutsceneRulesCopyWithImpl<$Res>
    implements _$CutsceneRulesCopyWith<$Res> {
  __$CutsceneRulesCopyWithImpl(this._self, this._then);

  final _CutsceneRules _self;
  final $Res Function(_CutsceneRules) _then;

/// Create a copy of CutsceneRules
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tiers = null,Object? skipAfterS = null,Object? setting = null,}) {
  return _then(_CutsceneRules(
tiers: null == tiers ? _self._tiers : tiers // ignore: cast_nullable_to_non_nullable
as List<int>,skipAfterS: null == skipAfterS ? _self.skipAfterS : skipAfterS // ignore: cast_nullable_to_non_nullable
as double,setting: null == setting ? _self._setting : setting // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$SourceTag {

 String get source;
/// Create a copy of SourceTag
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SourceTagCopyWith<SourceTag> get copyWith => _$SourceTagCopyWithImpl<SourceTag>(this as SourceTag, _$identity);

  /// Serializes this SourceTag to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SourceTag;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SourceTag&&(identical(other.source, _this.source) || other.source == _this.source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SourceTag;
  return Object.hash(runtimeType,_this.source);
}

@override
String toString() {
  final _this = this as SourceTag;
  return 'SourceTag(source: ${_this.source})';
}


}

/// @nodoc
abstract mixin class $SourceTagCopyWith<$Res>  {
  factory $SourceTagCopyWith(SourceTag value, $Res Function(SourceTag) _then) = _$SourceTagCopyWithImpl;
@useResult
$Res call({
 String source
});




}
/// @nodoc
class _$SourceTagCopyWithImpl<$Res>
    implements $SourceTagCopyWith<$Res> {
  _$SourceTagCopyWithImpl(this._self, this._then);

  final SourceTag _self;
  final $Res Function(SourceTag) _then;

/// Create a copy of SourceTag
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? source = null,}) {
  return _then(SourceTag(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SourceTag].
extension SourceTagPatterns on SourceTag {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SourceTag value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SourceTag() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SourceTag value)  $default,){
final _that = this;
switch (_that) {
case _SourceTag():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SourceTag value)?  $default,){
final _that = this;
switch (_that) {
case _SourceTag() when $default != null:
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
case _SourceTag() when $default != null:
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
case _SourceTag():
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
case _SourceTag() when $default != null:
return $default(_that.source);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SourceTag implements SourceTag {
  const _SourceTag({required this.source});
  factory _SourceTag.fromJson(Map<String, dynamic> json) => _$SourceTagFromJson(json);

@override final  String source;

/// Create a copy of SourceTag
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SourceTagCopyWith<_SourceTag> get copyWith => __$SourceTagCopyWithImpl<_SourceTag>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SourceTagToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SourceTag&&(identical(other.source, source) || other.source == source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,source);
}

@override
String toString() {
    return 'SourceTag(source: $source)';
}


}

/// @nodoc
abstract mixin class _$SourceTagCopyWith<$Res> implements $SourceTagCopyWith<$Res> {
  factory _$SourceTagCopyWith(_SourceTag value, $Res Function(_SourceTag) _then) = __$SourceTagCopyWithImpl;
@override @useResult
$Res call({
 String source
});




}
/// @nodoc
class __$SourceTagCopyWithImpl<$Res>
    implements _$SourceTagCopyWith<$Res> {
  __$SourceTagCopyWithImpl(this._self, this._then);

  final _SourceTag _self;
  final $Res Function(_SourceTag) _then;

/// Create a copy of SourceTag
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? source = null,}) {
  return _then(_SourceTag(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$GearFile {

@JsonKey(name: r'$schema') String get schema; String get dataVersion; String get source;/// Slot → allowed main stats.
 Map<String, List<String>> get slots;/// Rarity → main stat → value (percent points; `crit` in points).
 Map<String, Map<String, num>> get mainValue; GearEnhance get enhance; GearAscension get ascension; Map<String, int> get substatCount; int get substatMax;/// Substat → rarity → [min, max].
 Map<String, Map<String, List<num>>> get substats; Reforge get reforge;/// Rarity → Ore, plus `enhance_refund` (fraction).
 Map<String, num> get salvageOre; int get inventorySlots; double get legendarySkillChance; Map<String, List<GearSkill>> get legendarySkills; Map<String, GearSet> get sets; List<String> get parkedSets;
/// Create a copy of GearFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GearFileCopyWith<GearFile> get copyWith => _$GearFileCopyWithImpl<GearFile>(this as GearFile, _$identity);

  /// Serializes this GearFile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GearFile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GearFile&&(identical(other.schema, _this.schema) || other.schema == _this.schema)&&(identical(other.dataVersion, _this.dataVersion) || other.dataVersion == _this.dataVersion)&&(identical(other.source, _this.source) || other.source == _this.source)&&const DeepCollectionEquality().equals(other.slots, _this.slots)&&const DeepCollectionEquality().equals(other.mainValue, _this.mainValue)&&(identical(other.enhance, _this.enhance) || other.enhance == _this.enhance)&&(identical(other.ascension, _this.ascension) || other.ascension == _this.ascension)&&const DeepCollectionEquality().equals(other.substatCount, _this.substatCount)&&(identical(other.substatMax, _this.substatMax) || other.substatMax == _this.substatMax)&&const DeepCollectionEquality().equals(other.substats, _this.substats)&&(identical(other.reforge, _this.reforge) || other.reforge == _this.reforge)&&const DeepCollectionEquality().equals(other.salvageOre, _this.salvageOre)&&(identical(other.inventorySlots, _this.inventorySlots) || other.inventorySlots == _this.inventorySlots)&&(identical(other.legendarySkillChance, _this.legendarySkillChance) || other.legendarySkillChance == _this.legendarySkillChance)&&const DeepCollectionEquality().equals(other.legendarySkills, _this.legendarySkills)&&const DeepCollectionEquality().equals(other.sets, _this.sets)&&const DeepCollectionEquality().equals(other.parkedSets, _this.parkedSets));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GearFile;
  return Object.hash(runtimeType,_this.schema,_this.dataVersion,_this.source,const DeepCollectionEquality().hash(_this.slots),const DeepCollectionEquality().hash(_this.mainValue),_this.enhance,_this.ascension,const DeepCollectionEquality().hash(_this.substatCount),_this.substatMax,const DeepCollectionEquality().hash(_this.substats),_this.reforge,const DeepCollectionEquality().hash(_this.salvageOre),_this.inventorySlots,_this.legendarySkillChance,const DeepCollectionEquality().hash(_this.legendarySkills),const DeepCollectionEquality().hash(_this.sets),const DeepCollectionEquality().hash(_this.parkedSets));
}

@override
String toString() {
  final _this = this as GearFile;
  return 'GearFile(schema: ${_this.schema}, dataVersion: ${_this.dataVersion}, source: ${_this.source}, slots: ${_this.slots}, mainValue: ${_this.mainValue}, enhance: ${_this.enhance}, ascension: ${_this.ascension}, substatCount: ${_this.substatCount}, substatMax: ${_this.substatMax}, substats: ${_this.substats}, reforge: ${_this.reforge}, salvageOre: ${_this.salvageOre}, inventorySlots: ${_this.inventorySlots}, legendarySkillChance: ${_this.legendarySkillChance}, legendarySkills: ${_this.legendarySkills}, sets: ${_this.sets}, parkedSets: ${_this.parkedSets})';
}


}

/// @nodoc
abstract mixin class $GearFileCopyWith<$Res>  {
  factory $GearFileCopyWith(GearFile value, $Res Function(GearFile) _then) = _$GearFileCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: r'$schema') String schema, String dataVersion, String source, Map<String, List<String>> slots, Map<String, Map<String, num>> mainValue, GearEnhance enhance, GearAscension ascension, Map<String, int> substatCount, int substatMax, Map<String, Map<String, List<num>>> substats, Reforge reforge, Map<String, num> salvageOre, int inventorySlots, double legendarySkillChance, Map<String, List<GearSkill>> legendarySkills, Map<String, GearSet> sets, List<String> parkedSets
});


$GearEnhanceCopyWith<$Res> get enhance;$GearAscensionCopyWith<$Res> get ascension;$ReforgeCopyWith<$Res> get reforge;

}
/// @nodoc
class _$GearFileCopyWithImpl<$Res>
    implements $GearFileCopyWith<$Res> {
  _$GearFileCopyWithImpl(this._self, this._then);

  final GearFile _self;
  final $Res Function(GearFile) _then;

/// Create a copy of GearFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schema = null,Object? dataVersion = null,Object? source = null,Object? slots = null,Object? mainValue = null,Object? enhance = null,Object? ascension = null,Object? substatCount = null,Object? substatMax = null,Object? substats = null,Object? reforge = null,Object? salvageOre = null,Object? inventorySlots = null,Object? legendarySkillChance = null,Object? legendarySkills = null,Object? sets = null,Object? parkedSets = null,}) {
  return _then(GearFile(
schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,dataVersion: null == dataVersion ? _self.dataVersion : dataVersion // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,slots: null == slots ? _self.slots : slots // ignore: cast_nullable_to_non_nullable
as Map<String, List<String>>,mainValue: null == mainValue ? _self.mainValue : mainValue // ignore: cast_nullable_to_non_nullable
as Map<String, Map<String, num>>,enhance: null == enhance ? _self.enhance : enhance // ignore: cast_nullable_to_non_nullable
as GearEnhance,ascension: null == ascension ? _self.ascension : ascension // ignore: cast_nullable_to_non_nullable
as GearAscension,substatCount: null == substatCount ? _self.substatCount : substatCount // ignore: cast_nullable_to_non_nullable
as Map<String, int>,substatMax: null == substatMax ? _self.substatMax : substatMax // ignore: cast_nullable_to_non_nullable
as int,substats: null == substats ? _self.substats : substats // ignore: cast_nullable_to_non_nullable
as Map<String, Map<String, List<num>>>,reforge: null == reforge ? _self.reforge : reforge // ignore: cast_nullable_to_non_nullable
as Reforge,salvageOre: null == salvageOre ? _self.salvageOre : salvageOre // ignore: cast_nullable_to_non_nullable
as Map<String, num>,inventorySlots: null == inventorySlots ? _self.inventorySlots : inventorySlots // ignore: cast_nullable_to_non_nullable
as int,legendarySkillChance: null == legendarySkillChance ? _self.legendarySkillChance : legendarySkillChance // ignore: cast_nullable_to_non_nullable
as double,legendarySkills: null == legendarySkills ? _self.legendarySkills : legendarySkills // ignore: cast_nullable_to_non_nullable
as Map<String, List<GearSkill>>,sets: null == sets ? _self.sets : sets // ignore: cast_nullable_to_non_nullable
as Map<String, GearSet>,parkedSets: null == parkedSets ? _self.parkedSets : parkedSets // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}
/// Create a copy of GearFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GearEnhanceCopyWith<$Res> get enhance {
  
  return $GearEnhanceCopyWith<$Res>(_self.enhance, (value) {
    return _then(_self.copyWith(enhance: value));
  });
}/// Create a copy of GearFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GearAscensionCopyWith<$Res> get ascension {
  
  return $GearAscensionCopyWith<$Res>(_self.ascension, (value) {
    return _then(_self.copyWith(ascension: value));
  });
}/// Create a copy of GearFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReforgeCopyWith<$Res> get reforge {
  
  return $ReforgeCopyWith<$Res>(_self.reforge, (value) {
    return _then(_self.copyWith(reforge: value));
  });
}
}


/// Adds pattern-matching-related methods to [GearFile].
extension GearFilePatterns on GearFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GearFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GearFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GearFile value)  $default,){
final _that = this;
switch (_that) {
case _GearFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GearFile value)?  $default,){
final _that = this;
switch (_that) {
case _GearFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  Map<String, List<String>> slots,  Map<String, Map<String, num>> mainValue,  GearEnhance enhance,  GearAscension ascension,  Map<String, int> substatCount,  int substatMax,  Map<String, Map<String, List<num>>> substats,  Reforge reforge,  Map<String, num> salvageOre,  int inventorySlots,  double legendarySkillChance,  Map<String, List<GearSkill>> legendarySkills,  Map<String, GearSet> sets,  List<String> parkedSets)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GearFile() when $default != null:
return $default(_that.schema,_that.dataVersion,_that.source,_that.slots,_that.mainValue,_that.enhance,_that.ascension,_that.substatCount,_that.substatMax,_that.substats,_that.reforge,_that.salvageOre,_that.inventorySlots,_that.legendarySkillChance,_that.legendarySkills,_that.sets,_that.parkedSets);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  Map<String, List<String>> slots,  Map<String, Map<String, num>> mainValue,  GearEnhance enhance,  GearAscension ascension,  Map<String, int> substatCount,  int substatMax,  Map<String, Map<String, List<num>>> substats,  Reforge reforge,  Map<String, num> salvageOre,  int inventorySlots,  double legendarySkillChance,  Map<String, List<GearSkill>> legendarySkills,  Map<String, GearSet> sets,  List<String> parkedSets)  $default,) {final _that = this;
switch (_that) {
case _GearFile():
return $default(_that.schema,_that.dataVersion,_that.source,_that.slots,_that.mainValue,_that.enhance,_that.ascension,_that.substatCount,_that.substatMax,_that.substats,_that.reforge,_that.salvageOre,_that.inventorySlots,_that.legendarySkillChance,_that.legendarySkills,_that.sets,_that.parkedSets);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  Map<String, List<String>> slots,  Map<String, Map<String, num>> mainValue,  GearEnhance enhance,  GearAscension ascension,  Map<String, int> substatCount,  int substatMax,  Map<String, Map<String, List<num>>> substats,  Reforge reforge,  Map<String, num> salvageOre,  int inventorySlots,  double legendarySkillChance,  Map<String, List<GearSkill>> legendarySkills,  Map<String, GearSet> sets,  List<String> parkedSets)?  $default,) {final _that = this;
switch (_that) {
case _GearFile() when $default != null:
return $default(_that.schema,_that.dataVersion,_that.source,_that.slots,_that.mainValue,_that.enhance,_that.ascension,_that.substatCount,_that.substatMax,_that.substats,_that.reforge,_that.salvageOre,_that.inventorySlots,_that.legendarySkillChance,_that.legendarySkills,_that.sets,_that.parkedSets);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GearFile implements GearFile {
  const _GearFile({@JsonKey(name: r'$schema') required this.schema, required this.dataVersion, required this.source, required  Map<String, List<String>> slots, required  Map<String, Map<String, num>> mainValue, required this.enhance, required this.ascension, required  Map<String, int> substatCount, required this.substatMax, required  Map<String, Map<String, List<num>>> substats, required this.reforge, required  Map<String, num> salvageOre, required this.inventorySlots, required this.legendarySkillChance, required  Map<String, List<GearSkill>> legendarySkills, required  Map<String, GearSet> sets, required  List<String> parkedSets}): _slots = slots,_mainValue = mainValue,_substatCount = substatCount,_substats = substats,_salvageOre = salvageOre,_legendarySkills = legendarySkills,_sets = sets,_parkedSets = parkedSets;
  factory _GearFile.fromJson(Map<String, dynamic> json) => _$GearFileFromJson(json);

@override@JsonKey(name: r'$schema') final  String schema;
@override final  String dataVersion;
@override final  String source;
/// Slot → allowed main stats.
 final  Map<String, List<String>> _slots;
/// Slot → allowed main stats.
@override Map<String, List<String>> get slots {
  if (_slots is EqualUnmodifiableMapView) return _slots;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_slots);
}

/// Rarity → main stat → value (percent points; `crit` in points).
 final  Map<String, Map<String, num>> _mainValue;
/// Rarity → main stat → value (percent points; `crit` in points).
@override Map<String, Map<String, num>> get mainValue {
  if (_mainValue is EqualUnmodifiableMapView) return _mainValue;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_mainValue);
}

@override final  GearEnhance enhance;
@override final  GearAscension ascension;
 final  Map<String, int> _substatCount;
@override Map<String, int> get substatCount {
  if (_substatCount is EqualUnmodifiableMapView) return _substatCount;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_substatCount);
}

@override final  int substatMax;
/// Substat → rarity → [min, max].
 final  Map<String, Map<String, List<num>>> _substats;
/// Substat → rarity → [min, max].
@override Map<String, Map<String, List<num>>> get substats {
  if (_substats is EqualUnmodifiableMapView) return _substats;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_substats);
}

@override final  Reforge reforge;
/// Rarity → Ore, plus `enhance_refund` (fraction).
 final  Map<String, num> _salvageOre;
/// Rarity → Ore, plus `enhance_refund` (fraction).
@override Map<String, num> get salvageOre {
  if (_salvageOre is EqualUnmodifiableMapView) return _salvageOre;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_salvageOre);
}

@override final  int inventorySlots;
@override final  double legendarySkillChance;
 final  Map<String, List<GearSkill>> _legendarySkills;
@override Map<String, List<GearSkill>> get legendarySkills {
  if (_legendarySkills is EqualUnmodifiableMapView) return _legendarySkills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_legendarySkills);
}

 final  Map<String, GearSet> _sets;
@override Map<String, GearSet> get sets {
  if (_sets is EqualUnmodifiableMapView) return _sets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_sets);
}

 final  List<String> _parkedSets;
@override List<String> get parkedSets {
  if (_parkedSets is EqualUnmodifiableListView) return _parkedSets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_parkedSets);
}


/// Create a copy of GearFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GearFileCopyWith<_GearFile> get copyWith => __$GearFileCopyWithImpl<_GearFile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GearFileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GearFile&&(identical(other.schema, schema) || other.schema == schema)&&(identical(other.dataVersion, dataVersion) || other.dataVersion == dataVersion)&&(identical(other.source, source) || other.source == source)&&const DeepCollectionEquality().equals(other.slots, _slots)&&const DeepCollectionEquality().equals(other.mainValue, _mainValue)&&(identical(other.enhance, enhance) || other.enhance == enhance)&&(identical(other.ascension, ascension) || other.ascension == ascension)&&const DeepCollectionEquality().equals(other.substatCount, _substatCount)&&(identical(other.substatMax, substatMax) || other.substatMax == substatMax)&&const DeepCollectionEquality().equals(other.substats, _substats)&&(identical(other.reforge, reforge) || other.reforge == reforge)&&const DeepCollectionEquality().equals(other.salvageOre, _salvageOre)&&(identical(other.inventorySlots, inventorySlots) || other.inventorySlots == inventorySlots)&&(identical(other.legendarySkillChance, legendarySkillChance) || other.legendarySkillChance == legendarySkillChance)&&const DeepCollectionEquality().equals(other.legendarySkills, _legendarySkills)&&const DeepCollectionEquality().equals(other.sets, _sets)&&const DeepCollectionEquality().equals(other.parkedSets, _parkedSets));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,schema,dataVersion,source,const DeepCollectionEquality().hash(_slots),const DeepCollectionEquality().hash(_mainValue),enhance,ascension,const DeepCollectionEquality().hash(_substatCount),substatMax,const DeepCollectionEquality().hash(_substats),reforge,const DeepCollectionEquality().hash(_salvageOre),inventorySlots,legendarySkillChance,const DeepCollectionEquality().hash(_legendarySkills),const DeepCollectionEquality().hash(_sets),const DeepCollectionEquality().hash(_parkedSets));
}

@override
String toString() {
    return 'GearFile(schema: $schema, dataVersion: $dataVersion, source: $source, slots: $slots, mainValue: $mainValue, enhance: $enhance, ascension: $ascension, substatCount: $substatCount, substatMax: $substatMax, substats: $substats, reforge: $reforge, salvageOre: $salvageOre, inventorySlots: $inventorySlots, legendarySkillChance: $legendarySkillChance, legendarySkills: $legendarySkills, sets: $sets, parkedSets: $parkedSets)';
}


}

/// @nodoc
abstract mixin class _$GearFileCopyWith<$Res> implements $GearFileCopyWith<$Res> {
  factory _$GearFileCopyWith(_GearFile value, $Res Function(_GearFile) _then) = __$GearFileCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: r'$schema') String schema, String dataVersion, String source, Map<String, List<String>> slots, Map<String, Map<String, num>> mainValue, GearEnhance enhance, GearAscension ascension, Map<String, int> substatCount, int substatMax, Map<String, Map<String, List<num>>> substats, Reforge reforge, Map<String, num> salvageOre, int inventorySlots, double legendarySkillChance, Map<String, List<GearSkill>> legendarySkills, Map<String, GearSet> sets, List<String> parkedSets
});


@override $GearEnhanceCopyWith<$Res> get enhance;@override $GearAscensionCopyWith<$Res> get ascension;@override $ReforgeCopyWith<$Res> get reforge;

}
/// @nodoc
class __$GearFileCopyWithImpl<$Res>
    implements _$GearFileCopyWith<$Res> {
  __$GearFileCopyWithImpl(this._self, this._then);

  final _GearFile _self;
  final $Res Function(_GearFile) _then;

/// Create a copy of GearFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schema = null,Object? dataVersion = null,Object? source = null,Object? slots = null,Object? mainValue = null,Object? enhance = null,Object? ascension = null,Object? substatCount = null,Object? substatMax = null,Object? substats = null,Object? reforge = null,Object? salvageOre = null,Object? inventorySlots = null,Object? legendarySkillChance = null,Object? legendarySkills = null,Object? sets = null,Object? parkedSets = null,}) {
  return _then(_GearFile(
schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,dataVersion: null == dataVersion ? _self.dataVersion : dataVersion // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,slots: null == slots ? _self._slots : slots // ignore: cast_nullable_to_non_nullable
as Map<String, List<String>>,mainValue: null == mainValue ? _self._mainValue : mainValue // ignore: cast_nullable_to_non_nullable
as Map<String, Map<String, num>>,enhance: null == enhance ? _self.enhance : enhance // ignore: cast_nullable_to_non_nullable
as GearEnhance,ascension: null == ascension ? _self.ascension : ascension // ignore: cast_nullable_to_non_nullable
as GearAscension,substatCount: null == substatCount ? _self._substatCount : substatCount // ignore: cast_nullable_to_non_nullable
as Map<String, int>,substatMax: null == substatMax ? _self.substatMax : substatMax // ignore: cast_nullable_to_non_nullable
as int,substats: null == substats ? _self._substats : substats // ignore: cast_nullable_to_non_nullable
as Map<String, Map<String, List<num>>>,reforge: null == reforge ? _self.reforge : reforge // ignore: cast_nullable_to_non_nullable
as Reforge,salvageOre: null == salvageOre ? _self._salvageOre : salvageOre // ignore: cast_nullable_to_non_nullable
as Map<String, num>,inventorySlots: null == inventorySlots ? _self.inventorySlots : inventorySlots // ignore: cast_nullable_to_non_nullable
as int,legendarySkillChance: null == legendarySkillChance ? _self.legendarySkillChance : legendarySkillChance // ignore: cast_nullable_to_non_nullable
as double,legendarySkills: null == legendarySkills ? _self._legendarySkills : legendarySkills // ignore: cast_nullable_to_non_nullable
as Map<String, List<GearSkill>>,sets: null == sets ? _self._sets : sets // ignore: cast_nullable_to_non_nullable
as Map<String, GearSet>,parkedSets: null == parkedSets ? _self._parkedSets : parkedSets // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

/// Create a copy of GearFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GearEnhanceCopyWith<$Res> get enhance {
  
  return $GearEnhanceCopyWith<$Res>(_self.enhance, (value) {
    return _then(_self.copyWith(enhance: value));
  });
}/// Create a copy of GearFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GearAscensionCopyWith<$Res> get ascension {
  
  return $GearAscensionCopyWith<$Res>(_self.ascension, (value) {
    return _then(_self.copyWith(ascension: value));
  });
}/// Create a copy of GearFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReforgeCopyWith<$Res> get reforge {
  
  return $ReforgeCopyWith<$Res>(_self.reforge, (value) {
    return _then(_self.copyWith(reforge: value));
  });
}
}


/// @nodoc
mixin _$GearEnhance {

 int get max; double get perLevelOfBase; List<int> get ore; Map<String, double> get oreRarityMult; int get goldPerOre; int get sigilsFrom; List<int> get sigils;
/// Create a copy of GearEnhance
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GearEnhanceCopyWith<GearEnhance> get copyWith => _$GearEnhanceCopyWithImpl<GearEnhance>(this as GearEnhance, _$identity);

  /// Serializes this GearEnhance to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GearEnhance;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GearEnhance&&(identical(other.max, _this.max) || other.max == _this.max)&&(identical(other.perLevelOfBase, _this.perLevelOfBase) || other.perLevelOfBase == _this.perLevelOfBase)&&const DeepCollectionEquality().equals(other.ore, _this.ore)&&const DeepCollectionEquality().equals(other.oreRarityMult, _this.oreRarityMult)&&(identical(other.goldPerOre, _this.goldPerOre) || other.goldPerOre == _this.goldPerOre)&&(identical(other.sigilsFrom, _this.sigilsFrom) || other.sigilsFrom == _this.sigilsFrom)&&const DeepCollectionEquality().equals(other.sigils, _this.sigils));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GearEnhance;
  return Object.hash(runtimeType,_this.max,_this.perLevelOfBase,const DeepCollectionEquality().hash(_this.ore),const DeepCollectionEquality().hash(_this.oreRarityMult),_this.goldPerOre,_this.sigilsFrom,const DeepCollectionEquality().hash(_this.sigils));
}

@override
String toString() {
  final _this = this as GearEnhance;
  return 'GearEnhance(max: ${_this.max}, perLevelOfBase: ${_this.perLevelOfBase}, ore: ${_this.ore}, oreRarityMult: ${_this.oreRarityMult}, goldPerOre: ${_this.goldPerOre}, sigilsFrom: ${_this.sigilsFrom}, sigils: ${_this.sigils})';
}


}

/// @nodoc
abstract mixin class $GearEnhanceCopyWith<$Res>  {
  factory $GearEnhanceCopyWith(GearEnhance value, $Res Function(GearEnhance) _then) = _$GearEnhanceCopyWithImpl;
@useResult
$Res call({
 int max, double perLevelOfBase, List<int> ore, Map<String, double> oreRarityMult, int goldPerOre, int sigilsFrom, List<int> sigils
});




}
/// @nodoc
class _$GearEnhanceCopyWithImpl<$Res>
    implements $GearEnhanceCopyWith<$Res> {
  _$GearEnhanceCopyWithImpl(this._self, this._then);

  final GearEnhance _self;
  final $Res Function(GearEnhance) _then;

/// Create a copy of GearEnhance
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? max = null,Object? perLevelOfBase = null,Object? ore = null,Object? oreRarityMult = null,Object? goldPerOre = null,Object? sigilsFrom = null,Object? sigils = null,}) {
  return _then(GearEnhance(
max: null == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as int,perLevelOfBase: null == perLevelOfBase ? _self.perLevelOfBase : perLevelOfBase // ignore: cast_nullable_to_non_nullable
as double,ore: null == ore ? _self.ore : ore // ignore: cast_nullable_to_non_nullable
as List<int>,oreRarityMult: null == oreRarityMult ? _self.oreRarityMult : oreRarityMult // ignore: cast_nullable_to_non_nullable
as Map<String, double>,goldPerOre: null == goldPerOre ? _self.goldPerOre : goldPerOre // ignore: cast_nullable_to_non_nullable
as int,sigilsFrom: null == sigilsFrom ? _self.sigilsFrom : sigilsFrom // ignore: cast_nullable_to_non_nullable
as int,sigils: null == sigils ? _self.sigils : sigils // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [GearEnhance].
extension GearEnhancePatterns on GearEnhance {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GearEnhance value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GearEnhance() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GearEnhance value)  $default,){
final _that = this;
switch (_that) {
case _GearEnhance():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GearEnhance value)?  $default,){
final _that = this;
switch (_that) {
case _GearEnhance() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int max,  double perLevelOfBase,  List<int> ore,  Map<String, double> oreRarityMult,  int goldPerOre,  int sigilsFrom,  List<int> sigils)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GearEnhance() when $default != null:
return $default(_that.max,_that.perLevelOfBase,_that.ore,_that.oreRarityMult,_that.goldPerOre,_that.sigilsFrom,_that.sigils);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int max,  double perLevelOfBase,  List<int> ore,  Map<String, double> oreRarityMult,  int goldPerOre,  int sigilsFrom,  List<int> sigils)  $default,) {final _that = this;
switch (_that) {
case _GearEnhance():
return $default(_that.max,_that.perLevelOfBase,_that.ore,_that.oreRarityMult,_that.goldPerOre,_that.sigilsFrom,_that.sigils);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int max,  double perLevelOfBase,  List<int> ore,  Map<String, double> oreRarityMult,  int goldPerOre,  int sigilsFrom,  List<int> sigils)?  $default,) {final _that = this;
switch (_that) {
case _GearEnhance() when $default != null:
return $default(_that.max,_that.perLevelOfBase,_that.ore,_that.oreRarityMult,_that.goldPerOre,_that.sigilsFrom,_that.sigils);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GearEnhance implements GearEnhance {
  const _GearEnhance({required this.max, required this.perLevelOfBase, required  List<int> ore, required  Map<String, double> oreRarityMult, required this.goldPerOre, required this.sigilsFrom, required  List<int> sigils}): _ore = ore,_oreRarityMult = oreRarityMult,_sigils = sigils;
  factory _GearEnhance.fromJson(Map<String, dynamic> json) => _$GearEnhanceFromJson(json);

@override final  int max;
@override final  double perLevelOfBase;
 final  List<int> _ore;
@override List<int> get ore {
  if (_ore is EqualUnmodifiableListView) return _ore;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ore);
}

 final  Map<String, double> _oreRarityMult;
@override Map<String, double> get oreRarityMult {
  if (_oreRarityMult is EqualUnmodifiableMapView) return _oreRarityMult;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_oreRarityMult);
}

@override final  int goldPerOre;
@override final  int sigilsFrom;
 final  List<int> _sigils;
@override List<int> get sigils {
  if (_sigils is EqualUnmodifiableListView) return _sigils;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sigils);
}


/// Create a copy of GearEnhance
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GearEnhanceCopyWith<_GearEnhance> get copyWith => __$GearEnhanceCopyWithImpl<_GearEnhance>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GearEnhanceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GearEnhance&&(identical(other.max, max) || other.max == max)&&(identical(other.perLevelOfBase, perLevelOfBase) || other.perLevelOfBase == perLevelOfBase)&&const DeepCollectionEquality().equals(other.ore, _ore)&&const DeepCollectionEquality().equals(other.oreRarityMult, _oreRarityMult)&&(identical(other.goldPerOre, goldPerOre) || other.goldPerOre == goldPerOre)&&(identical(other.sigilsFrom, sigilsFrom) || other.sigilsFrom == sigilsFrom)&&const DeepCollectionEquality().equals(other.sigils, _sigils));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,max,perLevelOfBase,const DeepCollectionEquality().hash(_ore),const DeepCollectionEquality().hash(_oreRarityMult),goldPerOre,sigilsFrom,const DeepCollectionEquality().hash(_sigils));
}

@override
String toString() {
    return 'GearEnhance(max: $max, perLevelOfBase: $perLevelOfBase, ore: $ore, oreRarityMult: $oreRarityMult, goldPerOre: $goldPerOre, sigilsFrom: $sigilsFrom, sigils: $sigils)';
}


}

/// @nodoc
abstract mixin class _$GearEnhanceCopyWith<$Res> implements $GearEnhanceCopyWith<$Res> {
  factory _$GearEnhanceCopyWith(_GearEnhance value, $Res Function(_GearEnhance) _then) = __$GearEnhanceCopyWithImpl;
@override @useResult
$Res call({
 int max, double perLevelOfBase, List<int> ore, Map<String, double> oreRarityMult, int goldPerOre, int sigilsFrom, List<int> sigils
});




}
/// @nodoc
class __$GearEnhanceCopyWithImpl<$Res>
    implements _$GearEnhanceCopyWith<$Res> {
  __$GearEnhanceCopyWithImpl(this._self, this._then);

  final _GearEnhance _self;
  final $Res Function(_GearEnhance) _then;

/// Create a copy of GearEnhance
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? max = null,Object? perLevelOfBase = null,Object? ore = null,Object? oreRarityMult = null,Object? goldPerOre = null,Object? sigilsFrom = null,Object? sigils = null,}) {
  return _then(_GearEnhance(
max: null == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as int,perLevelOfBase: null == perLevelOfBase ? _self.perLevelOfBase : perLevelOfBase // ignore: cast_nullable_to_non_nullable
as double,ore: null == ore ? _self._ore : ore // ignore: cast_nullable_to_non_nullable
as List<int>,oreRarityMult: null == oreRarityMult ? _self._oreRarityMult : oreRarityMult // ignore: cast_nullable_to_non_nullable
as Map<String, double>,goldPerOre: null == goldPerOre ? _self.goldPerOre : goldPerOre // ignore: cast_nullable_to_non_nullable
as int,sigilsFrom: null == sigilsFrom ? _self.sigilsFrom : sigilsFrom // ignore: cast_nullable_to_non_nullable
as int,sigils: null == sigils ? _self._sigils : sigils // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}


/// @nodoc
mixin _$GearAscension {

 int get max; Map<int, double> get mainMult; int get extraSubstatAt;@JsonKey(name: 'set_bonus_per_5star_piece') double get setBonusPer5starPiece; double get oreRefund; String get copyRule;
/// Create a copy of GearAscension
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GearAscensionCopyWith<GearAscension> get copyWith => _$GearAscensionCopyWithImpl<GearAscension>(this as GearAscension, _$identity);

  /// Serializes this GearAscension to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GearAscension;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GearAscension&&(identical(other.max, _this.max) || other.max == _this.max)&&const DeepCollectionEquality().equals(other.mainMult, _this.mainMult)&&(identical(other.extraSubstatAt, _this.extraSubstatAt) || other.extraSubstatAt == _this.extraSubstatAt)&&(identical(other.setBonusPer5starPiece, _this.setBonusPer5starPiece) || other.setBonusPer5starPiece == _this.setBonusPer5starPiece)&&(identical(other.oreRefund, _this.oreRefund) || other.oreRefund == _this.oreRefund)&&(identical(other.copyRule, _this.copyRule) || other.copyRule == _this.copyRule));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GearAscension;
  return Object.hash(runtimeType,_this.max,const DeepCollectionEquality().hash(_this.mainMult),_this.extraSubstatAt,_this.setBonusPer5starPiece,_this.oreRefund,_this.copyRule);
}

@override
String toString() {
  final _this = this as GearAscension;
  return 'GearAscension(max: ${_this.max}, mainMult: ${_this.mainMult}, extraSubstatAt: ${_this.extraSubstatAt}, setBonusPer5starPiece: ${_this.setBonusPer5starPiece}, oreRefund: ${_this.oreRefund}, copyRule: ${_this.copyRule})';
}


}

/// @nodoc
abstract mixin class $GearAscensionCopyWith<$Res>  {
  factory $GearAscensionCopyWith(GearAscension value, $Res Function(GearAscension) _then) = _$GearAscensionCopyWithImpl;
@useResult
$Res call({
 int max, Map<int, double> mainMult, int extraSubstatAt,@JsonKey(name: 'set_bonus_per_5star_piece') double setBonusPer5starPiece, double oreRefund, String copyRule
});




}
/// @nodoc
class _$GearAscensionCopyWithImpl<$Res>
    implements $GearAscensionCopyWith<$Res> {
  _$GearAscensionCopyWithImpl(this._self, this._then);

  final GearAscension _self;
  final $Res Function(GearAscension) _then;

/// Create a copy of GearAscension
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? max = null,Object? mainMult = null,Object? extraSubstatAt = null,Object? setBonusPer5starPiece = null,Object? oreRefund = null,Object? copyRule = null,}) {
  return _then(GearAscension(
max: null == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as int,mainMult: null == mainMult ? _self.mainMult : mainMult // ignore: cast_nullable_to_non_nullable
as Map<int, double>,extraSubstatAt: null == extraSubstatAt ? _self.extraSubstatAt : extraSubstatAt // ignore: cast_nullable_to_non_nullable
as int,setBonusPer5starPiece: null == setBonusPer5starPiece ? _self.setBonusPer5starPiece : setBonusPer5starPiece // ignore: cast_nullable_to_non_nullable
as double,oreRefund: null == oreRefund ? _self.oreRefund : oreRefund // ignore: cast_nullable_to_non_nullable
as double,copyRule: null == copyRule ? _self.copyRule : copyRule // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [GearAscension].
extension GearAscensionPatterns on GearAscension {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GearAscension value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GearAscension() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GearAscension value)  $default,){
final _that = this;
switch (_that) {
case _GearAscension():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GearAscension value)?  $default,){
final _that = this;
switch (_that) {
case _GearAscension() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int max,  Map<int, double> mainMult,  int extraSubstatAt, @JsonKey(name: 'set_bonus_per_5star_piece')  double setBonusPer5starPiece,  double oreRefund,  String copyRule)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GearAscension() when $default != null:
return $default(_that.max,_that.mainMult,_that.extraSubstatAt,_that.setBonusPer5starPiece,_that.oreRefund,_that.copyRule);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int max,  Map<int, double> mainMult,  int extraSubstatAt, @JsonKey(name: 'set_bonus_per_5star_piece')  double setBonusPer5starPiece,  double oreRefund,  String copyRule)  $default,) {final _that = this;
switch (_that) {
case _GearAscension():
return $default(_that.max,_that.mainMult,_that.extraSubstatAt,_that.setBonusPer5starPiece,_that.oreRefund,_that.copyRule);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int max,  Map<int, double> mainMult,  int extraSubstatAt, @JsonKey(name: 'set_bonus_per_5star_piece')  double setBonusPer5starPiece,  double oreRefund,  String copyRule)?  $default,) {final _that = this;
switch (_that) {
case _GearAscension() when $default != null:
return $default(_that.max,_that.mainMult,_that.extraSubstatAt,_that.setBonusPer5starPiece,_that.oreRefund,_that.copyRule);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GearAscension implements GearAscension {
  const _GearAscension({required this.max, required  Map<int, double> mainMult, required this.extraSubstatAt, @JsonKey(name: 'set_bonus_per_5star_piece') required this.setBonusPer5starPiece, required this.oreRefund, required this.copyRule}): _mainMult = mainMult;
  factory _GearAscension.fromJson(Map<String, dynamic> json) => _$GearAscensionFromJson(json);

@override final  int max;
 final  Map<int, double> _mainMult;
@override Map<int, double> get mainMult {
  if (_mainMult is EqualUnmodifiableMapView) return _mainMult;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_mainMult);
}

@override final  int extraSubstatAt;
@override@JsonKey(name: 'set_bonus_per_5star_piece') final  double setBonusPer5starPiece;
@override final  double oreRefund;
@override final  String copyRule;

/// Create a copy of GearAscension
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GearAscensionCopyWith<_GearAscension> get copyWith => __$GearAscensionCopyWithImpl<_GearAscension>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GearAscensionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GearAscension&&(identical(other.max, max) || other.max == max)&&const DeepCollectionEquality().equals(other.mainMult, _mainMult)&&(identical(other.extraSubstatAt, extraSubstatAt) || other.extraSubstatAt == extraSubstatAt)&&(identical(other.setBonusPer5starPiece, setBonusPer5starPiece) || other.setBonusPer5starPiece == setBonusPer5starPiece)&&(identical(other.oreRefund, oreRefund) || other.oreRefund == oreRefund)&&(identical(other.copyRule, copyRule) || other.copyRule == copyRule));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,max,const DeepCollectionEquality().hash(_mainMult),extraSubstatAt,setBonusPer5starPiece,oreRefund,copyRule);
}

@override
String toString() {
    return 'GearAscension(max: $max, mainMult: $mainMult, extraSubstatAt: $extraSubstatAt, setBonusPer5starPiece: $setBonusPer5starPiece, oreRefund: $oreRefund, copyRule: $copyRule)';
}


}

/// @nodoc
abstract mixin class _$GearAscensionCopyWith<$Res> implements $GearAscensionCopyWith<$Res> {
  factory _$GearAscensionCopyWith(_GearAscension value, $Res Function(_GearAscension) _then) = __$GearAscensionCopyWithImpl;
@override @useResult
$Res call({
 int max, Map<int, double> mainMult, int extraSubstatAt,@JsonKey(name: 'set_bonus_per_5star_piece') double setBonusPer5starPiece, double oreRefund, String copyRule
});




}
/// @nodoc
class __$GearAscensionCopyWithImpl<$Res>
    implements _$GearAscensionCopyWith<$Res> {
  __$GearAscensionCopyWithImpl(this._self, this._then);

  final _GearAscension _self;
  final $Res Function(_GearAscension) _then;

/// Create a copy of GearAscension
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? max = null,Object? mainMult = null,Object? extraSubstatAt = null,Object? setBonusPer5starPiece = null,Object? oreRefund = null,Object? copyRule = null,}) {
  return _then(_GearAscension(
max: null == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as int,mainMult: null == mainMult ? _self._mainMult : mainMult // ignore: cast_nullable_to_non_nullable
as Map<int, double>,extraSubstatAt: null == extraSubstatAt ? _self.extraSubstatAt : extraSubstatAt // ignore: cast_nullable_to_non_nullable
as int,setBonusPer5starPiece: null == setBonusPer5starPiece ? _self.setBonusPer5starPiece : setBonusPer5starPiece // ignore: cast_nullable_to_non_nullable
as double,oreRefund: null == oreRefund ? _self.oreRefund : oreRefund // ignore: cast_nullable_to_non_nullable
as double,copyRule: null == copyRule ? _self.copyRule : copyRule // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$Reforge {

 int get ore; double get lockExtra;
/// Create a copy of Reforge
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReforgeCopyWith<Reforge> get copyWith => _$ReforgeCopyWithImpl<Reforge>(this as Reforge, _$identity);

  /// Serializes this Reforge to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Reforge;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Reforge&&(identical(other.ore, _this.ore) || other.ore == _this.ore)&&(identical(other.lockExtra, _this.lockExtra) || other.lockExtra == _this.lockExtra));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Reforge;
  return Object.hash(runtimeType,_this.ore,_this.lockExtra);
}

@override
String toString() {
  final _this = this as Reforge;
  return 'Reforge(ore: ${_this.ore}, lockExtra: ${_this.lockExtra})';
}


}

/// @nodoc
abstract mixin class $ReforgeCopyWith<$Res>  {
  factory $ReforgeCopyWith(Reforge value, $Res Function(Reforge) _then) = _$ReforgeCopyWithImpl;
@useResult
$Res call({
 int ore, double lockExtra
});




}
/// @nodoc
class _$ReforgeCopyWithImpl<$Res>
    implements $ReforgeCopyWith<$Res> {
  _$ReforgeCopyWithImpl(this._self, this._then);

  final Reforge _self;
  final $Res Function(Reforge) _then;

/// Create a copy of Reforge
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ore = null,Object? lockExtra = null,}) {
  return _then(Reforge(
ore: null == ore ? _self.ore : ore // ignore: cast_nullable_to_non_nullable
as int,lockExtra: null == lockExtra ? _self.lockExtra : lockExtra // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [Reforge].
extension ReforgePatterns on Reforge {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Reforge value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Reforge() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Reforge value)  $default,){
final _that = this;
switch (_that) {
case _Reforge():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Reforge value)?  $default,){
final _that = this;
switch (_that) {
case _Reforge() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int ore,  double lockExtra)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Reforge() when $default != null:
return $default(_that.ore,_that.lockExtra);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int ore,  double lockExtra)  $default,) {final _that = this;
switch (_that) {
case _Reforge():
return $default(_that.ore,_that.lockExtra);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int ore,  double lockExtra)?  $default,) {final _that = this;
switch (_that) {
case _Reforge() when $default != null:
return $default(_that.ore,_that.lockExtra);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Reforge implements Reforge {
  const _Reforge({required this.ore, required this.lockExtra});
  factory _Reforge.fromJson(Map<String, dynamic> json) => _$ReforgeFromJson(json);

@override final  int ore;
@override final  double lockExtra;

/// Create a copy of Reforge
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReforgeCopyWith<_Reforge> get copyWith => __$ReforgeCopyWithImpl<_Reforge>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReforgeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Reforge&&(identical(other.ore, ore) || other.ore == ore)&&(identical(other.lockExtra, lockExtra) || other.lockExtra == lockExtra));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,ore,lockExtra);
}

@override
String toString() {
    return 'Reforge(ore: $ore, lockExtra: $lockExtra)';
}


}

/// @nodoc
abstract mixin class _$ReforgeCopyWith<$Res> implements $ReforgeCopyWith<$Res> {
  factory _$ReforgeCopyWith(_Reforge value, $Res Function(_Reforge) _then) = __$ReforgeCopyWithImpl;
@override @useResult
$Res call({
 int ore, double lockExtra
});




}
/// @nodoc
class __$ReforgeCopyWithImpl<$Res>
    implements _$ReforgeCopyWith<$Res> {
  __$ReforgeCopyWithImpl(this._self, this._then);

  final _Reforge _self;
  final $Res Function(_Reforge) _then;

/// Create a copy of Reforge
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ore = null,Object? lockExtra = null,}) {
  return _then(_Reforge(
ore: null == ore ? _self.ore : ore // ignore: cast_nullable_to_non_nullable
as int,lockExtra: null == lockExtra ? _self.lockExtra : lockExtra // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$GearSkill {

 String get id; List<Effect> get effects;
/// Create a copy of GearSkill
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GearSkillCopyWith<GearSkill> get copyWith => _$GearSkillCopyWithImpl<GearSkill>(this as GearSkill, _$identity);

  /// Serializes this GearSkill to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GearSkill;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GearSkill&&(identical(other.id, _this.id) || other.id == _this.id)&&const DeepCollectionEquality().equals(other.effects, _this.effects));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GearSkill;
  return Object.hash(runtimeType,_this.id,const DeepCollectionEquality().hash(_this.effects));
}

@override
String toString() {
  final _this = this as GearSkill;
  return 'GearSkill(id: ${_this.id}, effects: ${_this.effects})';
}


}

/// @nodoc
abstract mixin class $GearSkillCopyWith<$Res>  {
  factory $GearSkillCopyWith(GearSkill value, $Res Function(GearSkill) _then) = _$GearSkillCopyWithImpl;
@useResult
$Res call({
 String id, List<Effect> effects
});




}
/// @nodoc
class _$GearSkillCopyWithImpl<$Res>
    implements $GearSkillCopyWith<$Res> {
  _$GearSkillCopyWithImpl(this._self, this._then);

  final GearSkill _self;
  final $Res Function(GearSkill) _then;

/// Create a copy of GearSkill
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? effects = null,}) {
  return _then(GearSkill(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,effects: null == effects ? _self.effects : effects // ignore: cast_nullable_to_non_nullable
as List<Effect>,
  ));
}

}


/// Adds pattern-matching-related methods to [GearSkill].
extension GearSkillPatterns on GearSkill {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GearSkill value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GearSkill() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GearSkill value)  $default,){
final _that = this;
switch (_that) {
case _GearSkill():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GearSkill value)?  $default,){
final _that = this;
switch (_that) {
case _GearSkill() when $default != null:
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
case _GearSkill() when $default != null:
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
case _GearSkill():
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
case _GearSkill() when $default != null:
return $default(_that.id,_that.effects);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GearSkill implements GearSkill {
  const _GearSkill({required this.id, required  List<Effect> effects}): _effects = effects;
  factory _GearSkill.fromJson(Map<String, dynamic> json) => _$GearSkillFromJson(json);

@override final  String id;
 final  List<Effect> _effects;
@override List<Effect> get effects {
  if (_effects is EqualUnmodifiableListView) return _effects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_effects);
}


/// Create a copy of GearSkill
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GearSkillCopyWith<_GearSkill> get copyWith => __$GearSkillCopyWithImpl<_GearSkill>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GearSkillToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GearSkill&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.effects, _effects));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,const DeepCollectionEquality().hash(_effects));
}

@override
String toString() {
    return 'GearSkill(id: $id, effects: $effects)';
}


}

/// @nodoc
abstract mixin class _$GearSkillCopyWith<$Res> implements $GearSkillCopyWith<$Res> {
  factory _$GearSkillCopyWith(_GearSkill value, $Res Function(_GearSkill) _then) = __$GearSkillCopyWithImpl;
@override @useResult
$Res call({
 String id, List<Effect> effects
});




}
/// @nodoc
class __$GearSkillCopyWithImpl<$Res>
    implements _$GearSkillCopyWith<$Res> {
  __$GearSkillCopyWithImpl(this._self, this._then);

  final _GearSkill _self;
  final $Res Function(_GearSkill) _then;

/// Create a copy of GearSkill
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? effects = null,}) {
  return _then(_GearSkill(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,effects: null == effects ? _self._effects : effects // ignore: cast_nullable_to_non_nullable
as List<Effect>,
  ));
}


}


/// @nodoc
mixin _$GearSet {

 String get raid; String get myth; List<Effect> get twoPiece; List<Effect> get threePiece; String get pieceNames;
/// Create a copy of GearSet
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GearSetCopyWith<GearSet> get copyWith => _$GearSetCopyWithImpl<GearSet>(this as GearSet, _$identity);

  /// Serializes this GearSet to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GearSet;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GearSet&&(identical(other.raid, _this.raid) || other.raid == _this.raid)&&(identical(other.myth, _this.myth) || other.myth == _this.myth)&&const DeepCollectionEquality().equals(other.twoPiece, _this.twoPiece)&&const DeepCollectionEquality().equals(other.threePiece, _this.threePiece)&&(identical(other.pieceNames, _this.pieceNames) || other.pieceNames == _this.pieceNames));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GearSet;
  return Object.hash(runtimeType,_this.raid,_this.myth,const DeepCollectionEquality().hash(_this.twoPiece),const DeepCollectionEquality().hash(_this.threePiece),_this.pieceNames);
}

@override
String toString() {
  final _this = this as GearSet;
  return 'GearSet(raid: ${_this.raid}, myth: ${_this.myth}, twoPiece: ${_this.twoPiece}, threePiece: ${_this.threePiece}, pieceNames: ${_this.pieceNames})';
}


}

/// @nodoc
abstract mixin class $GearSetCopyWith<$Res>  {
  factory $GearSetCopyWith(GearSet value, $Res Function(GearSet) _then) = _$GearSetCopyWithImpl;
@useResult
$Res call({
 String raid, String myth, List<Effect> twoPiece, List<Effect> threePiece, String pieceNames
});




}
/// @nodoc
class _$GearSetCopyWithImpl<$Res>
    implements $GearSetCopyWith<$Res> {
  _$GearSetCopyWithImpl(this._self, this._then);

  final GearSet _self;
  final $Res Function(GearSet) _then;

/// Create a copy of GearSet
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? raid = null,Object? myth = null,Object? twoPiece = null,Object? threePiece = null,Object? pieceNames = null,}) {
  return _then(GearSet(
raid: null == raid ? _self.raid : raid // ignore: cast_nullable_to_non_nullable
as String,myth: null == myth ? _self.myth : myth // ignore: cast_nullable_to_non_nullable
as String,twoPiece: null == twoPiece ? _self.twoPiece : twoPiece // ignore: cast_nullable_to_non_nullable
as List<Effect>,threePiece: null == threePiece ? _self.threePiece : threePiece // ignore: cast_nullable_to_non_nullable
as List<Effect>,pieceNames: null == pieceNames ? _self.pieceNames : pieceNames // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [GearSet].
extension GearSetPatterns on GearSet {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GearSet value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GearSet() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GearSet value)  $default,){
final _that = this;
switch (_that) {
case _GearSet():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GearSet value)?  $default,){
final _that = this;
switch (_that) {
case _GearSet() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String raid,  String myth,  List<Effect> twoPiece,  List<Effect> threePiece,  String pieceNames)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GearSet() when $default != null:
return $default(_that.raid,_that.myth,_that.twoPiece,_that.threePiece,_that.pieceNames);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String raid,  String myth,  List<Effect> twoPiece,  List<Effect> threePiece,  String pieceNames)  $default,) {final _that = this;
switch (_that) {
case _GearSet():
return $default(_that.raid,_that.myth,_that.twoPiece,_that.threePiece,_that.pieceNames);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String raid,  String myth,  List<Effect> twoPiece,  List<Effect> threePiece,  String pieceNames)?  $default,) {final _that = this;
switch (_that) {
case _GearSet() when $default != null:
return $default(_that.raid,_that.myth,_that.twoPiece,_that.threePiece,_that.pieceNames);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GearSet implements GearSet {
  const _GearSet({required this.raid, required this.myth, required  List<Effect> twoPiece, required  List<Effect> threePiece, required this.pieceNames}): _twoPiece = twoPiece,_threePiece = threePiece;
  factory _GearSet.fromJson(Map<String, dynamic> json) => _$GearSetFromJson(json);

@override final  String raid;
@override final  String myth;
 final  List<Effect> _twoPiece;
@override List<Effect> get twoPiece {
  if (_twoPiece is EqualUnmodifiableListView) return _twoPiece;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_twoPiece);
}

 final  List<Effect> _threePiece;
@override List<Effect> get threePiece {
  if (_threePiece is EqualUnmodifiableListView) return _threePiece;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_threePiece);
}

@override final  String pieceNames;

/// Create a copy of GearSet
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GearSetCopyWith<_GearSet> get copyWith => __$GearSetCopyWithImpl<_GearSet>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GearSetToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GearSet&&(identical(other.raid, raid) || other.raid == raid)&&(identical(other.myth, myth) || other.myth == myth)&&const DeepCollectionEquality().equals(other.twoPiece, _twoPiece)&&const DeepCollectionEquality().equals(other.threePiece, _threePiece)&&(identical(other.pieceNames, pieceNames) || other.pieceNames == pieceNames));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,raid,myth,const DeepCollectionEquality().hash(_twoPiece),const DeepCollectionEquality().hash(_threePiece),pieceNames);
}

@override
String toString() {
    return 'GearSet(raid: $raid, myth: $myth, twoPiece: $twoPiece, threePiece: $threePiece, pieceNames: $pieceNames)';
}


}

/// @nodoc
abstract mixin class _$GearSetCopyWith<$Res> implements $GearSetCopyWith<$Res> {
  factory _$GearSetCopyWith(_GearSet value, $Res Function(_GearSet) _then) = __$GearSetCopyWithImpl;
@override @useResult
$Res call({
 String raid, String myth, List<Effect> twoPiece, List<Effect> threePiece, String pieceNames
});




}
/// @nodoc
class __$GearSetCopyWithImpl<$Res>
    implements _$GearSetCopyWith<$Res> {
  __$GearSetCopyWithImpl(this._self, this._then);

  final _GearSet _self;
  final $Res Function(_GearSet) _then;

/// Create a copy of GearSet
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? raid = null,Object? myth = null,Object? twoPiece = null,Object? threePiece = null,Object? pieceNames = null,}) {
  return _then(_GearSet(
raid: null == raid ? _self.raid : raid // ignore: cast_nullable_to_non_nullable
as String,myth: null == myth ? _self.myth : myth // ignore: cast_nullable_to_non_nullable
as String,twoPiece: null == twoPiece ? _self._twoPiece : twoPiece // ignore: cast_nullable_to_non_nullable
as List<Effect>,threePiece: null == threePiece ? _self._threePiece : threePiece // ignore: cast_nullable_to_non_nullable
as List<Effect>,pieceNames: null == pieceNames ? _self.pieceNames : pieceNames // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ItemsFile {

@JsonKey(name: r'$schema') String get schema; String get dataVersion; String get source; Map<String, ItemDef> get items; Map<String, MythInfo> get myths;
/// Create a copy of ItemsFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemsFileCopyWith<ItemsFile> get copyWith => _$ItemsFileCopyWithImpl<ItemsFile>(this as ItemsFile, _$identity);

  /// Serializes this ItemsFile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ItemsFile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemsFile&&(identical(other.schema, _this.schema) || other.schema == _this.schema)&&(identical(other.dataVersion, _this.dataVersion) || other.dataVersion == _this.dataVersion)&&(identical(other.source, _this.source) || other.source == _this.source)&&const DeepCollectionEquality().equals(other.items, _this.items)&&const DeepCollectionEquality().equals(other.myths, _this.myths));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ItemsFile;
  return Object.hash(runtimeType,_this.schema,_this.dataVersion,_this.source,const DeepCollectionEquality().hash(_this.items),const DeepCollectionEquality().hash(_this.myths));
}

@override
String toString() {
  final _this = this as ItemsFile;
  return 'ItemsFile(schema: ${_this.schema}, dataVersion: ${_this.dataVersion}, source: ${_this.source}, items: ${_this.items}, myths: ${_this.myths})';
}


}

/// @nodoc
abstract mixin class $ItemsFileCopyWith<$Res>  {
  factory $ItemsFileCopyWith(ItemsFile value, $Res Function(ItemsFile) _then) = _$ItemsFileCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: r'$schema') String schema, String dataVersion, String source, Map<String, ItemDef> items, Map<String, MythInfo> myths
});




}
/// @nodoc
class _$ItemsFileCopyWithImpl<$Res>
    implements $ItemsFileCopyWith<$Res> {
  _$ItemsFileCopyWithImpl(this._self, this._then);

  final ItemsFile _self;
  final $Res Function(ItemsFile) _then;

/// Create a copy of ItemsFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schema = null,Object? dataVersion = null,Object? source = null,Object? items = null,Object? myths = null,}) {
  return _then(ItemsFile(
schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,dataVersion: null == dataVersion ? _self.dataVersion : dataVersion // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as Map<String, ItemDef>,myths: null == myths ? _self.myths : myths // ignore: cast_nullable_to_non_nullable
as Map<String, MythInfo>,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemsFile].
extension ItemsFilePatterns on ItemsFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemsFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemsFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemsFile value)  $default,){
final _that = this;
switch (_that) {
case _ItemsFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemsFile value)?  $default,){
final _that = this;
switch (_that) {
case _ItemsFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  Map<String, ItemDef> items,  Map<String, MythInfo> myths)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemsFile() when $default != null:
return $default(_that.schema,_that.dataVersion,_that.source,_that.items,_that.myths);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  Map<String, ItemDef> items,  Map<String, MythInfo> myths)  $default,) {final _that = this;
switch (_that) {
case _ItemsFile():
return $default(_that.schema,_that.dataVersion,_that.source,_that.items,_that.myths);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  Map<String, ItemDef> items,  Map<String, MythInfo> myths)?  $default,) {final _that = this;
switch (_that) {
case _ItemsFile() when $default != null:
return $default(_that.schema,_that.dataVersion,_that.source,_that.items,_that.myths);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemsFile implements ItemsFile {
  const _ItemsFile({@JsonKey(name: r'$schema') required this.schema, required this.dataVersion, required this.source, required  Map<String, ItemDef> items, required  Map<String, MythInfo> myths}): _items = items,_myths = myths;
  factory _ItemsFile.fromJson(Map<String, dynamic> json) => _$ItemsFileFromJson(json);

@override@JsonKey(name: r'$schema') final  String schema;
@override final  String dataVersion;
@override final  String source;
 final  Map<String, ItemDef> _items;
@override Map<String, ItemDef> get items {
  if (_items is EqualUnmodifiableMapView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_items);
}

 final  Map<String, MythInfo> _myths;
@override Map<String, MythInfo> get myths {
  if (_myths is EqualUnmodifiableMapView) return _myths;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_myths);
}


/// Create a copy of ItemsFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemsFileCopyWith<_ItemsFile> get copyWith => __$ItemsFileCopyWithImpl<_ItemsFile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemsFileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemsFile&&(identical(other.schema, schema) || other.schema == schema)&&(identical(other.dataVersion, dataVersion) || other.dataVersion == dataVersion)&&(identical(other.source, source) || other.source == source)&&const DeepCollectionEquality().equals(other.items, _items)&&const DeepCollectionEquality().equals(other.myths, _myths));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,schema,dataVersion,source,const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(_myths));
}

@override
String toString() {
    return 'ItemsFile(schema: $schema, dataVersion: $dataVersion, source: $source, items: $items, myths: $myths)';
}


}

/// @nodoc
abstract mixin class _$ItemsFileCopyWith<$Res> implements $ItemsFileCopyWith<$Res> {
  factory _$ItemsFileCopyWith(_ItemsFile value, $Res Function(_ItemsFile) _then) = __$ItemsFileCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: r'$schema') String schema, String dataVersion, String source, Map<String, ItemDef> items, Map<String, MythInfo> myths
});




}
/// @nodoc
class __$ItemsFileCopyWithImpl<$Res>
    implements _$ItemsFileCopyWith<$Res> {
  __$ItemsFileCopyWithImpl(this._self, this._then);

  final _ItemsFile _self;
  final $Res Function(_ItemsFile) _then;

/// Create a copy of ItemsFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schema = null,Object? dataVersion = null,Object? source = null,Object? items = null,Object? myths = null,}) {
  return _then(_ItemsFile(
schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,dataVersion: null == dataVersion ? _self.dataVersion : dataVersion // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as Map<String, ItemDef>,myths: null == myths ? _self._myths : myths // ignore: cast_nullable_to_non_nullable
as Map<String, MythInfo>,
  ));
}


}


/// @nodoc
mixin _$ItemDef {

 String get kind; Wall get wall; bool get tradable; String? get capDaily; bool? get perMyth; bool? get perLine; bool? get perEvent; bool? get perEgg; int? get holdCap;
/// Create a copy of ItemDef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemDefCopyWith<ItemDef> get copyWith => _$ItemDefCopyWithImpl<ItemDef>(this as ItemDef, _$identity);

  /// Serializes this ItemDef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ItemDef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemDef&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.wall, _this.wall) || other.wall == _this.wall)&&(identical(other.tradable, _this.tradable) || other.tradable == _this.tradable)&&(identical(other.capDaily, _this.capDaily) || other.capDaily == _this.capDaily)&&(identical(other.perMyth, _this.perMyth) || other.perMyth == _this.perMyth)&&(identical(other.perLine, _this.perLine) || other.perLine == _this.perLine)&&(identical(other.perEvent, _this.perEvent) || other.perEvent == _this.perEvent)&&(identical(other.perEgg, _this.perEgg) || other.perEgg == _this.perEgg)&&(identical(other.holdCap, _this.holdCap) || other.holdCap == _this.holdCap));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ItemDef;
  return Object.hash(runtimeType,_this.kind,_this.wall,_this.tradable,_this.capDaily,_this.perMyth,_this.perLine,_this.perEvent,_this.perEgg,_this.holdCap);
}

@override
String toString() {
  final _this = this as ItemDef;
  return 'ItemDef(kind: ${_this.kind}, wall: ${_this.wall}, tradable: ${_this.tradable}, capDaily: ${_this.capDaily}, perMyth: ${_this.perMyth}, perLine: ${_this.perLine}, perEvent: ${_this.perEvent}, perEgg: ${_this.perEgg}, holdCap: ${_this.holdCap})';
}


}

/// @nodoc
abstract mixin class $ItemDefCopyWith<$Res>  {
  factory $ItemDefCopyWith(ItemDef value, $Res Function(ItemDef) _then) = _$ItemDefCopyWithImpl;
@useResult
$Res call({
 String kind, Wall wall, bool tradable, String? capDaily, bool? perMyth, bool? perLine, bool? perEvent, bool? perEgg, int? holdCap
});




}
/// @nodoc
class _$ItemDefCopyWithImpl<$Res>
    implements $ItemDefCopyWith<$Res> {
  _$ItemDefCopyWithImpl(this._self, this._then);

  final ItemDef _self;
  final $Res Function(ItemDef) _then;

/// Create a copy of ItemDef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? wall = null,Object? tradable = null,Object? capDaily = freezed,Object? perMyth = freezed,Object? perLine = freezed,Object? perEvent = freezed,Object? perEgg = freezed,Object? holdCap = freezed,}) {
  return _then(ItemDef(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,wall: null == wall ? _self.wall : wall // ignore: cast_nullable_to_non_nullable
as Wall,tradable: null == tradable ? _self.tradable : tradable // ignore: cast_nullable_to_non_nullable
as bool,capDaily: freezed == capDaily ? _self.capDaily : capDaily // ignore: cast_nullable_to_non_nullable
as String?,perMyth: freezed == perMyth ? _self.perMyth : perMyth // ignore: cast_nullable_to_non_nullable
as bool?,perLine: freezed == perLine ? _self.perLine : perLine // ignore: cast_nullable_to_non_nullable
as bool?,perEvent: freezed == perEvent ? _self.perEvent : perEvent // ignore: cast_nullable_to_non_nullable
as bool?,perEgg: freezed == perEgg ? _self.perEgg : perEgg // ignore: cast_nullable_to_non_nullable
as bool?,holdCap: freezed == holdCap ? _self.holdCap : holdCap // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemDef].
extension ItemDefPatterns on ItemDef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemDef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemDef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemDef value)  $default,){
final _that = this;
switch (_that) {
case _ItemDef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemDef value)?  $default,){
final _that = this;
switch (_that) {
case _ItemDef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String kind,  Wall wall,  bool tradable,  String? capDaily,  bool? perMyth,  bool? perLine,  bool? perEvent,  bool? perEgg,  int? holdCap)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemDef() when $default != null:
return $default(_that.kind,_that.wall,_that.tradable,_that.capDaily,_that.perMyth,_that.perLine,_that.perEvent,_that.perEgg,_that.holdCap);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String kind,  Wall wall,  bool tradable,  String? capDaily,  bool? perMyth,  bool? perLine,  bool? perEvent,  bool? perEgg,  int? holdCap)  $default,) {final _that = this;
switch (_that) {
case _ItemDef():
return $default(_that.kind,_that.wall,_that.tradable,_that.capDaily,_that.perMyth,_that.perLine,_that.perEvent,_that.perEgg,_that.holdCap);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String kind,  Wall wall,  bool tradable,  String? capDaily,  bool? perMyth,  bool? perLine,  bool? perEvent,  bool? perEgg,  int? holdCap)?  $default,) {final _that = this;
switch (_that) {
case _ItemDef() when $default != null:
return $default(_that.kind,_that.wall,_that.tradable,_that.capDaily,_that.perMyth,_that.perLine,_that.perEvent,_that.perEgg,_that.holdCap);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemDef implements ItemDef {
  const _ItemDef({required this.kind, required this.wall, required this.tradable, this.capDaily, this.perMyth, this.perLine, this.perEvent, this.perEgg, this.holdCap});
  factory _ItemDef.fromJson(Map<String, dynamic> json) => _$ItemDefFromJson(json);

@override final  String kind;
@override final  Wall wall;
@override final  bool tradable;
@override final  String? capDaily;
@override final  bool? perMyth;
@override final  bool? perLine;
@override final  bool? perEvent;
@override final  bool? perEgg;
@override final  int? holdCap;

/// Create a copy of ItemDef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemDefCopyWith<_ItemDef> get copyWith => __$ItemDefCopyWithImpl<_ItemDef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemDefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemDef&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.wall, wall) || other.wall == wall)&&(identical(other.tradable, tradable) || other.tradable == tradable)&&(identical(other.capDaily, capDaily) || other.capDaily == capDaily)&&(identical(other.perMyth, perMyth) || other.perMyth == perMyth)&&(identical(other.perLine, perLine) || other.perLine == perLine)&&(identical(other.perEvent, perEvent) || other.perEvent == perEvent)&&(identical(other.perEgg, perEgg) || other.perEgg == perEgg)&&(identical(other.holdCap, holdCap) || other.holdCap == holdCap));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kind,wall,tradable,capDaily,perMyth,perLine,perEvent,perEgg,holdCap);
}

@override
String toString() {
    return 'ItemDef(kind: $kind, wall: $wall, tradable: $tradable, capDaily: $capDaily, perMyth: $perMyth, perLine: $perLine, perEvent: $perEvent, perEgg: $perEgg, holdCap: $holdCap)';
}


}

/// @nodoc
abstract mixin class _$ItemDefCopyWith<$Res> implements $ItemDefCopyWith<$Res> {
  factory _$ItemDefCopyWith(_ItemDef value, $Res Function(_ItemDef) _then) = __$ItemDefCopyWithImpl;
@override @useResult
$Res call({
 String kind, Wall wall, bool tradable, String? capDaily, bool? perMyth, bool? perLine, bool? perEvent, bool? perEgg, int? holdCap
});




}
/// @nodoc
class __$ItemDefCopyWithImpl<$Res>
    implements _$ItemDefCopyWith<$Res> {
  __$ItemDefCopyWithImpl(this._self, this._then);

  final _ItemDef _self;
  final $Res Function(_ItemDef) _then;

/// Create a copy of ItemDef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? wall = null,Object? tradable = null,Object? capDaily = freezed,Object? perMyth = freezed,Object? perLine = freezed,Object? perEvent = freezed,Object? perEgg = freezed,Object? holdCap = freezed,}) {
  return _then(_ItemDef(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,wall: null == wall ? _self.wall : wall // ignore: cast_nullable_to_non_nullable
as Wall,tradable: null == tradable ? _self.tradable : tradable // ignore: cast_nullable_to_non_nullable
as bool,capDaily: freezed == capDaily ? _self.capDaily : capDaily // ignore: cast_nullable_to_non_nullable
as String?,perMyth: freezed == perMyth ? _self.perMyth : perMyth // ignore: cast_nullable_to_non_nullable
as bool?,perLine: freezed == perLine ? _self.perLine : perLine // ignore: cast_nullable_to_non_nullable
as bool?,perEvent: freezed == perEvent ? _self.perEvent : perEvent // ignore: cast_nullable_to_non_nullable
as bool?,perEgg: freezed == perEgg ? _self.perEgg : perEgg // ignore: cast_nullable_to_non_nullable
as bool?,holdCap: freezed == holdCap ? _self.holdCap : holdCap // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$MythInfo {

 String get relicKey;/// Not player text: a label for tools. The game shows `relic_key`.
 String get relicName;
/// Create a copy of MythInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MythInfoCopyWith<MythInfo> get copyWith => _$MythInfoCopyWithImpl<MythInfo>(this as MythInfo, _$identity);

  /// Serializes this MythInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MythInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MythInfo&&(identical(other.relicKey, _this.relicKey) || other.relicKey == _this.relicKey)&&(identical(other.relicName, _this.relicName) || other.relicName == _this.relicName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MythInfo;
  return Object.hash(runtimeType,_this.relicKey,_this.relicName);
}

@override
String toString() {
  final _this = this as MythInfo;
  return 'MythInfo(relicKey: ${_this.relicKey}, relicName: ${_this.relicName})';
}


}

/// @nodoc
abstract mixin class $MythInfoCopyWith<$Res>  {
  factory $MythInfoCopyWith(MythInfo value, $Res Function(MythInfo) _then) = _$MythInfoCopyWithImpl;
@useResult
$Res call({
 String relicKey, String relicName
});




}
/// @nodoc
class _$MythInfoCopyWithImpl<$Res>
    implements $MythInfoCopyWith<$Res> {
  _$MythInfoCopyWithImpl(this._self, this._then);

  final MythInfo _self;
  final $Res Function(MythInfo) _then;

/// Create a copy of MythInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? relicKey = null,Object? relicName = null,}) {
  return _then(MythInfo(
relicKey: null == relicKey ? _self.relicKey : relicKey // ignore: cast_nullable_to_non_nullable
as String,relicName: null == relicName ? _self.relicName : relicName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MythInfo].
extension MythInfoPatterns on MythInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MythInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MythInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MythInfo value)  $default,){
final _that = this;
switch (_that) {
case _MythInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MythInfo value)?  $default,){
final _that = this;
switch (_that) {
case _MythInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String relicKey,  String relicName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MythInfo() when $default != null:
return $default(_that.relicKey,_that.relicName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String relicKey,  String relicName)  $default,) {final _that = this;
switch (_that) {
case _MythInfo():
return $default(_that.relicKey,_that.relicName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String relicKey,  String relicName)?  $default,) {final _that = this;
switch (_that) {
case _MythInfo() when $default != null:
return $default(_that.relicKey,_that.relicName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MythInfo implements MythInfo {
  const _MythInfo({required this.relicKey, required this.relicName});
  factory _MythInfo.fromJson(Map<String, dynamic> json) => _$MythInfoFromJson(json);

@override final  String relicKey;
/// Not player text: a label for tools. The game shows `relic_key`.
@override final  String relicName;

/// Create a copy of MythInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MythInfoCopyWith<_MythInfo> get copyWith => __$MythInfoCopyWithImpl<_MythInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MythInfoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MythInfo&&(identical(other.relicKey, relicKey) || other.relicKey == relicKey)&&(identical(other.relicName, relicName) || other.relicName == relicName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,relicKey,relicName);
}

@override
String toString() {
    return 'MythInfo(relicKey: $relicKey, relicName: $relicName)';
}


}

/// @nodoc
abstract mixin class _$MythInfoCopyWith<$Res> implements $MythInfoCopyWith<$Res> {
  factory _$MythInfoCopyWith(_MythInfo value, $Res Function(_MythInfo) _then) = __$MythInfoCopyWithImpl;
@override @useResult
$Res call({
 String relicKey, String relicName
});




}
/// @nodoc
class __$MythInfoCopyWithImpl<$Res>
    implements _$MythInfoCopyWith<$Res> {
  __$MythInfoCopyWithImpl(this._self, this._then);

  final _MythInfo _self;
  final $Res Function(_MythInfo) _then;

/// Create a copy of MythInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? relicKey = null,Object? relicName = null,}) {
  return _then(_MythInfo(
relicKey: null == relicKey ? _self.relicKey : relicKey // ignore: cast_nullable_to_non_nullable
as String,relicName: null == relicName ? _self.relicName : relicName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$RewardsFile {

@JsonKey(name: r'$schema') String get schema; String get dataVersion; String get source; LoginRewards get login; Quests get quests; List<Achievement> get achievements; CollectionRewards get collection; InviteRewards get invites; PassDef get pass;
/// Create a copy of RewardsFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RewardsFileCopyWith<RewardsFile> get copyWith => _$RewardsFileCopyWithImpl<RewardsFile>(this as RewardsFile, _$identity);

  /// Serializes this RewardsFile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RewardsFile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RewardsFile&&(identical(other.schema, _this.schema) || other.schema == _this.schema)&&(identical(other.dataVersion, _this.dataVersion) || other.dataVersion == _this.dataVersion)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.login, _this.login) || other.login == _this.login)&&(identical(other.quests, _this.quests) || other.quests == _this.quests)&&const DeepCollectionEquality().equals(other.achievements, _this.achievements)&&(identical(other.collection, _this.collection) || other.collection == _this.collection)&&(identical(other.invites, _this.invites) || other.invites == _this.invites)&&(identical(other.pass, _this.pass) || other.pass == _this.pass));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RewardsFile;
  return Object.hash(runtimeType,_this.schema,_this.dataVersion,_this.source,_this.login,_this.quests,const DeepCollectionEquality().hash(_this.achievements),_this.collection,_this.invites,_this.pass);
}

@override
String toString() {
  final _this = this as RewardsFile;
  return 'RewardsFile(schema: ${_this.schema}, dataVersion: ${_this.dataVersion}, source: ${_this.source}, login: ${_this.login}, quests: ${_this.quests}, achievements: ${_this.achievements}, collection: ${_this.collection}, invites: ${_this.invites}, pass: ${_this.pass})';
}


}

/// @nodoc
abstract mixin class $RewardsFileCopyWith<$Res>  {
  factory $RewardsFileCopyWith(RewardsFile value, $Res Function(RewardsFile) _then) = _$RewardsFileCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: r'$schema') String schema, String dataVersion, String source, LoginRewards login, Quests quests, List<Achievement> achievements, CollectionRewards collection, InviteRewards invites, PassDef pass
});


$LoginRewardsCopyWith<$Res> get login;$QuestsCopyWith<$Res> get quests;$CollectionRewardsCopyWith<$Res> get collection;$InviteRewardsCopyWith<$Res> get invites;$PassDefCopyWith<$Res> get pass;

}
/// @nodoc
class _$RewardsFileCopyWithImpl<$Res>
    implements $RewardsFileCopyWith<$Res> {
  _$RewardsFileCopyWithImpl(this._self, this._then);

  final RewardsFile _self;
  final $Res Function(RewardsFile) _then;

/// Create a copy of RewardsFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schema = null,Object? dataVersion = null,Object? source = null,Object? login = null,Object? quests = null,Object? achievements = null,Object? collection = null,Object? invites = null,Object? pass = null,}) {
  return _then(RewardsFile(
schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,dataVersion: null == dataVersion ? _self.dataVersion : dataVersion // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,login: null == login ? _self.login : login // ignore: cast_nullable_to_non_nullable
as LoginRewards,quests: null == quests ? _self.quests : quests // ignore: cast_nullable_to_non_nullable
as Quests,achievements: null == achievements ? _self.achievements : achievements // ignore: cast_nullable_to_non_nullable
as List<Achievement>,collection: null == collection ? _self.collection : collection // ignore: cast_nullable_to_non_nullable
as CollectionRewards,invites: null == invites ? _self.invites : invites // ignore: cast_nullable_to_non_nullable
as InviteRewards,pass: null == pass ? _self.pass : pass // ignore: cast_nullable_to_non_nullable
as PassDef,
  ));
}
/// Create a copy of RewardsFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LoginRewardsCopyWith<$Res> get login {
  
  return $LoginRewardsCopyWith<$Res>(_self.login, (value) {
    return _then(_self.copyWith(login: value));
  });
}/// Create a copy of RewardsFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QuestsCopyWith<$Res> get quests {
  
  return $QuestsCopyWith<$Res>(_self.quests, (value) {
    return _then(_self.copyWith(quests: value));
  });
}/// Create a copy of RewardsFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CollectionRewardsCopyWith<$Res> get collection {
  
  return $CollectionRewardsCopyWith<$Res>(_self.collection, (value) {
    return _then(_self.copyWith(collection: value));
  });
}/// Create a copy of RewardsFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InviteRewardsCopyWith<$Res> get invites {
  
  return $InviteRewardsCopyWith<$Res>(_self.invites, (value) {
    return _then(_self.copyWith(invites: value));
  });
}/// Create a copy of RewardsFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PassDefCopyWith<$Res> get pass {
  
  return $PassDefCopyWith<$Res>(_self.pass, (value) {
    return _then(_self.copyWith(pass: value));
  });
}
}


/// Adds pattern-matching-related methods to [RewardsFile].
extension RewardsFilePatterns on RewardsFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RewardsFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RewardsFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RewardsFile value)  $default,){
final _that = this;
switch (_that) {
case _RewardsFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RewardsFile value)?  $default,){
final _that = this;
switch (_that) {
case _RewardsFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  LoginRewards login,  Quests quests,  List<Achievement> achievements,  CollectionRewards collection,  InviteRewards invites,  PassDef pass)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RewardsFile() when $default != null:
return $default(_that.schema,_that.dataVersion,_that.source,_that.login,_that.quests,_that.achievements,_that.collection,_that.invites,_that.pass);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  LoginRewards login,  Quests quests,  List<Achievement> achievements,  CollectionRewards collection,  InviteRewards invites,  PassDef pass)  $default,) {final _that = this;
switch (_that) {
case _RewardsFile():
return $default(_that.schema,_that.dataVersion,_that.source,_that.login,_that.quests,_that.achievements,_that.collection,_that.invites,_that.pass);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  LoginRewards login,  Quests quests,  List<Achievement> achievements,  CollectionRewards collection,  InviteRewards invites,  PassDef pass)?  $default,) {final _that = this;
switch (_that) {
case _RewardsFile() when $default != null:
return $default(_that.schema,_that.dataVersion,_that.source,_that.login,_that.quests,_that.achievements,_that.collection,_that.invites,_that.pass);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RewardsFile implements RewardsFile {
  const _RewardsFile({@JsonKey(name: r'$schema') required this.schema, required this.dataVersion, required this.source, required this.login, required this.quests, required  List<Achievement> achievements, required this.collection, required this.invites, required this.pass}): _achievements = achievements;
  factory _RewardsFile.fromJson(Map<String, dynamic> json) => _$RewardsFileFromJson(json);

@override@JsonKey(name: r'$schema') final  String schema;
@override final  String dataVersion;
@override final  String source;
@override final  LoginRewards login;
@override final  Quests quests;
 final  List<Achievement> _achievements;
@override List<Achievement> get achievements {
  if (_achievements is EqualUnmodifiableListView) return _achievements;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_achievements);
}

@override final  CollectionRewards collection;
@override final  InviteRewards invites;
@override final  PassDef pass;

/// Create a copy of RewardsFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RewardsFileCopyWith<_RewardsFile> get copyWith => __$RewardsFileCopyWithImpl<_RewardsFile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RewardsFileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RewardsFile&&(identical(other.schema, schema) || other.schema == schema)&&(identical(other.dataVersion, dataVersion) || other.dataVersion == dataVersion)&&(identical(other.source, source) || other.source == source)&&(identical(other.login, login) || other.login == login)&&(identical(other.quests, quests) || other.quests == quests)&&const DeepCollectionEquality().equals(other.achievements, _achievements)&&(identical(other.collection, collection) || other.collection == collection)&&(identical(other.invites, invites) || other.invites == invites)&&(identical(other.pass, pass) || other.pass == pass));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,schema,dataVersion,source,login,quests,const DeepCollectionEquality().hash(_achievements),collection,invites,pass);
}

@override
String toString() {
    return 'RewardsFile(schema: $schema, dataVersion: $dataVersion, source: $source, login: $login, quests: $quests, achievements: $achievements, collection: $collection, invites: $invites, pass: $pass)';
}


}

/// @nodoc
abstract mixin class _$RewardsFileCopyWith<$Res> implements $RewardsFileCopyWith<$Res> {
  factory _$RewardsFileCopyWith(_RewardsFile value, $Res Function(_RewardsFile) _then) = __$RewardsFileCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: r'$schema') String schema, String dataVersion, String source, LoginRewards login, Quests quests, List<Achievement> achievements, CollectionRewards collection, InviteRewards invites, PassDef pass
});


@override $LoginRewardsCopyWith<$Res> get login;@override $QuestsCopyWith<$Res> get quests;@override $CollectionRewardsCopyWith<$Res> get collection;@override $InviteRewardsCopyWith<$Res> get invites;@override $PassDefCopyWith<$Res> get pass;

}
/// @nodoc
class __$RewardsFileCopyWithImpl<$Res>
    implements _$RewardsFileCopyWith<$Res> {
  __$RewardsFileCopyWithImpl(this._self, this._then);

  final _RewardsFile _self;
  final $Res Function(_RewardsFile) _then;

/// Create a copy of RewardsFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schema = null,Object? dataVersion = null,Object? source = null,Object? login = null,Object? quests = null,Object? achievements = null,Object? collection = null,Object? invites = null,Object? pass = null,}) {
  return _then(_RewardsFile(
schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,dataVersion: null == dataVersion ? _self.dataVersion : dataVersion // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,login: null == login ? _self.login : login // ignore: cast_nullable_to_non_nullable
as LoginRewards,quests: null == quests ? _self.quests : quests // ignore: cast_nullable_to_non_nullable
as Quests,achievements: null == achievements ? _self._achievements : achievements // ignore: cast_nullable_to_non_nullable
as List<Achievement>,collection: null == collection ? _self.collection : collection // ignore: cast_nullable_to_non_nullable
as CollectionRewards,invites: null == invites ? _self.invites : invites // ignore: cast_nullable_to_non_nullable
as InviteRewards,pass: null == pass ? _self.pass : pass // ignore: cast_nullable_to_non_nullable
as PassDef,
  ));
}

/// Create a copy of RewardsFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LoginRewardsCopyWith<$Res> get login {
  
  return $LoginRewardsCopyWith<$Res>(_self.login, (value) {
    return _then(_self.copyWith(login: value));
  });
}/// Create a copy of RewardsFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QuestsCopyWith<$Res> get quests {
  
  return $QuestsCopyWith<$Res>(_self.quests, (value) {
    return _then(_self.copyWith(quests: value));
  });
}/// Create a copy of RewardsFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CollectionRewardsCopyWith<$Res> get collection {
  
  return $CollectionRewardsCopyWith<$Res>(_self.collection, (value) {
    return _then(_self.copyWith(collection: value));
  });
}/// Create a copy of RewardsFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InviteRewardsCopyWith<$Res> get invites {
  
  return $InviteRewardsCopyWith<$Res>(_self.invites, (value) {
    return _then(_self.copyWith(invites: value));
  });
}/// Create a copy of RewardsFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PassDefCopyWith<$Res> get pass {
  
  return $PassDefCopyWith<$Res>(_self.pass, (value) {
    return _then(_self.copyWith(pass: value));
  });
}
}


/// @nodoc
mixin _$LoginRewards {

 int get loopDays; bool get missPauses; List<LoginDay> get days; FateThreadDaily get fateThreadDaily;
/// Create a copy of LoginRewards
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginRewardsCopyWith<LoginRewards> get copyWith => _$LoginRewardsCopyWithImpl<LoginRewards>(this as LoginRewards, _$identity);

  /// Serializes this LoginRewards to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LoginRewards;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginRewards&&(identical(other.loopDays, _this.loopDays) || other.loopDays == _this.loopDays)&&(identical(other.missPauses, _this.missPauses) || other.missPauses == _this.missPauses)&&const DeepCollectionEquality().equals(other.days, _this.days)&&(identical(other.fateThreadDaily, _this.fateThreadDaily) || other.fateThreadDaily == _this.fateThreadDaily));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LoginRewards;
  return Object.hash(runtimeType,_this.loopDays,_this.missPauses,const DeepCollectionEquality().hash(_this.days),_this.fateThreadDaily);
}

@override
String toString() {
  final _this = this as LoginRewards;
  return 'LoginRewards(loopDays: ${_this.loopDays}, missPauses: ${_this.missPauses}, days: ${_this.days}, fateThreadDaily: ${_this.fateThreadDaily})';
}


}

/// @nodoc
abstract mixin class $LoginRewardsCopyWith<$Res>  {
  factory $LoginRewardsCopyWith(LoginRewards value, $Res Function(LoginRewards) _then) = _$LoginRewardsCopyWithImpl;
@useResult
$Res call({
 int loopDays, bool missPauses, List<LoginDay> days, FateThreadDaily fateThreadDaily
});


$FateThreadDailyCopyWith<$Res> get fateThreadDaily;

}
/// @nodoc
class _$LoginRewardsCopyWithImpl<$Res>
    implements $LoginRewardsCopyWith<$Res> {
  _$LoginRewardsCopyWithImpl(this._self, this._then);

  final LoginRewards _self;
  final $Res Function(LoginRewards) _then;

/// Create a copy of LoginRewards
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loopDays = null,Object? missPauses = null,Object? days = null,Object? fateThreadDaily = null,}) {
  return _then(LoginRewards(
loopDays: null == loopDays ? _self.loopDays : loopDays // ignore: cast_nullable_to_non_nullable
as int,missPauses: null == missPauses ? _self.missPauses : missPauses // ignore: cast_nullable_to_non_nullable
as bool,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<LoginDay>,fateThreadDaily: null == fateThreadDaily ? _self.fateThreadDaily : fateThreadDaily // ignore: cast_nullable_to_non_nullable
as FateThreadDaily,
  ));
}
/// Create a copy of LoginRewards
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FateThreadDailyCopyWith<$Res> get fateThreadDaily {
  
  return $FateThreadDailyCopyWith<$Res>(_self.fateThreadDaily, (value) {
    return _then(_self.copyWith(fateThreadDaily: value));
  });
}
}


/// Adds pattern-matching-related methods to [LoginRewards].
extension LoginRewardsPatterns on LoginRewards {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LoginRewards value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoginRewards() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LoginRewards value)  $default,){
final _that = this;
switch (_that) {
case _LoginRewards():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LoginRewards value)?  $default,){
final _that = this;
switch (_that) {
case _LoginRewards() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int loopDays,  bool missPauses,  List<LoginDay> days,  FateThreadDaily fateThreadDaily)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoginRewards() when $default != null:
return $default(_that.loopDays,_that.missPauses,_that.days,_that.fateThreadDaily);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int loopDays,  bool missPauses,  List<LoginDay> days,  FateThreadDaily fateThreadDaily)  $default,) {final _that = this;
switch (_that) {
case _LoginRewards():
return $default(_that.loopDays,_that.missPauses,_that.days,_that.fateThreadDaily);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int loopDays,  bool missPauses,  List<LoginDay> days,  FateThreadDaily fateThreadDaily)?  $default,) {final _that = this;
switch (_that) {
case _LoginRewards() when $default != null:
return $default(_that.loopDays,_that.missPauses,_that.days,_that.fateThreadDaily);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LoginRewards implements LoginRewards {
  const _LoginRewards({required this.loopDays, required this.missPauses, required  List<LoginDay> days, required this.fateThreadDaily}): _days = days;
  factory _LoginRewards.fromJson(Map<String, dynamic> json) => _$LoginRewardsFromJson(json);

@override final  int loopDays;
@override final  bool missPauses;
 final  List<LoginDay> _days;
@override List<LoginDay> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}

@override final  FateThreadDaily fateThreadDaily;

/// Create a copy of LoginRewards
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoginRewardsCopyWith<_LoginRewards> get copyWith => __$LoginRewardsCopyWithImpl<_LoginRewards>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LoginRewardsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoginRewards&&(identical(other.loopDays, loopDays) || other.loopDays == loopDays)&&(identical(other.missPauses, missPauses) || other.missPauses == missPauses)&&const DeepCollectionEquality().equals(other.days, _days)&&(identical(other.fateThreadDaily, fateThreadDaily) || other.fateThreadDaily == fateThreadDaily));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,loopDays,missPauses,const DeepCollectionEquality().hash(_days),fateThreadDaily);
}

@override
String toString() {
    return 'LoginRewards(loopDays: $loopDays, missPauses: $missPauses, days: $days, fateThreadDaily: $fateThreadDaily)';
}


}

/// @nodoc
abstract mixin class _$LoginRewardsCopyWith<$Res> implements $LoginRewardsCopyWith<$Res> {
  factory _$LoginRewardsCopyWith(_LoginRewards value, $Res Function(_LoginRewards) _then) = __$LoginRewardsCopyWithImpl;
@override @useResult
$Res call({
 int loopDays, bool missPauses, List<LoginDay> days, FateThreadDaily fateThreadDaily
});


@override $FateThreadDailyCopyWith<$Res> get fateThreadDaily;

}
/// @nodoc
class __$LoginRewardsCopyWithImpl<$Res>
    implements _$LoginRewardsCopyWith<$Res> {
  __$LoginRewardsCopyWithImpl(this._self, this._then);

  final _LoginRewards _self;
  final $Res Function(_LoginRewards) _then;

/// Create a copy of LoginRewards
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loopDays = null,Object? missPauses = null,Object? days = null,Object? fateThreadDaily = null,}) {
  return _then(_LoginRewards(
loopDays: null == loopDays ? _self.loopDays : loopDays // ignore: cast_nullable_to_non_nullable
as int,missPauses: null == missPauses ? _self.missPauses : missPauses // ignore: cast_nullable_to_non_nullable
as bool,days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<LoginDay>,fateThreadDaily: null == fateThreadDaily ? _self.fateThreadDaily : fateThreadDaily // ignore: cast_nullable_to_non_nullable
as FateThreadDaily,
  ));
}

/// Create a copy of LoginRewards
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FateThreadDailyCopyWith<$Res> get fateThreadDaily {
  
  return $FateThreadDailyCopyWith<$Res>(_self.fateThreadDaily, (value) {
    return _then(_self.copyWith(fateThreadDaily: value));
  });
}
}


/// @nodoc
mixin _$LoginDay {

 int get day; List<Grant> get rewards;
/// Create a copy of LoginDay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginDayCopyWith<LoginDay> get copyWith => _$LoginDayCopyWithImpl<LoginDay>(this as LoginDay, _$identity);

  /// Serializes this LoginDay to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LoginDay;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginDay&&(identical(other.day, _this.day) || other.day == _this.day)&&const DeepCollectionEquality().equals(other.rewards, _this.rewards));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LoginDay;
  return Object.hash(runtimeType,_this.day,const DeepCollectionEquality().hash(_this.rewards));
}

@override
String toString() {
  final _this = this as LoginDay;
  return 'LoginDay(day: ${_this.day}, rewards: ${_this.rewards})';
}


}

/// @nodoc
abstract mixin class $LoginDayCopyWith<$Res>  {
  factory $LoginDayCopyWith(LoginDay value, $Res Function(LoginDay) _then) = _$LoginDayCopyWithImpl;
@useResult
$Res call({
 int day, List<Grant> rewards
});




}
/// @nodoc
class _$LoginDayCopyWithImpl<$Res>
    implements $LoginDayCopyWith<$Res> {
  _$LoginDayCopyWithImpl(this._self, this._then);

  final LoginDay _self;
  final $Res Function(LoginDay) _then;

/// Create a copy of LoginDay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? day = null,Object? rewards = null,}) {
  return _then(LoginDay(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as int,rewards: null == rewards ? _self.rewards : rewards // ignore: cast_nullable_to_non_nullable
as List<Grant>,
  ));
}

}


/// Adds pattern-matching-related methods to [LoginDay].
extension LoginDayPatterns on LoginDay {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LoginDay value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoginDay() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LoginDay value)  $default,){
final _that = this;
switch (_that) {
case _LoginDay():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LoginDay value)?  $default,){
final _that = this;
switch (_that) {
case _LoginDay() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int day,  List<Grant> rewards)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoginDay() when $default != null:
return $default(_that.day,_that.rewards);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int day,  List<Grant> rewards)  $default,) {final _that = this;
switch (_that) {
case _LoginDay():
return $default(_that.day,_that.rewards);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int day,  List<Grant> rewards)?  $default,) {final _that = this;
switch (_that) {
case _LoginDay() when $default != null:
return $default(_that.day,_that.rewards);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LoginDay implements LoginDay {
  const _LoginDay({required this.day, required  List<Grant> rewards}): _rewards = rewards;
  factory _LoginDay.fromJson(Map<String, dynamic> json) => _$LoginDayFromJson(json);

@override final  int day;
 final  List<Grant> _rewards;
@override List<Grant> get rewards {
  if (_rewards is EqualUnmodifiableListView) return _rewards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rewards);
}


/// Create a copy of LoginDay
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoginDayCopyWith<_LoginDay> get copyWith => __$LoginDayCopyWithImpl<_LoginDay>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LoginDayToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoginDay&&(identical(other.day, day) || other.day == day)&&const DeepCollectionEquality().equals(other.rewards, _rewards));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,day,const DeepCollectionEquality().hash(_rewards));
}

@override
String toString() {
    return 'LoginDay(day: $day, rewards: $rewards)';
}


}

/// @nodoc
abstract mixin class _$LoginDayCopyWith<$Res> implements $LoginDayCopyWith<$Res> {
  factory _$LoginDayCopyWith(_LoginDay value, $Res Function(_LoginDay) _then) = __$LoginDayCopyWithImpl;
@override @useResult
$Res call({
 int day, List<Grant> rewards
});




}
/// @nodoc
class __$LoginDayCopyWithImpl<$Res>
    implements _$LoginDayCopyWith<$Res> {
  __$LoginDayCopyWithImpl(this._self, this._then);

  final _LoginDay _self;
  final $Res Function(_LoginDay) _then;

/// Create a copy of LoginDay
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? day = null,Object? rewards = null,}) {
  return _then(_LoginDay(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as int,rewards: null == rewards ? _self._rewards : rewards // ignore: cast_nullable_to_non_nullable
as List<Grant>,
  ));
}


}


/// @nodoc
mixin _$FateThreadDaily {

 int get n; UnlockRule get unlock;
/// Create a copy of FateThreadDaily
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FateThreadDailyCopyWith<FateThreadDaily> get copyWith => _$FateThreadDailyCopyWithImpl<FateThreadDaily>(this as FateThreadDaily, _$identity);

  /// Serializes this FateThreadDaily to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FateThreadDaily;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FateThreadDaily&&(identical(other.n, _this.n) || other.n == _this.n)&&(identical(other.unlock, _this.unlock) || other.unlock == _this.unlock));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FateThreadDaily;
  return Object.hash(runtimeType,_this.n,_this.unlock);
}

@override
String toString() {
  final _this = this as FateThreadDaily;
  return 'FateThreadDaily(n: ${_this.n}, unlock: ${_this.unlock})';
}


}

/// @nodoc
abstract mixin class $FateThreadDailyCopyWith<$Res>  {
  factory $FateThreadDailyCopyWith(FateThreadDaily value, $Res Function(FateThreadDaily) _then) = _$FateThreadDailyCopyWithImpl;
@useResult
$Res call({
 int n, UnlockRule unlock
});




}
/// @nodoc
class _$FateThreadDailyCopyWithImpl<$Res>
    implements $FateThreadDailyCopyWith<$Res> {
  _$FateThreadDailyCopyWithImpl(this._self, this._then);

  final FateThreadDaily _self;
  final $Res Function(FateThreadDaily) _then;

/// Create a copy of FateThreadDaily
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? n = null,Object? unlock = null,}) {
  return _then(FateThreadDaily(
n: null == n ? _self.n : n // ignore: cast_nullable_to_non_nullable
as int,unlock: null == unlock ? _self.unlock : unlock // ignore: cast_nullable_to_non_nullable
as UnlockRule,
  ));
}

}


/// Adds pattern-matching-related methods to [FateThreadDaily].
extension FateThreadDailyPatterns on FateThreadDaily {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FateThreadDaily value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FateThreadDaily() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FateThreadDaily value)  $default,){
final _that = this;
switch (_that) {
case _FateThreadDaily():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FateThreadDaily value)?  $default,){
final _that = this;
switch (_that) {
case _FateThreadDaily() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int n,  UnlockRule unlock)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FateThreadDaily() when $default != null:
return $default(_that.n,_that.unlock);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int n,  UnlockRule unlock)  $default,) {final _that = this;
switch (_that) {
case _FateThreadDaily():
return $default(_that.n,_that.unlock);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int n,  UnlockRule unlock)?  $default,) {final _that = this;
switch (_that) {
case _FateThreadDaily() when $default != null:
return $default(_that.n,_that.unlock);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FateThreadDaily implements FateThreadDaily {
  const _FateThreadDaily({required this.n, required this.unlock});
  factory _FateThreadDaily.fromJson(Map<String, dynamic> json) => _$FateThreadDailyFromJson(json);

@override final  int n;
@override final  UnlockRule unlock;

/// Create a copy of FateThreadDaily
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FateThreadDailyCopyWith<_FateThreadDaily> get copyWith => __$FateThreadDailyCopyWithImpl<_FateThreadDaily>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FateThreadDailyToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FateThreadDaily&&(identical(other.n, n) || other.n == n)&&(identical(other.unlock, unlock) || other.unlock == unlock));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,n,unlock);
}

@override
String toString() {
    return 'FateThreadDaily(n: $n, unlock: $unlock)';
}


}

/// @nodoc
abstract mixin class _$FateThreadDailyCopyWith<$Res> implements $FateThreadDailyCopyWith<$Res> {
  factory _$FateThreadDailyCopyWith(_FateThreadDaily value, $Res Function(_FateThreadDaily) _then) = __$FateThreadDailyCopyWithImpl;
@override @useResult
$Res call({
 int n, UnlockRule unlock
});




}
/// @nodoc
class __$FateThreadDailyCopyWithImpl<$Res>
    implements _$FateThreadDailyCopyWith<$Res> {
  __$FateThreadDailyCopyWithImpl(this._self, this._then);

  final _FateThreadDaily _self;
  final $Res Function(_FateThreadDaily) _then;

/// Create a copy of FateThreadDaily
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? n = null,Object? unlock = null,}) {
  return _then(_FateThreadDaily(
n: null == n ? _self.n : n // ignore: cast_nullable_to_non_nullable
as int,unlock: null == unlock ? _self.unlock : unlock // ignore: cast_nullable_to_non_nullable
as UnlockRule,
  ));
}


}


/// @nodoc
mixin _$Quests {

 QuestPool get daily; QuestPool get weekly; String get rule;
/// Create a copy of Quests
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestsCopyWith<Quests> get copyWith => _$QuestsCopyWithImpl<Quests>(this as Quests, _$identity);

  /// Serializes this Quests to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Quests;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Quests&&(identical(other.daily, _this.daily) || other.daily == _this.daily)&&(identical(other.weekly, _this.weekly) || other.weekly == _this.weekly)&&(identical(other.rule, _this.rule) || other.rule == _this.rule));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Quests;
  return Object.hash(runtimeType,_this.daily,_this.weekly,_this.rule);
}

@override
String toString() {
  final _this = this as Quests;
  return 'Quests(daily: ${_this.daily}, weekly: ${_this.weekly}, rule: ${_this.rule})';
}


}

/// @nodoc
abstract mixin class $QuestsCopyWith<$Res>  {
  factory $QuestsCopyWith(Quests value, $Res Function(Quests) _then) = _$QuestsCopyWithImpl;
@useResult
$Res call({
 QuestPool daily, QuestPool weekly, String rule
});


$QuestPoolCopyWith<$Res> get daily;$QuestPoolCopyWith<$Res> get weekly;

}
/// @nodoc
class _$QuestsCopyWithImpl<$Res>
    implements $QuestsCopyWith<$Res> {
  _$QuestsCopyWithImpl(this._self, this._then);

  final Quests _self;
  final $Res Function(Quests) _then;

/// Create a copy of Quests
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? daily = null,Object? weekly = null,Object? rule = null,}) {
  return _then(Quests(
daily: null == daily ? _self.daily : daily // ignore: cast_nullable_to_non_nullable
as QuestPool,weekly: null == weekly ? _self.weekly : weekly // ignore: cast_nullable_to_non_nullable
as QuestPool,rule: null == rule ? _self.rule : rule // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of Quests
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QuestPoolCopyWith<$Res> get daily {
  
  return $QuestPoolCopyWith<$Res>(_self.daily, (value) {
    return _then(_self.copyWith(daily: value));
  });
}/// Create a copy of Quests
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QuestPoolCopyWith<$Res> get weekly {
  
  return $QuestPoolCopyWith<$Res>(_self.weekly, (value) {
    return _then(_self.copyWith(weekly: value));
  });
}
}


/// Adds pattern-matching-related methods to [Quests].
extension QuestsPatterns on Quests {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Quests value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Quests() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Quests value)  $default,){
final _that = this;
switch (_that) {
case _Quests():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Quests value)?  $default,){
final _that = this;
switch (_that) {
case _Quests() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( QuestPool daily,  QuestPool weekly,  String rule)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Quests() when $default != null:
return $default(_that.daily,_that.weekly,_that.rule);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( QuestPool daily,  QuestPool weekly,  String rule)  $default,) {final _that = this;
switch (_that) {
case _Quests():
return $default(_that.daily,_that.weekly,_that.rule);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( QuestPool daily,  QuestPool weekly,  String rule)?  $default,) {final _that = this;
switch (_that) {
case _Quests() when $default != null:
return $default(_that.daily,_that.weekly,_that.rule);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Quests implements Quests {
  const _Quests({required this.daily, required this.weekly, required this.rule});
  factory _Quests.fromJson(Map<String, dynamic> json) => _$QuestsFromJson(json);

@override final  QuestPool daily;
@override final  QuestPool weekly;
@override final  String rule;

/// Create a copy of Quests
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuestsCopyWith<_Quests> get copyWith => __$QuestsCopyWithImpl<_Quests>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuestsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Quests&&(identical(other.daily, daily) || other.daily == daily)&&(identical(other.weekly, weekly) || other.weekly == weekly)&&(identical(other.rule, rule) || other.rule == rule));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,daily,weekly,rule);
}

@override
String toString() {
    return 'Quests(daily: $daily, weekly: $weekly, rule: $rule)';
}


}

/// @nodoc
abstract mixin class _$QuestsCopyWith<$Res> implements $QuestsCopyWith<$Res> {
  factory _$QuestsCopyWith(_Quests value, $Res Function(_Quests) _then) = __$QuestsCopyWithImpl;
@override @useResult
$Res call({
 QuestPool daily, QuestPool weekly, String rule
});


@override $QuestPoolCopyWith<$Res> get daily;@override $QuestPoolCopyWith<$Res> get weekly;

}
/// @nodoc
class __$QuestsCopyWithImpl<$Res>
    implements _$QuestsCopyWith<$Res> {
  __$QuestsCopyWithImpl(this._self, this._then);

  final _Quests _self;
  final $Res Function(_Quests) _then;

/// Create a copy of Quests
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? daily = null,Object? weekly = null,Object? rule = null,}) {
  return _then(_Quests(
daily: null == daily ? _self.daily : daily // ignore: cast_nullable_to_non_nullable
as QuestPool,weekly: null == weekly ? _self.weekly : weekly // ignore: cast_nullable_to_non_nullable
as QuestPool,rule: null == rule ? _self.rule : rule // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of Quests
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QuestPoolCopyWith<$Res> get daily {
  
  return $QuestPoolCopyWith<$Res>(_self.daily, (value) {
    return _then(_self.copyWith(daily: value));
  });
}/// Create a copy of Quests
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QuestPoolCopyWith<$Res> get weekly {
  
  return $QuestPoolCopyWith<$Res>(_self.weekly, (value) {
    return _then(_self.copyWith(weekly: value));
  });
}
}


/// @nodoc
mixin _$QuestPool {

 int get pick; int get passXpEach; List<Grant> get bonus; List<QuestDef> get pool;
/// Create a copy of QuestPool
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestPoolCopyWith<QuestPool> get copyWith => _$QuestPoolCopyWithImpl<QuestPool>(this as QuestPool, _$identity);

  /// Serializes this QuestPool to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as QuestPool;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestPool&&(identical(other.pick, _this.pick) || other.pick == _this.pick)&&(identical(other.passXpEach, _this.passXpEach) || other.passXpEach == _this.passXpEach)&&const DeepCollectionEquality().equals(other.bonus, _this.bonus)&&const DeepCollectionEquality().equals(other.pool, _this.pool));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as QuestPool;
  return Object.hash(runtimeType,_this.pick,_this.passXpEach,const DeepCollectionEquality().hash(_this.bonus),const DeepCollectionEquality().hash(_this.pool));
}

@override
String toString() {
  final _this = this as QuestPool;
  return 'QuestPool(pick: ${_this.pick}, passXpEach: ${_this.passXpEach}, bonus: ${_this.bonus}, pool: ${_this.pool})';
}


}

/// @nodoc
abstract mixin class $QuestPoolCopyWith<$Res>  {
  factory $QuestPoolCopyWith(QuestPool value, $Res Function(QuestPool) _then) = _$QuestPoolCopyWithImpl;
@useResult
$Res call({
 int pick, int passXpEach, List<Grant> bonus, List<QuestDef> pool
});




}
/// @nodoc
class _$QuestPoolCopyWithImpl<$Res>
    implements $QuestPoolCopyWith<$Res> {
  _$QuestPoolCopyWithImpl(this._self, this._then);

  final QuestPool _self;
  final $Res Function(QuestPool) _then;

/// Create a copy of QuestPool
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pick = null,Object? passXpEach = null,Object? bonus = null,Object? pool = null,}) {
  return _then(QuestPool(
pick: null == pick ? _self.pick : pick // ignore: cast_nullable_to_non_nullable
as int,passXpEach: null == passXpEach ? _self.passXpEach : passXpEach // ignore: cast_nullable_to_non_nullable
as int,bonus: null == bonus ? _self.bonus : bonus // ignore: cast_nullable_to_non_nullable
as List<Grant>,pool: null == pool ? _self.pool : pool // ignore: cast_nullable_to_non_nullable
as List<QuestDef>,
  ));
}

}


/// Adds pattern-matching-related methods to [QuestPool].
extension QuestPoolPatterns on QuestPool {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuestPool value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuestPool() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuestPool value)  $default,){
final _that = this;
switch (_that) {
case _QuestPool():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuestPool value)?  $default,){
final _that = this;
switch (_that) {
case _QuestPool() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int pick,  int passXpEach,  List<Grant> bonus,  List<QuestDef> pool)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuestPool() when $default != null:
return $default(_that.pick,_that.passXpEach,_that.bonus,_that.pool);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int pick,  int passXpEach,  List<Grant> bonus,  List<QuestDef> pool)  $default,) {final _that = this;
switch (_that) {
case _QuestPool():
return $default(_that.pick,_that.passXpEach,_that.bonus,_that.pool);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int pick,  int passXpEach,  List<Grant> bonus,  List<QuestDef> pool)?  $default,) {final _that = this;
switch (_that) {
case _QuestPool() when $default != null:
return $default(_that.pick,_that.passXpEach,_that.bonus,_that.pool);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuestPool implements QuestPool {
  const _QuestPool({required this.pick, required this.passXpEach, required  List<Grant> bonus, required  List<QuestDef> pool}): _bonus = bonus,_pool = pool;
  factory _QuestPool.fromJson(Map<String, dynamic> json) => _$QuestPoolFromJson(json);

@override final  int pick;
@override final  int passXpEach;
 final  List<Grant> _bonus;
@override List<Grant> get bonus {
  if (_bonus is EqualUnmodifiableListView) return _bonus;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bonus);
}

 final  List<QuestDef> _pool;
@override List<QuestDef> get pool {
  if (_pool is EqualUnmodifiableListView) return _pool;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pool);
}


/// Create a copy of QuestPool
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuestPoolCopyWith<_QuestPool> get copyWith => __$QuestPoolCopyWithImpl<_QuestPool>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuestPoolToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuestPool&&(identical(other.pick, pick) || other.pick == pick)&&(identical(other.passXpEach, passXpEach) || other.passXpEach == passXpEach)&&const DeepCollectionEquality().equals(other.bonus, _bonus)&&const DeepCollectionEquality().equals(other.pool, _pool));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,pick,passXpEach,const DeepCollectionEquality().hash(_bonus),const DeepCollectionEquality().hash(_pool));
}

@override
String toString() {
    return 'QuestPool(pick: $pick, passXpEach: $passXpEach, bonus: $bonus, pool: $pool)';
}


}

/// @nodoc
abstract mixin class _$QuestPoolCopyWith<$Res> implements $QuestPoolCopyWith<$Res> {
  factory _$QuestPoolCopyWith(_QuestPool value, $Res Function(_QuestPool) _then) = __$QuestPoolCopyWithImpl;
@override @useResult
$Res call({
 int pick, int passXpEach, List<Grant> bonus, List<QuestDef> pool
});




}
/// @nodoc
class __$QuestPoolCopyWithImpl<$Res>
    implements _$QuestPoolCopyWith<$Res> {
  __$QuestPoolCopyWithImpl(this._self, this._then);

  final _QuestPool _self;
  final $Res Function(_QuestPool) _then;

/// Create a copy of QuestPool
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pick = null,Object? passXpEach = null,Object? bonus = null,Object? pool = null,}) {
  return _then(_QuestPool(
pick: null == pick ? _self.pick : pick // ignore: cast_nullable_to_non_nullable
as int,passXpEach: null == passXpEach ? _self.passXpEach : passXpEach // ignore: cast_nullable_to_non_nullable
as int,bonus: null == bonus ? _self._bonus : bonus // ignore: cast_nullable_to_non_nullable
as List<Grant>,pool: null == pool ? _self._pool : pool // ignore: cast_nullable_to_non_nullable
as List<QuestDef>,
  ));
}


}


/// @nodoc
mixin _$QuestDef {

 String get id; String get key; int get n; String get event; UnlockRule? get unlock;
/// Create a copy of QuestDef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestDefCopyWith<QuestDef> get copyWith => _$QuestDefCopyWithImpl<QuestDef>(this as QuestDef, _$identity);

  /// Serializes this QuestDef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as QuestDef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestDef&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.n, _this.n) || other.n == _this.n)&&(identical(other.event, _this.event) || other.event == _this.event)&&(identical(other.unlock, _this.unlock) || other.unlock == _this.unlock));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as QuestDef;
  return Object.hash(runtimeType,_this.id,_this.key,_this.n,_this.event,_this.unlock);
}

@override
String toString() {
  final _this = this as QuestDef;
  return 'QuestDef(id: ${_this.id}, key: ${_this.key}, n: ${_this.n}, event: ${_this.event}, unlock: ${_this.unlock})';
}


}

/// @nodoc
abstract mixin class $QuestDefCopyWith<$Res>  {
  factory $QuestDefCopyWith(QuestDef value, $Res Function(QuestDef) _then) = _$QuestDefCopyWithImpl;
@useResult
$Res call({
 String id, String key, int n, String event, UnlockRule? unlock
});




}
/// @nodoc
class _$QuestDefCopyWithImpl<$Res>
    implements $QuestDefCopyWith<$Res> {
  _$QuestDefCopyWithImpl(this._self, this._then);

  final QuestDef _self;
  final $Res Function(QuestDef) _then;

/// Create a copy of QuestDef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? key = null,Object? n = null,Object? event = null,Object? unlock = freezed,}) {
  return _then(QuestDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,n: null == n ? _self.n : n // ignore: cast_nullable_to_non_nullable
as int,event: null == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as String,unlock: freezed == unlock ? _self.unlock : unlock // ignore: cast_nullable_to_non_nullable
as UnlockRule?,
  ));
}

}


/// Adds pattern-matching-related methods to [QuestDef].
extension QuestDefPatterns on QuestDef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuestDef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuestDef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuestDef value)  $default,){
final _that = this;
switch (_that) {
case _QuestDef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuestDef value)?  $default,){
final _that = this;
switch (_that) {
case _QuestDef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String key,  int n,  String event,  UnlockRule? unlock)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuestDef() when $default != null:
return $default(_that.id,_that.key,_that.n,_that.event,_that.unlock);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String key,  int n,  String event,  UnlockRule? unlock)  $default,) {final _that = this;
switch (_that) {
case _QuestDef():
return $default(_that.id,_that.key,_that.n,_that.event,_that.unlock);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String key,  int n,  String event,  UnlockRule? unlock)?  $default,) {final _that = this;
switch (_that) {
case _QuestDef() when $default != null:
return $default(_that.id,_that.key,_that.n,_that.event,_that.unlock);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuestDef implements QuestDef {
  const _QuestDef({required this.id, required this.key, required this.n, required this.event, this.unlock});
  factory _QuestDef.fromJson(Map<String, dynamic> json) => _$QuestDefFromJson(json);

@override final  String id;
@override final  String key;
@override final  int n;
@override final  String event;
@override final  UnlockRule? unlock;

/// Create a copy of QuestDef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuestDefCopyWith<_QuestDef> get copyWith => __$QuestDefCopyWithImpl<_QuestDef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuestDefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuestDef&&(identical(other.id, id) || other.id == id)&&(identical(other.key, key) || other.key == key)&&(identical(other.n, n) || other.n == n)&&(identical(other.event, event) || other.event == event)&&(identical(other.unlock, unlock) || other.unlock == unlock));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,key,n,event,unlock);
}

@override
String toString() {
    return 'QuestDef(id: $id, key: $key, n: $n, event: $event, unlock: $unlock)';
}


}

/// @nodoc
abstract mixin class _$QuestDefCopyWith<$Res> implements $QuestDefCopyWith<$Res> {
  factory _$QuestDefCopyWith(_QuestDef value, $Res Function(_QuestDef) _then) = __$QuestDefCopyWithImpl;
@override @useResult
$Res call({
 String id, String key, int n, String event, UnlockRule? unlock
});




}
/// @nodoc
class __$QuestDefCopyWithImpl<$Res>
    implements _$QuestDefCopyWith<$Res> {
  __$QuestDefCopyWithImpl(this._self, this._then);

  final _QuestDef _self;
  final $Res Function(_QuestDef) _then;

/// Create a copy of QuestDef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? key = null,Object? n = null,Object? event = null,Object? unlock = freezed,}) {
  return _then(_QuestDef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,n: null == n ? _self.n : n // ignore: cast_nullable_to_non_nullable
as int,event: null == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as String,unlock: freezed == unlock ? _self.unlock : unlock // ignore: cast_nullable_to_non_nullable
as UnlockRule?,
  ));
}


}


/// @nodoc
mixin _$Achievement {

 String get id; String get nameKey; String get event; List<AchievementTier> get tiers; String? get title;
/// Create a copy of Achievement
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AchievementCopyWith<Achievement> get copyWith => _$AchievementCopyWithImpl<Achievement>(this as Achievement, _$identity);

  /// Serializes this Achievement to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Achievement;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Achievement&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nameKey, _this.nameKey) || other.nameKey == _this.nameKey)&&(identical(other.event, _this.event) || other.event == _this.event)&&const DeepCollectionEquality().equals(other.tiers, _this.tiers)&&(identical(other.title, _this.title) || other.title == _this.title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Achievement;
  return Object.hash(runtimeType,_this.id,_this.nameKey,_this.event,const DeepCollectionEquality().hash(_this.tiers),_this.title);
}

@override
String toString() {
  final _this = this as Achievement;
  return 'Achievement(id: ${_this.id}, nameKey: ${_this.nameKey}, event: ${_this.event}, tiers: ${_this.tiers}, title: ${_this.title})';
}


}

/// @nodoc
abstract mixin class $AchievementCopyWith<$Res>  {
  factory $AchievementCopyWith(Achievement value, $Res Function(Achievement) _then) = _$AchievementCopyWithImpl;
@useResult
$Res call({
 String id, String nameKey, String event, List<AchievementTier> tiers, String? title
});




}
/// @nodoc
class _$AchievementCopyWithImpl<$Res>
    implements $AchievementCopyWith<$Res> {
  _$AchievementCopyWithImpl(this._self, this._then);

  final Achievement _self;
  final $Res Function(Achievement) _then;

/// Create a copy of Achievement
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nameKey = null,Object? event = null,Object? tiers = null,Object? title = freezed,}) {
  return _then(Achievement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameKey: null == nameKey ? _self.nameKey : nameKey // ignore: cast_nullable_to_non_nullable
as String,event: null == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as String,tiers: null == tiers ? _self.tiers : tiers // ignore: cast_nullable_to_non_nullable
as List<AchievementTier>,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Achievement].
extension AchievementPatterns on Achievement {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Achievement value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Achievement() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Achievement value)  $default,){
final _that = this;
switch (_that) {
case _Achievement():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Achievement value)?  $default,){
final _that = this;
switch (_that) {
case _Achievement() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String nameKey,  String event,  List<AchievementTier> tiers,  String? title)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Achievement() when $default != null:
return $default(_that.id,_that.nameKey,_that.event,_that.tiers,_that.title);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String nameKey,  String event,  List<AchievementTier> tiers,  String? title)  $default,) {final _that = this;
switch (_that) {
case _Achievement():
return $default(_that.id,_that.nameKey,_that.event,_that.tiers,_that.title);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String nameKey,  String event,  List<AchievementTier> tiers,  String? title)?  $default,) {final _that = this;
switch (_that) {
case _Achievement() when $default != null:
return $default(_that.id,_that.nameKey,_that.event,_that.tiers,_that.title);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Achievement implements Achievement {
  const _Achievement({required this.id, required this.nameKey, required this.event, required  List<AchievementTier> tiers, this.title}): _tiers = tiers;
  factory _Achievement.fromJson(Map<String, dynamic> json) => _$AchievementFromJson(json);

@override final  String id;
@override final  String nameKey;
@override final  String event;
 final  List<AchievementTier> _tiers;
@override List<AchievementTier> get tiers {
  if (_tiers is EqualUnmodifiableListView) return _tiers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tiers);
}

@override final  String? title;

/// Create a copy of Achievement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AchievementCopyWith<_Achievement> get copyWith => __$AchievementCopyWithImpl<_Achievement>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AchievementToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Achievement&&(identical(other.id, id) || other.id == id)&&(identical(other.nameKey, nameKey) || other.nameKey == nameKey)&&(identical(other.event, event) || other.event == event)&&const DeepCollectionEquality().equals(other.tiers, _tiers)&&(identical(other.title, title) || other.title == title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,nameKey,event,const DeepCollectionEquality().hash(_tiers),title);
}

@override
String toString() {
    return 'Achievement(id: $id, nameKey: $nameKey, event: $event, tiers: $tiers, title: $title)';
}


}

/// @nodoc
abstract mixin class _$AchievementCopyWith<$Res> implements $AchievementCopyWith<$Res> {
  factory _$AchievementCopyWith(_Achievement value, $Res Function(_Achievement) _then) = __$AchievementCopyWithImpl;
@override @useResult
$Res call({
 String id, String nameKey, String event, List<AchievementTier> tiers, String? title
});




}
/// @nodoc
class __$AchievementCopyWithImpl<$Res>
    implements _$AchievementCopyWith<$Res> {
  __$AchievementCopyWithImpl(this._self, this._then);

  final _Achievement _self;
  final $Res Function(_Achievement) _then;

/// Create a copy of Achievement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nameKey = null,Object? event = null,Object? tiers = null,Object? title = freezed,}) {
  return _then(_Achievement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameKey: null == nameKey ? _self.nameKey : nameKey // ignore: cast_nullable_to_non_nullable
as String,event: null == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as String,tiers: null == tiers ? _self._tiers : tiers // ignore: cast_nullable_to_non_nullable
as List<AchievementTier>,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AchievementTier {

/// Raid tier the achievement counts (`silver`, `gold`, ...), when it has one.
 String? get tier;/// Item rarity the achievement counts, when it has one.
 String? get rarity; int get n; int get ichor; int get fate;
/// Create a copy of AchievementTier
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AchievementTierCopyWith<AchievementTier> get copyWith => _$AchievementTierCopyWithImpl<AchievementTier>(this as AchievementTier, _$identity);

  /// Serializes this AchievementTier to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AchievementTier;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AchievementTier&&(identical(other.tier, _this.tier) || other.tier == _this.tier)&&(identical(other.rarity, _this.rarity) || other.rarity == _this.rarity)&&(identical(other.n, _this.n) || other.n == _this.n)&&(identical(other.ichor, _this.ichor) || other.ichor == _this.ichor)&&(identical(other.fate, _this.fate) || other.fate == _this.fate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AchievementTier;
  return Object.hash(runtimeType,_this.tier,_this.rarity,_this.n,_this.ichor,_this.fate);
}

@override
String toString() {
  final _this = this as AchievementTier;
  return 'AchievementTier(tier: ${_this.tier}, rarity: ${_this.rarity}, n: ${_this.n}, ichor: ${_this.ichor}, fate: ${_this.fate})';
}


}

/// @nodoc
abstract mixin class $AchievementTierCopyWith<$Res>  {
  factory $AchievementTierCopyWith(AchievementTier value, $Res Function(AchievementTier) _then) = _$AchievementTierCopyWithImpl;
@useResult
$Res call({
 String? tier, String? rarity, int n, int ichor, int fate
});




}
/// @nodoc
class _$AchievementTierCopyWithImpl<$Res>
    implements $AchievementTierCopyWith<$Res> {
  _$AchievementTierCopyWithImpl(this._self, this._then);

  final AchievementTier _self;
  final $Res Function(AchievementTier) _then;

/// Create a copy of AchievementTier
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tier = freezed,Object? rarity = freezed,Object? n = null,Object? ichor = null,Object? fate = null,}) {
  return _then(AchievementTier(
tier: freezed == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as String?,rarity: freezed == rarity ? _self.rarity : rarity // ignore: cast_nullable_to_non_nullable
as String?,n: null == n ? _self.n : n // ignore: cast_nullable_to_non_nullable
as int,ichor: null == ichor ? _self.ichor : ichor // ignore: cast_nullable_to_non_nullable
as int,fate: null == fate ? _self.fate : fate // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AchievementTier].
extension AchievementTierPatterns on AchievementTier {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AchievementTier value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AchievementTier() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AchievementTier value)  $default,){
final _that = this;
switch (_that) {
case _AchievementTier():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AchievementTier value)?  $default,){
final _that = this;
switch (_that) {
case _AchievementTier() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? tier,  String? rarity,  int n,  int ichor,  int fate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AchievementTier() when $default != null:
return $default(_that.tier,_that.rarity,_that.n,_that.ichor,_that.fate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? tier,  String? rarity,  int n,  int ichor,  int fate)  $default,) {final _that = this;
switch (_that) {
case _AchievementTier():
return $default(_that.tier,_that.rarity,_that.n,_that.ichor,_that.fate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? tier,  String? rarity,  int n,  int ichor,  int fate)?  $default,) {final _that = this;
switch (_that) {
case _AchievementTier() when $default != null:
return $default(_that.tier,_that.rarity,_that.n,_that.ichor,_that.fate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AchievementTier implements AchievementTier {
  const _AchievementTier({this.tier, this.rarity, required this.n, required this.ichor, required this.fate});
  factory _AchievementTier.fromJson(Map<String, dynamic> json) => _$AchievementTierFromJson(json);

/// Raid tier the achievement counts (`silver`, `gold`, ...), when it has one.
@override final  String? tier;
/// Item rarity the achievement counts, when it has one.
@override final  String? rarity;
@override final  int n;
@override final  int ichor;
@override final  int fate;

/// Create a copy of AchievementTier
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AchievementTierCopyWith<_AchievementTier> get copyWith => __$AchievementTierCopyWithImpl<_AchievementTier>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AchievementTierToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AchievementTier&&(identical(other.tier, tier) || other.tier == tier)&&(identical(other.rarity, rarity) || other.rarity == rarity)&&(identical(other.n, n) || other.n == n)&&(identical(other.ichor, ichor) || other.ichor == ichor)&&(identical(other.fate, fate) || other.fate == fate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,tier,rarity,n,ichor,fate);
}

@override
String toString() {
    return 'AchievementTier(tier: $tier, rarity: $rarity, n: $n, ichor: $ichor, fate: $fate)';
}


}

/// @nodoc
abstract mixin class _$AchievementTierCopyWith<$Res> implements $AchievementTierCopyWith<$Res> {
  factory _$AchievementTierCopyWith(_AchievementTier value, $Res Function(_AchievementTier) _then) = __$AchievementTierCopyWithImpl;
@override @useResult
$Res call({
 String? tier, String? rarity, int n, int ichor, int fate
});




}
/// @nodoc
class __$AchievementTierCopyWithImpl<$Res>
    implements _$AchievementTierCopyWith<$Res> {
  __$AchievementTierCopyWithImpl(this._self, this._then);

  final _AchievementTier _self;
  final $Res Function(_AchievementTier) _then;

/// Create a copy of AchievementTier
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tier = freezed,Object? rarity = freezed,Object? n = null,Object? ichor = null,Object? fate = null,}) {
  return _then(_AchievementTier(
tier: freezed == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as String?,rarity: freezed == rarity ? _self.rarity : rarity // ignore: cast_nullable_to_non_nullable
as String?,n: null == n ? _self.n : n // ignore: cast_nullable_to_non_nullable
as int,ichor: null == ichor ? _self.ichor : ichor // ignore: cast_nullable_to_non_nullable
as int,fate: null == fate ? _self.fate : fate // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$CollectionRewards {

 String get counts; List<Milestone> get milestones; List<Grant> get mythComplete; List<Grant> get allUnits;
/// Create a copy of CollectionRewards
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CollectionRewardsCopyWith<CollectionRewards> get copyWith => _$CollectionRewardsCopyWithImpl<CollectionRewards>(this as CollectionRewards, _$identity);

  /// Serializes this CollectionRewards to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CollectionRewards;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CollectionRewards&&(identical(other.counts, _this.counts) || other.counts == _this.counts)&&const DeepCollectionEquality().equals(other.milestones, _this.milestones)&&const DeepCollectionEquality().equals(other.mythComplete, _this.mythComplete)&&const DeepCollectionEquality().equals(other.allUnits, _this.allUnits));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CollectionRewards;
  return Object.hash(runtimeType,_this.counts,const DeepCollectionEquality().hash(_this.milestones),const DeepCollectionEquality().hash(_this.mythComplete),const DeepCollectionEquality().hash(_this.allUnits));
}

@override
String toString() {
  final _this = this as CollectionRewards;
  return 'CollectionRewards(counts: ${_this.counts}, milestones: ${_this.milestones}, mythComplete: ${_this.mythComplete}, allUnits: ${_this.allUnits})';
}


}

/// @nodoc
abstract mixin class $CollectionRewardsCopyWith<$Res>  {
  factory $CollectionRewardsCopyWith(CollectionRewards value, $Res Function(CollectionRewards) _then) = _$CollectionRewardsCopyWithImpl;
@useResult
$Res call({
 String counts, List<Milestone> milestones, List<Grant> mythComplete, List<Grant> allUnits
});




}
/// @nodoc
class _$CollectionRewardsCopyWithImpl<$Res>
    implements $CollectionRewardsCopyWith<$Res> {
  _$CollectionRewardsCopyWithImpl(this._self, this._then);

  final CollectionRewards _self;
  final $Res Function(CollectionRewards) _then;

/// Create a copy of CollectionRewards
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? counts = null,Object? milestones = null,Object? mythComplete = null,Object? allUnits = null,}) {
  return _then(CollectionRewards(
counts: null == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as String,milestones: null == milestones ? _self.milestones : milestones // ignore: cast_nullable_to_non_nullable
as List<Milestone>,mythComplete: null == mythComplete ? _self.mythComplete : mythComplete // ignore: cast_nullable_to_non_nullable
as List<Grant>,allUnits: null == allUnits ? _self.allUnits : allUnits // ignore: cast_nullable_to_non_nullable
as List<Grant>,
  ));
}

}


/// Adds pattern-matching-related methods to [CollectionRewards].
extension CollectionRewardsPatterns on CollectionRewards {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CollectionRewards value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CollectionRewards() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CollectionRewards value)  $default,){
final _that = this;
switch (_that) {
case _CollectionRewards():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CollectionRewards value)?  $default,){
final _that = this;
switch (_that) {
case _CollectionRewards() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String counts,  List<Milestone> milestones,  List<Grant> mythComplete,  List<Grant> allUnits)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CollectionRewards() when $default != null:
return $default(_that.counts,_that.milestones,_that.mythComplete,_that.allUnits);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String counts,  List<Milestone> milestones,  List<Grant> mythComplete,  List<Grant> allUnits)  $default,) {final _that = this;
switch (_that) {
case _CollectionRewards():
return $default(_that.counts,_that.milestones,_that.mythComplete,_that.allUnits);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String counts,  List<Milestone> milestones,  List<Grant> mythComplete,  List<Grant> allUnits)?  $default,) {final _that = this;
switch (_that) {
case _CollectionRewards() when $default != null:
return $default(_that.counts,_that.milestones,_that.mythComplete,_that.allUnits);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CollectionRewards implements CollectionRewards {
  const _CollectionRewards({required this.counts, required  List<Milestone> milestones, required  List<Grant> mythComplete, required  List<Grant> allUnits}): _milestones = milestones,_mythComplete = mythComplete,_allUnits = allUnits;
  factory _CollectionRewards.fromJson(Map<String, dynamic> json) => _$CollectionRewardsFromJson(json);

@override final  String counts;
 final  List<Milestone> _milestones;
@override List<Milestone> get milestones {
  if (_milestones is EqualUnmodifiableListView) return _milestones;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_milestones);
}

 final  List<Grant> _mythComplete;
@override List<Grant> get mythComplete {
  if (_mythComplete is EqualUnmodifiableListView) return _mythComplete;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_mythComplete);
}

 final  List<Grant> _allUnits;
@override List<Grant> get allUnits {
  if (_allUnits is EqualUnmodifiableListView) return _allUnits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allUnits);
}


/// Create a copy of CollectionRewards
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CollectionRewardsCopyWith<_CollectionRewards> get copyWith => __$CollectionRewardsCopyWithImpl<_CollectionRewards>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CollectionRewardsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CollectionRewards&&(identical(other.counts, counts) || other.counts == counts)&&const DeepCollectionEquality().equals(other.milestones, _milestones)&&const DeepCollectionEquality().equals(other.mythComplete, _mythComplete)&&const DeepCollectionEquality().equals(other.allUnits, _allUnits));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,counts,const DeepCollectionEquality().hash(_milestones),const DeepCollectionEquality().hash(_mythComplete),const DeepCollectionEquality().hash(_allUnits));
}

@override
String toString() {
    return 'CollectionRewards(counts: $counts, milestones: $milestones, mythComplete: $mythComplete, allUnits: $allUnits)';
}


}

/// @nodoc
abstract mixin class _$CollectionRewardsCopyWith<$Res> implements $CollectionRewardsCopyWith<$Res> {
  factory _$CollectionRewardsCopyWith(_CollectionRewards value, $Res Function(_CollectionRewards) _then) = __$CollectionRewardsCopyWithImpl;
@override @useResult
$Res call({
 String counts, List<Milestone> milestones, List<Grant> mythComplete, List<Grant> allUnits
});




}
/// @nodoc
class __$CollectionRewardsCopyWithImpl<$Res>
    implements _$CollectionRewardsCopyWith<$Res> {
  __$CollectionRewardsCopyWithImpl(this._self, this._then);

  final _CollectionRewards _self;
  final $Res Function(_CollectionRewards) _then;

/// Create a copy of CollectionRewards
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? counts = null,Object? milestones = null,Object? mythComplete = null,Object? allUnits = null,}) {
  return _then(_CollectionRewards(
counts: null == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as String,milestones: null == milestones ? _self._milestones : milestones // ignore: cast_nullable_to_non_nullable
as List<Milestone>,mythComplete: null == mythComplete ? _self._mythComplete : mythComplete // ignore: cast_nullable_to_non_nullable
as List<Grant>,allUnits: null == allUnits ? _self._allUnits : allUnits // ignore: cast_nullable_to_non_nullable
as List<Grant>,
  ));
}


}


/// @nodoc
mixin _$InviteRewards {

 int get bothOnChapterCleared; List<Grant> get reward; int get codeWindowDays; int get maxRewarded; List<Milestone> get inviterMilestones; List<String> get antiFraud;
/// Create a copy of InviteRewards
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InviteRewardsCopyWith<InviteRewards> get copyWith => _$InviteRewardsCopyWithImpl<InviteRewards>(this as InviteRewards, _$identity);

  /// Serializes this InviteRewards to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InviteRewards;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InviteRewards&&(identical(other.bothOnChapterCleared, _this.bothOnChapterCleared) || other.bothOnChapterCleared == _this.bothOnChapterCleared)&&const DeepCollectionEquality().equals(other.reward, _this.reward)&&(identical(other.codeWindowDays, _this.codeWindowDays) || other.codeWindowDays == _this.codeWindowDays)&&(identical(other.maxRewarded, _this.maxRewarded) || other.maxRewarded == _this.maxRewarded)&&const DeepCollectionEquality().equals(other.inviterMilestones, _this.inviterMilestones)&&const DeepCollectionEquality().equals(other.antiFraud, _this.antiFraud));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InviteRewards;
  return Object.hash(runtimeType,_this.bothOnChapterCleared,const DeepCollectionEquality().hash(_this.reward),_this.codeWindowDays,_this.maxRewarded,const DeepCollectionEquality().hash(_this.inviterMilestones),const DeepCollectionEquality().hash(_this.antiFraud));
}

@override
String toString() {
  final _this = this as InviteRewards;
  return 'InviteRewards(bothOnChapterCleared: ${_this.bothOnChapterCleared}, reward: ${_this.reward}, codeWindowDays: ${_this.codeWindowDays}, maxRewarded: ${_this.maxRewarded}, inviterMilestones: ${_this.inviterMilestones}, antiFraud: ${_this.antiFraud})';
}


}

/// @nodoc
abstract mixin class $InviteRewardsCopyWith<$Res>  {
  factory $InviteRewardsCopyWith(InviteRewards value, $Res Function(InviteRewards) _then) = _$InviteRewardsCopyWithImpl;
@useResult
$Res call({
 int bothOnChapterCleared, List<Grant> reward, int codeWindowDays, int maxRewarded, List<Milestone> inviterMilestones, List<String> antiFraud
});




}
/// @nodoc
class _$InviteRewardsCopyWithImpl<$Res>
    implements $InviteRewardsCopyWith<$Res> {
  _$InviteRewardsCopyWithImpl(this._self, this._then);

  final InviteRewards _self;
  final $Res Function(InviteRewards) _then;

/// Create a copy of InviteRewards
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bothOnChapterCleared = null,Object? reward = null,Object? codeWindowDays = null,Object? maxRewarded = null,Object? inviterMilestones = null,Object? antiFraud = null,}) {
  return _then(InviteRewards(
bothOnChapterCleared: null == bothOnChapterCleared ? _self.bothOnChapterCleared : bothOnChapterCleared // ignore: cast_nullable_to_non_nullable
as int,reward: null == reward ? _self.reward : reward // ignore: cast_nullable_to_non_nullable
as List<Grant>,codeWindowDays: null == codeWindowDays ? _self.codeWindowDays : codeWindowDays // ignore: cast_nullable_to_non_nullable
as int,maxRewarded: null == maxRewarded ? _self.maxRewarded : maxRewarded // ignore: cast_nullable_to_non_nullable
as int,inviterMilestones: null == inviterMilestones ? _self.inviterMilestones : inviterMilestones // ignore: cast_nullable_to_non_nullable
as List<Milestone>,antiFraud: null == antiFraud ? _self.antiFraud : antiFraud // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [InviteRewards].
extension InviteRewardsPatterns on InviteRewards {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InviteRewards value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InviteRewards() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InviteRewards value)  $default,){
final _that = this;
switch (_that) {
case _InviteRewards():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InviteRewards value)?  $default,){
final _that = this;
switch (_that) {
case _InviteRewards() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int bothOnChapterCleared,  List<Grant> reward,  int codeWindowDays,  int maxRewarded,  List<Milestone> inviterMilestones,  List<String> antiFraud)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InviteRewards() when $default != null:
return $default(_that.bothOnChapterCleared,_that.reward,_that.codeWindowDays,_that.maxRewarded,_that.inviterMilestones,_that.antiFraud);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int bothOnChapterCleared,  List<Grant> reward,  int codeWindowDays,  int maxRewarded,  List<Milestone> inviterMilestones,  List<String> antiFraud)  $default,) {final _that = this;
switch (_that) {
case _InviteRewards():
return $default(_that.bothOnChapterCleared,_that.reward,_that.codeWindowDays,_that.maxRewarded,_that.inviterMilestones,_that.antiFraud);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int bothOnChapterCleared,  List<Grant> reward,  int codeWindowDays,  int maxRewarded,  List<Milestone> inviterMilestones,  List<String> antiFraud)?  $default,) {final _that = this;
switch (_that) {
case _InviteRewards() when $default != null:
return $default(_that.bothOnChapterCleared,_that.reward,_that.codeWindowDays,_that.maxRewarded,_that.inviterMilestones,_that.antiFraud);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InviteRewards implements InviteRewards {
  const _InviteRewards({required this.bothOnChapterCleared, required  List<Grant> reward, required this.codeWindowDays, required this.maxRewarded, required  List<Milestone> inviterMilestones, required  List<String> antiFraud}): _reward = reward,_inviterMilestones = inviterMilestones,_antiFraud = antiFraud;
  factory _InviteRewards.fromJson(Map<String, dynamic> json) => _$InviteRewardsFromJson(json);

@override final  int bothOnChapterCleared;
 final  List<Grant> _reward;
@override List<Grant> get reward {
  if (_reward is EqualUnmodifiableListView) return _reward;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reward);
}

@override final  int codeWindowDays;
@override final  int maxRewarded;
 final  List<Milestone> _inviterMilestones;
@override List<Milestone> get inviterMilestones {
  if (_inviterMilestones is EqualUnmodifiableListView) return _inviterMilestones;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_inviterMilestones);
}

 final  List<String> _antiFraud;
@override List<String> get antiFraud {
  if (_antiFraud is EqualUnmodifiableListView) return _antiFraud;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_antiFraud);
}


/// Create a copy of InviteRewards
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InviteRewardsCopyWith<_InviteRewards> get copyWith => __$InviteRewardsCopyWithImpl<_InviteRewards>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InviteRewardsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InviteRewards&&(identical(other.bothOnChapterCleared, bothOnChapterCleared) || other.bothOnChapterCleared == bothOnChapterCleared)&&const DeepCollectionEquality().equals(other.reward, _reward)&&(identical(other.codeWindowDays, codeWindowDays) || other.codeWindowDays == codeWindowDays)&&(identical(other.maxRewarded, maxRewarded) || other.maxRewarded == maxRewarded)&&const DeepCollectionEquality().equals(other.inviterMilestones, _inviterMilestones)&&const DeepCollectionEquality().equals(other.antiFraud, _antiFraud));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,bothOnChapterCleared,const DeepCollectionEquality().hash(_reward),codeWindowDays,maxRewarded,const DeepCollectionEquality().hash(_inviterMilestones),const DeepCollectionEquality().hash(_antiFraud));
}

@override
String toString() {
    return 'InviteRewards(bothOnChapterCleared: $bothOnChapterCleared, reward: $reward, codeWindowDays: $codeWindowDays, maxRewarded: $maxRewarded, inviterMilestones: $inviterMilestones, antiFraud: $antiFraud)';
}


}

/// @nodoc
abstract mixin class _$InviteRewardsCopyWith<$Res> implements $InviteRewardsCopyWith<$Res> {
  factory _$InviteRewardsCopyWith(_InviteRewards value, $Res Function(_InviteRewards) _then) = __$InviteRewardsCopyWithImpl;
@override @useResult
$Res call({
 int bothOnChapterCleared, List<Grant> reward, int codeWindowDays, int maxRewarded, List<Milestone> inviterMilestones, List<String> antiFraud
});




}
/// @nodoc
class __$InviteRewardsCopyWithImpl<$Res>
    implements _$InviteRewardsCopyWith<$Res> {
  __$InviteRewardsCopyWithImpl(this._self, this._then);

  final _InviteRewards _self;
  final $Res Function(_InviteRewards) _then;

/// Create a copy of InviteRewards
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bothOnChapterCleared = null,Object? reward = null,Object? codeWindowDays = null,Object? maxRewarded = null,Object? inviterMilestones = null,Object? antiFraud = null,}) {
  return _then(_InviteRewards(
bothOnChapterCleared: null == bothOnChapterCleared ? _self.bothOnChapterCleared : bothOnChapterCleared // ignore: cast_nullable_to_non_nullable
as int,reward: null == reward ? _self._reward : reward // ignore: cast_nullable_to_non_nullable
as List<Grant>,codeWindowDays: null == codeWindowDays ? _self.codeWindowDays : codeWindowDays // ignore: cast_nullable_to_non_nullable
as int,maxRewarded: null == maxRewarded ? _self.maxRewarded : maxRewarded // ignore: cast_nullable_to_non_nullable
as int,inviterMilestones: null == inviterMilestones ? _self._inviterMilestones : inviterMilestones // ignore: cast_nullable_to_non_nullable
as List<Milestone>,antiFraud: null == antiFraud ? _self._antiFraud : antiFraud // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$PassDef {

 List<PassTier> get tiers; Map<int, PassSeason> get seasons;
/// Create a copy of PassDef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PassDefCopyWith<PassDef> get copyWith => _$PassDefCopyWithImpl<PassDef>(this as PassDef, _$identity);

  /// Serializes this PassDef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PassDef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PassDef&&const DeepCollectionEquality().equals(other.tiers, _this.tiers)&&const DeepCollectionEquality().equals(other.seasons, _this.seasons));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PassDef;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.tiers),const DeepCollectionEquality().hash(_this.seasons));
}

@override
String toString() {
  final _this = this as PassDef;
  return 'PassDef(tiers: ${_this.tiers}, seasons: ${_this.seasons})';
}


}

/// @nodoc
abstract mixin class $PassDefCopyWith<$Res>  {
  factory $PassDefCopyWith(PassDef value, $Res Function(PassDef) _then) = _$PassDefCopyWithImpl;
@useResult
$Res call({
 List<PassTier> tiers, Map<int, PassSeason> seasons
});




}
/// @nodoc
class _$PassDefCopyWithImpl<$Res>
    implements $PassDefCopyWith<$Res> {
  _$PassDefCopyWithImpl(this._self, this._then);

  final PassDef _self;
  final $Res Function(PassDef) _then;

/// Create a copy of PassDef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tiers = null,Object? seasons = null,}) {
  return _then(PassDef(
tiers: null == tiers ? _self.tiers : tiers // ignore: cast_nullable_to_non_nullable
as List<PassTier>,seasons: null == seasons ? _self.seasons : seasons // ignore: cast_nullable_to_non_nullable
as Map<int, PassSeason>,
  ));
}

}


/// Adds pattern-matching-related methods to [PassDef].
extension PassDefPatterns on PassDef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PassDef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PassDef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PassDef value)  $default,){
final _that = this;
switch (_that) {
case _PassDef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PassDef value)?  $default,){
final _that = this;
switch (_that) {
case _PassDef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<PassTier> tiers,  Map<int, PassSeason> seasons)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PassDef() when $default != null:
return $default(_that.tiers,_that.seasons);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<PassTier> tiers,  Map<int, PassSeason> seasons)  $default,) {final _that = this;
switch (_that) {
case _PassDef():
return $default(_that.tiers,_that.seasons);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<PassTier> tiers,  Map<int, PassSeason> seasons)?  $default,) {final _that = this;
switch (_that) {
case _PassDef() when $default != null:
return $default(_that.tiers,_that.seasons);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PassDef implements PassDef {
  const _PassDef({required  List<PassTier> tiers, required  Map<int, PassSeason> seasons}): _tiers = tiers,_seasons = seasons;
  factory _PassDef.fromJson(Map<String, dynamic> json) => _$PassDefFromJson(json);

 final  List<PassTier> _tiers;
@override List<PassTier> get tiers {
  if (_tiers is EqualUnmodifiableListView) return _tiers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tiers);
}

 final  Map<int, PassSeason> _seasons;
@override Map<int, PassSeason> get seasons {
  if (_seasons is EqualUnmodifiableMapView) return _seasons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_seasons);
}


/// Create a copy of PassDef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PassDefCopyWith<_PassDef> get copyWith => __$PassDefCopyWithImpl<_PassDef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PassDefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PassDef&&const DeepCollectionEquality().equals(other.tiers, _tiers)&&const DeepCollectionEquality().equals(other.seasons, _seasons));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_tiers),const DeepCollectionEquality().hash(_seasons));
}

@override
String toString() {
    return 'PassDef(tiers: $tiers, seasons: $seasons)';
}


}

/// @nodoc
abstract mixin class _$PassDefCopyWith<$Res> implements $PassDefCopyWith<$Res> {
  factory _$PassDefCopyWith(_PassDef value, $Res Function(_PassDef) _then) = __$PassDefCopyWithImpl;
@override @useResult
$Res call({
 List<PassTier> tiers, Map<int, PassSeason> seasons
});




}
/// @nodoc
class __$PassDefCopyWithImpl<$Res>
    implements _$PassDefCopyWith<$Res> {
  __$PassDefCopyWithImpl(this._self, this._then);

  final _PassDef _self;
  final $Res Function(_PassDef) _then;

/// Create a copy of PassDef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tiers = null,Object? seasons = null,}) {
  return _then(_PassDef(
tiers: null == tiers ? _self._tiers : tiers // ignore: cast_nullable_to_non_nullable
as List<PassTier>,seasons: null == seasons ? _self._seasons : seasons // ignore: cast_nullable_to_non_nullable
as Map<int, PassSeason>,
  ));
}


}


/// @nodoc
mixin _$PassTier {

 int get tier; List<Grant> get free; List<Grant> get paid;
/// Create a copy of PassTier
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PassTierCopyWith<PassTier> get copyWith => _$PassTierCopyWithImpl<PassTier>(this as PassTier, _$identity);

  /// Serializes this PassTier to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PassTier;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PassTier&&(identical(other.tier, _this.tier) || other.tier == _this.tier)&&const DeepCollectionEquality().equals(other.free, _this.free)&&const DeepCollectionEquality().equals(other.paid, _this.paid));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PassTier;
  return Object.hash(runtimeType,_this.tier,const DeepCollectionEquality().hash(_this.free),const DeepCollectionEquality().hash(_this.paid));
}

@override
String toString() {
  final _this = this as PassTier;
  return 'PassTier(tier: ${_this.tier}, free: ${_this.free}, paid: ${_this.paid})';
}


}

/// @nodoc
abstract mixin class $PassTierCopyWith<$Res>  {
  factory $PassTierCopyWith(PassTier value, $Res Function(PassTier) _then) = _$PassTierCopyWithImpl;
@useResult
$Res call({
 int tier, List<Grant> free, List<Grant> paid
});




}
/// @nodoc
class _$PassTierCopyWithImpl<$Res>
    implements $PassTierCopyWith<$Res> {
  _$PassTierCopyWithImpl(this._self, this._then);

  final PassTier _self;
  final $Res Function(PassTier) _then;

/// Create a copy of PassTier
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tier = null,Object? free = null,Object? paid = null,}) {
  return _then(PassTier(
tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as int,free: null == free ? _self.free : free // ignore: cast_nullable_to_non_nullable
as List<Grant>,paid: null == paid ? _self.paid : paid // ignore: cast_nullable_to_non_nullable
as List<Grant>,
  ));
}

}


/// Adds pattern-matching-related methods to [PassTier].
extension PassTierPatterns on PassTier {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PassTier value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PassTier() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PassTier value)  $default,){
final _that = this;
switch (_that) {
case _PassTier():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PassTier value)?  $default,){
final _that = this;
switch (_that) {
case _PassTier() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int tier,  List<Grant> free,  List<Grant> paid)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PassTier() when $default != null:
return $default(_that.tier,_that.free,_that.paid);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int tier,  List<Grant> free,  List<Grant> paid)  $default,) {final _that = this;
switch (_that) {
case _PassTier():
return $default(_that.tier,_that.free,_that.paid);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int tier,  List<Grant> free,  List<Grant> paid)?  $default,) {final _that = this;
switch (_that) {
case _PassTier() when $default != null:
return $default(_that.tier,_that.free,_that.paid);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PassTier implements PassTier {
  const _PassTier({required this.tier, required  List<Grant> free, required  List<Grant> paid}): _free = free,_paid = paid;
  factory _PassTier.fromJson(Map<String, dynamic> json) => _$PassTierFromJson(json);

@override final  int tier;
 final  List<Grant> _free;
@override List<Grant> get free {
  if (_free is EqualUnmodifiableListView) return _free;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_free);
}

 final  List<Grant> _paid;
@override List<Grant> get paid {
  if (_paid is EqualUnmodifiableListView) return _paid;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_paid);
}


/// Create a copy of PassTier
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PassTierCopyWith<_PassTier> get copyWith => __$PassTierCopyWithImpl<_PassTier>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PassTierToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PassTier&&(identical(other.tier, tier) || other.tier == tier)&&const DeepCollectionEquality().equals(other.free, _free)&&const DeepCollectionEquality().equals(other.paid, _paid));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,tier,const DeepCollectionEquality().hash(_free),const DeepCollectionEquality().hash(_paid));
}

@override
String toString() {
    return 'PassTier(tier: $tier, free: $free, paid: $paid)';
}


}

/// @nodoc
abstract mixin class _$PassTierCopyWith<$Res> implements $PassTierCopyWith<$Res> {
  factory _$PassTierCopyWith(_PassTier value, $Res Function(_PassTier) _then) = __$PassTierCopyWithImpl;
@override @useResult
$Res call({
 int tier, List<Grant> free, List<Grant> paid
});




}
/// @nodoc
class __$PassTierCopyWithImpl<$Res>
    implements _$PassTierCopyWith<$Res> {
  __$PassTierCopyWithImpl(this._self, this._then);

  final _PassTier _self;
  final $Res Function(_PassTier) _then;

/// Create a copy of PassTier
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tier = null,Object? free = null,Object? paid = null,}) {
  return _then(_PassTier(
tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as int,free: null == free ? _self._free : free // ignore: cast_nullable_to_non_nullable
as List<Grant>,paid: null == paid ? _self._paid : paid // ignore: cast_nullable_to_non_nullable
as List<Grant>,
  ));
}


}


/// @nodoc
mixin _$PassSeason {

 String get unit; String get skin; String get frame; String get effect; int get days; String get start; String get music;
/// Create a copy of PassSeason
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PassSeasonCopyWith<PassSeason> get copyWith => _$PassSeasonCopyWithImpl<PassSeason>(this as PassSeason, _$identity);

  /// Serializes this PassSeason to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PassSeason;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PassSeason&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.skin, _this.skin) || other.skin == _this.skin)&&(identical(other.frame, _this.frame) || other.frame == _this.frame)&&(identical(other.effect, _this.effect) || other.effect == _this.effect)&&(identical(other.days, _this.days) || other.days == _this.days)&&(identical(other.start, _this.start) || other.start == _this.start)&&(identical(other.music, _this.music) || other.music == _this.music));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PassSeason;
  return Object.hash(runtimeType,_this.unit,_this.skin,_this.frame,_this.effect,_this.days,_this.start,_this.music);
}

@override
String toString() {
  final _this = this as PassSeason;
  return 'PassSeason(unit: ${_this.unit}, skin: ${_this.skin}, frame: ${_this.frame}, effect: ${_this.effect}, days: ${_this.days}, start: ${_this.start}, music: ${_this.music})';
}


}

/// @nodoc
abstract mixin class $PassSeasonCopyWith<$Res>  {
  factory $PassSeasonCopyWith(PassSeason value, $Res Function(PassSeason) _then) = _$PassSeasonCopyWithImpl;
@useResult
$Res call({
 String unit, String skin, String frame, String effect, int days, String start, String music
});




}
/// @nodoc
class _$PassSeasonCopyWithImpl<$Res>
    implements $PassSeasonCopyWith<$Res> {
  _$PassSeasonCopyWithImpl(this._self, this._then);

  final PassSeason _self;
  final $Res Function(PassSeason) _then;

/// Create a copy of PassSeason
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? unit = null,Object? skin = null,Object? frame = null,Object? effect = null,Object? days = null,Object? start = null,Object? music = null,}) {
  return _then(PassSeason(
unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,skin: null == skin ? _self.skin : skin // ignore: cast_nullable_to_non_nullable
as String,frame: null == frame ? _self.frame : frame // ignore: cast_nullable_to_non_nullable
as String,effect: null == effect ? _self.effect : effect // ignore: cast_nullable_to_non_nullable
as String,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int,start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as String,music: null == music ? _self.music : music // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PassSeason].
extension PassSeasonPatterns on PassSeason {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PassSeason value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PassSeason() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PassSeason value)  $default,){
final _that = this;
switch (_that) {
case _PassSeason():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PassSeason value)?  $default,){
final _that = this;
switch (_that) {
case _PassSeason() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String unit,  String skin,  String frame,  String effect,  int days,  String start,  String music)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PassSeason() when $default != null:
return $default(_that.unit,_that.skin,_that.frame,_that.effect,_that.days,_that.start,_that.music);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String unit,  String skin,  String frame,  String effect,  int days,  String start,  String music)  $default,) {final _that = this;
switch (_that) {
case _PassSeason():
return $default(_that.unit,_that.skin,_that.frame,_that.effect,_that.days,_that.start,_that.music);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String unit,  String skin,  String frame,  String effect,  int days,  String start,  String music)?  $default,) {final _that = this;
switch (_that) {
case _PassSeason() when $default != null:
return $default(_that.unit,_that.skin,_that.frame,_that.effect,_that.days,_that.start,_that.music);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PassSeason implements PassSeason {
  const _PassSeason({required this.unit, required this.skin, required this.frame, required this.effect, required this.days, required this.start, required this.music});
  factory _PassSeason.fromJson(Map<String, dynamic> json) => _$PassSeasonFromJson(json);

@override final  String unit;
@override final  String skin;
@override final  String frame;
@override final  String effect;
@override final  int days;
@override final  String start;
@override final  String music;

/// Create a copy of PassSeason
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PassSeasonCopyWith<_PassSeason> get copyWith => __$PassSeasonCopyWithImpl<_PassSeason>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PassSeasonToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PassSeason&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.skin, skin) || other.skin == skin)&&(identical(other.frame, frame) || other.frame == frame)&&(identical(other.effect, effect) || other.effect == effect)&&(identical(other.days, days) || other.days == days)&&(identical(other.start, start) || other.start == start)&&(identical(other.music, music) || other.music == music));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,unit,skin,frame,effect,days,start,music);
}

@override
String toString() {
    return 'PassSeason(unit: $unit, skin: $skin, frame: $frame, effect: $effect, days: $days, start: $start, music: $music)';
}


}

/// @nodoc
abstract mixin class _$PassSeasonCopyWith<$Res> implements $PassSeasonCopyWith<$Res> {
  factory _$PassSeasonCopyWith(_PassSeason value, $Res Function(_PassSeason) _then) = __$PassSeasonCopyWithImpl;
@override @useResult
$Res call({
 String unit, String skin, String frame, String effect, int days, String start, String music
});




}
/// @nodoc
class __$PassSeasonCopyWithImpl<$Res>
    implements _$PassSeasonCopyWith<$Res> {
  __$PassSeasonCopyWithImpl(this._self, this._then);

  final _PassSeason _self;
  final $Res Function(_PassSeason) _then;

/// Create a copy of PassSeason
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? unit = null,Object? skin = null,Object? frame = null,Object? effect = null,Object? days = null,Object? start = null,Object? music = null,}) {
  return _then(_PassSeason(
unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,skin: null == skin ? _self.skin : skin // ignore: cast_nullable_to_non_nullable
as String,frame: null == frame ? _self.frame : frame // ignore: cast_nullable_to_non_nullable
as String,effect: null == effect ? _self.effect : effect // ignore: cast_nullable_to_non_nullable
as String,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int,start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as String,music: null == music ? _self.music : music // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ShopFile {

@JsonKey(name: r'$schema') String get schema; String get dataVersion; String get source; List<Product> get products; Map<String, SkinDef> get skins; AdRules get ads;
/// Create a copy of ShopFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShopFileCopyWith<ShopFile> get copyWith => _$ShopFileCopyWithImpl<ShopFile>(this as ShopFile, _$identity);

  /// Serializes this ShopFile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ShopFile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShopFile&&(identical(other.schema, _this.schema) || other.schema == _this.schema)&&(identical(other.dataVersion, _this.dataVersion) || other.dataVersion == _this.dataVersion)&&(identical(other.source, _this.source) || other.source == _this.source)&&const DeepCollectionEquality().equals(other.products, _this.products)&&const DeepCollectionEquality().equals(other.skins, _this.skins)&&(identical(other.ads, _this.ads) || other.ads == _this.ads));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ShopFile;
  return Object.hash(runtimeType,_this.schema,_this.dataVersion,_this.source,const DeepCollectionEquality().hash(_this.products),const DeepCollectionEquality().hash(_this.skins),_this.ads);
}

@override
String toString() {
  final _this = this as ShopFile;
  return 'ShopFile(schema: ${_this.schema}, dataVersion: ${_this.dataVersion}, source: ${_this.source}, products: ${_this.products}, skins: ${_this.skins}, ads: ${_this.ads})';
}


}

/// @nodoc
abstract mixin class $ShopFileCopyWith<$Res>  {
  factory $ShopFileCopyWith(ShopFile value, $Res Function(ShopFile) _then) = _$ShopFileCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: r'$schema') String schema, String dataVersion, String source, List<Product> products, Map<String, SkinDef> skins, AdRules ads
});


$AdRulesCopyWith<$Res> get ads;

}
/// @nodoc
class _$ShopFileCopyWithImpl<$Res>
    implements $ShopFileCopyWith<$Res> {
  _$ShopFileCopyWithImpl(this._self, this._then);

  final ShopFile _self;
  final $Res Function(ShopFile) _then;

/// Create a copy of ShopFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schema = null,Object? dataVersion = null,Object? source = null,Object? products = null,Object? skins = null,Object? ads = null,}) {
  return _then(ShopFile(
schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,dataVersion: null == dataVersion ? _self.dataVersion : dataVersion // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,products: null == products ? _self.products : products // ignore: cast_nullable_to_non_nullable
as List<Product>,skins: null == skins ? _self.skins : skins // ignore: cast_nullable_to_non_nullable
as Map<String, SkinDef>,ads: null == ads ? _self.ads : ads // ignore: cast_nullable_to_non_nullable
as AdRules,
  ));
}
/// Create a copy of ShopFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AdRulesCopyWith<$Res> get ads {
  
  return $AdRulesCopyWith<$Res>(_self.ads, (value) {
    return _then(_self.copyWith(ads: value));
  });
}
}


/// Adds pattern-matching-related methods to [ShopFile].
extension ShopFilePatterns on ShopFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShopFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShopFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShopFile value)  $default,){
final _that = this;
switch (_that) {
case _ShopFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShopFile value)?  $default,){
final _that = this;
switch (_that) {
case _ShopFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  List<Product> products,  Map<String, SkinDef> skins,  AdRules ads)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShopFile() when $default != null:
return $default(_that.schema,_that.dataVersion,_that.source,_that.products,_that.skins,_that.ads);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  List<Product> products,  Map<String, SkinDef> skins,  AdRules ads)  $default,) {final _that = this;
switch (_that) {
case _ShopFile():
return $default(_that.schema,_that.dataVersion,_that.source,_that.products,_that.skins,_that.ads);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  List<Product> products,  Map<String, SkinDef> skins,  AdRules ads)?  $default,) {final _that = this;
switch (_that) {
case _ShopFile() when $default != null:
return $default(_that.schema,_that.dataVersion,_that.source,_that.products,_that.skins,_that.ads);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShopFile implements ShopFile {
  const _ShopFile({@JsonKey(name: r'$schema') required this.schema, required this.dataVersion, required this.source, required  List<Product> products, required  Map<String, SkinDef> skins, required this.ads}): _products = products,_skins = skins;
  factory _ShopFile.fromJson(Map<String, dynamic> json) => _$ShopFileFromJson(json);

@override@JsonKey(name: r'$schema') final  String schema;
@override final  String dataVersion;
@override final  String source;
 final  List<Product> _products;
@override List<Product> get products {
  if (_products is EqualUnmodifiableListView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_products);
}

 final  Map<String, SkinDef> _skins;
@override Map<String, SkinDef> get skins {
  if (_skins is EqualUnmodifiableMapView) return _skins;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_skins);
}

@override final  AdRules ads;

/// Create a copy of ShopFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShopFileCopyWith<_ShopFile> get copyWith => __$ShopFileCopyWithImpl<_ShopFile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShopFileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShopFile&&(identical(other.schema, schema) || other.schema == schema)&&(identical(other.dataVersion, dataVersion) || other.dataVersion == dataVersion)&&(identical(other.source, source) || other.source == source)&&const DeepCollectionEquality().equals(other.products, _products)&&const DeepCollectionEquality().equals(other.skins, _skins)&&(identical(other.ads, ads) || other.ads == ads));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,schema,dataVersion,source,const DeepCollectionEquality().hash(_products),const DeepCollectionEquality().hash(_skins),ads);
}

@override
String toString() {
    return 'ShopFile(schema: $schema, dataVersion: $dataVersion, source: $source, products: $products, skins: $skins, ads: $ads)';
}


}

/// @nodoc
abstract mixin class _$ShopFileCopyWith<$Res> implements $ShopFileCopyWith<$Res> {
  factory _$ShopFileCopyWith(_ShopFile value, $Res Function(_ShopFile) _then) = __$ShopFileCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: r'$schema') String schema, String dataVersion, String source, List<Product> products, Map<String, SkinDef> skins, AdRules ads
});


@override $AdRulesCopyWith<$Res> get ads;

}
/// @nodoc
class __$ShopFileCopyWithImpl<$Res>
    implements _$ShopFileCopyWith<$Res> {
  __$ShopFileCopyWithImpl(this._self, this._then);

  final _ShopFile _self;
  final $Res Function(_ShopFile) _then;

/// Create a copy of ShopFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schema = null,Object? dataVersion = null,Object? source = null,Object? products = null,Object? skins = null,Object? ads = null,}) {
  return _then(_ShopFile(
schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,dataVersion: null == dataVersion ? _self.dataVersion : dataVersion // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,products: null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<Product>,skins: null == skins ? _self._skins : skins // ignore: cast_nullable_to_non_nullable
as Map<String, SkinDef>,ads: null == ads ? _self.ads : ads // ignore: cast_nullable_to_non_nullable
as AdRules,
  ));
}

/// Create a copy of ShopFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AdRulesCopyWith<$Res> get ads {
  
  return $AdRulesCopyWith<$Res>(_self.ads, (value) {
    return _then(_self.copyWith(ads: value));
  });
}
}


/// @nodoc
mixin _$Product {

 String get id; String get type; double get usd; List<Grant> get grants; int? get windowH; bool? get once; String? get regionSwitch;/// Ichor price when the product can also be bought with Ichor.
 int? get ichor;
/// Create a copy of Product
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductCopyWith<Product> get copyWith => _$ProductCopyWithImpl<Product>(this as Product, _$identity);

  /// Serializes this Product to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Product;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Product&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.usd, _this.usd) || other.usd == _this.usd)&&const DeepCollectionEquality().equals(other.grants, _this.grants)&&(identical(other.windowH, _this.windowH) || other.windowH == _this.windowH)&&(identical(other.once, _this.once) || other.once == _this.once)&&(identical(other.regionSwitch, _this.regionSwitch) || other.regionSwitch == _this.regionSwitch)&&(identical(other.ichor, _this.ichor) || other.ichor == _this.ichor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Product;
  return Object.hash(runtimeType,_this.id,_this.type,_this.usd,const DeepCollectionEquality().hash(_this.grants),_this.windowH,_this.once,_this.regionSwitch,_this.ichor);
}

@override
String toString() {
  final _this = this as Product;
  return 'Product(id: ${_this.id}, type: ${_this.type}, usd: ${_this.usd}, grants: ${_this.grants}, windowH: ${_this.windowH}, once: ${_this.once}, regionSwitch: ${_this.regionSwitch}, ichor: ${_this.ichor})';
}


}

/// @nodoc
abstract mixin class $ProductCopyWith<$Res>  {
  factory $ProductCopyWith(Product value, $Res Function(Product) _then) = _$ProductCopyWithImpl;
@useResult
$Res call({
 String id, String type, double usd, List<Grant> grants, int? windowH, bool? once, String? regionSwitch, int? ichor
});




}
/// @nodoc
class _$ProductCopyWithImpl<$Res>
    implements $ProductCopyWith<$Res> {
  _$ProductCopyWithImpl(this._self, this._then);

  final Product _self;
  final $Res Function(Product) _then;

/// Create a copy of Product
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? usd = null,Object? grants = null,Object? windowH = freezed,Object? once = freezed,Object? regionSwitch = freezed,Object? ichor = freezed,}) {
  return _then(Product(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,usd: null == usd ? _self.usd : usd // ignore: cast_nullable_to_non_nullable
as double,grants: null == grants ? _self.grants : grants // ignore: cast_nullable_to_non_nullable
as List<Grant>,windowH: freezed == windowH ? _self.windowH : windowH // ignore: cast_nullable_to_non_nullable
as int?,once: freezed == once ? _self.once : once // ignore: cast_nullable_to_non_nullable
as bool?,regionSwitch: freezed == regionSwitch ? _self.regionSwitch : regionSwitch // ignore: cast_nullable_to_non_nullable
as String?,ichor: freezed == ichor ? _self.ichor : ichor // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [Product].
extension ProductPatterns on Product {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Product value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Product() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Product value)  $default,){
final _that = this;
switch (_that) {
case _Product():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Product value)?  $default,){
final _that = this;
switch (_that) {
case _Product() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String type,  double usd,  List<Grant> grants,  int? windowH,  bool? once,  String? regionSwitch,  int? ichor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Product() when $default != null:
return $default(_that.id,_that.type,_that.usd,_that.grants,_that.windowH,_that.once,_that.regionSwitch,_that.ichor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String type,  double usd,  List<Grant> grants,  int? windowH,  bool? once,  String? regionSwitch,  int? ichor)  $default,) {final _that = this;
switch (_that) {
case _Product():
return $default(_that.id,_that.type,_that.usd,_that.grants,_that.windowH,_that.once,_that.regionSwitch,_that.ichor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String type,  double usd,  List<Grant> grants,  int? windowH,  bool? once,  String? regionSwitch,  int? ichor)?  $default,) {final _that = this;
switch (_that) {
case _Product() when $default != null:
return $default(_that.id,_that.type,_that.usd,_that.grants,_that.windowH,_that.once,_that.regionSwitch,_that.ichor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Product implements Product {
  const _Product({required this.id, required this.type, required this.usd, required  List<Grant> grants, this.windowH, this.once, this.regionSwitch, this.ichor}): _grants = grants;
  factory _Product.fromJson(Map<String, dynamic> json) => _$ProductFromJson(json);

@override final  String id;
@override final  String type;
@override final  double usd;
 final  List<Grant> _grants;
@override List<Grant> get grants {
  if (_grants is EqualUnmodifiableListView) return _grants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_grants);
}

@override final  int? windowH;
@override final  bool? once;
@override final  String? regionSwitch;
/// Ichor price when the product can also be bought with Ichor.
@override final  int? ichor;

/// Create a copy of Product
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductCopyWith<_Product> get copyWith => __$ProductCopyWithImpl<_Product>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Product&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.usd, usd) || other.usd == usd)&&const DeepCollectionEquality().equals(other.grants, _grants)&&(identical(other.windowH, windowH) || other.windowH == windowH)&&(identical(other.once, once) || other.once == once)&&(identical(other.regionSwitch, regionSwitch) || other.regionSwitch == regionSwitch)&&(identical(other.ichor, ichor) || other.ichor == ichor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,type,usd,const DeepCollectionEquality().hash(_grants),windowH,once,regionSwitch,ichor);
}

@override
String toString() {
    return 'Product(id: $id, type: $type, usd: $usd, grants: $grants, windowH: $windowH, once: $once, regionSwitch: $regionSwitch, ichor: $ichor)';
}


}

/// @nodoc
abstract mixin class _$ProductCopyWith<$Res> implements $ProductCopyWith<$Res> {
  factory _$ProductCopyWith(_Product value, $Res Function(_Product) _then) = __$ProductCopyWithImpl;
@override @useResult
$Res call({
 String id, String type, double usd, List<Grant> grants, int? windowH, bool? once, String? regionSwitch, int? ichor
});




}
/// @nodoc
class __$ProductCopyWithImpl<$Res>
    implements _$ProductCopyWith<$Res> {
  __$ProductCopyWithImpl(this._self, this._then);

  final _Product _self;
  final $Res Function(_Product) _then;

/// Create a copy of Product
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? usd = null,Object? grants = null,Object? windowH = freezed,Object? once = freezed,Object? regionSwitch = freezed,Object? ichor = freezed,}) {
  return _then(_Product(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,usd: null == usd ? _self.usd : usd // ignore: cast_nullable_to_non_nullable
as double,grants: null == grants ? _self._grants : grants // ignore: cast_nullable_to_non_nullable
as List<Grant>,windowH: freezed == windowH ? _self.windowH : windowH // ignore: cast_nullable_to_non_nullable
as int?,once: freezed == once ? _self.once : once // ignore: cast_nullable_to_non_nullable
as bool?,regionSwitch: freezed == regionSwitch ? _self.regionSwitch : regionSwitch // ignore: cast_nullable_to_non_nullable
as String?,ichor: freezed == ichor ? _self.ichor : ichor // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$SkinDef {

 String get unit; String get fxColour; String get vfxSet; String? get source;
/// Create a copy of SkinDef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SkinDefCopyWith<SkinDef> get copyWith => _$SkinDefCopyWithImpl<SkinDef>(this as SkinDef, _$identity);

  /// Serializes this SkinDef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SkinDef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SkinDef&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.fxColour, _this.fxColour) || other.fxColour == _this.fxColour)&&(identical(other.vfxSet, _this.vfxSet) || other.vfxSet == _this.vfxSet)&&(identical(other.source, _this.source) || other.source == _this.source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SkinDef;
  return Object.hash(runtimeType,_this.unit,_this.fxColour,_this.vfxSet,_this.source);
}

@override
String toString() {
  final _this = this as SkinDef;
  return 'SkinDef(unit: ${_this.unit}, fxColour: ${_this.fxColour}, vfxSet: ${_this.vfxSet}, source: ${_this.source})';
}


}

/// @nodoc
abstract mixin class $SkinDefCopyWith<$Res>  {
  factory $SkinDefCopyWith(SkinDef value, $Res Function(SkinDef) _then) = _$SkinDefCopyWithImpl;
@useResult
$Res call({
 String unit, String fxColour, String vfxSet, String? source
});




}
/// @nodoc
class _$SkinDefCopyWithImpl<$Res>
    implements $SkinDefCopyWith<$Res> {
  _$SkinDefCopyWithImpl(this._self, this._then);

  final SkinDef _self;
  final $Res Function(SkinDef) _then;

/// Create a copy of SkinDef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? unit = null,Object? fxColour = null,Object? vfxSet = null,Object? source = freezed,}) {
  return _then(SkinDef(
unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,fxColour: null == fxColour ? _self.fxColour : fxColour // ignore: cast_nullable_to_non_nullable
as String,vfxSet: null == vfxSet ? _self.vfxSet : vfxSet // ignore: cast_nullable_to_non_nullable
as String,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SkinDef].
extension SkinDefPatterns on SkinDef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SkinDef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SkinDef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SkinDef value)  $default,){
final _that = this;
switch (_that) {
case _SkinDef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SkinDef value)?  $default,){
final _that = this;
switch (_that) {
case _SkinDef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String unit,  String fxColour,  String vfxSet,  String? source)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SkinDef() when $default != null:
return $default(_that.unit,_that.fxColour,_that.vfxSet,_that.source);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String unit,  String fxColour,  String vfxSet,  String? source)  $default,) {final _that = this;
switch (_that) {
case _SkinDef():
return $default(_that.unit,_that.fxColour,_that.vfxSet,_that.source);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String unit,  String fxColour,  String vfxSet,  String? source)?  $default,) {final _that = this;
switch (_that) {
case _SkinDef() when $default != null:
return $default(_that.unit,_that.fxColour,_that.vfxSet,_that.source);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SkinDef implements SkinDef {
  const _SkinDef({required this.unit, required this.fxColour, required this.vfxSet, this.source});
  factory _SkinDef.fromJson(Map<String, dynamic> json) => _$SkinDefFromJson(json);

@override final  String unit;
@override final  String fxColour;
@override final  String vfxSet;
@override final  String? source;

/// Create a copy of SkinDef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SkinDefCopyWith<_SkinDef> get copyWith => __$SkinDefCopyWithImpl<_SkinDef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SkinDefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SkinDef&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.fxColour, fxColour) || other.fxColour == fxColour)&&(identical(other.vfxSet, vfxSet) || other.vfxSet == vfxSet)&&(identical(other.source, source) || other.source == source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,unit,fxColour,vfxSet,source);
}

@override
String toString() {
    return 'SkinDef(unit: $unit, fxColour: $fxColour, vfxSet: $vfxSet, source: $source)';
}


}

/// @nodoc
abstract mixin class _$SkinDefCopyWith<$Res> implements $SkinDefCopyWith<$Res> {
  factory _$SkinDefCopyWith(_SkinDef value, $Res Function(_SkinDef) _then) = __$SkinDefCopyWithImpl;
@override @useResult
$Res call({
 String unit, String fxColour, String vfxSet, String? source
});




}
/// @nodoc
class __$SkinDefCopyWithImpl<$Res>
    implements _$SkinDefCopyWith<$Res> {
  __$SkinDefCopyWithImpl(this._self, this._then);

  final _SkinDef _self;
  final $Res Function(_SkinDef) _then;

/// Create a copy of SkinDef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? unit = null,Object? fxColour = null,Object? vfxSet = null,Object? source = freezed,}) {
  return _then(_SkinDef(
unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,fxColour: null == fxColour ? _self.fxColour : fxColour // ignore: cast_nullable_to_non_nullable
as String,vfxSet: null == vfxSet ? _self.vfxSet : vfxSet // ignore: cast_nullable_to_non_nullable
as String,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AdRules {

 Map<String, AdPlacement> get placements; bool get noInterstitials; bool get noBanners; UnlockRule get unlock;
/// Create a copy of AdRules
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdRulesCopyWith<AdRules> get copyWith => _$AdRulesCopyWithImpl<AdRules>(this as AdRules, _$identity);

  /// Serializes this AdRules to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AdRules;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdRules&&const DeepCollectionEquality().equals(other.placements, _this.placements)&&(identical(other.noInterstitials, _this.noInterstitials) || other.noInterstitials == _this.noInterstitials)&&(identical(other.noBanners, _this.noBanners) || other.noBanners == _this.noBanners)&&(identical(other.unlock, _this.unlock) || other.unlock == _this.unlock));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AdRules;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.placements),_this.noInterstitials,_this.noBanners,_this.unlock);
}

@override
String toString() {
  final _this = this as AdRules;
  return 'AdRules(placements: ${_this.placements}, noInterstitials: ${_this.noInterstitials}, noBanners: ${_this.noBanners}, unlock: ${_this.unlock})';
}


}

/// @nodoc
abstract mixin class $AdRulesCopyWith<$Res>  {
  factory $AdRulesCopyWith(AdRules value, $Res Function(AdRules) _then) = _$AdRulesCopyWithImpl;
@useResult
$Res call({
 Map<String, AdPlacement> placements, bool noInterstitials, bool noBanners, UnlockRule unlock
});




}
/// @nodoc
class _$AdRulesCopyWithImpl<$Res>
    implements $AdRulesCopyWith<$Res> {
  _$AdRulesCopyWithImpl(this._self, this._then);

  final AdRules _self;
  final $Res Function(AdRules) _then;

/// Create a copy of AdRules
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? placements = null,Object? noInterstitials = null,Object? noBanners = null,Object? unlock = null,}) {
  return _then(AdRules(
placements: null == placements ? _self.placements : placements // ignore: cast_nullable_to_non_nullable
as Map<String, AdPlacement>,noInterstitials: null == noInterstitials ? _self.noInterstitials : noInterstitials // ignore: cast_nullable_to_non_nullable
as bool,noBanners: null == noBanners ? _self.noBanners : noBanners // ignore: cast_nullable_to_non_nullable
as bool,unlock: null == unlock ? _self.unlock : unlock // ignore: cast_nullable_to_non_nullable
as UnlockRule,
  ));
}

}


/// Adds pattern-matching-related methods to [AdRules].
extension AdRulesPatterns on AdRules {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdRules value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdRules() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdRules value)  $default,){
final _that = this;
switch (_that) {
case _AdRules():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdRules value)?  $default,){
final _that = this;
switch (_that) {
case _AdRules() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, AdPlacement> placements,  bool noInterstitials,  bool noBanners,  UnlockRule unlock)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdRules() when $default != null:
return $default(_that.placements,_that.noInterstitials,_that.noBanners,_that.unlock);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, AdPlacement> placements,  bool noInterstitials,  bool noBanners,  UnlockRule unlock)  $default,) {final _that = this;
switch (_that) {
case _AdRules():
return $default(_that.placements,_that.noInterstitials,_that.noBanners,_that.unlock);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, AdPlacement> placements,  bool noInterstitials,  bool noBanners,  UnlockRule unlock)?  $default,) {final _that = this;
switch (_that) {
case _AdRules() when $default != null:
return $default(_that.placements,_that.noInterstitials,_that.noBanners,_that.unlock);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AdRules implements AdRules {
  const _AdRules({required  Map<String, AdPlacement> placements, required this.noInterstitials, required this.noBanners, required this.unlock}): _placements = placements;
  factory _AdRules.fromJson(Map<String, dynamic> json) => _$AdRulesFromJson(json);

 final  Map<String, AdPlacement> _placements;
@override Map<String, AdPlacement> get placements {
  if (_placements is EqualUnmodifiableMapView) return _placements;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_placements);
}

@override final  bool noInterstitials;
@override final  bool noBanners;
@override final  UnlockRule unlock;

/// Create a copy of AdRules
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdRulesCopyWith<_AdRules> get copyWith => __$AdRulesCopyWithImpl<_AdRules>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdRulesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdRules&&const DeepCollectionEquality().equals(other.placements, _placements)&&(identical(other.noInterstitials, noInterstitials) || other.noInterstitials == noInterstitials)&&(identical(other.noBanners, noBanners) || other.noBanners == noBanners)&&(identical(other.unlock, unlock) || other.unlock == unlock));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_placements),noInterstitials,noBanners,unlock);
}

@override
String toString() {
    return 'AdRules(placements: $placements, noInterstitials: $noInterstitials, noBanners: $noBanners, unlock: $unlock)';
}


}

/// @nodoc
abstract mixin class _$AdRulesCopyWith<$Res> implements $AdRulesCopyWith<$Res> {
  factory _$AdRulesCopyWith(_AdRules value, $Res Function(_AdRules) _then) = __$AdRulesCopyWithImpl;
@override @useResult
$Res call({
 Map<String, AdPlacement> placements, bool noInterstitials, bool noBanners, UnlockRule unlock
});




}
/// @nodoc
class __$AdRulesCopyWithImpl<$Res>
    implements _$AdRulesCopyWith<$Res> {
  __$AdRulesCopyWithImpl(this._self, this._then);

  final _AdRules _self;
  final $Res Function(_AdRules) _then;

/// Create a copy of AdRules
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? placements = null,Object? noInterstitials = null,Object? noBanners = null,Object? unlock = null,}) {
  return _then(_AdRules(
placements: null == placements ? _self._placements : placements // ignore: cast_nullable_to_non_nullable
as Map<String, AdPlacement>,noInterstitials: null == noInterstitials ? _self.noInterstitials : noInterstitials // ignore: cast_nullable_to_non_nullable
as bool,noBanners: null == noBanners ? _self.noBanners : noBanners // ignore: cast_nullable_to_non_nullable
as bool,unlock: null == unlock ? _self.unlock : unlock // ignore: cast_nullable_to_non_nullable
as UnlockRule,
  ));
}


}


/// @nodoc
mixin _$AdPlacement {

 int? get perDay; int? get perDayPerLine; num? get minutes; num? get minutesOfBestWave; String? get per; String get adFree; String? get noFill;
/// Create a copy of AdPlacement
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdPlacementCopyWith<AdPlacement> get copyWith => _$AdPlacementCopyWithImpl<AdPlacement>(this as AdPlacement, _$identity);

  /// Serializes this AdPlacement to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AdPlacement;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdPlacement&&(identical(other.perDay, _this.perDay) || other.perDay == _this.perDay)&&(identical(other.perDayPerLine, _this.perDayPerLine) || other.perDayPerLine == _this.perDayPerLine)&&(identical(other.minutes, _this.minutes) || other.minutes == _this.minutes)&&(identical(other.minutesOfBestWave, _this.minutesOfBestWave) || other.minutesOfBestWave == _this.minutesOfBestWave)&&(identical(other.per, _this.per) || other.per == _this.per)&&(identical(other.adFree, _this.adFree) || other.adFree == _this.adFree)&&(identical(other.noFill, _this.noFill) || other.noFill == _this.noFill));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AdPlacement;
  return Object.hash(runtimeType,_this.perDay,_this.perDayPerLine,_this.minutes,_this.minutesOfBestWave,_this.per,_this.adFree,_this.noFill);
}

@override
String toString() {
  final _this = this as AdPlacement;
  return 'AdPlacement(perDay: ${_this.perDay}, perDayPerLine: ${_this.perDayPerLine}, minutes: ${_this.minutes}, minutesOfBestWave: ${_this.minutesOfBestWave}, per: ${_this.per}, adFree: ${_this.adFree}, noFill: ${_this.noFill})';
}


}

/// @nodoc
abstract mixin class $AdPlacementCopyWith<$Res>  {
  factory $AdPlacementCopyWith(AdPlacement value, $Res Function(AdPlacement) _then) = _$AdPlacementCopyWithImpl;
@useResult
$Res call({
 int? perDay, int? perDayPerLine, num? minutes, num? minutesOfBestWave, String? per, String adFree, String? noFill
});




}
/// @nodoc
class _$AdPlacementCopyWithImpl<$Res>
    implements $AdPlacementCopyWith<$Res> {
  _$AdPlacementCopyWithImpl(this._self, this._then);

  final AdPlacement _self;
  final $Res Function(AdPlacement) _then;

/// Create a copy of AdPlacement
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? perDay = freezed,Object? perDayPerLine = freezed,Object? minutes = freezed,Object? minutesOfBestWave = freezed,Object? per = freezed,Object? adFree = null,Object? noFill = freezed,}) {
  return _then(AdPlacement(
perDay: freezed == perDay ? _self.perDay : perDay // ignore: cast_nullable_to_non_nullable
as int?,perDayPerLine: freezed == perDayPerLine ? _self.perDayPerLine : perDayPerLine // ignore: cast_nullable_to_non_nullable
as int?,minutes: freezed == minutes ? _self.minutes : minutes // ignore: cast_nullable_to_non_nullable
as num?,minutesOfBestWave: freezed == minutesOfBestWave ? _self.minutesOfBestWave : minutesOfBestWave // ignore: cast_nullable_to_non_nullable
as num?,per: freezed == per ? _self.per : per // ignore: cast_nullable_to_non_nullable
as String?,adFree: null == adFree ? _self.adFree : adFree // ignore: cast_nullable_to_non_nullable
as String,noFill: freezed == noFill ? _self.noFill : noFill // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AdPlacement].
extension AdPlacementPatterns on AdPlacement {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdPlacement value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdPlacement() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdPlacement value)  $default,){
final _that = this;
switch (_that) {
case _AdPlacement():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdPlacement value)?  $default,){
final _that = this;
switch (_that) {
case _AdPlacement() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? perDay,  int? perDayPerLine,  num? minutes,  num? minutesOfBestWave,  String? per,  String adFree,  String? noFill)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdPlacement() when $default != null:
return $default(_that.perDay,_that.perDayPerLine,_that.minutes,_that.minutesOfBestWave,_that.per,_that.adFree,_that.noFill);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? perDay,  int? perDayPerLine,  num? minutes,  num? minutesOfBestWave,  String? per,  String adFree,  String? noFill)  $default,) {final _that = this;
switch (_that) {
case _AdPlacement():
return $default(_that.perDay,_that.perDayPerLine,_that.minutes,_that.minutesOfBestWave,_that.per,_that.adFree,_that.noFill);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? perDay,  int? perDayPerLine,  num? minutes,  num? minutesOfBestWave,  String? per,  String adFree,  String? noFill)?  $default,) {final _that = this;
switch (_that) {
case _AdPlacement() when $default != null:
return $default(_that.perDay,_that.perDayPerLine,_that.minutes,_that.minutesOfBestWave,_that.per,_that.adFree,_that.noFill);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AdPlacement implements AdPlacement {
  const _AdPlacement({this.perDay, this.perDayPerLine, this.minutes, this.minutesOfBestWave, this.per, required this.adFree, this.noFill});
  factory _AdPlacement.fromJson(Map<String, dynamic> json) => _$AdPlacementFromJson(json);

@override final  int? perDay;
@override final  int? perDayPerLine;
@override final  num? minutes;
@override final  num? minutesOfBestWave;
@override final  String? per;
@override final  String adFree;
@override final  String? noFill;

/// Create a copy of AdPlacement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdPlacementCopyWith<_AdPlacement> get copyWith => __$AdPlacementCopyWithImpl<_AdPlacement>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdPlacementToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdPlacement&&(identical(other.perDay, perDay) || other.perDay == perDay)&&(identical(other.perDayPerLine, perDayPerLine) || other.perDayPerLine == perDayPerLine)&&(identical(other.minutes, minutes) || other.minutes == minutes)&&(identical(other.minutesOfBestWave, minutesOfBestWave) || other.minutesOfBestWave == minutesOfBestWave)&&(identical(other.per, per) || other.per == per)&&(identical(other.adFree, adFree) || other.adFree == adFree)&&(identical(other.noFill, noFill) || other.noFill == noFill));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,perDay,perDayPerLine,minutes,minutesOfBestWave,per,adFree,noFill);
}

@override
String toString() {
    return 'AdPlacement(perDay: $perDay, perDayPerLine: $perDayPerLine, minutes: $minutes, minutesOfBestWave: $minutesOfBestWave, per: $per, adFree: $adFree, noFill: $noFill)';
}


}

/// @nodoc
abstract mixin class _$AdPlacementCopyWith<$Res> implements $AdPlacementCopyWith<$Res> {
  factory _$AdPlacementCopyWith(_AdPlacement value, $Res Function(_AdPlacement) _then) = __$AdPlacementCopyWithImpl;
@override @useResult
$Res call({
 int? perDay, int? perDayPerLine, num? minutes, num? minutesOfBestWave, String? per, String adFree, String? noFill
});




}
/// @nodoc
class __$AdPlacementCopyWithImpl<$Res>
    implements _$AdPlacementCopyWith<$Res> {
  __$AdPlacementCopyWithImpl(this._self, this._then);

  final _AdPlacement _self;
  final $Res Function(_AdPlacement) _then;

/// Create a copy of AdPlacement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? perDay = freezed,Object? perDayPerLine = freezed,Object? minutes = freezed,Object? minutesOfBestWave = freezed,Object? per = freezed,Object? adFree = null,Object? noFill = freezed,}) {
  return _then(_AdPlacement(
perDay: freezed == perDay ? _self.perDay : perDay // ignore: cast_nullable_to_non_nullable
as int?,perDayPerLine: freezed == perDayPerLine ? _self.perDayPerLine : perDayPerLine // ignore: cast_nullable_to_non_nullable
as int?,minutes: freezed == minutes ? _self.minutes : minutes // ignore: cast_nullable_to_non_nullable
as num?,minutesOfBestWave: freezed == minutesOfBestWave ? _self.minutesOfBestWave : minutesOfBestWave // ignore: cast_nullable_to_non_nullable
as num?,per: freezed == per ? _self.per : per // ignore: cast_nullable_to_non_nullable
as String?,adFree: null == adFree ? _self.adFree : adFree // ignore: cast_nullable_to_non_nullable
as String,noFill: freezed == noFill ? _self.noFill : noFill // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$MarketFile {

@JsonKey(name: r'$schema') String get schema; String get dataVersion; String get source; String get version; String get currency; BasePass get fee; BasePass get tax; BasePass get listings; int get purchasesPerDay; int get listingHours; int get relistHoldDays; MarketPricing get pricing; MarketGates get gates; List<String> get regionBlockPaidItems; UnitReset get unitReset; List<String> get tradable;
/// Create a copy of MarketFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarketFileCopyWith<MarketFile> get copyWith => _$MarketFileCopyWithImpl<MarketFile>(this as MarketFile, _$identity);

  /// Serializes this MarketFile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MarketFile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarketFile&&(identical(other.schema, _this.schema) || other.schema == _this.schema)&&(identical(other.dataVersion, _this.dataVersion) || other.dataVersion == _this.dataVersion)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.fee, _this.fee) || other.fee == _this.fee)&&(identical(other.tax, _this.tax) || other.tax == _this.tax)&&(identical(other.listings, _this.listings) || other.listings == _this.listings)&&(identical(other.purchasesPerDay, _this.purchasesPerDay) || other.purchasesPerDay == _this.purchasesPerDay)&&(identical(other.listingHours, _this.listingHours) || other.listingHours == _this.listingHours)&&(identical(other.relistHoldDays, _this.relistHoldDays) || other.relistHoldDays == _this.relistHoldDays)&&(identical(other.pricing, _this.pricing) || other.pricing == _this.pricing)&&(identical(other.gates, _this.gates) || other.gates == _this.gates)&&const DeepCollectionEquality().equals(other.regionBlockPaidItems, _this.regionBlockPaidItems)&&(identical(other.unitReset, _this.unitReset) || other.unitReset == _this.unitReset)&&const DeepCollectionEquality().equals(other.tradable, _this.tradable));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MarketFile;
  return Object.hash(runtimeType,_this.schema,_this.dataVersion,_this.source,_this.version,_this.currency,_this.fee,_this.tax,_this.listings,_this.purchasesPerDay,_this.listingHours,_this.relistHoldDays,_this.pricing,_this.gates,const DeepCollectionEquality().hash(_this.regionBlockPaidItems),_this.unitReset,const DeepCollectionEquality().hash(_this.tradable));
}

@override
String toString() {
  final _this = this as MarketFile;
  return 'MarketFile(schema: ${_this.schema}, dataVersion: ${_this.dataVersion}, source: ${_this.source}, version: ${_this.version}, currency: ${_this.currency}, fee: ${_this.fee}, tax: ${_this.tax}, listings: ${_this.listings}, purchasesPerDay: ${_this.purchasesPerDay}, listingHours: ${_this.listingHours}, relistHoldDays: ${_this.relistHoldDays}, pricing: ${_this.pricing}, gates: ${_this.gates}, regionBlockPaidItems: ${_this.regionBlockPaidItems}, unitReset: ${_this.unitReset}, tradable: ${_this.tradable})';
}


}

/// @nodoc
abstract mixin class $MarketFileCopyWith<$Res>  {
  factory $MarketFileCopyWith(MarketFile value, $Res Function(MarketFile) _then) = _$MarketFileCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: r'$schema') String schema, String dataVersion, String source, String version, String currency, BasePass fee, BasePass tax, BasePass listings, int purchasesPerDay, int listingHours, int relistHoldDays, MarketPricing pricing, MarketGates gates, List<String> regionBlockPaidItems, UnitReset unitReset, List<String> tradable
});


$BasePassCopyWith<$Res> get fee;$BasePassCopyWith<$Res> get tax;$BasePassCopyWith<$Res> get listings;$MarketPricingCopyWith<$Res> get pricing;$MarketGatesCopyWith<$Res> get gates;$UnitResetCopyWith<$Res> get unitReset;

}
/// @nodoc
class _$MarketFileCopyWithImpl<$Res>
    implements $MarketFileCopyWith<$Res> {
  _$MarketFileCopyWithImpl(this._self, this._then);

  final MarketFile _self;
  final $Res Function(MarketFile) _then;

/// Create a copy of MarketFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schema = null,Object? dataVersion = null,Object? source = null,Object? version = null,Object? currency = null,Object? fee = null,Object? tax = null,Object? listings = null,Object? purchasesPerDay = null,Object? listingHours = null,Object? relistHoldDays = null,Object? pricing = null,Object? gates = null,Object? regionBlockPaidItems = null,Object? unitReset = null,Object? tradable = null,}) {
  return _then(MarketFile(
schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,dataVersion: null == dataVersion ? _self.dataVersion : dataVersion // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,fee: null == fee ? _self.fee : fee // ignore: cast_nullable_to_non_nullable
as BasePass,tax: null == tax ? _self.tax : tax // ignore: cast_nullable_to_non_nullable
as BasePass,listings: null == listings ? _self.listings : listings // ignore: cast_nullable_to_non_nullable
as BasePass,purchasesPerDay: null == purchasesPerDay ? _self.purchasesPerDay : purchasesPerDay // ignore: cast_nullable_to_non_nullable
as int,listingHours: null == listingHours ? _self.listingHours : listingHours // ignore: cast_nullable_to_non_nullable
as int,relistHoldDays: null == relistHoldDays ? _self.relistHoldDays : relistHoldDays // ignore: cast_nullable_to_non_nullable
as int,pricing: null == pricing ? _self.pricing : pricing // ignore: cast_nullable_to_non_nullable
as MarketPricing,gates: null == gates ? _self.gates : gates // ignore: cast_nullable_to_non_nullable
as MarketGates,regionBlockPaidItems: null == regionBlockPaidItems ? _self.regionBlockPaidItems : regionBlockPaidItems // ignore: cast_nullable_to_non_nullable
as List<String>,unitReset: null == unitReset ? _self.unitReset : unitReset // ignore: cast_nullable_to_non_nullable
as UnitReset,tradable: null == tradable ? _self.tradable : tradable // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}
/// Create a copy of MarketFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BasePassCopyWith<$Res> get fee {
  
  return $BasePassCopyWith<$Res>(_self.fee, (value) {
    return _then(_self.copyWith(fee: value));
  });
}/// Create a copy of MarketFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BasePassCopyWith<$Res> get tax {
  
  return $BasePassCopyWith<$Res>(_self.tax, (value) {
    return _then(_self.copyWith(tax: value));
  });
}/// Create a copy of MarketFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BasePassCopyWith<$Res> get listings {
  
  return $BasePassCopyWith<$Res>(_self.listings, (value) {
    return _then(_self.copyWith(listings: value));
  });
}/// Create a copy of MarketFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MarketPricingCopyWith<$Res> get pricing {
  
  return $MarketPricingCopyWith<$Res>(_self.pricing, (value) {
    return _then(_self.copyWith(pricing: value));
  });
}/// Create a copy of MarketFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MarketGatesCopyWith<$Res> get gates {
  
  return $MarketGatesCopyWith<$Res>(_self.gates, (value) {
    return _then(_self.copyWith(gates: value));
  });
}/// Create a copy of MarketFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UnitResetCopyWith<$Res> get unitReset {
  
  return $UnitResetCopyWith<$Res>(_self.unitReset, (value) {
    return _then(_self.copyWith(unitReset: value));
  });
}
}


/// Adds pattern-matching-related methods to [MarketFile].
extension MarketFilePatterns on MarketFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MarketFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MarketFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MarketFile value)  $default,){
final _that = this;
switch (_that) {
case _MarketFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MarketFile value)?  $default,){
final _that = this;
switch (_that) {
case _MarketFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  String version,  String currency,  BasePass fee,  BasePass tax,  BasePass listings,  int purchasesPerDay,  int listingHours,  int relistHoldDays,  MarketPricing pricing,  MarketGates gates,  List<String> regionBlockPaidItems,  UnitReset unitReset,  List<String> tradable)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MarketFile() when $default != null:
return $default(_that.schema,_that.dataVersion,_that.source,_that.version,_that.currency,_that.fee,_that.tax,_that.listings,_that.purchasesPerDay,_that.listingHours,_that.relistHoldDays,_that.pricing,_that.gates,_that.regionBlockPaidItems,_that.unitReset,_that.tradable);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  String version,  String currency,  BasePass fee,  BasePass tax,  BasePass listings,  int purchasesPerDay,  int listingHours,  int relistHoldDays,  MarketPricing pricing,  MarketGates gates,  List<String> regionBlockPaidItems,  UnitReset unitReset,  List<String> tradable)  $default,) {final _that = this;
switch (_that) {
case _MarketFile():
return $default(_that.schema,_that.dataVersion,_that.source,_that.version,_that.currency,_that.fee,_that.tax,_that.listings,_that.purchasesPerDay,_that.listingHours,_that.relistHoldDays,_that.pricing,_that.gates,_that.regionBlockPaidItems,_that.unitReset,_that.tradable);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  String version,  String currency,  BasePass fee,  BasePass tax,  BasePass listings,  int purchasesPerDay,  int listingHours,  int relistHoldDays,  MarketPricing pricing,  MarketGates gates,  List<String> regionBlockPaidItems,  UnitReset unitReset,  List<String> tradable)?  $default,) {final _that = this;
switch (_that) {
case _MarketFile() when $default != null:
return $default(_that.schema,_that.dataVersion,_that.source,_that.version,_that.currency,_that.fee,_that.tax,_that.listings,_that.purchasesPerDay,_that.listingHours,_that.relistHoldDays,_that.pricing,_that.gates,_that.regionBlockPaidItems,_that.unitReset,_that.tradable);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MarketFile implements MarketFile {
  const _MarketFile({@JsonKey(name: r'$schema') required this.schema, required this.dataVersion, required this.source, required this.version, required this.currency, required this.fee, required this.tax, required this.listings, required this.purchasesPerDay, required this.listingHours, required this.relistHoldDays, required this.pricing, required this.gates, required  List<String> regionBlockPaidItems, required this.unitReset, required  List<String> tradable}): _regionBlockPaidItems = regionBlockPaidItems,_tradable = tradable;
  factory _MarketFile.fromJson(Map<String, dynamic> json) => _$MarketFileFromJson(json);

@override@JsonKey(name: r'$schema') final  String schema;
@override final  String dataVersion;
@override final  String source;
@override final  String version;
@override final  String currency;
@override final  BasePass fee;
@override final  BasePass tax;
@override final  BasePass listings;
@override final  int purchasesPerDay;
@override final  int listingHours;
@override final  int relistHoldDays;
@override final  MarketPricing pricing;
@override final  MarketGates gates;
 final  List<String> _regionBlockPaidItems;
@override List<String> get regionBlockPaidItems {
  if (_regionBlockPaidItems is EqualUnmodifiableListView) return _regionBlockPaidItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_regionBlockPaidItems);
}

@override final  UnitReset unitReset;
 final  List<String> _tradable;
@override List<String> get tradable {
  if (_tradable is EqualUnmodifiableListView) return _tradable;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tradable);
}


/// Create a copy of MarketFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MarketFileCopyWith<_MarketFile> get copyWith => __$MarketFileCopyWithImpl<_MarketFile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MarketFileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarketFile&&(identical(other.schema, schema) || other.schema == schema)&&(identical(other.dataVersion, dataVersion) || other.dataVersion == dataVersion)&&(identical(other.source, source) || other.source == source)&&(identical(other.version, version) || other.version == version)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.fee, fee) || other.fee == fee)&&(identical(other.tax, tax) || other.tax == tax)&&(identical(other.listings, listings) || other.listings == listings)&&(identical(other.purchasesPerDay, purchasesPerDay) || other.purchasesPerDay == purchasesPerDay)&&(identical(other.listingHours, listingHours) || other.listingHours == listingHours)&&(identical(other.relistHoldDays, relistHoldDays) || other.relistHoldDays == relistHoldDays)&&(identical(other.pricing, pricing) || other.pricing == pricing)&&(identical(other.gates, gates) || other.gates == gates)&&const DeepCollectionEquality().equals(other.regionBlockPaidItems, _regionBlockPaidItems)&&(identical(other.unitReset, unitReset) || other.unitReset == unitReset)&&const DeepCollectionEquality().equals(other.tradable, _tradable));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,schema,dataVersion,source,version,currency,fee,tax,listings,purchasesPerDay,listingHours,relistHoldDays,pricing,gates,const DeepCollectionEquality().hash(_regionBlockPaidItems),unitReset,const DeepCollectionEquality().hash(_tradable));
}

@override
String toString() {
    return 'MarketFile(schema: $schema, dataVersion: $dataVersion, source: $source, version: $version, currency: $currency, fee: $fee, tax: $tax, listings: $listings, purchasesPerDay: $purchasesPerDay, listingHours: $listingHours, relistHoldDays: $relistHoldDays, pricing: $pricing, gates: $gates, regionBlockPaidItems: $regionBlockPaidItems, unitReset: $unitReset, tradable: $tradable)';
}


}

/// @nodoc
abstract mixin class _$MarketFileCopyWith<$Res> implements $MarketFileCopyWith<$Res> {
  factory _$MarketFileCopyWith(_MarketFile value, $Res Function(_MarketFile) _then) = __$MarketFileCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: r'$schema') String schema, String dataVersion, String source, String version, String currency, BasePass fee, BasePass tax, BasePass listings, int purchasesPerDay, int listingHours, int relistHoldDays, MarketPricing pricing, MarketGates gates, List<String> regionBlockPaidItems, UnitReset unitReset, List<String> tradable
});


@override $BasePassCopyWith<$Res> get fee;@override $BasePassCopyWith<$Res> get tax;@override $BasePassCopyWith<$Res> get listings;@override $MarketPricingCopyWith<$Res> get pricing;@override $MarketGatesCopyWith<$Res> get gates;@override $UnitResetCopyWith<$Res> get unitReset;

}
/// @nodoc
class __$MarketFileCopyWithImpl<$Res>
    implements _$MarketFileCopyWith<$Res> {
  __$MarketFileCopyWithImpl(this._self, this._then);

  final _MarketFile _self;
  final $Res Function(_MarketFile) _then;

/// Create a copy of MarketFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schema = null,Object? dataVersion = null,Object? source = null,Object? version = null,Object? currency = null,Object? fee = null,Object? tax = null,Object? listings = null,Object? purchasesPerDay = null,Object? listingHours = null,Object? relistHoldDays = null,Object? pricing = null,Object? gates = null,Object? regionBlockPaidItems = null,Object? unitReset = null,Object? tradable = null,}) {
  return _then(_MarketFile(
schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,dataVersion: null == dataVersion ? _self.dataVersion : dataVersion // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,fee: null == fee ? _self.fee : fee // ignore: cast_nullable_to_non_nullable
as BasePass,tax: null == tax ? _self.tax : tax // ignore: cast_nullable_to_non_nullable
as BasePass,listings: null == listings ? _self.listings : listings // ignore: cast_nullable_to_non_nullable
as BasePass,purchasesPerDay: null == purchasesPerDay ? _self.purchasesPerDay : purchasesPerDay // ignore: cast_nullable_to_non_nullable
as int,listingHours: null == listingHours ? _self.listingHours : listingHours // ignore: cast_nullable_to_non_nullable
as int,relistHoldDays: null == relistHoldDays ? _self.relistHoldDays : relistHoldDays // ignore: cast_nullable_to_non_nullable
as int,pricing: null == pricing ? _self.pricing : pricing // ignore: cast_nullable_to_non_nullable
as MarketPricing,gates: null == gates ? _self.gates : gates // ignore: cast_nullable_to_non_nullable
as MarketGates,regionBlockPaidItems: null == regionBlockPaidItems ? _self._regionBlockPaidItems : regionBlockPaidItems // ignore: cast_nullable_to_non_nullable
as List<String>,unitReset: null == unitReset ? _self.unitReset : unitReset // ignore: cast_nullable_to_non_nullable
as UnitReset,tradable: null == tradable ? _self._tradable : tradable // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

/// Create a copy of MarketFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BasePassCopyWith<$Res> get fee {
  
  return $BasePassCopyWith<$Res>(_self.fee, (value) {
    return _then(_self.copyWith(fee: value));
  });
}/// Create a copy of MarketFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BasePassCopyWith<$Res> get tax {
  
  return $BasePassCopyWith<$Res>(_self.tax, (value) {
    return _then(_self.copyWith(tax: value));
  });
}/// Create a copy of MarketFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BasePassCopyWith<$Res> get listings {
  
  return $BasePassCopyWith<$Res>(_self.listings, (value) {
    return _then(_self.copyWith(listings: value));
  });
}/// Create a copy of MarketFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MarketPricingCopyWith<$Res> get pricing {
  
  return $MarketPricingCopyWith<$Res>(_self.pricing, (value) {
    return _then(_self.copyWith(pricing: value));
  });
}/// Create a copy of MarketFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MarketGatesCopyWith<$Res> get gates {
  
  return $MarketGatesCopyWith<$Res>(_self.gates, (value) {
    return _then(_self.copyWith(gates: value));
  });
}/// Create a copy of MarketFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UnitResetCopyWith<$Res> get unitReset {
  
  return $UnitResetCopyWith<$Res>(_self.unitReset, (value) {
    return _then(_self.copyWith(unitReset: value));
  });
}
}


/// @nodoc
mixin _$BasePass {

 num get base; num get pass;
/// Create a copy of BasePass
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BasePassCopyWith<BasePass> get copyWith => _$BasePassCopyWithImpl<BasePass>(this as BasePass, _$identity);

  /// Serializes this BasePass to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BasePass;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BasePass&&(identical(other.base, _this.base) || other.base == _this.base)&&(identical(other.pass, _this.pass) || other.pass == _this.pass));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BasePass;
  return Object.hash(runtimeType,_this.base,_this.pass);
}

@override
String toString() {
  final _this = this as BasePass;
  return 'BasePass(base: ${_this.base}, pass: ${_this.pass})';
}


}

/// @nodoc
abstract mixin class $BasePassCopyWith<$Res>  {
  factory $BasePassCopyWith(BasePass value, $Res Function(BasePass) _then) = _$BasePassCopyWithImpl;
@useResult
$Res call({
 num base, num pass
});




}
/// @nodoc
class _$BasePassCopyWithImpl<$Res>
    implements $BasePassCopyWith<$Res> {
  _$BasePassCopyWithImpl(this._self, this._then);

  final BasePass _self;
  final $Res Function(BasePass) _then;

/// Create a copy of BasePass
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? base = null,Object? pass = null,}) {
  return _then(BasePass(
base: null == base ? _self.base : base // ignore: cast_nullable_to_non_nullable
as num,pass: null == pass ? _self.pass : pass // ignore: cast_nullable_to_non_nullable
as num,
  ));
}

}


/// Adds pattern-matching-related methods to [BasePass].
extension BasePassPatterns on BasePass {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BasePass value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BasePass() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BasePass value)  $default,){
final _that = this;
switch (_that) {
case _BasePass():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BasePass value)?  $default,){
final _that = this;
switch (_that) {
case _BasePass() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( num base,  num pass)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BasePass() when $default != null:
return $default(_that.base,_that.pass);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( num base,  num pass)  $default,) {final _that = this;
switch (_that) {
case _BasePass():
return $default(_that.base,_that.pass);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( num base,  num pass)?  $default,) {final _that = this;
switch (_that) {
case _BasePass() when $default != null:
return $default(_that.base,_that.pass);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BasePass implements BasePass {
  const _BasePass({required this.base, required this.pass});
  factory _BasePass.fromJson(Map<String, dynamic> json) => _$BasePassFromJson(json);

@override final  num base;
@override final  num pass;

/// Create a copy of BasePass
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BasePassCopyWith<_BasePass> get copyWith => __$BasePassCopyWithImpl<_BasePass>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BasePassToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BasePass&&(identical(other.base, base) || other.base == base)&&(identical(other.pass, pass) || other.pass == pass));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,base,pass);
}

@override
String toString() {
    return 'BasePass(base: $base, pass: $pass)';
}


}

/// @nodoc
abstract mixin class _$BasePassCopyWith<$Res> implements $BasePassCopyWith<$Res> {
  factory _$BasePassCopyWith(_BasePass value, $Res Function(_BasePass) _then) = __$BasePassCopyWithImpl;
@override @useResult
$Res call({
 num base, num pass
});




}
/// @nodoc
class __$BasePassCopyWithImpl<$Res>
    implements _$BasePassCopyWith<$Res> {
  __$BasePassCopyWithImpl(this._self, this._then);

  final _BasePass _self;
  final $Res Function(_BasePass) _then;

/// Create a copy of BasePass
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? base = null,Object? pass = null,}) {
  return _then(_BasePass(
base: null == base ? _self.base : base // ignore: cast_nullable_to_non_nullable
as num,pass: null == pass ? _self.pass : pass // ignore: cast_nullable_to_non_nullable
as num,
  ));
}


}


/// @nodoc
mixin _$MarketPricing {

 int get openDays; int get minSalesToCap; num get bandPct; List<num> get bandPctRange; String get average; double get trim; String get recalc; int get floor; int get ceiling;
/// Create a copy of MarketPricing
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarketPricingCopyWith<MarketPricing> get copyWith => _$MarketPricingCopyWithImpl<MarketPricing>(this as MarketPricing, _$identity);

  /// Serializes this MarketPricing to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MarketPricing;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarketPricing&&(identical(other.openDays, _this.openDays) || other.openDays == _this.openDays)&&(identical(other.minSalesToCap, _this.minSalesToCap) || other.minSalesToCap == _this.minSalesToCap)&&(identical(other.bandPct, _this.bandPct) || other.bandPct == _this.bandPct)&&const DeepCollectionEquality().equals(other.bandPctRange, _this.bandPctRange)&&(identical(other.average, _this.average) || other.average == _this.average)&&(identical(other.trim, _this.trim) || other.trim == _this.trim)&&(identical(other.recalc, _this.recalc) || other.recalc == _this.recalc)&&(identical(other.floor, _this.floor) || other.floor == _this.floor)&&(identical(other.ceiling, _this.ceiling) || other.ceiling == _this.ceiling));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MarketPricing;
  return Object.hash(runtimeType,_this.openDays,_this.minSalesToCap,_this.bandPct,const DeepCollectionEquality().hash(_this.bandPctRange),_this.average,_this.trim,_this.recalc,_this.floor,_this.ceiling);
}

@override
String toString() {
  final _this = this as MarketPricing;
  return 'MarketPricing(openDays: ${_this.openDays}, minSalesToCap: ${_this.minSalesToCap}, bandPct: ${_this.bandPct}, bandPctRange: ${_this.bandPctRange}, average: ${_this.average}, trim: ${_this.trim}, recalc: ${_this.recalc}, floor: ${_this.floor}, ceiling: ${_this.ceiling})';
}


}

/// @nodoc
abstract mixin class $MarketPricingCopyWith<$Res>  {
  factory $MarketPricingCopyWith(MarketPricing value, $Res Function(MarketPricing) _then) = _$MarketPricingCopyWithImpl;
@useResult
$Res call({
 int openDays, int minSalesToCap, num bandPct, List<num> bandPctRange, String average, double trim, String recalc, int floor, int ceiling
});




}
/// @nodoc
class _$MarketPricingCopyWithImpl<$Res>
    implements $MarketPricingCopyWith<$Res> {
  _$MarketPricingCopyWithImpl(this._self, this._then);

  final MarketPricing _self;
  final $Res Function(MarketPricing) _then;

/// Create a copy of MarketPricing
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? openDays = null,Object? minSalesToCap = null,Object? bandPct = null,Object? bandPctRange = null,Object? average = null,Object? trim = null,Object? recalc = null,Object? floor = null,Object? ceiling = null,}) {
  return _then(MarketPricing(
openDays: null == openDays ? _self.openDays : openDays // ignore: cast_nullable_to_non_nullable
as int,minSalesToCap: null == minSalesToCap ? _self.minSalesToCap : minSalesToCap // ignore: cast_nullable_to_non_nullable
as int,bandPct: null == bandPct ? _self.bandPct : bandPct // ignore: cast_nullable_to_non_nullable
as num,bandPctRange: null == bandPctRange ? _self.bandPctRange : bandPctRange // ignore: cast_nullable_to_non_nullable
as List<num>,average: null == average ? _self.average : average // ignore: cast_nullable_to_non_nullable
as String,trim: null == trim ? _self.trim : trim // ignore: cast_nullable_to_non_nullable
as double,recalc: null == recalc ? _self.recalc : recalc // ignore: cast_nullable_to_non_nullable
as String,floor: null == floor ? _self.floor : floor // ignore: cast_nullable_to_non_nullable
as int,ceiling: null == ceiling ? _self.ceiling : ceiling // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MarketPricing].
extension MarketPricingPatterns on MarketPricing {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MarketPricing value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MarketPricing() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MarketPricing value)  $default,){
final _that = this;
switch (_that) {
case _MarketPricing():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MarketPricing value)?  $default,){
final _that = this;
switch (_that) {
case _MarketPricing() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int openDays,  int minSalesToCap,  num bandPct,  List<num> bandPctRange,  String average,  double trim,  String recalc,  int floor,  int ceiling)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MarketPricing() when $default != null:
return $default(_that.openDays,_that.minSalesToCap,_that.bandPct,_that.bandPctRange,_that.average,_that.trim,_that.recalc,_that.floor,_that.ceiling);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int openDays,  int minSalesToCap,  num bandPct,  List<num> bandPctRange,  String average,  double trim,  String recalc,  int floor,  int ceiling)  $default,) {final _that = this;
switch (_that) {
case _MarketPricing():
return $default(_that.openDays,_that.minSalesToCap,_that.bandPct,_that.bandPctRange,_that.average,_that.trim,_that.recalc,_that.floor,_that.ceiling);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int openDays,  int minSalesToCap,  num bandPct,  List<num> bandPctRange,  String average,  double trim,  String recalc,  int floor,  int ceiling)?  $default,) {final _that = this;
switch (_that) {
case _MarketPricing() when $default != null:
return $default(_that.openDays,_that.minSalesToCap,_that.bandPct,_that.bandPctRange,_that.average,_that.trim,_that.recalc,_that.floor,_that.ceiling);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MarketPricing implements MarketPricing {
  const _MarketPricing({required this.openDays, required this.minSalesToCap, required this.bandPct, required  List<num> bandPctRange, required this.average, required this.trim, required this.recalc, required this.floor, required this.ceiling}): _bandPctRange = bandPctRange;
  factory _MarketPricing.fromJson(Map<String, dynamic> json) => _$MarketPricingFromJson(json);

@override final  int openDays;
@override final  int minSalesToCap;
@override final  num bandPct;
 final  List<num> _bandPctRange;
@override List<num> get bandPctRange {
  if (_bandPctRange is EqualUnmodifiableListView) return _bandPctRange;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bandPctRange);
}

@override final  String average;
@override final  double trim;
@override final  String recalc;
@override final  int floor;
@override final  int ceiling;

/// Create a copy of MarketPricing
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MarketPricingCopyWith<_MarketPricing> get copyWith => __$MarketPricingCopyWithImpl<_MarketPricing>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MarketPricingToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarketPricing&&(identical(other.openDays, openDays) || other.openDays == openDays)&&(identical(other.minSalesToCap, minSalesToCap) || other.minSalesToCap == minSalesToCap)&&(identical(other.bandPct, bandPct) || other.bandPct == bandPct)&&const DeepCollectionEquality().equals(other.bandPctRange, _bandPctRange)&&(identical(other.average, average) || other.average == average)&&(identical(other.trim, trim) || other.trim == trim)&&(identical(other.recalc, recalc) || other.recalc == recalc)&&(identical(other.floor, floor) || other.floor == floor)&&(identical(other.ceiling, ceiling) || other.ceiling == ceiling));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,openDays,minSalesToCap,bandPct,const DeepCollectionEquality().hash(_bandPctRange),average,trim,recalc,floor,ceiling);
}

@override
String toString() {
    return 'MarketPricing(openDays: $openDays, minSalesToCap: $minSalesToCap, bandPct: $bandPct, bandPctRange: $bandPctRange, average: $average, trim: $trim, recalc: $recalc, floor: $floor, ceiling: $ceiling)';
}


}

/// @nodoc
abstract mixin class _$MarketPricingCopyWith<$Res> implements $MarketPricingCopyWith<$Res> {
  factory _$MarketPricingCopyWith(_MarketPricing value, $Res Function(_MarketPricing) _then) = __$MarketPricingCopyWithImpl;
@override @useResult
$Res call({
 int openDays, int minSalesToCap, num bandPct, List<num> bandPctRange, String average, double trim, String recalc, int floor, int ceiling
});




}
/// @nodoc
class __$MarketPricingCopyWithImpl<$Res>
    implements _$MarketPricingCopyWith<$Res> {
  __$MarketPricingCopyWithImpl(this._self, this._then);

  final _MarketPricing _self;
  final $Res Function(_MarketPricing) _then;

/// Create a copy of MarketPricing
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? openDays = null,Object? minSalesToCap = null,Object? bandPct = null,Object? bandPctRange = null,Object? average = null,Object? trim = null,Object? recalc = null,Object? floor = null,Object? ceiling = null,}) {
  return _then(_MarketPricing(
openDays: null == openDays ? _self.openDays : openDays // ignore: cast_nullable_to_non_nullable
as int,minSalesToCap: null == minSalesToCap ? _self.minSalesToCap : minSalesToCap // ignore: cast_nullable_to_non_nullable
as int,bandPct: null == bandPct ? _self.bandPct : bandPct // ignore: cast_nullable_to_non_nullable
as num,bandPctRange: null == bandPctRange ? _self._bandPctRange : bandPctRange // ignore: cast_nullable_to_non_nullable
as List<num>,average: null == average ? _self.average : average // ignore: cast_nullable_to_non_nullable
as String,trim: null == trim ? _self.trim : trim // ignore: cast_nullable_to_non_nullable
as double,recalc: null == recalc ? _self.recalc : recalc // ignore: cast_nullable_to_non_nullable
as String,floor: null == floor ? _self.floor : floor // ignore: cast_nullable_to_non_nullable
as int,ceiling: null == ceiling ? _self.ceiling : ceiling // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$MarketGates {

 bool get googleLinked; int get accountAgeDays; int get chapterCleared;
/// Create a copy of MarketGates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarketGatesCopyWith<MarketGates> get copyWith => _$MarketGatesCopyWithImpl<MarketGates>(this as MarketGates, _$identity);

  /// Serializes this MarketGates to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MarketGates;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarketGates&&(identical(other.googleLinked, _this.googleLinked) || other.googleLinked == _this.googleLinked)&&(identical(other.accountAgeDays, _this.accountAgeDays) || other.accountAgeDays == _this.accountAgeDays)&&(identical(other.chapterCleared, _this.chapterCleared) || other.chapterCleared == _this.chapterCleared));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MarketGates;
  return Object.hash(runtimeType,_this.googleLinked,_this.accountAgeDays,_this.chapterCleared);
}

@override
String toString() {
  final _this = this as MarketGates;
  return 'MarketGates(googleLinked: ${_this.googleLinked}, accountAgeDays: ${_this.accountAgeDays}, chapterCleared: ${_this.chapterCleared})';
}


}

/// @nodoc
abstract mixin class $MarketGatesCopyWith<$Res>  {
  factory $MarketGatesCopyWith(MarketGates value, $Res Function(MarketGates) _then) = _$MarketGatesCopyWithImpl;
@useResult
$Res call({
 bool googleLinked, int accountAgeDays, int chapterCleared
});




}
/// @nodoc
class _$MarketGatesCopyWithImpl<$Res>
    implements $MarketGatesCopyWith<$Res> {
  _$MarketGatesCopyWithImpl(this._self, this._then);

  final MarketGates _self;
  final $Res Function(MarketGates) _then;

/// Create a copy of MarketGates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? googleLinked = null,Object? accountAgeDays = null,Object? chapterCleared = null,}) {
  return _then(MarketGates(
googleLinked: null == googleLinked ? _self.googleLinked : googleLinked // ignore: cast_nullable_to_non_nullable
as bool,accountAgeDays: null == accountAgeDays ? _self.accountAgeDays : accountAgeDays // ignore: cast_nullable_to_non_nullable
as int,chapterCleared: null == chapterCleared ? _self.chapterCleared : chapterCleared // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MarketGates].
extension MarketGatesPatterns on MarketGates {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MarketGates value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MarketGates() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MarketGates value)  $default,){
final _that = this;
switch (_that) {
case _MarketGates():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MarketGates value)?  $default,){
final _that = this;
switch (_that) {
case _MarketGates() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool googleLinked,  int accountAgeDays,  int chapterCleared)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MarketGates() when $default != null:
return $default(_that.googleLinked,_that.accountAgeDays,_that.chapterCleared);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool googleLinked,  int accountAgeDays,  int chapterCleared)  $default,) {final _that = this;
switch (_that) {
case _MarketGates():
return $default(_that.googleLinked,_that.accountAgeDays,_that.chapterCleared);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool googleLinked,  int accountAgeDays,  int chapterCleared)?  $default,) {final _that = this;
switch (_that) {
case _MarketGates() when $default != null:
return $default(_that.googleLinked,_that.accountAgeDays,_that.chapterCleared);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MarketGates implements MarketGates {
  const _MarketGates({required this.googleLinked, required this.accountAgeDays, required this.chapterCleared});
  factory _MarketGates.fromJson(Map<String, dynamic> json) => _$MarketGatesFromJson(json);

@override final  bool googleLinked;
@override final  int accountAgeDays;
@override final  int chapterCleared;

/// Create a copy of MarketGates
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MarketGatesCopyWith<_MarketGates> get copyWith => __$MarketGatesCopyWithImpl<_MarketGates>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MarketGatesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarketGates&&(identical(other.googleLinked, googleLinked) || other.googleLinked == googleLinked)&&(identical(other.accountAgeDays, accountAgeDays) || other.accountAgeDays == accountAgeDays)&&(identical(other.chapterCleared, chapterCleared) || other.chapterCleared == chapterCleared));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,googleLinked,accountAgeDays,chapterCleared);
}

@override
String toString() {
    return 'MarketGates(googleLinked: $googleLinked, accountAgeDays: $accountAgeDays, chapterCleared: $chapterCleared)';
}


}

/// @nodoc
abstract mixin class _$MarketGatesCopyWith<$Res> implements $MarketGatesCopyWith<$Res> {
  factory _$MarketGatesCopyWith(_MarketGates value, $Res Function(_MarketGates) _then) = __$MarketGatesCopyWithImpl;
@override @useResult
$Res call({
 bool googleLinked, int accountAgeDays, int chapterCleared
});




}
/// @nodoc
class __$MarketGatesCopyWithImpl<$Res>
    implements _$MarketGatesCopyWith<$Res> {
  __$MarketGatesCopyWithImpl(this._self, this._then);

  final _MarketGates _self;
  final $Res Function(_MarketGates) _then;

/// Create a copy of MarketGates
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? googleLinked = null,Object? accountAgeDays = null,Object? chapterCleared = null,}) {
  return _then(_MarketGates(
googleLinked: null == googleLinked ? _self.googleLinked : googleLinked // ignore: cast_nullable_to_non_nullable
as bool,accountAgeDays: null == accountAgeDays ? _self.accountAgeDays : accountAgeDays // ignore: cast_nullable_to_non_nullable
as int,chapterCleared: null == chapterCleared ? _self.chapterCleared : chapterCleared // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$UnitReset {

 int get level; int get ascension; String get form; int get skills; Object? get blessing; String get gear; Object? get refund;
/// Create a copy of UnitReset
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnitResetCopyWith<UnitReset> get copyWith => _$UnitResetCopyWithImpl<UnitReset>(this as UnitReset, _$identity);

  /// Serializes this UnitReset to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UnitReset;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UnitReset&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.ascension, _this.ascension) || other.ascension == _this.ascension)&&(identical(other.form, _this.form) || other.form == _this.form)&&(identical(other.skills, _this.skills) || other.skills == _this.skills)&&const DeepCollectionEquality().equals(other.blessing, _this.blessing)&&(identical(other.gear, _this.gear) || other.gear == _this.gear)&&const DeepCollectionEquality().equals(other.refund, _this.refund));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UnitReset;
  return Object.hash(runtimeType,_this.level,_this.ascension,_this.form,_this.skills,const DeepCollectionEquality().hash(_this.blessing),_this.gear,const DeepCollectionEquality().hash(_this.refund));
}

@override
String toString() {
  final _this = this as UnitReset;
  return 'UnitReset(level: ${_this.level}, ascension: ${_this.ascension}, form: ${_this.form}, skills: ${_this.skills}, blessing: ${_this.blessing}, gear: ${_this.gear}, refund: ${_this.refund})';
}


}

/// @nodoc
abstract mixin class $UnitResetCopyWith<$Res>  {
  factory $UnitResetCopyWith(UnitReset value, $Res Function(UnitReset) _then) = _$UnitResetCopyWithImpl;
@useResult
$Res call({
 int level, int ascension, String form, int skills, Object? blessing, String gear, Object? refund
});




}
/// @nodoc
class _$UnitResetCopyWithImpl<$Res>
    implements $UnitResetCopyWith<$Res> {
  _$UnitResetCopyWithImpl(this._self, this._then);

  final UnitReset _self;
  final $Res Function(UnitReset) _then;

/// Create a copy of UnitReset
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? level = null,Object? ascension = null,Object? form = null,Object? skills = null,Object? blessing = freezed,Object? gear = null,Object? refund = freezed,}) {
  return _then(UnitReset(
level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,ascension: null == ascension ? _self.ascension : ascension // ignore: cast_nullable_to_non_nullable
as int,form: null == form ? _self.form : form // ignore: cast_nullable_to_non_nullable
as String,skills: null == skills ? _self.skills : skills // ignore: cast_nullable_to_non_nullable
as int,blessing: freezed == blessing ? _self.blessing : blessing ,gear: null == gear ? _self.gear : gear // ignore: cast_nullable_to_non_nullable
as String,refund: freezed == refund ? _self.refund : refund ,
  ));
}

}


/// Adds pattern-matching-related methods to [UnitReset].
extension UnitResetPatterns on UnitReset {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UnitReset value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UnitReset() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UnitReset value)  $default,){
final _that = this;
switch (_that) {
case _UnitReset():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UnitReset value)?  $default,){
final _that = this;
switch (_that) {
case _UnitReset() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int level,  int ascension,  String form,  int skills,  Object? blessing,  String gear,  Object? refund)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UnitReset() when $default != null:
return $default(_that.level,_that.ascension,_that.form,_that.skills,_that.blessing,_that.gear,_that.refund);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int level,  int ascension,  String form,  int skills,  Object? blessing,  String gear,  Object? refund)  $default,) {final _that = this;
switch (_that) {
case _UnitReset():
return $default(_that.level,_that.ascension,_that.form,_that.skills,_that.blessing,_that.gear,_that.refund);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int level,  int ascension,  String form,  int skills,  Object? blessing,  String gear,  Object? refund)?  $default,) {final _that = this;
switch (_that) {
case _UnitReset() when $default != null:
return $default(_that.level,_that.ascension,_that.form,_that.skills,_that.blessing,_that.gear,_that.refund);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UnitReset implements UnitReset {
  const _UnitReset({required this.level, required this.ascension, required this.form, required this.skills, this.blessing, required this.gear, this.refund});
  factory _UnitReset.fromJson(Map<String, dynamic> json) => _$UnitResetFromJson(json);

@override final  int level;
@override final  int ascension;
@override final  String form;
@override final  int skills;
@override final  Object? blessing;
@override final  String gear;
@override final  Object? refund;

/// Create a copy of UnitReset
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnitResetCopyWith<_UnitReset> get copyWith => __$UnitResetCopyWithImpl<_UnitReset>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UnitResetToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnitReset&&(identical(other.level, level) || other.level == level)&&(identical(other.ascension, ascension) || other.ascension == ascension)&&(identical(other.form, form) || other.form == form)&&(identical(other.skills, skills) || other.skills == skills)&&const DeepCollectionEquality().equals(other.blessing, blessing)&&(identical(other.gear, gear) || other.gear == gear)&&const DeepCollectionEquality().equals(other.refund, refund));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,level,ascension,form,skills,const DeepCollectionEquality().hash(blessing),gear,const DeepCollectionEquality().hash(refund));
}

@override
String toString() {
    return 'UnitReset(level: $level, ascension: $ascension, form: $form, skills: $skills, blessing: $blessing, gear: $gear, refund: $refund)';
}


}

/// @nodoc
abstract mixin class _$UnitResetCopyWith<$Res> implements $UnitResetCopyWith<$Res> {
  factory _$UnitResetCopyWith(_UnitReset value, $Res Function(_UnitReset) _then) = __$UnitResetCopyWithImpl;
@override @useResult
$Res call({
 int level, int ascension, String form, int skills, Object? blessing, String gear, Object? refund
});




}
/// @nodoc
class __$UnitResetCopyWithImpl<$Res>
    implements _$UnitResetCopyWith<$Res> {
  __$UnitResetCopyWithImpl(this._self, this._then);

  final _UnitReset _self;
  final $Res Function(_UnitReset) _then;

/// Create a copy of UnitReset
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? level = null,Object? ascension = null,Object? form = null,Object? skills = null,Object? blessing = freezed,Object? gear = null,Object? refund = freezed,}) {
  return _then(_UnitReset(
level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,ascension: null == ascension ? _self.ascension : ascension // ignore: cast_nullable_to_non_nullable
as int,form: null == form ? _self.form : form // ignore: cast_nullable_to_non_nullable
as String,skills: null == skills ? _self.skills : skills // ignore: cast_nullable_to_non_nullable
as int,blessing: freezed == blessing ? _self.blessing : blessing ,gear: null == gear ? _self.gear : gear // ignore: cast_nullable_to_non_nullable
as String,refund: freezed == refund ? _self.refund : refund ,
  ));
}


}

// dart format on

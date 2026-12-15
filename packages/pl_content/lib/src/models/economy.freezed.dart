// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'economy.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EconomyFile {

@JsonKey(name: r'$schema') String get schema; String get dataVersion; String get source; int get version; OfferingsRules get offerings; XpGold get xpGold; OreRules get ore; SigilRules get sigils; CrestRules get crests; DustRules get dust; CoreRules get cores; RelicRules get relics; SkillUpgradeCost get skillUpgrade; ShinyTransfer get shinyTransfer; Map<String, List<String>> get raidGearDrops; RaidTickets get raidTickets; FriendshipRules get friendship; FateThreadRules get fateThreads; EggRules get eggs; BeastSpiritRules get beastSpirit; Map<int, int> get petSellGold; OfflineRules get offline; PassXpRules get passXp; SummonerLevelRules get summonerLevel;
/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EconomyFileCopyWith<EconomyFile> get copyWith => _$EconomyFileCopyWithImpl<EconomyFile>(this as EconomyFile, _$identity);

  /// Serializes this EconomyFile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EconomyFile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EconomyFile&&(identical(other.schema, _this.schema) || other.schema == _this.schema)&&(identical(other.dataVersion, _this.dataVersion) || other.dataVersion == _this.dataVersion)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.offerings, _this.offerings) || other.offerings == _this.offerings)&&(identical(other.xpGold, _this.xpGold) || other.xpGold == _this.xpGold)&&(identical(other.ore, _this.ore) || other.ore == _this.ore)&&(identical(other.sigils, _this.sigils) || other.sigils == _this.sigils)&&(identical(other.crests, _this.crests) || other.crests == _this.crests)&&(identical(other.dust, _this.dust) || other.dust == _this.dust)&&(identical(other.cores, _this.cores) || other.cores == _this.cores)&&(identical(other.relics, _this.relics) || other.relics == _this.relics)&&(identical(other.skillUpgrade, _this.skillUpgrade) || other.skillUpgrade == _this.skillUpgrade)&&(identical(other.shinyTransfer, _this.shinyTransfer) || other.shinyTransfer == _this.shinyTransfer)&&const DeepCollectionEquality().equals(other.raidGearDrops, _this.raidGearDrops)&&(identical(other.raidTickets, _this.raidTickets) || other.raidTickets == _this.raidTickets)&&(identical(other.friendship, _this.friendship) || other.friendship == _this.friendship)&&(identical(other.fateThreads, _this.fateThreads) || other.fateThreads == _this.fateThreads)&&(identical(other.eggs, _this.eggs) || other.eggs == _this.eggs)&&(identical(other.beastSpirit, _this.beastSpirit) || other.beastSpirit == _this.beastSpirit)&&const DeepCollectionEquality().equals(other.petSellGold, _this.petSellGold)&&(identical(other.offline, _this.offline) || other.offline == _this.offline)&&(identical(other.passXp, _this.passXp) || other.passXp == _this.passXp)&&(identical(other.summonerLevel, _this.summonerLevel) || other.summonerLevel == _this.summonerLevel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EconomyFile;
  return Object.hashAll([runtimeType,_this.schema,_this.dataVersion,_this.source,_this.version,_this.offerings,_this.xpGold,_this.ore,_this.sigils,_this.crests,_this.dust,_this.cores,_this.relics,_this.skillUpgrade,_this.shinyTransfer,const DeepCollectionEquality().hash(_this.raidGearDrops),_this.raidTickets,_this.friendship,_this.fateThreads,_this.eggs,_this.beastSpirit,const DeepCollectionEquality().hash(_this.petSellGold),_this.offline,_this.passXp,_this.summonerLevel]);
}

@override
String toString() {
  final _this = this as EconomyFile;
  return 'EconomyFile(schema: ${_this.schema}, dataVersion: ${_this.dataVersion}, source: ${_this.source}, version: ${_this.version}, offerings: ${_this.offerings}, xpGold: ${_this.xpGold}, ore: ${_this.ore}, sigils: ${_this.sigils}, crests: ${_this.crests}, dust: ${_this.dust}, cores: ${_this.cores}, relics: ${_this.relics}, skillUpgrade: ${_this.skillUpgrade}, shinyTransfer: ${_this.shinyTransfer}, raidGearDrops: ${_this.raidGearDrops}, raidTickets: ${_this.raidTickets}, friendship: ${_this.friendship}, fateThreads: ${_this.fateThreads}, eggs: ${_this.eggs}, beastSpirit: ${_this.beastSpirit}, petSellGold: ${_this.petSellGold}, offline: ${_this.offline}, passXp: ${_this.passXp}, summonerLevel: ${_this.summonerLevel})';
}


}

/// @nodoc
abstract mixin class $EconomyFileCopyWith<$Res>  {
  factory $EconomyFileCopyWith(EconomyFile value, $Res Function(EconomyFile) _then) = _$EconomyFileCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: r'$schema') String schema, String dataVersion, String source, int version, OfferingsRules offerings, XpGold xpGold, OreRules ore, SigilRules sigils, CrestRules crests, DustRules dust, CoreRules cores, RelicRules relics, SkillUpgradeCost skillUpgrade, ShinyTransfer shinyTransfer, Map<String, List<String>> raidGearDrops, RaidTickets raidTickets, FriendshipRules friendship, FateThreadRules fateThreads, EggRules eggs, BeastSpiritRules beastSpirit, Map<int, int> petSellGold, OfflineRules offline, PassXpRules passXp, SummonerLevelRules summonerLevel
});


$OfferingsRulesCopyWith<$Res> get offerings;$XpGoldCopyWith<$Res> get xpGold;$OreRulesCopyWith<$Res> get ore;$SigilRulesCopyWith<$Res> get sigils;$CrestRulesCopyWith<$Res> get crests;$DustRulesCopyWith<$Res> get dust;$CoreRulesCopyWith<$Res> get cores;$RelicRulesCopyWith<$Res> get relics;$SkillUpgradeCostCopyWith<$Res> get skillUpgrade;$ShinyTransferCopyWith<$Res> get shinyTransfer;$RaidTicketsCopyWith<$Res> get raidTickets;$FriendshipRulesCopyWith<$Res> get friendship;$FateThreadRulesCopyWith<$Res> get fateThreads;$EggRulesCopyWith<$Res> get eggs;$BeastSpiritRulesCopyWith<$Res> get beastSpirit;$OfflineRulesCopyWith<$Res> get offline;$PassXpRulesCopyWith<$Res> get passXp;$SummonerLevelRulesCopyWith<$Res> get summonerLevel;

}
/// @nodoc
class _$EconomyFileCopyWithImpl<$Res>
    implements $EconomyFileCopyWith<$Res> {
  _$EconomyFileCopyWithImpl(this._self, this._then);

  final EconomyFile _self;
  final $Res Function(EconomyFile) _then;

/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schema = null,Object? dataVersion = null,Object? source = null,Object? version = null,Object? offerings = null,Object? xpGold = null,Object? ore = null,Object? sigils = null,Object? crests = null,Object? dust = null,Object? cores = null,Object? relics = null,Object? skillUpgrade = null,Object? shinyTransfer = null,Object? raidGearDrops = null,Object? raidTickets = null,Object? friendship = null,Object? fateThreads = null,Object? eggs = null,Object? beastSpirit = null,Object? petSellGold = null,Object? offline = null,Object? passXp = null,Object? summonerLevel = null,}) {
  return _then(EconomyFile(
schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,dataVersion: null == dataVersion ? _self.dataVersion : dataVersion // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,offerings: null == offerings ? _self.offerings : offerings // ignore: cast_nullable_to_non_nullable
as OfferingsRules,xpGold: null == xpGold ? _self.xpGold : xpGold // ignore: cast_nullable_to_non_nullable
as XpGold,ore: null == ore ? _self.ore : ore // ignore: cast_nullable_to_non_nullable
as OreRules,sigils: null == sigils ? _self.sigils : sigils // ignore: cast_nullable_to_non_nullable
as SigilRules,crests: null == crests ? _self.crests : crests // ignore: cast_nullable_to_non_nullable
as CrestRules,dust: null == dust ? _self.dust : dust // ignore: cast_nullable_to_non_nullable
as DustRules,cores: null == cores ? _self.cores : cores // ignore: cast_nullable_to_non_nullable
as CoreRules,relics: null == relics ? _self.relics : relics // ignore: cast_nullable_to_non_nullable
as RelicRules,skillUpgrade: null == skillUpgrade ? _self.skillUpgrade : skillUpgrade // ignore: cast_nullable_to_non_nullable
as SkillUpgradeCost,shinyTransfer: null == shinyTransfer ? _self.shinyTransfer : shinyTransfer // ignore: cast_nullable_to_non_nullable
as ShinyTransfer,raidGearDrops: null == raidGearDrops ? _self.raidGearDrops : raidGearDrops // ignore: cast_nullable_to_non_nullable
as Map<String, List<String>>,raidTickets: null == raidTickets ? _self.raidTickets : raidTickets // ignore: cast_nullable_to_non_nullable
as RaidTickets,friendship: null == friendship ? _self.friendship : friendship // ignore: cast_nullable_to_non_nullable
as FriendshipRules,fateThreads: null == fateThreads ? _self.fateThreads : fateThreads // ignore: cast_nullable_to_non_nullable
as FateThreadRules,eggs: null == eggs ? _self.eggs : eggs // ignore: cast_nullable_to_non_nullable
as EggRules,beastSpirit: null == beastSpirit ? _self.beastSpirit : beastSpirit // ignore: cast_nullable_to_non_nullable
as BeastSpiritRules,petSellGold: null == petSellGold ? _self.petSellGold : petSellGold // ignore: cast_nullable_to_non_nullable
as Map<int, int>,offline: null == offline ? _self.offline : offline // ignore: cast_nullable_to_non_nullable
as OfflineRules,passXp: null == passXp ? _self.passXp : passXp // ignore: cast_nullable_to_non_nullable
as PassXpRules,summonerLevel: null == summonerLevel ? _self.summonerLevel : summonerLevel // ignore: cast_nullable_to_non_nullable
as SummonerLevelRules,
  ));
}
/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OfferingsRulesCopyWith<$Res> get offerings {
  
  return $OfferingsRulesCopyWith<$Res>(_self.offerings, (value) {
    return _then(_self.copyWith(offerings: value));
  });
}/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$XpGoldCopyWith<$Res> get xpGold {
  
  return $XpGoldCopyWith<$Res>(_self.xpGold, (value) {
    return _then(_self.copyWith(xpGold: value));
  });
}/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OreRulesCopyWith<$Res> get ore {
  
  return $OreRulesCopyWith<$Res>(_self.ore, (value) {
    return _then(_self.copyWith(ore: value));
  });
}/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SigilRulesCopyWith<$Res> get sigils {
  
  return $SigilRulesCopyWith<$Res>(_self.sigils, (value) {
    return _then(_self.copyWith(sigils: value));
  });
}/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CrestRulesCopyWith<$Res> get crests {
  
  return $CrestRulesCopyWith<$Res>(_self.crests, (value) {
    return _then(_self.copyWith(crests: value));
  });
}/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DustRulesCopyWith<$Res> get dust {
  
  return $DustRulesCopyWith<$Res>(_self.dust, (value) {
    return _then(_self.copyWith(dust: value));
  });
}/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoreRulesCopyWith<$Res> get cores {
  
  return $CoreRulesCopyWith<$Res>(_self.cores, (value) {
    return _then(_self.copyWith(cores: value));
  });
}/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RelicRulesCopyWith<$Res> get relics {
  
  return $RelicRulesCopyWith<$Res>(_self.relics, (value) {
    return _then(_self.copyWith(relics: value));
  });
}/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SkillUpgradeCostCopyWith<$Res> get skillUpgrade {
  
  return $SkillUpgradeCostCopyWith<$Res>(_self.skillUpgrade, (value) {
    return _then(_self.copyWith(skillUpgrade: value));
  });
}/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShinyTransferCopyWith<$Res> get shinyTransfer {
  
  return $ShinyTransferCopyWith<$Res>(_self.shinyTransfer, (value) {
    return _then(_self.copyWith(shinyTransfer: value));
  });
}/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RaidTicketsCopyWith<$Res> get raidTickets {
  
  return $RaidTicketsCopyWith<$Res>(_self.raidTickets, (value) {
    return _then(_self.copyWith(raidTickets: value));
  });
}/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FriendshipRulesCopyWith<$Res> get friendship {
  
  return $FriendshipRulesCopyWith<$Res>(_self.friendship, (value) {
    return _then(_self.copyWith(friendship: value));
  });
}/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FateThreadRulesCopyWith<$Res> get fateThreads {
  
  return $FateThreadRulesCopyWith<$Res>(_self.fateThreads, (value) {
    return _then(_self.copyWith(fateThreads: value));
  });
}/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EggRulesCopyWith<$Res> get eggs {
  
  return $EggRulesCopyWith<$Res>(_self.eggs, (value) {
    return _then(_self.copyWith(eggs: value));
  });
}/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BeastSpiritRulesCopyWith<$Res> get beastSpirit {
  
  return $BeastSpiritRulesCopyWith<$Res>(_self.beastSpirit, (value) {
    return _then(_self.copyWith(beastSpirit: value));
  });
}/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OfflineRulesCopyWith<$Res> get offline {
  
  return $OfflineRulesCopyWith<$Res>(_self.offline, (value) {
    return _then(_self.copyWith(offline: value));
  });
}/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PassXpRulesCopyWith<$Res> get passXp {
  
  return $PassXpRulesCopyWith<$Res>(_self.passXp, (value) {
    return _then(_self.copyWith(passXp: value));
  });
}/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SummonerLevelRulesCopyWith<$Res> get summonerLevel {
  
  return $SummonerLevelRulesCopyWith<$Res>(_self.summonerLevel, (value) {
    return _then(_self.copyWith(summonerLevel: value));
  });
}
}


/// Adds pattern-matching-related methods to [EconomyFile].
extension EconomyFilePatterns on EconomyFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EconomyFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EconomyFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EconomyFile value)  $default,){
final _that = this;
switch (_that) {
case _EconomyFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EconomyFile value)?  $default,){
final _that = this;
switch (_that) {
case _EconomyFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  int version,  OfferingsRules offerings,  XpGold xpGold,  OreRules ore,  SigilRules sigils,  CrestRules crests,  DustRules dust,  CoreRules cores,  RelicRules relics,  SkillUpgradeCost skillUpgrade,  ShinyTransfer shinyTransfer,  Map<String, List<String>> raidGearDrops,  RaidTickets raidTickets,  FriendshipRules friendship,  FateThreadRules fateThreads,  EggRules eggs,  BeastSpiritRules beastSpirit,  Map<int, int> petSellGold,  OfflineRules offline,  PassXpRules passXp,  SummonerLevelRules summonerLevel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EconomyFile() when $default != null:
return $default(_that.schema,_that.dataVersion,_that.source,_that.version,_that.offerings,_that.xpGold,_that.ore,_that.sigils,_that.crests,_that.dust,_that.cores,_that.relics,_that.skillUpgrade,_that.shinyTransfer,_that.raidGearDrops,_that.raidTickets,_that.friendship,_that.fateThreads,_that.eggs,_that.beastSpirit,_that.petSellGold,_that.offline,_that.passXp,_that.summonerLevel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  int version,  OfferingsRules offerings,  XpGold xpGold,  OreRules ore,  SigilRules sigils,  CrestRules crests,  DustRules dust,  CoreRules cores,  RelicRules relics,  SkillUpgradeCost skillUpgrade,  ShinyTransfer shinyTransfer,  Map<String, List<String>> raidGearDrops,  RaidTickets raidTickets,  FriendshipRules friendship,  FateThreadRules fateThreads,  EggRules eggs,  BeastSpiritRules beastSpirit,  Map<int, int> petSellGold,  OfflineRules offline,  PassXpRules passXp,  SummonerLevelRules summonerLevel)  $default,) {final _that = this;
switch (_that) {
case _EconomyFile():
return $default(_that.schema,_that.dataVersion,_that.source,_that.version,_that.offerings,_that.xpGold,_that.ore,_that.sigils,_that.crests,_that.dust,_that.cores,_that.relics,_that.skillUpgrade,_that.shinyTransfer,_that.raidGearDrops,_that.raidTickets,_that.friendship,_that.fateThreads,_that.eggs,_that.beastSpirit,_that.petSellGold,_that.offline,_that.passXp,_that.summonerLevel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: r'$schema')  String schema,  String dataVersion,  String source,  int version,  OfferingsRules offerings,  XpGold xpGold,  OreRules ore,  SigilRules sigils,  CrestRules crests,  DustRules dust,  CoreRules cores,  RelicRules relics,  SkillUpgradeCost skillUpgrade,  ShinyTransfer shinyTransfer,  Map<String, List<String>> raidGearDrops,  RaidTickets raidTickets,  FriendshipRules friendship,  FateThreadRules fateThreads,  EggRules eggs,  BeastSpiritRules beastSpirit,  Map<int, int> petSellGold,  OfflineRules offline,  PassXpRules passXp,  SummonerLevelRules summonerLevel)?  $default,) {final _that = this;
switch (_that) {
case _EconomyFile() when $default != null:
return $default(_that.schema,_that.dataVersion,_that.source,_that.version,_that.offerings,_that.xpGold,_that.ore,_that.sigils,_that.crests,_that.dust,_that.cores,_that.relics,_that.skillUpgrade,_that.shinyTransfer,_that.raidGearDrops,_that.raidTickets,_that.friendship,_that.fateThreads,_that.eggs,_that.beastSpirit,_that.petSellGold,_that.offline,_that.passXp,_that.summonerLevel);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EconomyFile implements EconomyFile {
  const _EconomyFile({@JsonKey(name: r'$schema') required this.schema, required this.dataVersion, required this.source, required this.version, required this.offerings, required this.xpGold, required this.ore, required this.sigils, required this.crests, required this.dust, required this.cores, required this.relics, required this.skillUpgrade, required this.shinyTransfer, required  Map<String, List<String>> raidGearDrops, required this.raidTickets, required this.friendship, required this.fateThreads, required this.eggs, required this.beastSpirit, required  Map<int, int> petSellGold, required this.offline, required this.passXp, required this.summonerLevel}): _raidGearDrops = raidGearDrops,_petSellGold = petSellGold;
  factory _EconomyFile.fromJson(Map<String, dynamic> json) => _$EconomyFileFromJson(json);

@override@JsonKey(name: r'$schema') final  String schema;
@override final  String dataVersion;
@override final  String source;
@override final  int version;
@override final  OfferingsRules offerings;
@override final  XpGold xpGold;
@override final  OreRules ore;
@override final  SigilRules sigils;
@override final  CrestRules crests;
@override final  DustRules dust;
@override final  CoreRules cores;
@override final  RelicRules relics;
@override final  SkillUpgradeCost skillUpgrade;
@override final  ShinyTransfer shinyTransfer;
 final  Map<String, List<String>> _raidGearDrops;
@override Map<String, List<String>> get raidGearDrops {
  if (_raidGearDrops is EqualUnmodifiableMapView) return _raidGearDrops;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_raidGearDrops);
}

@override final  RaidTickets raidTickets;
@override final  FriendshipRules friendship;
@override final  FateThreadRules fateThreads;
@override final  EggRules eggs;
@override final  BeastSpiritRules beastSpirit;
 final  Map<int, int> _petSellGold;
@override Map<int, int> get petSellGold {
  if (_petSellGold is EqualUnmodifiableMapView) return _petSellGold;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_petSellGold);
}

@override final  OfflineRules offline;
@override final  PassXpRules passXp;
@override final  SummonerLevelRules summonerLevel;

/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EconomyFileCopyWith<_EconomyFile> get copyWith => __$EconomyFileCopyWithImpl<_EconomyFile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EconomyFileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EconomyFile&&(identical(other.schema, schema) || other.schema == schema)&&(identical(other.dataVersion, dataVersion) || other.dataVersion == dataVersion)&&(identical(other.source, source) || other.source == source)&&(identical(other.version, version) || other.version == version)&&(identical(other.offerings, offerings) || other.offerings == offerings)&&(identical(other.xpGold, xpGold) || other.xpGold == xpGold)&&(identical(other.ore, ore) || other.ore == ore)&&(identical(other.sigils, sigils) || other.sigils == sigils)&&(identical(other.crests, crests) || other.crests == crests)&&(identical(other.dust, dust) || other.dust == dust)&&(identical(other.cores, cores) || other.cores == cores)&&(identical(other.relics, relics) || other.relics == relics)&&(identical(other.skillUpgrade, skillUpgrade) || other.skillUpgrade == skillUpgrade)&&(identical(other.shinyTransfer, shinyTransfer) || other.shinyTransfer == shinyTransfer)&&const DeepCollectionEquality().equals(other.raidGearDrops, _raidGearDrops)&&(identical(other.raidTickets, raidTickets) || other.raidTickets == raidTickets)&&(identical(other.friendship, friendship) || other.friendship == friendship)&&(identical(other.fateThreads, fateThreads) || other.fateThreads == fateThreads)&&(identical(other.eggs, eggs) || other.eggs == eggs)&&(identical(other.beastSpirit, beastSpirit) || other.beastSpirit == beastSpirit)&&const DeepCollectionEquality().equals(other.petSellGold, _petSellGold)&&(identical(other.offline, offline) || other.offline == offline)&&(identical(other.passXp, passXp) || other.passXp == passXp)&&(identical(other.summonerLevel, summonerLevel) || other.summonerLevel == summonerLevel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,schema,dataVersion,source,version,offerings,xpGold,ore,sigils,crests,dust,cores,relics,skillUpgrade,shinyTransfer,const DeepCollectionEquality().hash(_raidGearDrops),raidTickets,friendship,fateThreads,eggs,beastSpirit,const DeepCollectionEquality().hash(_petSellGold),offline,passXp,summonerLevel]);
}

@override
String toString() {
    return 'EconomyFile(schema: $schema, dataVersion: $dataVersion, source: $source, version: $version, offerings: $offerings, xpGold: $xpGold, ore: $ore, sigils: $sigils, crests: $crests, dust: $dust, cores: $cores, relics: $relics, skillUpgrade: $skillUpgrade, shinyTransfer: $shinyTransfer, raidGearDrops: $raidGearDrops, raidTickets: $raidTickets, friendship: $friendship, fateThreads: $fateThreads, eggs: $eggs, beastSpirit: $beastSpirit, petSellGold: $petSellGold, offline: $offline, passXp: $passXp, summonerLevel: $summonerLevel)';
}


}

/// @nodoc
abstract mixin class _$EconomyFileCopyWith<$Res> implements $EconomyFileCopyWith<$Res> {
  factory _$EconomyFileCopyWith(_EconomyFile value, $Res Function(_EconomyFile) _then) = __$EconomyFileCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: r'$schema') String schema, String dataVersion, String source, int version, OfferingsRules offerings, XpGold xpGold, OreRules ore, SigilRules sigils, CrestRules crests, DustRules dust, CoreRules cores, RelicRules relics, SkillUpgradeCost skillUpgrade, ShinyTransfer shinyTransfer, Map<String, List<String>> raidGearDrops, RaidTickets raidTickets, FriendshipRules friendship, FateThreadRules fateThreads, EggRules eggs, BeastSpiritRules beastSpirit, Map<int, int> petSellGold, OfflineRules offline, PassXpRules passXp, SummonerLevelRules summonerLevel
});


@override $OfferingsRulesCopyWith<$Res> get offerings;@override $XpGoldCopyWith<$Res> get xpGold;@override $OreRulesCopyWith<$Res> get ore;@override $SigilRulesCopyWith<$Res> get sigils;@override $CrestRulesCopyWith<$Res> get crests;@override $DustRulesCopyWith<$Res> get dust;@override $CoreRulesCopyWith<$Res> get cores;@override $RelicRulesCopyWith<$Res> get relics;@override $SkillUpgradeCostCopyWith<$Res> get skillUpgrade;@override $ShinyTransferCopyWith<$Res> get shinyTransfer;@override $RaidTicketsCopyWith<$Res> get raidTickets;@override $FriendshipRulesCopyWith<$Res> get friendship;@override $FateThreadRulesCopyWith<$Res> get fateThreads;@override $EggRulesCopyWith<$Res> get eggs;@override $BeastSpiritRulesCopyWith<$Res> get beastSpirit;@override $OfflineRulesCopyWith<$Res> get offline;@override $PassXpRulesCopyWith<$Res> get passXp;@override $SummonerLevelRulesCopyWith<$Res> get summonerLevel;

}
/// @nodoc
class __$EconomyFileCopyWithImpl<$Res>
    implements _$EconomyFileCopyWith<$Res> {
  __$EconomyFileCopyWithImpl(this._self, this._then);

  final _EconomyFile _self;
  final $Res Function(_EconomyFile) _then;

/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schema = null,Object? dataVersion = null,Object? source = null,Object? version = null,Object? offerings = null,Object? xpGold = null,Object? ore = null,Object? sigils = null,Object? crests = null,Object? dust = null,Object? cores = null,Object? relics = null,Object? skillUpgrade = null,Object? shinyTransfer = null,Object? raidGearDrops = null,Object? raidTickets = null,Object? friendship = null,Object? fateThreads = null,Object? eggs = null,Object? beastSpirit = null,Object? petSellGold = null,Object? offline = null,Object? passXp = null,Object? summonerLevel = null,}) {
  return _then(_EconomyFile(
schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as String,dataVersion: null == dataVersion ? _self.dataVersion : dataVersion // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,offerings: null == offerings ? _self.offerings : offerings // ignore: cast_nullable_to_non_nullable
as OfferingsRules,xpGold: null == xpGold ? _self.xpGold : xpGold // ignore: cast_nullable_to_non_nullable
as XpGold,ore: null == ore ? _self.ore : ore // ignore: cast_nullable_to_non_nullable
as OreRules,sigils: null == sigils ? _self.sigils : sigils // ignore: cast_nullable_to_non_nullable
as SigilRules,crests: null == crests ? _self.crests : crests // ignore: cast_nullable_to_non_nullable
as CrestRules,dust: null == dust ? _self.dust : dust // ignore: cast_nullable_to_non_nullable
as DustRules,cores: null == cores ? _self.cores : cores // ignore: cast_nullable_to_non_nullable
as CoreRules,relics: null == relics ? _self.relics : relics // ignore: cast_nullable_to_non_nullable
as RelicRules,skillUpgrade: null == skillUpgrade ? _self.skillUpgrade : skillUpgrade // ignore: cast_nullable_to_non_nullable
as SkillUpgradeCost,shinyTransfer: null == shinyTransfer ? _self.shinyTransfer : shinyTransfer // ignore: cast_nullable_to_non_nullable
as ShinyTransfer,raidGearDrops: null == raidGearDrops ? _self._raidGearDrops : raidGearDrops // ignore: cast_nullable_to_non_nullable
as Map<String, List<String>>,raidTickets: null == raidTickets ? _self.raidTickets : raidTickets // ignore: cast_nullable_to_non_nullable
as RaidTickets,friendship: null == friendship ? _self.friendship : friendship // ignore: cast_nullable_to_non_nullable
as FriendshipRules,fateThreads: null == fateThreads ? _self.fateThreads : fateThreads // ignore: cast_nullable_to_non_nullable
as FateThreadRules,eggs: null == eggs ? _self.eggs : eggs // ignore: cast_nullable_to_non_nullable
as EggRules,beastSpirit: null == beastSpirit ? _self.beastSpirit : beastSpirit // ignore: cast_nullable_to_non_nullable
as BeastSpiritRules,petSellGold: null == petSellGold ? _self._petSellGold : petSellGold // ignore: cast_nullable_to_non_nullable
as Map<int, int>,offline: null == offline ? _self.offline : offline // ignore: cast_nullable_to_non_nullable
as OfflineRules,passXp: null == passXp ? _self.passXp : passXp // ignore: cast_nullable_to_non_nullable
as PassXpRules,summonerLevel: null == summonerLevel ? _self.summonerLevel : summonerLevel // ignore: cast_nullable_to_non_nullable
as SummonerLevelRules,
  ));
}

/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OfferingsRulesCopyWith<$Res> get offerings {
  
  return $OfferingsRulesCopyWith<$Res>(_self.offerings, (value) {
    return _then(_self.copyWith(offerings: value));
  });
}/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$XpGoldCopyWith<$Res> get xpGold {
  
  return $XpGoldCopyWith<$Res>(_self.xpGold, (value) {
    return _then(_self.copyWith(xpGold: value));
  });
}/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OreRulesCopyWith<$Res> get ore {
  
  return $OreRulesCopyWith<$Res>(_self.ore, (value) {
    return _then(_self.copyWith(ore: value));
  });
}/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SigilRulesCopyWith<$Res> get sigils {
  
  return $SigilRulesCopyWith<$Res>(_self.sigils, (value) {
    return _then(_self.copyWith(sigils: value));
  });
}/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CrestRulesCopyWith<$Res> get crests {
  
  return $CrestRulesCopyWith<$Res>(_self.crests, (value) {
    return _then(_self.copyWith(crests: value));
  });
}/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DustRulesCopyWith<$Res> get dust {
  
  return $DustRulesCopyWith<$Res>(_self.dust, (value) {
    return _then(_self.copyWith(dust: value));
  });
}/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoreRulesCopyWith<$Res> get cores {
  
  return $CoreRulesCopyWith<$Res>(_self.cores, (value) {
    return _then(_self.copyWith(cores: value));
  });
}/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RelicRulesCopyWith<$Res> get relics {
  
  return $RelicRulesCopyWith<$Res>(_self.relics, (value) {
    return _then(_self.copyWith(relics: value));
  });
}/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SkillUpgradeCostCopyWith<$Res> get skillUpgrade {
  
  return $SkillUpgradeCostCopyWith<$Res>(_self.skillUpgrade, (value) {
    return _then(_self.copyWith(skillUpgrade: value));
  });
}/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShinyTransferCopyWith<$Res> get shinyTransfer {
  
  return $ShinyTransferCopyWith<$Res>(_self.shinyTransfer, (value) {
    return _then(_self.copyWith(shinyTransfer: value));
  });
}/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RaidTicketsCopyWith<$Res> get raidTickets {
  
  return $RaidTicketsCopyWith<$Res>(_self.raidTickets, (value) {
    return _then(_self.copyWith(raidTickets: value));
  });
}/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FriendshipRulesCopyWith<$Res> get friendship {
  
  return $FriendshipRulesCopyWith<$Res>(_self.friendship, (value) {
    return _then(_self.copyWith(friendship: value));
  });
}/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FateThreadRulesCopyWith<$Res> get fateThreads {
  
  return $FateThreadRulesCopyWith<$Res>(_self.fateThreads, (value) {
    return _then(_self.copyWith(fateThreads: value));
  });
}/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EggRulesCopyWith<$Res> get eggs {
  
  return $EggRulesCopyWith<$Res>(_self.eggs, (value) {
    return _then(_self.copyWith(eggs: value));
  });
}/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BeastSpiritRulesCopyWith<$Res> get beastSpirit {
  
  return $BeastSpiritRulesCopyWith<$Res>(_self.beastSpirit, (value) {
    return _then(_self.copyWith(beastSpirit: value));
  });
}/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OfflineRulesCopyWith<$Res> get offline {
  
  return $OfflineRulesCopyWith<$Res>(_self.offline, (value) {
    return _then(_self.copyWith(offline: value));
  });
}/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PassXpRulesCopyWith<$Res> get passXp {
  
  return $PassXpRulesCopyWith<$Res>(_self.passXp, (value) {
    return _then(_self.copyWith(passXp: value));
  });
}/// Create a copy of EconomyFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SummonerLevelRulesCopyWith<$Res> get summonerLevel {
  
  return $SummonerLevelRulesCopyWith<$Res>(_self.summonerLevel, (value) {
    return _then(_self.copyWith(summonerLevel: value));
  });
}
}


/// @nodoc
mixin _$GrowthCurve {

 double get base; double get growth;
/// Create a copy of GrowthCurve
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GrowthCurveCopyWith<GrowthCurve> get copyWith => _$GrowthCurveCopyWithImpl<GrowthCurve>(this as GrowthCurve, _$identity);

  /// Serializes this GrowthCurve to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GrowthCurve;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GrowthCurve&&(identical(other.base, _this.base) || other.base == _this.base)&&(identical(other.growth, _this.growth) || other.growth == _this.growth));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GrowthCurve;
  return Object.hash(runtimeType,_this.base,_this.growth);
}

@override
String toString() {
  final _this = this as GrowthCurve;
  return 'GrowthCurve(base: ${_this.base}, growth: ${_this.growth})';
}


}

/// @nodoc
abstract mixin class $GrowthCurveCopyWith<$Res>  {
  factory $GrowthCurveCopyWith(GrowthCurve value, $Res Function(GrowthCurve) _then) = _$GrowthCurveCopyWithImpl;
@useResult
$Res call({
 double base, double growth
});




}
/// @nodoc
class _$GrowthCurveCopyWithImpl<$Res>
    implements $GrowthCurveCopyWith<$Res> {
  _$GrowthCurveCopyWithImpl(this._self, this._then);

  final GrowthCurve _self;
  final $Res Function(GrowthCurve) _then;

/// Create a copy of GrowthCurve
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? base = null,Object? growth = null,}) {
  return _then(GrowthCurve(
base: null == base ? _self.base : base // ignore: cast_nullable_to_non_nullable
as double,growth: null == growth ? _self.growth : growth // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [GrowthCurve].
extension GrowthCurvePatterns on GrowthCurve {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GrowthCurve value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GrowthCurve() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GrowthCurve value)  $default,){
final _that = this;
switch (_that) {
case _GrowthCurve():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GrowthCurve value)?  $default,){
final _that = this;
switch (_that) {
case _GrowthCurve() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double base,  double growth)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GrowthCurve() when $default != null:
return $default(_that.base,_that.growth);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double base,  double growth)  $default,) {final _that = this;
switch (_that) {
case _GrowthCurve():
return $default(_that.base,_that.growth);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double base,  double growth)?  $default,) {final _that = this;
switch (_that) {
case _GrowthCurve() when $default != null:
return $default(_that.base,_that.growth);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GrowthCurve implements GrowthCurve {
  const _GrowthCurve({required this.base, required this.growth});
  factory _GrowthCurve.fromJson(Map<String, dynamic> json) => _$GrowthCurveFromJson(json);

@override final  double base;
@override final  double growth;

/// Create a copy of GrowthCurve
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GrowthCurveCopyWith<_GrowthCurve> get copyWith => __$GrowthCurveCopyWithImpl<_GrowthCurve>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GrowthCurveToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GrowthCurve&&(identical(other.base, base) || other.base == base)&&(identical(other.growth, growth) || other.growth == growth));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,base,growth);
}

@override
String toString() {
    return 'GrowthCurve(base: $base, growth: $growth)';
}


}

/// @nodoc
abstract mixin class _$GrowthCurveCopyWith<$Res> implements $GrowthCurveCopyWith<$Res> {
  factory _$GrowthCurveCopyWith(_GrowthCurve value, $Res Function(_GrowthCurve) _then) = __$GrowthCurveCopyWithImpl;
@override @useResult
$Res call({
 double base, double growth
});




}
/// @nodoc
class __$GrowthCurveCopyWithImpl<$Res>
    implements _$GrowthCurveCopyWith<$Res> {
  __$GrowthCurveCopyWithImpl(this._self, this._then);

  final _GrowthCurve _self;
  final $Res Function(_GrowthCurve) _then;

/// Create a copy of GrowthCurve
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? base = null,Object? growth = null,}) {
  return _then(_GrowthCurve(
base: null == base ? _self.base : base // ignore: cast_nullable_to_non_nullable
as double,growth: null == growth ? _self.growth : growth // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$OfferingsRules {

 GrowthCurve get waveValue; InfiniteOfferings get infinite; num get storyReplayW; StoryFirstClear get storyFirstClear; num get legendW;/// Raid tier → multiple of W(D).
 Map<String, num> get raidW; num get infiniteFirstMilestoneW;/// Chapters cleared ("0"–"4") → daily cap (economy §3.2).
 Map<int, int> get dailyCapByChaptersCleared; List<String> get capCounts; double get manualUltBonus; AdBoost get adBoost;
/// Create a copy of OfferingsRules
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OfferingsRulesCopyWith<OfferingsRules> get copyWith => _$OfferingsRulesCopyWithImpl<OfferingsRules>(this as OfferingsRules, _$identity);

  /// Serializes this OfferingsRules to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OfferingsRules;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OfferingsRules&&(identical(other.waveValue, _this.waveValue) || other.waveValue == _this.waveValue)&&(identical(other.infinite, _this.infinite) || other.infinite == _this.infinite)&&(identical(other.storyReplayW, _this.storyReplayW) || other.storyReplayW == _this.storyReplayW)&&(identical(other.storyFirstClear, _this.storyFirstClear) || other.storyFirstClear == _this.storyFirstClear)&&(identical(other.legendW, _this.legendW) || other.legendW == _this.legendW)&&const DeepCollectionEquality().equals(other.raidW, _this.raidW)&&(identical(other.infiniteFirstMilestoneW, _this.infiniteFirstMilestoneW) || other.infiniteFirstMilestoneW == _this.infiniteFirstMilestoneW)&&const DeepCollectionEquality().equals(other.dailyCapByChaptersCleared, _this.dailyCapByChaptersCleared)&&const DeepCollectionEquality().equals(other.capCounts, _this.capCounts)&&(identical(other.manualUltBonus, _this.manualUltBonus) || other.manualUltBonus == _this.manualUltBonus)&&(identical(other.adBoost, _this.adBoost) || other.adBoost == _this.adBoost));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OfferingsRules;
  return Object.hash(runtimeType,_this.waveValue,_this.infinite,_this.storyReplayW,_this.storyFirstClear,_this.legendW,const DeepCollectionEquality().hash(_this.raidW),_this.infiniteFirstMilestoneW,const DeepCollectionEquality().hash(_this.dailyCapByChaptersCleared),const DeepCollectionEquality().hash(_this.capCounts),_this.manualUltBonus,_this.adBoost);
}

@override
String toString() {
  final _this = this as OfferingsRules;
  return 'OfferingsRules(waveValue: ${_this.waveValue}, infinite: ${_this.infinite}, storyReplayW: ${_this.storyReplayW}, storyFirstClear: ${_this.storyFirstClear}, legendW: ${_this.legendW}, raidW: ${_this.raidW}, infiniteFirstMilestoneW: ${_this.infiniteFirstMilestoneW}, dailyCapByChaptersCleared: ${_this.dailyCapByChaptersCleared}, capCounts: ${_this.capCounts}, manualUltBonus: ${_this.manualUltBonus}, adBoost: ${_this.adBoost})';
}


}

/// @nodoc
abstract mixin class $OfferingsRulesCopyWith<$Res>  {
  factory $OfferingsRulesCopyWith(OfferingsRules value, $Res Function(OfferingsRules) _then) = _$OfferingsRulesCopyWithImpl;
@useResult
$Res call({
 GrowthCurve waveValue, InfiniteOfferings infinite, num storyReplayW, StoryFirstClear storyFirstClear, num legendW, Map<String, num> raidW, num infiniteFirstMilestoneW, Map<int, int> dailyCapByChaptersCleared, List<String> capCounts, double manualUltBonus, AdBoost adBoost
});


$GrowthCurveCopyWith<$Res> get waveValue;$InfiniteOfferingsCopyWith<$Res> get infinite;$StoryFirstClearCopyWith<$Res> get storyFirstClear;$AdBoostCopyWith<$Res> get adBoost;

}
/// @nodoc
class _$OfferingsRulesCopyWithImpl<$Res>
    implements $OfferingsRulesCopyWith<$Res> {
  _$OfferingsRulesCopyWithImpl(this._self, this._then);

  final OfferingsRules _self;
  final $Res Function(OfferingsRules) _then;

/// Create a copy of OfferingsRules
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? waveValue = null,Object? infinite = null,Object? storyReplayW = null,Object? storyFirstClear = null,Object? legendW = null,Object? raidW = null,Object? infiniteFirstMilestoneW = null,Object? dailyCapByChaptersCleared = null,Object? capCounts = null,Object? manualUltBonus = null,Object? adBoost = null,}) {
  return _then(OfferingsRules(
waveValue: null == waveValue ? _self.waveValue : waveValue // ignore: cast_nullable_to_non_nullable
as GrowthCurve,infinite: null == infinite ? _self.infinite : infinite // ignore: cast_nullable_to_non_nullable
as InfiniteOfferings,storyReplayW: null == storyReplayW ? _self.storyReplayW : storyReplayW // ignore: cast_nullable_to_non_nullable
as num,storyFirstClear: null == storyFirstClear ? _self.storyFirstClear : storyFirstClear // ignore: cast_nullable_to_non_nullable
as StoryFirstClear,legendW: null == legendW ? _self.legendW : legendW // ignore: cast_nullable_to_non_nullable
as num,raidW: null == raidW ? _self.raidW : raidW // ignore: cast_nullable_to_non_nullable
as Map<String, num>,infiniteFirstMilestoneW: null == infiniteFirstMilestoneW ? _self.infiniteFirstMilestoneW : infiniteFirstMilestoneW // ignore: cast_nullable_to_non_nullable
as num,dailyCapByChaptersCleared: null == dailyCapByChaptersCleared ? _self.dailyCapByChaptersCleared : dailyCapByChaptersCleared // ignore: cast_nullable_to_non_nullable
as Map<int, int>,capCounts: null == capCounts ? _self.capCounts : capCounts // ignore: cast_nullable_to_non_nullable
as List<String>,manualUltBonus: null == manualUltBonus ? _self.manualUltBonus : manualUltBonus // ignore: cast_nullable_to_non_nullable
as double,adBoost: null == adBoost ? _self.adBoost : adBoost // ignore: cast_nullable_to_non_nullable
as AdBoost,
  ));
}
/// Create a copy of OfferingsRules
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GrowthCurveCopyWith<$Res> get waveValue {
  
  return $GrowthCurveCopyWith<$Res>(_self.waveValue, (value) {
    return _then(_self.copyWith(waveValue: value));
  });
}/// Create a copy of OfferingsRules
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InfiniteOfferingsCopyWith<$Res> get infinite {
  
  return $InfiniteOfferingsCopyWith<$Res>(_self.infinite, (value) {
    return _then(_self.copyWith(infinite: value));
  });
}/// Create a copy of OfferingsRules
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StoryFirstClearCopyWith<$Res> get storyFirstClear {
  
  return $StoryFirstClearCopyWith<$Res>(_self.storyFirstClear, (value) {
    return _then(_self.copyWith(storyFirstClear: value));
  });
}/// Create a copy of OfferingsRules
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AdBoostCopyWith<$Res> get adBoost {
  
  return $AdBoostCopyWith<$Res>(_self.adBoost, (value) {
    return _then(_self.copyWith(adBoost: value));
  });
}
}


/// Adds pattern-matching-related methods to [OfferingsRules].
extension OfferingsRulesPatterns on OfferingsRules {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OfferingsRules value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OfferingsRules() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OfferingsRules value)  $default,){
final _that = this;
switch (_that) {
case _OfferingsRules():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OfferingsRules value)?  $default,){
final _that = this;
switch (_that) {
case _OfferingsRules() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( GrowthCurve waveValue,  InfiniteOfferings infinite,  num storyReplayW,  StoryFirstClear storyFirstClear,  num legendW,  Map<String, num> raidW,  num infiniteFirstMilestoneW,  Map<int, int> dailyCapByChaptersCleared,  List<String> capCounts,  double manualUltBonus,  AdBoost adBoost)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OfferingsRules() when $default != null:
return $default(_that.waveValue,_that.infinite,_that.storyReplayW,_that.storyFirstClear,_that.legendW,_that.raidW,_that.infiniteFirstMilestoneW,_that.dailyCapByChaptersCleared,_that.capCounts,_that.manualUltBonus,_that.adBoost);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( GrowthCurve waveValue,  InfiniteOfferings infinite,  num storyReplayW,  StoryFirstClear storyFirstClear,  num legendW,  Map<String, num> raidW,  num infiniteFirstMilestoneW,  Map<int, int> dailyCapByChaptersCleared,  List<String> capCounts,  double manualUltBonus,  AdBoost adBoost)  $default,) {final _that = this;
switch (_that) {
case _OfferingsRules():
return $default(_that.waveValue,_that.infinite,_that.storyReplayW,_that.storyFirstClear,_that.legendW,_that.raidW,_that.infiniteFirstMilestoneW,_that.dailyCapByChaptersCleared,_that.capCounts,_that.manualUltBonus,_that.adBoost);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( GrowthCurve waveValue,  InfiniteOfferings infinite,  num storyReplayW,  StoryFirstClear storyFirstClear,  num legendW,  Map<String, num> raidW,  num infiniteFirstMilestoneW,  Map<int, int> dailyCapByChaptersCleared,  List<String> capCounts,  double manualUltBonus,  AdBoost adBoost)?  $default,) {final _that = this;
switch (_that) {
case _OfferingsRules() when $default != null:
return $default(_that.waveValue,_that.infinite,_that.storyReplayW,_that.storyFirstClear,_that.legendW,_that.raidW,_that.infiniteFirstMilestoneW,_that.dailyCapByChaptersCleared,_that.capCounts,_that.manualUltBonus,_that.adBoost);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OfferingsRules implements OfferingsRules {
  const _OfferingsRules({required this.waveValue, required this.infinite, required this.storyReplayW, required this.storyFirstClear, required this.legendW, required  Map<String, num> raidW, required this.infiniteFirstMilestoneW, required  Map<int, int> dailyCapByChaptersCleared, required  List<String> capCounts, required this.manualUltBonus, required this.adBoost}): _raidW = raidW,_dailyCapByChaptersCleared = dailyCapByChaptersCleared,_capCounts = capCounts;
  factory _OfferingsRules.fromJson(Map<String, dynamic> json) => _$OfferingsRulesFromJson(json);

@override final  GrowthCurve waveValue;
@override final  InfiniteOfferings infinite;
@override final  num storyReplayW;
@override final  StoryFirstClear storyFirstClear;
@override final  num legendW;
/// Raid tier → multiple of W(D).
 final  Map<String, num> _raidW;
/// Raid tier → multiple of W(D).
@override Map<String, num> get raidW {
  if (_raidW is EqualUnmodifiableMapView) return _raidW;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_raidW);
}

@override final  num infiniteFirstMilestoneW;
/// Chapters cleared ("0"–"4") → daily cap (economy §3.2).
 final  Map<int, int> _dailyCapByChaptersCleared;
/// Chapters cleared ("0"–"4") → daily cap (economy §3.2).
@override Map<int, int> get dailyCapByChaptersCleared {
  if (_dailyCapByChaptersCleared is EqualUnmodifiableMapView) return _dailyCapByChaptersCleared;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_dailyCapByChaptersCleared);
}

 final  List<String> _capCounts;
@override List<String> get capCounts {
  if (_capCounts is EqualUnmodifiableListView) return _capCounts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_capCounts);
}

@override final  double manualUltBonus;
@override final  AdBoost adBoost;

/// Create a copy of OfferingsRules
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OfferingsRulesCopyWith<_OfferingsRules> get copyWith => __$OfferingsRulesCopyWithImpl<_OfferingsRules>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OfferingsRulesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OfferingsRules&&(identical(other.waveValue, waveValue) || other.waveValue == waveValue)&&(identical(other.infinite, infinite) || other.infinite == infinite)&&(identical(other.storyReplayW, storyReplayW) || other.storyReplayW == storyReplayW)&&(identical(other.storyFirstClear, storyFirstClear) || other.storyFirstClear == storyFirstClear)&&(identical(other.legendW, legendW) || other.legendW == legendW)&&const DeepCollectionEquality().equals(other.raidW, _raidW)&&(identical(other.infiniteFirstMilestoneW, infiniteFirstMilestoneW) || other.infiniteFirstMilestoneW == infiniteFirstMilestoneW)&&const DeepCollectionEquality().equals(other.dailyCapByChaptersCleared, _dailyCapByChaptersCleared)&&const DeepCollectionEquality().equals(other.capCounts, _capCounts)&&(identical(other.manualUltBonus, manualUltBonus) || other.manualUltBonus == manualUltBonus)&&(identical(other.adBoost, adBoost) || other.adBoost == adBoost));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,waveValue,infinite,storyReplayW,storyFirstClear,legendW,const DeepCollectionEquality().hash(_raidW),infiniteFirstMilestoneW,const DeepCollectionEquality().hash(_dailyCapByChaptersCleared),const DeepCollectionEquality().hash(_capCounts),manualUltBonus,adBoost);
}

@override
String toString() {
    return 'OfferingsRules(waveValue: $waveValue, infinite: $infinite, storyReplayW: $storyReplayW, storyFirstClear: $storyFirstClear, legendW: $legendW, raidW: $raidW, infiniteFirstMilestoneW: $infiniteFirstMilestoneW, dailyCapByChaptersCleared: $dailyCapByChaptersCleared, capCounts: $capCounts, manualUltBonus: $manualUltBonus, adBoost: $adBoost)';
}


}

/// @nodoc
abstract mixin class _$OfferingsRulesCopyWith<$Res> implements $OfferingsRulesCopyWith<$Res> {
  factory _$OfferingsRulesCopyWith(_OfferingsRules value, $Res Function(_OfferingsRules) _then) = __$OfferingsRulesCopyWithImpl;
@override @useResult
$Res call({
 GrowthCurve waveValue, InfiniteOfferings infinite, num storyReplayW, StoryFirstClear storyFirstClear, num legendW, Map<String, num> raidW, num infiniteFirstMilestoneW, Map<int, int> dailyCapByChaptersCleared, List<String> capCounts, double manualUltBonus, AdBoost adBoost
});


@override $GrowthCurveCopyWith<$Res> get waveValue;@override $InfiniteOfferingsCopyWith<$Res> get infinite;@override $StoryFirstClearCopyWith<$Res> get storyFirstClear;@override $AdBoostCopyWith<$Res> get adBoost;

}
/// @nodoc
class __$OfferingsRulesCopyWithImpl<$Res>
    implements _$OfferingsRulesCopyWith<$Res> {
  __$OfferingsRulesCopyWithImpl(this._self, this._then);

  final _OfferingsRules _self;
  final $Res Function(_OfferingsRules) _then;

/// Create a copy of OfferingsRules
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? waveValue = null,Object? infinite = null,Object? storyReplayW = null,Object? storyFirstClear = null,Object? legendW = null,Object? raidW = null,Object? infiniteFirstMilestoneW = null,Object? dailyCapByChaptersCleared = null,Object? capCounts = null,Object? manualUltBonus = null,Object? adBoost = null,}) {
  return _then(_OfferingsRules(
waveValue: null == waveValue ? _self.waveValue : waveValue // ignore: cast_nullable_to_non_nullable
as GrowthCurve,infinite: null == infinite ? _self.infinite : infinite // ignore: cast_nullable_to_non_nullable
as InfiniteOfferings,storyReplayW: null == storyReplayW ? _self.storyReplayW : storyReplayW // ignore: cast_nullable_to_non_nullable
as num,storyFirstClear: null == storyFirstClear ? _self.storyFirstClear : storyFirstClear // ignore: cast_nullable_to_non_nullable
as StoryFirstClear,legendW: null == legendW ? _self.legendW : legendW // ignore: cast_nullable_to_non_nullable
as num,raidW: null == raidW ? _self._raidW : raidW // ignore: cast_nullable_to_non_nullable
as Map<String, num>,infiniteFirstMilestoneW: null == infiniteFirstMilestoneW ? _self.infiniteFirstMilestoneW : infiniteFirstMilestoneW // ignore: cast_nullable_to_non_nullable
as num,dailyCapByChaptersCleared: null == dailyCapByChaptersCleared ? _self._dailyCapByChaptersCleared : dailyCapByChaptersCleared // ignore: cast_nullable_to_non_nullable
as Map<int, int>,capCounts: null == capCounts ? _self._capCounts : capCounts // ignore: cast_nullable_to_non_nullable
as List<String>,manualUltBonus: null == manualUltBonus ? _self.manualUltBonus : manualUltBonus // ignore: cast_nullable_to_non_nullable
as double,adBoost: null == adBoost ? _self.adBoost : adBoost // ignore: cast_nullable_to_non_nullable
as AdBoost,
  ));
}

/// Create a copy of OfferingsRules
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GrowthCurveCopyWith<$Res> get waveValue {
  
  return $GrowthCurveCopyWith<$Res>(_self.waveValue, (value) {
    return _then(_self.copyWith(waveValue: value));
  });
}/// Create a copy of OfferingsRules
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InfiniteOfferingsCopyWith<$Res> get infinite {
  
  return $InfiniteOfferingsCopyWith<$Res>(_self.infinite, (value) {
    return _then(_self.copyWith(infinite: value));
  });
}/// Create a copy of OfferingsRules
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StoryFirstClearCopyWith<$Res> get storyFirstClear {
  
  return $StoryFirstClearCopyWith<$Res>(_self.storyFirstClear, (value) {
    return _then(_self.copyWith(storyFirstClear: value));
  });
}/// Create a copy of OfferingsRules
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AdBoostCopyWith<$Res> get adBoost {
  
  return $AdBoostCopyWith<$Res>(_self.adBoost, (value) {
    return _then(_self.copyWith(adBoost: value));
  });
}
}


/// @nodoc
mixin _$InfiniteOfferings {

 num get perWaveW; int get bossWaveEvery; num get bossWaveMult;
/// Create a copy of InfiniteOfferings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InfiniteOfferingsCopyWith<InfiniteOfferings> get copyWith => _$InfiniteOfferingsCopyWithImpl<InfiniteOfferings>(this as InfiniteOfferings, _$identity);

  /// Serializes this InfiniteOfferings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InfiniteOfferings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InfiniteOfferings&&(identical(other.perWaveW, _this.perWaveW) || other.perWaveW == _this.perWaveW)&&(identical(other.bossWaveEvery, _this.bossWaveEvery) || other.bossWaveEvery == _this.bossWaveEvery)&&(identical(other.bossWaveMult, _this.bossWaveMult) || other.bossWaveMult == _this.bossWaveMult));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InfiniteOfferings;
  return Object.hash(runtimeType,_this.perWaveW,_this.bossWaveEvery,_this.bossWaveMult);
}

@override
String toString() {
  final _this = this as InfiniteOfferings;
  return 'InfiniteOfferings(perWaveW: ${_this.perWaveW}, bossWaveEvery: ${_this.bossWaveEvery}, bossWaveMult: ${_this.bossWaveMult})';
}


}

/// @nodoc
abstract mixin class $InfiniteOfferingsCopyWith<$Res>  {
  factory $InfiniteOfferingsCopyWith(InfiniteOfferings value, $Res Function(InfiniteOfferings) _then) = _$InfiniteOfferingsCopyWithImpl;
@useResult
$Res call({
 num perWaveW, int bossWaveEvery, num bossWaveMult
});




}
/// @nodoc
class _$InfiniteOfferingsCopyWithImpl<$Res>
    implements $InfiniteOfferingsCopyWith<$Res> {
  _$InfiniteOfferingsCopyWithImpl(this._self, this._then);

  final InfiniteOfferings _self;
  final $Res Function(InfiniteOfferings) _then;

/// Create a copy of InfiniteOfferings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? perWaveW = null,Object? bossWaveEvery = null,Object? bossWaveMult = null,}) {
  return _then(InfiniteOfferings(
perWaveW: null == perWaveW ? _self.perWaveW : perWaveW // ignore: cast_nullable_to_non_nullable
as num,bossWaveEvery: null == bossWaveEvery ? _self.bossWaveEvery : bossWaveEvery // ignore: cast_nullable_to_non_nullable
as int,bossWaveMult: null == bossWaveMult ? _self.bossWaveMult : bossWaveMult // ignore: cast_nullable_to_non_nullable
as num,
  ));
}

}


/// Adds pattern-matching-related methods to [InfiniteOfferings].
extension InfiniteOfferingsPatterns on InfiniteOfferings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InfiniteOfferings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InfiniteOfferings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InfiniteOfferings value)  $default,){
final _that = this;
switch (_that) {
case _InfiniteOfferings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InfiniteOfferings value)?  $default,){
final _that = this;
switch (_that) {
case _InfiniteOfferings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( num perWaveW,  int bossWaveEvery,  num bossWaveMult)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InfiniteOfferings() when $default != null:
return $default(_that.perWaveW,_that.bossWaveEvery,_that.bossWaveMult);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( num perWaveW,  int bossWaveEvery,  num bossWaveMult)  $default,) {final _that = this;
switch (_that) {
case _InfiniteOfferings():
return $default(_that.perWaveW,_that.bossWaveEvery,_that.bossWaveMult);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( num perWaveW,  int bossWaveEvery,  num bossWaveMult)?  $default,) {final _that = this;
switch (_that) {
case _InfiniteOfferings() when $default != null:
return $default(_that.perWaveW,_that.bossWaveEvery,_that.bossWaveMult);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InfiniteOfferings implements InfiniteOfferings {
  const _InfiniteOfferings({required this.perWaveW, required this.bossWaveEvery, required this.bossWaveMult});
  factory _InfiniteOfferings.fromJson(Map<String, dynamic> json) => _$InfiniteOfferingsFromJson(json);

@override final  num perWaveW;
@override final  int bossWaveEvery;
@override final  num bossWaveMult;

/// Create a copy of InfiniteOfferings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InfiniteOfferingsCopyWith<_InfiniteOfferings> get copyWith => __$InfiniteOfferingsCopyWithImpl<_InfiniteOfferings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InfiniteOfferingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InfiniteOfferings&&(identical(other.perWaveW, perWaveW) || other.perWaveW == perWaveW)&&(identical(other.bossWaveEvery, bossWaveEvery) || other.bossWaveEvery == bossWaveEvery)&&(identical(other.bossWaveMult, bossWaveMult) || other.bossWaveMult == bossWaveMult));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,perWaveW,bossWaveEvery,bossWaveMult);
}

@override
String toString() {
    return 'InfiniteOfferings(perWaveW: $perWaveW, bossWaveEvery: $bossWaveEvery, bossWaveMult: $bossWaveMult)';
}


}

/// @nodoc
abstract mixin class _$InfiniteOfferingsCopyWith<$Res> implements $InfiniteOfferingsCopyWith<$Res> {
  factory _$InfiniteOfferingsCopyWith(_InfiniteOfferings value, $Res Function(_InfiniteOfferings) _then) = __$InfiniteOfferingsCopyWithImpl;
@override @useResult
$Res call({
 num perWaveW, int bossWaveEvery, num bossWaveMult
});




}
/// @nodoc
class __$InfiniteOfferingsCopyWithImpl<$Res>
    implements _$InfiniteOfferingsCopyWith<$Res> {
  __$InfiniteOfferingsCopyWithImpl(this._self, this._then);

  final _InfiniteOfferings _self;
  final $Res Function(_InfiniteOfferings) _then;

/// Create a copy of InfiniteOfferings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? perWaveW = null,Object? bossWaveEvery = null,Object? bossWaveMult = null,}) {
  return _then(_InfiniteOfferings(
perWaveW: null == perWaveW ? _self.perWaveW : perWaveW // ignore: cast_nullable_to_non_nullable
as num,bossWaveEvery: null == bossWaveEvery ? _self.bossWaveEvery : bossWaveEvery // ignore: cast_nullable_to_non_nullable
as int,bossWaveMult: null == bossWaveMult ? _self.bossWaveMult : bossWaveMult // ignore: cast_nullable_to_non_nullable
as num,
  ));
}


}


/// @nodoc
mixin _$StoryFirstClear {

 num get base; double get perAct; num get bossActMult; List<int> get bossActs;
/// Create a copy of StoryFirstClear
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoryFirstClearCopyWith<StoryFirstClear> get copyWith => _$StoryFirstClearCopyWithImpl<StoryFirstClear>(this as StoryFirstClear, _$identity);

  /// Serializes this StoryFirstClear to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StoryFirstClear;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoryFirstClear&&(identical(other.base, _this.base) || other.base == _this.base)&&(identical(other.perAct, _this.perAct) || other.perAct == _this.perAct)&&(identical(other.bossActMult, _this.bossActMult) || other.bossActMult == _this.bossActMult)&&const DeepCollectionEquality().equals(other.bossActs, _this.bossActs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StoryFirstClear;
  return Object.hash(runtimeType,_this.base,_this.perAct,_this.bossActMult,const DeepCollectionEquality().hash(_this.bossActs));
}

@override
String toString() {
  final _this = this as StoryFirstClear;
  return 'StoryFirstClear(base: ${_this.base}, perAct: ${_this.perAct}, bossActMult: ${_this.bossActMult}, bossActs: ${_this.bossActs})';
}


}

/// @nodoc
abstract mixin class $StoryFirstClearCopyWith<$Res>  {
  factory $StoryFirstClearCopyWith(StoryFirstClear value, $Res Function(StoryFirstClear) _then) = _$StoryFirstClearCopyWithImpl;
@useResult
$Res call({
 num base, double perAct, num bossActMult, List<int> bossActs
});




}
/// @nodoc
class _$StoryFirstClearCopyWithImpl<$Res>
    implements $StoryFirstClearCopyWith<$Res> {
  _$StoryFirstClearCopyWithImpl(this._self, this._then);

  final StoryFirstClear _self;
  final $Res Function(StoryFirstClear) _then;

/// Create a copy of StoryFirstClear
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? base = null,Object? perAct = null,Object? bossActMult = null,Object? bossActs = null,}) {
  return _then(StoryFirstClear(
base: null == base ? _self.base : base // ignore: cast_nullable_to_non_nullable
as num,perAct: null == perAct ? _self.perAct : perAct // ignore: cast_nullable_to_non_nullable
as double,bossActMult: null == bossActMult ? _self.bossActMult : bossActMult // ignore: cast_nullable_to_non_nullable
as num,bossActs: null == bossActs ? _self.bossActs : bossActs // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [StoryFirstClear].
extension StoryFirstClearPatterns on StoryFirstClear {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoryFirstClear value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoryFirstClear() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoryFirstClear value)  $default,){
final _that = this;
switch (_that) {
case _StoryFirstClear():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoryFirstClear value)?  $default,){
final _that = this;
switch (_that) {
case _StoryFirstClear() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( num base,  double perAct,  num bossActMult,  List<int> bossActs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoryFirstClear() when $default != null:
return $default(_that.base,_that.perAct,_that.bossActMult,_that.bossActs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( num base,  double perAct,  num bossActMult,  List<int> bossActs)  $default,) {final _that = this;
switch (_that) {
case _StoryFirstClear():
return $default(_that.base,_that.perAct,_that.bossActMult,_that.bossActs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( num base,  double perAct,  num bossActMult,  List<int> bossActs)?  $default,) {final _that = this;
switch (_that) {
case _StoryFirstClear() when $default != null:
return $default(_that.base,_that.perAct,_that.bossActMult,_that.bossActs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StoryFirstClear implements StoryFirstClear {
  const _StoryFirstClear({required this.base, required this.perAct, required this.bossActMult, required  List<int> bossActs}): _bossActs = bossActs;
  factory _StoryFirstClear.fromJson(Map<String, dynamic> json) => _$StoryFirstClearFromJson(json);

@override final  num base;
@override final  double perAct;
@override final  num bossActMult;
 final  List<int> _bossActs;
@override List<int> get bossActs {
  if (_bossActs is EqualUnmodifiableListView) return _bossActs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bossActs);
}


/// Create a copy of StoryFirstClear
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoryFirstClearCopyWith<_StoryFirstClear> get copyWith => __$StoryFirstClearCopyWithImpl<_StoryFirstClear>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StoryFirstClearToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoryFirstClear&&(identical(other.base, base) || other.base == base)&&(identical(other.perAct, perAct) || other.perAct == perAct)&&(identical(other.bossActMult, bossActMult) || other.bossActMult == bossActMult)&&const DeepCollectionEquality().equals(other.bossActs, _bossActs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,base,perAct,bossActMult,const DeepCollectionEquality().hash(_bossActs));
}

@override
String toString() {
    return 'StoryFirstClear(base: $base, perAct: $perAct, bossActMult: $bossActMult, bossActs: $bossActs)';
}


}

/// @nodoc
abstract mixin class _$StoryFirstClearCopyWith<$Res> implements $StoryFirstClearCopyWith<$Res> {
  factory _$StoryFirstClearCopyWith(_StoryFirstClear value, $Res Function(_StoryFirstClear) _then) = __$StoryFirstClearCopyWithImpl;
@override @useResult
$Res call({
 num base, double perAct, num bossActMult, List<int> bossActs
});




}
/// @nodoc
class __$StoryFirstClearCopyWithImpl<$Res>
    implements _$StoryFirstClearCopyWith<$Res> {
  __$StoryFirstClearCopyWithImpl(this._self, this._then);

  final _StoryFirstClear _self;
  final $Res Function(_StoryFirstClear) _then;

/// Create a copy of StoryFirstClear
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? base = null,Object? perAct = null,Object? bossActMult = null,Object? bossActs = null,}) {
  return _then(_StoryFirstClear(
base: null == base ? _self.base : base // ignore: cast_nullable_to_non_nullable
as num,perAct: null == perAct ? _self.perAct : perAct // ignore: cast_nullable_to_non_nullable
as double,bossActMult: null == bossActMult ? _self.bossActMult : bossActMult // ignore: cast_nullable_to_non_nullable
as num,bossActs: null == bossActs ? _self._bossActs : bossActs // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}


/// @nodoc
mixin _$AdBoost {

 num get mult; int get minutes; int get perDay; bool get countsTowardCap;
/// Create a copy of AdBoost
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdBoostCopyWith<AdBoost> get copyWith => _$AdBoostCopyWithImpl<AdBoost>(this as AdBoost, _$identity);

  /// Serializes this AdBoost to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AdBoost;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdBoost&&(identical(other.mult, _this.mult) || other.mult == _this.mult)&&(identical(other.minutes, _this.minutes) || other.minutes == _this.minutes)&&(identical(other.perDay, _this.perDay) || other.perDay == _this.perDay)&&(identical(other.countsTowardCap, _this.countsTowardCap) || other.countsTowardCap == _this.countsTowardCap));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AdBoost;
  return Object.hash(runtimeType,_this.mult,_this.minutes,_this.perDay,_this.countsTowardCap);
}

@override
String toString() {
  final _this = this as AdBoost;
  return 'AdBoost(mult: ${_this.mult}, minutes: ${_this.minutes}, perDay: ${_this.perDay}, countsTowardCap: ${_this.countsTowardCap})';
}


}

/// @nodoc
abstract mixin class $AdBoostCopyWith<$Res>  {
  factory $AdBoostCopyWith(AdBoost value, $Res Function(AdBoost) _then) = _$AdBoostCopyWithImpl;
@useResult
$Res call({
 num mult, int minutes, int perDay, bool countsTowardCap
});




}
/// @nodoc
class _$AdBoostCopyWithImpl<$Res>
    implements $AdBoostCopyWith<$Res> {
  _$AdBoostCopyWithImpl(this._self, this._then);

  final AdBoost _self;
  final $Res Function(AdBoost) _then;

/// Create a copy of AdBoost
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mult = null,Object? minutes = null,Object? perDay = null,Object? countsTowardCap = null,}) {
  return _then(AdBoost(
mult: null == mult ? _self.mult : mult // ignore: cast_nullable_to_non_nullable
as num,minutes: null == minutes ? _self.minutes : minutes // ignore: cast_nullable_to_non_nullable
as int,perDay: null == perDay ? _self.perDay : perDay // ignore: cast_nullable_to_non_nullable
as int,countsTowardCap: null == countsTowardCap ? _self.countsTowardCap : countsTowardCap // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AdBoost].
extension AdBoostPatterns on AdBoost {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdBoost value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdBoost() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdBoost value)  $default,){
final _that = this;
switch (_that) {
case _AdBoost():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdBoost value)?  $default,){
final _that = this;
switch (_that) {
case _AdBoost() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( num mult,  int minutes,  int perDay,  bool countsTowardCap)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdBoost() when $default != null:
return $default(_that.mult,_that.minutes,_that.perDay,_that.countsTowardCap);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( num mult,  int minutes,  int perDay,  bool countsTowardCap)  $default,) {final _that = this;
switch (_that) {
case _AdBoost():
return $default(_that.mult,_that.minutes,_that.perDay,_that.countsTowardCap);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( num mult,  int minutes,  int perDay,  bool countsTowardCap)?  $default,) {final _that = this;
switch (_that) {
case _AdBoost() when $default != null:
return $default(_that.mult,_that.minutes,_that.perDay,_that.countsTowardCap);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AdBoost implements AdBoost {
  const _AdBoost({required this.mult, required this.minutes, required this.perDay, required this.countsTowardCap});
  factory _AdBoost.fromJson(Map<String, dynamic> json) => _$AdBoostFromJson(json);

@override final  num mult;
@override final  int minutes;
@override final  int perDay;
@override final  bool countsTowardCap;

/// Create a copy of AdBoost
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdBoostCopyWith<_AdBoost> get copyWith => __$AdBoostCopyWithImpl<_AdBoost>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdBoostToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdBoost&&(identical(other.mult, mult) || other.mult == mult)&&(identical(other.minutes, minutes) || other.minutes == minutes)&&(identical(other.perDay, perDay) || other.perDay == perDay)&&(identical(other.countsTowardCap, countsTowardCap) || other.countsTowardCap == countsTowardCap));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,mult,minutes,perDay,countsTowardCap);
}

@override
String toString() {
    return 'AdBoost(mult: $mult, minutes: $minutes, perDay: $perDay, countsTowardCap: $countsTowardCap)';
}


}

/// @nodoc
abstract mixin class _$AdBoostCopyWith<$Res> implements $AdBoostCopyWith<$Res> {
  factory _$AdBoostCopyWith(_AdBoost value, $Res Function(_AdBoost) _then) = __$AdBoostCopyWithImpl;
@override @useResult
$Res call({
 num mult, int minutes, int perDay, bool countsTowardCap
});




}
/// @nodoc
class __$AdBoostCopyWithImpl<$Res>
    implements _$AdBoostCopyWith<$Res> {
  __$AdBoostCopyWithImpl(this._self, this._then);

  final _AdBoost _self;
  final $Res Function(_AdBoost) _then;

/// Create a copy of AdBoost
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mult = null,Object? minutes = null,Object? perDay = null,Object? countsTowardCap = null,}) {
  return _then(_AdBoost(
mult: null == mult ? _self.mult : mult // ignore: cast_nullable_to_non_nullable
as num,minutes: null == minutes ? _self.minutes : minutes // ignore: cast_nullable_to_non_nullable
as int,perDay: null == perDay ? _self.perDay : perDay // ignore: cast_nullable_to_non_nullable
as int,countsTowardCap: null == countsTowardCap ? _self.countsTowardCap : countsTowardCap // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$XpGold {

/// `k × L ^ exp`.
 XpToNext get xpToNext; num get goldPerXp; num get xpScroll; XpGoldPerWave get perWave; int get actFinishWaves; num get firstClearMult;
/// Create a copy of XpGold
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$XpGoldCopyWith<XpGold> get copyWith => _$XpGoldCopyWithImpl<XpGold>(this as XpGold, _$identity);

  /// Serializes this XpGold to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as XpGold;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is XpGold&&(identical(other.xpToNext, _this.xpToNext) || other.xpToNext == _this.xpToNext)&&(identical(other.goldPerXp, _this.goldPerXp) || other.goldPerXp == _this.goldPerXp)&&(identical(other.xpScroll, _this.xpScroll) || other.xpScroll == _this.xpScroll)&&(identical(other.perWave, _this.perWave) || other.perWave == _this.perWave)&&(identical(other.actFinishWaves, _this.actFinishWaves) || other.actFinishWaves == _this.actFinishWaves)&&(identical(other.firstClearMult, _this.firstClearMult) || other.firstClearMult == _this.firstClearMult));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as XpGold;
  return Object.hash(runtimeType,_this.xpToNext,_this.goldPerXp,_this.xpScroll,_this.perWave,_this.actFinishWaves,_this.firstClearMult);
}

@override
String toString() {
  final _this = this as XpGold;
  return 'XpGold(xpToNext: ${_this.xpToNext}, goldPerXp: ${_this.goldPerXp}, xpScroll: ${_this.xpScroll}, perWave: ${_this.perWave}, actFinishWaves: ${_this.actFinishWaves}, firstClearMult: ${_this.firstClearMult})';
}


}

/// @nodoc
abstract mixin class $XpGoldCopyWith<$Res>  {
  factory $XpGoldCopyWith(XpGold value, $Res Function(XpGold) _then) = _$XpGoldCopyWithImpl;
@useResult
$Res call({
 XpToNext xpToNext, num goldPerXp, num xpScroll, XpGoldPerWave perWave, int actFinishWaves, num firstClearMult
});


$XpToNextCopyWith<$Res> get xpToNext;$XpGoldPerWaveCopyWith<$Res> get perWave;

}
/// @nodoc
class _$XpGoldCopyWithImpl<$Res>
    implements $XpGoldCopyWith<$Res> {
  _$XpGoldCopyWithImpl(this._self, this._then);

  final XpGold _self;
  final $Res Function(XpGold) _then;

/// Create a copy of XpGold
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? xpToNext = null,Object? goldPerXp = null,Object? xpScroll = null,Object? perWave = null,Object? actFinishWaves = null,Object? firstClearMult = null,}) {
  return _then(XpGold(
xpToNext: null == xpToNext ? _self.xpToNext : xpToNext // ignore: cast_nullable_to_non_nullable
as XpToNext,goldPerXp: null == goldPerXp ? _self.goldPerXp : goldPerXp // ignore: cast_nullable_to_non_nullable
as num,xpScroll: null == xpScroll ? _self.xpScroll : xpScroll // ignore: cast_nullable_to_non_nullable
as num,perWave: null == perWave ? _self.perWave : perWave // ignore: cast_nullable_to_non_nullable
as XpGoldPerWave,actFinishWaves: null == actFinishWaves ? _self.actFinishWaves : actFinishWaves // ignore: cast_nullable_to_non_nullable
as int,firstClearMult: null == firstClearMult ? _self.firstClearMult : firstClearMult // ignore: cast_nullable_to_non_nullable
as num,
  ));
}
/// Create a copy of XpGold
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$XpToNextCopyWith<$Res> get xpToNext {
  
  return $XpToNextCopyWith<$Res>(_self.xpToNext, (value) {
    return _then(_self.copyWith(xpToNext: value));
  });
}/// Create a copy of XpGold
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$XpGoldPerWaveCopyWith<$Res> get perWave {
  
  return $XpGoldPerWaveCopyWith<$Res>(_self.perWave, (value) {
    return _then(_self.copyWith(perWave: value));
  });
}
}


/// Adds pattern-matching-related methods to [XpGold].
extension XpGoldPatterns on XpGold {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _XpGold value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _XpGold() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _XpGold value)  $default,){
final _that = this;
switch (_that) {
case _XpGold():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _XpGold value)?  $default,){
final _that = this;
switch (_that) {
case _XpGold() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( XpToNext xpToNext,  num goldPerXp,  num xpScroll,  XpGoldPerWave perWave,  int actFinishWaves,  num firstClearMult)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _XpGold() when $default != null:
return $default(_that.xpToNext,_that.goldPerXp,_that.xpScroll,_that.perWave,_that.actFinishWaves,_that.firstClearMult);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( XpToNext xpToNext,  num goldPerXp,  num xpScroll,  XpGoldPerWave perWave,  int actFinishWaves,  num firstClearMult)  $default,) {final _that = this;
switch (_that) {
case _XpGold():
return $default(_that.xpToNext,_that.goldPerXp,_that.xpScroll,_that.perWave,_that.actFinishWaves,_that.firstClearMult);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( XpToNext xpToNext,  num goldPerXp,  num xpScroll,  XpGoldPerWave perWave,  int actFinishWaves,  num firstClearMult)?  $default,) {final _that = this;
switch (_that) {
case _XpGold() when $default != null:
return $default(_that.xpToNext,_that.goldPerXp,_that.xpScroll,_that.perWave,_that.actFinishWaves,_that.firstClearMult);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _XpGold implements XpGold {
  const _XpGold({required this.xpToNext, required this.goldPerXp, required this.xpScroll, required this.perWave, required this.actFinishWaves, required this.firstClearMult});
  factory _XpGold.fromJson(Map<String, dynamic> json) => _$XpGoldFromJson(json);

/// `k × L ^ exp`.
@override final  XpToNext xpToNext;
@override final  num goldPerXp;
@override final  num xpScroll;
@override final  XpGoldPerWave perWave;
@override final  int actFinishWaves;
@override final  num firstClearMult;

/// Create a copy of XpGold
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$XpGoldCopyWith<_XpGold> get copyWith => __$XpGoldCopyWithImpl<_XpGold>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$XpGoldToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _XpGold&&(identical(other.xpToNext, xpToNext) || other.xpToNext == xpToNext)&&(identical(other.goldPerXp, goldPerXp) || other.goldPerXp == goldPerXp)&&(identical(other.xpScroll, xpScroll) || other.xpScroll == xpScroll)&&(identical(other.perWave, perWave) || other.perWave == perWave)&&(identical(other.actFinishWaves, actFinishWaves) || other.actFinishWaves == actFinishWaves)&&(identical(other.firstClearMult, firstClearMult) || other.firstClearMult == firstClearMult));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,xpToNext,goldPerXp,xpScroll,perWave,actFinishWaves,firstClearMult);
}

@override
String toString() {
    return 'XpGold(xpToNext: $xpToNext, goldPerXp: $goldPerXp, xpScroll: $xpScroll, perWave: $perWave, actFinishWaves: $actFinishWaves, firstClearMult: $firstClearMult)';
}


}

/// @nodoc
abstract mixin class _$XpGoldCopyWith<$Res> implements $XpGoldCopyWith<$Res> {
  factory _$XpGoldCopyWith(_XpGold value, $Res Function(_XpGold) _then) = __$XpGoldCopyWithImpl;
@override @useResult
$Res call({
 XpToNext xpToNext, num goldPerXp, num xpScroll, XpGoldPerWave perWave, int actFinishWaves, num firstClearMult
});


@override $XpToNextCopyWith<$Res> get xpToNext;@override $XpGoldPerWaveCopyWith<$Res> get perWave;

}
/// @nodoc
class __$XpGoldCopyWithImpl<$Res>
    implements _$XpGoldCopyWith<$Res> {
  __$XpGoldCopyWithImpl(this._self, this._then);

  final _XpGold _self;
  final $Res Function(_XpGold) _then;

/// Create a copy of XpGold
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? xpToNext = null,Object? goldPerXp = null,Object? xpScroll = null,Object? perWave = null,Object? actFinishWaves = null,Object? firstClearMult = null,}) {
  return _then(_XpGold(
xpToNext: null == xpToNext ? _self.xpToNext : xpToNext // ignore: cast_nullable_to_non_nullable
as XpToNext,goldPerXp: null == goldPerXp ? _self.goldPerXp : goldPerXp // ignore: cast_nullable_to_non_nullable
as num,xpScroll: null == xpScroll ? _self.xpScroll : xpScroll // ignore: cast_nullable_to_non_nullable
as num,perWave: null == perWave ? _self.perWave : perWave // ignore: cast_nullable_to_non_nullable
as XpGoldPerWave,actFinishWaves: null == actFinishWaves ? _self.actFinishWaves : actFinishWaves // ignore: cast_nullable_to_non_nullable
as int,firstClearMult: null == firstClearMult ? _self.firstClearMult : firstClearMult // ignore: cast_nullable_to_non_nullable
as num,
  ));
}

/// Create a copy of XpGold
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$XpToNextCopyWith<$Res> get xpToNext {
  
  return $XpToNextCopyWith<$Res>(_self.xpToNext, (value) {
    return _then(_self.copyWith(xpToNext: value));
  });
}/// Create a copy of XpGold
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$XpGoldPerWaveCopyWith<$Res> get perWave {
  
  return $XpGoldPerWaveCopyWith<$Res>(_self.perWave, (value) {
    return _then(_self.copyWith(perWave: value));
  });
}
}


/// @nodoc
mixin _$XpToNext {

 double get k; double get exp;
/// Create a copy of XpToNext
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$XpToNextCopyWith<XpToNext> get copyWith => _$XpToNextCopyWithImpl<XpToNext>(this as XpToNext, _$identity);

  /// Serializes this XpToNext to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as XpToNext;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is XpToNext&&(identical(other.k, _this.k) || other.k == _this.k)&&(identical(other.exp, _this.exp) || other.exp == _this.exp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as XpToNext;
  return Object.hash(runtimeType,_this.k,_this.exp);
}

@override
String toString() {
  final _this = this as XpToNext;
  return 'XpToNext(k: ${_this.k}, exp: ${_this.exp})';
}


}

/// @nodoc
abstract mixin class $XpToNextCopyWith<$Res>  {
  factory $XpToNextCopyWith(XpToNext value, $Res Function(XpToNext) _then) = _$XpToNextCopyWithImpl;
@useResult
$Res call({
 double k, double exp
});




}
/// @nodoc
class _$XpToNextCopyWithImpl<$Res>
    implements $XpToNextCopyWith<$Res> {
  _$XpToNextCopyWithImpl(this._self, this._then);

  final XpToNext _self;
  final $Res Function(XpToNext) _then;

/// Create a copy of XpToNext
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? k = null,Object? exp = null,}) {
  return _then(XpToNext(
k: null == k ? _self.k : k // ignore: cast_nullable_to_non_nullable
as double,exp: null == exp ? _self.exp : exp // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [XpToNext].
extension XpToNextPatterns on XpToNext {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _XpToNext value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _XpToNext() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _XpToNext value)  $default,){
final _that = this;
switch (_that) {
case _XpToNext():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _XpToNext value)?  $default,){
final _that = this;
switch (_that) {
case _XpToNext() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double k,  double exp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _XpToNext() when $default != null:
return $default(_that.k,_that.exp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double k,  double exp)  $default,) {final _that = this;
switch (_that) {
case _XpToNext():
return $default(_that.k,_that.exp);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double k,  double exp)?  $default,) {final _that = this;
switch (_that) {
case _XpToNext() when $default != null:
return $default(_that.k,_that.exp);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _XpToNext implements XpToNext {
  const _XpToNext({required this.k, required this.exp});
  factory _XpToNext.fromJson(Map<String, dynamic> json) => _$XpToNextFromJson(json);

@override final  double k;
@override final  double exp;

/// Create a copy of XpToNext
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$XpToNextCopyWith<_XpToNext> get copyWith => __$XpToNextCopyWithImpl<_XpToNext>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$XpToNextToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _XpToNext&&(identical(other.k, k) || other.k == k)&&(identical(other.exp, exp) || other.exp == exp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,k,exp);
}

@override
String toString() {
    return 'XpToNext(k: $k, exp: $exp)';
}


}

/// @nodoc
abstract mixin class _$XpToNextCopyWith<$Res> implements $XpToNextCopyWith<$Res> {
  factory _$XpToNextCopyWith(_XpToNext value, $Res Function(_XpToNext) _then) = __$XpToNextCopyWithImpl;
@override @useResult
$Res call({
 double k, double exp
});




}
/// @nodoc
class __$XpToNextCopyWithImpl<$Res>
    implements _$XpToNextCopyWith<$Res> {
  __$XpToNextCopyWithImpl(this._self, this._then);

  final _XpToNext _self;
  final $Res Function(_XpToNext) _then;

/// Create a copy of XpToNext
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? k = null,Object? exp = null,}) {
  return _then(_XpToNext(
k: null == k ? _self.k : k // ignore: cast_nullable_to_non_nullable
as double,exp: null == exp ? _self.exp : exp // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$XpGoldPerWave {

 GrowthCurve get xp; GrowthCurve get gold;
/// Create a copy of XpGoldPerWave
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$XpGoldPerWaveCopyWith<XpGoldPerWave> get copyWith => _$XpGoldPerWaveCopyWithImpl<XpGoldPerWave>(this as XpGoldPerWave, _$identity);

  /// Serializes this XpGoldPerWave to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as XpGoldPerWave;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is XpGoldPerWave&&(identical(other.xp, _this.xp) || other.xp == _this.xp)&&(identical(other.gold, _this.gold) || other.gold == _this.gold));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as XpGoldPerWave;
  return Object.hash(runtimeType,_this.xp,_this.gold);
}

@override
String toString() {
  final _this = this as XpGoldPerWave;
  return 'XpGoldPerWave(xp: ${_this.xp}, gold: ${_this.gold})';
}


}

/// @nodoc
abstract mixin class $XpGoldPerWaveCopyWith<$Res>  {
  factory $XpGoldPerWaveCopyWith(XpGoldPerWave value, $Res Function(XpGoldPerWave) _then) = _$XpGoldPerWaveCopyWithImpl;
@useResult
$Res call({
 GrowthCurve xp, GrowthCurve gold
});


$GrowthCurveCopyWith<$Res> get xp;$GrowthCurveCopyWith<$Res> get gold;

}
/// @nodoc
class _$XpGoldPerWaveCopyWithImpl<$Res>
    implements $XpGoldPerWaveCopyWith<$Res> {
  _$XpGoldPerWaveCopyWithImpl(this._self, this._then);

  final XpGoldPerWave _self;
  final $Res Function(XpGoldPerWave) _then;

/// Create a copy of XpGoldPerWave
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? xp = null,Object? gold = null,}) {
  return _then(XpGoldPerWave(
xp: null == xp ? _self.xp : xp // ignore: cast_nullable_to_non_nullable
as GrowthCurve,gold: null == gold ? _self.gold : gold // ignore: cast_nullable_to_non_nullable
as GrowthCurve,
  ));
}
/// Create a copy of XpGoldPerWave
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GrowthCurveCopyWith<$Res> get xp {
  
  return $GrowthCurveCopyWith<$Res>(_self.xp, (value) {
    return _then(_self.copyWith(xp: value));
  });
}/// Create a copy of XpGoldPerWave
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GrowthCurveCopyWith<$Res> get gold {
  
  return $GrowthCurveCopyWith<$Res>(_self.gold, (value) {
    return _then(_self.copyWith(gold: value));
  });
}
}


/// Adds pattern-matching-related methods to [XpGoldPerWave].
extension XpGoldPerWavePatterns on XpGoldPerWave {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _XpGoldPerWave value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _XpGoldPerWave() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _XpGoldPerWave value)  $default,){
final _that = this;
switch (_that) {
case _XpGoldPerWave():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _XpGoldPerWave value)?  $default,){
final _that = this;
switch (_that) {
case _XpGoldPerWave() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( GrowthCurve xp,  GrowthCurve gold)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _XpGoldPerWave() when $default != null:
return $default(_that.xp,_that.gold);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( GrowthCurve xp,  GrowthCurve gold)  $default,) {final _that = this;
switch (_that) {
case _XpGoldPerWave():
return $default(_that.xp,_that.gold);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( GrowthCurve xp,  GrowthCurve gold)?  $default,) {final _that = this;
switch (_that) {
case _XpGoldPerWave() when $default != null:
return $default(_that.xp,_that.gold);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _XpGoldPerWave implements XpGoldPerWave {
  const _XpGoldPerWave({required this.xp, required this.gold});
  factory _XpGoldPerWave.fromJson(Map<String, dynamic> json) => _$XpGoldPerWaveFromJson(json);

@override final  GrowthCurve xp;
@override final  GrowthCurve gold;

/// Create a copy of XpGoldPerWave
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$XpGoldPerWaveCopyWith<_XpGoldPerWave> get copyWith => __$XpGoldPerWaveCopyWithImpl<_XpGoldPerWave>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$XpGoldPerWaveToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _XpGoldPerWave&&(identical(other.xp, xp) || other.xp == xp)&&(identical(other.gold, gold) || other.gold == gold));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,xp,gold);
}

@override
String toString() {
    return 'XpGoldPerWave(xp: $xp, gold: $gold)';
}


}

/// @nodoc
abstract mixin class _$XpGoldPerWaveCopyWith<$Res> implements $XpGoldPerWaveCopyWith<$Res> {
  factory _$XpGoldPerWaveCopyWith(_XpGoldPerWave value, $Res Function(_XpGoldPerWave) _then) = __$XpGoldPerWaveCopyWithImpl;
@override @useResult
$Res call({
 GrowthCurve xp, GrowthCurve gold
});


@override $GrowthCurveCopyWith<$Res> get xp;@override $GrowthCurveCopyWith<$Res> get gold;

}
/// @nodoc
class __$XpGoldPerWaveCopyWithImpl<$Res>
    implements _$XpGoldPerWaveCopyWith<$Res> {
  __$XpGoldPerWaveCopyWithImpl(this._self, this._then);

  final _XpGoldPerWave _self;
  final $Res Function(_XpGoldPerWave) _then;

/// Create a copy of XpGoldPerWave
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? xp = null,Object? gold = null,}) {
  return _then(_XpGoldPerWave(
xp: null == xp ? _self.xp : xp // ignore: cast_nullable_to_non_nullable
as GrowthCurve,gold: null == gold ? _self.gold : gold // ignore: cast_nullable_to_non_nullable
as GrowthCurve,
  ));
}

/// Create a copy of XpGoldPerWave
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GrowthCurveCopyWith<$Res> get xp {
  
  return $GrowthCurveCopyWith<$Res>(_self.xp, (value) {
    return _then(_self.copyWith(xp: value));
  });
}/// Create a copy of XpGoldPerWave
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GrowthCurveCopyWith<$Res> get gold {
  
  return $GrowthCurveCopyWith<$Res>(_self.gold, (value) {
    return _then(_self.copyWith(gold: value));
  });
}
}


/// @nodoc
mixin _$OreRules {

 GrowthCurve get perWave; num get bossWaveMult; Map<String, num> get raid;
/// Create a copy of OreRules
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OreRulesCopyWith<OreRules> get copyWith => _$OreRulesCopyWithImpl<OreRules>(this as OreRules, _$identity);

  /// Serializes this OreRules to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OreRules;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OreRules&&(identical(other.perWave, _this.perWave) || other.perWave == _this.perWave)&&(identical(other.bossWaveMult, _this.bossWaveMult) || other.bossWaveMult == _this.bossWaveMult)&&const DeepCollectionEquality().equals(other.raid, _this.raid));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OreRules;
  return Object.hash(runtimeType,_this.perWave,_this.bossWaveMult,const DeepCollectionEquality().hash(_this.raid));
}

@override
String toString() {
  final _this = this as OreRules;
  return 'OreRules(perWave: ${_this.perWave}, bossWaveMult: ${_this.bossWaveMult}, raid: ${_this.raid})';
}


}

/// @nodoc
abstract mixin class $OreRulesCopyWith<$Res>  {
  factory $OreRulesCopyWith(OreRules value, $Res Function(OreRules) _then) = _$OreRulesCopyWithImpl;
@useResult
$Res call({
 GrowthCurve perWave, num bossWaveMult, Map<String, num> raid
});


$GrowthCurveCopyWith<$Res> get perWave;

}
/// @nodoc
class _$OreRulesCopyWithImpl<$Res>
    implements $OreRulesCopyWith<$Res> {
  _$OreRulesCopyWithImpl(this._self, this._then);

  final OreRules _self;
  final $Res Function(OreRules) _then;

/// Create a copy of OreRules
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? perWave = null,Object? bossWaveMult = null,Object? raid = null,}) {
  return _then(OreRules(
perWave: null == perWave ? _self.perWave : perWave // ignore: cast_nullable_to_non_nullable
as GrowthCurve,bossWaveMult: null == bossWaveMult ? _self.bossWaveMult : bossWaveMult // ignore: cast_nullable_to_non_nullable
as num,raid: null == raid ? _self.raid : raid // ignore: cast_nullable_to_non_nullable
as Map<String, num>,
  ));
}
/// Create a copy of OreRules
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GrowthCurveCopyWith<$Res> get perWave {
  
  return $GrowthCurveCopyWith<$Res>(_self.perWave, (value) {
    return _then(_self.copyWith(perWave: value));
  });
}
}


/// Adds pattern-matching-related methods to [OreRules].
extension OreRulesPatterns on OreRules {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OreRules value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OreRules() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OreRules value)  $default,){
final _that = this;
switch (_that) {
case _OreRules():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OreRules value)?  $default,){
final _that = this;
switch (_that) {
case _OreRules() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( GrowthCurve perWave,  num bossWaveMult,  Map<String, num> raid)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OreRules() when $default != null:
return $default(_that.perWave,_that.bossWaveMult,_that.raid);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( GrowthCurve perWave,  num bossWaveMult,  Map<String, num> raid)  $default,) {final _that = this;
switch (_that) {
case _OreRules():
return $default(_that.perWave,_that.bossWaveMult,_that.raid);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( GrowthCurve perWave,  num bossWaveMult,  Map<String, num> raid)?  $default,) {final _that = this;
switch (_that) {
case _OreRules() when $default != null:
return $default(_that.perWave,_that.bossWaveMult,_that.raid);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OreRules implements OreRules {
  const _OreRules({required this.perWave, required this.bossWaveMult, required  Map<String, num> raid}): _raid = raid;
  factory _OreRules.fromJson(Map<String, dynamic> json) => _$OreRulesFromJson(json);

@override final  GrowthCurve perWave;
@override final  num bossWaveMult;
 final  Map<String, num> _raid;
@override Map<String, num> get raid {
  if (_raid is EqualUnmodifiableMapView) return _raid;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_raid);
}


/// Create a copy of OreRules
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OreRulesCopyWith<_OreRules> get copyWith => __$OreRulesCopyWithImpl<_OreRules>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OreRulesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OreRules&&(identical(other.perWave, perWave) || other.perWave == perWave)&&(identical(other.bossWaveMult, bossWaveMult) || other.bossWaveMult == bossWaveMult)&&const DeepCollectionEquality().equals(other.raid, _raid));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,perWave,bossWaveMult,const DeepCollectionEquality().hash(_raid));
}

@override
String toString() {
    return 'OreRules(perWave: $perWave, bossWaveMult: $bossWaveMult, raid: $raid)';
}


}

/// @nodoc
abstract mixin class _$OreRulesCopyWith<$Res> implements $OreRulesCopyWith<$Res> {
  factory _$OreRulesCopyWith(_OreRules value, $Res Function(_OreRules) _then) = __$OreRulesCopyWithImpl;
@override @useResult
$Res call({
 GrowthCurve perWave, num bossWaveMult, Map<String, num> raid
});


@override $GrowthCurveCopyWith<$Res> get perWave;

}
/// @nodoc
class __$OreRulesCopyWithImpl<$Res>
    implements _$OreRulesCopyWith<$Res> {
  __$OreRulesCopyWithImpl(this._self, this._then);

  final _OreRules _self;
  final $Res Function(_OreRules) _then;

/// Create a copy of OreRules
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? perWave = null,Object? bossWaveMult = null,Object? raid = null,}) {
  return _then(_OreRules(
perWave: null == perWave ? _self.perWave : perWave // ignore: cast_nullable_to_non_nullable
as GrowthCurve,bossWaveMult: null == bossWaveMult ? _self.bossWaveMult : bossWaveMult // ignore: cast_nullable_to_non_nullable
as num,raid: null == raid ? _self._raid : raid // ignore: cast_nullable_to_non_nullable
as Map<String, num>,
  ));
}

/// Create a copy of OreRules
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GrowthCurveCopyWith<$Res> get perWave {
  
  return $GrowthCurveCopyWith<$Res>(_self.perWave, (value) {
    return _then(_self.copyWith(perWave: value));
  });
}
}


/// @nodoc
mixin _$SigilRules {

 int get firstClear; int get replay; int get replayBoosted; int get boostedReplaysPerDay; double get infiniteWaveChance; int get infiniteBossWave; int get infiniteFirstMilestone; int get dailyCapPerMyth;
/// Create a copy of SigilRules
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SigilRulesCopyWith<SigilRules> get copyWith => _$SigilRulesCopyWithImpl<SigilRules>(this as SigilRules, _$identity);

  /// Serializes this SigilRules to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SigilRules;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SigilRules&&(identical(other.firstClear, _this.firstClear) || other.firstClear == _this.firstClear)&&(identical(other.replay, _this.replay) || other.replay == _this.replay)&&(identical(other.replayBoosted, _this.replayBoosted) || other.replayBoosted == _this.replayBoosted)&&(identical(other.boostedReplaysPerDay, _this.boostedReplaysPerDay) || other.boostedReplaysPerDay == _this.boostedReplaysPerDay)&&(identical(other.infiniteWaveChance, _this.infiniteWaveChance) || other.infiniteWaveChance == _this.infiniteWaveChance)&&(identical(other.infiniteBossWave, _this.infiniteBossWave) || other.infiniteBossWave == _this.infiniteBossWave)&&(identical(other.infiniteFirstMilestone, _this.infiniteFirstMilestone) || other.infiniteFirstMilestone == _this.infiniteFirstMilestone)&&(identical(other.dailyCapPerMyth, _this.dailyCapPerMyth) || other.dailyCapPerMyth == _this.dailyCapPerMyth));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SigilRules;
  return Object.hash(runtimeType,_this.firstClear,_this.replay,_this.replayBoosted,_this.boostedReplaysPerDay,_this.infiniteWaveChance,_this.infiniteBossWave,_this.infiniteFirstMilestone,_this.dailyCapPerMyth);
}

@override
String toString() {
  final _this = this as SigilRules;
  return 'SigilRules(firstClear: ${_this.firstClear}, replay: ${_this.replay}, replayBoosted: ${_this.replayBoosted}, boostedReplaysPerDay: ${_this.boostedReplaysPerDay}, infiniteWaveChance: ${_this.infiniteWaveChance}, infiniteBossWave: ${_this.infiniteBossWave}, infiniteFirstMilestone: ${_this.infiniteFirstMilestone}, dailyCapPerMyth: ${_this.dailyCapPerMyth})';
}


}

/// @nodoc
abstract mixin class $SigilRulesCopyWith<$Res>  {
  factory $SigilRulesCopyWith(SigilRules value, $Res Function(SigilRules) _then) = _$SigilRulesCopyWithImpl;
@useResult
$Res call({
 int firstClear, int replay, int replayBoosted, int boostedReplaysPerDay, double infiniteWaveChance, int infiniteBossWave, int infiniteFirstMilestone, int dailyCapPerMyth
});




}
/// @nodoc
class _$SigilRulesCopyWithImpl<$Res>
    implements $SigilRulesCopyWith<$Res> {
  _$SigilRulesCopyWithImpl(this._self, this._then);

  final SigilRules _self;
  final $Res Function(SigilRules) _then;

/// Create a copy of SigilRules
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? firstClear = null,Object? replay = null,Object? replayBoosted = null,Object? boostedReplaysPerDay = null,Object? infiniteWaveChance = null,Object? infiniteBossWave = null,Object? infiniteFirstMilestone = null,Object? dailyCapPerMyth = null,}) {
  return _then(SigilRules(
firstClear: null == firstClear ? _self.firstClear : firstClear // ignore: cast_nullable_to_non_nullable
as int,replay: null == replay ? _self.replay : replay // ignore: cast_nullable_to_non_nullable
as int,replayBoosted: null == replayBoosted ? _self.replayBoosted : replayBoosted // ignore: cast_nullable_to_non_nullable
as int,boostedReplaysPerDay: null == boostedReplaysPerDay ? _self.boostedReplaysPerDay : boostedReplaysPerDay // ignore: cast_nullable_to_non_nullable
as int,infiniteWaveChance: null == infiniteWaveChance ? _self.infiniteWaveChance : infiniteWaveChance // ignore: cast_nullable_to_non_nullable
as double,infiniteBossWave: null == infiniteBossWave ? _self.infiniteBossWave : infiniteBossWave // ignore: cast_nullable_to_non_nullable
as int,infiniteFirstMilestone: null == infiniteFirstMilestone ? _self.infiniteFirstMilestone : infiniteFirstMilestone // ignore: cast_nullable_to_non_nullable
as int,dailyCapPerMyth: null == dailyCapPerMyth ? _self.dailyCapPerMyth : dailyCapPerMyth // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SigilRules].
extension SigilRulesPatterns on SigilRules {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SigilRules value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SigilRules() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SigilRules value)  $default,){
final _that = this;
switch (_that) {
case _SigilRules():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SigilRules value)?  $default,){
final _that = this;
switch (_that) {
case _SigilRules() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int firstClear,  int replay,  int replayBoosted,  int boostedReplaysPerDay,  double infiniteWaveChance,  int infiniteBossWave,  int infiniteFirstMilestone,  int dailyCapPerMyth)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SigilRules() when $default != null:
return $default(_that.firstClear,_that.replay,_that.replayBoosted,_that.boostedReplaysPerDay,_that.infiniteWaveChance,_that.infiniteBossWave,_that.infiniteFirstMilestone,_that.dailyCapPerMyth);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int firstClear,  int replay,  int replayBoosted,  int boostedReplaysPerDay,  double infiniteWaveChance,  int infiniteBossWave,  int infiniteFirstMilestone,  int dailyCapPerMyth)  $default,) {final _that = this;
switch (_that) {
case _SigilRules():
return $default(_that.firstClear,_that.replay,_that.replayBoosted,_that.boostedReplaysPerDay,_that.infiniteWaveChance,_that.infiniteBossWave,_that.infiniteFirstMilestone,_that.dailyCapPerMyth);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int firstClear,  int replay,  int replayBoosted,  int boostedReplaysPerDay,  double infiniteWaveChance,  int infiniteBossWave,  int infiniteFirstMilestone,  int dailyCapPerMyth)?  $default,) {final _that = this;
switch (_that) {
case _SigilRules() when $default != null:
return $default(_that.firstClear,_that.replay,_that.replayBoosted,_that.boostedReplaysPerDay,_that.infiniteWaveChance,_that.infiniteBossWave,_that.infiniteFirstMilestone,_that.dailyCapPerMyth);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SigilRules implements SigilRules {
  const _SigilRules({required this.firstClear, required this.replay, required this.replayBoosted, required this.boostedReplaysPerDay, required this.infiniteWaveChance, required this.infiniteBossWave, required this.infiniteFirstMilestone, required this.dailyCapPerMyth});
  factory _SigilRules.fromJson(Map<String, dynamic> json) => _$SigilRulesFromJson(json);

@override final  int firstClear;
@override final  int replay;
@override final  int replayBoosted;
@override final  int boostedReplaysPerDay;
@override final  double infiniteWaveChance;
@override final  int infiniteBossWave;
@override final  int infiniteFirstMilestone;
@override final  int dailyCapPerMyth;

/// Create a copy of SigilRules
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SigilRulesCopyWith<_SigilRules> get copyWith => __$SigilRulesCopyWithImpl<_SigilRules>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SigilRulesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SigilRules&&(identical(other.firstClear, firstClear) || other.firstClear == firstClear)&&(identical(other.replay, replay) || other.replay == replay)&&(identical(other.replayBoosted, replayBoosted) || other.replayBoosted == replayBoosted)&&(identical(other.boostedReplaysPerDay, boostedReplaysPerDay) || other.boostedReplaysPerDay == boostedReplaysPerDay)&&(identical(other.infiniteWaveChance, infiniteWaveChance) || other.infiniteWaveChance == infiniteWaveChance)&&(identical(other.infiniteBossWave, infiniteBossWave) || other.infiniteBossWave == infiniteBossWave)&&(identical(other.infiniteFirstMilestone, infiniteFirstMilestone) || other.infiniteFirstMilestone == infiniteFirstMilestone)&&(identical(other.dailyCapPerMyth, dailyCapPerMyth) || other.dailyCapPerMyth == dailyCapPerMyth));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,firstClear,replay,replayBoosted,boostedReplaysPerDay,infiniteWaveChance,infiniteBossWave,infiniteFirstMilestone,dailyCapPerMyth);
}

@override
String toString() {
    return 'SigilRules(firstClear: $firstClear, replay: $replay, replayBoosted: $replayBoosted, boostedReplaysPerDay: $boostedReplaysPerDay, infiniteWaveChance: $infiniteWaveChance, infiniteBossWave: $infiniteBossWave, infiniteFirstMilestone: $infiniteFirstMilestone, dailyCapPerMyth: $dailyCapPerMyth)';
}


}

/// @nodoc
abstract mixin class _$SigilRulesCopyWith<$Res> implements $SigilRulesCopyWith<$Res> {
  factory _$SigilRulesCopyWith(_SigilRules value, $Res Function(_SigilRules) _then) = __$SigilRulesCopyWithImpl;
@override @useResult
$Res call({
 int firstClear, int replay, int replayBoosted, int boostedReplaysPerDay, double infiniteWaveChance, int infiniteBossWave, int infiniteFirstMilestone, int dailyCapPerMyth
});




}
/// @nodoc
class __$SigilRulesCopyWithImpl<$Res>
    implements _$SigilRulesCopyWith<$Res> {
  __$SigilRulesCopyWithImpl(this._self, this._then);

  final _SigilRules _self;
  final $Res Function(_SigilRules) _then;

/// Create a copy of SigilRules
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? firstClear = null,Object? replay = null,Object? replayBoosted = null,Object? boostedReplaysPerDay = null,Object? infiniteWaveChance = null,Object? infiniteBossWave = null,Object? infiniteFirstMilestone = null,Object? dailyCapPerMyth = null,}) {
  return _then(_SigilRules(
firstClear: null == firstClear ? _self.firstClear : firstClear // ignore: cast_nullable_to_non_nullable
as int,replay: null == replay ? _self.replay : replay // ignore: cast_nullable_to_non_nullable
as int,replayBoosted: null == replayBoosted ? _self.replayBoosted : replayBoosted // ignore: cast_nullable_to_non_nullable
as int,boostedReplaysPerDay: null == boostedReplaysPerDay ? _self.boostedReplaysPerDay : boostedReplaysPerDay // ignore: cast_nullable_to_non_nullable
as int,infiniteWaveChance: null == infiniteWaveChance ? _self.infiniteWaveChance : infiniteWaveChance // ignore: cast_nullable_to_non_nullable
as double,infiniteBossWave: null == infiniteBossWave ? _self.infiniteBossWave : infiniteBossWave // ignore: cast_nullable_to_non_nullable
as int,infiniteFirstMilestone: null == infiniteFirstMilestone ? _self.infiniteFirstMilestone : infiniteFirstMilestone // ignore: cast_nullable_to_non_nullable
as int,dailyCapPerMyth: null == dailyCapPerMyth ? _self.dailyCapPerMyth : dailyCapPerMyth // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$CrestRules {

/// By Legend Stage 1–5.
 List<int> get firstClear; List<int> get replay;
/// Create a copy of CrestRules
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CrestRulesCopyWith<CrestRules> get copyWith => _$CrestRulesCopyWithImpl<CrestRules>(this as CrestRules, _$identity);

  /// Serializes this CrestRules to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CrestRules;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CrestRules&&const DeepCollectionEquality().equals(other.firstClear, _this.firstClear)&&const DeepCollectionEquality().equals(other.replay, _this.replay));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CrestRules;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.firstClear),const DeepCollectionEquality().hash(_this.replay));
}

@override
String toString() {
  final _this = this as CrestRules;
  return 'CrestRules(firstClear: ${_this.firstClear}, replay: ${_this.replay})';
}


}

/// @nodoc
abstract mixin class $CrestRulesCopyWith<$Res>  {
  factory $CrestRulesCopyWith(CrestRules value, $Res Function(CrestRules) _then) = _$CrestRulesCopyWithImpl;
@useResult
$Res call({
 List<int> firstClear, List<int> replay
});




}
/// @nodoc
class _$CrestRulesCopyWithImpl<$Res>
    implements $CrestRulesCopyWith<$Res> {
  _$CrestRulesCopyWithImpl(this._self, this._then);

  final CrestRules _self;
  final $Res Function(CrestRules) _then;

/// Create a copy of CrestRules
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? firstClear = null,Object? replay = null,}) {
  return _then(CrestRules(
firstClear: null == firstClear ? _self.firstClear : firstClear // ignore: cast_nullable_to_non_nullable
as List<int>,replay: null == replay ? _self.replay : replay // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [CrestRules].
extension CrestRulesPatterns on CrestRules {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CrestRules value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CrestRules() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CrestRules value)  $default,){
final _that = this;
switch (_that) {
case _CrestRules():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CrestRules value)?  $default,){
final _that = this;
switch (_that) {
case _CrestRules() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<int> firstClear,  List<int> replay)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CrestRules() when $default != null:
return $default(_that.firstClear,_that.replay);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<int> firstClear,  List<int> replay)  $default,) {final _that = this;
switch (_that) {
case _CrestRules():
return $default(_that.firstClear,_that.replay);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<int> firstClear,  List<int> replay)?  $default,) {final _that = this;
switch (_that) {
case _CrestRules() when $default != null:
return $default(_that.firstClear,_that.replay);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CrestRules implements CrestRules {
  const _CrestRules({required  List<int> firstClear, required  List<int> replay}): _firstClear = firstClear,_replay = replay;
  factory _CrestRules.fromJson(Map<String, dynamic> json) => _$CrestRulesFromJson(json);

/// By Legend Stage 1–5.
 final  List<int> _firstClear;
/// By Legend Stage 1–5.
@override List<int> get firstClear {
  if (_firstClear is EqualUnmodifiableListView) return _firstClear;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_firstClear);
}

 final  List<int> _replay;
@override List<int> get replay {
  if (_replay is EqualUnmodifiableListView) return _replay;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_replay);
}


/// Create a copy of CrestRules
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CrestRulesCopyWith<_CrestRules> get copyWith => __$CrestRulesCopyWithImpl<_CrestRules>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CrestRulesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CrestRules&&const DeepCollectionEquality().equals(other.firstClear, _firstClear)&&const DeepCollectionEquality().equals(other.replay, _replay));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_firstClear),const DeepCollectionEquality().hash(_replay));
}

@override
String toString() {
    return 'CrestRules(firstClear: $firstClear, replay: $replay)';
}


}

/// @nodoc
abstract mixin class _$CrestRulesCopyWith<$Res> implements $CrestRulesCopyWith<$Res> {
  factory _$CrestRulesCopyWith(_CrestRules value, $Res Function(_CrestRules) _then) = __$CrestRulesCopyWithImpl;
@override @useResult
$Res call({
 List<int> firstClear, List<int> replay
});




}
/// @nodoc
class __$CrestRulesCopyWithImpl<$Res>
    implements _$CrestRulesCopyWith<$Res> {
  __$CrestRulesCopyWithImpl(this._self, this._then);

  final _CrestRules _self;
  final $Res Function(_CrestRules) _then;

/// Create a copy of CrestRules
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? firstClear = null,Object? replay = null,}) {
  return _then(_CrestRules(
firstClear: null == firstClear ? _self._firstClear : firstClear // ignore: cast_nullable_to_non_nullable
as List<int>,replay: null == replay ? _self._replay : replay // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}


/// @nodoc
mixin _$DustRules {

 int get infiniteBossFirst; int get infiniteBossRepeat; int get dailyCap; num get offlinePerHour;
/// Create a copy of DustRules
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DustRulesCopyWith<DustRules> get copyWith => _$DustRulesCopyWithImpl<DustRules>(this as DustRules, _$identity);

  /// Serializes this DustRules to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DustRules;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DustRules&&(identical(other.infiniteBossFirst, _this.infiniteBossFirst) || other.infiniteBossFirst == _this.infiniteBossFirst)&&(identical(other.infiniteBossRepeat, _this.infiniteBossRepeat) || other.infiniteBossRepeat == _this.infiniteBossRepeat)&&(identical(other.dailyCap, _this.dailyCap) || other.dailyCap == _this.dailyCap)&&(identical(other.offlinePerHour, _this.offlinePerHour) || other.offlinePerHour == _this.offlinePerHour));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DustRules;
  return Object.hash(runtimeType,_this.infiniteBossFirst,_this.infiniteBossRepeat,_this.dailyCap,_this.offlinePerHour);
}

@override
String toString() {
  final _this = this as DustRules;
  return 'DustRules(infiniteBossFirst: ${_this.infiniteBossFirst}, infiniteBossRepeat: ${_this.infiniteBossRepeat}, dailyCap: ${_this.dailyCap}, offlinePerHour: ${_this.offlinePerHour})';
}


}

/// @nodoc
abstract mixin class $DustRulesCopyWith<$Res>  {
  factory $DustRulesCopyWith(DustRules value, $Res Function(DustRules) _then) = _$DustRulesCopyWithImpl;
@useResult
$Res call({
 int infiniteBossFirst, int infiniteBossRepeat, int dailyCap, num offlinePerHour
});




}
/// @nodoc
class _$DustRulesCopyWithImpl<$Res>
    implements $DustRulesCopyWith<$Res> {
  _$DustRulesCopyWithImpl(this._self, this._then);

  final DustRules _self;
  final $Res Function(DustRules) _then;

/// Create a copy of DustRules
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? infiniteBossFirst = null,Object? infiniteBossRepeat = null,Object? dailyCap = null,Object? offlinePerHour = null,}) {
  return _then(DustRules(
infiniteBossFirst: null == infiniteBossFirst ? _self.infiniteBossFirst : infiniteBossFirst // ignore: cast_nullable_to_non_nullable
as int,infiniteBossRepeat: null == infiniteBossRepeat ? _self.infiniteBossRepeat : infiniteBossRepeat // ignore: cast_nullable_to_non_nullable
as int,dailyCap: null == dailyCap ? _self.dailyCap : dailyCap // ignore: cast_nullable_to_non_nullable
as int,offlinePerHour: null == offlinePerHour ? _self.offlinePerHour : offlinePerHour // ignore: cast_nullable_to_non_nullable
as num,
  ));
}

}


/// Adds pattern-matching-related methods to [DustRules].
extension DustRulesPatterns on DustRules {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DustRules value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DustRules() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DustRules value)  $default,){
final _that = this;
switch (_that) {
case _DustRules():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DustRules value)?  $default,){
final _that = this;
switch (_that) {
case _DustRules() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int infiniteBossFirst,  int infiniteBossRepeat,  int dailyCap,  num offlinePerHour)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DustRules() when $default != null:
return $default(_that.infiniteBossFirst,_that.infiniteBossRepeat,_that.dailyCap,_that.offlinePerHour);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int infiniteBossFirst,  int infiniteBossRepeat,  int dailyCap,  num offlinePerHour)  $default,) {final _that = this;
switch (_that) {
case _DustRules():
return $default(_that.infiniteBossFirst,_that.infiniteBossRepeat,_that.dailyCap,_that.offlinePerHour);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int infiniteBossFirst,  int infiniteBossRepeat,  int dailyCap,  num offlinePerHour)?  $default,) {final _that = this;
switch (_that) {
case _DustRules() when $default != null:
return $default(_that.infiniteBossFirst,_that.infiniteBossRepeat,_that.dailyCap,_that.offlinePerHour);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DustRules implements DustRules {
  const _DustRules({required this.infiniteBossFirst, required this.infiniteBossRepeat, required this.dailyCap, required this.offlinePerHour});
  factory _DustRules.fromJson(Map<String, dynamic> json) => _$DustRulesFromJson(json);

@override final  int infiniteBossFirst;
@override final  int infiniteBossRepeat;
@override final  int dailyCap;
@override final  num offlinePerHour;

/// Create a copy of DustRules
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DustRulesCopyWith<_DustRules> get copyWith => __$DustRulesCopyWithImpl<_DustRules>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DustRulesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DustRules&&(identical(other.infiniteBossFirst, infiniteBossFirst) || other.infiniteBossFirst == infiniteBossFirst)&&(identical(other.infiniteBossRepeat, infiniteBossRepeat) || other.infiniteBossRepeat == infiniteBossRepeat)&&(identical(other.dailyCap, dailyCap) || other.dailyCap == dailyCap)&&(identical(other.offlinePerHour, offlinePerHour) || other.offlinePerHour == offlinePerHour));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,infiniteBossFirst,infiniteBossRepeat,dailyCap,offlinePerHour);
}

@override
String toString() {
    return 'DustRules(infiniteBossFirst: $infiniteBossFirst, infiniteBossRepeat: $infiniteBossRepeat, dailyCap: $dailyCap, offlinePerHour: $offlinePerHour)';
}


}

/// @nodoc
abstract mixin class _$DustRulesCopyWith<$Res> implements $DustRulesCopyWith<$Res> {
  factory _$DustRulesCopyWith(_DustRules value, $Res Function(_DustRules) _then) = __$DustRulesCopyWithImpl;
@override @useResult
$Res call({
 int infiniteBossFirst, int infiniteBossRepeat, int dailyCap, num offlinePerHour
});




}
/// @nodoc
class __$DustRulesCopyWithImpl<$Res>
    implements _$DustRulesCopyWith<$Res> {
  __$DustRulesCopyWithImpl(this._self, this._then);

  final _DustRules _self;
  final $Res Function(_DustRules) _then;

/// Create a copy of DustRules
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? infiniteBossFirst = null,Object? infiniteBossRepeat = null,Object? dailyCap = null,Object? offlinePerHour = null,}) {
  return _then(_DustRules(
infiniteBossFirst: null == infiniteBossFirst ? _self.infiniteBossFirst : infiniteBossFirst // ignore: cast_nullable_to_non_nullable
as int,infiniteBossRepeat: null == infiniteBossRepeat ? _self.infiniteBossRepeat : infiniteBossRepeat // ignore: cast_nullable_to_non_nullable
as int,dailyCap: null == dailyCap ? _self.dailyCap : dailyCap // ignore: cast_nullable_to_non_nullable
as int,offlinePerHour: null == offlinePerHour ? _self.offlinePerHour : offlinePerHour // ignore: cast_nullable_to_non_nullable
as num,
  ));
}


}


/// @nodoc
mixin _$CoreRules {

 Map<String, num> get raid; int get weeklyQuests; List<int> get event;
/// Create a copy of CoreRules
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoreRulesCopyWith<CoreRules> get copyWith => _$CoreRulesCopyWithImpl<CoreRules>(this as CoreRules, _$identity);

  /// Serializes this CoreRules to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CoreRules;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoreRules&&const DeepCollectionEquality().equals(other.raid, _this.raid)&&(identical(other.weeklyQuests, _this.weeklyQuests) || other.weeklyQuests == _this.weeklyQuests)&&const DeepCollectionEquality().equals(other.event, _this.event));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CoreRules;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.raid),_this.weeklyQuests,const DeepCollectionEquality().hash(_this.event));
}

@override
String toString() {
  final _this = this as CoreRules;
  return 'CoreRules(raid: ${_this.raid}, weeklyQuests: ${_this.weeklyQuests}, event: ${_this.event})';
}


}

/// @nodoc
abstract mixin class $CoreRulesCopyWith<$Res>  {
  factory $CoreRulesCopyWith(CoreRules value, $Res Function(CoreRules) _then) = _$CoreRulesCopyWithImpl;
@useResult
$Res call({
 Map<String, num> raid, int weeklyQuests, List<int> event
});




}
/// @nodoc
class _$CoreRulesCopyWithImpl<$Res>
    implements $CoreRulesCopyWith<$Res> {
  _$CoreRulesCopyWithImpl(this._self, this._then);

  final CoreRules _self;
  final $Res Function(CoreRules) _then;

/// Create a copy of CoreRules
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? raid = null,Object? weeklyQuests = null,Object? event = null,}) {
  return _then(CoreRules(
raid: null == raid ? _self.raid : raid // ignore: cast_nullable_to_non_nullable
as Map<String, num>,weeklyQuests: null == weeklyQuests ? _self.weeklyQuests : weeklyQuests // ignore: cast_nullable_to_non_nullable
as int,event: null == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [CoreRules].
extension CoreRulesPatterns on CoreRules {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoreRules value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoreRules() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoreRules value)  $default,){
final _that = this;
switch (_that) {
case _CoreRules():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoreRules value)?  $default,){
final _that = this;
switch (_that) {
case _CoreRules() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, num> raid,  int weeklyQuests,  List<int> event)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoreRules() when $default != null:
return $default(_that.raid,_that.weeklyQuests,_that.event);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, num> raid,  int weeklyQuests,  List<int> event)  $default,) {final _that = this;
switch (_that) {
case _CoreRules():
return $default(_that.raid,_that.weeklyQuests,_that.event);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, num> raid,  int weeklyQuests,  List<int> event)?  $default,) {final _that = this;
switch (_that) {
case _CoreRules() when $default != null:
return $default(_that.raid,_that.weeklyQuests,_that.event);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CoreRules implements CoreRules {
  const _CoreRules({required  Map<String, num> raid, required this.weeklyQuests, required  List<int> event}): _raid = raid,_event = event;
  factory _CoreRules.fromJson(Map<String, dynamic> json) => _$CoreRulesFromJson(json);

 final  Map<String, num> _raid;
@override Map<String, num> get raid {
  if (_raid is EqualUnmodifiableMapView) return _raid;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_raid);
}

@override final  int weeklyQuests;
 final  List<int> _event;
@override List<int> get event {
  if (_event is EqualUnmodifiableListView) return _event;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_event);
}


/// Create a copy of CoreRules
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoreRulesCopyWith<_CoreRules> get copyWith => __$CoreRulesCopyWithImpl<_CoreRules>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CoreRulesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoreRules&&const DeepCollectionEquality().equals(other.raid, _raid)&&(identical(other.weeklyQuests, weeklyQuests) || other.weeklyQuests == weeklyQuests)&&const DeepCollectionEquality().equals(other.event, _event));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_raid),weeklyQuests,const DeepCollectionEquality().hash(_event));
}

@override
String toString() {
    return 'CoreRules(raid: $raid, weeklyQuests: $weeklyQuests, event: $event)';
}


}

/// @nodoc
abstract mixin class _$CoreRulesCopyWith<$Res> implements $CoreRulesCopyWith<$Res> {
  factory _$CoreRulesCopyWith(_CoreRules value, $Res Function(_CoreRules) _then) = __$CoreRulesCopyWithImpl;
@override @useResult
$Res call({
 Map<String, num> raid, int weeklyQuests, List<int> event
});




}
/// @nodoc
class __$CoreRulesCopyWithImpl<$Res>
    implements _$CoreRulesCopyWith<$Res> {
  __$CoreRulesCopyWithImpl(this._self, this._then);

  final _CoreRules _self;
  final $Res Function(_CoreRules) _then;

/// Create a copy of CoreRules
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? raid = null,Object? weeklyQuests = null,Object? event = null,}) {
  return _then(_CoreRules(
raid: null == raid ? _self._raid : raid // ignore: cast_nullable_to_non_nullable
as Map<String, num>,weeklyQuests: null == weeklyQuests ? _self.weeklyQuests : weeklyQuests // ignore: cast_nullable_to_non_nullable
as int,event: null == event ? _self._event : event // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}


/// @nodoc
mixin _$RelicRules {

 int get infiniteFirstMilestone; int get infiniteRepeatMilestone; int get dailyCapPerMyth; Map<String, num> get raid; List<int> get event;
/// Create a copy of RelicRules
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RelicRulesCopyWith<RelicRules> get copyWith => _$RelicRulesCopyWithImpl<RelicRules>(this as RelicRules, _$identity);

  /// Serializes this RelicRules to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RelicRules;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RelicRules&&(identical(other.infiniteFirstMilestone, _this.infiniteFirstMilestone) || other.infiniteFirstMilestone == _this.infiniteFirstMilestone)&&(identical(other.infiniteRepeatMilestone, _this.infiniteRepeatMilestone) || other.infiniteRepeatMilestone == _this.infiniteRepeatMilestone)&&(identical(other.dailyCapPerMyth, _this.dailyCapPerMyth) || other.dailyCapPerMyth == _this.dailyCapPerMyth)&&const DeepCollectionEquality().equals(other.raid, _this.raid)&&const DeepCollectionEquality().equals(other.event, _this.event));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RelicRules;
  return Object.hash(runtimeType,_this.infiniteFirstMilestone,_this.infiniteRepeatMilestone,_this.dailyCapPerMyth,const DeepCollectionEquality().hash(_this.raid),const DeepCollectionEquality().hash(_this.event));
}

@override
String toString() {
  final _this = this as RelicRules;
  return 'RelicRules(infiniteFirstMilestone: ${_this.infiniteFirstMilestone}, infiniteRepeatMilestone: ${_this.infiniteRepeatMilestone}, dailyCapPerMyth: ${_this.dailyCapPerMyth}, raid: ${_this.raid}, event: ${_this.event})';
}


}

/// @nodoc
abstract mixin class $RelicRulesCopyWith<$Res>  {
  factory $RelicRulesCopyWith(RelicRules value, $Res Function(RelicRules) _then) = _$RelicRulesCopyWithImpl;
@useResult
$Res call({
 int infiniteFirstMilestone, int infiniteRepeatMilestone, int dailyCapPerMyth, Map<String, num> raid, List<int> event
});




}
/// @nodoc
class _$RelicRulesCopyWithImpl<$Res>
    implements $RelicRulesCopyWith<$Res> {
  _$RelicRulesCopyWithImpl(this._self, this._then);

  final RelicRules _self;
  final $Res Function(RelicRules) _then;

/// Create a copy of RelicRules
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? infiniteFirstMilestone = null,Object? infiniteRepeatMilestone = null,Object? dailyCapPerMyth = null,Object? raid = null,Object? event = null,}) {
  return _then(RelicRules(
infiniteFirstMilestone: null == infiniteFirstMilestone ? _self.infiniteFirstMilestone : infiniteFirstMilestone // ignore: cast_nullable_to_non_nullable
as int,infiniteRepeatMilestone: null == infiniteRepeatMilestone ? _self.infiniteRepeatMilestone : infiniteRepeatMilestone // ignore: cast_nullable_to_non_nullable
as int,dailyCapPerMyth: null == dailyCapPerMyth ? _self.dailyCapPerMyth : dailyCapPerMyth // ignore: cast_nullable_to_non_nullable
as int,raid: null == raid ? _self.raid : raid // ignore: cast_nullable_to_non_nullable
as Map<String, num>,event: null == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [RelicRules].
extension RelicRulesPatterns on RelicRules {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RelicRules value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RelicRules() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RelicRules value)  $default,){
final _that = this;
switch (_that) {
case _RelicRules():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RelicRules value)?  $default,){
final _that = this;
switch (_that) {
case _RelicRules() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int infiniteFirstMilestone,  int infiniteRepeatMilestone,  int dailyCapPerMyth,  Map<String, num> raid,  List<int> event)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RelicRules() when $default != null:
return $default(_that.infiniteFirstMilestone,_that.infiniteRepeatMilestone,_that.dailyCapPerMyth,_that.raid,_that.event);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int infiniteFirstMilestone,  int infiniteRepeatMilestone,  int dailyCapPerMyth,  Map<String, num> raid,  List<int> event)  $default,) {final _that = this;
switch (_that) {
case _RelicRules():
return $default(_that.infiniteFirstMilestone,_that.infiniteRepeatMilestone,_that.dailyCapPerMyth,_that.raid,_that.event);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int infiniteFirstMilestone,  int infiniteRepeatMilestone,  int dailyCapPerMyth,  Map<String, num> raid,  List<int> event)?  $default,) {final _that = this;
switch (_that) {
case _RelicRules() when $default != null:
return $default(_that.infiniteFirstMilestone,_that.infiniteRepeatMilestone,_that.dailyCapPerMyth,_that.raid,_that.event);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RelicRules implements RelicRules {
  const _RelicRules({required this.infiniteFirstMilestone, required this.infiniteRepeatMilestone, required this.dailyCapPerMyth, required  Map<String, num> raid, required  List<int> event}): _raid = raid,_event = event;
  factory _RelicRules.fromJson(Map<String, dynamic> json) => _$RelicRulesFromJson(json);

@override final  int infiniteFirstMilestone;
@override final  int infiniteRepeatMilestone;
@override final  int dailyCapPerMyth;
 final  Map<String, num> _raid;
@override Map<String, num> get raid {
  if (_raid is EqualUnmodifiableMapView) return _raid;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_raid);
}

 final  List<int> _event;
@override List<int> get event {
  if (_event is EqualUnmodifiableListView) return _event;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_event);
}


/// Create a copy of RelicRules
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RelicRulesCopyWith<_RelicRules> get copyWith => __$RelicRulesCopyWithImpl<_RelicRules>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RelicRulesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RelicRules&&(identical(other.infiniteFirstMilestone, infiniteFirstMilestone) || other.infiniteFirstMilestone == infiniteFirstMilestone)&&(identical(other.infiniteRepeatMilestone, infiniteRepeatMilestone) || other.infiniteRepeatMilestone == infiniteRepeatMilestone)&&(identical(other.dailyCapPerMyth, dailyCapPerMyth) || other.dailyCapPerMyth == dailyCapPerMyth)&&const DeepCollectionEquality().equals(other.raid, _raid)&&const DeepCollectionEquality().equals(other.event, _event));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,infiniteFirstMilestone,infiniteRepeatMilestone,dailyCapPerMyth,const DeepCollectionEquality().hash(_raid),const DeepCollectionEquality().hash(_event));
}

@override
String toString() {
    return 'RelicRules(infiniteFirstMilestone: $infiniteFirstMilestone, infiniteRepeatMilestone: $infiniteRepeatMilestone, dailyCapPerMyth: $dailyCapPerMyth, raid: $raid, event: $event)';
}


}

/// @nodoc
abstract mixin class _$RelicRulesCopyWith<$Res> implements $RelicRulesCopyWith<$Res> {
  factory _$RelicRulesCopyWith(_RelicRules value, $Res Function(_RelicRules) _then) = __$RelicRulesCopyWithImpl;
@override @useResult
$Res call({
 int infiniteFirstMilestone, int infiniteRepeatMilestone, int dailyCapPerMyth, Map<String, num> raid, List<int> event
});




}
/// @nodoc
class __$RelicRulesCopyWithImpl<$Res>
    implements _$RelicRulesCopyWith<$Res> {
  __$RelicRulesCopyWithImpl(this._self, this._then);

  final _RelicRules _self;
  final $Res Function(_RelicRules) _then;

/// Create a copy of RelicRules
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? infiniteFirstMilestone = null,Object? infiniteRepeatMilestone = null,Object? dailyCapPerMyth = null,Object? raid = null,Object? event = null,}) {
  return _then(_RelicRules(
infiniteFirstMilestone: null == infiniteFirstMilestone ? _self.infiniteFirstMilestone : infiniteFirstMilestone // ignore: cast_nullable_to_non_nullable
as int,infiniteRepeatMilestone: null == infiniteRepeatMilestone ? _self.infiniteRepeatMilestone : infiniteRepeatMilestone // ignore: cast_nullable_to_non_nullable
as int,dailyCapPerMyth: null == dailyCapPerMyth ? _self.dailyCapPerMyth : dailyCapPerMyth // ignore: cast_nullable_to_non_nullable
as int,raid: null == raid ? _self._raid : raid // ignore: cast_nullable_to_non_nullable
as Map<String, num>,event: null == event ? _self._event : event // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}


/// @nodoc
mixin _$SkillUpgradeCost {

/// Cost of skill level 2–5.
 List<int> get relics; List<int> get gold;
/// Create a copy of SkillUpgradeCost
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SkillUpgradeCostCopyWith<SkillUpgradeCost> get copyWith => _$SkillUpgradeCostCopyWithImpl<SkillUpgradeCost>(this as SkillUpgradeCost, _$identity);

  /// Serializes this SkillUpgradeCost to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SkillUpgradeCost;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SkillUpgradeCost&&const DeepCollectionEquality().equals(other.relics, _this.relics)&&const DeepCollectionEquality().equals(other.gold, _this.gold));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SkillUpgradeCost;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.relics),const DeepCollectionEquality().hash(_this.gold));
}

@override
String toString() {
  final _this = this as SkillUpgradeCost;
  return 'SkillUpgradeCost(relics: ${_this.relics}, gold: ${_this.gold})';
}


}

/// @nodoc
abstract mixin class $SkillUpgradeCostCopyWith<$Res>  {
  factory $SkillUpgradeCostCopyWith(SkillUpgradeCost value, $Res Function(SkillUpgradeCost) _then) = _$SkillUpgradeCostCopyWithImpl;
@useResult
$Res call({
 List<int> relics, List<int> gold
});




}
/// @nodoc
class _$SkillUpgradeCostCopyWithImpl<$Res>
    implements $SkillUpgradeCostCopyWith<$Res> {
  _$SkillUpgradeCostCopyWithImpl(this._self, this._then);

  final SkillUpgradeCost _self;
  final $Res Function(SkillUpgradeCost) _then;

/// Create a copy of SkillUpgradeCost
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? relics = null,Object? gold = null,}) {
  return _then(SkillUpgradeCost(
relics: null == relics ? _self.relics : relics // ignore: cast_nullable_to_non_nullable
as List<int>,gold: null == gold ? _self.gold : gold // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [SkillUpgradeCost].
extension SkillUpgradeCostPatterns on SkillUpgradeCost {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SkillUpgradeCost value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SkillUpgradeCost() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SkillUpgradeCost value)  $default,){
final _that = this;
switch (_that) {
case _SkillUpgradeCost():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SkillUpgradeCost value)?  $default,){
final _that = this;
switch (_that) {
case _SkillUpgradeCost() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<int> relics,  List<int> gold)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SkillUpgradeCost() when $default != null:
return $default(_that.relics,_that.gold);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<int> relics,  List<int> gold)  $default,) {final _that = this;
switch (_that) {
case _SkillUpgradeCost():
return $default(_that.relics,_that.gold);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<int> relics,  List<int> gold)?  $default,) {final _that = this;
switch (_that) {
case _SkillUpgradeCost() when $default != null:
return $default(_that.relics,_that.gold);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SkillUpgradeCost implements SkillUpgradeCost {
  const _SkillUpgradeCost({required  List<int> relics, required  List<int> gold}): _relics = relics,_gold = gold;
  factory _SkillUpgradeCost.fromJson(Map<String, dynamic> json) => _$SkillUpgradeCostFromJson(json);

/// Cost of skill level 2–5.
 final  List<int> _relics;
/// Cost of skill level 2–5.
@override List<int> get relics {
  if (_relics is EqualUnmodifiableListView) return _relics;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_relics);
}

 final  List<int> _gold;
@override List<int> get gold {
  if (_gold is EqualUnmodifiableListView) return _gold;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_gold);
}


/// Create a copy of SkillUpgradeCost
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SkillUpgradeCostCopyWith<_SkillUpgradeCost> get copyWith => __$SkillUpgradeCostCopyWithImpl<_SkillUpgradeCost>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SkillUpgradeCostToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SkillUpgradeCost&&const DeepCollectionEquality().equals(other.relics, _relics)&&const DeepCollectionEquality().equals(other.gold, _gold));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_relics),const DeepCollectionEquality().hash(_gold));
}

@override
String toString() {
    return 'SkillUpgradeCost(relics: $relics, gold: $gold)';
}


}

/// @nodoc
abstract mixin class _$SkillUpgradeCostCopyWith<$Res> implements $SkillUpgradeCostCopyWith<$Res> {
  factory _$SkillUpgradeCostCopyWith(_SkillUpgradeCost value, $Res Function(_SkillUpgradeCost) _then) = __$SkillUpgradeCostCopyWithImpl;
@override @useResult
$Res call({
 List<int> relics, List<int> gold
});




}
/// @nodoc
class __$SkillUpgradeCostCopyWithImpl<$Res>
    implements _$SkillUpgradeCostCopyWith<$Res> {
  __$SkillUpgradeCostCopyWithImpl(this._self, this._then);

  final _SkillUpgradeCost _self;
  final $Res Function(_SkillUpgradeCost) _then;

/// Create a copy of SkillUpgradeCost
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? relics = null,Object? gold = null,}) {
  return _then(_SkillUpgradeCost(
relics: null == relics ? _self._relics : relics // ignore: cast_nullable_to_non_nullable
as List<int>,gold: null == gold ? _self._gold : gold // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}


/// @nodoc
mixin _$ShinyTransfer {

 int get gold; int get relics;
/// Create a copy of ShinyTransfer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShinyTransferCopyWith<ShinyTransfer> get copyWith => _$ShinyTransferCopyWithImpl<ShinyTransfer>(this as ShinyTransfer, _$identity);

  /// Serializes this ShinyTransfer to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ShinyTransfer;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShinyTransfer&&(identical(other.gold, _this.gold) || other.gold == _this.gold)&&(identical(other.relics, _this.relics) || other.relics == _this.relics));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ShinyTransfer;
  return Object.hash(runtimeType,_this.gold,_this.relics);
}

@override
String toString() {
  final _this = this as ShinyTransfer;
  return 'ShinyTransfer(gold: ${_this.gold}, relics: ${_this.relics})';
}


}

/// @nodoc
abstract mixin class $ShinyTransferCopyWith<$Res>  {
  factory $ShinyTransferCopyWith(ShinyTransfer value, $Res Function(ShinyTransfer) _then) = _$ShinyTransferCopyWithImpl;
@useResult
$Res call({
 int gold, int relics
});




}
/// @nodoc
class _$ShinyTransferCopyWithImpl<$Res>
    implements $ShinyTransferCopyWith<$Res> {
  _$ShinyTransferCopyWithImpl(this._self, this._then);

  final ShinyTransfer _self;
  final $Res Function(ShinyTransfer) _then;

/// Create a copy of ShinyTransfer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? gold = null,Object? relics = null,}) {
  return _then(ShinyTransfer(
gold: null == gold ? _self.gold : gold // ignore: cast_nullable_to_non_nullable
as int,relics: null == relics ? _self.relics : relics // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ShinyTransfer].
extension ShinyTransferPatterns on ShinyTransfer {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShinyTransfer value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShinyTransfer() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShinyTransfer value)  $default,){
final _that = this;
switch (_that) {
case _ShinyTransfer():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShinyTransfer value)?  $default,){
final _that = this;
switch (_that) {
case _ShinyTransfer() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int gold,  int relics)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShinyTransfer() when $default != null:
return $default(_that.gold,_that.relics);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int gold,  int relics)  $default,) {final _that = this;
switch (_that) {
case _ShinyTransfer():
return $default(_that.gold,_that.relics);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int gold,  int relics)?  $default,) {final _that = this;
switch (_that) {
case _ShinyTransfer() when $default != null:
return $default(_that.gold,_that.relics);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShinyTransfer implements ShinyTransfer {
  const _ShinyTransfer({required this.gold, required this.relics});
  factory _ShinyTransfer.fromJson(Map<String, dynamic> json) => _$ShinyTransferFromJson(json);

@override final  int gold;
@override final  int relics;

/// Create a copy of ShinyTransfer
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShinyTransferCopyWith<_ShinyTransfer> get copyWith => __$ShinyTransferCopyWithImpl<_ShinyTransfer>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShinyTransferToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShinyTransfer&&(identical(other.gold, gold) || other.gold == gold)&&(identical(other.relics, relics) || other.relics == relics));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,gold,relics);
}

@override
String toString() {
    return 'ShinyTransfer(gold: $gold, relics: $relics)';
}


}

/// @nodoc
abstract mixin class _$ShinyTransferCopyWith<$Res> implements $ShinyTransferCopyWith<$Res> {
  factory _$ShinyTransferCopyWith(_ShinyTransfer value, $Res Function(_ShinyTransfer) _then) = __$ShinyTransferCopyWithImpl;
@override @useResult
$Res call({
 int gold, int relics
});




}
/// @nodoc
class __$ShinyTransferCopyWithImpl<$Res>
    implements _$ShinyTransferCopyWith<$Res> {
  __$ShinyTransferCopyWithImpl(this._self, this._then);

  final _ShinyTransfer _self;
  final $Res Function(_ShinyTransfer) _then;

/// Create a copy of ShinyTransfer
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? gold = null,Object? relics = null,}) {
  return _then(_ShinyTransfer(
gold: null == gold ? _self.gold : gold // ignore: cast_nullable_to_non_nullable
as int,relics: null == relics ? _self.relics : relics // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$RaidTickets {

/// Kill kind (`regular`, `elite`, `boss`) → drop chance.
 Map<String, double> get chance; int get dailyCap; int get holdCap; int get fromChapter; int get costPerRaid;
/// Create a copy of RaidTickets
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RaidTicketsCopyWith<RaidTickets> get copyWith => _$RaidTicketsCopyWithImpl<RaidTickets>(this as RaidTickets, _$identity);

  /// Serializes this RaidTickets to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RaidTickets;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RaidTickets&&const DeepCollectionEquality().equals(other.chance, _this.chance)&&(identical(other.dailyCap, _this.dailyCap) || other.dailyCap == _this.dailyCap)&&(identical(other.holdCap, _this.holdCap) || other.holdCap == _this.holdCap)&&(identical(other.fromChapter, _this.fromChapter) || other.fromChapter == _this.fromChapter)&&(identical(other.costPerRaid, _this.costPerRaid) || other.costPerRaid == _this.costPerRaid));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RaidTickets;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.chance),_this.dailyCap,_this.holdCap,_this.fromChapter,_this.costPerRaid);
}

@override
String toString() {
  final _this = this as RaidTickets;
  return 'RaidTickets(chance: ${_this.chance}, dailyCap: ${_this.dailyCap}, holdCap: ${_this.holdCap}, fromChapter: ${_this.fromChapter}, costPerRaid: ${_this.costPerRaid})';
}


}

/// @nodoc
abstract mixin class $RaidTicketsCopyWith<$Res>  {
  factory $RaidTicketsCopyWith(RaidTickets value, $Res Function(RaidTickets) _then) = _$RaidTicketsCopyWithImpl;
@useResult
$Res call({
 Map<String, double> chance, int dailyCap, int holdCap, int fromChapter, int costPerRaid
});




}
/// @nodoc
class _$RaidTicketsCopyWithImpl<$Res>
    implements $RaidTicketsCopyWith<$Res> {
  _$RaidTicketsCopyWithImpl(this._self, this._then);

  final RaidTickets _self;
  final $Res Function(RaidTickets) _then;

/// Create a copy of RaidTickets
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chance = null,Object? dailyCap = null,Object? holdCap = null,Object? fromChapter = null,Object? costPerRaid = null,}) {
  return _then(RaidTickets(
chance: null == chance ? _self.chance : chance // ignore: cast_nullable_to_non_nullable
as Map<String, double>,dailyCap: null == dailyCap ? _self.dailyCap : dailyCap // ignore: cast_nullable_to_non_nullable
as int,holdCap: null == holdCap ? _self.holdCap : holdCap // ignore: cast_nullable_to_non_nullable
as int,fromChapter: null == fromChapter ? _self.fromChapter : fromChapter // ignore: cast_nullable_to_non_nullable
as int,costPerRaid: null == costPerRaid ? _self.costPerRaid : costPerRaid // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [RaidTickets].
extension RaidTicketsPatterns on RaidTickets {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RaidTickets value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RaidTickets() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RaidTickets value)  $default,){
final _that = this;
switch (_that) {
case _RaidTickets():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RaidTickets value)?  $default,){
final _that = this;
switch (_that) {
case _RaidTickets() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, double> chance,  int dailyCap,  int holdCap,  int fromChapter,  int costPerRaid)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RaidTickets() when $default != null:
return $default(_that.chance,_that.dailyCap,_that.holdCap,_that.fromChapter,_that.costPerRaid);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, double> chance,  int dailyCap,  int holdCap,  int fromChapter,  int costPerRaid)  $default,) {final _that = this;
switch (_that) {
case _RaidTickets():
return $default(_that.chance,_that.dailyCap,_that.holdCap,_that.fromChapter,_that.costPerRaid);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, double> chance,  int dailyCap,  int holdCap,  int fromChapter,  int costPerRaid)?  $default,) {final _that = this;
switch (_that) {
case _RaidTickets() when $default != null:
return $default(_that.chance,_that.dailyCap,_that.holdCap,_that.fromChapter,_that.costPerRaid);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RaidTickets implements RaidTickets {
  const _RaidTickets({required  Map<String, double> chance, required this.dailyCap, required this.holdCap, required this.fromChapter, required this.costPerRaid}): _chance = chance;
  factory _RaidTickets.fromJson(Map<String, dynamic> json) => _$RaidTicketsFromJson(json);

/// Kill kind (`regular`, `elite`, `boss`) → drop chance.
 final  Map<String, double> _chance;
/// Kill kind (`regular`, `elite`, `boss`) → drop chance.
@override Map<String, double> get chance {
  if (_chance is EqualUnmodifiableMapView) return _chance;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_chance);
}

@override final  int dailyCap;
@override final  int holdCap;
@override final  int fromChapter;
@override final  int costPerRaid;

/// Create a copy of RaidTickets
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RaidTicketsCopyWith<_RaidTickets> get copyWith => __$RaidTicketsCopyWithImpl<_RaidTickets>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RaidTicketsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RaidTickets&&const DeepCollectionEquality().equals(other.chance, _chance)&&(identical(other.dailyCap, dailyCap) || other.dailyCap == dailyCap)&&(identical(other.holdCap, holdCap) || other.holdCap == holdCap)&&(identical(other.fromChapter, fromChapter) || other.fromChapter == fromChapter)&&(identical(other.costPerRaid, costPerRaid) || other.costPerRaid == costPerRaid));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_chance),dailyCap,holdCap,fromChapter,costPerRaid);
}

@override
String toString() {
    return 'RaidTickets(chance: $chance, dailyCap: $dailyCap, holdCap: $holdCap, fromChapter: $fromChapter, costPerRaid: $costPerRaid)';
}


}

/// @nodoc
abstract mixin class _$RaidTicketsCopyWith<$Res> implements $RaidTicketsCopyWith<$Res> {
  factory _$RaidTicketsCopyWith(_RaidTickets value, $Res Function(_RaidTickets) _then) = __$RaidTicketsCopyWithImpl;
@override @useResult
$Res call({
 Map<String, double> chance, int dailyCap, int holdCap, int fromChapter, int costPerRaid
});




}
/// @nodoc
class __$RaidTicketsCopyWithImpl<$Res>
    implements _$RaidTicketsCopyWith<$Res> {
  __$RaidTicketsCopyWithImpl(this._self, this._then);

  final _RaidTickets _self;
  final $Res Function(_RaidTickets) _then;

/// Create a copy of RaidTickets
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chance = null,Object? dailyCap = null,Object? holdCap = null,Object? fromChapter = null,Object? costPerRaid = null,}) {
  return _then(_RaidTickets(
chance: null == chance ? _self._chance : chance // ignore: cast_nullable_to_non_nullable
as Map<String, double>,dailyCap: null == dailyCap ? _self.dailyCap : dailyCap // ignore: cast_nullable_to_non_nullable
as int,holdCap: null == holdCap ? _self.holdCap : holdCap // ignore: cast_nullable_to_non_nullable
as int,fromChapter: null == fromChapter ? _self.fromChapter : fromChapter // ignore: cast_nullable_to_non_nullable
as int,costPerRaid: null == costPerRaid ? _self.costPerRaid : costPerRaid // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$FriendshipRules {

 List<FriendshipShopEntry> get shop; int get fpLenderPerBorrow; int get fpLenderDailyCap; int get fpBorrowerPerBorrow; int get fpPerSend; int get dailySendCap;
/// Create a copy of FriendshipRules
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FriendshipRulesCopyWith<FriendshipRules> get copyWith => _$FriendshipRulesCopyWithImpl<FriendshipRules>(this as FriendshipRules, _$identity);

  /// Serializes this FriendshipRules to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FriendshipRules;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FriendshipRules&&const DeepCollectionEquality().equals(other.shop, _this.shop)&&(identical(other.fpLenderPerBorrow, _this.fpLenderPerBorrow) || other.fpLenderPerBorrow == _this.fpLenderPerBorrow)&&(identical(other.fpLenderDailyCap, _this.fpLenderDailyCap) || other.fpLenderDailyCap == _this.fpLenderDailyCap)&&(identical(other.fpBorrowerPerBorrow, _this.fpBorrowerPerBorrow) || other.fpBorrowerPerBorrow == _this.fpBorrowerPerBorrow)&&(identical(other.fpPerSend, _this.fpPerSend) || other.fpPerSend == _this.fpPerSend)&&(identical(other.dailySendCap, _this.dailySendCap) || other.dailySendCap == _this.dailySendCap));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FriendshipRules;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.shop),_this.fpLenderPerBorrow,_this.fpLenderDailyCap,_this.fpBorrowerPerBorrow,_this.fpPerSend,_this.dailySendCap);
}

@override
String toString() {
  final _this = this as FriendshipRules;
  return 'FriendshipRules(shop: ${_this.shop}, fpLenderPerBorrow: ${_this.fpLenderPerBorrow}, fpLenderDailyCap: ${_this.fpLenderDailyCap}, fpBorrowerPerBorrow: ${_this.fpBorrowerPerBorrow}, fpPerSend: ${_this.fpPerSend}, dailySendCap: ${_this.dailySendCap})';
}


}

/// @nodoc
abstract mixin class $FriendshipRulesCopyWith<$Res>  {
  factory $FriendshipRulesCopyWith(FriendshipRules value, $Res Function(FriendshipRules) _then) = _$FriendshipRulesCopyWithImpl;
@useResult
$Res call({
 List<FriendshipShopEntry> shop, int fpLenderPerBorrow, int fpLenderDailyCap, int fpBorrowerPerBorrow, int fpPerSend, int dailySendCap
});




}
/// @nodoc
class _$FriendshipRulesCopyWithImpl<$Res>
    implements $FriendshipRulesCopyWith<$Res> {
  _$FriendshipRulesCopyWithImpl(this._self, this._then);

  final FriendshipRules _self;
  final $Res Function(FriendshipRules) _then;

/// Create a copy of FriendshipRules
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? shop = null,Object? fpLenderPerBorrow = null,Object? fpLenderDailyCap = null,Object? fpBorrowerPerBorrow = null,Object? fpPerSend = null,Object? dailySendCap = null,}) {
  return _then(FriendshipRules(
shop: null == shop ? _self.shop : shop // ignore: cast_nullable_to_non_nullable
as List<FriendshipShopEntry>,fpLenderPerBorrow: null == fpLenderPerBorrow ? _self.fpLenderPerBorrow : fpLenderPerBorrow // ignore: cast_nullable_to_non_nullable
as int,fpLenderDailyCap: null == fpLenderDailyCap ? _self.fpLenderDailyCap : fpLenderDailyCap // ignore: cast_nullable_to_non_nullable
as int,fpBorrowerPerBorrow: null == fpBorrowerPerBorrow ? _self.fpBorrowerPerBorrow : fpBorrowerPerBorrow // ignore: cast_nullable_to_non_nullable
as int,fpPerSend: null == fpPerSend ? _self.fpPerSend : fpPerSend // ignore: cast_nullable_to_non_nullable
as int,dailySendCap: null == dailySendCap ? _self.dailySendCap : dailySendCap // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [FriendshipRules].
extension FriendshipRulesPatterns on FriendshipRules {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FriendshipRules value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FriendshipRules() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FriendshipRules value)  $default,){
final _that = this;
switch (_that) {
case _FriendshipRules():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FriendshipRules value)?  $default,){
final _that = this;
switch (_that) {
case _FriendshipRules() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<FriendshipShopEntry> shop,  int fpLenderPerBorrow,  int fpLenderDailyCap,  int fpBorrowerPerBorrow,  int fpPerSend,  int dailySendCap)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FriendshipRules() when $default != null:
return $default(_that.shop,_that.fpLenderPerBorrow,_that.fpLenderDailyCap,_that.fpBorrowerPerBorrow,_that.fpPerSend,_that.dailySendCap);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<FriendshipShopEntry> shop,  int fpLenderPerBorrow,  int fpLenderDailyCap,  int fpBorrowerPerBorrow,  int fpPerSend,  int dailySendCap)  $default,) {final _that = this;
switch (_that) {
case _FriendshipRules():
return $default(_that.shop,_that.fpLenderPerBorrow,_that.fpLenderDailyCap,_that.fpBorrowerPerBorrow,_that.fpPerSend,_that.dailySendCap);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<FriendshipShopEntry> shop,  int fpLenderPerBorrow,  int fpLenderDailyCap,  int fpBorrowerPerBorrow,  int fpPerSend,  int dailySendCap)?  $default,) {final _that = this;
switch (_that) {
case _FriendshipRules() when $default != null:
return $default(_that.shop,_that.fpLenderPerBorrow,_that.fpLenderDailyCap,_that.fpBorrowerPerBorrow,_that.fpPerSend,_that.dailySendCap);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FriendshipRules implements FriendshipRules {
  const _FriendshipRules({required  List<FriendshipShopEntry> shop, required this.fpLenderPerBorrow, required this.fpLenderDailyCap, required this.fpBorrowerPerBorrow, required this.fpPerSend, required this.dailySendCap}): _shop = shop;
  factory _FriendshipRules.fromJson(Map<String, dynamic> json) => _$FriendshipRulesFromJson(json);

 final  List<FriendshipShopEntry> _shop;
@override List<FriendshipShopEntry> get shop {
  if (_shop is EqualUnmodifiableListView) return _shop;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_shop);
}

@override final  int fpLenderPerBorrow;
@override final  int fpLenderDailyCap;
@override final  int fpBorrowerPerBorrow;
@override final  int fpPerSend;
@override final  int dailySendCap;

/// Create a copy of FriendshipRules
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FriendshipRulesCopyWith<_FriendshipRules> get copyWith => __$FriendshipRulesCopyWithImpl<_FriendshipRules>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FriendshipRulesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FriendshipRules&&const DeepCollectionEquality().equals(other.shop, _shop)&&(identical(other.fpLenderPerBorrow, fpLenderPerBorrow) || other.fpLenderPerBorrow == fpLenderPerBorrow)&&(identical(other.fpLenderDailyCap, fpLenderDailyCap) || other.fpLenderDailyCap == fpLenderDailyCap)&&(identical(other.fpBorrowerPerBorrow, fpBorrowerPerBorrow) || other.fpBorrowerPerBorrow == fpBorrowerPerBorrow)&&(identical(other.fpPerSend, fpPerSend) || other.fpPerSend == fpPerSend)&&(identical(other.dailySendCap, dailySendCap) || other.dailySendCap == dailySendCap));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_shop),fpLenderPerBorrow,fpLenderDailyCap,fpBorrowerPerBorrow,fpPerSend,dailySendCap);
}

@override
String toString() {
    return 'FriendshipRules(shop: $shop, fpLenderPerBorrow: $fpLenderPerBorrow, fpLenderDailyCap: $fpLenderDailyCap, fpBorrowerPerBorrow: $fpBorrowerPerBorrow, fpPerSend: $fpPerSend, dailySendCap: $dailySendCap)';
}


}

/// @nodoc
abstract mixin class _$FriendshipRulesCopyWith<$Res> implements $FriendshipRulesCopyWith<$Res> {
  factory _$FriendshipRulesCopyWith(_FriendshipRules value, $Res Function(_FriendshipRules) _then) = __$FriendshipRulesCopyWithImpl;
@override @useResult
$Res call({
 List<FriendshipShopEntry> shop, int fpLenderPerBorrow, int fpLenderDailyCap, int fpBorrowerPerBorrow, int fpPerSend, int dailySendCap
});




}
/// @nodoc
class __$FriendshipRulesCopyWithImpl<$Res>
    implements _$FriendshipRulesCopyWith<$Res> {
  __$FriendshipRulesCopyWithImpl(this._self, this._then);

  final _FriendshipRules _self;
  final $Res Function(_FriendshipRules) _then;

/// Create a copy of FriendshipRules
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? shop = null,Object? fpLenderPerBorrow = null,Object? fpLenderDailyCap = null,Object? fpBorrowerPerBorrow = null,Object? fpPerSend = null,Object? dailySendCap = null,}) {
  return _then(_FriendshipRules(
shop: null == shop ? _self._shop : shop // ignore: cast_nullable_to_non_nullable
as List<FriendshipShopEntry>,fpLenderPerBorrow: null == fpLenderPerBorrow ? _self.fpLenderPerBorrow : fpLenderPerBorrow // ignore: cast_nullable_to_non_nullable
as int,fpLenderDailyCap: null == fpLenderDailyCap ? _self.fpLenderDailyCap : fpLenderDailyCap // ignore: cast_nullable_to_non_nullable
as int,fpBorrowerPerBorrow: null == fpBorrowerPerBorrow ? _self.fpBorrowerPerBorrow : fpBorrowerPerBorrow // ignore: cast_nullable_to_non_nullable
as int,fpPerSend: null == fpPerSend ? _self.fpPerSend : fpPerSend // ignore: cast_nullable_to_non_nullable
as int,dailySendCap: null == dailySendCap ? _self.dailySendCap : dailySendCap // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$FriendshipShopEntry {

 String get item; int get n; int get fp; String? get limit;
/// Create a copy of FriendshipShopEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FriendshipShopEntryCopyWith<FriendshipShopEntry> get copyWith => _$FriendshipShopEntryCopyWithImpl<FriendshipShopEntry>(this as FriendshipShopEntry, _$identity);

  /// Serializes this FriendshipShopEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FriendshipShopEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FriendshipShopEntry&&(identical(other.item, _this.item) || other.item == _this.item)&&(identical(other.n, _this.n) || other.n == _this.n)&&(identical(other.fp, _this.fp) || other.fp == _this.fp)&&(identical(other.limit, _this.limit) || other.limit == _this.limit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FriendshipShopEntry;
  return Object.hash(runtimeType,_this.item,_this.n,_this.fp,_this.limit);
}

@override
String toString() {
  final _this = this as FriendshipShopEntry;
  return 'FriendshipShopEntry(item: ${_this.item}, n: ${_this.n}, fp: ${_this.fp}, limit: ${_this.limit})';
}


}

/// @nodoc
abstract mixin class $FriendshipShopEntryCopyWith<$Res>  {
  factory $FriendshipShopEntryCopyWith(FriendshipShopEntry value, $Res Function(FriendshipShopEntry) _then) = _$FriendshipShopEntryCopyWithImpl;
@useResult
$Res call({
 String item, int n, int fp, String? limit
});




}
/// @nodoc
class _$FriendshipShopEntryCopyWithImpl<$Res>
    implements $FriendshipShopEntryCopyWith<$Res> {
  _$FriendshipShopEntryCopyWithImpl(this._self, this._then);

  final FriendshipShopEntry _self;
  final $Res Function(FriendshipShopEntry) _then;

/// Create a copy of FriendshipShopEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? item = null,Object? n = null,Object? fp = null,Object? limit = freezed,}) {
  return _then(FriendshipShopEntry(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as String,n: null == n ? _self.n : n // ignore: cast_nullable_to_non_nullable
as int,fp: null == fp ? _self.fp : fp // ignore: cast_nullable_to_non_nullable
as int,limit: freezed == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FriendshipShopEntry].
extension FriendshipShopEntryPatterns on FriendshipShopEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FriendshipShopEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FriendshipShopEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FriendshipShopEntry value)  $default,){
final _that = this;
switch (_that) {
case _FriendshipShopEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FriendshipShopEntry value)?  $default,){
final _that = this;
switch (_that) {
case _FriendshipShopEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String item,  int n,  int fp,  String? limit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FriendshipShopEntry() when $default != null:
return $default(_that.item,_that.n,_that.fp,_that.limit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String item,  int n,  int fp,  String? limit)  $default,) {final _that = this;
switch (_that) {
case _FriendshipShopEntry():
return $default(_that.item,_that.n,_that.fp,_that.limit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String item,  int n,  int fp,  String? limit)?  $default,) {final _that = this;
switch (_that) {
case _FriendshipShopEntry() when $default != null:
return $default(_that.item,_that.n,_that.fp,_that.limit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FriendshipShopEntry implements FriendshipShopEntry {
  const _FriendshipShopEntry({required this.item, required this.n, required this.fp, this.limit});
  factory _FriendshipShopEntry.fromJson(Map<String, dynamic> json) => _$FriendshipShopEntryFromJson(json);

@override final  String item;
@override final  int n;
@override final  int fp;
@override final  String? limit;

/// Create a copy of FriendshipShopEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FriendshipShopEntryCopyWith<_FriendshipShopEntry> get copyWith => __$FriendshipShopEntryCopyWithImpl<_FriendshipShopEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FriendshipShopEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FriendshipShopEntry&&(identical(other.item, item) || other.item == item)&&(identical(other.n, n) || other.n == n)&&(identical(other.fp, fp) || other.fp == fp)&&(identical(other.limit, limit) || other.limit == limit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,item,n,fp,limit);
}

@override
String toString() {
    return 'FriendshipShopEntry(item: $item, n: $n, fp: $fp, limit: $limit)';
}


}

/// @nodoc
abstract mixin class _$FriendshipShopEntryCopyWith<$Res> implements $FriendshipShopEntryCopyWith<$Res> {
  factory _$FriendshipShopEntryCopyWith(_FriendshipShopEntry value, $Res Function(_FriendshipShopEntry) _then) = __$FriendshipShopEntryCopyWithImpl;
@override @useResult
$Res call({
 String item, int n, int fp, String? limit
});




}
/// @nodoc
class __$FriendshipShopEntryCopyWithImpl<$Res>
    implements _$FriendshipShopEntryCopyWith<$Res> {
  __$FriendshipShopEntryCopyWithImpl(this._self, this._then);

  final _FriendshipShopEntry _self;
  final $Res Function(_FriendshipShopEntry) _then;

/// Create a copy of FriendshipShopEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? item = null,Object? n = null,Object? fp = null,Object? limit = freezed,}) {
  return _then(_FriendshipShopEntry(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as String,n: null == n ? _self.n : n // ignore: cast_nullable_to_non_nullable
as int,fp: null == fp ? _self.fp : fp // ignore: cast_nullable_to_non_nullable
as int,limit: freezed == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$FateThreadRules {

 int get storyFirstClear; int get storyBossFirstClear; int get legendFirstClear; int get infiniteFirstMilestone; Map<String, num> get raid; int get loginDaily; int get dailyQuests; int get weeklyQuests;/// Pass tier → Fate Threads on the free track.
 Map<int, int> get passFreeTiers; int get event; int get unlockGift;
/// Create a copy of FateThreadRules
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FateThreadRulesCopyWith<FateThreadRules> get copyWith => _$FateThreadRulesCopyWithImpl<FateThreadRules>(this as FateThreadRules, _$identity);

  /// Serializes this FateThreadRules to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FateThreadRules;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FateThreadRules&&(identical(other.storyFirstClear, _this.storyFirstClear) || other.storyFirstClear == _this.storyFirstClear)&&(identical(other.storyBossFirstClear, _this.storyBossFirstClear) || other.storyBossFirstClear == _this.storyBossFirstClear)&&(identical(other.legendFirstClear, _this.legendFirstClear) || other.legendFirstClear == _this.legendFirstClear)&&(identical(other.infiniteFirstMilestone, _this.infiniteFirstMilestone) || other.infiniteFirstMilestone == _this.infiniteFirstMilestone)&&const DeepCollectionEquality().equals(other.raid, _this.raid)&&(identical(other.loginDaily, _this.loginDaily) || other.loginDaily == _this.loginDaily)&&(identical(other.dailyQuests, _this.dailyQuests) || other.dailyQuests == _this.dailyQuests)&&(identical(other.weeklyQuests, _this.weeklyQuests) || other.weeklyQuests == _this.weeklyQuests)&&const DeepCollectionEquality().equals(other.passFreeTiers, _this.passFreeTiers)&&(identical(other.event, _this.event) || other.event == _this.event)&&(identical(other.unlockGift, _this.unlockGift) || other.unlockGift == _this.unlockGift));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FateThreadRules;
  return Object.hash(runtimeType,_this.storyFirstClear,_this.storyBossFirstClear,_this.legendFirstClear,_this.infiniteFirstMilestone,const DeepCollectionEquality().hash(_this.raid),_this.loginDaily,_this.dailyQuests,_this.weeklyQuests,const DeepCollectionEquality().hash(_this.passFreeTiers),_this.event,_this.unlockGift);
}

@override
String toString() {
  final _this = this as FateThreadRules;
  return 'FateThreadRules(storyFirstClear: ${_this.storyFirstClear}, storyBossFirstClear: ${_this.storyBossFirstClear}, legendFirstClear: ${_this.legendFirstClear}, infiniteFirstMilestone: ${_this.infiniteFirstMilestone}, raid: ${_this.raid}, loginDaily: ${_this.loginDaily}, dailyQuests: ${_this.dailyQuests}, weeklyQuests: ${_this.weeklyQuests}, passFreeTiers: ${_this.passFreeTiers}, event: ${_this.event}, unlockGift: ${_this.unlockGift})';
}


}

/// @nodoc
abstract mixin class $FateThreadRulesCopyWith<$Res>  {
  factory $FateThreadRulesCopyWith(FateThreadRules value, $Res Function(FateThreadRules) _then) = _$FateThreadRulesCopyWithImpl;
@useResult
$Res call({
 int storyFirstClear, int storyBossFirstClear, int legendFirstClear, int infiniteFirstMilestone, Map<String, num> raid, int loginDaily, int dailyQuests, int weeklyQuests, Map<int, int> passFreeTiers, int event, int unlockGift
});




}
/// @nodoc
class _$FateThreadRulesCopyWithImpl<$Res>
    implements $FateThreadRulesCopyWith<$Res> {
  _$FateThreadRulesCopyWithImpl(this._self, this._then);

  final FateThreadRules _self;
  final $Res Function(FateThreadRules) _then;

/// Create a copy of FateThreadRules
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? storyFirstClear = null,Object? storyBossFirstClear = null,Object? legendFirstClear = null,Object? infiniteFirstMilestone = null,Object? raid = null,Object? loginDaily = null,Object? dailyQuests = null,Object? weeklyQuests = null,Object? passFreeTiers = null,Object? event = null,Object? unlockGift = null,}) {
  return _then(FateThreadRules(
storyFirstClear: null == storyFirstClear ? _self.storyFirstClear : storyFirstClear // ignore: cast_nullable_to_non_nullable
as int,storyBossFirstClear: null == storyBossFirstClear ? _self.storyBossFirstClear : storyBossFirstClear // ignore: cast_nullable_to_non_nullable
as int,legendFirstClear: null == legendFirstClear ? _self.legendFirstClear : legendFirstClear // ignore: cast_nullable_to_non_nullable
as int,infiniteFirstMilestone: null == infiniteFirstMilestone ? _self.infiniteFirstMilestone : infiniteFirstMilestone // ignore: cast_nullable_to_non_nullable
as int,raid: null == raid ? _self.raid : raid // ignore: cast_nullable_to_non_nullable
as Map<String, num>,loginDaily: null == loginDaily ? _self.loginDaily : loginDaily // ignore: cast_nullable_to_non_nullable
as int,dailyQuests: null == dailyQuests ? _self.dailyQuests : dailyQuests // ignore: cast_nullable_to_non_nullable
as int,weeklyQuests: null == weeklyQuests ? _self.weeklyQuests : weeklyQuests // ignore: cast_nullable_to_non_nullable
as int,passFreeTiers: null == passFreeTiers ? _self.passFreeTiers : passFreeTiers // ignore: cast_nullable_to_non_nullable
as Map<int, int>,event: null == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as int,unlockGift: null == unlockGift ? _self.unlockGift : unlockGift // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [FateThreadRules].
extension FateThreadRulesPatterns on FateThreadRules {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FateThreadRules value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FateThreadRules() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FateThreadRules value)  $default,){
final _that = this;
switch (_that) {
case _FateThreadRules():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FateThreadRules value)?  $default,){
final _that = this;
switch (_that) {
case _FateThreadRules() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int storyFirstClear,  int storyBossFirstClear,  int legendFirstClear,  int infiniteFirstMilestone,  Map<String, num> raid,  int loginDaily,  int dailyQuests,  int weeklyQuests,  Map<int, int> passFreeTiers,  int event,  int unlockGift)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FateThreadRules() when $default != null:
return $default(_that.storyFirstClear,_that.storyBossFirstClear,_that.legendFirstClear,_that.infiniteFirstMilestone,_that.raid,_that.loginDaily,_that.dailyQuests,_that.weeklyQuests,_that.passFreeTiers,_that.event,_that.unlockGift);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int storyFirstClear,  int storyBossFirstClear,  int legendFirstClear,  int infiniteFirstMilestone,  Map<String, num> raid,  int loginDaily,  int dailyQuests,  int weeklyQuests,  Map<int, int> passFreeTiers,  int event,  int unlockGift)  $default,) {final _that = this;
switch (_that) {
case _FateThreadRules():
return $default(_that.storyFirstClear,_that.storyBossFirstClear,_that.legendFirstClear,_that.infiniteFirstMilestone,_that.raid,_that.loginDaily,_that.dailyQuests,_that.weeklyQuests,_that.passFreeTiers,_that.event,_that.unlockGift);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int storyFirstClear,  int storyBossFirstClear,  int legendFirstClear,  int infiniteFirstMilestone,  Map<String, num> raid,  int loginDaily,  int dailyQuests,  int weeklyQuests,  Map<int, int> passFreeTiers,  int event,  int unlockGift)?  $default,) {final _that = this;
switch (_that) {
case _FateThreadRules() when $default != null:
return $default(_that.storyFirstClear,_that.storyBossFirstClear,_that.legendFirstClear,_that.infiniteFirstMilestone,_that.raid,_that.loginDaily,_that.dailyQuests,_that.weeklyQuests,_that.passFreeTiers,_that.event,_that.unlockGift);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FateThreadRules implements FateThreadRules {
  const _FateThreadRules({required this.storyFirstClear, required this.storyBossFirstClear, required this.legendFirstClear, required this.infiniteFirstMilestone, required  Map<String, num> raid, required this.loginDaily, required this.dailyQuests, required this.weeklyQuests, required  Map<int, int> passFreeTiers, required this.event, required this.unlockGift}): _raid = raid,_passFreeTiers = passFreeTiers;
  factory _FateThreadRules.fromJson(Map<String, dynamic> json) => _$FateThreadRulesFromJson(json);

@override final  int storyFirstClear;
@override final  int storyBossFirstClear;
@override final  int legendFirstClear;
@override final  int infiniteFirstMilestone;
 final  Map<String, num> _raid;
@override Map<String, num> get raid {
  if (_raid is EqualUnmodifiableMapView) return _raid;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_raid);
}

@override final  int loginDaily;
@override final  int dailyQuests;
@override final  int weeklyQuests;
/// Pass tier → Fate Threads on the free track.
 final  Map<int, int> _passFreeTiers;
/// Pass tier → Fate Threads on the free track.
@override Map<int, int> get passFreeTiers {
  if (_passFreeTiers is EqualUnmodifiableMapView) return _passFreeTiers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_passFreeTiers);
}

@override final  int event;
@override final  int unlockGift;

/// Create a copy of FateThreadRules
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FateThreadRulesCopyWith<_FateThreadRules> get copyWith => __$FateThreadRulesCopyWithImpl<_FateThreadRules>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FateThreadRulesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FateThreadRules&&(identical(other.storyFirstClear, storyFirstClear) || other.storyFirstClear == storyFirstClear)&&(identical(other.storyBossFirstClear, storyBossFirstClear) || other.storyBossFirstClear == storyBossFirstClear)&&(identical(other.legendFirstClear, legendFirstClear) || other.legendFirstClear == legendFirstClear)&&(identical(other.infiniteFirstMilestone, infiniteFirstMilestone) || other.infiniteFirstMilestone == infiniteFirstMilestone)&&const DeepCollectionEquality().equals(other.raid, _raid)&&(identical(other.loginDaily, loginDaily) || other.loginDaily == loginDaily)&&(identical(other.dailyQuests, dailyQuests) || other.dailyQuests == dailyQuests)&&(identical(other.weeklyQuests, weeklyQuests) || other.weeklyQuests == weeklyQuests)&&const DeepCollectionEquality().equals(other.passFreeTiers, _passFreeTiers)&&(identical(other.event, event) || other.event == event)&&(identical(other.unlockGift, unlockGift) || other.unlockGift == unlockGift));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,storyFirstClear,storyBossFirstClear,legendFirstClear,infiniteFirstMilestone,const DeepCollectionEquality().hash(_raid),loginDaily,dailyQuests,weeklyQuests,const DeepCollectionEquality().hash(_passFreeTiers),event,unlockGift);
}

@override
String toString() {
    return 'FateThreadRules(storyFirstClear: $storyFirstClear, storyBossFirstClear: $storyBossFirstClear, legendFirstClear: $legendFirstClear, infiniteFirstMilestone: $infiniteFirstMilestone, raid: $raid, loginDaily: $loginDaily, dailyQuests: $dailyQuests, weeklyQuests: $weeklyQuests, passFreeTiers: $passFreeTiers, event: $event, unlockGift: $unlockGift)';
}


}

/// @nodoc
abstract mixin class _$FateThreadRulesCopyWith<$Res> implements $FateThreadRulesCopyWith<$Res> {
  factory _$FateThreadRulesCopyWith(_FateThreadRules value, $Res Function(_FateThreadRules) _then) = __$FateThreadRulesCopyWithImpl;
@override @useResult
$Res call({
 int storyFirstClear, int storyBossFirstClear, int legendFirstClear, int infiniteFirstMilestone, Map<String, num> raid, int loginDaily, int dailyQuests, int weeklyQuests, Map<int, int> passFreeTiers, int event, int unlockGift
});




}
/// @nodoc
class __$FateThreadRulesCopyWithImpl<$Res>
    implements _$FateThreadRulesCopyWith<$Res> {
  __$FateThreadRulesCopyWithImpl(this._self, this._then);

  final _FateThreadRules _self;
  final $Res Function(_FateThreadRules) _then;

/// Create a copy of FateThreadRules
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? storyFirstClear = null,Object? storyBossFirstClear = null,Object? legendFirstClear = null,Object? infiniteFirstMilestone = null,Object? raid = null,Object? loginDaily = null,Object? dailyQuests = null,Object? weeklyQuests = null,Object? passFreeTiers = null,Object? event = null,Object? unlockGift = null,}) {
  return _then(_FateThreadRules(
storyFirstClear: null == storyFirstClear ? _self.storyFirstClear : storyFirstClear // ignore: cast_nullable_to_non_nullable
as int,storyBossFirstClear: null == storyBossFirstClear ? _self.storyBossFirstClear : storyBossFirstClear // ignore: cast_nullable_to_non_nullable
as int,legendFirstClear: null == legendFirstClear ? _self.legendFirstClear : legendFirstClear // ignore: cast_nullable_to_non_nullable
as int,infiniteFirstMilestone: null == infiniteFirstMilestone ? _self.infiniteFirstMilestone : infiniteFirstMilestone // ignore: cast_nullable_to_non_nullable
as int,raid: null == raid ? _self._raid : raid // ignore: cast_nullable_to_non_nullable
as Map<String, num>,loginDaily: null == loginDaily ? _self.loginDaily : loginDaily // ignore: cast_nullable_to_non_nullable
as int,dailyQuests: null == dailyQuests ? _self.dailyQuests : dailyQuests // ignore: cast_nullable_to_non_nullable
as int,weeklyQuests: null == weeklyQuests ? _self.weeklyQuests : weeklyQuests // ignore: cast_nullable_to_non_nullable
as int,passFreeTiers: null == passFreeTiers ? _self._passFreeTiers : passFreeTiers // ignore: cast_nullable_to_non_nullable
as Map<int, int>,event: null == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as int,unlockGift: null == unlockGift ? _self.unlockGift : unlockGift // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$EggRules {

 Map<String, double> get chance; int get dailyCapKills; InfiniteEggMilestone get infiniteMilestone; Map<String, double> get raid; ChapterAct get firstEgg;
/// Create a copy of EggRules
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EggRulesCopyWith<EggRules> get copyWith => _$EggRulesCopyWithImpl<EggRules>(this as EggRules, _$identity);

  /// Serializes this EggRules to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EggRules;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EggRules&&const DeepCollectionEquality().equals(other.chance, _this.chance)&&(identical(other.dailyCapKills, _this.dailyCapKills) || other.dailyCapKills == _this.dailyCapKills)&&(identical(other.infiniteMilestone, _this.infiniteMilestone) || other.infiniteMilestone == _this.infiniteMilestone)&&const DeepCollectionEquality().equals(other.raid, _this.raid)&&(identical(other.firstEgg, _this.firstEgg) || other.firstEgg == _this.firstEgg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EggRules;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.chance),_this.dailyCapKills,_this.infiniteMilestone,const DeepCollectionEquality().hash(_this.raid),_this.firstEgg);
}

@override
String toString() {
  final _this = this as EggRules;
  return 'EggRules(chance: ${_this.chance}, dailyCapKills: ${_this.dailyCapKills}, infiniteMilestone: ${_this.infiniteMilestone}, raid: ${_this.raid}, firstEgg: ${_this.firstEgg})';
}


}

/// @nodoc
abstract mixin class $EggRulesCopyWith<$Res>  {
  factory $EggRulesCopyWith(EggRules value, $Res Function(EggRules) _then) = _$EggRulesCopyWithImpl;
@useResult
$Res call({
 Map<String, double> chance, int dailyCapKills, InfiniteEggMilestone infiniteMilestone, Map<String, double> raid, ChapterAct firstEgg
});


$InfiniteEggMilestoneCopyWith<$Res> get infiniteMilestone;$ChapterActCopyWith<$Res> get firstEgg;

}
/// @nodoc
class _$EggRulesCopyWithImpl<$Res>
    implements $EggRulesCopyWith<$Res> {
  _$EggRulesCopyWithImpl(this._self, this._then);

  final EggRules _self;
  final $Res Function(EggRules) _then;

/// Create a copy of EggRules
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chance = null,Object? dailyCapKills = null,Object? infiniteMilestone = null,Object? raid = null,Object? firstEgg = null,}) {
  return _then(EggRules(
chance: null == chance ? _self.chance : chance // ignore: cast_nullable_to_non_nullable
as Map<String, double>,dailyCapKills: null == dailyCapKills ? _self.dailyCapKills : dailyCapKills // ignore: cast_nullable_to_non_nullable
as int,infiniteMilestone: null == infiniteMilestone ? _self.infiniteMilestone : infiniteMilestone // ignore: cast_nullable_to_non_nullable
as InfiniteEggMilestone,raid: null == raid ? _self.raid : raid // ignore: cast_nullable_to_non_nullable
as Map<String, double>,firstEgg: null == firstEgg ? _self.firstEgg : firstEgg // ignore: cast_nullable_to_non_nullable
as ChapterAct,
  ));
}
/// Create a copy of EggRules
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InfiniteEggMilestoneCopyWith<$Res> get infiniteMilestone {
  
  return $InfiniteEggMilestoneCopyWith<$Res>(_self.infiniteMilestone, (value) {
    return _then(_self.copyWith(infiniteMilestone: value));
  });
}/// Create a copy of EggRules
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChapterActCopyWith<$Res> get firstEgg {
  
  return $ChapterActCopyWith<$Res>(_self.firstEgg, (value) {
    return _then(_self.copyWith(firstEgg: value));
  });
}
}


/// Adds pattern-matching-related methods to [EggRules].
extension EggRulesPatterns on EggRules {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EggRules value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EggRules() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EggRules value)  $default,){
final _that = this;
switch (_that) {
case _EggRules():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EggRules value)?  $default,){
final _that = this;
switch (_that) {
case _EggRules() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, double> chance,  int dailyCapKills,  InfiniteEggMilestone infiniteMilestone,  Map<String, double> raid,  ChapterAct firstEgg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EggRules() when $default != null:
return $default(_that.chance,_that.dailyCapKills,_that.infiniteMilestone,_that.raid,_that.firstEgg);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, double> chance,  int dailyCapKills,  InfiniteEggMilestone infiniteMilestone,  Map<String, double> raid,  ChapterAct firstEgg)  $default,) {final _that = this;
switch (_that) {
case _EggRules():
return $default(_that.chance,_that.dailyCapKills,_that.infiniteMilestone,_that.raid,_that.firstEgg);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, double> chance,  int dailyCapKills,  InfiniteEggMilestone infiniteMilestone,  Map<String, double> raid,  ChapterAct firstEgg)?  $default,) {final _that = this;
switch (_that) {
case _EggRules() when $default != null:
return $default(_that.chance,_that.dailyCapKills,_that.infiniteMilestone,_that.raid,_that.firstEgg);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EggRules implements EggRules {
  const _EggRules({required  Map<String, double> chance, required this.dailyCapKills, required this.infiniteMilestone, required  Map<String, double> raid, required this.firstEgg}): _chance = chance,_raid = raid;
  factory _EggRules.fromJson(Map<String, dynamic> json) => _$EggRulesFromJson(json);

 final  Map<String, double> _chance;
@override Map<String, double> get chance {
  if (_chance is EqualUnmodifiableMapView) return _chance;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_chance);
}

@override final  int dailyCapKills;
@override final  InfiniteEggMilestone infiniteMilestone;
 final  Map<String, double> _raid;
@override Map<String, double> get raid {
  if (_raid is EqualUnmodifiableMapView) return _raid;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_raid);
}

@override final  ChapterAct firstEgg;

/// Create a copy of EggRules
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EggRulesCopyWith<_EggRules> get copyWith => __$EggRulesCopyWithImpl<_EggRules>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EggRulesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EggRules&&const DeepCollectionEquality().equals(other.chance, _chance)&&(identical(other.dailyCapKills, dailyCapKills) || other.dailyCapKills == dailyCapKills)&&(identical(other.infiniteMilestone, infiniteMilestone) || other.infiniteMilestone == infiniteMilestone)&&const DeepCollectionEquality().equals(other.raid, _raid)&&(identical(other.firstEgg, firstEgg) || other.firstEgg == firstEgg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_chance),dailyCapKills,infiniteMilestone,const DeepCollectionEquality().hash(_raid),firstEgg);
}

@override
String toString() {
    return 'EggRules(chance: $chance, dailyCapKills: $dailyCapKills, infiniteMilestone: $infiniteMilestone, raid: $raid, firstEgg: $firstEgg)';
}


}

/// @nodoc
abstract mixin class _$EggRulesCopyWith<$Res> implements $EggRulesCopyWith<$Res> {
  factory _$EggRulesCopyWith(_EggRules value, $Res Function(_EggRules) _then) = __$EggRulesCopyWithImpl;
@override @useResult
$Res call({
 Map<String, double> chance, int dailyCapKills, InfiniteEggMilestone infiniteMilestone, Map<String, double> raid, ChapterAct firstEgg
});


@override $InfiniteEggMilestoneCopyWith<$Res> get infiniteMilestone;@override $ChapterActCopyWith<$Res> get firstEgg;

}
/// @nodoc
class __$EggRulesCopyWithImpl<$Res>
    implements _$EggRulesCopyWith<$Res> {
  __$EggRulesCopyWithImpl(this._self, this._then);

  final _EggRules _self;
  final $Res Function(_EggRules) _then;

/// Create a copy of EggRules
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chance = null,Object? dailyCapKills = null,Object? infiniteMilestone = null,Object? raid = null,Object? firstEgg = null,}) {
  return _then(_EggRules(
chance: null == chance ? _self._chance : chance // ignore: cast_nullable_to_non_nullable
as Map<String, double>,dailyCapKills: null == dailyCapKills ? _self.dailyCapKills : dailyCapKills // ignore: cast_nullable_to_non_nullable
as int,infiniteMilestone: null == infiniteMilestone ? _self.infiniteMilestone : infiniteMilestone // ignore: cast_nullable_to_non_nullable
as InfiniteEggMilestone,raid: null == raid ? _self._raid : raid // ignore: cast_nullable_to_non_nullable
as Map<String, double>,firstEgg: null == firstEgg ? _self.firstEgg : firstEgg // ignore: cast_nullable_to_non_nullable
as ChapterAct,
  ));
}

/// Create a copy of EggRules
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InfiniteEggMilestoneCopyWith<$Res> get infiniteMilestone {
  
  return $InfiniteEggMilestoneCopyWith<$Res>(_self.infiniteMilestone, (value) {
    return _then(_self.copyWith(infiniteMilestone: value));
  });
}/// Create a copy of EggRules
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChapterActCopyWith<$Res> get firstEgg {
  
  return $ChapterActCopyWith<$Res>(_self.firstEgg, (value) {
    return _then(_self.copyWith(firstEgg: value));
  });
}
}


/// @nodoc
mixin _$InfiniteEggMilestone {

 int get every; int get repeatDailyCap;
/// Create a copy of InfiniteEggMilestone
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InfiniteEggMilestoneCopyWith<InfiniteEggMilestone> get copyWith => _$InfiniteEggMilestoneCopyWithImpl<InfiniteEggMilestone>(this as InfiniteEggMilestone, _$identity);

  /// Serializes this InfiniteEggMilestone to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InfiniteEggMilestone;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InfiniteEggMilestone&&(identical(other.every, _this.every) || other.every == _this.every)&&(identical(other.repeatDailyCap, _this.repeatDailyCap) || other.repeatDailyCap == _this.repeatDailyCap));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InfiniteEggMilestone;
  return Object.hash(runtimeType,_this.every,_this.repeatDailyCap);
}

@override
String toString() {
  final _this = this as InfiniteEggMilestone;
  return 'InfiniteEggMilestone(every: ${_this.every}, repeatDailyCap: ${_this.repeatDailyCap})';
}


}

/// @nodoc
abstract mixin class $InfiniteEggMilestoneCopyWith<$Res>  {
  factory $InfiniteEggMilestoneCopyWith(InfiniteEggMilestone value, $Res Function(InfiniteEggMilestone) _then) = _$InfiniteEggMilestoneCopyWithImpl;
@useResult
$Res call({
 int every, int repeatDailyCap
});




}
/// @nodoc
class _$InfiniteEggMilestoneCopyWithImpl<$Res>
    implements $InfiniteEggMilestoneCopyWith<$Res> {
  _$InfiniteEggMilestoneCopyWithImpl(this._self, this._then);

  final InfiniteEggMilestone _self;
  final $Res Function(InfiniteEggMilestone) _then;

/// Create a copy of InfiniteEggMilestone
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? every = null,Object? repeatDailyCap = null,}) {
  return _then(InfiniteEggMilestone(
every: null == every ? _self.every : every // ignore: cast_nullable_to_non_nullable
as int,repeatDailyCap: null == repeatDailyCap ? _self.repeatDailyCap : repeatDailyCap // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [InfiniteEggMilestone].
extension InfiniteEggMilestonePatterns on InfiniteEggMilestone {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InfiniteEggMilestone value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InfiniteEggMilestone() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InfiniteEggMilestone value)  $default,){
final _that = this;
switch (_that) {
case _InfiniteEggMilestone():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InfiniteEggMilestone value)?  $default,){
final _that = this;
switch (_that) {
case _InfiniteEggMilestone() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int every,  int repeatDailyCap)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InfiniteEggMilestone() when $default != null:
return $default(_that.every,_that.repeatDailyCap);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int every,  int repeatDailyCap)  $default,) {final _that = this;
switch (_that) {
case _InfiniteEggMilestone():
return $default(_that.every,_that.repeatDailyCap);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int every,  int repeatDailyCap)?  $default,) {final _that = this;
switch (_that) {
case _InfiniteEggMilestone() when $default != null:
return $default(_that.every,_that.repeatDailyCap);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InfiniteEggMilestone implements InfiniteEggMilestone {
  const _InfiniteEggMilestone({required this.every, required this.repeatDailyCap});
  factory _InfiniteEggMilestone.fromJson(Map<String, dynamic> json) => _$InfiniteEggMilestoneFromJson(json);

@override final  int every;
@override final  int repeatDailyCap;

/// Create a copy of InfiniteEggMilestone
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InfiniteEggMilestoneCopyWith<_InfiniteEggMilestone> get copyWith => __$InfiniteEggMilestoneCopyWithImpl<_InfiniteEggMilestone>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InfiniteEggMilestoneToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InfiniteEggMilestone&&(identical(other.every, every) || other.every == every)&&(identical(other.repeatDailyCap, repeatDailyCap) || other.repeatDailyCap == repeatDailyCap));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,every,repeatDailyCap);
}

@override
String toString() {
    return 'InfiniteEggMilestone(every: $every, repeatDailyCap: $repeatDailyCap)';
}


}

/// @nodoc
abstract mixin class _$InfiniteEggMilestoneCopyWith<$Res> implements $InfiniteEggMilestoneCopyWith<$Res> {
  factory _$InfiniteEggMilestoneCopyWith(_InfiniteEggMilestone value, $Res Function(_InfiniteEggMilestone) _then) = __$InfiniteEggMilestoneCopyWithImpl;
@override @useResult
$Res call({
 int every, int repeatDailyCap
});




}
/// @nodoc
class __$InfiniteEggMilestoneCopyWithImpl<$Res>
    implements _$InfiniteEggMilestoneCopyWith<$Res> {
  __$InfiniteEggMilestoneCopyWithImpl(this._self, this._then);

  final _InfiniteEggMilestone _self;
  final $Res Function(_InfiniteEggMilestone) _then;

/// Create a copy of InfiniteEggMilestone
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? every = null,Object? repeatDailyCap = null,}) {
  return _then(_InfiniteEggMilestone(
every: null == every ? _self.every : every // ignore: cast_nullable_to_non_nullable
as int,repeatDailyCap: null == repeatDailyCap ? _self.repeatDailyCap : repeatDailyCap // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ChapterAct {

 int get chapter; int get act;
/// Create a copy of ChapterAct
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChapterActCopyWith<ChapterAct> get copyWith => _$ChapterActCopyWithImpl<ChapterAct>(this as ChapterAct, _$identity);

  /// Serializes this ChapterAct to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChapterAct;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChapterAct&&(identical(other.chapter, _this.chapter) || other.chapter == _this.chapter)&&(identical(other.act, _this.act) || other.act == _this.act));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChapterAct;
  return Object.hash(runtimeType,_this.chapter,_this.act);
}

@override
String toString() {
  final _this = this as ChapterAct;
  return 'ChapterAct(chapter: ${_this.chapter}, act: ${_this.act})';
}


}

/// @nodoc
abstract mixin class $ChapterActCopyWith<$Res>  {
  factory $ChapterActCopyWith(ChapterAct value, $Res Function(ChapterAct) _then) = _$ChapterActCopyWithImpl;
@useResult
$Res call({
 int chapter, int act
});




}
/// @nodoc
class _$ChapterActCopyWithImpl<$Res>
    implements $ChapterActCopyWith<$Res> {
  _$ChapterActCopyWithImpl(this._self, this._then);

  final ChapterAct _self;
  final $Res Function(ChapterAct) _then;

/// Create a copy of ChapterAct
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chapter = null,Object? act = null,}) {
  return _then(ChapterAct(
chapter: null == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as int,act: null == act ? _self.act : act // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ChapterAct].
extension ChapterActPatterns on ChapterAct {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChapterAct value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChapterAct() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChapterAct value)  $default,){
final _that = this;
switch (_that) {
case _ChapterAct():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChapterAct value)?  $default,){
final _that = this;
switch (_that) {
case _ChapterAct() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int chapter,  int act)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChapterAct() when $default != null:
return $default(_that.chapter,_that.act);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int chapter,  int act)  $default,) {final _that = this;
switch (_that) {
case _ChapterAct():
return $default(_that.chapter,_that.act);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int chapter,  int act)?  $default,) {final _that = this;
switch (_that) {
case _ChapterAct() when $default != null:
return $default(_that.chapter,_that.act);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChapterAct implements ChapterAct {
  const _ChapterAct({required this.chapter, required this.act});
  factory _ChapterAct.fromJson(Map<String, dynamic> json) => _$ChapterActFromJson(json);

@override final  int chapter;
@override final  int act;

/// Create a copy of ChapterAct
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChapterActCopyWith<_ChapterAct> get copyWith => __$ChapterActCopyWithImpl<_ChapterAct>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChapterActToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChapterAct&&(identical(other.chapter, chapter) || other.chapter == chapter)&&(identical(other.act, act) || other.act == act));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,chapter,act);
}

@override
String toString() {
    return 'ChapterAct(chapter: $chapter, act: $act)';
}


}

/// @nodoc
abstract mixin class _$ChapterActCopyWith<$Res> implements $ChapterActCopyWith<$Res> {
  factory _$ChapterActCopyWith(_ChapterAct value, $Res Function(_ChapterAct) _then) = __$ChapterActCopyWithImpl;
@override @useResult
$Res call({
 int chapter, int act
});




}
/// @nodoc
class __$ChapterActCopyWithImpl<$Res>
    implements _$ChapterActCopyWith<$Res> {
  __$ChapterActCopyWithImpl(this._self, this._then);

  final _ChapterAct _self;
  final $Res Function(_ChapterAct) _then;

/// Create a copy of ChapterAct
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chapter = null,Object? act = null,}) {
  return _then(_ChapterAct(
chapter: null == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as int,act: null == act ? _self.act : act // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$BeastSpiritRules {

 num get perLevelK;/// Pet tier → Beast Spirit from salvage.
 Map<int, num> get salvage; num get salvageLevelDiv; int get infiniteBossWave; int get dailyCap;
/// Create a copy of BeastSpiritRules
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BeastSpiritRulesCopyWith<BeastSpiritRules> get copyWith => _$BeastSpiritRulesCopyWithImpl<BeastSpiritRules>(this as BeastSpiritRules, _$identity);

  /// Serializes this BeastSpiritRules to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BeastSpiritRules;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BeastSpiritRules&&(identical(other.perLevelK, _this.perLevelK) || other.perLevelK == _this.perLevelK)&&const DeepCollectionEquality().equals(other.salvage, _this.salvage)&&(identical(other.salvageLevelDiv, _this.salvageLevelDiv) || other.salvageLevelDiv == _this.salvageLevelDiv)&&(identical(other.infiniteBossWave, _this.infiniteBossWave) || other.infiniteBossWave == _this.infiniteBossWave)&&(identical(other.dailyCap, _this.dailyCap) || other.dailyCap == _this.dailyCap));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BeastSpiritRules;
  return Object.hash(runtimeType,_this.perLevelK,const DeepCollectionEquality().hash(_this.salvage),_this.salvageLevelDiv,_this.infiniteBossWave,_this.dailyCap);
}

@override
String toString() {
  final _this = this as BeastSpiritRules;
  return 'BeastSpiritRules(perLevelK: ${_this.perLevelK}, salvage: ${_this.salvage}, salvageLevelDiv: ${_this.salvageLevelDiv}, infiniteBossWave: ${_this.infiniteBossWave}, dailyCap: ${_this.dailyCap})';
}


}

/// @nodoc
abstract mixin class $BeastSpiritRulesCopyWith<$Res>  {
  factory $BeastSpiritRulesCopyWith(BeastSpiritRules value, $Res Function(BeastSpiritRules) _then) = _$BeastSpiritRulesCopyWithImpl;
@useResult
$Res call({
 num perLevelK, Map<int, num> salvage, num salvageLevelDiv, int infiniteBossWave, int dailyCap
});




}
/// @nodoc
class _$BeastSpiritRulesCopyWithImpl<$Res>
    implements $BeastSpiritRulesCopyWith<$Res> {
  _$BeastSpiritRulesCopyWithImpl(this._self, this._then);

  final BeastSpiritRules _self;
  final $Res Function(BeastSpiritRules) _then;

/// Create a copy of BeastSpiritRules
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? perLevelK = null,Object? salvage = null,Object? salvageLevelDiv = null,Object? infiniteBossWave = null,Object? dailyCap = null,}) {
  return _then(BeastSpiritRules(
perLevelK: null == perLevelK ? _self.perLevelK : perLevelK // ignore: cast_nullable_to_non_nullable
as num,salvage: null == salvage ? _self.salvage : salvage // ignore: cast_nullable_to_non_nullable
as Map<int, num>,salvageLevelDiv: null == salvageLevelDiv ? _self.salvageLevelDiv : salvageLevelDiv // ignore: cast_nullable_to_non_nullable
as num,infiniteBossWave: null == infiniteBossWave ? _self.infiniteBossWave : infiniteBossWave // ignore: cast_nullable_to_non_nullable
as int,dailyCap: null == dailyCap ? _self.dailyCap : dailyCap // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [BeastSpiritRules].
extension BeastSpiritRulesPatterns on BeastSpiritRules {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BeastSpiritRules value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BeastSpiritRules() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BeastSpiritRules value)  $default,){
final _that = this;
switch (_that) {
case _BeastSpiritRules():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BeastSpiritRules value)?  $default,){
final _that = this;
switch (_that) {
case _BeastSpiritRules() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( num perLevelK,  Map<int, num> salvage,  num salvageLevelDiv,  int infiniteBossWave,  int dailyCap)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BeastSpiritRules() when $default != null:
return $default(_that.perLevelK,_that.salvage,_that.salvageLevelDiv,_that.infiniteBossWave,_that.dailyCap);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( num perLevelK,  Map<int, num> salvage,  num salvageLevelDiv,  int infiniteBossWave,  int dailyCap)  $default,) {final _that = this;
switch (_that) {
case _BeastSpiritRules():
return $default(_that.perLevelK,_that.salvage,_that.salvageLevelDiv,_that.infiniteBossWave,_that.dailyCap);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( num perLevelK,  Map<int, num> salvage,  num salvageLevelDiv,  int infiniteBossWave,  int dailyCap)?  $default,) {final _that = this;
switch (_that) {
case _BeastSpiritRules() when $default != null:
return $default(_that.perLevelK,_that.salvage,_that.salvageLevelDiv,_that.infiniteBossWave,_that.dailyCap);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BeastSpiritRules implements BeastSpiritRules {
  const _BeastSpiritRules({required this.perLevelK, required  Map<int, num> salvage, required this.salvageLevelDiv, required this.infiniteBossWave, required this.dailyCap}): _salvage = salvage;
  factory _BeastSpiritRules.fromJson(Map<String, dynamic> json) => _$BeastSpiritRulesFromJson(json);

@override final  num perLevelK;
/// Pet tier → Beast Spirit from salvage.
 final  Map<int, num> _salvage;
/// Pet tier → Beast Spirit from salvage.
@override Map<int, num> get salvage {
  if (_salvage is EqualUnmodifiableMapView) return _salvage;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_salvage);
}

@override final  num salvageLevelDiv;
@override final  int infiniteBossWave;
@override final  int dailyCap;

/// Create a copy of BeastSpiritRules
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BeastSpiritRulesCopyWith<_BeastSpiritRules> get copyWith => __$BeastSpiritRulesCopyWithImpl<_BeastSpiritRules>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BeastSpiritRulesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BeastSpiritRules&&(identical(other.perLevelK, perLevelK) || other.perLevelK == perLevelK)&&const DeepCollectionEquality().equals(other.salvage, _salvage)&&(identical(other.salvageLevelDiv, salvageLevelDiv) || other.salvageLevelDiv == salvageLevelDiv)&&(identical(other.infiniteBossWave, infiniteBossWave) || other.infiniteBossWave == infiniteBossWave)&&(identical(other.dailyCap, dailyCap) || other.dailyCap == dailyCap));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,perLevelK,const DeepCollectionEquality().hash(_salvage),salvageLevelDiv,infiniteBossWave,dailyCap);
}

@override
String toString() {
    return 'BeastSpiritRules(perLevelK: $perLevelK, salvage: $salvage, salvageLevelDiv: $salvageLevelDiv, infiniteBossWave: $infiniteBossWave, dailyCap: $dailyCap)';
}


}

/// @nodoc
abstract mixin class _$BeastSpiritRulesCopyWith<$Res> implements $BeastSpiritRulesCopyWith<$Res> {
  factory _$BeastSpiritRulesCopyWith(_BeastSpiritRules value, $Res Function(_BeastSpiritRules) _then) = __$BeastSpiritRulesCopyWithImpl;
@override @useResult
$Res call({
 num perLevelK, Map<int, num> salvage, num salvageLevelDiv, int infiniteBossWave, int dailyCap
});




}
/// @nodoc
class __$BeastSpiritRulesCopyWithImpl<$Res>
    implements _$BeastSpiritRulesCopyWith<$Res> {
  __$BeastSpiritRulesCopyWithImpl(this._self, this._then);

  final _BeastSpiritRules _self;
  final $Res Function(_BeastSpiritRules) _then;

/// Create a copy of BeastSpiritRules
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? perLevelK = null,Object? salvage = null,Object? salvageLevelDiv = null,Object? infiniteBossWave = null,Object? dailyCap = null,}) {
  return _then(_BeastSpiritRules(
perLevelK: null == perLevelK ? _self.perLevelK : perLevelK // ignore: cast_nullable_to_non_nullable
as num,salvage: null == salvage ? _self._salvage : salvage // ignore: cast_nullable_to_non_nullable
as Map<int, num>,salvageLevelDiv: null == salvageLevelDiv ? _self.salvageLevelDiv : salvageLevelDiv // ignore: cast_nullable_to_non_nullable
as num,infiniteBossWave: null == infiniteBossWave ? _self.infiniteBossWave : infiniteBossWave // ignore: cast_nullable_to_non_nullable
as int,dailyCap: null == dailyCap ? _self.dailyCap : dailyCap // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$OfflineRules {

 num get hoursBase; num get hoursPerChapter; num get hoursMax; num get wavesPerHourGoldXpOre; num get offeringsWavesPerHour; num get dustPerHour; int get requiresChapterClearedForOfferings; num get adMult;
/// Create a copy of OfflineRules
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OfflineRulesCopyWith<OfflineRules> get copyWith => _$OfflineRulesCopyWithImpl<OfflineRules>(this as OfflineRules, _$identity);

  /// Serializes this OfflineRules to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OfflineRules;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OfflineRules&&(identical(other.hoursBase, _this.hoursBase) || other.hoursBase == _this.hoursBase)&&(identical(other.hoursPerChapter, _this.hoursPerChapter) || other.hoursPerChapter == _this.hoursPerChapter)&&(identical(other.hoursMax, _this.hoursMax) || other.hoursMax == _this.hoursMax)&&(identical(other.wavesPerHourGoldXpOre, _this.wavesPerHourGoldXpOre) || other.wavesPerHourGoldXpOre == _this.wavesPerHourGoldXpOre)&&(identical(other.offeringsWavesPerHour, _this.offeringsWavesPerHour) || other.offeringsWavesPerHour == _this.offeringsWavesPerHour)&&(identical(other.dustPerHour, _this.dustPerHour) || other.dustPerHour == _this.dustPerHour)&&(identical(other.requiresChapterClearedForOfferings, _this.requiresChapterClearedForOfferings) || other.requiresChapterClearedForOfferings == _this.requiresChapterClearedForOfferings)&&(identical(other.adMult, _this.adMult) || other.adMult == _this.adMult));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OfflineRules;
  return Object.hash(runtimeType,_this.hoursBase,_this.hoursPerChapter,_this.hoursMax,_this.wavesPerHourGoldXpOre,_this.offeringsWavesPerHour,_this.dustPerHour,_this.requiresChapterClearedForOfferings,_this.adMult);
}

@override
String toString() {
  final _this = this as OfflineRules;
  return 'OfflineRules(hoursBase: ${_this.hoursBase}, hoursPerChapter: ${_this.hoursPerChapter}, hoursMax: ${_this.hoursMax}, wavesPerHourGoldXpOre: ${_this.wavesPerHourGoldXpOre}, offeringsWavesPerHour: ${_this.offeringsWavesPerHour}, dustPerHour: ${_this.dustPerHour}, requiresChapterClearedForOfferings: ${_this.requiresChapterClearedForOfferings}, adMult: ${_this.adMult})';
}


}

/// @nodoc
abstract mixin class $OfflineRulesCopyWith<$Res>  {
  factory $OfflineRulesCopyWith(OfflineRules value, $Res Function(OfflineRules) _then) = _$OfflineRulesCopyWithImpl;
@useResult
$Res call({
 num hoursBase, num hoursPerChapter, num hoursMax, num wavesPerHourGoldXpOre, num offeringsWavesPerHour, num dustPerHour, int requiresChapterClearedForOfferings, num adMult
});




}
/// @nodoc
class _$OfflineRulesCopyWithImpl<$Res>
    implements $OfflineRulesCopyWith<$Res> {
  _$OfflineRulesCopyWithImpl(this._self, this._then);

  final OfflineRules _self;
  final $Res Function(OfflineRules) _then;

/// Create a copy of OfflineRules
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? hoursBase = null,Object? hoursPerChapter = null,Object? hoursMax = null,Object? wavesPerHourGoldXpOre = null,Object? offeringsWavesPerHour = null,Object? dustPerHour = null,Object? requiresChapterClearedForOfferings = null,Object? adMult = null,}) {
  return _then(OfflineRules(
hoursBase: null == hoursBase ? _self.hoursBase : hoursBase // ignore: cast_nullable_to_non_nullable
as num,hoursPerChapter: null == hoursPerChapter ? _self.hoursPerChapter : hoursPerChapter // ignore: cast_nullable_to_non_nullable
as num,hoursMax: null == hoursMax ? _self.hoursMax : hoursMax // ignore: cast_nullable_to_non_nullable
as num,wavesPerHourGoldXpOre: null == wavesPerHourGoldXpOre ? _self.wavesPerHourGoldXpOre : wavesPerHourGoldXpOre // ignore: cast_nullable_to_non_nullable
as num,offeringsWavesPerHour: null == offeringsWavesPerHour ? _self.offeringsWavesPerHour : offeringsWavesPerHour // ignore: cast_nullable_to_non_nullable
as num,dustPerHour: null == dustPerHour ? _self.dustPerHour : dustPerHour // ignore: cast_nullable_to_non_nullable
as num,requiresChapterClearedForOfferings: null == requiresChapterClearedForOfferings ? _self.requiresChapterClearedForOfferings : requiresChapterClearedForOfferings // ignore: cast_nullable_to_non_nullable
as int,adMult: null == adMult ? _self.adMult : adMult // ignore: cast_nullable_to_non_nullable
as num,
  ));
}

}


/// Adds pattern-matching-related methods to [OfflineRules].
extension OfflineRulesPatterns on OfflineRules {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OfflineRules value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OfflineRules() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OfflineRules value)  $default,){
final _that = this;
switch (_that) {
case _OfflineRules():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OfflineRules value)?  $default,){
final _that = this;
switch (_that) {
case _OfflineRules() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( num hoursBase,  num hoursPerChapter,  num hoursMax,  num wavesPerHourGoldXpOre,  num offeringsWavesPerHour,  num dustPerHour,  int requiresChapterClearedForOfferings,  num adMult)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OfflineRules() when $default != null:
return $default(_that.hoursBase,_that.hoursPerChapter,_that.hoursMax,_that.wavesPerHourGoldXpOre,_that.offeringsWavesPerHour,_that.dustPerHour,_that.requiresChapterClearedForOfferings,_that.adMult);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( num hoursBase,  num hoursPerChapter,  num hoursMax,  num wavesPerHourGoldXpOre,  num offeringsWavesPerHour,  num dustPerHour,  int requiresChapterClearedForOfferings,  num adMult)  $default,) {final _that = this;
switch (_that) {
case _OfflineRules():
return $default(_that.hoursBase,_that.hoursPerChapter,_that.hoursMax,_that.wavesPerHourGoldXpOre,_that.offeringsWavesPerHour,_that.dustPerHour,_that.requiresChapterClearedForOfferings,_that.adMult);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( num hoursBase,  num hoursPerChapter,  num hoursMax,  num wavesPerHourGoldXpOre,  num offeringsWavesPerHour,  num dustPerHour,  int requiresChapterClearedForOfferings,  num adMult)?  $default,) {final _that = this;
switch (_that) {
case _OfflineRules() when $default != null:
return $default(_that.hoursBase,_that.hoursPerChapter,_that.hoursMax,_that.wavesPerHourGoldXpOre,_that.offeringsWavesPerHour,_that.dustPerHour,_that.requiresChapterClearedForOfferings,_that.adMult);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OfflineRules implements OfflineRules {
  const _OfflineRules({required this.hoursBase, required this.hoursPerChapter, required this.hoursMax, required this.wavesPerHourGoldXpOre, required this.offeringsWavesPerHour, required this.dustPerHour, required this.requiresChapterClearedForOfferings, required this.adMult});
  factory _OfflineRules.fromJson(Map<String, dynamic> json) => _$OfflineRulesFromJson(json);

@override final  num hoursBase;
@override final  num hoursPerChapter;
@override final  num hoursMax;
@override final  num wavesPerHourGoldXpOre;
@override final  num offeringsWavesPerHour;
@override final  num dustPerHour;
@override final  int requiresChapterClearedForOfferings;
@override final  num adMult;

/// Create a copy of OfflineRules
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OfflineRulesCopyWith<_OfflineRules> get copyWith => __$OfflineRulesCopyWithImpl<_OfflineRules>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OfflineRulesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OfflineRules&&(identical(other.hoursBase, hoursBase) || other.hoursBase == hoursBase)&&(identical(other.hoursPerChapter, hoursPerChapter) || other.hoursPerChapter == hoursPerChapter)&&(identical(other.hoursMax, hoursMax) || other.hoursMax == hoursMax)&&(identical(other.wavesPerHourGoldXpOre, wavesPerHourGoldXpOre) || other.wavesPerHourGoldXpOre == wavesPerHourGoldXpOre)&&(identical(other.offeringsWavesPerHour, offeringsWavesPerHour) || other.offeringsWavesPerHour == offeringsWavesPerHour)&&(identical(other.dustPerHour, dustPerHour) || other.dustPerHour == dustPerHour)&&(identical(other.requiresChapterClearedForOfferings, requiresChapterClearedForOfferings) || other.requiresChapterClearedForOfferings == requiresChapterClearedForOfferings)&&(identical(other.adMult, adMult) || other.adMult == adMult));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,hoursBase,hoursPerChapter,hoursMax,wavesPerHourGoldXpOre,offeringsWavesPerHour,dustPerHour,requiresChapterClearedForOfferings,adMult);
}

@override
String toString() {
    return 'OfflineRules(hoursBase: $hoursBase, hoursPerChapter: $hoursPerChapter, hoursMax: $hoursMax, wavesPerHourGoldXpOre: $wavesPerHourGoldXpOre, offeringsWavesPerHour: $offeringsWavesPerHour, dustPerHour: $dustPerHour, requiresChapterClearedForOfferings: $requiresChapterClearedForOfferings, adMult: $adMult)';
}


}

/// @nodoc
abstract mixin class _$OfflineRulesCopyWith<$Res> implements $OfflineRulesCopyWith<$Res> {
  factory _$OfflineRulesCopyWith(_OfflineRules value, $Res Function(_OfflineRules) _then) = __$OfflineRulesCopyWithImpl;
@override @useResult
$Res call({
 num hoursBase, num hoursPerChapter, num hoursMax, num wavesPerHourGoldXpOre, num offeringsWavesPerHour, num dustPerHour, int requiresChapterClearedForOfferings, num adMult
});




}
/// @nodoc
class __$OfflineRulesCopyWithImpl<$Res>
    implements _$OfflineRulesCopyWith<$Res> {
  __$OfflineRulesCopyWithImpl(this._self, this._then);

  final _OfflineRules _self;
  final $Res Function(_OfflineRules) _then;

/// Create a copy of OfflineRules
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? hoursBase = null,Object? hoursPerChapter = null,Object? hoursMax = null,Object? wavesPerHourGoldXpOre = null,Object? offeringsWavesPerHour = null,Object? dustPerHour = null,Object? requiresChapterClearedForOfferings = null,Object? adMult = null,}) {
  return _then(_OfflineRules(
hoursBase: null == hoursBase ? _self.hoursBase : hoursBase // ignore: cast_nullable_to_non_nullable
as num,hoursPerChapter: null == hoursPerChapter ? _self.hoursPerChapter : hoursPerChapter // ignore: cast_nullable_to_non_nullable
as num,hoursMax: null == hoursMax ? _self.hoursMax : hoursMax // ignore: cast_nullable_to_non_nullable
as num,wavesPerHourGoldXpOre: null == wavesPerHourGoldXpOre ? _self.wavesPerHourGoldXpOre : wavesPerHourGoldXpOre // ignore: cast_nullable_to_non_nullable
as num,offeringsWavesPerHour: null == offeringsWavesPerHour ? _self.offeringsWavesPerHour : offeringsWavesPerHour // ignore: cast_nullable_to_non_nullable
as num,dustPerHour: null == dustPerHour ? _self.dustPerHour : dustPerHour // ignore: cast_nullable_to_non_nullable
as num,requiresChapterClearedForOfferings: null == requiresChapterClearedForOfferings ? _self.requiresChapterClearedForOfferings : requiresChapterClearedForOfferings // ignore: cast_nullable_to_non_nullable
as int,adMult: null == adMult ? _self.adMult : adMult // ignore: cast_nullable_to_non_nullable
as num,
  ));
}


}


/// @nodoc
mixin _$PassXpRules {

 int get perWaves; int get dailyCap; int get perTier; int get tiers; int get seasonDays;
/// Create a copy of PassXpRules
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PassXpRulesCopyWith<PassXpRules> get copyWith => _$PassXpRulesCopyWithImpl<PassXpRules>(this as PassXpRules, _$identity);

  /// Serializes this PassXpRules to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PassXpRules;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PassXpRules&&(identical(other.perWaves, _this.perWaves) || other.perWaves == _this.perWaves)&&(identical(other.dailyCap, _this.dailyCap) || other.dailyCap == _this.dailyCap)&&(identical(other.perTier, _this.perTier) || other.perTier == _this.perTier)&&(identical(other.tiers, _this.tiers) || other.tiers == _this.tiers)&&(identical(other.seasonDays, _this.seasonDays) || other.seasonDays == _this.seasonDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PassXpRules;
  return Object.hash(runtimeType,_this.perWaves,_this.dailyCap,_this.perTier,_this.tiers,_this.seasonDays);
}

@override
String toString() {
  final _this = this as PassXpRules;
  return 'PassXpRules(perWaves: ${_this.perWaves}, dailyCap: ${_this.dailyCap}, perTier: ${_this.perTier}, tiers: ${_this.tiers}, seasonDays: ${_this.seasonDays})';
}


}

/// @nodoc
abstract mixin class $PassXpRulesCopyWith<$Res>  {
  factory $PassXpRulesCopyWith(PassXpRules value, $Res Function(PassXpRules) _then) = _$PassXpRulesCopyWithImpl;
@useResult
$Res call({
 int perWaves, int dailyCap, int perTier, int tiers, int seasonDays
});




}
/// @nodoc
class _$PassXpRulesCopyWithImpl<$Res>
    implements $PassXpRulesCopyWith<$Res> {
  _$PassXpRulesCopyWithImpl(this._self, this._then);

  final PassXpRules _self;
  final $Res Function(PassXpRules) _then;

/// Create a copy of PassXpRules
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? perWaves = null,Object? dailyCap = null,Object? perTier = null,Object? tiers = null,Object? seasonDays = null,}) {
  return _then(PassXpRules(
perWaves: null == perWaves ? _self.perWaves : perWaves // ignore: cast_nullable_to_non_nullable
as int,dailyCap: null == dailyCap ? _self.dailyCap : dailyCap // ignore: cast_nullable_to_non_nullable
as int,perTier: null == perTier ? _self.perTier : perTier // ignore: cast_nullable_to_non_nullable
as int,tiers: null == tiers ? _self.tiers : tiers // ignore: cast_nullable_to_non_nullable
as int,seasonDays: null == seasonDays ? _self.seasonDays : seasonDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PassXpRules].
extension PassXpRulesPatterns on PassXpRules {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PassXpRules value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PassXpRules() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PassXpRules value)  $default,){
final _that = this;
switch (_that) {
case _PassXpRules():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PassXpRules value)?  $default,){
final _that = this;
switch (_that) {
case _PassXpRules() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int perWaves,  int dailyCap,  int perTier,  int tiers,  int seasonDays)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PassXpRules() when $default != null:
return $default(_that.perWaves,_that.dailyCap,_that.perTier,_that.tiers,_that.seasonDays);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int perWaves,  int dailyCap,  int perTier,  int tiers,  int seasonDays)  $default,) {final _that = this;
switch (_that) {
case _PassXpRules():
return $default(_that.perWaves,_that.dailyCap,_that.perTier,_that.tiers,_that.seasonDays);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int perWaves,  int dailyCap,  int perTier,  int tiers,  int seasonDays)?  $default,) {final _that = this;
switch (_that) {
case _PassXpRules() when $default != null:
return $default(_that.perWaves,_that.dailyCap,_that.perTier,_that.tiers,_that.seasonDays);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PassXpRules implements PassXpRules {
  const _PassXpRules({required this.perWaves, required this.dailyCap, required this.perTier, required this.tiers, required this.seasonDays});
  factory _PassXpRules.fromJson(Map<String, dynamic> json) => _$PassXpRulesFromJson(json);

@override final  int perWaves;
@override final  int dailyCap;
@override final  int perTier;
@override final  int tiers;
@override final  int seasonDays;

/// Create a copy of PassXpRules
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PassXpRulesCopyWith<_PassXpRules> get copyWith => __$PassXpRulesCopyWithImpl<_PassXpRules>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PassXpRulesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PassXpRules&&(identical(other.perWaves, perWaves) || other.perWaves == perWaves)&&(identical(other.dailyCap, dailyCap) || other.dailyCap == dailyCap)&&(identical(other.perTier, perTier) || other.perTier == perTier)&&(identical(other.tiers, tiers) || other.tiers == tiers)&&(identical(other.seasonDays, seasonDays) || other.seasonDays == seasonDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,perWaves,dailyCap,perTier,tiers,seasonDays);
}

@override
String toString() {
    return 'PassXpRules(perWaves: $perWaves, dailyCap: $dailyCap, perTier: $perTier, tiers: $tiers, seasonDays: $seasonDays)';
}


}

/// @nodoc
abstract mixin class _$PassXpRulesCopyWith<$Res> implements $PassXpRulesCopyWith<$Res> {
  factory _$PassXpRulesCopyWith(_PassXpRules value, $Res Function(_PassXpRules) _then) = __$PassXpRulesCopyWithImpl;
@override @useResult
$Res call({
 int perWaves, int dailyCap, int perTier, int tiers, int seasonDays
});




}
/// @nodoc
class __$PassXpRulesCopyWithImpl<$Res>
    implements _$PassXpRulesCopyWith<$Res> {
  __$PassXpRulesCopyWithImpl(this._self, this._then);

  final _PassXpRules _self;
  final $Res Function(_PassXpRules) _then;

/// Create a copy of PassXpRules
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? perWaves = null,Object? dailyCap = null,Object? perTier = null,Object? tiers = null,Object? seasonDays = null,}) {
  return _then(_PassXpRules(
perWaves: null == perWaves ? _self.perWaves : perWaves // ignore: cast_nullable_to_non_nullable
as int,dailyCap: null == dailyCap ? _self.dailyCap : dailyCap // ignore: cast_nullable_to_non_nullable
as int,perTier: null == perTier ? _self.perTier : perTier // ignore: cast_nullable_to_non_nullable
as int,tiers: null == tiers ? _self.tiers : tiers // ignore: cast_nullable_to_non_nullable
as int,seasonDays: null == seasonDays ? _self.seasonDays : seasonDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$SummonerLevelRules {

 int get cap; List<XpCurveSegment> get xpToNext; Map<String, num> get xpPerKill; OfflineXp get offlineXp; List<String> get excluded; List<String> get countsForPlayer; int get rewardGoldPerLevel; int get frameEvery;
/// Create a copy of SummonerLevelRules
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SummonerLevelRulesCopyWith<SummonerLevelRules> get copyWith => _$SummonerLevelRulesCopyWithImpl<SummonerLevelRules>(this as SummonerLevelRules, _$identity);

  /// Serializes this SummonerLevelRules to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SummonerLevelRules;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SummonerLevelRules&&(identical(other.cap, _this.cap) || other.cap == _this.cap)&&const DeepCollectionEquality().equals(other.xpToNext, _this.xpToNext)&&const DeepCollectionEquality().equals(other.xpPerKill, _this.xpPerKill)&&(identical(other.offlineXp, _this.offlineXp) || other.offlineXp == _this.offlineXp)&&const DeepCollectionEquality().equals(other.excluded, _this.excluded)&&const DeepCollectionEquality().equals(other.countsForPlayer, _this.countsForPlayer)&&(identical(other.rewardGoldPerLevel, _this.rewardGoldPerLevel) || other.rewardGoldPerLevel == _this.rewardGoldPerLevel)&&(identical(other.frameEvery, _this.frameEvery) || other.frameEvery == _this.frameEvery));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SummonerLevelRules;
  return Object.hash(runtimeType,_this.cap,const DeepCollectionEquality().hash(_this.xpToNext),const DeepCollectionEquality().hash(_this.xpPerKill),_this.offlineXp,const DeepCollectionEquality().hash(_this.excluded),const DeepCollectionEquality().hash(_this.countsForPlayer),_this.rewardGoldPerLevel,_this.frameEvery);
}

@override
String toString() {
  final _this = this as SummonerLevelRules;
  return 'SummonerLevelRules(cap: ${_this.cap}, xpToNext: ${_this.xpToNext}, xpPerKill: ${_this.xpPerKill}, offlineXp: ${_this.offlineXp}, excluded: ${_this.excluded}, countsForPlayer: ${_this.countsForPlayer}, rewardGoldPerLevel: ${_this.rewardGoldPerLevel}, frameEvery: ${_this.frameEvery})';
}


}

/// @nodoc
abstract mixin class $SummonerLevelRulesCopyWith<$Res>  {
  factory $SummonerLevelRulesCopyWith(SummonerLevelRules value, $Res Function(SummonerLevelRules) _then) = _$SummonerLevelRulesCopyWithImpl;
@useResult
$Res call({
 int cap, List<XpCurveSegment> xpToNext, Map<String, num> xpPerKill, OfflineXp offlineXp, List<String> excluded, List<String> countsForPlayer, int rewardGoldPerLevel, int frameEvery
});


$OfflineXpCopyWith<$Res> get offlineXp;

}
/// @nodoc
class _$SummonerLevelRulesCopyWithImpl<$Res>
    implements $SummonerLevelRulesCopyWith<$Res> {
  _$SummonerLevelRulesCopyWithImpl(this._self, this._then);

  final SummonerLevelRules _self;
  final $Res Function(SummonerLevelRules) _then;

/// Create a copy of SummonerLevelRules
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cap = null,Object? xpToNext = null,Object? xpPerKill = null,Object? offlineXp = null,Object? excluded = null,Object? countsForPlayer = null,Object? rewardGoldPerLevel = null,Object? frameEvery = null,}) {
  return _then(SummonerLevelRules(
cap: null == cap ? _self.cap : cap // ignore: cast_nullable_to_non_nullable
as int,xpToNext: null == xpToNext ? _self.xpToNext : xpToNext // ignore: cast_nullable_to_non_nullable
as List<XpCurveSegment>,xpPerKill: null == xpPerKill ? _self.xpPerKill : xpPerKill // ignore: cast_nullable_to_non_nullable
as Map<String, num>,offlineXp: null == offlineXp ? _self.offlineXp : offlineXp // ignore: cast_nullable_to_non_nullable
as OfflineXp,excluded: null == excluded ? _self.excluded : excluded // ignore: cast_nullable_to_non_nullable
as List<String>,countsForPlayer: null == countsForPlayer ? _self.countsForPlayer : countsForPlayer // ignore: cast_nullable_to_non_nullable
as List<String>,rewardGoldPerLevel: null == rewardGoldPerLevel ? _self.rewardGoldPerLevel : rewardGoldPerLevel // ignore: cast_nullable_to_non_nullable
as int,frameEvery: null == frameEvery ? _self.frameEvery : frameEvery // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of SummonerLevelRules
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OfflineXpCopyWith<$Res> get offlineXp {
  
  return $OfflineXpCopyWith<$Res>(_self.offlineXp, (value) {
    return _then(_self.copyWith(offlineXp: value));
  });
}
}


/// Adds pattern-matching-related methods to [SummonerLevelRules].
extension SummonerLevelRulesPatterns on SummonerLevelRules {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SummonerLevelRules value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SummonerLevelRules() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SummonerLevelRules value)  $default,){
final _that = this;
switch (_that) {
case _SummonerLevelRules():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SummonerLevelRules value)?  $default,){
final _that = this;
switch (_that) {
case _SummonerLevelRules() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int cap,  List<XpCurveSegment> xpToNext,  Map<String, num> xpPerKill,  OfflineXp offlineXp,  List<String> excluded,  List<String> countsForPlayer,  int rewardGoldPerLevel,  int frameEvery)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SummonerLevelRules() when $default != null:
return $default(_that.cap,_that.xpToNext,_that.xpPerKill,_that.offlineXp,_that.excluded,_that.countsForPlayer,_that.rewardGoldPerLevel,_that.frameEvery);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int cap,  List<XpCurveSegment> xpToNext,  Map<String, num> xpPerKill,  OfflineXp offlineXp,  List<String> excluded,  List<String> countsForPlayer,  int rewardGoldPerLevel,  int frameEvery)  $default,) {final _that = this;
switch (_that) {
case _SummonerLevelRules():
return $default(_that.cap,_that.xpToNext,_that.xpPerKill,_that.offlineXp,_that.excluded,_that.countsForPlayer,_that.rewardGoldPerLevel,_that.frameEvery);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int cap,  List<XpCurveSegment> xpToNext,  Map<String, num> xpPerKill,  OfflineXp offlineXp,  List<String> excluded,  List<String> countsForPlayer,  int rewardGoldPerLevel,  int frameEvery)?  $default,) {final _that = this;
switch (_that) {
case _SummonerLevelRules() when $default != null:
return $default(_that.cap,_that.xpToNext,_that.xpPerKill,_that.offlineXp,_that.excluded,_that.countsForPlayer,_that.rewardGoldPerLevel,_that.frameEvery);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SummonerLevelRules implements SummonerLevelRules {
  const _SummonerLevelRules({required this.cap, required  List<XpCurveSegment> xpToNext, required  Map<String, num> xpPerKill, required this.offlineXp, required  List<String> excluded, required  List<String> countsForPlayer, required this.rewardGoldPerLevel, required this.frameEvery}): _xpToNext = xpToNext,_xpPerKill = xpPerKill,_excluded = excluded,_countsForPlayer = countsForPlayer;
  factory _SummonerLevelRules.fromJson(Map<String, dynamic> json) => _$SummonerLevelRulesFromJson(json);

@override final  int cap;
 final  List<XpCurveSegment> _xpToNext;
@override List<XpCurveSegment> get xpToNext {
  if (_xpToNext is EqualUnmodifiableListView) return _xpToNext;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_xpToNext);
}

 final  Map<String, num> _xpPerKill;
@override Map<String, num> get xpPerKill {
  if (_xpPerKill is EqualUnmodifiableMapView) return _xpPerKill;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_xpPerKill);
}

@override final  OfflineXp offlineXp;
 final  List<String> _excluded;
@override List<String> get excluded {
  if (_excluded is EqualUnmodifiableListView) return _excluded;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_excluded);
}

 final  List<String> _countsForPlayer;
@override List<String> get countsForPlayer {
  if (_countsForPlayer is EqualUnmodifiableListView) return _countsForPlayer;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_countsForPlayer);
}

@override final  int rewardGoldPerLevel;
@override final  int frameEvery;

/// Create a copy of SummonerLevelRules
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SummonerLevelRulesCopyWith<_SummonerLevelRules> get copyWith => __$SummonerLevelRulesCopyWithImpl<_SummonerLevelRules>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SummonerLevelRulesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SummonerLevelRules&&(identical(other.cap, cap) || other.cap == cap)&&const DeepCollectionEquality().equals(other.xpToNext, _xpToNext)&&const DeepCollectionEquality().equals(other.xpPerKill, _xpPerKill)&&(identical(other.offlineXp, offlineXp) || other.offlineXp == offlineXp)&&const DeepCollectionEquality().equals(other.excluded, _excluded)&&const DeepCollectionEquality().equals(other.countsForPlayer, _countsForPlayer)&&(identical(other.rewardGoldPerLevel, rewardGoldPerLevel) || other.rewardGoldPerLevel == rewardGoldPerLevel)&&(identical(other.frameEvery, frameEvery) || other.frameEvery == frameEvery));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,cap,const DeepCollectionEquality().hash(_xpToNext),const DeepCollectionEquality().hash(_xpPerKill),offlineXp,const DeepCollectionEquality().hash(_excluded),const DeepCollectionEquality().hash(_countsForPlayer),rewardGoldPerLevel,frameEvery);
}

@override
String toString() {
    return 'SummonerLevelRules(cap: $cap, xpToNext: $xpToNext, xpPerKill: $xpPerKill, offlineXp: $offlineXp, excluded: $excluded, countsForPlayer: $countsForPlayer, rewardGoldPerLevel: $rewardGoldPerLevel, frameEvery: $frameEvery)';
}


}

/// @nodoc
abstract mixin class _$SummonerLevelRulesCopyWith<$Res> implements $SummonerLevelRulesCopyWith<$Res> {
  factory _$SummonerLevelRulesCopyWith(_SummonerLevelRules value, $Res Function(_SummonerLevelRules) _then) = __$SummonerLevelRulesCopyWithImpl;
@override @useResult
$Res call({
 int cap, List<XpCurveSegment> xpToNext, Map<String, num> xpPerKill, OfflineXp offlineXp, List<String> excluded, List<String> countsForPlayer, int rewardGoldPerLevel, int frameEvery
});


@override $OfflineXpCopyWith<$Res> get offlineXp;

}
/// @nodoc
class __$SummonerLevelRulesCopyWithImpl<$Res>
    implements _$SummonerLevelRulesCopyWith<$Res> {
  __$SummonerLevelRulesCopyWithImpl(this._self, this._then);

  final _SummonerLevelRules _self;
  final $Res Function(_SummonerLevelRules) _then;

/// Create a copy of SummonerLevelRules
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cap = null,Object? xpToNext = null,Object? xpPerKill = null,Object? offlineXp = null,Object? excluded = null,Object? countsForPlayer = null,Object? rewardGoldPerLevel = null,Object? frameEvery = null,}) {
  return _then(_SummonerLevelRules(
cap: null == cap ? _self.cap : cap // ignore: cast_nullable_to_non_nullable
as int,xpToNext: null == xpToNext ? _self._xpToNext : xpToNext // ignore: cast_nullable_to_non_nullable
as List<XpCurveSegment>,xpPerKill: null == xpPerKill ? _self._xpPerKill : xpPerKill // ignore: cast_nullable_to_non_nullable
as Map<String, num>,offlineXp: null == offlineXp ? _self.offlineXp : offlineXp // ignore: cast_nullable_to_non_nullable
as OfflineXp,excluded: null == excluded ? _self._excluded : excluded // ignore: cast_nullable_to_non_nullable
as List<String>,countsForPlayer: null == countsForPlayer ? _self._countsForPlayer : countsForPlayer // ignore: cast_nullable_to_non_nullable
as List<String>,rewardGoldPerLevel: null == rewardGoldPerLevel ? _self.rewardGoldPerLevel : rewardGoldPerLevel // ignore: cast_nullable_to_non_nullable
as int,frameEvery: null == frameEvery ? _self.frameEvery : frameEvery // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of SummonerLevelRules
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OfflineXpCopyWith<$Res> get offlineXp {
  
  return $OfflineXpCopyWith<$Res>(_self.offlineXp, (value) {
    return _then(_self.copyWith(offlineXp: value));
  });
}
}


/// @nodoc
mixin _$XpCurveSegment {

 List<int> get levels; String get formula; num get k; num? get base; num? get offset;
/// Create a copy of XpCurveSegment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$XpCurveSegmentCopyWith<XpCurveSegment> get copyWith => _$XpCurveSegmentCopyWithImpl<XpCurveSegment>(this as XpCurveSegment, _$identity);

  /// Serializes this XpCurveSegment to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as XpCurveSegment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is XpCurveSegment&&const DeepCollectionEquality().equals(other.levels, _this.levels)&&(identical(other.formula, _this.formula) || other.formula == _this.formula)&&(identical(other.k, _this.k) || other.k == _this.k)&&(identical(other.base, _this.base) || other.base == _this.base)&&(identical(other.offset, _this.offset) || other.offset == _this.offset));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as XpCurveSegment;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.levels),_this.formula,_this.k,_this.base,_this.offset);
}

@override
String toString() {
  final _this = this as XpCurveSegment;
  return 'XpCurveSegment(levels: ${_this.levels}, formula: ${_this.formula}, k: ${_this.k}, base: ${_this.base}, offset: ${_this.offset})';
}


}

/// @nodoc
abstract mixin class $XpCurveSegmentCopyWith<$Res>  {
  factory $XpCurveSegmentCopyWith(XpCurveSegment value, $Res Function(XpCurveSegment) _then) = _$XpCurveSegmentCopyWithImpl;
@useResult
$Res call({
 List<int> levels, String formula, num k, num? base, num? offset
});




}
/// @nodoc
class _$XpCurveSegmentCopyWithImpl<$Res>
    implements $XpCurveSegmentCopyWith<$Res> {
  _$XpCurveSegmentCopyWithImpl(this._self, this._then);

  final XpCurveSegment _self;
  final $Res Function(XpCurveSegment) _then;

/// Create a copy of XpCurveSegment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? levels = null,Object? formula = null,Object? k = null,Object? base = freezed,Object? offset = freezed,}) {
  return _then(XpCurveSegment(
levels: null == levels ? _self.levels : levels // ignore: cast_nullable_to_non_nullable
as List<int>,formula: null == formula ? _self.formula : formula // ignore: cast_nullable_to_non_nullable
as String,k: null == k ? _self.k : k // ignore: cast_nullable_to_non_nullable
as num,base: freezed == base ? _self.base : base // ignore: cast_nullable_to_non_nullable
as num?,offset: freezed == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}

}


/// Adds pattern-matching-related methods to [XpCurveSegment].
extension XpCurveSegmentPatterns on XpCurveSegment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _XpCurveSegment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _XpCurveSegment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _XpCurveSegment value)  $default,){
final _that = this;
switch (_that) {
case _XpCurveSegment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _XpCurveSegment value)?  $default,){
final _that = this;
switch (_that) {
case _XpCurveSegment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<int> levels,  String formula,  num k,  num? base,  num? offset)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _XpCurveSegment() when $default != null:
return $default(_that.levels,_that.formula,_that.k,_that.base,_that.offset);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<int> levels,  String formula,  num k,  num? base,  num? offset)  $default,) {final _that = this;
switch (_that) {
case _XpCurveSegment():
return $default(_that.levels,_that.formula,_that.k,_that.base,_that.offset);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<int> levels,  String formula,  num k,  num? base,  num? offset)?  $default,) {final _that = this;
switch (_that) {
case _XpCurveSegment() when $default != null:
return $default(_that.levels,_that.formula,_that.k,_that.base,_that.offset);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _XpCurveSegment implements XpCurveSegment {
  const _XpCurveSegment({required  List<int> levels, required this.formula, required this.k, this.base, this.offset}): _levels = levels;
  factory _XpCurveSegment.fromJson(Map<String, dynamic> json) => _$XpCurveSegmentFromJson(json);

 final  List<int> _levels;
@override List<int> get levels {
  if (_levels is EqualUnmodifiableListView) return _levels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_levels);
}

@override final  String formula;
@override final  num k;
@override final  num? base;
@override final  num? offset;

/// Create a copy of XpCurveSegment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$XpCurveSegmentCopyWith<_XpCurveSegment> get copyWith => __$XpCurveSegmentCopyWithImpl<_XpCurveSegment>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$XpCurveSegmentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _XpCurveSegment&&const DeepCollectionEquality().equals(other.levels, _levels)&&(identical(other.formula, formula) || other.formula == formula)&&(identical(other.k, k) || other.k == k)&&(identical(other.base, base) || other.base == base)&&(identical(other.offset, offset) || other.offset == offset));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_levels),formula,k,base,offset);
}

@override
String toString() {
    return 'XpCurveSegment(levels: $levels, formula: $formula, k: $k, base: $base, offset: $offset)';
}


}

/// @nodoc
abstract mixin class _$XpCurveSegmentCopyWith<$Res> implements $XpCurveSegmentCopyWith<$Res> {
  factory _$XpCurveSegmentCopyWith(_XpCurveSegment value, $Res Function(_XpCurveSegment) _then) = __$XpCurveSegmentCopyWithImpl;
@override @useResult
$Res call({
 List<int> levels, String formula, num k, num? base, num? offset
});




}
/// @nodoc
class __$XpCurveSegmentCopyWithImpl<$Res>
    implements _$XpCurveSegmentCopyWith<$Res> {
  __$XpCurveSegmentCopyWithImpl(this._self, this._then);

  final _XpCurveSegment _self;
  final $Res Function(_XpCurveSegment) _then;

/// Create a copy of XpCurveSegment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? levels = null,Object? formula = null,Object? k = null,Object? base = freezed,Object? offset = freezed,}) {
  return _then(_XpCurveSegment(
levels: null == levels ? _self._levels : levels // ignore: cast_nullable_to_non_nullable
as List<int>,formula: null == formula ? _self.formula : formula // ignore: cast_nullable_to_non_nullable
as String,k: null == k ? _self.k : k // ignore: cast_nullable_to_non_nullable
as num,base: freezed == base ? _self.base : base // ignore: cast_nullable_to_non_nullable
as num?,offset: freezed == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}


}


/// @nodoc
mixin _$OfflineXp {

 num get wavesWorthPerHour; String get perWave; bool get insideOfflineCap;
/// Create a copy of OfflineXp
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OfflineXpCopyWith<OfflineXp> get copyWith => _$OfflineXpCopyWithImpl<OfflineXp>(this as OfflineXp, _$identity);

  /// Serializes this OfflineXp to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OfflineXp;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OfflineXp&&(identical(other.wavesWorthPerHour, _this.wavesWorthPerHour) || other.wavesWorthPerHour == _this.wavesWorthPerHour)&&(identical(other.perWave, _this.perWave) || other.perWave == _this.perWave)&&(identical(other.insideOfflineCap, _this.insideOfflineCap) || other.insideOfflineCap == _this.insideOfflineCap));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OfflineXp;
  return Object.hash(runtimeType,_this.wavesWorthPerHour,_this.perWave,_this.insideOfflineCap);
}

@override
String toString() {
  final _this = this as OfflineXp;
  return 'OfflineXp(wavesWorthPerHour: ${_this.wavesWorthPerHour}, perWave: ${_this.perWave}, insideOfflineCap: ${_this.insideOfflineCap})';
}


}

/// @nodoc
abstract mixin class $OfflineXpCopyWith<$Res>  {
  factory $OfflineXpCopyWith(OfflineXp value, $Res Function(OfflineXp) _then) = _$OfflineXpCopyWithImpl;
@useResult
$Res call({
 num wavesWorthPerHour, String perWave, bool insideOfflineCap
});




}
/// @nodoc
class _$OfflineXpCopyWithImpl<$Res>
    implements $OfflineXpCopyWith<$Res> {
  _$OfflineXpCopyWithImpl(this._self, this._then);

  final OfflineXp _self;
  final $Res Function(OfflineXp) _then;

/// Create a copy of OfflineXp
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? wavesWorthPerHour = null,Object? perWave = null,Object? insideOfflineCap = null,}) {
  return _then(OfflineXp(
wavesWorthPerHour: null == wavesWorthPerHour ? _self.wavesWorthPerHour : wavesWorthPerHour // ignore: cast_nullable_to_non_nullable
as num,perWave: null == perWave ? _self.perWave : perWave // ignore: cast_nullable_to_non_nullable
as String,insideOfflineCap: null == insideOfflineCap ? _self.insideOfflineCap : insideOfflineCap // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [OfflineXp].
extension OfflineXpPatterns on OfflineXp {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OfflineXp value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OfflineXp() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OfflineXp value)  $default,){
final _that = this;
switch (_that) {
case _OfflineXp():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OfflineXp value)?  $default,){
final _that = this;
switch (_that) {
case _OfflineXp() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( num wavesWorthPerHour,  String perWave,  bool insideOfflineCap)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OfflineXp() when $default != null:
return $default(_that.wavesWorthPerHour,_that.perWave,_that.insideOfflineCap);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( num wavesWorthPerHour,  String perWave,  bool insideOfflineCap)  $default,) {final _that = this;
switch (_that) {
case _OfflineXp():
return $default(_that.wavesWorthPerHour,_that.perWave,_that.insideOfflineCap);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( num wavesWorthPerHour,  String perWave,  bool insideOfflineCap)?  $default,) {final _that = this;
switch (_that) {
case _OfflineXp() when $default != null:
return $default(_that.wavesWorthPerHour,_that.perWave,_that.insideOfflineCap);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OfflineXp implements OfflineXp {
  const _OfflineXp({required this.wavesWorthPerHour, required this.perWave, required this.insideOfflineCap});
  factory _OfflineXp.fromJson(Map<String, dynamic> json) => _$OfflineXpFromJson(json);

@override final  num wavesWorthPerHour;
@override final  String perWave;
@override final  bool insideOfflineCap;

/// Create a copy of OfflineXp
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OfflineXpCopyWith<_OfflineXp> get copyWith => __$OfflineXpCopyWithImpl<_OfflineXp>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OfflineXpToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OfflineXp&&(identical(other.wavesWorthPerHour, wavesWorthPerHour) || other.wavesWorthPerHour == wavesWorthPerHour)&&(identical(other.perWave, perWave) || other.perWave == perWave)&&(identical(other.insideOfflineCap, insideOfflineCap) || other.insideOfflineCap == insideOfflineCap));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,wavesWorthPerHour,perWave,insideOfflineCap);
}

@override
String toString() {
    return 'OfflineXp(wavesWorthPerHour: $wavesWorthPerHour, perWave: $perWave, insideOfflineCap: $insideOfflineCap)';
}


}

/// @nodoc
abstract mixin class _$OfflineXpCopyWith<$Res> implements $OfflineXpCopyWith<$Res> {
  factory _$OfflineXpCopyWith(_OfflineXp value, $Res Function(_OfflineXp) _then) = __$OfflineXpCopyWithImpl;
@override @useResult
$Res call({
 num wavesWorthPerHour, String perWave, bool insideOfflineCap
});




}
/// @nodoc
class __$OfflineXpCopyWithImpl<$Res>
    implements _$OfflineXpCopyWith<$Res> {
  __$OfflineXpCopyWithImpl(this._self, this._then);

  final _OfflineXp _self;
  final $Res Function(_OfflineXp) _then;

/// Create a copy of OfflineXp
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? wavesWorthPerHour = null,Object? perWave = null,Object? insideOfflineCap = null,}) {
  return _then(_OfflineXp(
wavesWorthPerHour: null == wavesWorthPerHour ? _self.wavesWorthPerHour : wavesWorthPerHour // ignore: cast_nullable_to_non_nullable
as num,perWave: null == perWave ? _self.perWave : perWave // ignore: cast_nullable_to_non_nullable
as String,insideOfflineCap: null == insideOfflineCap ? _self.insideOfflineCap : insideOfflineCap // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$Milestone {

 int get at; List<Grant> get rewards;
/// Create a copy of Milestone
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MilestoneCopyWith<Milestone> get copyWith => _$MilestoneCopyWithImpl<Milestone>(this as Milestone, _$identity);

  /// Serializes this Milestone to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Milestone;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Milestone&&(identical(other.at, _this.at) || other.at == _this.at)&&const DeepCollectionEquality().equals(other.rewards, _this.rewards));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Milestone;
  return Object.hash(runtimeType,_this.at,const DeepCollectionEquality().hash(_this.rewards));
}

@override
String toString() {
  final _this = this as Milestone;
  return 'Milestone(at: ${_this.at}, rewards: ${_this.rewards})';
}


}

/// @nodoc
abstract mixin class $MilestoneCopyWith<$Res>  {
  factory $MilestoneCopyWith(Milestone value, $Res Function(Milestone) _then) = _$MilestoneCopyWithImpl;
@useResult
$Res call({
 int at, List<Grant> rewards
});




}
/// @nodoc
class _$MilestoneCopyWithImpl<$Res>
    implements $MilestoneCopyWith<$Res> {
  _$MilestoneCopyWithImpl(this._self, this._then);

  final Milestone _self;
  final $Res Function(Milestone) _then;

/// Create a copy of Milestone
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? at = null,Object? rewards = null,}) {
  return _then(Milestone(
at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as int,rewards: null == rewards ? _self.rewards : rewards // ignore: cast_nullable_to_non_nullable
as List<Grant>,
  ));
}

}


/// Adds pattern-matching-related methods to [Milestone].
extension MilestonePatterns on Milestone {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Milestone value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Milestone() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Milestone value)  $default,){
final _that = this;
switch (_that) {
case _Milestone():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Milestone value)?  $default,){
final _that = this;
switch (_that) {
case _Milestone() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int at,  List<Grant> rewards)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Milestone() when $default != null:
return $default(_that.at,_that.rewards);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int at,  List<Grant> rewards)  $default,) {final _that = this;
switch (_that) {
case _Milestone():
return $default(_that.at,_that.rewards);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int at,  List<Grant> rewards)?  $default,) {final _that = this;
switch (_that) {
case _Milestone() when $default != null:
return $default(_that.at,_that.rewards);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Milestone implements Milestone {
  const _Milestone({required this.at, required  List<Grant> rewards}): _rewards = rewards;
  factory _Milestone.fromJson(Map<String, dynamic> json) => _$MilestoneFromJson(json);

@override final  int at;
 final  List<Grant> _rewards;
@override List<Grant> get rewards {
  if (_rewards is EqualUnmodifiableListView) return _rewards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rewards);
}


/// Create a copy of Milestone
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MilestoneCopyWith<_Milestone> get copyWith => __$MilestoneCopyWithImpl<_Milestone>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MilestoneToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Milestone&&(identical(other.at, at) || other.at == at)&&const DeepCollectionEquality().equals(other.rewards, _rewards));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,at,const DeepCollectionEquality().hash(_rewards));
}

@override
String toString() {
    return 'Milestone(at: $at, rewards: $rewards)';
}


}

/// @nodoc
abstract mixin class _$MilestoneCopyWith<$Res> implements $MilestoneCopyWith<$Res> {
  factory _$MilestoneCopyWith(_Milestone value, $Res Function(_Milestone) _then) = __$MilestoneCopyWithImpl;
@override @useResult
$Res call({
 int at, List<Grant> rewards
});




}
/// @nodoc
class __$MilestoneCopyWithImpl<$Res>
    implements _$MilestoneCopyWith<$Res> {
  __$MilestoneCopyWithImpl(this._self, this._then);

  final _Milestone _self;
  final $Res Function(_Milestone) _then;

/// Create a copy of Milestone
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? at = null,Object? rewards = null,}) {
  return _then(_Milestone(
at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as int,rewards: null == rewards ? _self._rewards : rewards // ignore: cast_nullable_to_non_nullable
as List<Grant>,
  ));
}


}

// dart format on

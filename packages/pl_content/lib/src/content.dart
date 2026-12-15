import 'dart:convert';

import 'models/combat.dart';
import 'models/economy.dart';
import 'models/meta.dart';
import 'models/units.dart';
import 'models/world.dart';
import 'overrides.dart';

/// The 18 content files (C3 §1), by file stem.
const contentFiles = [
  'combat',
  'units',
  'evolutions',
  'synergies',
  'blessings',
  'gear',
  'pets',
  'enemies',
  'bosses',
  'stages',
  'waves',
  'economy',
  'gacha',
  'rewards',
  'items',
  'unlocks',
  'shop',
  'market',
];

/// Reads `data/<name>` (e.g. `combat.json`) and returns its text. The app
/// passes an asset-bundle reader; tests and tools pass a file reader.
typedef DataReader = Future<String> Function(String fileName);

class ContentLoadException implements Exception {
  ContentLoadException(this.file, this.cause);

  final String file;
  final Object cause;

  @override
  String toString() => 'ContentLoadException($file.json): $cause';
}

/// All game content, typed and immutable for the session (C1 §5).
class Content {
  Content._({
    required this.combat,
    required this.units,
    required this.evolutions,
    required this.synergies,
    required this.blessings,
    required this.gear,
    required this.pets,
    required this.enemies,
    required this.bosses,
    required this.stages,
    required this.waves,
    required this.economy,
    required this.gacha,
    required this.rewards,
    required this.items,
    required this.unlocks,
    required this.shop,
    required this.market,
    required this.appliedOverrides,
  }) : unitById = {for (final u in units.units) u.id: u},
       enemyById = {for (final e in enemies.enemies) e.id: e},
       bossById = {for (final b in bosses.bosses) b.id: b},
       petById = {for (final p in pets.pets) p.id: p},
       blessingById = {for (final b in blessings.blessings) b.id: b};

  final CombatFile combat;
  final UnitsFile units;
  final EvolutionsFile evolutions;
  final SynergiesFile synergies;
  final BlessingsFile blessings;
  final GearFile gear;
  final PetsFile pets;
  final EnemiesFile enemies;
  final BossesFile bosses;
  final StagesFile stages;
  final WavesFile waves;
  final EconomyFile economy;
  final GachaFile gacha;
  final RewardsFile rewards;
  final ItemsFile items;
  final UnlocksFile unlocks;
  final ShopFile shop;
  final MarketFile market;

  /// Remote Config overrides applied at load, for the session log (C6 §5).
  final List<AppliedOverride> appliedOverrides;

  final Map<String, UnitDef> unitById;
  final Map<String, EnemyDef> enemyById;
  final Map<String, BossDef> bossById;
  final Map<String, PetDef> petById;
  final Map<String, BlessingDef> blessingById;

  CombatConstants get constants => combat.constants;

  UnitDef unit(String id) =>
      unitById[id] ?? (throw ArgumentError.value(id, 'id', 'unknown unit'));

  /// Reads every file with [read], applies [overrides] to the raw JSON, then
  /// parses. Any problem names the file it came from.
  static Future<Content> load(
    DataReader read, {
    ContentOverrides overrides = const NoOverrides(),
  }) async {
    final raw = <String, Map<String, dynamic>>{};
    for (final name in contentFiles) {
      try {
        raw[name] =
            jsonDecode(await read('$name.json')) as Map<String, dynamic>;
      } catch (e) {
        throw ContentLoadException(name, e);
      }
    }
    return parse(raw, overrides: overrides);
  }

  /// Parses already-decoded files keyed by stem. [raw] is not modified.
  static Content parse(
    Map<String, Map<String, dynamic>> raw, {
    ContentOverrides overrides = const NoOverrides(),
  }) {
    final missing = contentFiles.where((f) => !raw.containsKey(f)).toList();
    if (missing.isNotEmpty) {
      throw ContentLoadException(missing.first, 'file missing');
    }
    final copy = {
      for (final f in contentFiles)
        f: _deepCopy(raw[f]) as Map<String, dynamic>,
    };
    final applied = overrides.apply(copy);

    T p<T>(String file, T Function(Map<String, dynamic>) fromJson) {
      try {
        return fromJson(copy[file]!);
      } catch (e) {
        throw ContentLoadException(file, e);
      }
    }

    return Content._(
      combat: p('combat', CombatFile.fromJson),
      units: p('units', UnitsFile.fromJson),
      evolutions: p('evolutions', EvolutionsFile.fromJson),
      synergies: p('synergies', SynergiesFile.fromJson),
      blessings: p('blessings', BlessingsFile.fromJson),
      gear: p('gear', GearFile.fromJson),
      pets: p('pets', PetsFile.fromJson),
      enemies: p('enemies', EnemiesFile.fromJson),
      bosses: p('bosses', BossesFile.fromJson),
      stages: p('stages', StagesFile.fromJson),
      waves: p('waves', WavesFile.fromJson),
      economy: p('economy', EconomyFile.fromJson),
      gacha: p('gacha', GachaFile.fromJson),
      rewards: p('rewards', RewardsFile.fromJson),
      items: p('items', ItemsFile.fromJson),
      unlocks: p('unlocks', UnlocksFile.fromJson),
      shop: p('shop', ShopFile.fromJson),
      market: p('market', MarketFile.fromJson),
      appliedOverrides: List.unmodifiable(applied),
    );
  }

  /// Every file as JSON again, keyed by stem (round-trip tests, tools).
  Map<String, Map<String, dynamic>> toJson() => {
    'combat': combat.toJson(),
    'units': units.toJson(),
    'evolutions': evolutions.toJson(),
    'synergies': synergies.toJson(),
    'blessings': blessings.toJson(),
    'gear': gear.toJson(),
    'pets': pets.toJson(),
    'enemies': enemies.toJson(),
    'bosses': bosses.toJson(),
    'stages': stages.toJson(),
    'waves': waves.toJson(),
    'economy': economy.toJson(),
    'gacha': gacha.toJson(),
    'rewards': rewards.toJson(),
    'items': items.toJson(),
    'unlocks': unlocks.toJson(),
    'shop': shop.toJson(),
    'market': market.toJson(),
  };
}

Object? _deepCopy(Object? v) => switch (v) {
  Map() => {for (final e in v.entries) e.key as String: _deepCopy(e.value)},
  List() => [for (final x in v) _deepCopy(x)],
  _ => v,
};

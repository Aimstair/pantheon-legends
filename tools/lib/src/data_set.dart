import 'dart:io';

import 'package:path/path.dart' as p;

import 'repo.dart';

/// The data files that have a JSON Schema (`planning/data/schemas/`).
/// `strings.json` is built from `design/strings.md` and has no schema.
const schemaNames = [
  'units', 'evolutions', 'combat', 'synergies', 'blessings', 'gear', 'pets', //
  'enemies', 'bosses', 'stages', 'waves', 'economy', 'gacha', 'rewards',
  'items', 'unlocks', 'shop', 'market',
];

/// Everything the validator reads, loaded once. Tests build a [DataSet] from
/// disk and then change parts of it to check the validator catches problems.
class DataSet {
  DataSet({
    required this.files,
    required this.schemas,
    required this.strings,
    required this.assetFiles,
    required this.vfxIds,
    required this.musicIds,
    required this.sfxIds,
    required this.soundMap,
  });

  /// Loads `planning/data` and the asset listings from `planning/assets`.
  factory DataSet.load(Repo repo) {
    final files = <String, Map<String, dynamic>>{};
    for (final f in Directory(repo.planningData).listSync()) {
      if (f is File && f.path.endsWith('.json')) {
        final name = p.basenameWithoutExtension(f.path);
        if (name == 'strings') continue;
        files[name] = readJson(f.path) as Map<String, dynamic>;
      }
    }
    final schemas = <String, Map<String, dynamic>>{};
    for (final name in schemaNames) {
      final path = p.join(repo.planningData, 'schemas', '$name.schema.json');
      schemas[name] = readJson(path) as Map<String, dynamic>;
    }
    final strings =
        (readJson(p.join(repo.planningData, 'strings.json'))
                as Map<String, dynamic>)['strings']
            as Map<String, dynamic>;

    final assets = repo.planningAssets;
    final assetFiles = <String>{
      for (final f in Directory(assets).listSync(recursive: true))
        if (f is File) p.relative(f.path, from: assets).replaceAll(r'\', '/'),
    };
    Set<String> stems(String dir, String ext) => {
      for (final f in Directory(p.join(assets, dir)).listSync())
        if (f is File && f.path.endsWith(ext))
          p.basenameWithoutExtension(f.path),
    };
    return DataSet(
      files: files,
      schemas: schemas,
      strings: strings.cast<String, String>(),
      assetFiles: assetFiles,
      vfxIds: {
        for (final d in Directory(p.join(assets, 'vfx')).listSync())
          p.basename(d.path),
      },
      musicIds: stems(p.join('audio', 'music'), '.ogg'),
      sfxIds: stems(p.join('audio', 'sfx'), '.ogg'),
      soundMap: readJson(
        p.join(assets, 'audio', 'sfx', 'skill_sound_map.json'),
      ) as Map<String, dynamic>,
    );
  }

  /// `data/<name>.json` contents, keyed by file name without `.json`.
  final Map<String, Map<String, dynamic>> files;

  /// `data/schemas/<name>.schema.json`, keyed by data file name.
  final Map<String, Map<String, dynamic>> schemas;

  /// `data/strings.json`: string key → English text.
  final Map<String, String> strings;

  /// Every file under `planning/assets`, relative, with `/` separators.
  final Set<String> assetFiles;

  /// Folder names under `assets/vfx`.
  final Set<String> vfxIds;

  /// File stems of `assets/audio/music/*.ogg`.
  final Set<String> musicIds;

  /// File stems of `assets/audio/sfx/*.ogg`.
  final Set<String> sfxIds;

  /// `assets/audio/sfx/skill_sound_map.json`.
  final Map<String, dynamic> soundMap;

  Map<String, dynamic> operator [](String name) => files[name]!;
}

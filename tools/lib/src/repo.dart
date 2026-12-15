import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;

/// Paths inside the repository. Tools are run from the repo root
/// (`dart run tools/<tool>.dart`), but they locate the root from their own
/// file so they also work from another directory.
class Repo {
  Repo(this.root);

  /// Finds the repo root: the nearest directory above [start] that holds
  /// `planning/README.md`.
  factory Repo.find([String? start]) {
    var dir = Directory(start ?? Directory.current.path).absolute;
    while (true) {
      if (File(p.join(dir.path, 'planning', 'README.md')).existsSync()) {
        return Repo(dir.path);
      }
      final parent = dir.parent;
      if (parent.path == dir.path) {
        throw StateError(
          'Could not find the repo root (no planning/README.md above '
          '${start ?? Directory.current.path}).',
        );
      }
      dir = parent;
    }
  }

  final String root;

  String get planning => p.join(root, 'planning');
  String get planningData => p.join(planning, 'data');
  String get planningAssets => p.join(planning, 'assets');
  String get app => p.join(root, 'app');
  String get appAssets => p.join(app, 'assets');
  String get arbFile => p.join(appAssets, 'l10n', 'app_en.arb');
}

/// Reads a UTF-8 JSON file.
Object? readJson(String path) =>
    jsonDecode(File(path).readAsStringSync(encoding: utf8));

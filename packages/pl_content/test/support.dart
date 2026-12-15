import 'dart:convert';
import 'dart:io';

import 'package:pl_content/pl_content.dart';

/// The planning package's data folder, found from the test's working
/// directory (the package folder under `dart test`).
Directory dataDir() {
  var dir = Directory.current.absolute;
  while (true) {
    final candidate = Directory('${dir.path}/planning/data');
    if (File('${dir.path}/planning/README.md').existsSync()) return candidate;
    final parent = dir.parent;
    if (parent.path == dir.path) {
      throw StateError('planning/ not found above ${Directory.current.path}');
    }
    dir = parent;
  }
}

Future<String> readData(String name) =>
    File('${dataDir().path}/$name').readAsString();

Map<String, Map<String, dynamic>> rawData() => {
  for (final f in contentFiles)
    f: jsonDecode(
      File('${dataDir().path}/$f.json').readAsStringSync(),
    ) as Map<String, dynamic>,
};

Content? _content;

Future<Content> content() async => _content ??= await Content.load(readData);

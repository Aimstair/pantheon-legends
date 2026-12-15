import 'dart:io';

import 'package:pl_content/pl_content.dart';

Content? _content;

String dataDir() {
  var d = Directory.current;
  for (var i = 0; i < 6; i++) {
    final p = Directory('${d.path}/planning/data');
    if (p.existsSync()) return p.path;
    d = d.parent;
  }
  throw StateError('planning/data not found');
}

Future<Content> content() async => _content ??= await Content.load(
  (f) => File('${dataDir()}/$f').readAsString(),
);

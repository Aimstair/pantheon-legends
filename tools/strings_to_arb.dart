// planning/data/strings.json → app/assets/l10n/app_en.arb (C1 §9).
// strings.json is built from design/strings.md by
// planning/tech/tools/build_strings.py; edit text there, never here.
//
//   dart run tools/strings_to_arb.dart     # exit 1 on collisions or broken ICU
import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:pl_tools/pl_tools.dart';

void main() {
  final repo = Repo.find(File.fromUri(Platform.script).parent.path);
  final source = readJson(
    p.join(repo.planningData, 'strings.json'),
  ) as Map<String, dynamic>;
  final strings = (source['strings'] as Map<String, dynamic>)
      .cast<String, String>();
  final build = buildArb(strings);

  for (final e in build.skipped.entries) {
    stdout.writeln('skipped "${e.key}": ${e.value}');
  }
  if (build.errors.isNotEmpty) {
    stdout.writeln('${build.errors.length} error(s):');
    for (final e in build.errors) {
      stdout.writeln(' - $e');
    }
    exit(1);
  }
  final out = File(repo.arbFile)..parent.createSync(recursive: true);
  out.writeAsStringSync(
    '${const JsonEncoder.withIndent('  ').convert(build.arb)}\n',
  );
  final count = build.arb.keys.where((k) => !k.startsWith('@')).length;
  stdout.writeln(
    'app_en.arb: $count strings · ${build.skipped.length} skipped',
  );
}

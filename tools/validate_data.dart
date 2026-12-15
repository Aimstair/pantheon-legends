// Validates planning/data (T-DATA-1…5) and, when app_en.arb exists, the ARB
// (T-DATA-6). Dart port of planning/tech/tools/validate_data.py.
//
//   dart run tools/validate_data.dart          # exit 1 on any problem
//   dart run tools/validate_data.dart --no-arb # skip T-DATA-6
import 'dart:io';

import 'package:pl_tools/pl_tools.dart';

void main(List<String> args) {
  final repo = Repo.find(File.fromUri(Platform.script).parent.path);
  final data = DataSet.load(repo);
  final issues = [...DataValidator(data).run()];

  final pending = <String>[];
  if (!args.contains('--no-arb')) {
    final arbFile = File(repo.arbFile);
    if (!arbFile.existsSync()) {
      issues.add(
        const Issue(
          'T-DATA-6',
          'app/assets/l10n/app_en.arb not found: run dart run tools/strings_to_arb.dart',
        ),
      );
    } else {
      final check = validateArb(
        data,
        readJson(arbFile.path) as Map<String, dynamic>,
      );
      issues.addAll(check.issues);
      pending.addAll(check.pending);
    }
  }

  for (final w in pending) {
    stdout.writeln('warning: $w');
  }
  if (issues.isNotEmpty) {
    stdout.writeln('${issues.length} problem(s):');
    for (final i in issues) {
      stdout.writeln(' - $i');
    }
    exit(1);
  }
  final units = (data['units']['units'] as List).length;
  final enemies = (data['enemies']['enemies'] as List).length;
  final bosses = (data['bosses']['bosses'] as List).length;
  stdout.writeln(
    'data OK · ${data.schemas.length} schemas · $units units · '
    '$enemies enemies · $bosses bosses',
  );
}

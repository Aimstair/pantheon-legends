// CLAUDE.md rule 3 / C1 §2: the simulation packages are pure Dart. They may
// not depend on or import Flutter, Flame, Firebase or Riverpod.
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:pl_tools/pl_tools.dart';
import 'package:test/test.dart';

const purePackages = ['pl_content', 'pl_sim', 'pl_econ', 'pl_protocol'];
final banned = RegExp(
  r'^(flutter\w*|flame\w*|firebase\w*|cloud_\w+|\w*riverpod\w*)$',
);

void main() {
  final repo = Repo.find();
  for (final name in purePackages) {
    final dir = p.join(repo.root, 'packages', name);
    test('$name has no Flutter, Flame, Firebase or Riverpod dependency', () {
      final pubspec = File(p.join(dir, 'pubspec.yaml')).readAsLinesSync();
      final deps = pubspec
          .where((l) => RegExp(r'^\s{2}[a-z_]+:').hasMatch(l))
          .map((l) => l.trim().split(':').first);
      expect(deps.where(banned.hasMatch), isEmpty);
    });
    test('$name imports no Flutter, Flame, Firebase or Riverpod library', () {
      final offenders = <String>[];
      for (final f in Directory(dir).listSync(recursive: true)) {
        if (f is! File || !f.path.endsWith('.dart')) continue;
        for (final line in f.readAsLinesSync()) {
          final m = RegExp(
            r'''^\s*(import|export)\s+['"]package:([a-z_0-9]+)/''',
          ).firstMatch(line);
          if (m != null && banned.hasMatch(m[2]!)) {
            offenders.add('${p.relative(f.path, from: dir)}: $line');
          }
        }
      }
      expect(offenders, isEmpty);
    });
  }
}

import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:pl_tools/pl_tools.dart';
import 'package:test/test.dart';

void main() {
  late Repo repo;
  late List<Copy> plan;
  setUpAll(() {
    repo = Repo.find();
    plan = planSync(repo);
  });

  test('copies every data file, including strings.json', () {
    final data = plan
        .where((c) => c.to.startsWith('assets/data/'))
        .map((c) => c.to);
    expect(data, contains('assets/data/units.json'));
    expect(data, contains('assets/data/strings.json'));
    expect(data.where((t) => t.contains('schemas')), isEmpty);
  });

  test('copies runtime files only', () {
    final exts = plan.map((c) => p.extension(c.to)).toSet();
    expect(exts.difference({'.png', '.json', '.ogg', '.ttf', '.txt'}), isEmpty);
    expect(
      plan.where(
        (c) => c.to.endsWith('.txt') && !c.to.startsWith('assets/fonts/'),
      ),
      isEmpty,
    );
    // Comics are on hold (decisions §4) except the three prologue panels the
    // cold open plays (ftue T2c, handoff-check Q25).
    expect(
      plan.where((c) => c.to.startsWith('assets/comics/')).map((c) => c.to),
      unorderedEquals([
        for (var i = 1; i <= 3; i++) 'assets/comics/prologue_$i.png',
      ]),
    );
  });

  test('keeps data paths valid: sprites stay at assets/<path from data>', () {
    expect(plan.map((c) => c.to), contains('assets/units/unit_hoplite.png'));
    expect(
      plan.map((c) => c.to),
      contains('assets/vfx/hit_flame/pack/manifest.json'),
    );
  });

  test('ships the built UI kit under assets/ui/built', () {
    expect(plan.where((c) => c.to.startsWith('assets/ui/built/')), isNotEmpty);
  });

  test('updatePubspec replaces only the generated block', () {
    final dir = Directory.systemTemp.createTempSync('pl_sync');
    addTearDown(() => dir.deleteSync(recursive: true));
    final f = File(p.join(dir.path, 'pubspec.yaml'))
      ..writeAsStringSync(
        'flutter:\n  assets:\n    - assets/l10n/\n'
        '    # BEGIN sync_assets (generated, do not edit)\n    - old/\n'
        '    # END sync_assets\n  fonts: []\n',
      );
    updatePubspec(f, ['assets/data/', 'assets/units/']);
    expect(
      f.readAsStringSync(),
      'flutter:\n  assets:\n    - assets/l10n/\n'
      '    # BEGIN sync_assets (generated, do not edit)\n'
      '    - assets/data/\n    - assets/units/\n'
      '    # END sync_assets\n  fonts: []\n',
    );
  });

  test(
    'app/assets/data mirrors planning/data (run tools/sync_assets.dart)',
    () {
      for (final c in plan.where((c) => c.to.startsWith('assets/data/'))) {
        final copy = File(p.join(repo.app, c.to));
        expect(
          copy.existsSync(),
          isTrue,
          reason: '${c.to} missing: run dart run tools/sync_assets.dart',
        );
        expect(
          copy.readAsBytesSync(),
          File(c.from).readAsBytesSync(),
          reason: '${c.to} is stale: run dart run tools/sync_assets.dart',
        );
      }
    },
  );
}

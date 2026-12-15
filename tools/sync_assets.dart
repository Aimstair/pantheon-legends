// Copies planning/data and the runtime files of planning/assets into
// app/assets, writes app/lib/core/assets/assets_manifest.g.dart and updates
// the asset list in app/pubspec.yaml (C1 §9).
//
//   dart run tools/sync_assets.dart
import 'dart:io';

import 'package:pl_tools/pl_tools.dart';

void main() {
  final repo = Repo.find(File.fromUri(Platform.script).parent.path);
  final r = runSync(repo);
  final mb = (r.bytes / (1024 * 1024)).toStringAsFixed(1);
  stdout.writeln(
    'synced ${r.files} files ($mb MB) into app/assets, '
    '${r.dirs.length} asset folders',
  );
}

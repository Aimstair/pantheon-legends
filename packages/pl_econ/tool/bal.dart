// Prints the Chapter 1 balance read (T-BAL-1…4) for the reference squad.
// Run from packages/pl_econ: dart run tool/bal.dart [runs]
import 'dart:io';

import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';

Future<void> main(List<String> args) async {
  final runs = args.isEmpty ? 20 : int.parse(args.first);
  final content = await Content.load(
    (f) => File('../../planning/data/$f').readAsString(),
  );
  final r = BalanceRunner(content);
  for (final act in [1, 3, 5, 8, 10]) {
    print(r.measureStory(1, act, runs: runs));
  }
}

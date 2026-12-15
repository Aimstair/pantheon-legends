// C7 §3: same inputs give the same RunResult, over 1,000 seeds on the VM.
@TestOn('vm')
@Timeout(Duration(minutes: 5))
library;

import 'package:test/test.dart';

import '../support.dart';
import 'runs.dart';

void main() {
  test('1,000 seeds run twice give identical results', () async {
    final c = await content();
    final a = runAllSeeds(c);
    final b = runAllSeeds(c);
    expect(a, b);
    // Different seeds must actually vary, or the check proves nothing.
    expect(a.toSet().length, greaterThan(1));
  });
}

// C7 §3: 1,000 seeds give identical results on the VM and in dart2js.
// Run with: dart test -p chrome test/determinism
@TestOn('browser')
@Timeout(Duration(minutes: 10))
library;

import 'package:pl_content/pl_content.dart';
import 'package:test/test.dart';

import 'runs.dart';

void main() {
  test('1,000 seeds: dart2js results equal VM results', () async {
    final channel = spawnHybridUri('vm_hybrid.dart');
    final messages = channel.stream.toList();
    final all = await messages;
    final files = (all[0] as Map).cast<String, String>();
    final vm = (all[1] as List).cast<String>();

    final c = await Content.load((name) async => files[name.split('.').first]!);
    final web = runAllSeeds(c);

    expect(web.length, seedCount);
    expect(vm.length, seedCount);
    for (var i = 0; i < seedCount; i++) {
      expect(web[i], vm[i], reason: 'seed ${i + 1} differs');
    }
  });
}

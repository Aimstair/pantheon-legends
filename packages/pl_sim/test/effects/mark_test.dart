// C3 §6.2 `mark` (combat §6): +15% damage taken from every source until the
// wave ends or the enemy dies; one Mark per enemy side, a new Mark moves it.
// The Völva's wave-start Mark and the +15% are in engine_test.dart.
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  test('a new wave moves the Mark: one Mark at a time', () {
    final s = sim(c, {
      Slot.fl: unit('volva', atk: 1, energyGain: noUlt),
      Slot.fr: unit('heracles', atk: 100000, energyGain: noUlt),
    }, stage([enemy('minotaur'), enemy('cyclops', pos: 2)], waves: 2));
    final ev = runUntil(s, (x) => x.waveIndex == 1 && x.tick > 0);
    step(s);
    final marks = applied(ev, 'mark').toList();
    expect(marks.length, 2); // one per wave
    final living = s.enemies.where((e) => e.hasStatus('mark')).toList();
    expect(living.length, 1);
    expect(living.single.defId, 'cyclops'); // the highest ATK
  });

  test('when the Marked enemy dies no other enemy is Marked', () {
    final s = sim(c, {
      Slot.fl: unit('volva', atk: 1, energyGain: noUlt),
      Slot.fr: unit('heracles', atk: 3000, energyGain: noUlt),
    }, stage([enemy('cyclops'), enemy('minotaur', pos: 2)], d: 60));
    final cyc = actor(s, 'e0');
    runUntil(s, (x) => !cyc.alive, maxTicks: ticks(60));
    expect(cyc.alive, isFalse);
    expect(actor(s, 'e1').alive, isTrue);
    expect(actor(s, 'e1').hasStatus('mark'), isFalse);
  });
}

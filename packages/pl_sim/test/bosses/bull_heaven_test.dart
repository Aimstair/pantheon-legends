// C7 §3 boss mechanics: Bull of Heaven, Raid II (combat §11.5). Fixed D 160.
// Charge every 12 s: front row stunned 2 s and the back row becomes
// targetable as front row for 4 s.
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '../support.dart';
import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  test('data matches combat §11.5', () {
    final b = c.bossById['bull_heaven']!;
    expect(b.kind, 'raid');
    expect(b.d, 160);
    final m = mechanic(c, 'bull_heaven', 'charge');
    expect(m.everyS, 12);
    expect(m.warnS, 2);
    final stun = m.effects.firstWhere((e) => e.type == EffectType.stun);
    expect(stun.target, 'ally.front_row');
    expect(stun.s, 2);
    final ex = m.effects.firstWhere((e) => e.type == EffectType.exposeBackRow);
    expect(ex.s, 4);
  });

  test('Charge fires every 12 s with a 2 s warning', () {
    final s = raid(c, 'bull_heaven', dummySquad('ishtar'));
    expectTimed(
      runTo(s, ticks(89)),
      'charge',
      everyS: 12,
      warnS: 2,
      minFires: 7,
    );
  });

  test('stuns the front row for 2 s', () {
    final s = raid(c, 'bull_heaven', dummySquad('ishtar'));
    final ev = runTo(s, ticks(13));
    final f = fires(ev, 'charge').single;
    final st = ev
        .whereType<StatusApplied>()
        .where((e) => e.status == 'stun' && e.tick == f.tick)
        .toList();
    expect(st.map((e) => e.target).toSet(), {'p0', 'p1'});
    expect(st.every((e) => e.ticks == ticks(2)), isTrue);
  });

  test('the back row is hit as front row for 4 s after a Charge only', () {
    final s = raid(c, 'bull_heaven', dummySquad('ishtar'));
    final bull = bossOf(s);
    final ev = runTo(s, ticks(89));
    final windows = [
      for (final f in fires(ev, 'charge')) (f.tick, f.tick + ticks(4)),
    ];
    bool inWindow(int t) => windows.any((w) => t >= w.$1 && t < w.$2);
    final basics = ev.whereType<Hit>().where(
      (h) => h.source == bull.id && !h.dot,
    );
    final back = basics.where((h) => h.target == 'p2' || h.target == 'p3');
    expect(back, isNotEmpty);
    expect(back.every((h) => inWindow(h.tick)), isTrue);
  });
}

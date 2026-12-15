// C7 §3 boss mechanics: Ymir (combat §11.5). Endless Winter every 10 s: all
// allies −10% SPD (stacks to 3, can be cleansed). At 50% HP: freezes the back
// row 2 s.
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '../support.dart';
import '_helpers.dart';

bool _isWinter(String kind, String? stat) => kind == 'debuff' && stat == 'spd';

bool hasWinter(Actor a) => a.statuses.any((s) => _isWinter(s.kind, s.stat));

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  test('data matches combat §11.5', () {
    final w = mechanic(c, 'ymir_boss', 'endless_winter');
    expect(w.everyS, 10);
    expect(w.warnS, 2);
    final e = w.effects.single;
    expect(e.type, EffectType.debuff);
    expect(e.target, 'ally.all');
    expect(e.stat, 'spd');
    expect(e.pct, 10);
    expect(e.maxStacks, 3);
    expect(e.cleansable, isTrue);
    final f = mechanic(c, 'ymir_boss', 'back_freeze');
    expect(f.atHpBelow, 0.5);
    expect(f.once, isTrue);
    expect(f.effects.single.type, EffectType.freeze);
    expect(f.effects.single.target, 'ally.back_row');
    expect(f.effects.single.s, 2);
  });

  test('Endless Winter fires every 10 s with a 2 s warning', () {
    final s = sim(c, dummySquad('hoplite'), oneWave([boss('ymir_boss')]));
    expectTimed(
      runTo(s, ticks(41)),
      'endless_winter',
      everyS: 10,
      warnS: 2,
      minFires: 4,
    );
  });

  test('−10% SPD per cast, stacking to 3 on every ally', () {
    final s = sim(c, dummySquad('hoplite'), oneWave([boss('ymir_boss')]));
    for (var n = 1; n <= 4; n++) {
      runTo(s, ticks(10 * n) + 1);
      for (final u in s.squadUnits) {
        final w = u.statuses.where((s) => _isWinter(s.kind, s.stat)).toList();
        expect(w, hasLength(1), reason: '${u.id} after $n');
        expect(w.single.pct, closeTo(0.10, 1e-9));
        expect(w.single.stacks, n < 3 ? n : 3);
      }
    }
    // At 3 stacks a SPD 100 unit attacks every 1.6 s / 0.7.
    final ev = runTo(s, ticks(60));
    final at = ev
        .whereType<Attack>()
        .where((a) => a.actor == 'p2')
        .map((a) => a.tick)
        .toList();
    final slow = ticks(1.6) / 0.7;
    expect(at.length, greaterThan(3));
    for (var i = 1; i < at.length; i++) {
      expect(at[i] - at[i - 1], inInclusiveRange(slow.floor(), slow.ceil()));
    }
  });

  test('Endless Winter can be cleansed', () {
    final s = sim(
      c,
      {
        Slot.fl: dummy('hoplite'),
        Slot.fr: dummy('hoplite'),
        Slot.bl: dummy('priestess_high', energyGain: 10),
      },
      oneWave([boss('ymir_boss')]),
      auto: false,
    );
    runTo(s, ticks(10) + 2);
    expect(s.squadUnits.every((u) => hasWinter(u)), isTrue);
    s.tapUltimate(Slot.bl);
    final ev = runTo(s, ticks(10) + 4);
    expect(ev.whereType<UltCast>(), hasLength(1));
    expect(s.squadUnits.every((u) => !hasWinter(u)), isTrue);
  });

  test('at 50% HP the back row is frozen for 2 s, once', () {
    final s = sim(c, {
      Slot.fl: dummy('perseus'),
      Slot.fr: dummy('perseus'),
      Slot.bl: dummy('hoplite'),
      Slot.br: dummy('hoplite'),
    }, oneWave([boss('ymir_boss')]));
    final y = bossOf(s);
    primeHp(s, y, 0.5);
    final ev = runTo(s, ticks(20));
    final f = fires(ev, 'back_freeze');
    expect(f, hasLength(1));
    final crossing = ev.whereType<Hit>().firstWhere((h) => h.target == y.id);
    expect(f.single.tick, crossing.tick);
    final fr = ev.whereType<StatusApplied>().where((e) => e.status == 'freeze');
    expect(fr.map((e) => e.target).toSet(), {'p2', 'p3'});
    expect(fr.every((e) => e.ticks == ticks(2)), isTrue);
  });
}

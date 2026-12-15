// C7 §3 boss mechanics: Apep (combat §11.5). Eclipse every 20 s: 6 s of
// darkness, healing −50%. Below 50% HP: Eclipse every 14 s.
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '../support.dart';
import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  BattleSim make({Map<Slot, UnitSnapshot>? squad, bool auto = true}) => sim(
    c,
    squad ?? dummySquad('hoplite'),
    oneWave([boss('apep_boss')], chapter: 3),
    auto: auto,
  );

  test('data matches combat §11.5', () {
    final m = mechanic(c, 'apep_boss', 'eclipse');
    expect(m.everyS, 20);
    expect(m.everySBelowHalf, 14);
    expect(m.warnS, 2);
    final e = m.effects.single;
    expect(e.status, 'darkness');
    expect(e.target, 'ally.all');
    expect(e.s, 6);
    expect(c.combat.statuses['darkness']!.healingMult, 0.5);
  });

  test('Eclipse fires every 20 s with a 2 s warning', () {
    expectTimed(
      runTo(make(), ticks(61)),
      'eclipse',
      everyS: 20,
      warnS: 2,
      minFires: 3,
    );
  });

  test('below 50% HP Eclipse fires every 14 s', () {
    final s = make();
    final a = bossOf(s);
    a.hp = (s.maxHpOf(a) * 0.5).floor() - 1000;
    expectTimed(
      runTo(s, ticks(43)),
      'eclipse',
      everyS: 14,
      warnS: 2,
      minFires: 3,
    );
  });

  test('darkness covers every ally for 6 s', () {
    final s = make();
    final ev = runTo(s, ticks(28));
    final f = fires(ev, 'eclipse').first;
    final dark = ev
        .whereType<StatusApplied>()
        .where((e) => e.status == 'darkness' && e.tick == f.tick)
        .toList();
    expect(dark.map((e) => e.target).toSet(), {'p0', 'p1', 'p2', 'p3'});
    expect(dark.every((e) => e.ticks == ticks(6)), isTrue);
    final gone = ev.whereType<StatusExpired>().where(
      (e) => e.status == 'darkness',
    );
    // In force for all 120 ticks; removed in phase 3 of the tick after.
    expect(gone.map((e) => e.tick).toSet(), {f.tick + ticks(6) + 1});
  });

  test('darkness halves healing', () {
    final s = make(
      squad: {
        Slot.fl: dummy('hoplite'),
        Slot.fr: dummy('hoplite'),
        Slot.bl: dummy('priestess', atk: 20, energyGain: 10),
      },
      auto: false,
    );
    // Everyone missing plenty of HP so no heal is capped.
    for (final u in s.squadUnits) {
      u.hp -= 1000000;
    }
    final heal = c.unitById['priestess']!.skills.ultimate.effects.firstWhere(
      (e) => e.type == EffectType.heal,
    );
    final base = (20 * heal.pct! / 100).floor();

    List<int> ultHeals(List<SimEvent> ev) {
      final cast = ev.whereType<UltCast>().single;
      return ev
          .whereType<Heal>()
          .where((h) => h.tick == cast.tick && h.source == 'p2')
          .map((h) => h.amount)
          .toList();
    }

    runTo(s, ticks(3));
    s.tapUltimate(Slot.bl);
    final light = ultHeals(runTo(s, ticks(3) + 2));
    expect(light, hasLength(3));
    expect(light, everyElement(base));

    runTo(s, ticks(21)); // Eclipse at 20 s.
    expect(s.squadUnits.every((u) => u.hasStatus('darkness')), isTrue);
    s.tapUltimate(Slot.bl);
    final dark = ultHeals(runTo(s, ticks(21) + 2));
    expect(dark, hasLength(3));
    expect(dark, everyElement((base * 0.5).floor()));
  });
}

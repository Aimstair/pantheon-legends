// C7 §3: enemy mechanic charge (C2 §6 phase 3, C3 §6.4 and §9 item 3).
// Timed boss and Elite mechanics charge toward their interval. Kronos's
// Devourer of Time (`enemy_charge_rate` −20%, bosses −10%) slows that charge;
// silence on an enemy pauses it.
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '../support.dart';
import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  test('data: Devourer of Time is −20% charge, −10% on bosses', () {
    final p = c.unitById['kronos']!.skills.passives
        .expand((s) => s.effects)
        .firstWhere((e) => e.stat == 'enemy_charge_rate');
    expect(p.target, 'enemy.all');
    expect(p.pct, -20);
    expect(p.bossPct, -10);
  });

  test('Kronos slows a boss mechanic by 10%', () {
    final s = sim(c, {
      Slot.fl: dummy('hoplite'),
      Slot.bl: dummy('kronos'),
    }, oneWave([boss('medusa')]));
    final f = fires(runTo(s, ticks(60)), 'stone_gaze');
    // 12 s of charge at 90% speed: one fire every 13.33 s.
    final every = ticks(12) / 0.9;
    expect(f.length, greaterThanOrEqualTo(3));
    expect(f.first.tick, inInclusiveRange(every.floor() - 1, every.ceil()));
    for (var i = 1; i < f.length; i++) {
      expect(
        f[i].tick - f[i - 1].tick,
        inInclusiveRange(every.floor(), every.ceil()),
      );
    }
    // Over several fires the average interval is exact.
    expect((f.last.tick - f.first.tick) / (f.length - 1), closeTo(every, 0.5));
  });

  test('Kronos slows an Elite Guard by 20%', () {
    final s = sim(c, {
      Slot.fl: dummy('hoplite'),
      Slot.bl: dummy('kronos'),
    }, oneWave([enemy('minotaur', elite: true, skill: 'guard')]));
    final e = s.enemies.single;
    final sh = runTo(
      s,
      ticks(40),
    ).whereType<ShieldGained>().where((x) => x.target == e.id).toList();
    final every = ticks(10) / 0.8;
    expect(sh.length, greaterThanOrEqualTo(2));
    expect(sh.first.tick, inInclusiveRange(every.round() - 1, every.round()));
    for (var i = 1; i < sh.length; i++) {
      expect(sh[i].tick - sh[i - 1].tick, every.round());
    }
  });

  test('without Kronos the same fights keep their base intervals', () {
    final s = sim(c, dummySquad('hoplite'), oneWave([boss('medusa')]));
    expectTimed(runTo(s, ticks(40)), 'stone_gaze', everyS: 12, warnS: 2);
  });

  test('silence on a boss pauses its mechanic charge', () {
    // Setne's ultimate silences every enemy (boss_s on bosses); she sits in
    // the back row so Stone Gaze never petrifies her.
    final s = sim(c, {
      Slot.fl: dummy('hoplite'),
      Slot.bl: dummy('setne', energyGain: 2),
    }, oneWave([boss('medusa')]));
    final m = bossOf(s);
    final ev = runTo(s, ticks(30));
    final fire = fires(ev, 'stone_gaze').first;

    // Silenced windows on Medusa before the first fire.
    var silenced = 0;
    var windows = 0;
    int? from;
    for (final e in ev) {
      if (e.tick >= fire.tick) break;
      if (e is StatusApplied && e.target == m.id && e.status == 'silence') {
        if (from == null) windows++;
        from ??= e.tick;
      }
      if (e is StatusExpired && e.target == m.id && e.status == 'silence') {
        silenced += e.tick - from!;
        from = null;
      }
    }
    expect(windows, greaterThan(0));
    expect(ev.whereType<UltCast>(), isNotEmpty);
    final base = ticks(12) - 1;
    // Each silenced tick holds the charge back by one tick.
    expect(fire.tick - base, inInclusiveRange(silenced - windows, silenced));
  });
}

// C3 §6.2 `status`: a named status from combat.json `statuses`. Apep's
// Eclipse: 6 s of darkness on all allies, healing −50% (combat §11.5).
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  test('Eclipse: darkness on every ally for its duration', () {
    final e = mechanicEffect(c, 'apep_boss', 'eclipse', EffectType.status);
    final m = mechanic(c, 'apep_boss', 'eclipse');
    final s = sim(c, {
      Slot.fl: unit('sigurd', hp: 100000000, atk: 1, energyGain: noUlt),
      Slot.bl: unit('sigurd', hp: 100000000, atk: 1, energyGain: noUlt),
    }, stage([boss('apep_boss')], chapter: 3));
    final ev = runTo(s, ticks(m.everyS!) + 2);
    final d = applied(ev, e.status!).toList();
    expect(d.map((x) => x.target).toSet(), {'p0', 'p2'});
    for (final x in d) {
      expect(x.ticks, ticks(e.s!));
    }
  });

  test('darkness halves healing received', () {
    final mult = c.combat.statuses['darkness']!.healingMult!;
    final heal = passiveWith(c, 'priestess', EffectType.heal);
    final pct = heal.effects.single.pct!;
    final s = sim(c, {
      Slot.fl: unit('sigurd', hp: 100000, atk: 1, energyGain: noUlt),
      Slot.bl: unit('priestess', hp: 200000, atk: 100, energyGain: noUlt),
    }, stage([boss('apep_boss')], chapter: 3));
    final ev = runTo(s, ticks(30));
    final dark = applied(ev, 'darkness', tgt: 'p0').first;
    final rites = ev.whereType<Heal>().where(
      (h) => h.source == 'p2' && h.target == 'p0',
    );
    final inDark = rites.where(
      (h) => h.tick > dark.tick && h.tick < dark.tick + dark.ticks,
    );
    final before = rites.where((h) => h.tick < dark.tick);
    expect(before, isNotEmpty);
    expect(inDark, isNotEmpty);
    for (final h in before) {
      expect(h.amount, (100 * pct / 100).floor());
    }
    for (final h in inDark) {
      expect(h.amount, (100 * pct / 100 * mult).floor());
    }
  });
}

// C3 §6.2 `revive` (combat §6): returns a fallen unit at a stated % HP; each
// revive effect works once per run unless stated. Chooser of the Slain (first
// ally to fall, 30%), Valhalla-Bound (self, 40%), Egyptian Rebirth (first
// squad unit to die, 20% at 3 units) and Einherjar's Call (+20% ATK 6 s to
// the revived). The wipe revive is in engine_test.dart.
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  /// Runs until [id] has died [deaths] times or time runs out.
  List<SimEvent> runDeaths(BattleSim s, String id, int deaths) {
    final ev = <SimEvent>[];
    for (var i = 0; i < ticks(120); i++) {
      ev.addAll(step(s));
      if (ev.whereType<Death>().where((d) => d.unit == id).length >= deaths) {
        break;
      }
    }
    return ev;
  }

  test('Chooser of the Slain: the first ally to fall revives at 30% HP', () {
    final e = passiveEffect(c, 'valkyrie', EffectType.revive);
    final s = sim(c, {
      Slot.fl: unit('sigurd', hp: 1000, atk: 1, energyGain: noUlt),
      Slot.bl: unit('valkyrie', hp: 100000000, atk: 1, energyGain: noUlt),
    }, stage([enemy('cyclops')], d: 40));
    final ev = runDeaths(s, 'p0', 2);
    final rev = ev.whereType<Revive>().where((r) => r.unit == 'p0').toList();
    expect(rev.length, 1); // once per run
    final deaths = ev.whereType<Death>().where((d) => d.unit == 'p0');
    expect(deaths.length, 2);
    expect(rev.single.tick, deaths.first.tick);
    // HP right after the revive: 30% of max HP.
    final after = hits(ev, tgt: 'p0').where((h) => h.tick > rev.single.tick);
    expect(after, isNotEmpty);
    final firstAfter = after.first;
    final lost = hits(ev, tgt: 'p0')
        .where((h) => h.tick > rev.single.tick && h.tick <= firstAfter.tick)
        .fold<int>(0, (a, h) => a + h.amount);
    expect(lost, lessThanOrEqualTo((1000 * e.pct! / 100).floor()));
    expect(actor(s, 'p0').alive, isFalse);
  });

  test('revived HP is exactly the stated % of max HP', () {
    final e = passiveEffect(c, 'valkyrie', EffectType.revive);
    final s = sim(c, {
      Slot.fl: unit('sigurd', hp: 1000, atk: 1, energyGain: noUlt),
      Slot.bl: unit('valkyrie', hp: 100000000, atk: 1, energyGain: noUlt),
    }, stage([enemy('cyclops')], d: 40));
    final p0 = actor(s, 'p0');
    for (var i = 0; i < ticks(60); i++) {
      final ev = step(s);
      if (ev.whereType<Revive>().any((r) => r.unit == 'p0')) {
        final later = hits(ev, tgt: 'p0').where(
          (h) =>
              h.tick == s.tick - 1 &&
              ev.indexOf(h) > ev.indexOf(ev.whereType<Revive>().first),
        );
        final taken = later.fold<int>(0, (a, h) => a + h.amount);
        expect(p0.hp + taken, (1000 * e.pct! / 100).floor());
        return;
      }
    }
    fail('no revive');
  });

  test('Valhalla-Bound: the Warlord revives itself once at 40% HP', () {
    final e = passiveEffect(c, 'shieldmaiden_warlord', EffectType.revive);
    final s = sim(c, {
      Slot.fl: unit(
        'shieldmaiden_warlord',
        hp: 1000,
        atk: 1,
        energyGain: noUlt,
      ),
      Slot.bl: unit('sigurd', hp: 100000000, atk: 1, energyGain: noUlt),
    }, stage([enemy('cyclops')], d: 40));
    final p0 = actor(s, 'p0');
    var revivedHp = -1;
    final ev = <SimEvent>[];
    for (var i = 0; i < ticks(120); i++) {
      final step1 = step(s);
      ev.addAll(step1);
      if (revivedHp < 0 && step1.whereType<Revive>().isNotEmpty) {
        revivedHp = p0.hp;
      }
      if (ev.whereType<Death>().where((d) => d.unit == 'p0').length >= 2) {
        break;
      }
    }
    expect(ev.whereType<Revive>().where((r) => r.unit == 'p0').length, 1);
    expect(revivedHp, lessThanOrEqualTo((1000 * e.pct! / 100).floor()));
    expect(revivedHp, greaterThan(0));
    expect(p0.alive, isFalse);
  });

  group(
    'Rebirth (3 Egyptians): the first squad unit to die revives at 20%',
    () {
      void check(Map<Slot, UnitSnapshot> squad, String victim) {
        final e = c.synergies.pantheon['egyptian']!.passive[3]!.effects.single;
        final s = sim(c, squad, stage([enemy('cyclops')], d: 40));
        final v = actor(s, victim);
        for (var i = 0; i < ticks(120); i++) {
          final ev = step(s);
          if (ev.whereType<Death>().any((d) => d.unit == victim)) {
            expect(ev.whereType<Revive>().map((r) => r.unit), contains(victim));
            expect(v.alive, isTrue);
            expect(v.hp, lessThanOrEqualTo((1000 * e.pct! / 100).floor()));
            return;
          }
        }
        fail('$victim never died');
      }

      test('when another squad unit falls first', () {
        check({
          Slot.fl: unit('setne', hp: 100000000, atk: 1, energyGain: noUlt),
          Slot.fr: unit('medjay', hp: 1000, atk: 1, energyGain: noUlt),
          Slot.br: unit('ra', hp: 100000000, atk: 1, energyGain: noUlt),
        }, 'p1');
      });

      test('when the first slot\'s unit falls first', () {
        check({
          Slot.fl: unit('medjay', hp: 1000, atk: 1, energyGain: noUlt),
          Slot.bl: unit('setne', hp: 100000000, atk: 1, energyGain: noUlt),
          Slot.br: unit('ra', hp: 100000000, atk: 1, energyGain: noUlt),
        }, 'p0');
      });
    },
  );

  test('Einherjar\'s Call: the revived ally gets +20% ATK for 6 s', () {
    final e = c.unitById['valkyrie_queen']!.skills.passives
        .firstWhere((p) => p.trigger?.on == 'ally_revived')
        .effects
        .single;
    final s = sim(c, {
      Slot.fl: unit('sigurd', hp: 1000, atk: 1, energyGain: noUlt),
      Slot.bl: unit('valkyrie_queen', hp: 100000000, atk: 1, energyGain: noUlt),
    }, stage([enemy('cyclops')], d: 40));
    final ev = runDeaths(s, 'p0', 1);
    ev.addAll(step(s));
    final rev = ev.whereType<Revive>().firstWhere((r) => r.unit == 'p0');
    final b = applied(ev, 'atk_up', tgt: 'p0').single;
    expect(b.tick, rev.tick);
    expect(b.ticks, ticks(e.s!));
  });
}

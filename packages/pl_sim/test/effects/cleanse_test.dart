// C3 §6.2 `cleanse` (combat §6): removes the newest debuff (stun, freeze,
// petrify, slow, silence, burn, poison, stat down) from each target, `n` at
// a time.
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  bool isDebuff(String kind) => kind != 'buff' && kind != 'taunt';

  test('Bennu Chick removes a poison from the ally', () {
    final e = c.petById['bennu']!.active.firstWhere(
      (x) => x.type == EffectType.cleanse,
    );
    expect(e.n, 1);
    final s = sim(
      c,
      {Slot.fl: unit('sigurd', hp: 100000000, atk: 1, energyGain: noUlt)},
      stage([enemy('serpent_priest', row: 'back')], d: 40, chapter: 3),
      pet: const PetSnapshot(petId: 'bennu'),
    );
    final p0 = actor(s, 'p0');
    for (var i = 0; i < ticks(10); i++) {
      final had = p0.hasStatus('poison');
      final ev = step(s);
      if (ev.whereType<Attack>().any((a) => a.actor == 'pet')) {
        expect(had, isTrue);
        expect(p0.hasStatus('poison'), isFalse);
        return;
      }
    }
    fail('the pet never cast');
  });

  test('High Priestess: removes 1 debuff, the newest, from each ally', () {
    // Ymir's Endless Winter (SPD down, no expiry) and the Serpent Priest's
    // poison give allies two debuffs at once.
    final s = sim(
      c,
      {
        Slot.fl: unit('sigurd', hp: 100000000, atk: 1, energyGain: noUlt),
        Slot.fr: unit('sigurd', hp: 100000000, atk: 1, energyGain: noUlt),
        Slot.bl: unit(
          'priestess_high',
          hp: 100000000,
          atk: 1,
          energyGain: noUlt,
        ),
      },
      stage(
        [boss('ymir_boss'), enemy('serpent_priest', row: 'back')],
        d: 20,
        chapter: 2,
      ),
      auto: false,
    );
    var checked = 0;
    for (var i = 0; i < ticks(60) && checked == 0; i++) {
      step(s);
      final players = s.squadUnits;
      // Ready the High Priestess by hand once allies carry two debuffs.
      final p2 = actor(s, 'p2');
      final two = players.any(
        (p) =>
            p.statuses.where((x) => isDebuff(x.kind) && x.cleansable).length >=
            2,
      );
      if (!two) continue;
      p2.energy = 10000;
      final before = {
        for (final p in players)
          p.id: p.statuses
              .where((x) => isDebuff(x.kind) && x.cleansable)
              .toList(),
      };
      s.tapUltimate(Slot.bl);
      step(s);
      for (final p in players) {
        final was = before[p.id]!;
        if (was.length < 2) continue;
        final newest = was.reduce(
          (a, b) => b.appliedTick > a.appliedTick ? b : a,
        );
        final now = p.statuses.toList();
        expect(now.contains(newest), isFalse, reason: p.id);
        expect(
          was.where((x) => !now.contains(x)).length,
          1,
          reason: '${p.id}: exactly one removed',
        );
        checked++;
      }
    }
    expect(checked, greaterThan(0));
  });
}

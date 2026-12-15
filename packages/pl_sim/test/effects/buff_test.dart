// C3 §6.2 `buff`: +X% of a stat for `s` seconds; the strongest of each stat
// applies (combat §6). `s: null` lasts until removed; `while_holder_alive`
// ends with its holder (Voice of the Gods, combat §8.1).
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  test('Gambit of the Horse: all allies +15% ATK for 5 s', () {
    final e = ultEffect(c, 'odysseus', EffectType.buff);
    final s = sim(c, {
      Slot.fl: unit('odysseus', atk: 1, energyGain: noUlt),
      Slot.fr: unit('sigurd', atk: 1000, energyGain: noUlt),
    }, stage([enemy('minotaur')], d: 100, startEnergy: {'odysseus': 100}));
    final ev = runTo(s, ticks(1));
    final b = applied(ev, 'atk_up').toList();
    expect(b.map((x) => x.target).toSet(), {'p0', 'p1'});
    expect(b.every((x) => x.ticks == ticks(e.s!)), isTrue);
    final h = hits(ev, src: 'p1').first;
    final pct = basicEffect(c, 'sigurd', EffectType.damage).pct!;
    final atk = 1000 * (1 + e.pct! / 100);
    expect(h.amount, dmg(c, actor(s, 'p1'), actor(s, 'e0'), pct, atk: atk));
  });

  test('the strongest ATK buff applies, they don\'t add up', () {
    final ody = ultEffect(c, 'odysseus', EffectType.buff);
    final ish = ultEffect(c, 'ishtar', EffectType.buff);
    final strongest = ody.pct! > ish.pct! ? ody.pct! : ish.pct!;
    final s = sim(
      c,
      {
        Slot.fl: unit('odysseus', atk: 1, energyGain: noUlt),
        Slot.fr: unit('sigurd', atk: 1000, energyGain: noUlt),
        Slot.bl: unit('ishtar', atk: 1, energyGain: noUlt),
      },
      stage(
        [enemy('minotaur')],
        d: 150,
        startEnergy: {'odysseus': 100, 'ishtar': 100},
      ),
    );
    final ev = runTo(s, ticks(1));
    final pct = basicEffect(c, 'sigurd', EffectType.damage).pct!;
    final h = hits(ev, src: 'p1').first;
    expect(
      h.amount,
      dmg(
        c,
        actor(s, 'p1'),
        actor(s, 'e0'),
        pct,
        atk: 1000 * (1 + strongest / 100),
      ),
    );
  });

  group('Voice of the Gods (`s: null`, `while_holder_alive`)', () {
    test('lasts with no expiry while the holder lives', () {
      final e = c.blessingById['voice_gods']!.effects.firstWhere(
        (x) => x.type == EffectType.buff,
      );
      expect(e.noExpiry, isTrue);
      final s = sim(c, {
        Slot.fl: unit('hoplite', hp: 100000000, energyGain: noUlt),
        Slot.bl: unit(
          'priestess',
          hp: 50000,
          energyGain: noUlt,
          blessing: 'voice_gods',
        ),
      }, stage([enemy('minotaur')]));
      runTo(s, ticks(20));
      final p0 = actor(s, 'p0');
      expect(s.maxHpOf(p0), (100000000 * (1 + e.pct! / 100)).floor());
      final b = p0.statuses.where((x) => x.kind == 'buff').single;
      expect(b.remaining, -1);
    });

    test('ends when its holder falls', () {
      final s = sim(c, {
        Slot.fl: unit(
          'hoplite',
          hp: 100,
          atk: 1,
          energyGain: noUlt,
          blessing: 'voice_gods',
        ),
        Slot.bl: unit('sigurd', hp: 50000, atk: 1, energyGain: noUlt),
      }, stage([enemy('cyclops')], d: 60));
      final p2 = actor(s, 'p2');
      step(s);
      expect(s.maxHpOf(p2), greaterThan(50000));
      runUntil(s, (x) => !actor(x, 'p0').alive, maxTicks: ticks(30));
      expect(actor(s, 'p0').alive, isFalse);
      expect(s.maxHpOf(p2), 50000);
      expect(p2.statuses.where((x) => x.kind == 'buff'), isEmpty);
    });
  });

  test('Sleipnir Foal: all allies +30% SPD for 4 s', () {
    final e = c.petById['sleipnir']!.active.single;
    final s = sim(
      c,
      {
        Slot.fl: unit('sigurd', energyGain: noUlt),
        Slot.bl: unit('sigurd', energyGain: noUlt),
      },
      stage([enemy('cyclops')], d: 100),
      pet: const PetSnapshot(petId: 'sleipnir'),
    );
    final ev = runTo(s, ticks(c.pets.rules.firstCastS) + 2);
    final b = applied(ev, 'spd_up').toList();
    expect(b.map((x) => x.target).toSet(), {'p0', 'p2'});
    expect(b.every((x) => x.ticks == ticks(e.s!)), isTrue);
  });
}

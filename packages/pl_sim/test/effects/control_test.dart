// C3 §6.2 `stun`, `freeze`, `petrify` (combat §6): the unit can't attack or
// cast and its attack timer and Energy pause; petrify also halves damage
// taken. A new one replaces the old only if longer. Bosses get 50% shorter
// durations unless `boss_s` states one. The three share one resolver, so they
// share this file. Boss stun halving is in engine_test.dart.
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  test('stun: the enemy makes no attack until it ends', () {
    final e = ultEffect(c, 'shieldmaiden', EffectType.stun);
    final s = sim(c, {
      Slot.fl: unit('shieldmaiden', energyGain: noUlt),
    }, stage([enemy('minotaur')], d: 150, startEnergy: {'shieldmaiden': 100}));
    final ev = runTo(s, ticks(4));
    final st = applied(ev, 'stun', tgt: 'e0').single;
    expect(st.ticks, ticks(e.s!));
    final attacks = ev.whereType<Attack>().where((a) => a.actor == 'e0');
    expect(attacks, isNotEmpty);
    expect(attacks.first.tick, greaterThanOrEqualTo(st.tick + st.ticks));
  });

  test('a shorter stun never cuts a longer one short', () {
    final long = ultEffect(c, 'sphinx', EffectType.stun);
    final short = ultEffect(c, 'shieldmaiden', EffectType.stun);
    expect(short.s!, lessThan(long.s!));
    final s = sim(
      c,
      {
        Slot.fl: unit('sphinx', atk: 1, energyGain: noUlt),
        Slot.fr: unit('shieldmaiden', atk: 1, energyGain: noUlt),
      },
      stage(
        [enemy('minotaur')],
        d: 150,
        startEnergy: {'sphinx': 100, 'shieldmaiden': 100},
      ),
      auto: false,
    );
    s.tapUltimate(Slot.fl);
    step(s, 5);
    s.tapUltimate(Slot.fr);
    final ev = step(s, ticks(long.s!) - 7);
    expect(ev.whereType<UltCast>().single.unit, 'p1');
    expect(actor(s, 'e0').controlled, isTrue);
    expect(ev.whereType<Attack>().where((a) => a.actor == 'e0'), isEmpty);
  });

  test('freeze: Rime-Giant\'s Wrath freezes all; bosses 50% shorter', () {
    final e = ultEffect(c, 'ymir', EffectType.freeze);
    final s = sim(
      c,
      {Slot.fl: unit('ymir', energyGain: noUlt)},
      stage(
        [enemy('minotaur'), boss('medusa'), enemy('satyr_piper', row: 'back')],
        d: 100,
        startEnergy: {'ymir': 100},
      ),
    );
    final fr = applied(step(s), 'freeze').toList();
    expect(fr.map((f) => f.target).toSet(), {'e0', 'e1', 'e3'});
    final half = (ticks(e.s!) * c.constants.bossControlDurationMult).round();
    for (final f in fr) {
      expect(f.ticks, f.target == 'e1' ? half : ticks(e.s!));
    }
  });

  test('petrify: front row only; `boss_s` sets the boss duration', () {
    final e = ultEffect(c, 'perseus_slayer', EffectType.petrify);
    final s = sim(
      c,
      {Slot.fl: unit('perseus_slayer', energyGain: noUlt)},
      stage(
        [enemy('minotaur'), boss('medusa'), enemy('satyr_piper', row: 'back')],
        d: 100,
        startEnergy: {'perseus_slayer': 100},
      ),
    );
    final pe = applied(step(s), 'petrify').toList();
    expect(pe.map((p) => p.target).toSet(), {'e0', 'e1'});
    for (final p in pe) {
      expect(p.ticks, ticks(p.target == 'e1' ? e.bossS! : e.s!));
    }
  });

  group('Stone Gaze petrifies the player front row (side flip)', () {
    late BattleSim s;
    late List<SimEvent> ev;
    late StatusApplied pe;
    setUp(() {
      s = sim(c, {
        Slot.fl: unit('sigurd', hp: 100000000, atk: 1, energyGain: 1),
      }, stage([boss('medusa')]));
      ev = runUntil(s, (x) => false, maxTicks: ticks(30));
      pe = applied(ev, 'petrify', tgt: 'p0').first;
    });

    test('lasts its stated duration', () {
      final e = mechanicEffect(c, 'medusa', 'stone_gaze', EffectType.petrify);
      expect(pe.ticks, ticks(e.s!));
    });

    test('takes 50% less damage while petrified', () {
      final mult = c.combat.statuses['petrify']!.damageTakenMult!;
      final boss = actor(s, 'e1');
      final p0 = actor(s, 'p0');
      final byMedusa = hits(ev, src: 'e1', tgt: 'p0', dot: false).toList();
      final windows = applied(ev, 'petrify', tgt: 'p0').toList();
      bool petrified(Hit h) =>
          windows.any((w) => h.tick >= w.tick && h.tick < w.tick + w.ticks);
      final normal = byMedusa.where((h) => !petrified(h)).toList();
      final stone = byMedusa.where(petrified).toList();
      expect(normal, isNotEmpty);
      expect(stone, isNotEmpty);
      for (final h in normal) {
        expect(h.amount, dmg(c, boss, p0, 100));
      }
      for (final h in stone) {
        expect(h.amount, dmg(c, boss, p0, 100, taken: 1 - mult));
      }
    });

    test('no attacks and no Energy while petrified', () {
      bool inside(SimEvent x) =>
          x.tick > pe.tick && x.tick < pe.tick + pe.ticks;
      expect(
        ev.whereType<Attack>().where((a) => a.actor == 'p0' && inside(a)),
        isEmpty,
      );
      expect(
        ev.whereType<EnergyChanged>().where((e) => e.unit == 'p0' && inside(e)),
        isEmpty,
      );
    });
  });
}

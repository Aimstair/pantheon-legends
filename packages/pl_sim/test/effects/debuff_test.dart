// C3 §6.2 `debuff`: −X% of a stat for `s` seconds (combat §6). The strongest
// of each stat applies; `max_stacks` lets one source stack (Loki's −5% ATK,
// max 3; Ymir's −5% SPD, max 4).
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  test('Loki\'s basic: −5% ATK per hit, up to 3 stacks', () {
    final e = basicEffect(c, 'loki', EffectType.debuff);
    final s = sim(c, {
      Slot.fl: unit('loki', hp: 100000000, atk: 1, energyGain: noUlt),
    }, stage([enemy('minotaur')], d: 100));
    final e0 = actor(s, 'e0');
    final p0 = actor(s, 'p0');
    var checkedFull = 0;
    for (var i = 0; i < ticks(30); i++) {
      final ev = step(s);
      final st = e0.statuses.where((x) => x.kind == 'debuff').toList();
      expect(st.length, lessThanOrEqualTo(1));
      final stacks = st.isEmpty ? 0 : st.single.stacks;
      expect(stacks, lessThanOrEqualTo(e.maxStacks!));
      for (final h in hits(ev, src: 'e0', tgt: 'p0', dot: false)) {
        // Players act before enemies, so the stacks seen after the tick are
        // the ones in force when the Minotaur swung.
        final down = e.pct! / 100 * stacks;
        expect(h.amount, dmg(c, e0, p0, 100, atk: e0.baseAtk * (1 - down)));
        if (stacks == e.maxStacks) checkedFull++;
      }
    }
    expect(checkedFull, greaterThan(0));
  });

  test('DEF down: the strongest applies (Tiamat 30% over Völva 20%)', () {
    final tia = ultEffect(c, 'tiamat', EffectType.debuff);
    final vol = ultEffect(c, 'volva', EffectType.debuff);
    expect(tia.pct!, greaterThan(vol.pct!));
    final s = sim(
      c,
      {
        Slot.fl: unit('sigurd', atk: 1000, energyGain: noUlt),
        Slot.fr: unit('volva', atk: 1, energyGain: noUlt),
        Slot.bl: unit('tiamat', atk: 1, energyGain: noUlt),
      },
      // The Völva Marks the Cyclops (highest ATK); Sigurd hits the Minotaur.
      stage(
        [enemy('minotaur'), enemy('cyclops', row: 'back')],
        d: 150,
        startEnergy: {'volva': 100, 'tiamat': 100},
      ),
    );
    // 2 s: the first attack can wait up to 1.6 s (first-attack jitter, Q57).
    final ev = runTo(s, ticks(2));
    expect(applied(ev, 'def_down', tgt: 'e0').length, 2);
    final pct = basicEffect(c, 'sigurd', EffectType.damage).pct!;
    final e0 = actor(s, 'e0');
    expect(
      hits(ev, src: 'p0').first.amount,
      dmg(c, actor(s, 'p0'), e0, pct, def: e0.baseDef * (1 - tia.pct! / 100)),
    );
  });

  test('Primordial Frost: attackers lose 5% SPD for 4 s, max 4 stacks', () {
    final e = passiveEffect(c, 'ymir', EffectType.debuff);
    final s = sim(c, {
      Slot.fl: unit('ymir', hp: 100000000, atk: 1, energyGain: noUlt),
    }, stage([enemy('harpy')], d: 100));
    final e0 = actor(s, 'e0');
    var most = 0;
    final ev = <SimEvent>[];
    for (var i = 0; i < ticks(30); i++) {
      ev.addAll(step(s));
      for (final st in e0.statuses.where((x) => x.kind == 'debuff')) {
        expect(st.stat, 'spd');
        expect(st.stacks, lessThanOrEqualTo(e.maxStacks!));
        if (st.stacks > most) most = st.stacks;
      }
    }
    expect(most, e.maxStacks);
    expect(applied(ev, 'slow', tgt: 'e0').first.ticks, ticks(e.s!));
  });
}

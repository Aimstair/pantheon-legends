// C7 §3 boss mechanics: Fenrir (combat §11.5). Bites the lowest-HP % unit.
// Below 50% HP: +40% SPD, +20% ATK.
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import '../support.dart';
import '_helpers.dart';

void main() {
  late Content c;
  setUpAll(() async => c = await content());

  test('data matches combat §11.5', () {
    expect(c.bossById['fenrir']!.targeting, 'lowest_hp_pct');
    final m = mechanic(c, 'fenrir', 'enrage');
    expect(m.atHpBelow, 0.5);
    expect(m.once, isTrue);
    final spd = m.effects.firstWhere((e) => e.stat == 'spd');
    final atk = m.effects.firstWhere((e) => e.stat == 'atk');
    expect(spd.pct, 40);
    expect(atk.pct, 20);
  });

  test('bites the living unit with the lowest HP % (ties by slot)', () {
    // A back-row Grunt spreads damage over the front row so HP % differ.
    final s = sim(
      c,
      dummySquad('hoplite'),
      oneWave([boss('fenrir'), enemy('minotaur', row: 'back')]),
    );
    final fen = bossOf(s);
    var bites = 0;
    while (s.tick < ticks(60)) {
      final pct = {
        for (final p in s.squadUnits.where((p) => p.alive))
          p.id: p.hp / s.maxHpOf(p),
      };
      // Lowest HP %, first in slot order on ties.
      String? want;
      for (final e in pct.entries) {
        if (want == null || e.value < pct[want]!) want = e.key;
      }
      final ev = s.advance(const Duration(milliseconds: BattleSim.tickMs));
      for (final h in ev.whereType<Hit>()) {
        if (h.source == fen.id && !h.dot) {
          expect(h.target, want, reason: 'tick ${h.tick}');
          bites++;
        }
      }
    }
    expect(bites, greaterThan(20));
  });

  test('below 50% HP: +20% ATK and +40% SPD, once', () {
    final s = sim(c, {
      // Divine vs storm is neutral and DEF 0, so a bite equals Fenrir's ATK.
      Slot.fl: dummy('perseus'),
    }, oneWave([boss('fenrir')]));
    final fen = bossOf(s);
    final atk = bossAtk(c, 0, boss: 'fenrir');
    final ev1 = runTo(s, ticks(10));
    final before = ev1
        .whereType<Attack>()
        .where((a) => a.actor == fen.id)
        .map((a) => a.tick)
        .toList();
    final interval = ticks(c.constants.attackIntervalBaseS) * 100 / fen.baseSpd;
    for (var i = 1; i < before.length; i++) {
      expect(before[i] - before[i - 1], interval.round());
    }
    expect(
      ev1
          .whereType<Hit>()
          .where((h) => h.source == fen.id)
          .map((h) => h.amount),
      everyElement(atk),
    );

    primeHp(s, fen, 0.5);
    final ev2 = runTo(s, ticks(30));
    final f = fires(ev2, 'enrage');
    expect(f, hasLength(1));
    final after = ev2
        .whereType<Hit>()
        .where((h) => h.source == fen.id && h.tick > f.single.tick)
        .toList();
    expect(after, isNotEmpty);
    expect(after.map((h) => h.amount), everyElement((atk * 1.2).floor()));
    // SPD applies from the next interval (combat §3.1).
    final at = ev2
        .whereType<Attack>()
        .where((a) => a.actor == fen.id && a.tick > f.single.tick)
        .map((a) => a.tick)
        .toList();
    final fast = interval / 1.4;
    for (var i = 2; i < at.length; i++) {
      expect(at[i] - at[i - 1], inInclusiveRange(fast.floor(), fast.ceil()));
    }
  });
}

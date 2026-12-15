import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/core/battle_haptics.dart';
import 'package:pantheon_legends/core/haptics.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';

/// Haptics (art/audio.md §7, ui-spec §8).
void main() {
  late Content c;
  late List<HapticCall> calls;
  var clock = DateTime(2026, 12, 14);

  setUpAll(
    () async =>
        c = await Content.load((f) => File('assets/data/$f').readAsString()),
  );
  setUp(() {
    calls = [];
    clock = DateTime(2026, 12, 14);
    Haptics.instance
      ..reset()
      ..perform = calls.add
      ..now = () => clock;
  });
  tearDown(Haptics.instance.reset);

  void later(int ms) => clock = clock.add(Duration(milliseconds: ms));

  test('each event uses the call art/audio.md §7 lists', () {
    expect(Haptics.callFor(HapticEvent.selection), HapticCall.selectionClick);
    expect(Haptics.callFor(HapticEvent.ultimate), HapticCall.light);
    expect(Haptics.callFor(HapticEvent.ultimateRare), HapticCall.medium);
    expect(Haptics.callFor(HapticEvent.chainLink), HapticCall.light);
    expect(Haptics.callFor(HapticEvent.chainFinisher), HapticCall.heavy);
    expect(Haptics.callFor(HapticEvent.bossTelegraph), HapticCall.doubleLight);
    expect(Haptics.callFor(HapticEvent.actClear), HapticCall.medium);
    expect(Haptics.callFor(HapticEvent.summonDemigod), HapticCall.light);
    expect(Haptics.callFor(HapticEvent.summonGod), HapticCall.heavy);
    expect(Haptics.callFor(HapticEvent.summonPrimordial), HapticCall.heavy);
    expect(Haptics.callFor(HapticEvent.summonShiny), HapticCall.selectionClick);
    expect(Haptics.callFor(HapticEvent.progress), HapticCall.medium);
    expect(Haptics.callFor(HapticEvent.error), HapticCall.light);
  });

  test('at most one haptic every 100 ms', () {
    final h = Haptics.instance;
    expect(h.play(HapticEvent.progress), isTrue);
    later(50);
    expect(h.play(HapticEvent.progress), isFalse);
    later(50);
    expect(h.play(HapticEvent.progress), isTrue);
    expect(calls, hasLength(2));
  });

  test('the global toggle turns every haptic off', () {
    Haptics.instance.enabled = false;
    expect(Haptics.instance.play(HapticEvent.summonGod), isFalse);
    expect(calls, isEmpty);
  });

  test('at 2x and 3x only ultimates and boss telegraphs stay', () {
    final h = Haptics.instance..battleSpeed = 2;
    for (final e in [
      HapticEvent.chainLink,
      HapticEvent.chainFinisher,
      HapticEvent.actClear,
    ]) {
      later(200);
      expect(h.play(e), isFalse, reason: '$e');
    }
    for (final e in [
      HapticEvent.ultimate,
      HapticEvent.ultimateRare,
      HapticEvent.bossTelegraph,
    ]) {
      later(200);
      expect(h.play(e), isTrue, reason: '$e');
    }
  });

  group('battle events', () {
    int? tier(String id) => switch (id) {
      'p0' => 2,
      'p1' => c.gacha.pity.tier,
      _ => null,
    };

    test('a tapped ultimate is light; a God or Primordial one medium', () {
      expect(battleHaptics(c, [const UltCast(1, 'p0', true, 0)], tier), [
        HapticEvent.ultimate,
      ]);
      expect(battleHaptics(c, [const UltCast(1, 'p1', true, 0)], tier), [
        HapticEvent.ultimateRare,
      ]);
    });

    test('auto-cast ultimates make no haptic', () {
      expect(battleHaptics(c, [const UltCast(1, 'p1', false, 0)], tier), []);
    });

    test('chain links, and the finisher at max_links', () {
      final max = c.combat.constants.chain.maxLinks;
      expect(battleHaptics(c, [const ChainEvent(1, 1)], tier), [
        HapticEvent.chainLink,
      ]);
      expect(battleHaptics(c, [ChainEvent(1, max)], tier), [
        HapticEvent.chainFinisher,
      ]);
    });

    test('a boss warning and a won run', () {
      const won = RunResult(
        outcome: RunOutcome.win,
        wavesCleared: 15,
        ticks: 0,
        damageByUnit: {},
        kills: {},
        revivesUsed: 0,
      );
      expect(
        battleHaptics(c, [
          const MechanicWarn(1, 'b', 'm', null, 10),
          const RunEnd(2, won),
        ], tier),
        [HapticEvent.bossTelegraph, HapticEvent.actClear],
      );
    });

    test('routine hits make no haptic', () {
      expect(battleHaptics(c, [const Death(1, 'e0')], tier), []);
    });
  });
}

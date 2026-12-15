import 'dart:io';
import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/save/player_save.dart';
import 'package:pantheon_legends/state/game.dart';
import 'package:pantheon_legends/state/game_modes.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';
import 'package:pl_sim/pl_sim.dart';

/// Myth Sigil sources in the app (economy §6.2).
void main() {
  late Content c;
  setUpAll(
    () async =>
        c = await Content.load((f) => File('assets/data/$f').readAsString()),
  );

  GameModel fresh() => GameModel(
    content: c,
    store: MemorySaveStore(),
    save: PlayerSave(),
    random: math.Random(1),
  );

  final day = DateTime.utc(2026, 12, 14, 12);

  test('Story: first clear grants first_clear Sigils of the chapter myth', () {
    final g = fresh();
    final myth = g.chapterDef(1).myth;
    final n = g.grantStorySigils(1, first: true, now: day);
    expect(n, c.economy.sigils.firstClear);
    expect(g.s.items[EvoItem.sigil(myth)], c.economy.sigils.firstClear);
    // First clears don't use up boosted replays or the farmed cap.
    expect(g.s.modes.boostedReplaysToday, 0);
    expect(g.s.modes.sigilsToday[myth] ?? 0, 0);
  });

  test('Story replays: boosted ones first, then the normal amount', () {
    final g = fresh();
    final r = c.economy.sigils;
    final got = [
      for (var i = 0; i < r.boostedReplaysPerDay + 2; i++)
        g.grantStorySigils(1, first: false, now: day),
    ];
    expect(got, [
      for (var i = 0; i < r.boostedReplaysPerDay; i++) r.replayBoosted,
      r.replay,
      r.replay,
    ]);
  });

  test('farmed Sigils stop at the per-myth daily cap and reset next day', () {
    final g = fresh();
    final r = c.economy.sigils;
    final myth = g.chapterDef(1).myth;
    g.s.modes
      ..capsDay = modesDay(day)
      ..sigilsToday[myth] = r.dailyCapPerMyth
      ..boostedReplaysToday = r.boostedReplaysPerDay;
    expect(g.grantStorySigils(1, first: false, now: day), 0);
    final tomorrow = day.add(const Duration(days: 1));
    expect(g.grantStorySigils(1, first: false, now: tomorrow), r.replayBoosted);
  });

  test('Infinite: new boss waves pay the milestone, under the cap', () {
    final g = fresh();
    final every = g.modeRewards.milestoneEvery(1);
    final r = RunResult(
      outcome: RunOutcome.wipe,
      wavesCleared: every * 2,
      ticks: 0,
      damageByUnit: const {},
      kills: const {},
      revivesUsed: 0,
    );
    final pay = g.payInfiniteRun(g.s.modes, 1, r, now: day, random: () => 0.99);
    expect(pay.sigils, 2 * c.economy.sigils.infiniteFirstMilestone);
    expect(pay.myth, g.chapterDef(1).myth);
    expect(g.s.items[EvoItem.sigil(pay.myth)], pay.sigils);
    // Same run again: the boss waves are repeats now.
    final again = g.payInfiniteRun(
      g.s.modes,
      1,
      r,
      now: day,
      random: () => 0.99,
    );
    expect(again.sigils, 2 * c.economy.sigils.infiniteBossWave);
  });
}

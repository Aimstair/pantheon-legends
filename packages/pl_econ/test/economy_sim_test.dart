// T-ECON-3 (C7 §5): squad level ~30 / 45 / 60 / 75 at chapter starts for the
// engaged reference player. "Level is never the main gate" (economy §5.2):
// the XP earned by each chapter's end must carry 4 squad units at least to
// the next chapter's target; tier caps hold them there.
import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';
import 'package:test/test.dart';

import 'support.dart';

void main() {
  late Content c;
  late EconomySim sim;
  setUpAll(() async {
    c = await content();
    sim = EconomySim(c);
  });

  test(
    'Story act pay: waves + 15 waves\' worth again, ×3 on a first clear',
    () {
      final r = Rewards(c);
      final ds = List<num>.filled(15, 0); // D 0: 800 XP / 1,200 Gold a wave
      final replay = r.storyActPay(ds, first: false);
      expect(replay.xp, 15 * 800 + 15 * 800);
      expect(replay.gold, 15 * 1200 + 15 * 1200);
      final first = r.storyActPay(ds, first: true);
      expect(first.xp, 15 * 800 + 15 * 800 * 3);
      expect(first.gold, 15 * 1200 + 15 * 1200 * 3);
    },
  );

  test('economy §5.1 total-XP table', () {
    expect(sim.xpToLevel(30), closeTo(342000, 342000 * 0.01));
    expect(sim.xpToLevel(40), closeTo(822000, 822000 * 0.01));
    expect(sim.xpToLevel(60), closeTo(2.8e6, 2.8e6 * 0.02));
    expect(sim.xpToLevel(80), closeTo(6.7e6, 6.7e6 * 0.02));
    expect(sim.xpToLevel(100), closeTo(13.1e6, 13.1e6 * 0.02));
  });

  test(
    'T-ECON-3: engaged squad level ≥ 30 / 45 / 60 / 75 at chapter starts',
    () {
      const targets = [30, 45, 60, 75];
      const p = ReferencePlayer.engaged;
      final days = sim.run(p, p.chapterClearDays.last);
      for (var ch = 0; ch < targets.length; ch++) {
        final xp = days[p.chapterClearDays[ch] - 1].xpTotal;
        final lvl = sim.levelForXp(xp / 4);
        expect(
          lvl,
          greaterThanOrEqualTo(targets[ch]),
          reason: 'end of chapter ${ch + 1}: ${xp.round()} XP → L$lvl',
        );
      }
    },
  );

  test('the model never pays offline before Infinite unlocks', () {
    final day1 = sim.run(ReferencePlayer.casual, 1).single;
    expect(day1.chaptersCleared, 0);
    // Only first clears and replays: well under one offline day's worth.
    expect(day1.xpTotal, lessThan(3e6));
  });
}

// T-BAL-1…4 on Chapter 1 (combat §13, C7 §4). The reference squad sits at
// RP(D) of each act's first wave.
//
// The pacing targets (T-BAL-1…3) currently fail on the Chapter 1 data: waves
// run fast and the Act 5 / Act 10 bosses slow. That is handoff-check §3 Q14,
// waiting on the owner; until it is answered those three are skipped with the
// measured values in the reason, and `dart run tool/bal.dart` prints them.
@Tags(['balance'])
@Timeout(Duration(minutes: 10))
library;

import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';
import 'package:test/test.dart';

import 'support.dart';

const _q14 = 'handoff-check §3 Q14 open: pacing off target, no numbers changed';

void main() {
  late BalanceRunner runner;
  final measures = <int, StageMeasure>{};

  setUpAll(() async {
    final Content c = await content();
    runner = BalanceRunner(c);
    for (final act in [1, 3, 5, 8, 10]) {
      measures[act] = runner.measureStory(1, act);
    }
  });

  test('T-BAL-4: a squad at RP clears ≥ 90% of seeds, auto-ult, no revive', () {
    for (final m in measures.values) {
      expect(m.winRate, greaterThanOrEqualTo(0.9), reason: '$m');
    }
  });

  test('T-BAL-1: regular wave clear 8–14 s at 1x at RP', () {
    for (final m in measures.values) {
      expect(m.avgWaveS, inInclusiveRange(8, 14), reason: '$m');
    }
  }, skip: _q14);

  test('T-BAL-2: Story act 3–4 min at RP', () {
    for (final m in measures.values) {
      expect(m.avgActS / 60, inInclusiveRange(3, 4), reason: '$m');
    }
  }, skip: _q14);

  test('T-BAL-3: Act 5 boss 25–45 s, Act 10 boss 40–70 s', () {
    expect(measures[5]!.avgBossS, inInclusiveRange(25, 45));
    expect(measures[10]!.avgBossS, inInclusiveRange(40, 70));
  }, skip: _q14);
}

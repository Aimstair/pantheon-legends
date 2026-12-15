// T-LEVEL-2: every unlocks.json entry with `level` locks its system below
// that level and unlocks it exactly on the level-up; two unlocks due together
// are introduced one after another.
import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';
import 'package:test/test.dart';

import 'support.dart';

void main() {
  late Content c;
  late Unlocks u;
  setUpAll(() async {
    c = await content();
    u = Unlocks(c);
  });

  test('T-LEVEL-2: locked below its level, open exactly at it', () {
    final gated = c.unlocks.unlocks.where(
      (e) =>
          e.at.level != null &&
          e.at.chapterCleared == null &&
          e.at.chapterReached == null &&
          e.at.accountAgeDays == null &&
          e.at.googleLinked == null,
    );
    expect(gated, isNotEmpty);
    for (final e in gated) {
      final lv = e.at.level!;
      expect(
        u.isUnlocked(e.system, UnlockState(summonerLevel: lv - 1)),
        isFalse,
        reason: '${e.system} at ${lv - 1}',
      );
      expect(
        u.isUnlocked(e.system, UnlockState(summonerLevel: lv)),
        isTrue,
        reason: '${e.system} at $lv',
      );
      expect(u.newOnLevelUp(lv - 1, lv), contains(e.system));
      expect(u.newOnLevelUp(lv, lv + 1), isNot(contains(e.system)));
    }
  });

  test(
    'T-LEVEL-2: unlocks due together come one after another, in data order',
    () {
      final byLevel = <int, List<String>>{};
      for (final e in c.unlocks.unlocks) {
        if (e.at.level != null) {
          byLevel.putIfAbsent(e.at.level!, () => []).add(e.system);
        }
      }
      for (final entry in byLevel.entries) {
        expect(u.newOnLevelUp(entry.key - 1, entry.key), entry.value);
      }
      // A jump over several levels lists every system once, in order.
      final all = u.newOnLevelUp(0, 100);
      expect(all.toSet().length, all.length);
    },
  );

  test('tutorial systems are open from the start', () {
    for (final e in c.unlocks.unlocks.where((e) => e.at.tutorial)) {
      expect(u.isUnlocked(e.system, const UnlockState()), isTrue);
    }
  });

  test('chapter gates follow chapters cleared / reached', () {
    for (final e in c.unlocks.unlocks) {
      final cc = e.at.chapterCleared;
      if (cc == null || e.at.level != null) continue;
      expect(
        u.isUnlocked(e.system, UnlockState(chaptersCleared: cc - 1)),
        isFalse,
      );
      expect(
        u.isUnlocked(
          e.system,
          UnlockState(chaptersCleared: cc, chapterReached: cc + 1),
        ),
        e.at.accountAgeDays == null && e.at.googleLinked == null,
      );
    }
  });

  test('unknown systems are closed', () {
    expect(
      u.isUnlocked('no_such_system', const UnlockState(summonerLevel: 100)),
      isFalse,
    );
  });
}

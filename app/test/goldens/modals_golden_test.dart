// Golden checks for the modals against the approved mockups (C7 §7; M5
// check): 10 result clear, 11 result wipe, 12 offline rewards and 23 unlock
// moment. Method and tolerances: golden_kit.dart.
//
// The mockups draw each modal over a dimmed Home battle; the cards render
// here over black, so only regions inside the cards are compared.
@Tags(['golden'])
library;

import 'dart:io';
import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/core/boot.dart';
import 'package:pantheon_legends/save/player_save.dart';
import 'package:pantheon_legends/state/game.dart';
import 'package:pantheon_legends/ui/offline_modal.dart';
import 'package:pantheon_legends/ui/result_modal.dart';
import 'package:pantheon_legends/ui/unlock_popup.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';

import 'golden_kit.dart';

void main() {
  late Content content;
  late Strings t;

  setUpAll(() async {
    content = await Content.load((f) => File('assets/data/$f').readAsString());
    t = await Strings.load();
    await loadGoldenFonts();
  });

  /// The mockups' squad (Zeus 32, Hoplite, Heracles 30, Odysseus 28) at
  /// Othrys act [act]. Hoplite uses the Mortal cap, 30 (mockup: 35).
  GameModel game(int act) {
    final g = GameModel(
      content: content,
      store: MemorySaveStore(),
      save: PlayerSave()
        ..tutorial = TutorialStep.done
        ..chapter = 1
        ..act = act
        ..clearedChapter = 1
        ..clearedAct = act - 1,
      random: math.Random(3),
    );
    for (final (i, (slot, id, lv)) in const [
      (Slot.fl, 'zeus', 32),
      (Slot.fr, 'hoplite', 30),
      (Slot.bl, 'heracles', 30),
      (Slot.br, 'odysseus', 28),
    ].indexed) {
      g.s.roster.add(OwnedUnit(iid: i + 1, unitId: id, level: lv));
      g.s.squad[slot] = i + 1;
    }
    g.s.nextIid = 5;
    return g;
  }

  testWidgets('Result clear matches mockup 10', (tester) async {
    // Act 1-3, 15 / 15 waves in 3:12. The hook slice pays Offerings, XP
    // Scrolls and Gold only (mockup: also Greek Sigils and a Fate Thread).
    final g = game(3);
    final result = RunResult(
      outcome: RunOutcome.win,
      wavesCleared: 15,
      ticks: 192 * 1000 ~/ BattleSim.tickMs,
      damageByUnit: const {},
      kills: const {},
      revivesUsed: 0,
    );
    await checkGolden(
      tester,
      bareApp(
        ResultCard(
          t: t,
          g: g,
          result: result,
          rewards: const ActRewards(
            offerings: 1200,
            gold: 5400,
            xpScrolls: 3600,
            firstClear: true,
            summonerLevelsGained: 0,
          ),
          onChoice: (_) {},
        ),
      ),
      '10-result-clear.png',
      'result_10',
      const [
        Region('modal top left', 400, 192, 80, 60),
        Region('modal top right', 1440, 192, 80, 60),
        Region('modal bottom left', 400, 892, 80, 60),
        Region('modal bottom right', 1440, 892, 80, 60),
        Region('ribbon left cap', 580, 148, 60, 92),
        Region('ribbon right cap', 1280, 148, 60, 92),
        Region('ribbon title', 840, 160, 240, 64),
        Region('act line', 740, 264, 440, 36),
        Region('time line', 820, 304, 280, 32),
        // Portraits are left out: the mockup scales med_* (78 px, with an
        // ornate rim) to 56; the app crops the 56 px tiles round at 1:1
        // under a plain painted rim (rule 8; squad_result_test.dart).
        Region('zeus name', 512, 470, 192, 28),
        // Hoplite reads "Spartan Hoplite" (strings.md has no short name).
        Region('heracles name', 960, 470, 192, 28),
        Region('odysseus name', 1184, 470, 192, 28),
        // Only Odysseus has no level-up in the mockup ("Lv 32 → 33").
        Region('odysseus level', 1184, 498, 192, 28),
        Region('divider', 448, 536, 1024, 12),
        // Third tile: the app's Gold (bronze) sits where the mockup's XP
        // (bronze) is; frame top only.
        Region('tile 3 frame top', 1072, 616, 112, 14),
        Region('back to map button', 456, 806, 300, 98),
        Region('repeat button', 780, 806, 300, 98),
        // 'next act button': the Q70 standard button size (owner
        // 2026-12-15), not the mockup's, so it is not compared.
      ],
    );
  });

  testWidgets('Result wipe matches mockup 11', (tester) async {
    final g = game(5);
    await checkGolden(
      tester,
      bareApp(
        WipeCard(t: t, g: g, canRevive: true, bossHp: 0.38, onChoice: (_) {}),
      ),
      '11-result-wipe.png',
      'result_11',
      const [
        Region('modal top left', 440, 200, 80, 60),
        Region('modal top right', 1400, 200, 80, 60),
        Region('modal bottom left', 440, 860, 80, 60),
        Region('modal bottom right', 1400, 860, 80, 60),
        // Act 1-5 with Medusa at 38 % (the mockup's state). The line reads
        // result.boss_left (mockup: "wave 15 / 15 · Medusa at 38%"), so
        // only its start is compared.
        Region('act line start', 560, 254, 320, 32),
        Region('boss hp bar', 600, 296, 720, 28),
        Region('ribbon left cap', 600, 156, 60, 92),
        Region('ribbon right cap', 1260, 156, 60, 92),
        Region('ribbon title', 740, 170, 440, 64),
        // Revive reads result.revive (mockup: "▶ Revive (ad)"); caps only.
        // 'revive left cap': the Q70 standard button size (owner
        // 2026-12-15), not the mockup's, so it is not compared.
        // 'revive right cap': the Q70 standard button size (owner
        // 2026-12-15), not the mockup's, so it is not compared.
        Region('divider', 496, 628, 928, 12),
        Region('get stronger', 492, 644, 220, 32),
        Region('equip best tip right cap', 912, 684, 40, 76),
        Region('summon tip', 968, 684, 220, 76, artDiff),
        Region('level up tip', 1204, 684, 220, 76, artDiff),
        Region('retreat button', 810, 784, 300, 76),
      ],
    );
  });

  testWidgets('Offline matches mockup 12', (tester) async {
    // The mockup's sample: away 6h 42m of a 9 h chest.
    const chest = OfflineChest(
      away: Duration(hours: 6, minutes: 42),
      capHours: 9,
      gold: 1200000,
      xpScrolls: 806000,
      ore: 4000,
      dust: 6,
      offerings: 8100,
    );
    await checkGolden(
      tester,
      bareApp(OfflineCard(t: t, chest: chest)),
      '12-offline.png',
      'offline_12',
      const [
        Region('modal top left', 420, 200, 80, 60),
        Region('modal top right', 1420, 200, 80, 60),
        Region('modal bottom left', 420, 812, 80, 60),
        Region('modal bottom right', 1420, 812, 80, 60),
        Region('ribbon', 600, 156, 720, 92),
        Region('chest', 888, 252, 144, 144),
        Region('away bar', 656, 440, 608, 32),
        Region('gold tile', 568, 524, 112, 112),
        Region('xp tile', 736, 524, 112, 112),
        Region('ore tile', 904, 524, 112, 112),
        Region('offerings tile', 1072, 524, 112, 112),
        Region('dust tile', 1240, 524, 112, 112),
        Region('gold label', 536, 642, 176, 30),
        Region('ore label', 872, 642, 176, 30),
        Region('offerings label', 1040, 642, 176, 30),
        Region('dust label', 1208, 642, 176, 30),
        // 'claim button': the Q70 standard button size (owner
        // 2026-12-15), not the mockup's, so it is not compared.
      ],
    );
  });

  testWidgets('Unlock matches mockup 23', (tester) async {
    await checkGolden(
      tester,
      bareApp(UnlockCard(t: t, cardKey: 'ascension', icon: 'ui_units')),
      '23-unlock.png',
      'unlock_23',
      const [
        Region('card top left', 520, 248, 80, 60),
        Region('card top right', 1320, 248, 80, 60),
        Region('card bottom left', 520, 788, 80, 60),
        Region('card bottom right', 1320, 788, 80, 60),
        Region('ribbon', 660, 204, 600, 92),
        Region('name', 520, 520, 880, 60),
        Region('line', 580, 584, 760, 80),
        Region('later button', 628, 704, 300, 96),
        // 'show me button': the Q70 standard button size (owner
        // 2026-12-15), not the mockup's, so it is not compared.
      ],
    );
  });
}

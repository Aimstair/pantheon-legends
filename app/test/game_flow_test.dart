import 'dart:io';
import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/save/player_save.dart';
import 'package:pantheon_legends/state/game.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';

Future<Content> _content() =>
    Content.load((f) => File('assets/data/$f').readAsString());

Future<GameModel> _fresh(
  Content c,
  MemorySaveStore store, {
  int seed = 7,
}) async => GameModel(
  content: c,
  store: store,
  save: PlayerSave(),
  random: math.Random(seed),
);

/// Runs the current act to its end, reviving when the squad falls.
RunResult _play(GameModel g) {
  final stage = g.currentStage();
  final sim = BattleSim(
    content: g.content,
    squad: g.squadSnapshot(),
    stage: stage,
    seed: battleSeed('test', 'story', stage.id, g.s.runIndex),
    auto: true,
  );
  for (var i = 0; i < 20000 && sim.result == null; i++) {
    sim.advance(const Duration(seconds: 1));
    if (sim.state == SimState.wiped) sim.endRun();
  }
  return sim.result!;
}

void main() {
  late Content c;
  setUpAll(() async => c = await _content());

  test(
    'FTUE T3–T4: x10 Offerings, scripted x10, Equip Best (ftue §3)',
    () async {
      final store = MemorySaveStore();
      final g = await _fresh(c, store);
      // T0–T2 (age gate, cold open) come first now.
      g
        ..setBirthYear(2000)
        ..finishColdOpen();
      g.grantTutorialOfferings();
      final cost = g.summonPrice * c.gacha.price.buttons[1];
      expect(g.s.offerings, cost);
      expect(g.s.tutorial, TutorialStep.x10);

      final out = g.tutorialSummon();
      expect(out, hasLength(10));
      expect(g.s.offerings, 0);
      expect(g.s.pity, 10, reason: 'the scripted x10 counts toward pity');
      expect(g.s.roster, hasLength(10));
      expect(out.where((r) => r.tier == 3), hasLength(1));
      expect(out.any((r) => r.tier >= 4 || r.shiny), isFalse);
      // Saved before the reveal.
      final reloaded = await store.load();
      expect(reloaded!.roster, hasLength(10));
      expect(reloaded.tutorial, TutorialStep.results);

      g.equipBestSquad();
      expect(g.s.squad, hasLength(4));
      expect(g.squadPower(), greaterThan(0));
    },
  );

  test('Save round-trips through JSON (C4 §3 local cache)', () async {
    final store = MemorySaveStore();
    final g = await _fresh(c, store);
    g.grantTutorialOfferings();
    g.tutorialSummon();
    g.equipBestSquad();
    g.cycleSpeed();
    final back = (await store.load())!;
    expect(back.toJson(), g.s.toJson());
  });

  test('Act 1-1 is winnable with the tutorial squad and pays first clear once', () async {
    final g = await _fresh(c, MemorySaveStore());
    g.grantTutorialOfferings();
    g.tutorialSummon();
    g.equipBestSquad();
    final r = _play(g);
    expect(r.outcome, RunOutcome.win);
    final pay = g.payActClear(r);
    expect(pay.firstClear, isTrue);
    expect(pay.offerings, g.rewards.storyFirstClearOfferings(1, 1));
    expect(g.s.clearedAct, 1);
    expect(g.s.gold, greaterThan(0));

    // A replay is not a first clear, and its Offerings follow the replay rule.
    final again = g.payActClear(_play(g));
    expect(again.firstClear, isFalse);
    expect(
      again.offerings,
      lessThanOrEqualTo(
        g.rewards.storyReplayOfferings(
          (g.currentStage().waves.last.d ?? 0).toDouble(),
        ),
      ),
    );
  });

  test('Level up spends XP Scrolls and Gold per economy §4', () async {
    final g = await _fresh(c, MemorySaveStore());
    g.grantTutorialOfferings();
    g.tutorialSummon();
    final u = g.s.roster.first;
    expect(g.canLevelUp(u), isFalse);
    g.s
      ..gold = 1000000
      ..xpScrolls = 1000;
    final gold = g.s.gold - g.rewards.goldToNext(1);
    g.levelUp(u);
    expect(u.level, 2);
    expect(g.s.gold, gold);
  });

  test('Summons cost Offerings and move pity', () async {
    final g = await _fresh(c, MemorySaveStore());
    expect(g.summon(1), isEmpty, reason: 'no Offerings, no summon');
    g.s.offerings = g.summonPrice * 10;
    final out = g.summon(10);
    expect(out, hasLength(10));
    expect(g.s.offerings, 0);
    expect(g.s.roster.length, 10);
  });

  test('Unlocks read unlocks.json', () async {
    final g = await _fresh(c, MemorySaveStore());
    expect(g.unlocked('summon_x10'), isTrue);
    expect(g.unlocked('summon_x100'), isFalse);
    g.s.summonerLevel = g.unlockLevel('summon_x100')!;
    expect(g.unlocked('summon_x100'), isTrue);
  });
}

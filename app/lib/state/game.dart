import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';
import 'package:pl_sim/pl_sim.dart';

import '../save/player_save.dart';
import '../save/summon_settings.dart';
import 'game_modes.dart';

/// What an act clear paid, for the result modal.
class ActRewards {
  const ActRewards({
    required this.offerings,
    required this.gold,
    required this.xpScrolls,
    required this.firstClear,
    required this.summonerLevelsGained,
    this.sigils = 0,
    this.myth = '',
  });
  final int offerings;
  final int gold;
  final int xpScrolls;
  final bool firstClear;
  final int summonerLevelsGained;

  /// Myth Sigils of [myth] (economy §6.2).
  final int sigils;
  final String myth;
}

/// App-wide game state over the local save (hook slice, C4 §3). All rules
/// come from pl_econ and the data files.
class GameModel extends ChangeNotifier {
  GameModel({
    required this.content,
    required this.store,
    required PlayerSave save,
    math.Random? random,
  }) : s = save,
       _random = random ?? math.Random.secure(),
       rewards = Rewards(content),
       builder = SquadBuilder(content),
       power = PowerCalc(content);

  final Content content;
  final SaveStore store;
  final PlayerSave s;
  final math.Random _random;
  final Rewards rewards;
  final SquadBuilder builder;
  final PowerCalc power;

  /// The web hook slice pool: Greek, Norse, Egyptian (gacha.pools.hook_slice).
  Set<String> get pantheons => content.gacha.pools.hookSlice.pantheons.toSet();

  int get summonPrice => content.gacha.price.offeringsPerSummon;

  static Future<GameModel> open(Content content, SaveStore store) async {
    final save = await store.load() ?? PlayerSave();
    return GameModel(content: content, store: store, save: save);
  }

  Future<void> persist() => store.save(s);

  /// Notify listeners and save, for state changes made outside this class
  /// (the extension files in state/).
  void commit() => _changed();

  void _changed() {
    notifyListeners();
    persist();
  }

  // ---------------------------------------------------------------- unlocks

  /// Level-gated systems from unlocks.json (GDD §7.2).
  late final Unlocks _unlocks = Unlocks(content);

  int? unlockLevel(String system) => _unlocks.levelFor(system);

  UnlockState get unlockState => UnlockState(
    summonerLevel: s.summonerLevel,
    chaptersCleared: s.chaptersCleared(),
    chapterReached: s.chapter,
    clearedActs: {
      for (final a in content.waves.acts)
        if (a.chapter < s.clearedChapter ||
            (a.chapter == s.clearedChapter && a.act <= s.clearedAct))
          (a.chapter, a.act),
    },
  );

  bool unlocked(String system) => _unlocks.isUnlocked(system, unlockState);

  /// The next unlock card to show (ftue §4, §4.1): the first system in
  /// unlocks.json order that is open, has a card in this build
  /// ([available]) and hasn't been shown. Only after the tutorial.
  String? dueUnlock(Set<String> available) {
    if (s.tutorial != TutorialStep.done) return null;
    for (final u in content.unlocks.unlocks) {
      final id = u.system;
      if (available.contains(id) &&
          !s.seenUnlocks.contains(id) &&
          unlocked(id)) {
        return id;
      }
    }
    return null;
  }

  // ---------------------------------------------------------------- offline

  /// The offline chest (economy §11.6, ftue §4): appears after the tutorial
  /// when the player returns after at least [minAway] away. Null when there
  /// is nothing to show.
  OfflineChest? offlineChest(
    DateTime now, {
    Duration minAway = const Duration(minutes: 10),
  }) {
    if (s.tutorial != TutorialStep.done || s.lastSeenMs == 0) return null;
    final away = now.difference(
      DateTime.fromMillisecondsSinceEpoch(s.lastSeenMs),
    );
    if (away < minAway) return null;
    final cleared = math.max(0, s.chaptersCleared());
    final pay = rewards.offline(
      away,
      bestD: offlineBestD(),
      chaptersCleared: cleared,
    );
    return OfflineChest(
      away: away,
      capHours: rewards.offlineHours(cleared),
      gold: pay.gold,
      xpScrolls: (pay.xp / content.economy.xpGold.xpScroll).floor(),
      ore: pay.ore,
      dust: pay.dust,
      offerings: pay.offerings,
    );
  }

  /// D of the wave the chest pays at. Economy §11.6 uses the best wave of
  /// the best unlocked Infinite; before Infinite unlocks (and until Infinite
  /// runs are tracked) this uses the last wave of the furthest cleared act,
  /// as the economy model does (handoff-check Q26).
  double offlineBestD() {
    if (s.clearedChapter == 0) return 0;
    final st = StageSpec.story(content, s.clearedChapter, s.clearedAct);
    return (st.waves.last.d ?? 0).toDouble();
  }

  /// Claims the chest; [doubled] for the 2x ad (M8).
  void claimOffline(OfflineChest c, {bool doubled = false}) {
    final k = doubled ? 2 : 1;
    s
      ..gold += c.gold * k
      ..xpScrolls += c.xpScrolls * k
      ..ore += c.ore * k
      ..modes.dust += c.dust * k
      ..offerings += c.offerings * k
      ..offlineClaimed = true;
    markSeen(DateTime.now());
  }

  /// Records that the game is open now (app resume and pause).
  void markSeen(DateTime now) {
    s.lastSeenMs = now.millisecondsSinceEpoch;
    _changed();
  }

  void markUnlockSeen(String system) {
    s.seenUnlocks.add(system);
    _changed();
  }

  // ---------------------------------------------------------------- tutorial

  /// T1: the birth year picked on the age screen (shown once, GDD §14).
  void setBirthYear(int year) {
    s.birthYear = year;
    advanceTutorial(TutorialStep.coldOpen);
    _changed();
  }

  /// Under 13 at [now] (GDD §9.6, ftue §3.2): chat off, non-personalised
  /// ads. Unknown counts as under 13 until the age screen is answered.
  bool isUnder13(DateTime now) {
    final y = s.birthYear;
    return y == null || now.year - y < 13;
  }

  /// T2c done: the cold open and the prologue panels have played.
  void finishColdOpen() => advanceTutorial(TutorialStep.summon);

  /// T7 done (ftue §3 T7–T8): Auto-Next turns on and the tutorial ends.
  void finishTutorial() {
    s.autoNext = true;
    advanceTutorial(TutorialStep.done);
  }

  /// T3: the x10's Offerings fly in (10 × the summon price).
  void grantTutorialOfferings() {
    if (s.tutorial != TutorialStep.summon) return;
    s.offerings += summonPrice * content.gacha.price.buttons[1];
    s.tutorial = TutorialStep.x10;
    _changed();
  }

  /// T3a: the scripted x10, saved before the reveal (ftue §3.1).
  List<SummonResult> tutorialSummon() {
    final cost = summonPrice * content.gacha.price.buttons[1];
    final out = tutorialX10(content, _random.nextDouble, pantheons: pantheons);
    s.offerings -= cost;
    s.pity += out.length;
    // The scripted x10 never auto-releases: its results carry no action,
    // so every pull is kept (ftue §3.1).
    _applyResults(out);
    s.tutorial = TutorialStep.results;
    _changed();
    return out;
  }

  void advanceTutorial(TutorialStep to) {
    if (s.tutorial.index < to.index) {
      s.tutorial = to;
      _changed();
    }
  }

  // ---------------------------------------------------------------- summons

  /// The season pass is owned (Summon Skip and 3x speed are its perks, GDD
  /// §6.1, §10). Pass purchases arrive in M9; until then nobody owns it,
  /// which also keeps Summon Skip out of the web hook slice (GDD §15).
  bool get passActive => passOverride ?? false;

  /// Test hook for [passActive].
  @visibleForTesting
  bool? passOverride;

  /// Summon Skip applies: pass owned and the setting on (ui-spec §6.6).
  bool get summonSkipOn => passActive && s.summonSettings.summonSkip;

  /// The saved auto-release choices (GDD §6.4) for the roller, limited to
  /// the tiers gacha.auto_release allows.
  AutoReleaseSettings get autoReleaseSettings {
    final ss = s.summonSettings;
    final tiers = content.gacha.autoRelease.tiers;
    return AutoReleaseSettings(
      modes: {
        for (final t in tiers)
          if (switch (ss.modeFor(t)) {
                AutoReleaseMode.release => AutoReleaseAction.release,
                AutoReleaseMode.feed => AutoReleaseAction.feed,
                AutoReleaseMode.off => null,
              }
              case final a?)
            t: a,
      },
      includeShinies: {
        if (content.gacha.autoRelease.shinyOption)
          for (final t in ss.includeShinies)
            if (tiers.contains(t)) t,
      },
    );
  }

  bool canSummon(int n) => s.offerings >= n * summonPrice;

  List<SummonResult> summon(int n) {
    if (!canSummon(n)) return const [];
    final out = _roll(n);
    _changed();
    return out;
  }

  /// Auto-summon unlocks with its Summoner level (unlocks.json).
  bool get autoSummonUnlocked => unlocked('auto_summon');

  /// One auto-summon roll, revealed as it is rolled (no Summon Skip; GDD
  /// §6.1). C5 §3: auto-summon rolls one at a time and charges only for the
  /// rolls made. Null when the Offerings ran out.
  SummonResult? autoSummonStep() {
    if (!canSummon(1)) return null;
    final r = _roll(1).single;
    _changed();
    return r;
  }

  /// Auto-summon run to its stop (with Summon Skip): rolls one at a time
  /// until [plan] hits or the Offerings run out.
  List<SummonResult> autoSummonRun(AutoSummonPlan plan) {
    final out = <SummonResult>[];
    while (canSummon(1)) {
      final r = _roll(1).single;
      out.add(r);
      if (plan.hits(r, out.length)) break;
    }
    if (out.isNotEmpty) _changed();
    return out;
  }

  /// Charges, rolls with the owned copies and auto-release settings, and
  /// applies the results (C5 §3 steps 2–8).
  List<SummonResult> _roll(int n) {
    s.offerings -= n * summonPrice;
    final roller = SummonRoller(
      content,
      random: _random.nextDouble,
      pantheons: pantheons,
    );
    // The roller's copy indices follow s.roster, then the kept pulls in
    // order, which is how _applyResults adds them. OwnedUnit has no lock or
    // paid origin yet: both are false.
    final out = roller.roll(
      n,
      pity: s.pity,
      owned: [
        for (final u in s.roster)
          OwnedCopy(unitId: u.unitId, stars: u.stars, shiny: u.shiny),
      ],
      autoRelease: autoReleaseSettings,
    );
    s.pity = out.pity;
    _applyResults(out.results);
    return out.results;
  }

  /// Every pull gives its tier's Essence (GDD §6.3, C5 §3 step 7); a
  /// released copy adds its Essence again; a fed copy gives its target one
  /// Ascension star; a kept pull joins the roster.
  void _applyResults(List<SummonResult> results) {
    final copies = List<OwnedUnit>.of(s.roster);
    for (final r in results) {
      s.essence += r.totalEssence;
      if (r.fed) {
        copies[r.fedCopy!].stars++;
      } else if (!r.released) {
        final u = OwnedUnit(iid: s.nextIid++, unitId: r.unitId, shiny: r.shiny);
        s.roster.add(u);
        copies.add(u);
      }
    }
  }

  // ---------------------------------------------------------------- squad

  UnitBuild buildOf(OwnedUnit u) =>
      UnitBuild(u.unitId, level: u.level, ascension: u.stars, shiny: u.shiny);

  int unitPower(OwnedUnit u) =>
      power.unit(builder.snapshot(buildOf(u), inSquad: false)).round();

  int squadPower() {
    final units = [
      for (final iid in s.squad.values)
        if (s.unitByIid(iid) case final u?)
          builder.snapshot(buildOf(u), inSquad: false),
    ];
    return power.squad(units).round();
  }

  void equipBestSquad() {
    final byBuild = <UnitBuild, OwnedUnit>{};
    for (final u in s.roster) {
      byBuild[buildOf(u)] = u;
    }
    final best = equipBest(content, byBuild.keys.toList());
    s.squad
      ..clear()
      ..addAll({for (final e in best.entries) e.key: byBuild[e.value]!.iid});
    _changed();
  }

  void setSlot(Slot slot, int? iid) {
    if (iid == null) {
      s.squad.remove(slot);
    } else {
      s.squad.removeWhere((_, v) => v == iid);
      s.squad[slot] = iid;
    }
    _changed();
  }

  SquadSnapshot squadSnapshot() => builder.build({
    for (final e in s.squad.entries)
      if (s.unitByIid(e.value) case final u?) e.key: buildOf(u),
  });

  // ---------------------------------------------------------------- levels

  int levelCap(OwnedUnit u) =>
      content.constants.tiers[content.unitById[u.unitId]!.tier]!.levelCap;

  /// XP Scrolls carry `xp_scroll` XP each; Gold pays 1 per XP (economy §4).
  bool canLevelUp(OwnedUnit u) {
    if (u.level >= levelCap(u)) return false;
    final xp = rewards.xpToNext(u.level);
    final scrolls = (xp / content.economy.xpGold.xpScroll).ceil();
    return s.xpScrolls >= scrolls && s.gold >= rewards.goldToNext(u.level);
  }

  void levelUp(OwnedUnit u) {
    if (!canLevelUp(u)) return;
    final xp = rewards.xpToNext(u.level);
    s.xpScrolls -= (xp / content.economy.xpGold.xpScroll).ceil();
    s.gold -= rewards.goldToNext(u.level);
    u.level++;
    _changed();
  }

  // ---------------------------------------------------------------- story

  StageSpec currentStage() => StageSpec.story(content, s.chapter, s.act);

  bool get hasNextAct => content.waves.acts.any(
    (a) =>
        (a.chapter == s.chapter && a.act == s.act + 1) ||
        (a.chapter == s.chapter + 1 && a.act == 1),
  );

  /// Pays an act clear (economy §3.1, §4): first clear or replay Offerings
  /// (replays count toward the daily cap), XP and Gold for the waves, and
  /// Summoner XP for kills.
  ActRewards payActClear(RunResult r) {
    final stage = currentStage();
    final lastD = (stage.waves.last.d ?? 0).toDouble();
    final first =
        s.chapter > s.clearedChapter ||
        (s.chapter == s.clearedChapter && s.act > s.clearedAct);
    final today = _today();
    if (s.offeringsDay != today) {
      s.offeringsDay = today;
      s.offeringsToday = 0;
    }
    var off = 0;
    if (first) {
      off = rewards.storyFirstClearOfferings(s.chapter, s.act);
    } else {
      off = rewards.capped(
        rewards.storyReplayOfferings(lastD),
        earnedToday: s.offeringsToday,
        chaptersCleared: math.max(0, s.chaptersCleared()),
      );
      s.offeringsToday += off;
    }
    final pay = rewards.storyActPay([
      for (final w in stage.waves) w.d ?? 0,
    ], first: first);
    final gold = pay.gold;
    final xp = pay.xp;
    final scrolls = (xp / content.economy.xpGold.xpScroll).floor();
    s.offerings += off;
    s.gold += gold;
    s.xpScrolls += scrolls;
    final sigils = grantStorySigils(s.chapter, first: first);
    final lv = rewards.addSummonerXp(
      s.summonerLevel,
      s.summonerXp,
      rewards.summonerXpForKills(r.kills),
    );
    s.summonerLevel = lv.level;
    s.summonerXp = lv.xp;
    s.gold += lv.gained * content.economy.summonerLevel.rewardGoldPerLevel;
    if (first) {
      s.clearedChapter = s.chapter;
      s.clearedAct = s.act;
    }
    s.runIndex++;
    _changed();
    return ActRewards(
      offerings: off,
      gold: gold,
      xpScrolls: scrolls,
      firstClear: first,
      summonerLevelsGained: lv.gained,
      sigils: sigils,
      myth: chapterDef(s.chapter).myth,
    );
  }

  void goNextAct() {
    final acts = content.waves.acts
        .where((a) => a.chapter == s.chapter)
        .map((a) => a.act)
        .toList();
    if (acts.contains(s.act + 1)) {
      s.act++;
    } else if (content.waves.acts.any((a) => a.chapter == s.chapter + 1)) {
      s.chapter++;
      s.act = 1;
    }
    _changed();
  }

  void setAutoNext(bool on) {
    s.autoNext = on;
    _changed();
  }

  void cycleSpeed() {
    // 1x → 2x → 3x; 3x is free in the hook slice (E1 M4).
    s.speed = s.speed % 3 + 1;
    _changed();
  }

  void runFailed() {
    s.runIndex++;
    _changed();
  }

  static String _today() {
    final n = DateTime.now().toUtc();
    return '${n.year}-${n.month}-${n.day}';
  }
}

/// What the offline chest holds (mockup 12).
class OfflineChest {
  const OfflineChest({
    required this.away,
    required this.capHours,
    required this.gold,
    required this.xpScrolls,
    required this.ore,
    required this.dust,
    required this.offerings,
  });
  final Duration away;
  final double capHours;
  final int gold;
  final int xpScrolls;
  final int ore;
  final int dust;
  final int offerings;
}

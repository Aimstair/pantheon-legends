import 'dart:math' as math;

import 'package:flame/game.dart' show GameWidget;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pl_sim/pl_sim.dart';

import '../app.dart';
import '../battle/battle_game.dart';
import '../battle/battle_runner.dart';
import '../audio/audio_service.dart';
import '../audio/battle_sfx.dart';
import '../audio/music_manager.dart';
import '../core/battle_haptics.dart';
import '../core/boot.dart';
import '../save/player_save.dart';
import '../state/game.dart';
import '../state/game_modes.dart';
import 'kit.dart';
import '../preview/login_preview.dart' show previewLatestVersion;
import '../preview/market_preview.dart' show MarketTab;
import '../preview/shop_preview.dart';
import 'bag_screen.dart';
import 'boot_screen.dart';
import 'chat_panel.dart';
import 'event_screen.dart';
import 'helper_picker.dart';
import 'login_screen.dart';
import 'mail_panel.dart';
import 'market_screen.dart';
import 'medallion.dart';
import 'modes_screen.dart';
import 'offline_modal.dart';
import 'pass_screen.dart';
import 'pause_modal.dart';
import 'preview_all.dart';
import 'profile_modal.dart';
import 'quests_panel.dart';
import 'shop_offer_modal.dart';
import 'shop_screen.dart';
import 'social_screen.dart';
import 'store_kit.dart' show fmtTimer;
import 'summon_reveal.dart' show PixLock;
import 'update_modals.dart';
import 'result_modal.dart';
import 'reward_fly.dart';
import 'settings_screen.dart';
import 'squad_screen.dart';
import 'summon_screen.dart';
import 'transitions.dart';
import 'ult_overlay.dart';
import 'unlock_popup.dart';

// Mockup palette (kit3.css) not in kit.dart.
const _n5 = Color(0xFFB3ABC0);
const _f2 = Color(0xFFE0502A);
const _g4 = Color(0xFFFFF2B3);

const _even = TextHeightBehavior(
  applyHeightToFirstAscent: false,
  applyHeightToLastDescent: false,
  leadingDistribution: TextLeadingDistribution.even,
);

/// The Summon count badge (mockup 01: 40 × 18).
const summonBadge = Size(40, 18);

/// The Summon plaque label size (mockup 01: 14 px bold).
const summonLabelSize = 14.0;

/// ftue T5a spotlight (ui-spec §5.8): "everything except the target dimmed
/// 50%" (mockup 02 draws 62%; the spec wins), through a round hole of
/// radius 52 on the target medallion (mockup 02).
const spotDim = 0.5;
const spotHole = 52.0;

/// The gold ring round the target: 104 × 104, 3 px light gold (mockup 02).
const spotRing = 104.0;

/// Dims everything but a round hole; taps outside the hole stop here, so
/// only the target takes them (ui-spec §5.8).
class SpotlightPainter extends CustomPainter {
  SpotlightPainter(this.centre);
  final Offset centre;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..fillType = PathFillType.evenOdd
      ..addRect(Offset.zero & size)
      ..addOval(Rect.fromCircle(center: centre, radius: spotHole));
    canvas.drawPath(path, Paint()..color = ink.withValues(alpha: spotDim));
  }

  @override
  bool hitTest(Offset position) => (position - centre).distance > spotHole;

  @override
  bool shouldRepaint(SpotlightPainter old) => old.centre != centre;
}

/// The gold ring round the T5a target (mockup 02): a 3 px light-gold ring
/// just outside the 104 px box and a soft glow outside it (CSS outer
/// shadows: `0 0 0 3px`, `0 0 18px 6px` at 60%), nothing inside the box.
class SpotRingPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width / 2;
    canvas.save();
    canvas.clipPath(
      Path()
        ..fillType = PathFillType.evenOdd
        ..addRect(Rect.fromCircle(center: c, radius: r + 60))
        ..addOval(Rect.fromCircle(center: c, radius: r)),
    );
    canvas.drawCircle(
      c,
      r + 6,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 12
        ..color = const Color(0x99FFF2B3)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 9),
    );
    canvas.restore();
    canvas.drawCircle(
      c,
      r + 1.5,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..color = _g4,
    );
  }

  @override
  bool shouldRepaint(SpotRingPainter old) => false;
}

/// Where a quest's Go jumps (ui-spec §6.8).
enum QuestGoPlace { battle, summon, squad, modes, pets, social, offline }

/// The place for a quest row's game event (rewards.json `event`). Battle
/// events (story clears, bosses, chains, manual ultimates) stay on Home,
/// where the battle runs.
QuestGoPlace questGoPlace(String event) => switch (event) {
  'summon' => QuestGoPlace.summon,
  'unit_level_up' ||
  'unit_ascended' ||
  'unit_evolved' ||
  'unit_max_ascension' ||
  'blessing_rolled_rarity' => QuestGoPlace.squad,
  'infinite_wave_reached' ||
  'infinite_best_wave' ||
  'legend_cleared' ||
  'raid_done' ||
  'raid_tier_reached' => QuestGoPlace.modes,
  'pet_hatched' => QuestGoPlace.pets,
  'fp_sent' => QuestGoPlace.social,
  'offline_claimed' => QuestGoPlace.offline,
  _ => QuestGoPlace.battle,
};

/// Home = battle HUD (ui-spec §3, mockup 01).
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen>
    with WidgetsBindingObserver {
  late final GameModel g = ref.read(gameProvider);
  late final Strings t = ref.read(stringsProvider);
  late final BattleGame game = BattleGame(background: _bgFor());
  BattleRunner? runner;
  BattleSfx? _battleSfx;

  /// Passive proc plaques over the squad (handoff-check Q49).
  final ProcFeed _procs = ProcFeed();
  bool _modalOpenValue = false;
  bool get _modalOpen => _modalOpenValue;
  set _modalOpen(bool v) {
    if (_modalOpenValue == v) return;
    _modalOpenValue = v;
    if (mounted) setState(() {});
  }

  /// The Infinite or Legend run in progress; null while idling in Story.
  ModeRun? _mode;
  bool _promptUlt = false;
  bool _ultPrompted = false;

  /// ftue T5b: the 2x pointer in wave 3 of the tutorial act.
  bool _promptSpeed = false;

  /// Left edge for hints beside the control column (x 14..56): Pythia's
  /// portrait and plaque reach 86 left of the bubble, plus an 8 gap.
  static const double _hintClearOfControls = 56 + 86 + 8;
  bool _speedPrompted = false;

  /// ftue T8: the Auto toggles tooltip.
  bool _autoHint = false;

  @override
  void initState() {
    super.initState();
    g.addListener(_onGame);
    PreviewAll.debugSwitch.addListener(_onGame);
    WidgetsBinding.instance.addObserver(this);
    g.modesSessionStart(g.s.modes); // ftue §4: Legend Stages next session
    WidgetsBinding.instance.addPostFrameCallback((_) => _resume());
  }

  @override
  void dispose() {
    g.removeListener(_onGame);
    PreviewAll.debugSwitch.removeListener(_onGame);
    WidgetsBinding.instance.removeObserver(this);
    runner?.dispose();
    super.dispose();
  }

  void _onGame() {
    _chestAt = null; // the save changed: look at the chest again
    setState(() {});
  }

  /// The chest waiting on Home (ui-spec §3.4), checked at most once a second
  /// (the HUD rebuilds every battle frame).
  OfflineChest? _chest;
  DateTime? _chestAt;

  OfflineChest? _dueChest() {
    if (g.s.tutorial != TutorialStep.done) return null;
    final now = DateTime.now();
    final at = _chestAt;
    if (at == null || now.difference(at) >= const Duration(seconds: 1)) {
      _chestAt = now;
      _chest = g.offlineChest(now);
    }
    return _chest;
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      g.markSeen(DateTime.now());
    } else if (state == AppLifecycleState.resumed) {
      _checkOffline();
    }
  }

  /// The offline chest on return (economy §11.6, ui-spec §6.15).
  Future<bool> _checkOffline() async {
    final chest = g.offlineChest(DateTime.now());
    if (chest == null || _modalOpen) {
      if (g.s.tutorial == TutorialStep.done) g.markSeen(DateTime.now());
      return false;
    }
    _modalOpen = true;
    runner?.paused = true;
    await showOfflineModal(context, t: t, g: g, chest: chest);
    _modalOpen = false;
    if (mounted) runner?.paused = false;
    return true;
  }

  /// One "New feature!" card per battle end, once the tutorial is over
  /// (ftue §4). Only systems this build has (handoff-check Q29).
  static const _builtUnlocks = {'auto_ult', 'evolution', 'infinite', 'legend'};

  Future<void> _showDueUnlock() async {
    final sys = g.dueUnlock(_builtUnlocks);
    if (sys == null || !mounted) return;
    g.markUnlockSeen(sys);
    final show = await showUnlockPopup(context, t: t, system: sys);
    if (!mounted || !show) return;
    if (sys == 'infinite' || sys == 'legend') await _openModes();
  }

  String _bgFor() {
    final ch = g.content.stages.chapters.firstWhere((c) => c.id == g.s.chapter);
    final boss = g.s.act == 5 || g.s.act == 10;
    return boss ? ch.bossBg : ch.bg[(g.s.act - 1) % ch.bg.length];
  }

  String _modeBg(ModeRun m) {
    final ch = g.content.stages.chapters.firstWhere((c) => c.id == m.chapter);
    return ch.bg.first;
  }

  /// Picks up the flow from the save (ftue §3.2).
  void _resume() {
    switch (g.s.tutorial) {
      case TutorialStep.age:
      case TutorialStep.coldOpen:
        break; // the title screen routes these (ftue §3.2)
      case TutorialStep.summon:
        g.grantTutorialOfferings();
      case TutorialStep.x10:
      case TutorialStep.results:
      case TutorialStep.equipBest:
      case TutorialStep.fight:
        break;
      case TutorialStep.levelUp:
        break; // T7 waits for the level-up pointer
      case TutorialStep.battle:
        _startAct();
      case TutorialStep.done:
        _startAct();
        _checkOffline();
    }
  }

  void _startAct() {
    _mode = null;
    // Time spent playing isn't offline time: with no chest waiting, the
    // clock restarts with each act, so the Home chest only fills while the
    // battle is away (economy §11.6).
    if (g.s.tutorial == TutorialStep.done &&
        g.offlineChest(DateTime.now()) == null) {
      g.markSeen(DateTime.now());
    }
    _run(g.currentStage(), 'story');
  }

  /// Starts an Infinite run or a Legend Stage picked on the Modes screen.
  void _startMode(ModeRun run) {
    _mode = run;
    _run(run.stage, run.seedMode);
  }

  void _run(StageSpec stage, String seedMode) {
    if (g.s.squad.isEmpty) return;
    runner?.dispose();
    final r = BattleRunner(
      content: g.content,
      squad: g.squadSnapshot(),
      stage: stage,
      seed: battleSeed('local', seedMode, stage.id, g.s.runIndex),
      auto: g.unlocked('auto_ult'),
      label: t.call,
    )..speed = g.s.speed;
    r.onEvents = _onEvents;
    _procs.clear();
    _battleSfx = AudioService.instance.battle(r);
    AudioService.instance.playMusic(RealmMusic(stage.chapter));
    r.addListener(_onRunner);
    runner = r;
    game.background = _mode == null ? _bgFor() : _modeBg(_mode!);
    game.runner = r;
    _warm(r);
    setState(() {});
  }

  /// Between-area loading (ui-spec §6.1, mockup 28): the battle waits for
  /// its effects; loads over 300 ms show the overlay, shorter ones don't.
  bool _areaLoading = false;
  int? _lastChapter;

  Future<void> _warm(BattleRunner r) async {
    // Only a realm change counts as a new area; acts in the same realm
    // warm in the background.
    final chapter = r.sim.stage.chapter;
    final newArea = _lastChapter != null && _lastChapter != chapter;
    _lastChapter = chapter;
    if (!newArea) {
      game.vfxLib.warm(r.warmList());
      return;
    }
    var done = false;
    r.paused = true;
    Future<void>.delayed(const Duration(milliseconds: 300), () {
      if (!done && mounted && runner == r) setState(() => _areaLoading = true);
    });
    await game.vfxLib.warm(r.warmList());
    done = true;
    if (!mounted || runner != r) return;
    r.paused = _modalOpen;
    if (_areaLoading) setState(() => _areaLoading = false);
  }

  /// The run result already paid and shown. A finished runner keeps its
  /// result (and keeps notifying) until the next act starts, which T7 holds
  /// back, so each result is handled exactly once.
  RunResult? _handledResult;

  void _onRunner() {
    final r = runner;
    if (r == null || _modalOpen) return;
    final result = r.sim.result;
    if (result != null) {
      if (identical(result, _handledResult)) return;
      _handledResult = result;
      _onRunEnd(result);
    } else if (r.sim.state == SimState.wiped) {
      _onWipe();
    }
  }

  void _onEvents(List<SimEvent> ev) {
    _battleSfx?.onEvents(ev);
    final run = runner;
    if (run != null) _procs.onEvents(run, ev);
    playBattleHaptics(g.content, ev, _tierOf, speed: g.s.speed);
    // ftue T5a: first full medallion in the tutorial act slows to 0.3x and
    // waits for a tap.
    if (g.s.tutorial == TutorialStep.battle && !_ultPrompted) {
      if (ev.any((e) => e is UltReady)) {
        _ultPrompted = true;
        _promptUlt = true;
        runner!.slow = (g.content.stages.tutorial.coldOpen.ultPrompt.slowTo)
            .toDouble();
      }
    }
    if (g.s.tutorial == TutorialStep.battle &&
        !_speedPrompted &&
        !_promptUlt &&
        runner!.sim.waveIndex >= 2) {
      _speedPrompted = true;
      _promptSpeed = true;
    }
  }

  Future<void> _onRunEnd(RunResult r) async {
    _promptSpeed = false; // T5b ends with the run
    _modalOpen = true;
    _battleSfx?.setOverlayOpen(true);
    final mode = _mode;
    if (mode != null) {
      await _onModeEnd(mode, r);
      _modalOpen = false;
      if (!mounted) return;
      _startAct(); // back to Story idling
      await _showDueUnlock();
      return;
    }
    if (r.outcome == RunOutcome.win) {
      final pay = g.payActClear(r);
      final wasTutorial = g.s.tutorial == TutorialStep.battle;
      if (wasTutorial) {
        // T6 → T7: claim the first clear, then the level-up pointer.
        g.advanceTutorial(TutorialStep.levelUp);
      }
      if (g.s.autoNext && !wasTutorial && !pay.firstClear) {
        showToast(
          context,
          t('result.toast_auto', {
            'n': g.s.act,
            'offerings': fmtNum(pay.offerings),
          }),
        );
        _modalOpen = false;
        g.goNextAct();
        _startAct();
        return;
      }
      final next = await showResultModal(
        context,
        t: t,
        g: g,
        result: r,
        rewards: pay,
        firstTutorial: wasTutorial,
      );
      if (!mounted) return;
      if (next == ResultChoice.next || wasTutorial) g.goNextAct();
      if (next == ResultChoice.backToMap) {
        _modalOpen = false;
        _startAct();
        await _openModes();
        return;
      }
    } else {
      g.runFailed();
      await showResultModal(context, t: t, g: g, result: r);
    }
    _modalOpen = false;
    if (mounted && g.s.tutorial != TutorialStep.levelUp) {
      _startAct();
      await _showDueUnlock();
    }
  }

  static const _relicIcon = {
    'greek': 'relic_ambrosia',
    'norse': 'relic_golden_apple',
    'egyptian': 'relic_scarab_amulet',
    'mesopotamian': 'relic_tablet_destinies',
  };

  Future<void> _onModeEnd(ModeRun mode, RunResult r) async {
    final p = g.s.modes;
    final ch = g.chapterDef(mode.chapter);
    final place = t('chapter.${ch.id}.short');
    if (mode.kind == ModeKind.infinite) {
      final pay = g.payInfiniteRun(p, mode.chapter, r);
      await showModeResultModal(
        context,
        t: t,
        title: t('modes.infinite_name', {'place': place}),
        win: pay.newBest,
        line: t('modes.infinite_best', {
          'n': p.infiniteBest[mode.chapter] ?? 0,
        }),
        sub: t('modes.waves', {'n': pay.waves}),
        rewards: [
          (icon: 'cur_offerings', n: pay.offerings, label: t('item.offerings')),
          (icon: 'cur_xp_scroll', n: pay.xpScrolls, label: t('item.xp_scroll')),
          (icon: 'cur_gold', n: pay.gold, label: t('item.gold')),
          (icon: 'cur_eternal_dust', n: pay.dust, label: t('item.dust')),
          (
            icon: sigilIcon(pay.myth),
            n: pay.sigils,
            label: t('item.sigil.${pay.myth}'),
          ),
          (
            icon: _relicIcon[ch.myth] ?? 'relic_ambrosia',
            n: pay.relics,
            label: t('item.relic.${ch.myth}'),
          ),
          (
            icon: 'cur_fate_thread',
            n: pay.fateThreads,
            label: t('item.fate_thread'),
          ),
        ],
      );
    } else {
      final id = mode.legendStageId!;
      final st = g.modeRewards.legendStage(id);
      final pay = g.payLegendRun(p, id, r);
      await showModeResultModal(
        context,
        t: t,
        title: t(pay != null ? 'result.victory' : 'result.defeat'),
        win: pay != null,
        line: t(st.nameKey),
        sub: pay == null
            ? null
            : t(pay.firstClear ? 'modes.first_clear' : 'modes.each_replay'),
        rewards: [
          if (pay != null) ...[
            (
              icon: 'cur_offerings',
              n: pay.offerings,
              label: t('item.offerings'),
            ),
            (icon: 'crest_${pay.line}', n: pay.crests, label: t('item.crest')),
            (
              icon: 'cur_fate_thread',
              n: pay.fateThreads,
              label: t('item.fate_thread'),
            ),
          ],
        ],
      );
    }
  }

  /// T7 done → T8: Auto-Next turns on with its tooltip and Act 2 starts.
  void onTutorialLevelUp() {
    if (g.s.tutorial != TutorialStep.levelUp) return;
    g.finishTutorial();
    showToast(context, t('ftue.auto.next'));
    setState(() => _autoHint = true);
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) setState(() => _autoHint = false);
    });
  }

  /// The living boss's HP share when the squad fell on the boss wave, for
  /// the wipe card's boss bar (mockup 11); null on other waves.
  static double? _bossHpLeft(BattleRunner r) {
    for (final e in r.sim.enemies) {
      if (e.isBossLike && e.alive) {
        return e.hp / r.sim.maxHpOf(e).clamp(1, 1 << 62);
      }
    }
    return null;
  }

  Future<void> _onWipe() async {
    _modalOpen = true;
    final r = runner!;
    final choice = await showWipeModal(
      context,
      t: t,
      g: g,
      canRevive: r.sim.result == null,
      bossHp: _bossHpLeft(r),
    );
    _modalOpen = false;
    if (!mounted) return;
    if (choice == ResultChoice.revive) {
      r.sim.revive();
    } else {
      r.sim.endRun();
    }
  }

  // ---------------------------------------------------------------- actions

  Future<void> _openSummon() async {
    runner?.paused = true;
    await Navigator.of(context).push(SlideUpRoute(const SummonScreen()));
    if (!mounted) return;
    runner?.paused = false;
    if (g.s.tutorial == TutorialStep.results) {
      g.advanceTutorial(TutorialStep.equipBest);
      await _openSquad();
    }
  }

  Future<void> _openSquad() async {
    runner?.paused = true;
    final fight = await Navigator.of(context).push<bool>(
      SlideUpRoute(SquadScreen(onTutorialLevelUp: onTutorialLevelUp)),
    );
    if (!mounted) return;
    runner?.paused = false;
    if (g.s.tutorial == TutorialStep.done && runner == null) {
      _startAct(); // T8: Act 2 starts by itself
      return;
    }
    if (g.s.tutorial.index <= TutorialStep.fight.index &&
        g.s.squad.isNotEmpty &&
        fight == true) {
      g.advanceTutorial(TutorialStep.battle);
      _startAct();
    } else if (fight == true || runner == null) {
      _startAct();
    }
  }

  Future<void> _openModes() async {
    runner?.paused = true;
    final pick = await Navigator.of(context)
        .push<Object?>(SlideUpRoute(const ModesScreen()));
    if (!mounted) return;
    runner?.paused = false;
    if (pick is ModeRun) {
      _startMode(pick);
    } else if (pick == true) {
      // Navigation map (ui-spec §4): Stage info → Helper picker → battle,
      // once helpers unlock. Closing the picker goes back to the map.
      if (_open('helper')) {
        runner?.paused = true;
        final go = await openHelperPicker(
          context,
          chapter: g.s.chapter,
          act: g.s.act,
        );
        if (!mounted) return;
        runner?.paused = false;
        if (go != true) return _openModes();
      }
      _startAct();
    }
  }

  /// Pause (ui-spec §3.3): the battle stops while the Pause modal and
  /// Settings are open.
  Future<void> _openPause() async {
    final r = runner;
    if (r == null || _modalOpen) return;
    _modalOpen = true;
    r.paused = true;
    final choice = await showPauseModal(context, t: t);
    if (!mounted) return;
    if (choice == PauseChoice.settings) {
      await Navigator.of(context)
          .push(SlideUpRoute(SettingsScreen(passActive: g.passActive)));
      if (!mounted) return;
    }
    _modalOpen = false;
    runner?.paused = false;
  }

  Future<void> _openBag({BagTab tab = BagTab.inventory}) =>
      _away(() => openBag(context, tab: tab));

  /// Runs [open] (a screen, panel or modal over Home) with the battle
  /// paused, and resumes it after.
  Future<void> _away(Future<void> Function() open) async {
    runner?.paused = true;
    await open();
    if (mounted) runner?.paused = false;
  }

  /// Whether [system] is open, or the owner's preview unlocks it.
  bool _open(String system) => PreviewAll.on || g.unlocked(system);

  /// The locked toast for [system] (ui-spec §3.2, §7; strings.md §3.2).
  void _lockedToast(String system) {
    final lv = g.unlockLevel(system);
    if (lv != null) {
      showToast(context, t('state.locked_level', {'n': lv}));
      return;
    }
    // Chapter-gated systems (Pets: reach Amduat, unlocks.json).
    final chapter = system == 'pets' ? 3 : 2;
    showToast(
      context,
      t('state.locked_toast', {
        'condition': t('unlock_cond.reach_chapter', {
          'place': t('chapter.$chapter.short'),
        }),
      }),
    );
  }

  Future<void> _openProfile() => _away(() => openProfile(context));
  Future<void> _openQuests() =>
      _away(() => openQuests(context, onGo: _questGo));
  Future<void> _openMail() => _away(() => openMail(context));
  Future<void> _openChat() => _away(() => openChat(context));
  Future<void> _openSocial() => _away(() => openSocial(context));
  Future<void> _openShop() => _away(() => openShop(context));
  Future<void> _openEvent() => _away(() => openEvent(context));
  Future<void> _openPass() =>
      _away(() => openPass(context, onQuests: _openQuests));
  Future<void> _openOffer() => _away(() => openNewcomerOffer(context));
  Future<void> _openHelper() => _away(() async {
    await openHelperPicker(context, chapter: g.s.chapter, act: g.s.act);
  });

  /// Quest Go (ui-spec §6.8 "jumps to the place").
  void _questGo(String event) {
    switch (questGoPlace(event)) {
      case QuestGoPlace.summon:
        _openSummon();
      case QuestGoPlace.squad:
        _openSquad();
      case QuestGoPlace.modes:
        _openModes();
      case QuestGoPlace.pets:
        _openBag(tab: BagTab.pets);
      case QuestGoPlace.social:
        _openSocial();
      case QuestGoPlace.offline:
        _checkOffline();
      case QuestGoPlace.battle:
        break; // the battle runs on Home
    }
  }

  /// The debug Screens list (PREVIEW_ALL, long-press Pause): every screen
  /// the build has, including those with no Home entry in the docs.
  Future<void> _openPreviewScreens() => _away(
    () => showPreviewScreens(
      context,
      entries: [
        (label: 'Profile', open: () => openProfile(context)),
        (label: 'Settings', open: () => _push(const SettingsScreen())),
        (label: 'Modes', open: _openModes),
        (label: 'Squad', open: _openSquad),
        (label: 'Summon', open: _openSummon),
        for (final tab in BagTab.values)
          (label: 'Bag: ${tab.name}', open: () => openBag(context, tab: tab)),
        (label: 'Quests', open: () => openQuests(context, onGo: _questGo)),
        (label: 'Mail', open: () => openMail(context)),
        (label: 'Chat', open: () => openChat(context)),
        for (var i = 0; i < 5; i++)
          (label: 'Social: tab $i', open: () => openSocial(context, tab: i)),
        for (final tab in ShopTab.values)
          (label: 'Shop: ${tab.name}', open: () => openShop(context, tab: tab)),
        (label: "Newcomer's Offer", open: () => openNewcomerOffer(context)),
        (
          label: 'Pass',
          open: () => openPass(context, onQuests: () => openQuests(context)),
        ),
        for (final tab in EventTab.values)
          (
            label: 'Event: ${tab.name}',
            open: () => openEvent(context, tab: tab),
          ),
        for (final tab in MarketTab.values)
          (
            label: 'Marketplace: ${tab.name}',
            open: () => openMarket(context, tab: tab),
          ),
        (
          label: 'Helper picker',
          open: () async {
            await openHelperPicker(context, chapter: g.s.chapter, act: g.s.act);
          },
        ),
        (
          label: 'Login rewards',
          open: () => showLoginRewards(context, t: t, content: g.content),
        ),
        (label: 'Account link', open: () => showAccountLink(context, t: t)),
        (
          label: 'Update required',
          open: () {
            final nav = Navigator.of(context);
            return showUpdateRequired(
              context,
              t: t,
              required: previewLatestVersion,
              onExit: nav.pop,
            );
          },
        ),
        (
          label: 'Update available',
          open: () async {
            await showUpdateAvailable(context, t: t);
          },
        ),
      ],
    ),
  );

  Future<void> _push(Widget screen) =>
      Navigator.of(context).push<void>(SlideUpRoute(screen));

  /// Unit tier of a squad actor, for haptics (null for enemies).
  int? _tierOf(String id) {
    final a = runner?.actor(id);
    if (a == null) return null;
    if (a.kind != ActorKind.unit && a.kind != ActorKind.helper) return null;
    return g.content.unitById[a.defId]?.tier;
  }

  void _tapUlt(Slot slot) {
    final r = runner;
    if (r == null) return;
    r.sim.tapUltimate(slot);
    if (_promptUlt) {
      _promptUlt = false;
      r.slow = 1;
    }
  }

  // ---------------------------------------------------------------- build

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: GameWidget(
              game: game..dpr = MediaQuery.devicePixelRatioOf(context),
            ),
          ),
          Positioned.fill(
            // The revised Q59 stage (owner 2026-12-15): 540 tall, 1200 wide
            // on 20:9, the mockup 01 layout at full size. Edge-anchored HUD
            // pins to the real edges, the medallion row stays centred, and
            // the battle shows between them (ui-spec §2.1).
            child: UiStage.tall(
              gridBuilder: (context, grid) {
                final r = runner;
                final w = grid.width;
                final u = grid.scale;
                return ListenableBuilder(
                  listenable: r ?? g,
                  builder: (_, _) => Stack(
                    children: [
                      if (r != null)
                        Positioned.fill(
                          key: const ValueKey('ult-overlay'),
                          child: UltOverlay(
                            runner: r,
                            game: game,
                            t: t,
                            width: w,
                            uiScale: u,
                            procs: _procs,
                          ),
                        ),
                      ..._hud(grid, r),
                    ],
                  ),
                );
              },
            ),
          ),
          Positioned.fill(
            child: IgnorePointer(
              ignoring: !_areaLoading,
              child: AnimatedOpacity(
                opacity: _areaLoading ? 1 : 0,
                duration: const Duration(milliseconds: 150),
                child: AreaLoading(label: t('common.loading')),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _hud(UiGrid grid, BattleRunner? r) {
    final w = grid.width;
    // Mockup 01 y of a bottom-band item → y on this grid: the mockup's own
    // y on phones (540 tall); taller grids (4:3 tablets, 720) anchor it to
    // the bottom edge.
    double bot(double y) => _bottomBand(grid, y);
    // Items the mockup places in the middle (the medallion row, Helper,
    // chest, Pythia's tap hint) keep their mockup x on the centred 960
    // layout; edge-anchored items measure from the real edges.
    final mid = grid.sideInset.roundToDouble();
    // Nav coins (ui-spec §3.2): 60 × 60 at y 104 / 190 / 276, plaques under.
    const navCoin = navCoinSize;
    double navTop(int i) => 104.0 + 86 * i;
    final s = g.s;
    final tut = s.tutorial;
    final ch = g.content.stages.chapters.firstWhere((c) => c.id == s.chapter);
    final mode = _mode;
    final endless = mode?.kind == ModeKind.infinite;
    final waves = mode == null
        ? g.currentStage().waves.length
        : mode.stage.waves.length;
    final wave = r == null
        ? 0
        : endless
        ? r.sim.waveIndex + 1
        : math.min(r.sim.waveIndex + 1, waves);
    final right = w; // right-anchored items measure from here
    final chest = _dueChest();
    final pv = PreviewAll.on;
    final menus = tut == TutorialStep.done || pv;
    final VoidCallback? summonTap =
        tut.index >= TutorialStep.x10.index || tut == TutorialStep.summon
        ? _openSummon
        : null;
    // ftue T5a: the first ready medallion in slot order is the target.
    int? target;
    if (_promptUlt && r != null) {
      for (final (i, slot) in _slots.indexed) {
        for (final p in r.sim.squadUnits) {
          if (p.slot == slot && p.alive && p.energy >= 10000) target ??= i;
        }
      }
    }
    return [
      // Player medallion and level (ui-spec §3.1).
      // Tap → Profile (ui-spec §3.1).
      Positioned(
        left: 12,
        top: 10,
        child: GestureDetector(
          key: const ValueKey('home-profile'),
          onTap: menus ? _openProfile : null,
          child: Kit(Kit.built('med_player'), width: 64, height: 64),
        ),
      ),
      Positioned(
        left: 16,
        top: 68,
        child: Framed(
          image: Kit.built('plq_lv_56x20'),
          width: 56,
          height: 20,
          child: _lvLabel(s.summonerLevel),
        ),
      ),
      // Squad Power; tap → Squad (ui-spec §3.1).
      Positioned(
        left: 84,
        top: 40,
        child: GestureDetector(
          key: const ValueKey('home-power'),
          onTap: tut.index >= TutorialStep.equipBest.index || pv
              ? _openSquad
              : null,
          child: Row(
            children: [
              const Kit('assets/icons/ui_squad.png', width: 16, height: 16),
              const SizedBox(width: 4),
              NumText(fmtNum(g.squadPower())),
            ],
          ),
        ),
      ),
      // Offer ribbon (ui-spec §3.1): only while a limited offer runs. The
      // Newcomer's Offer needs the shop server, so only the preview runs one.
      if (pv && _offerLeft() != null)
        Positioned(
          left: 84,
          top: 60,
          child: GestureDetector(
            key: const ValueKey('home-offer'),
            onTap: _openOffer,
            child: _OfferRibbon(t: t, left: _offerLeft()!),
          ),
        ),
      // Pediment banner, wave pop, boss pip and boss HP bar (ui-spec §3.1,
      // §3.5).
      Positioned(
        key: const ValueKey('wave-banner'),
        left: ((w - WaveBanner.width) / 2).roundToDouble(),
        top: 2,
        child: WaveBanner(
          runner: r,
          t: t,
          title: mode == null
              ? t('home.wave_place', {
                  'place': t('chapter.${ch.id}.short'),
                  'act': s.act,
                })
              : endless
              ? t('home.wave_infinite', {
                  'place': t('chapter.${mode.chapter}.short'),
                  'wave': wave,
                })
              : t(g.modeRewards.legendStage(mode.legendStageId!).nameKey),
          wave: wave,
          waves: waves,
          endless: endless,
        ),
      ),
      // Currency tablet (Offerings, Gold, Ichor).
      Positioned(
        left: right - 292, // x 668 on the 960 grid

        top: 8,
        child: SizedBox(
          width: 282,
          height: 32,
          child: Stack(
            children: [
              Positioned.fill(child: Kit(Kit.built('tablet_282x32'))),
              Positioned.fill(
                // Mockup 01: one centred row, icon and number 6 apart,
                // 16 between currencies.
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _cur('cur_offerings', s.offerings),
                    const SizedBox(width: 16),
                    _cur('cur_gold', s.gold),
                    const SizedBox(width: 16),
                    _cur('cur_ichor', 0),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      // Shortcut coins (ui-spec §3.1): y 48, 40 × 40, 6 apart, x 726–910;
      // each appears once unlocked. Mail appears with the first message
      // (ftue §4), which needs the mail server, so only the preview has it.
      for (final (i, (id, show, onTap)) in [
        ('events', _open('events'), _openEvent),
        ('mail', pv, _openMail),
        ('pass', _open('pass'), _openPass),
        ('quests', _open('daily_quests'), _openQuests),
        ('shop', _open('shop'), _openShop),
      ].indexed)
        if (show && menus)
          Positioned(
            left: right - 234 + 46.0 * i,
            top: 48,
            child: GestureDetector(
              key: ValueKey('home-coin-$id'),
              onTap: onTap,
              child: Semantics(
                button: true,
                label: t('home.coin.$id'),
                child: Kit(Kit.built('top_$id'), width: 40, height: 40),
              ),
            ),
          ),
      // Right column nav coins (ui-spec §3.2): x 884 from the right edge,
      // y 104, 190, 276. Drawn bottom first, so each plaque stays on top of
      // the rim of the coin below it.
      Positioned(
        left: right - 79,
        top: navTop(2),
        child: NavCoin(
          image: Kit.built('nav_bag'),
          label: t('home.nav.bag'),
          size: navCoin,
          onTap: menus ? _openBag : null,
        ),
      ),
      Positioned(
        left: right - 79,
        top: navTop(1),
        child: Pulse(
          on: tut == TutorialStep.equipBest || tut == TutorialStep.levelUp,
          child: NavCoin(
            image: Kit.built('nav_squad'),
            label: t('home.nav.squad'),
            size: navCoin,
            onTap: tut.index >= TutorialStep.equipBest.index || pv
                ? _openSquad
                : null,
          ),
        ),
      ),
      Positioned(
        left: right - 79,
        top: navTop(0),
        child: NavCoin(
          key: const ValueKey('home-nav-modes'),
          image: Kit.built('nav_modes'),
          label: t('home.nav.modes'),
          size: navCoin,
          onTap: menus ? _openModes : null,
        ),
      ),
      // Left column battle controls (ui-spec §3.3).
      if (r != null) ...[
        Positioned(
          left: 14,
          top: 118,
          child: GestureDetector(
            key: const ValueKey('home-pause'),
            onTap: _openPause,
            // The owner's debug Screens list (PREVIEW_ALL builds only).
            onLongPress: PreviewAll.available ? _openPreviewScreens : null,
            child: Semantics(
              button: true,
              label: t('home.ctl.pause'),
              child: Framed(
                image: Kit.built('ctl_pause'),
                width: 42,
                height: 42,
                child: const _PauseGlyph(),
              ),
            ),
          ),
        ),
        Positioned(
          left: 14,
          top: 168,
          child: GestureDetector(
            onTap: () {
              AudioService.instance.ui.speedToggle();
              g.cycleSpeed();
              r.speed = g.s.speed;
              if (_promptSpeed) setState(() => _promptSpeed = false);
            },
            // ftue T5b: pointer on the speed button.
            child: Pulse(
              on: _promptSpeed,
              child: Framed(
                image: Kit.built('ctl_speed'),
                width: 42,
                height: 42,
                child: NumText(t('home.ctl.speed', {'speed': g.s.speed})),
              ),
            ),
          ),
        ),
        Positioned(
          left: 14,
          top: 218,
          child: GestureDetector(
            onTap: () {
              g.setAutoNext(!g.s.autoNext);
            },
            child: DecoratedBox(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: g.s.autoNext
                    ? const [BoxShadow(color: gold, blurRadius: 8)]
                    : null,
              ),
              child: Framed(
                image: Kit.built('ctl_auto'),
                width: 42,
                height: 42,
                child: PixText(t('home.ctl.auto'), size: 11),
              ),
            ),
          ),
        ),
      ],
      // Social coin (ui-spec §3.3): x 6, y 276, 60 × 60 + plaque. Locked:
      // the lock and, on tap, the unlock toast (§3.2, §7).
      if (menus)
        Positioned(
          left: 3,
          top: 276,
          child: Stack(
            children: [
              NavCoin(
                key: const ValueKey('home-social'),
                image: Kit.built('nav_social'),
                label: t('home.nav.social'),
                size: navCoin,
                onTap: _open('social')
                    ? _openSocial
                    : () => _lockedToast('social'),
              ),
              if (!_open('social'))
                Positioned(
                  key: const ValueKey('home-social-lock'),
                  left: 25,
                  // On the coin's centre (22 on the 60 coin).
                  top: (navCoin / 2 - 8).roundToDouble(),
                  child: const IgnorePointer(child: PixLock(size: 16)),
                ),
            ],
          ),
        ),
      // Chat coin (ui-spec §3.4): shown once chat unlocks.
      if (menus && _open('chat'))
        Positioned(
          left: 12,
          top: bot(474),
          child: GestureDetector(
            key: const ValueKey('home-chat'),
            onTap: _openChat,
            child: Kit(Kit.built('btm_chat'), width: 48, height: 48),
          ),
        ),
      // Pet coin; tap → pet info in Bag › Pets (ui-spec §3.4, §4).
      Positioned(
        left: 84,
        top: bot(458),
        child: GestureDetector(
          key: const ValueKey('home-pet'),
          onTap: !menus
              ? null
              : _open('pets')
              ? () => _openBag(tab: BagTab.pets)
              : () => _lockedToast('pets'),
          child: Kit(Kit.built('btm_pet'), width: 46, height: 46),
        ),
      ),
      Positioned(
        left: 79,
        top: bot(506),
        child: Framed(
          image: Kit.built('plq_56x18'),
          width: 56,
          height: 18,
          // Mockup 01: grey n5 at 10, no outline.
          child: PixText(
            t('home.pet.none'),
            size: 10,
            color: _n5,
            outline: false,
          ),
        ),
      ),
      // Ultimate medallions (ui-spec §3.4).
      for (final (i, slot) in _slots.indexed)
        Positioned(
          left: mid + 149.0 + 100 * i,
          top: bot(431 - tabRoom),
          child: _medallion(slot, r),
        ),
      // Helper medallion (ui-spec §3.4): hidden with no helper; borrowing
      // needs the social server, so only the preview shows one. Tap → the
      // helper's info (the Helper picker).
      if (pv) ...[
        Positioned(
          left: mid + 566,
          top: bot(438),
          child: GestureDetector(
            key: const ValueKey('home-helper'),
            onTap: _openHelper,
            child: Kit(Kit.built('med_helper'), width: 64, height: 64),
          ),
        ),
        Positioned(
          left: mid + 561,
          top: bot(506),
          child: GestureDetector(
            onTap: _openHelper,
            child: Framed(
              image: Kit.built('plq_74x18'),
              width: 74,
              height: 18,
              child: PixText(
                t('home.helper'),
                size: 10,
                color: _n5,
                outline: false,
              ),
            ),
          ),
        ),
      ],
      // Offline chest (ui-spec §3.4): at (672, 450) on the centred layout
      // (the spec marks it neither left- nor right-anchored), the 52 px art
      // at 1:1 as mockup 01 draws it (the spec's 48 would scale it), with
      // the time stored on a 66 × 20 plaque at (665, 504); tap → Offline
      // rewards.
      if (chest != null && !_modalOpen) ...[
        Positioned(
          left: mid + 672,
          top: bot(450),
          child: GestureDetector(
            key: const ValueKey('home-chest'),
            onTap: _checkOffline,
            child: Kit(Kit.built('btm_chest'), width: 52, height: 52),
          ),
        ),
        Positioned(
          left: mid + 665,
          top: bot(504),
          child: GestureDetector(
            onTap: _checkOffline,
            child: Framed(
              image: Kit.built('plq_66x20'),
              width: 66,
              height: 20,
              child: _n8(
                t('home.chest_timer', {
                  'time': fmtAway(chest.away),
                }).toUpperCase(),
              ),
            ),
          ),
        ),
      ],
      // Warm glow behind the Summon medallion (ui-spec §3.4; mockup 01:
      // 144 × 144 at (800, 380), CSS `radial-gradient(circle, …, … 68%)`,
      // whose 100% is the box's corner, 0.7071 of its side).
      Positioned(
        left: right - 160,
        top: bot(380),
        child: const IgnorePointer(
          child: SizedBox(
            key: ValueKey('summon-glow'),
            width: 144,
            height: 144,
            child: DecoratedBox(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  radius: 0.7071,
                  colors: [Color(0x8CFFD678), Color(0x00FF9A3C)],
                  stops: [0, 0.68],
                ),
              ),
            ),
          ),
        ),
      ),
      // Summon button.
      Positioned(
        left: right - 38 - 100,
        top: bot(402),
        child: Pulse(
          on: tut == TutorialStep.x10,
          child: GestureDetector(
            onTap: summonTap,
            child: SizedBox(
              width: 100,
              height: 100,
              child: Kit(Kit.built('summon_btn')),
            ),
          ),
        ),
      ),
      // Summons affordable (mockup 01: a 40 × 18 red badge with a 2 px ink
      // edge at (900, 404), hanging past the medallion's right edge).
      if (s.offerings >= g.summonPrice)
        Positioned(
          left: right - 60,
          top: bot(404),
          child: GestureDetector(
            onTap: summonTap,
            child: Container(
              key: const ValueKey('summon-badge'),
              width: summonBadge.width,
              height: summonBadge.height,
              decoration: BoxDecoration(
                color: _f2,
                border: Border.all(color: ink, width: 2),
              ),
              alignment: Alignment.center,
              child: _n8('x${fmtNum(s.offerings ~/ g.summonPrice)}'),
            ),
          ),
        ),
      Positioned(
        left: right - 32 - 112,
        top: bot(508),
        // The plaque opens Summon too, like the medallion above it.
        child: GestureDetector(
          onTap: summonTap,
          child: Framed(
            image: Kit.built('plq_summon_112x26'),
            width: 112,
            height: 26,
            // Q65 (owner 2026-12-15): cream with the 1 px ink outline on the
            // wooden plaque, not the mockup's ink.
            child: Text(
              t('home.nav.summon').toUpperCase(),
              textHeightBehavior: _even,
              style: const TextStyle(
                fontFamily: 'PixelifySans',
                fontWeight: FontWeight.w700,
                fontSize: summonLabelSize,
                height: 1,
                letterSpacing: 0.5,
                color: cream,
                shadows: [
                  Shadow(color: ink, offset: Offset(1, 0)),
                  Shadow(color: ink, offset: Offset(-1, 0)),
                  Shadow(color: ink, offset: Offset(0, 1)),
                  Shadow(color: ink, offset: Offset(0, -1)),
                ],
              ),
            ),
          ),
        ),
      ),
      // Pythia hints (ftue §3).
      // Hidden while a modal (result, pause, offline) covers Home.
      if (!_modalOpen) ...[
        if (tut == TutorialStep.x10 || tut == TutorialStep.summon)
          Positioned(
            left: right - 340 - 150,
            top: bot(330),
            child: HintBubble(
              text: t('ftue.summon.open'),
              name: t('ftue.pythia.name'),
            ),
          ),
        if (tut == TutorialStep.equipBest || tut == TutorialStep.fight)
          Positioned(
            left: right - 340 - 100,
            top: 200,
            child: HintBubble(
              text: t('ftue.squad.equip_best'),
              name: t('ftue.pythia.name'),
            ),
          ),
        if (_promptSpeed)
          Positioned(
            left: _hintClearOfControls,
            top: 160,
            child: HintBubble(
              text: t('ftue.battle.speed'),
              name: t('ftue.pythia.name'),
            ),
          ),
        if (tut == TutorialStep.levelUp)
          Positioned(
            left: right - 340 - 100,
            top: 200,
            child: HintBubble(
              text: t('ftue.level.up'),
              name: t('ftue.pythia.name'),
            ),
          ),
        if (_autoHint)
          Positioned(
            left: _hintClearOfControls,
            top: 214,
            child: HintBubble(
              text: t('hint.auto_toggles'),
              name: t('ftue.pythia.name'),
            ),
          ),
        if (_promptUlt && target != null) ...[
          // Mockup 02 / ui-spec §5.8: everything but the target dimmed, only
          // the target takes taps; a gold ring round it.
          Positioned.fill(
            child: CustomPaint(
              key: const ValueKey('ult-spotlight'),
              painter: SpotlightPainter(_medCentre(target, grid)),
            ),
          ),
          Positioned(
            left: _medCentre(target, grid).dx - spotRing / 2,
            top: _medCentre(target, grid).dy - spotRing / 2,
            child: IgnorePointer(
              child: SizedBox(
                key: const ValueKey('ult-ring'),
                width: spotRing,
                height: spotRing,
                child: CustomPaint(painter: SpotRingPainter()),
              ),
            ),
          ),
        ],
        if (_promptUlt) ...[
          // The 0.3x badge right of the pediment (mockup 02: (644, 56)).
          Positioned(
            left: mid + 644,
            top: 56,
            child: Container(
              key: const ValueKey('slow-badge'),
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: ink,
                border: Border.all(color: goldDone, width: 2),
              ),
              child: NumText(t('ftue.speed.badge'), size: 14, color: gold),
            ),
          ),
        ],
        if (_promptUlt)
          // Mockup 02: bubble at (314, 300), Pythia and her plaque left of it.
          Positioned(
            left: mid + 314,
            top: bot(300),
            child: HintBubble(
              text: t('ftue.battle.tap_ult'),
              name: t('ftue.pythia.name'),
            ),
          ),
      ],
      if (r != null && r.paused)
        Positioned(
          left: 0,
          right: 0,
          top: (250 + (grid.height - 540) / 2).roundToDouble(),
          child: Center(child: PixText(t('home.paused'), size: 24)),
        ),
    ];
  }

  static const _slots = [Slot.fl, Slot.fr, Slot.bl, Slot.br];

  /// Time left on the running limited offer, or null when none runs.
  Duration? _offerLeft() {
    final p = ShopPreview(g.content);
    return p.newcomerActive ? p.newcomerLeft : null;
  }

  /// Centre of the 72 px medallion in card [i] (x 159 + 100 i, y 431 on
  /// the 540 grid; the bottom band keeps to the bottom edge).
  static Offset _medCentre(int i, UiGrid grid) => Offset(
    grid.sideInset.roundToDouble() + 149.0 + 100 * i + 46,
    _bottomBand(grid, 431 + 36),
  );

  /// A mockup y (540 grid) of a bottom-band item on [grid]: it keeps its
  /// distance from the bottom edge (540 on phones, 720 on 4:3 tablets).
  static double _bottomBand(UiGrid grid, double y) =>
      y + grid.height - UiStage.gridH;

  /// Mockup 01 `.n8`: Silkscreen Bold 8, white, no outline.
  static Widget _n8(String text, {Color color = cream}) => Text(
    text,
    textHeightBehavior: _even,
    style: TextStyle(
      fontFamily: 'Silkscreen',
      fontWeight: FontWeight.w700,
      fontSize: 8,
      height: 1,
      color: color,
    ),
  );

  /// "LV 23" (mockup 01): a small gold "LV" and the outlined number,
  /// 4 apart, split from `home.player.lv` at its placeholder.
  Widget _lvLabel(int level) {
    const mark = '\u0000';
    final parts = t('home.player.lv', {'level': mark}).split(mark);
    final before = parts.first.trim();
    final after = parts.length > 1 ? parts[1].trim() : '';
    return Row(
      key: const ValueKey('lv-label'),
      mainAxisSize: MainAxisSize.min,
      children: [
        if (before.isNotEmpty) ...[
          _n8(before.toUpperCase(), color: gold),
          const SizedBox(width: 4),
        ],
        NumText('$level'),
        if (after.isNotEmpty) ...[
          const SizedBox(width: 4),
          _n8(after.toUpperCase(), color: gold),
        ],
      ],
    );
  }

  Widget _cur(String icon, int v) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      RewardTarget(
        icon: icon,
        child: Kit('assets/icons/$icon.png', width: 16, height: 16),
      ),
      const SizedBox(width: 6),
      NumText(fmtNum(v)),
    ],
  );

  Widget _medallion(Slot slot, BattleRunner? r) {
    final iid = g.s.squad[slot];
    final owned = iid == null ? null : g.s.unitByIid(iid);
    Actor? a;
    if (r != null) {
      for (final p in r.sim.squadUnits) {
        if (p.slot == slot) a = p;
      }
    }
    return UltMedallion(
      unitId: owned?.unitId,
      shiny: owned?.shiny ?? false,
      label: owned == null
          ? t('squad.slot.empty')
          : unitShortName(t, owned.unitId),
      level: owned == null ? null : '${owned.level}',
      energy: a == null ? 0 : a.energy / 10000,
      hp: a == null || r == null ? 1 : a.hp / math.max(1, r.sim.maxHpOf(a)),
      dead: a != null && !a.alive,
      tapLabel: t('home.tap_ult'),
      highlight: _promptUlt && a != null && a.energy >= 10000,
      onTap: () => _tapUlt(slot),
    );
  }
}

/// The red offer ribbon (ui-spec §3.1, mockup 01 `.ribbon3` at (84, 60)):
/// 20 tall, a notched right end, 2 px ink edge, red bands; star, "New
/// offer" (12) and the countdown (Silkscreen 16, light gold), 6 apart.
class _OfferRibbon extends StatelessWidget {
  const _OfferRibbon({required this.t, required this.left});
  final Strings t;
  final Duration left;

  @override
  Widget build(BuildContext context) {
    const mark = '\u0000';
    final parts = t('home.offer_ribbon', {'time': mark}).split(mark);
    final before = parts.first.trim();
    final after = parts.length > 1 ? parts[1].trim() : '';
    return ClipPath(
      clipper: _NotchClipper(),
      child: Container(
        height: 20,
        padding: const EdgeInsets.only(left: 8, right: 15),
        decoration: BoxDecoration(
          border: Border.all(color: ink, width: 2),
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [_f2, _f2, _r3, _r3, _r4, _r4],
            stops: [0, 0.3, 0.3, 0.8, 0.8, 1],
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Kit(Kit.built('star_on'), width: 9, height: 9),
            const SizedBox(width: 6),
            if (before.isNotEmpty) ...[
              PixText(before, size: 12),
              const SizedBox(width: 6),
            ],
            NumText(fmtTimer(left), color: _g4),
            if (after.isNotEmpty) ...[
              const SizedBox(width: 6),
              PixText(after, size: 12),
            ],
          ],
        ),
      ),
    );
  }
}

const _r3 = Color(0xFFA3261E);
const _r4 = Color(0xFF5C1414);

/// `clip-path: polygon(0 0, 100% 0, calc(100% - 8px) 50%, 100% 100%, 0 100%)`.
class _NotchClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) => Path()
    ..moveTo(0, 0)
    ..lineTo(size.width, 0)
    ..lineTo(size.width - 8, size.height / 2)
    ..lineTo(size.width, size.height)
    ..lineTo(0, size.height)
    ..close();

  @override
  bool shouldReclip(_NotchClipper old) => false;
}

/// The pause glyph on the Pause coin (mockup 01: two white bars with an
/// ink outline, sized like the 16 px numbers).
class _PauseGlyph extends StatelessWidget {
  const _PauseGlyph();

  @override
  Widget build(BuildContext context) {
    Widget bar() => Container(
      width: 6,
      height: 14,
      decoration: BoxDecoration(
        color: cream,
        border: Border.all(color: ink),
      ),
    );
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [bar(), const SizedBox(width: 2), bar()],
    );
  }
}

/// Wave-transition timing for the pediment (ui-spec §3.5): "WAVE n" pops for
/// 400 ms when the wave changes; on a boss wave the boss pip pulses red. Time
/// is the runner's battle-speed clock ([BattleRunner.viewMs]), so at 2x and
/// 3x the pop runs that much faster (GDD §4.8 "Speed"). Presentation only.
class WaveFx {
  /// "WAVE 8" pops on the pediment for 400 ms (ui-spec §3.5).
  static const popMs = 400.0;

  /// One red pulse of the boss pip.
  static const pulseMs = 600.0;

  /// The wave label grows by up to 4 whole font units at the top of the pop.
  static const popGrow = 4.0;

  /// Reduce flashing: flashes at 30% strength (ui-spec §9).
  static const reducedFlash = 0.3;

  Object? _run;
  int? _wave;
  double _popAt = double.negativeInfinity;
  double? _bossAt;

  /// Called each frame with the run, its wave, whether a boss stands in it
  /// and the clock. A new run or a new wave starts the pop.
  void observe(Object run, int wave, bool boss, double nowMs) {
    if (!identical(run, _run) || wave != _wave) {
      _run = run;
      _wave = wave;
      _popAt = nowMs;
      _bossAt = boss ? nowMs : null;
    } else if (boss) {
      _bossAt ??= nowMs;
    } else {
      _bossAt = null;
    }
  }

  /// Progress through the pop (0..1), or null outside it.
  double? popT(double nowMs) {
    final a = nowMs - _popAt;
    return a >= 0 && a < popMs ? a / popMs : null;
  }

  bool get bossWave => _bossAt != null;

  /// The boss pip's pulse (0..1, starting dark), or null off boss waves.
  double? bossPulse(double nowMs) {
    final at = _bossAt;
    if (at == null) return null;
    return 0.5 - 0.5 * math.cos(2 * math.pi * (nowMs - at) / pulseMs);
  }
}

/// The Home nav coins' size (ui-spec §3.2, mockup 01): 60 × 60 on every
/// phone; the tall stage draws the 60 px art 1:1 at ×2 physical.
const navCoinSize = 60.0;

/// The pediment banner (ui-spec §3.1, mockup 01): the place in the gable,
/// "WAVE 7/15" and the wave pips between the key bands, the 400 ms wave pop,
/// the pulsing boss pip, and on boss waves the boss HP bar under the banner.
class WaveBanner extends StatefulWidget {
  const WaveBanner({
    super.key,
    required this.runner,
    required this.t,
    required this.title,
    required this.wave,
    required this.waves,
    required this.endless,
  });

  final BattleRunner? runner;
  final Strings t;
  final String title;
  final int wave;
  final int waves;
  final bool endless;

  /// The pediment art (mockup 01: 309 × 96 at (326, 2)).
  static const width = 309.0;
  static const height = 96.0;

  /// Boss HP bar under the banner: 300 × 10 (ui-spec §3.1), with the boss
  /// name in red under it.
  static const barW = 300.0;
  static const barH = 10.0;
  static const barLeft = 4.0; // (309 − 300) / 2, on a whole pixel
  static const barTop = height;
  static const nameTop = barTop + barH + 2;

  /// The boss standing in the runner's current wave and its HP share
  /// (0 once it falls), or null when the wave has no boss.
  static ({String id, double hp})? bossOf(BattleRunner r) {
    for (final e in r.sim.enemies) {
      if (e.isBossLike) {
        final hp = e.alive ? e.hp / math.max(1, r.sim.maxHpOf(e)) : 0.0;
        return (id: e.defId, hp: hp.clamp(0.0, 1.0));
      }
    }
    return null;
  }

  @override
  State<WaveBanner> createState() => _WaveBannerState();
}

class _WaveBannerState extends State<WaveBanner> {
  final _fx = WaveFx();

  @override
  Widget build(BuildContext context) {
    final r = widget.runner;
    final t = widget.t;
    final boss = r == null ? null : WaveBanner.bossOf(r);
    final now = r?.viewMs ?? 0;
    if (r != null) _fx.observe(r, widget.wave, boss != null, now);
    final k = DisplaySettings.instance.value.reduceFlashing
        ? WaveFx.reducedFlash
        : 1.0;
    final pop = r == null ? null : _fx.popT(now);
    final pulse = r == null ? null : _fx.bossPulse(now);
    final flash = pop == null ? 0.0 : (1 - pop) * k;
    final bossName = boss == null
        ? null
        : t('home.boss_hp', {
            'boss': t(r!.content.bossById[boss.id]?.nameKey ?? ''),
          });
    return SizedBox(
      width: WaveBanner.width,
      height: WaveBanner.height,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(child: Kit(Kit.built('pediment'))),
          // Mockup 01 source: the title fills the gable (rows 14–28).
          // Infinite has no wave line, so the title flashes instead.
          Positioned(
            left: 0,
            right: 0,
            top: 14,
            height: 14,
            child: Center(
              child: PixText(
                widget.title,
                size: 11,
                color: widget.endless
                    ? Color.lerp(textLight, cream, flash)!
                    : textLight,
              ),
            ),
          ),
          // Wave count and pips: a 236 × 31 column between the key bands
          // (x +36, y +48), 3 px apart.
          if (r != null && !widget.endless)
            Positioned(
              left: 36,
              top: 48,
              width: 236,
              height: 31,
              // The pop grows the label past the 31 px column for 400 ms;
              // the column stays centred and nothing below moves.
              child: OverflowBox(
                maxHeight: double.infinity,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    NumText(
                      key: ValueKey(pop == null ? 'wave-label' : 'wave-pop'),
                      t('home.wave', {
                        'wave': widget.wave,
                        'total': widget.waves,
                      }),
                      // Whole font units only, so the pop stays on the grid.
                      size:
                          14 +
                          (pop == null
                              ? 0
                              : (WaveFx.popGrow * math.sin(math.pi * pop))
                                    .roundToDouble()),
                      color: Color.lerp(gold, cream, flash)!,
                    ),
                    const SizedBox(height: 3),
                    _pips(widget.wave, widget.waves, pulse, k),
                  ],
                ),
              ),
            ),
          if (boss != null) ...[
            Positioned(
              left: WaveBanner.barLeft,
              top: WaveBanner.barTop,
              child: Container(
                key: const ValueKey('boss-bar'),
                width: WaveBanner.barW,
                height: WaveBanner.barH,
                decoration: BoxDecoration(
                  color: ink,
                  border: Border.all(color: goldDone),
                ),
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  key: const ValueKey('boss-bar-fill'),
                  widthFactor: boss.hp,
                  heightFactor: 1,
                  child: const ColoredBox(color: _f2),
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              top: WaveBanner.nameTop,
              child: Center(
                child: PixText(
                  bossName!,
                  key: const ValueKey('boss-name'),
                  size: 11,
                  color: _f2,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  /// Wave pips (mockup `.pips.sm`): 7 px diamonds with an ink edge, 3 px
  /// apart; cleared gold, current white with a glow, boss pip 9 px red. On
  /// a boss wave the current pip is the boss pip and pulses red ([pulse]).
  Widget _pips(int wave, int total, double? pulse, double k) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      for (var i = 1; i <= total; i++) ...[
        if (i > 1) const SizedBox(width: 3),
        if (pulse != null && i == wave)
          _pip(
            key: const ValueKey('boss-pip'),
            size: 9,
            color: Color.lerp(flame1, _f2, pulse * k)!,
            glow: BoxShadow(
              color: _f2.withValues(alpha: pulse * k),
              blurRadius: 6,
              spreadRadius: 2,
            ),
          )
        else
          _pip(
            size: i == total ? 9 : 7,
            color: i == total
                ? flame1
                : i < wave
                ? goldDone
                : i == wave
                ? Colors.white
                : navy2,
            glow: i == wave && i != total
                ? const BoxShadow(color: gold, blurRadius: 4, spreadRadius: 2)
                : null,
          ),
      ],
    ],
  );

  static Widget _pip({
    Key? key,
    required double size,
    required Color color,
    BoxShadow? glow,
  }) => Transform.rotate(
    angle: math.pi / 4,
    child: Container(
      key: key,
      width: size,
      height: size,
      decoration: BoxDecoration(
        border: Border.all(color: ink),
        color: color,
        boxShadow: glow == null ? null : [glow],
      ),
    ),
  );
}

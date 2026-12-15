import 'dart:math' as math;

import 'package:flame/game.dart' show GameWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';
import 'package:pl_sim/pl_sim.dart';

import '../app.dart';
import '../audio/audio_service.dart';
import '../audio/battle_sfx.dart';
import '../battle/battle_game.dart';
import '../battle/battle_runner.dart';
import '../battle/vfx.dart';
import '../core/battle_haptics.dart';
import '../core/boot.dart';
import '../state/game.dart';
import 'comic_screen.dart';
import 'home_screen.dart';
import 'kit.dart';
import 'medallion.dart';
import 'ult_overlay.dart';

/// The cold open (ftue T2–T2b): Zeus, Thor, Ra and Ishtar fight two waves of
/// Chaos Spawn in the Apsû arena and can't lose. In wave 2, when Zeus's
/// Energy is full, the battle slows to 0.3x and waits for a tap on his
/// medallion. When the waves are cleared, Tiamat rises (the `tiamat_rise`
/// timeline in stages.json), then the prologue panels play (T2c).
/// Everything comes from `stages.tutorial.cold_open`.
class ColdOpenScreen extends ConsumerStatefulWidget {
  const ColdOpenScreen({super.key});

  @override
  ConsumerState<ColdOpenScreen> createState() => _ColdOpenScreenState();
}

/// Squad snapshot for the cold open from its data (level, Ascension, units).
SquadSnapshot coldOpenSquad(Content c) {
  final sq = c.stages.tutorial.coldOpen.squad;
  return SquadBuilder(c).build({
    for (final e in sq.units.entries)
      Slot.values.byName(e.key): UnitBuild(
        e.value,
        level: sq.level,
        ascension: sq.ascension,
        shiny: sq.shiny,
      ),
  });
}

/// Where the cold-open timeline is at [t] seconds after the waves end.
class RiseState {
  const RiseState({
    this.dim = 0,
    this.shakePx = 0,
    this.bossRise,
    this.flash = 0,
    this.done = false,
  });

  /// Screen dim, 0–1.
  final double dim;

  /// Shake amplitude in UI px (0 = still).
  final double shakePx;

  /// Boss rise progress 0–1, or null before it starts.
  final double? bossRise;

  /// White flash opacity, 0–1.
  final double flash;

  /// The `go` step has been reached.
  final bool done;

  /// Evaluates the `tiamat_rise` steps at time [t].
  static RiseState at(List<Map<String, dynamic>> steps, double t) {
    var dim = 0.0;
    var shake = 0.0;
    double? rise;
    var flash = 0.0;
    var done = false;
    for (final s in steps) {
      final t0 = (s['t'] as num).toDouble();
      if (t < t0) continue;
      final dur = ((s['s'] as num?) ?? 0).toDouble();
      final k = dur <= 0 ? 1.0 : ((t - t0) / dur).clamp(0.0, 1.0);
      switch (s['do']) {
        case 'dim':
          dim = (s['to'] as num).toDouble() * k;
        case 'shake':
          if (k < 1) shake = (s['px'] as num).toDouble();
        case 'boss_rise':
          rise = k;
        case 'flash':
          // Full white, then fading over its duration.
          flash = 1 - k;
        case 'go':
          done = true;
      }
    }
    return RiseState(
      dim: dim,
      shakePx: shake,
      bossRise: rise,
      flash: flash,
      done: done,
    );
  }
}

class _ColdOpenScreenState extends ConsumerState<ColdOpenScreen>
    with SingleTickerProviderStateMixin {
  late final GameModel g = ref.read(gameProvider);
  late final Strings t = ref.read(stringsProvider);
  late final ColdOpen co = g.content.stages.tutorial.coldOpen;
  late final BattleGame game = BattleGame(background: co.bg);
  late final BattleRunner runner;
  late final Ticker _ticker = createTicker(_tick);

  /// Rebuilds the HUD when the runner changes, but never in the middle of a
  /// build (the game can tick while the route rebuilds).
  final _SafeNotifier _hud = _SafeNotifier();

  bool _prompt = false;
  bool _prompted = false;

  /// Seconds since the waves ended (null while fighting).
  double? _riseT;
  Duration _riseStart = Duration.zero;
  final Set<int> _firedVfx = {};
  Offset _bossFeet = const Offset(480, 250);
  bool _left = false;

  @override
  void initState() {
    super.initState();
    final stage = StageSpec.coldOpen(g.content);
    runner = BattleRunner(
      content: g.content,
      squad: coldOpenSquad(g.content),
      stage: stage,
      seed: battleSeed('local', 'tutorial', stage.id, 0),
      auto: co.rules.autoUlt,
      label: t.call,
    )..speed = co.rules.speedLocked.toInt();
    runner.onEvents = _onEvents;
    _battleSfx = AudioService.instance.battle(runner);
    runner.addListener(_onRunner);
    runner.addListener(_hud.ping);
    // Attach after the first frame: the game's first update notifies the
    // runner's listeners, which must not happen while the tree builds.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) game.runner = runner;
    });
    game.vfxLib.warm({...runner.warmList(), _floodVfx});
  }

  String get _floodVfx =>
      co.tiamatRise.firstWhere(
            (s) => s['do'] == 'vfx',
            orElse: () => const {},
          )['id']
          as String? ??
      '';

  @override
  void dispose() {
    _ticker.dispose();
    runner.dispose();
    _hud.dispose();
    super.dispose();
  }

  Actor? get _zeus {
    for (final a in runner.sim.squadUnits) {
      if (a.defId == co.rules.manualUltOnly) return a;
    }
    return null;
  }

  BattleSfx? _battleSfx;

  void _onEvents(List<SimEvent> ev) {
    _battleSfx?.onEvents(ev);
    playBattleHaptics(
      runner.content,
      ev,
      (id) => runner.content.unitById[runner.actor(id)?.defId]?.tier,
      speed: runner.speed.round(),
    );
    // T2a: in the prompt's wave, a full Zeus slows the battle and waits.
    final p = co.ultPrompt;
    if (!_prompted && runner.sim.waveIndex + 1 >= p.inWave) {
      final z = _zeus;
      if (z != null && z.energy >= 10000) {
        _prompted = true;
        _prompt = true; // the runner's notify rebuilds the HUD
        runner.slow = p.slowTo.toDouble();
      }
    }
    for (final a in runner.sim.enemies) {
      _bossFeet = Offset(a.x.toDouble(), a.y.toDouble());
    }
  }

  void _onRunner() {
    if (_riseT == null && runner.sim.result != null) {
      // T2b: the waves are clear; Tiamat rises.
      _riseT = 0;
      _ticker.start();
    }
  }

  void _tick(Duration d) {
    if (_riseStart == Duration.zero) _riseStart = d;
    final tt = (d - _riseStart).inMicroseconds / 1e6;
    for (final (i, s) in co.tiamatRise.indexed) {
      if (s['do'] == 'vfx' && tt >= (s['t'] as num) && _firedVfx.add(i)) {
        runner.vfx.add(
          VfxInstance(
            packId: s['id'] as String,
            x: BattleGame.worldW / 2,
            y: BattleGame.worldH / 2,
          ),
        );
      }
    }
    final st = RiseState.at(co.tiamatRise, tt);
    setState(() => _riseT = tt);
    if (st.done && !_left) {
      _left = true;
      _ticker.stop();
      _toPanels();
    }
  }

  void _toPanels() {
    final go = co.tiamatRise.firstWhere((s) => s['do'] == 'go');
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        pageBuilder: (_, _, _) => ComicScreen(
          panels: (go['panels'] as List).cast<String>(),
          skipHidden: go['skip_hidden'] as bool? ?? true,
          onDone: (ctx) => finishColdOpenAndGoHome(ctx, g),
        ),
        transitionsBuilder: (_, a, _, child) =>
            FadeTransition(opacity: a, child: child),
      ),
    );
  }

  void _tapUlt(Slot slot) {
    runner.sim.tapUltimate(slot);
    if (_prompt) {
      setState(() => _prompt = false);
      runner.slow = 1;
    }
  }

  @override
  Widget build(BuildContext context) {
    final st = _riseT == null
        ? const RiseState()
        : RiseState.at(co.tiamatRise, _riseT!);
    final shake = st.shakePx == 0
        ? Offset.zero
        : Offset(0, st.shakePx * math.sin((_riseT ?? 0) * 60));
    return Scaffold(
      backgroundColor: Colors.black,
      body: Transform.translate(
        offset: shake,
        child: Stack(
          children: [
            Positioned.fill(
              child: GameWidget(
                game: game..dpr = MediaQuery.devicePixelRatioOf(context),
              ),
            ),
            Positioned.fill(
              child: IgnorePointer(
                child: ColoredBox(
                  color: Colors.black.withValues(alpha: st.dim),
                ),
              ),
            ),
            if (st.bossRise != null) _boss(st.bossRise!),
            Positioned.fill(
              // The Q59 grid, as Home: the medallions and the hint keep to
              // the bottom edge, the badge and flood line to the top.
              child: UiStage.grid(
                gridBuilder: (context, grid) => ListenableBuilder(
                  listenable: _hud,
                  builder: (_, _) => Stack(
                    children: [
                      Positioned.fill(
                        child: UltOverlay(
                          runner: runner,
                          game: game,
                          t: t,
                          width: grid.width,
                          uiScale: grid.scale,
                        ),
                      ),
                      if (_riseT == null)
                        for (final (i, slot) in const [
                          Slot.fl,
                          Slot.fr,
                          Slot.bl,
                          Slot.br,
                        ].indexed)
                          Positioned(
                            key: ValueKey('coldopen.medallion.${slot.name}'),
                            left: 149.0 + 100 * i,
                            top: grid.fromBottom(431 - tabRoom),
                            child: _medallion(slot),
                          ),
                      if (_prompt) ...[
                        Positioned(
                          key: const ValueKey('coldopen.hint'),
                          left: 156,
                          top: grid.fromBottom(340),
                          child: HintBubble(
                            text: t(co.ultPrompt.hintKey),
                            name: t('ftue.pythia.name'),
                          ),
                        ),
                        Positioned(
                          left: 14,
                          top: 118,
                          child: PixText(t('ftue.speed.badge'), size: 16),
                        ),
                      ],
                      if (st.bossRise != null && !st.done)
                        Positioned(
                          left: 0,
                          right: 0,
                          top: 120,
                          child: Center(
                            child: PixText(
                              t('ftue.coldopen.flood'),
                              size: 24,
                              upper: false,
                              color: const Color(0xFFBFE8FF),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
            Positioned.fill(
              child: IgnorePointer(
                child: ColoredBox(
                  color: Colors.white.withValues(alpha: st.flash),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _boss(double k) {
    final step = co.tiamatRise.firstWhere((s) => s['do'] == 'boss_rise');
    final boss = g.content.bossById[step['boss'] as String];
    if (boss == null) return const SizedBox.shrink();
    final fromY = (step['from_y'] as num).toDouble();
    final feet = game.worldToScreen(
      _bossFeet.dx,
      _bossFeet.dy + fromY * (1 - Curves.easeOut.transform(k)),
    );
    final px = game.scale; // logical px per world px
    return Positioned(
      left: feet.dx - 64 * px,
      top: feet.dy - 128 * px,
      width: 128 * px,
      height: 128 * px,
      child: IgnorePointer(
        child: Image.asset(
          'assets/${boss.sprite}',
          filterQuality: FilterQuality.none,
          fit: BoxFit.contain,
          alignment: Alignment.bottomCenter,
        ),
      ),
    );
  }

  Widget _medallion(Slot slot) {
    Actor? a;
    for (final p in runner.sim.squadUnits) {
      if (p.slot == slot) a = p;
    }
    final id = a?.defId;
    final ready = a != null && a.energy >= 10000;
    final manual = id == co.rules.manualUltOnly;
    return UltMedallion(
      unitId: id,
      shiny: false,
      label: id == null ? '' : unitShortName(t, id),
      level: '${co.squad.level}',
      energy: a == null ? 0 : a.energy / 10000,
      hp: a == null ? 1 : a.hp / math.max(1, runner.sim.maxHpOf(a)),
      dead: a != null && !a.alive,
      tapLabel: t('home.tap_ult'),
      highlight: _prompt && manual && ready,
      onTap: manual ? () => _tapUlt(slot) : () {},
    );
  }
}

/// T2c is done: mark the checkpoint and open Home (T3).
void finishColdOpenAndGoHome(BuildContext context, GameModel g) {
  g.finishColdOpen();
  Navigator.of(context).pushReplacement(
    PageRouteBuilder<void>(
      pageBuilder: (_, _, _) => const HomeScreen(),
      transitionsBuilder: (_, a, _, child) =>
          FadeTransition(opacity: a, child: child),
    ),
  );
}

class _SafeNotifier extends ChangeNotifier {
  bool _queued = false;
  bool _disposed = false;

  void ping() {
    if (_disposed) return;
    final phase = SchedulerBinding.instance.schedulerPhase;
    if (phase == SchedulerPhase.persistentCallbacks ||
        phase == SchedulerPhase.midFrameMicrotasks) {
      if (_queued) return;
      _queued = true;
      SchedulerBinding.instance.addPostFrameCallback((_) {
        _queued = false;
        if (!_disposed) notifyListeners();
      });
    } else {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

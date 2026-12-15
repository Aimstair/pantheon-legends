import 'dart:math' as math;
import 'dart:ui' show Color;

import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';

import '../ui/settings_screen.dart' show Cutins, DisplaySettings;
import 'motion.dart';
import 'vfx.dart';

/// A floating number or label (presentation only).
class FloatText {
  FloatText(
    this.x,
    this.y,
    this.text,
    this.kind, {
    this.actorId,
    this.stack = 0,
    this.color,
  });
  final double x;

  /// Fallback anchor (world y) when [actorId] is gone; the view anchors on
  /// the actor's HP bar instead (ui-spec §3.5).
  final double y;
  final String text;

  /// 'dmg', 'crit', 'heal', 'shield', 'dodge', 'buff', 'debuff'.
  final String kind;

  /// The fighter the number belongs to.
  final String? actorId;

  /// Place in the cluster on its fighter: each step sits one number higher,
  /// so a burst of hits reads as a stack instead of overprinting.
  final int stack;

  /// Label colour override: buff / debuff labels take the caster's element
  /// colour (vfx-list §0).
  final Color? color;

  /// World point over the HP bar top, set by the view: it follows the
  /// fighter while it lives (enemies still walk in), then stays put.
  double? anchorX;
  double? anchorY;

  /// Seconds since spawn, at battle speed.
  double age = 0;

  /// Buff / debuff labels; everything else is a number.
  bool get isLabel => kind == 'buff' || kind == 'debuff';

  /// Numbers pop in first (Q49), then rise and fade over 600 ms (ui-spec
  /// §3.5); labels show 0.8 s (vfx-list §0).
  double get popS => isLabel ? 0 : ShowTiming.popMs / 1000;
  double get life =>
      popS + (isLabel ? ShowTiming.labelMs : ShowTiming.numberMs) / 1000;

  /// 0 when the rise starts → 1 at the end of its life.
  double get progress => ((age - popS) / (life - popS)).clamp(0.0, 1.0);

  /// Size multiplier: [ShowTiming.popScale] → 1.0 over the pop, in 0.1
  /// steps so the text stays crisp (Q49, owner 2026-12-14).
  double get scale {
    if (isLabel || age >= popS) return 1;
    final t = (age / popS).clamp(0.0, 1.0);
    final s = ShowTiming.popScale - (ShowTiming.popScale - 1) * t;
    return (s * 10).roundToDouble() / 10;
  }
}

/// Element colours from the PL-49 palette (style guide §3, §7), for
/// projectile trails and buff / debuff labels.
const elementColor = <String, Color>{
  'flame': Color(0xFFFF9A3C),
  'tide': Color(0xFF6FB2E0),
  'storm': Color(0xFFF2D065),
  'divine': Color(0xFFFFF2B3),
  'abyss': Color(0xFFC98CE8),
  'physical': Color(0xFFDCD6E4),
};

/// A boss mechanic on show: its warning (C2 §7 MechanicWarn, strings §9.6)
/// and then the red boss-skill banner (style §5.1 "Boss skill … with a red
/// banner"). Public for the HUD.
class BossBanner {
  BossBanner({
    required this.bossId,
    required this.mechanicId,
    required this.warnKey,
    required this.text,
    required this.warnMs,
  });
  final String bossId;
  final String mechanicId;

  /// strings.md §9.6 key, and its text (null without a label resolver).
  final String? warnKey;
  final String? text;

  /// Battle-time length of the warning (2 s at 1x).
  final double warnMs;

  /// Battle ms in the current phase.
  double ageMs = 0;

  /// False while warning; true once the move fires (red banner).
  bool fired = false;

  bool get done => fired
      ? ageMs > ShowTiming.showMs
      : ageMs > warnMs + ShowTiming.showMs; // safety: never fired
}

/// A passive proc that just fired (vfx-list §2), for a HUD banner.
class PassiveProc {
  PassiveProc(this.casterId, this.skillId, this.nameKey);
  final String casterId;
  final String skillId;

  /// strings.md key of the passive's name.
  final String nameKey;

  /// Battle ms since it fired.
  double ageMs = 0;
}

/// An ultimate being presented (GDD §4.8): the Living Frieze banner, with
/// the spotlight, stone reveal and cracks by tier.
class UltShow {
  UltShow({
    required this.casterId,
    required this.unitId,
    required this.tier,
    required this.pantheon,
    required this.skillNameKey,
    required this.manual,
    required this.chainLink,
  });

  final String casterId;
  final String unitId;
  final int tier;
  final String pantheon;
  final String skillNameKey;
  final bool manual;
  final int chainLink;
  final Set<String> targets = {};

  /// Ms since the skill fired, at battle speed but not slowed by the slow
  /// motion (Q72: the banner slide and the dim's fade run at full pace);
  /// the banner slides in from 0.
  double ageMs = 0;

  /// The ultimate slow motion (owner, handoff-check Q63, Q72): its length
  /// (ms at battle speed, unslowed) and how far into it the show is. The
  /// skill fires at [fireAtMs], where the ease back to full speed starts.
  /// 0 = none (a show built directly, as in tests).
  double freezeMs = 0;
  double freezeAgeMs = 0;

  /// The time scale the slow motion eases down from (below 1 when this
  /// ultimate cut into another's ease back, so the speed never jumps).
  double slowFrom = 1;

  /// Where in the slow motion the skill fires.
  double get fireAtMs => freezeMs <= 0 ? 0 : Motion.ultFireAt(freezeMs);

  /// Before the skill fires: the caster glows and steps forward, the rest
  /// is dimmed, the banner waits.
  bool get frozen => freezeAgeMs < fireAtMs;

  /// Whether the Living Frieze shows, picked by the Cut-ins setting when
  /// the ultimate starts (GDD §4.8).
  bool banner = true;

  /// Battle ms since a newer ultimate flung this banner off screen (Q63);
  /// −1 while it is the current one.
  double flungMs = -1;
  bool get flung => flungMs >= 0;

  /// Battle ms the show lasts after the freeze: the banner's 1.5 s, or
  /// only the dim's fade without a banner (the shorter highlight).
  double get lengthMs => banner ? ShowTiming.showMs : ShowTiming.slideMs;

  /// Every tier gets the Living Frieze banner (owner, handoff-check Q58).
  /// Gods and Primordials keep their extras: the bust turns from stone to
  /// full colour (lower tiers show it in colour from the start), the longer
  /// hit-stop (combat data), and cracks for Primordials. Demigods and up
  /// get the gold light shaft. Every ultimate gets the pause and the dim
  /// (Q63).
  bool get stoneReveal => tier >= 4;
  bool get spotlight => tier >= 3 && manual;
  bool get cracks => tier >= 5 && manual;
}

/// Which ultimate shows the Cut-ins setting lets through (GDD §4.8): each
/// show is marked, the first time it is seen, as the first of its wave or
/// not; All shows every one, First per wave only the marked ones, Off none.
class CutinFilter {
  final _first = Expando<bool>();
  Object? _run;
  int? _wave;
  bool _used = false;

  /// Forget the waves seen (a new run).
  void reset() {
    _run = null;
    _wave = null;
    _used = false;
  }

  bool shows(UltShow s, Object run, int wave, Cutins mode) {
    if (!identical(run, _run) || wave != _wave) {
      _run = run;
      _wave = wave;
      _used = false;
    }
    var first = _first[s];
    if (first == null) {
      first = !_used;
      _used = true;
      _first[s] = first;
    }
    return switch (mode) {
      Cutins.all => true,
      Cutins.firstPerWave => first,
      Cutins.off => false,
    };
  }
}

/// View timings from GDD §4.8 and vfx-list §0 (presentation only, at 1x;
/// everything in battle scales with battle speed).
abstract final class ShowTiming {
  /// Focus dim and Living Frieze banner: "about 1.5 s".
  static const showMs = 1500.0;

  /// Banner slide in / out.
  static const slideMs = 200.0;

  /// Focus dim strength: "darkens the screen about 30%".
  static const dim = 0.30;

  /// Buff / debuff labels: 0.8 s.
  static const labelMs = 800.0;

  /// Damage numbers: "rise 12 px and fade over 600 ms" (ui-spec §3.5).
  static const numberMs = 600.0;

  /// Projectile flight time.
  static const flightMs = 220.0;

  /// Aegis Storm bolts land 0.2 s apart (vfx-list §1.1).
  static const boltStaggerMs = 200.0;

  /// Pro area ultimates (vfx-pro §2): `ult_<id>_hit` starts on the area
  /// effect's 3rd frame and plays on each enemy one frame (110 ms) apart.
  static const ultHitStartMs = 220.0;
  static const ultHitStepMs = 110.0;

  /// Damage-number pop: start at 1.4× and settle to 1.0 in 100 ms, before
  /// the rise. Q49 (owner 2026-12-14).
  static const popMs = 100.0;
  static const popScale = 1.4;

  /// Numbers spawned on one fighter within this window stack upward.
  static const stackWindowMs = 400.0;
  static const maxStack = 4;

  /// How long a passive proc stays in [BattleRunner.passiveProcs].
  static const procMs = 1500.0;

  /// The ultimate pause (owner, handoff-check Q63: "about 0.4 s"), at
  /// battle speed: every ultimate, tapped or auto-cast. Since Q72 it is an
  /// eased slow motion of this length (see [Motion.ultTimeScale]), not a
  /// stop. A tier's longer combat §3.5 hit-stop (Primordial 0.5 s) still
  /// wins.
  static const ultPauseMs = 400.0;

  /// Without a banner (Cut-ins Off, or not the first of the wave on First
  /// per wave) the highlight is shorter: half the pause, then the dim
  /// fades over [slideMs].
  static const ultPauseShortMs = 200.0;

  /// The caster's glow, step and the dim ease in over this much of the
  /// pause (Q72: eased, not snapped).
  static const ultInMs = 140.0;

  /// The caster's glow pulses on this period while it shows, at full pace
  /// through the slow motion (Q72); it dips to [glowPulseLow] at its
  /// faintest.
  static const glowPulseMs = 320.0;
  static const glowPulseLow = 0.7;

  /// The glow fades with the spotlight after the skill fires: "the
  /// spotlight fades over 0.6 s" (style §5.1).
  static const glowOutMs = 600.0;

  /// A banner pushed out by a newer ultimate is flung off screen (Q63).
  static const flingMs = 200.0;
}

/// Where an ultimate's own effect plays (vfx-list §1). Default: on each
/// target.
const _ultOnCaster = {
  'ult_shield_wall',
  'ult_shield_wall_champion',
  'ult_shield_wall_colossus',
  'ult_trojan_horse',
  'ult_hymn_star',
  'ult_prophecy_ragnarok',
};

/// The 15 pro area ultimates (vfx-pro §2, §3.3): `ult_<id>` once on the
/// enemy line, then `ult_<id>_hit` on each enemy target, staggered.
const ultOnEnemyLine = {
  'ult_scythe_ages',
  'ult_primordial_flood',
  'ult_ride_valkyries',
  'ult_ride_valkyries_queen',
  'ult_medusa_gaze',
  'ult_four_winds',
  'ult_walls_uruk',
  'ult_solar_flare',
  'ult_book_thoth',
  'ult_gorgoneion',
  'ult_einherjar_charge',
  'ult_star_rain',
  'ult_rime_wrath',
  'ult_loki_mischief',
  'ult_thunderstrike',
};

/// Unit basics that cover a whole row once instead of playing per target
/// (vfx-pro §3.4).
const basicOnceOnRow = {'fx_ymir_roar'};
const _ultStaggered = {'ult_aegis_storm'};

/// Generic projectiles for ranged enemies, by element (vfx-list §3).
const _enemyProjectile = {
  'flame': 'proj_fireball',
  'storm': 'proj_bolt',
  'tide': 'proj_water_orb',
  'abyss': 'proj_shadow_orb',
  'divine': 'proj_star_arrow',
};

/// Status → looping body overlay (vfx-list §5).
const statusOverlay = {
  'burn': 'st_burn',
  'poison': 'st_poison',
  'freeze': 'st_freeze',
  'taunt': 'st_taunt',
  'mark': 'st_volva_mark',
};

/// Where a boss move's effect plays (vfx-list §6). Default: on each target
/// it hits ("boss move effects at their targets").
const _mechOnBoss = {
  'boss_medusa_gaze', // the beam leaves her eyes
  'boss_kronos_devour', // the clock behind him
  'boss_titan_rise',
  'boss_fenrir_enrage',
  'boss_humbaba_radiance',
  'boss_apep_eclipse', // the black sun in the sky
};
const _mechOnLine = {
  'ult_primordial_flood', // "the Tiamat ultimate at boss size"
  'boss_ymir_snowstorm', // the storm sweeps the screen
};

/// Extra pieces vfx-list §6 names beside the data's `vfx`: Kronos sucks
/// Energy out of every ally; Ymir's back-row freeze is the ice spikes.
const _mechExtraOnTargets = {
  'devour_time': 'fx_energy_drain',
  'back_freeze': 'ult_rime_wrath',
};

/// Passive procs that play on their owner rather than on the target
/// (vfx-list §2: the hammer flies back to Thor, the counter sits on
/// Heracles, Loki sidesteps, Perseus' shield flashes).
const _procOnSelf = {
  'proc_mjolnir_return',
  'proc_labor_stack',
  'proc_loki_dodge',
  'proc_mirror_block',
};

class _Timed {
  _Timed(this.ms, this.fn);
  double ms;
  final void Function() fn;
}

/// Drives one BattleSim at the chosen speed and keeps view-only state:
/// attack moves, hit flashes, knockback, floating numbers, effects, the
/// ultimate show, boss banners and the hit-stop. Rendering never changes
/// results (C2 §2): the sim only sees whole 50 ms ticks via `advance`, and
/// the ultimate slow motion only calls it less often (not at all until the
/// skill fires).
class BattleRunner extends ChangeNotifier {
  bool _notifyQueued = false;
  bool _disposed = false;

  /// The game loop can tick while widgets build (Flame updates during the
  /// frame); listeners hear about it right after that frame instead.
  @override
  void notifyListeners() {
    if (_disposed) return;
    final SchedulerPhase phase;
    try {
      phase = SchedulerBinding.instance.schedulerPhase;
    } catch (_) {
      // No Flutter binding (pure simulation tests): notify straight away.
      super.notifyListeners();
      return;
    }
    if (phase == SchedulerPhase.persistentCallbacks ||
        phase == SchedulerPhase.midFrameMicrotasks) {
      if (_notifyQueued) return;
      _notifyQueued = true;
      SchedulerBinding.instance.addPostFrameCallback((_) {
        _notifyQueued = false;
        if (!_disposed) super.notifyListeners();
      });
      return;
    }
    super.notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  BattleRunner({
    required this.content,
    required SquadSnapshot squad,
    required this.stage,
    required U64 seed,
    bool auto = true,
    this.label,
  }) : sim = BattleSim(
         content: content,
         squad: squad,
         stage: stage,
         seed: seed,
         auto: auto,
       );

  final Content content;
  final StageSpec stage;
  final BattleSim sim;

  /// Resolves a strings.md key for labels (CLAUDE.md rule 7).
  final String Function(String key)? label;

  int speed = 1;
  bool paused = false;

  /// Battle-time scale for prompts (the 0.3x slow-down in ftue T2a/T5a).
  double slow = 1.0;

  /// The ultimate caster's white flash, seconds left (GDD §4.8).
  final Map<String, double> flash = {};

  /// Per-fighter motion: attack moves, hit flash, knockback, death.
  final Map<String, ActorFx> fx = {};
  final List<FloatText> floats = [];
  final List<VfxInstance> vfx = [];

  /// Ultimates on show: the current one, and banners being flung off by a
  /// newer one (banners never stack, handoff-check Q63).
  final List<UltShow> shows = [];

  /// Enemies that just fell, battle ms since death, kept while they flash
  /// and dissolve (style §5.1 Death).
  final Map<String, double> dying = {};

  /// Pantheon Chain links shown by the HUD (0 = none).
  int chain = 0;
  double chainAgeMs = 0;

  /// Real-time ms left of the current ultimate slow motion (Q63, Q72;
  /// combat §3.5 hit-stop). Until the skill fires the simulation waits;
  /// the view runs on at [timeScale].
  double hitStopMs = 0;

  /// The battle-time scale this frame: 1, or the slow motion's eased scale
  /// (never 0, Q72).
  double timeScale = 1;

  /// Ms at battle speed that the slow motion doesn't slow: the caster's
  /// glow pulse runs on it (Q72).
  double liveMs = 0;

  /// How far each fighter's own clock is ahead of [viewMs]: through a slow
  /// motion the caster's idle bob and sparkles keep full pace (Q72). It
  /// stays after, so the bob never jumps back.
  final Map<String, double> _clockLead = {};

  /// The show whose slow motion is running, whether its skill is still to
  /// fire, and the events the simulation sent after its UltCast: the
  /// skill's hits, statuses and the rest, shown when the skill fires
  /// (presentation only).
  UltShow? _freezing;
  bool _firePending = false;
  final List<SimEvent> _held = [];

  /// Picks each ultimate's banner from the Cut-ins setting at its start.
  final _cutins = CutinFilter();

  /// Each fighter's HP and life just before the frame's simulation step,
  /// and, through a pause, the look kept from then: the ultimate has
  /// already hit in the simulation, but on screen it fires after the
  /// pause, so its targets keep their HP and stay standing until then.
  final Map<String, (int, bool)> _before = {};
  bool _beforeFresh = false;
  Map<String, (int, bool)>? _frozenLook;

  /// HP and life as drawn (the look before the ultimate during a pause).
  int shownHp(Actor a) => _frozenLook?[a.id]?.$1 ?? a.hp;
  bool shownAlive(Actor a) => _frozenLook?[a.id]?.$2 ?? a.alive;

  /// Battle-speed clock for loops and bobbing.
  double viewMs = 0;

  /// [viewMs] as fighter [id] sees it, for its idle bob and sparkles: the
  /// ultimate caster runs ahead through the slow motion (Q72).
  double clockOf(String id) => viewMs + (_clockLead[id] ?? 0);

  /// Battle ms since the last crit (camera shake, style §5.1); −1 = none.
  double shakeAgeMs = -1;

  /// The boss mechanic being warned of or fired (public for the HUD; the
  /// battle layer draws it too).
  BossBanner? bossBanner;

  /// Passive procs that just fired, newest last (public for the HUD).
  final List<PassiveProc> passiveProcs = [];

  /// Events seen this frame (for the HUD).
  void Function(List<SimEvent>)? onEvents;

  double _accMs = 0;

  /// Presentation waiting for contact: hits held until the melee dash
  /// arrives (battle-time ms). Projectile hits wait on their flight.
  final List<_Timed> _timeline = [];

  /// Queued hits per target, and deaths held until those hits land.
  final Map<String, int> _pendingOn = {};
  final Set<String> _deferredDeath = {};

  /// Warnings in progress ('boss|mechanic'): their ground markers loop.
  final Set<String> _warning = {};

  double get _rate => speed * slow;

  /// Hits queued for contact (melee arrival or projectile impact).
  int get queuedHits => _pendingOn.values.fold(0, (s, n) => s + n);

  Actor? actor(String id) {
    for (final a in sim.players) {
      if (a.id == id) return a;
    }
    for (final a in sim.enemies) {
      if (a.id == id) return a;
    }
    if (sim.minion?.id == id) return sim.minion;
    return null;
  }

  ActorFx fxOf(Actor a) => fx.putIfAbsent(
    a.id,
    () => ActorFx()..forward = a.side == Side.player ? 1 : -1,
  );

  /// The strongest dim the ultimate show asks for now (0–[ShowTiming.dim]):
  /// every ultimate (Q63). It comes in over the start of the pause and
  /// fades out with the banner (or right after the pause without one).
  double get focusDim {
    var d = 0.0;
    for (final s in shows) {
      if (s.flung) continue;
      final double v;
      if (s.frozen) {
        v = Motion.smooth(s.freezeAgeMs / ShowTiming.ultInMs);
      } else {
        final a = s.ageMs;
        final len = s.lengthMs;
        v = a > len - ShowTiming.slideMs
            ? Motion.smooth((len - a) / ShowTiming.slideMs)
            : 1;
      }
      d = math.max(d, v.clamp(0.0, 1.0) * ShowTiming.dim);
    }
    return d;
  }

  /// Actors the dim leaves lit: in the pause only the caster (Q63), then
  /// the caster and the targets (GDD §4.8).
  Set<String> get lit => {
    for (final s in shows)
      if (!s.flung) ...{s.casterId, if (!s.frozen) ...s.targets},
  };

  /// True while an ultimate slow motion runs (Q63, Q72).
  bool get ultPaused => hitStopMs > 0;

  /// The caster's glow (0–1): eased in over the start of the pause, eased
  /// out with the spotlight after the skill fires.
  double glowOf(String id) {
    var g = 0.0;
    for (final s in shows) {
      if (s.flung || s.casterId != id) continue;
      final v = s.frozen
          ? Motion.smooth(s.freezeAgeMs / ShowTiming.ultInMs)
          : 1 - Motion.smooth(s.ageMs / ShowTiming.glowOutMs);
      g = math.max(g, v.clamp(0.0, 1.0));
    }
    return g;
  }

  /// The glow's pulse (between [ShowTiming.glowPulseLow] and 1), on the
  /// unslowed clock so it stays alive through the slow motion (Q72).
  double get glowPulse {
    final c = math.cos(2 * math.pi * liveMs / ShowTiming.glowPulseMs);
    return 1 - (1 - ShowTiming.glowPulseLow) * (1 - c) / 2;
  }

  /// The caster's step forward (whole world px, signed toward the foe).
  double stepOf(Actor a) {
    for (final s in shows.reversed) {
      if (s.flung || s.casterId != a.id) continue;
      final px = Motion.ultStep(
        freezeAgeMs: s.freezeAgeMs,
        afterMs: s.frozen ? 0 : s.ageMs,
      );
      return a.side == Side.player ? px : -px;
    }
    return 0;
  }

  /// Whole-pixel camera shake now (C1 §6 CameraShake).
  (double, double) shakeOffset({
    bool batterySaver = false,
    bool reduceFlashing = false,
  }) => Motion.shake(
    shakeAgeMs,
    batterySaver: batterySaver,
    reduceFlashing: reduceFlashing,
  );

  void update(double dt) {
    final ms = dt * 1000;
    final slowing = _freezing != null;
    if (slowing && paused) {
      notifyListeners();
      return;
    }
    // At battle speed, unslowed: the banner, the dim's fade, the cast flash
    // and the caster's pulse run on it.
    final live = ms * _rate;
    liveMs += live;
    // The ultimate slow motion (Q63, Q72): battle time eases down, holds,
    // and eases back; the simulation waits until the skill fires (C2 §2:
    // presentation only, results never change).
    final simWaits = slowing && _firePending;
    final battleMs = slowing ? _stepSlow(ms) : live;
    if (!slowing) timeScale = 1;
    final caster = _freezing?.casterId;
    if (caster != null) {
      _clockLead[caster] = (_clockLead[caster] ?? 0) + live - battleMs;
    }
    viewMs += battleMs;
    // View timers run at battle speed (vfx-list §0: everything speeds up).
    final bdt = battleMs / 1000;
    flash.updateAll((_, v) => (v - live / 1000).clamp(0, 1));
    for (final f in fx.values) {
      f.step(battleMs);
    }
    if (shakeAgeMs >= 0) {
      shakeAgeMs += battleMs;
      if (shakeAgeMs > Motion.shakeMs) shakeAgeMs = -1;
    }
    for (final f in floats) {
      f.age += bdt;
    }
    floats.removeWhere((f) => f.age > f.life);
    dying.updateAll((_, v) => v + battleMs);
    dying.removeWhere((_, v) => v > Motion.deathMs);
    _stepTimeline(battleMs);
    _stepVfx(battleMs);
    for (final s in shows) {
      if (s.flung) {
        s.flungMs += live;
      } else if (!s.frozen) {
        s.ageMs += live;
      }
    }
    shows.removeWhere(
      (s) => s.flung ? s.flungMs > ShowTiming.flingMs : s.ageMs > s.lengthMs,
    );
    for (final p in passiveProcs) {
      p.ageMs += battleMs;
    }
    passiveProcs.removeWhere((p) => p.ageMs > ShowTiming.procMs);
    final b = bossBanner;
    if (b != null) {
      b.ageMs += battleMs;
      if (b.done) bossBanner = null;
    }
    if (chain > 0) {
      chainAgeMs += battleMs;
      if (chainAgeMs > content.combat.constants.chain.windowS * 1000) {
        chain = 0;
      }
    }

    if (slowing) _afterSlowStep();

    if (simWaits ||
        paused ||
        sim.result != null ||
        sim.state == SimState.wiped) {
      notifyListeners();
      return;
    }
    _accMs += battleMs;
    final whole = _accMs.floor();
    if (whole <= 0) return;
    _accMs -= whole;
    _before.clear();
    for (final a in [...sim.players, ?sim.minion, ...sim.enemies]) {
      _before[a.id] = (a.hp, a.alive);
    }
    _beforeFresh = true;
    final ev = sim.advance(Duration(milliseconds: whole));
    if (ev.isNotEmpty) _deliver(ev);
    _beforeFresh = false;
    notifyListeners();
  }

  /// Presents [ev] up to and including the first UltCast; if that starts a
  /// pause, the rest waits in [_held] until the pause ends (Q63).
  void _deliver(List<SimEvent> ev) {
    var from = 0;
    while (from < ev.length) {
      var cut = ev.length;
      for (var i = from; i < ev.length; i++) {
        if (ev[i] is UltCast) {
          cut = i + 1;
          break;
        }
      }
      final part = from == 0 && cut == ev.length ? ev : ev.sublist(from, cut);
      _present(part);
      onEvents?.call(part);
      from = cut;
      if (_firePending && from < ev.length) {
        _held.addAll(ev.sublist(from));
        return;
      }
    }
  }

  /// Moves the slow motion on by a frame of [ms] real ms and returns the
  /// frame's battle ms at its eased scale (Q72): the scale at the middle of
  /// the frame's stretch of the curve, full speed for any part past its
  /// end.
  double _stepSlow(double ms) {
    final s = _freezing!;
    final k = math.max(1, speed);
    final b = ms * k;
    final p0 = s.freezeAgeMs;
    final inCurve = math.min(b, math.max(0.0, s.freezeMs - p0));
    final mid = Motion.ultTimeScale(
      p0 + inCurve / 2,
      s.freezeMs,
      from: s.slowFrom,
    );
    s.freezeAgeMs = math.min(s.freezeMs, p0 + b);
    hitStopMs = (s.freezeMs - s.freezeAgeMs) / k;
    timeScale = Motion.ultTimeScale(
      s.freezeAgeMs,
      s.freezeMs,
      from: s.slowFrom,
    );
    return (mid * inCurve + (b - inCurve)) * slow;
  }

  /// After a slow-motion frame: the skill fires where the ease back starts
  /// (its held hits and deaths land while time is still slow, then speed
  /// up with it, Q72); the slow motion ends at full speed.
  void _afterSlowStep() {
    final s = _freezing;
    if (s == null) return;
    if (_firePending && !s.frozen) {
      _firePending = false;
      _frozenLook = null;
      // The skill fires: its hits, statuses and the rest of the frame. A
      // chained ultimate among them starts its own slow motion from here.
      if (_held.isNotEmpty) {
        final rest = List<SimEvent>.of(_held);
        _held.clear();
        _deliver(rest);
      }
    }
    if (identical(_freezing, s) && s.freezeAgeMs >= s.freezeMs) {
      _freezing = null;
      hitStopMs = 0;
      timeScale = 1;
    }
  }

  void _stepTimeline(double battleMs) {
    if (_timeline.isEmpty) return;
    var due = false;
    for (final t in _timeline) {
      t.ms -= battleMs;
      if (t.ms <= 0) due = true;
    }
    if (!due) return;
    final now = [
      for (final t in _timeline)
        if (t.ms <= 0) t,
    ];
    _timeline.removeWhere((t) => t.ms <= 0);
    for (final t in now) {
      t.fn();
    }
  }

  void _stepVfx(double battleMs) {
    List<void Function()>? arrived;
    for (final v in vfx) {
      if (v.delayMs > 0) {
        v.delayMs -= battleMs;
        continue;
      }
      v.ageMs += battleMs;
      final f = v.followId;
      if (f != null) {
        final a = actor(f);
        if (a == null || !a.alive) {
          v.done = true;
          continue;
        }
        v
          ..x = a.x
          ..y = a.y;
      }
      if (v.isFlight) {
        if (v.ageMs >= v.flightMs) {
          if (v.onArrive case final cb?) (arrived ??= []).add(cb);
          v.onArrive = null;
          v.done = true;
        }
        continue;
      }
      final lw = v.loopWhile;
      if (lw != null) {
        if (!lw()) v.done = true;
        continue;
      }
      if (v.ageMs > 4000) v.done = true; // safety net
    }
    vfx.removeWhere((v) => v.done);
    for (final cb in arrived ?? const <void Function()>[]) {
      cb();
    }
  }

  /// Marks a one-shot as finished once its clip has played (the game calls
  /// this when it knows the clip length). A projectile keeps flying,
  /// unseen, until it lands, so its hit is never lost.
  void finished(VfxInstance v) {
    if (v.isFlight && v.onArrive != null) return;
    v.done = true;
  }

  /// Packs this battle can play, for [VfxLibrary.warm]: the squad's skill
  /// effects, every element's hit spark, the enemies' projectiles, the
  /// boss's mechanics, the pet's skill, and the shared status, warning and
  /// death effects.
  Set<String> warmList() {
    final ids = <String>{
      ...statusOverlay.values,
      'st_shield',
      'st_slow',
      'st_petrify',
      'fx_death_enemy',
      'fx_revive',
      'fx_boss_glow',
      'hit_physical',
      for (final e in _enemyProjectile.keys) 'hit_$e',
    };
    for (final a in sim.players) {
      final d = content.unitById[a.defId];
      if (d == null) continue;
      ids.addAll([
        ?d.skills.basic.vfx,
        ?d.skills.ultimate.vfx,
        for (final p in d.skills.passives) ?p.vfx,
      ]);
    }
    for (final w in stage.waves) {
      for (final s in w.slots) {
        final e = s.enemy == null ? null : content.enemyById[s.enemy];
        if (e != null && e.archetype == 'ranged') {
          final p = _enemyProjectile[e.element];
          if (p != null) ids.add(p);
        }
        final b = s.boss == null ? null : content.bossById[s.boss];
        if (b != null) ids.add('fx_warn_marker');
        for (final m in b?.mechanics ?? const <BossMechanic>[]) {
          final v = m.vfx;
          if (v != null) ids.add(v);
          final x = _mechExtraOnTargets[m.id];
          if (x != null) ids.add(x);
        }
      }
    }
    return ids;
  }

  // ------------------------------------------------------------ events

  void _present(List<SimEvent> ev) {
    // Pass 1 (C2 §7 emit order: an attack's Hits come before its Attack).
    // Basic-attack hits are held and shown on contact; everything else
    // shows now. Status labels take the colour of the next attacker.
    final heldBy = <int, int>{}; // hit index -> attack index
    final hitsOf = <int, List<Hit>>{}; // attack index -> its hits
    final heldTargets = <String>{};
    final buffer = <String, List<int>>{};
    final labelSource = <int, String>{};
    final openStatus = <int>[];
    for (var i = 0; i < ev.length; i++) {
      final e = ev[i];
      if (e is Hit && !e.dot) {
        (buffer[e.source] ??= []).add(i);
      } else if (e is StatusApplied) {
        openStatus.add(i);
      } else if (e is Attack) {
        final held = buffer.remove(e.actor);
        if (e.kind == AttackKind.basic && held != null) {
          hitsOf[i] = [for (final h in held) ev[h] as Hit];
          for (final h in held) {
            heldBy[h] = i;
            heldTargets.add((ev[h] as Hit).target);
          }
        }
        for (final s in openStatus) {
          labelSource[s] = e.actor;
        }
        openStatus.clear();
      }
    }

    for (final (i, e) in ev.indexed) {
      switch (e) {
        case Attack():
          _onAttack(e, hitsOf[i] ?? const []);
        case Hit():
          if (heldBy.containsKey(i)) break;
          _land(e, pause: false);
        case Heal(:final target, :final amount):
          final t = actor(target);
          if (t == null || amount <= 0) break;
          _float(t, _short(amount), 'heal');
        case StatusApplied(:final target, :final status):
          _onStatus(target, status, labelSource[i]);
        case ShieldGained(:final target):
          _overlay(target, 'st_shield', (a) => a.shieldTotal > 0);
        case UltCast():
          _onUltCast(e);
        case ChainEvent(:final n):
          chain = n;
          chainAgeMs = 0;
        case MechanicWarn():
          _onWarn(e);
        case MechanicFire(:final boss, :final mechanicId):
          vfx.removeWhere(
            (v) => v.packId == 'fx_boss_glow' && v.followId == boss,
          );
          _warning.remove('$boss|$mechanicId');
          final b = bossBanner;
          if (b != null && b.bossId == boss && b.mechanicId == mechanicId) {
            b
              ..fired = true
              ..ageMs = 0;
          }
          _onMechanic(boss, mechanicId, _followers(ev, i, boss));
        case Death(:final unit):
          if (heldTargets.contains(unit)) {
            // The killing blow is still on its way: fall when it lands.
            _deferredDeath.add(unit);
          } else {
            _onDeath(unit);
          }
        case Revive(:final unit):
          final a = actor(unit);
          if (a == null) break;
          fxOf(a).deathAgeMs = -1;
          _deferredDeath.remove(unit);
          _play('fx_revive', a.x, a.y);
        case WaveStart():
          // Fresh enemies (ids can repeat across waves) start with no
          // leftover motion.
          fx.removeWhere((id, _) => actor(id)?.side != Side.player);
        case Spawn(:final unit):
          final a = actor(unit);
          if (a != null) _play('proc_spawn_pool', a.x, a.y);
        default:
          break;
      }
    }
    if (floats.length > 40) floats.removeRange(0, floats.length - 40);
  }

  /// Fighters a boss move touches: the Hits and statuses right after its
  /// MechanicFire, up to the next action.
  List<Actor> _followers(List<SimEvent> ev, int from, String boss) {
    final ids = <String>{};
    for (var j = from + 1; j < ev.length; j++) {
      final e = ev[j];
      if (e is Attack || e is MechanicFire || e is UltCast) break;
      if (e is Hit && e.source == boss) ids.add(e.target);
      if (e is StatusApplied && e.target != boss) ids.add(e.target);
    }
    return [for (final id in ids) ?actor(id)];
  }

  void _onDeath(String unit) {
    final a = actor(unit);
    if (a == null) return;
    fxOf(a).deathAgeMs = 0;
    if (a.side == Side.enemy) {
      dying[unit] = 0;
      // The burst into pixels follows the three flashes (style §5.1).
      _play('fx_death_enemy', a.x, a.y, delayMs: Motion.deathFlashMs);
    }
  }

  /// Shows a hit on contact: white flash, knockback away from the
  /// attacker, the number (ice-blue for what a shield took, ui-spec §3.5)
  /// and, on a crit, the screen shake (style §5.1).
  void _land(Hit h, {required bool pause}) {
    final t = actor(h.target);
    if (t == null) return;
    if (h.dodged) {
      _float(t, '-', 'dodge');
      return;
    }
    if (!h.dot) {
      final src = actor(h.source);
      final dir = src == null
          ? (t.side == Side.player ? -1.0 : 1.0)
          : (t.x >= src.x ? 1.0 : -1.0);
      final hold = !pause
          ? 0.0
          : h.crit
          ? Motion.critPauseMs
          : Motion.hitPauseMs;
      fxOf(t).hit(dir, pauseMs: hold);
      if (src != null && hold > 0) {
        final f = fxOf(src);
        f.holdMs = math.max(f.holdMs, hold);
      }
      if (h.crit) shakeAgeMs = 0;
    }
    if (h.shieldAbsorbed > 0) _float(t, _short(h.shieldAbsorbed), 'shield');
    if (h.amount > 0 || h.shieldAbsorbed == 0) {
      _float(t, _short(h.amount), h.crit ? 'crit' : 'dmg');
    }
  }

  /// Adds a number or label to [t]'s cluster (see [FloatText.stack]).
  void _float(Actor t, String text, String kind, {Color? color}) {
    final label = kind == 'buff' || kind == 'debuff';
    var n = 0;
    for (final f in floats) {
      if (f.actorId == t.id &&
          f.isLabel == label &&
          f.age * 1000 < ShowTiming.stackWindowMs) {
        n++;
      }
    }
    floats.add(
      FloatText(
        t.x,
        t.y - (label ? 84 : 70),
        text,
        kind,
        actorId: t.id,
        stack: n % ShowTiming.maxStack,
        color: color,
      ),
    );
  }

  void _hold(String target) =>
      _pendingOn[target] = (_pendingOn[target] ?? 0) + 1;

  void _release(String target) {
    final n = (_pendingOn[target] ?? 1) - 1;
    if (n > 0) {
      _pendingOn[target] = n;
      return;
    }
    _pendingOn.remove(target);
    if (_deferredDeath.remove(target)) _onDeath(target);
  }

  void _onAttack(Attack e, List<Hit> hits) {
    final a = actor(e.actor);
    if (a == null) {
      for (final h in hits) {
        _land(h, pause: false);
      }
      return;
    }
    switch (e.kind) {
      case AttackKind.basic:
        _onBasic(a, e, hits);
      case AttackKind.ult:
        _onUlt(a, e);
      case AttackKind.pet:
        _onPet(e);
      case AttackKind.proc:
        _onProc(a, e);
      case AttackKind.mechanic:
        break;
    }
  }

  void _onBasic(Actor a, Attack e, List<Hit> hits) {
    final (pack, element) = _basicOf(a);
    final ranged = pack != null && pack.startsWith('proj_');
    // vfx-pro §3.1–3.2: a unit's pro attack draws its own impact (ranged on
    // arrival too); only enemies and bosses add the element hit spark.
    final unit = a.kind == ActorKind.unit || a.kind == ActorKind.helper;
    final onceOnRow = pack != null && basicOnceOnRow.contains(pack);
    final targets = [for (final id in e.targets) ?actor(id)];
    final f = fxOf(a);
    final dir = a.side == Side.player ? 1.0 : -1.0;
    final first = targets.firstOrNull;
    if (ranged || first == null) {
      f.startAttack(melee: false);
    } else {
      // Dash to 24 px from the target (style §5.1).
      f.startAttack(
        melee: true,
        dist: (first.x - Motion.dashGapPx * dir - a.x).roundToDouble(),
      );
    }
    List<Hit> on(Actor t) => [
      for (final h in hits)
        if (h.target == t.id) h,
    ];
    // Hits on fighters missing from the target list land with the first.
    final strays = [
      for (final h in hits)
        if (!targets.any((t) => t.id == h.target)) h,
    ];
    for (final h in hits) {
      _hold(h.target);
    }
    for (final (k, t) in targets.indexed) {
      final mine = [...on(t), if (k == 0) ...strays];
      void contact() {
        if (onceOnRow) {
          if (k == 0) _playOnLine(pack, targets);
        } else if (pack != null && (unit || !ranged)) {
          _play(pack, t.x, t.y, flipX: a.side == Side.enemy);
        }
        if (!unit) _play('hit_$element', t.x, t.y);
        for (final h in mine) {
          _land(h, pause: true);
          _release(h.target);
        }
      }

      if (ranged) {
        // Launch after the anticipation, with the lunge (style §5.1).
        _timeline.add(
          _Timed(Motion.anticipationMs, () {
            vfx.add(
              VfxInstance(
                packId: pack,
                clipName: 'projectile',
                x: a.x + 20 * dir,
                y: a.y - 40,
                toX: t.x,
                toY: t.y - 40,
                flightMs: ShowTiming.flightMs,
                flipX: dir < 0,
                trail: elementColor[element] ?? elementColor['physical'],
                onArrive: contact,
              ),
            );
          }),
        );
      } else {
        _timeline.add(_Timed(Motion.contactMs, contact));
      }
    }
    if (targets.isEmpty) {
      for (final h in strays) {
        _land(h, pause: false);
        _release(h.target);
      }
    }
  }

  void _onUlt(Actor a, Attack e) {
    fxOf(a).startAttack(melee: false);
    for (final s in shows) {
      if (s.casterId == e.actor && s.targets.isEmpty) {
        s.targets.addAll(e.targets);
      }
    }
    final def = content.unitById[a.defId];
    final pack = def?.skills.ultimate.vfx;
    if (pack == null) return;
    final targets = [for (final id in e.targets) ?actor(id)];
    final enemies = targets.where((t) => t.side != a.side).toList();
    if (ultOnEnemyLine.contains(pack) && enemies.isNotEmpty) {
      _playOnLine(pack, enemies);
      for (final (i, t) in enemies.indexed) {
        _play(
          '${pack}_hit',
          t.x,
          t.y,
          delayMs: ShowTiming.ultHitStartMs + i * ShowTiming.ultHitStepMs,
        );
      }
    } else if (_ultOnCaster.contains(pack) || enemies.isEmpty) {
      _play(pack, a.x, a.y);
    } else {
      for (final (i, t) in enemies.indexed) {
        _play(
          pack,
          t.x,
          t.y,
          delayMs: _ultStaggered.contains(pack)
              ? i * ShowTiming.boltStaggerMs
              : 0,
        );
      }
    }
  }

  /// Pet skill (vfx-list §4): the pet's effect on each target. Pets aren't
  /// drawn in battle, so there is no 6 px hop to show.
  void _onPet(Attack e) {
    final petId = e.skillId.split('.').first;
    final pack = content.petById[petId]?.vfx;
    if (pack == null) return;
    for (final id in e.targets) {
      final t = actor(id);
      if (t != null) _play(pack, t.x, t.y);
    }
  }

  /// Passive proc (vfx-list §2): its data `vfx`, plus a [PassiveProc] for the
  /// HUD's banner.
  void _onProc(Actor a, Attack e) {
    final def = content.unitById[a.defId];
    Skill? skill;
    for (final p in def?.skills.passives ?? const <Skill>[]) {
      if (p.id == e.skillId) skill = p;
    }
    if (skill == null) return;
    passiveProcs.add(PassiveProc(a.id, skill.id, skill.nameKey));
    if (passiveProcs.length > 8) passiveProcs.removeAt(0);
    final pack = skill.vfx;
    if (pack == null) return;
    final targets = [for (final id in e.targets) ?actor(id)];
    if (_procOnSelf.contains(pack) || targets.isEmpty) {
      _play(pack, a.x, a.y);
    } else {
      for (final t in targets) {
        _play(pack, t.x, t.y);
      }
    }
  }

  void _playOnLine(String pack, List<Actor> line) {
    final xs = line.map((t) => t.x);
    final cx = (xs.reduce(math.min) + xs.reduce(math.max)) / 2;
    final fy = line.map((t) => t.y).reduce(math.max);
    _play(pack, cx, fy);
  }

  (String?, String) _basicOf(Actor a) {
    switch (a.kind) {
      case ActorKind.unit:
      case ActorKind.helper:
        final d = content.unitById[a.defId];
        return (d?.skills.basic.vfx, d?.element ?? 'physical');
      case ActorKind.enemy:
        final d = content.enemyById[a.defId];
        final ranged = d?.archetype == 'ranged';
        return (
          ranged ? _enemyProjectile[d?.element] : null,
          d?.element ?? 'physical',
        );
      case ActorKind.boss:
        final d = content.bossById[a.defId];
        return (null, d?.element ?? 'physical');
      case ActorKind.minion:
        return (null, 'abyss');
    }
  }

  void _onUltCast(UltCast e) {
    final a = actor(e.unit);
    if (a == null) return;
    final def = content.unitById[a.defId];
    if (def == null) return;
    final c = content.combat.constants.hitStopS;
    // combat §3.5: a manual tap hit-stops by tier; chained 0.1 s; auto 0.
    final stop = !e.manual
        ? c['auto'] ?? 0
        : e.chainLink >= 2
        ? c['chain'] ?? 0
        : c['${def.tier}'] ?? 0;
    final s = UltShow(
      casterId: e.unit,
      unitId: def.id,
      tier: def.tier,
      pantheon: def.pantheon,
      skillNameKey: def.skills.ultimate.nameKey,
      manual: e.manual,
      chainLink: e.chainLink,
    );
    s.banner = _cutins.shows(
      s,
      this,
      sim.waveIndex,
      DisplaySettings.instance.value.cutins,
    );
    // Q63: every ultimate pauses about 0.4 s (shorter without a banner);
    // a longer combat §3.5 hit-stop still wins. Battle time, so 2x and 3x
    // halve and third it (GDD §4.8 Speed).
    s.freezeMs = math.max(
      s.banner ? ShowTiming.ultPauseMs : ShowTiming.ultPauseShortMs,
      stop * 1000,
    );
    // Banners never stack (Q63): the one showing is flung off screen; a
    // show without a banner just ends.
    for (final o in shows) {
      if (!o.flung && o.banner) o.flungMs = 0;
    }
    shows.removeWhere((o) => !o.flung);
    // Q72: the slow motion eases down from wherever battle time is now (1,
    // or part way up another ultimate's ease back), so it never jumps.
    s.slowFrom = _freezing == null ? 1 : timeScale;
    hitStopMs = s.freezeMs / math.max(1, speed);
    _freezing = s;
    _firePending = true;
    _frozenLook = _beforeFresh ? Map.of(_before) : null;
    flash[e.unit] = 0.25;
    shows.add(s);
    while (shows.length > 4) {
      shows.removeAt(0);
    }
  }

  void _onStatus(String target, String status, String? sourceId) {
    final pack = statusOverlay[status];
    if (pack != null) {
      _overlay(target, pack, (a) => a.hasStatus(status));
    }
    switch (status) {
      case 'petrify':
        final a = actor(target);
        if (a != null) _play('st_petrify', a.x, a.y);
      case 'slow':
        _overlay(target, 'st_slow', (a) => a.hasStatus('slow'));
    }
    if (status.endsWith('_up') || status.endsWith('_down')) {
      final key = 'status.$status';
      final t = actor(target);
      final l = label;
      if (t != null && l != null) {
        final src = sourceId == null ? null : actor(sourceId);
        _float(
          t,
          l(key),
          status.endsWith('_up') ? 'buff' : 'debuff',
          color: src == null ? null : elementColor[src.element],
        );
      }
    }
  }

  BossMechanic? _mechanic(String mechanicId) {
    for (final bd in content.bosses.bosses) {
      for (final x in bd.mechanics) {
        if (x.id == mechanicId) return x;
      }
    }
    return null;
  }

  /// Fighters a mechanic's target selector names (front row, back row,
  /// all); null when the view can't know (random, self, spawns).
  List<Actor>? _mechTargets(BossMechanic m) {
    for (final e in m.effects) {
      final sel = e.target ?? e.params?['target'] as String?;
      final squad = sim.squadUnits.where((p) => p.alive);
      switch (sel) {
        case 'ally.front_row':
          return squad.where((p) => p.row == 'front').toList();
        case 'ally.back_row':
          return squad.where((p) => p.row == 'back').toList();
        case 'ally.all':
          return squad.toList();
      }
    }
    return null;
  }

  /// MechanicWarn (C2 §7): red glow on the boss, a red ground ring on each
  /// fighter it will hit (vfx-list §6), and the warning banner.
  void _onWarn(MechanicWarn e) {
    _overlay(e.boss, 'fx_boss_glow', (_) => true);
    final key = '${e.boss}|${e.mechanicId}';
    _warning.add(key);
    final m = _mechanic(e.mechanicId);
    for (final t in (m == null ? null : _mechTargets(m)) ?? const <Actor>[]) {
      if (vfx.any((v) => v.followId == t.id && v.packId == 'fx_warn_marker')) {
        continue;
      }
      vfx.add(
        VfxInstance(
          packId: 'fx_warn_marker',
          x: t.x,
          y: t.y,
          followId: t.id,
          loopWhile: () => _warning.contains(key),
        ),
      );
    }
    final wk = e.warnKey;
    final l = label;
    bossBanner = BossBanner(
      bossId: e.boss,
      mechanicId: e.mechanicId,
      warnKey: wk,
      text: wk == null || l == null ? null : l(wk),
      warnMs: e.inTicks * 50.0,
    );
  }

  void _onMechanic(String boss, String mechanicId, List<Actor> hit) {
    final b = actor(boss);
    if (b == null) return;
    final m = _mechanic(mechanicId);
    final targets = hit.isNotEmpty
        ? hit
        : (m == null ? null : _mechTargets(m)) ?? const <Actor>[];
    final pack = m?.vfx;
    if (pack != null) {
      if (_mechOnBoss.contains(pack) || targets.isEmpty) {
        _play(pack, b.x, b.y);
      } else if (_mechOnLine.contains(pack)) {
        _playOnLine(pack, targets);
      } else {
        for (final t in targets) {
          _play(pack, t.x, t.y);
        }
      }
    }
    final extra = _mechExtraOnTargets[mechanicId];
    if (extra != null) {
      for (final t in targets) {
        _play(extra, t.x, t.y);
      }
    }
  }

  void _overlay(String target, String pack, bool Function(Actor) whileOn) {
    final a = actor(target);
    if (a == null) return;
    if (vfx.any((v) => v.followId == target && v.packId == pack)) return;
    vfx.add(
      VfxInstance(
        packId: pack,
        x: a.x,
        y: a.y,
        followId: target,
        loopWhile: () => a.alive && whileOn(a),
      ),
    );
  }

  void _play(
    String pack,
    double x,
    double y, {
    bool flipX = false,
    double delayMs = 0,
  }) {
    if (vfx.length > 80) return; // battery and readability guard
    vfx.add(
      VfxInstance(packId: pack, x: x, y: y, flipX: flipX, delayMs: delayMs),
    );
  }

  static String _short(int v) {
    if (v >= 1000000) return '${(v / 1e6).toStringAsFixed(1)}M';
    if (v >= 1000) return '${(v / 1e3).toStringAsFixed(1)}K';
    return '$v';
  }
}

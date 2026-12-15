import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:pl_sim/pl_sim.dart' show Attack, AttackKind, SimEvent;

import '../battle/battle_game.dart';
import '../battle/battle_runner.dart';
import '../core/boot.dart';
import 'kit.dart';
import 'pixel_image.dart' show snapArtScale;
import 'settings_screen.dart' show Cutins, DisplaySettings;

export '../battle/battle_runner.dart' show CutinFilter;

/// The ultimate's HUD pieces (GDD §4.8, mockups 01 and 09): the Living
/// Frieze banner in the sky band for every ultimate at every tier (owner,
/// handoff-check Q58), passive proc plaques over their units (Q49), and the
/// Pantheon Chain counter. None of it takes taps ("the panel never blocks
/// taps"). Settings → Cut-ins (GDD §4.8, ui-spec §9) picks which banners
/// show: All, the first per wave, or none (Off also hides proc plaques).
/// The chain counter always shows.
class UltOverlay extends StatefulWidget {
  const UltOverlay({
    super.key,
    required this.runner,
    required this.game,
    required this.t,
    required this.width,
    required this.uiScale,
    this.procs,
  });

  /// Passive procs to plaque (owner, handoff-check Q49); fed by Home.
  final ProcFeed? procs;

  final BattleRunner runner;
  final BattleGame game;
  final Strings t;

  /// UI grid width (960 × 540 grid, wider on wide screens).
  final double width;
  final double uiScale;

  static const friezeW = 431.0;
  static const friezeH = 98.0;
  static const friezeLeft = 250.0;
  static const friezeTop = 112.0;

  /// The frieze's right end on the 960 grid (mockup 09: 250 + 431), which
  /// a larger frieze keeps so it stays clear of the chain counter at 700.
  static const friezeRight = friezeLeft + friezeW;

  /// The Greek banner's text band in frieze art pixels: the open marble
  /// between the greek-key band (ends row 42) and the bottom rule (row 87),
  /// and between the bust (to column 108) and the right scroll (from 398).
  static const textBand = Rect.fromLTWH(110, 43, 288, 44);

  /// Each pantheon's frieze art (all 431 wide; heights differ) and its own
  /// text band, measured from the art: the open field inside its border
  /// and ornaments, from column 110 (clear of the bust) to the right
  /// ornament.
  static const friezes = {
    'greek': FriezeArt('assets/ui/ui_frieze_greek.png', 98, textBand),
    // Sandstone field: rows 26–78, scarab ornament from column 373.
    'egyptian': FriezeArt(
      'assets/ui/ui_frieze_egyptian.png',
      102,
      Rect.fromLTRB(110, 26, 373, 79),
    ),
    // Slate field: rows 18–72, the right knot from column 348.
    'norse': FriezeArt(
      'assets/ui/ui_frieze_norse.png',
      90,
      Rect.fromLTRB(110, 18, 348, 73),
    ),
    // Lapis panel inside the gold frame: rows 24–77, to column 376.
    'mesopotamian': FriezeArt(
      'assets/ui/ui_frieze_meso.png',
      103,
      Rect.fromLTRB(110, 24, 377, 78),
    ),
  };

  /// Clear art pixels kept between the band's ends and the lettering.
  static const bandPadX = 4.0;

  static FriezeArt friezeFor(String pantheon) =>
      friezes[pantheon] ?? friezes['greek']!;

  /// Units per frieze art pixel on a grid of [physicalScale] physical px
  /// per unit: the art draws at a whole physical scale (rule 8), the
  /// nearest one, ties up (1 on 16:9 at ×2, 1.2 on a 20:9 phone at ×2.5).
  /// The whole banner (art, bust, name and caption) scales with it.
  static double friezeScale(double physicalScale) =>
      snapArtScale(physicalScale) / physicalScale;

  @override
  State<UltOverlay> createState() => _UltOverlayState();

  /// The chain counter's two lines from `home.chain` ("Chain x{n} ·
  /// +{pct}%") split at its separator, the bonus joined to
  /// `home.chain_prompt` with the same separator. The count is upper case
  /// but keeps the multiplier's lower-case x ("CHAIN x2", mockup 09).
  static (String, String) chainLines(Strings t, int n, int pct) {
    final full = t('home.chain', {'n': n, 'pct': pct});
    const sep = ' · ';
    final at = full.indexOf(sep);
    final count = (at < 0 ? full : full.substring(0, at))
        .toUpperCase()
        .replaceAllMapped(RegExp(r'X(\d)'), (m) => 'x${m[1]}');
    final bonus = at < 0 ? '' : full.substring(at + sep.length);
    final prompt = t('home.chain_prompt');
    return (count, bonus.isEmpty ? prompt : '$bonus$sep$prompt');
  }
}

/// A pantheon's Living Frieze art: its height in art pixels (431 wide) and
/// the open field the name and caption are centred in.
class FriezeArt {
  const FriezeArt(this.path, this.height, this.band);
  final String path;
  final double height;
  final Rect band;
}

/// A passive proc's name plaque over its unit (owner, handoff-check Q49):
/// GDD §4.8's ultimate name plaque made smaller and shorter. Ultimates now
/// all use the frieze (Q58); the small plaque is only for procs.
class ProcShow {
  ProcShow(this.casterId, this.nameKey, this.startMs);
  final String casterId;
  final String nameKey;

  /// [BattleRunner.viewMs] when it popped (battle-speed clock).
  final double startMs;
}

/// The passive procs showing now, fed from the runner's events: a unit
/// passive (an `AttackKind.proc` attack whose skill is one of the unit's
/// passives) pops its plaque for 1 s, one per unit at a time, at most
/// three on screen. Burns, poisons, synergies and Blessings have no plaque.
class ProcFeed {
  static const showMs = 1000.0;
  static const maxOnScreen = 3;

  /// The plaque at 84 × 28 (GDD §4.8's ultimate plaque was 100 × 33).
  static const plaqueW = 84.0;
  static const plaqueH = 28.0;

  final List<ProcShow> shows = [];

  void onEvents(BattleRunner r, List<SimEvent> ev) {
    expire(r.viewMs);
    for (final e in ev) {
      if (e is! Attack || e.kind != AttackKind.proc) continue;
      if (shows.length >= maxOnScreen) break;
      if (shows.any((s) => s.casterId == e.actor)) continue;
      final a = r.actor(e.actor);
      final def = a == null ? null : r.content.unitById[a.defId];
      if (def == null) continue;
      for (final sk in def.skills.passives) {
        if (sk.id == e.skillId) {
          shows.add(ProcShow(e.actor, sk.nameKey, r.viewMs));
          break;
        }
      }
    }
  }

  void expire(double nowMs) =>
      shows.removeWhere((s) => nowMs - s.startMs >= showMs);

  void clear() => shows.clear();
}

class _UltOverlayState extends State<UltOverlay> {
  final _cutins = CutinFilter();

  BattleRunner get runner => widget.runner;
  BattleGame get game => widget.game;
  Strings get t => widget.t;
  double get width => widget.width;
  double get uiScale => widget.uiScale;

  static const friezeW = UltOverlay.friezeW;
  static const friezeLeft = UltOverlay.friezeLeft;
  static const friezeTop = UltOverlay.friezeTop;

  @override
  void didUpdateWidget(UltOverlay old) {
    super.didUpdateWidget(old);
    if (!identical(old.runner, widget.runner)) _cutins.reset();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<DisplaySettings>(
      valueListenable: DisplaySettings.instance,
      builder: (_, d, _) {
        final wave = runner.sim.waveIndex;
        // A banner waits for its skill to fire (Q63, Q72: as the slow
        // motion eases back to full speed); a flung one slides out
        // while the new one waits. Banners never stack.
        final shown = [
          for (final s in runner.shows)
            if (_cutins.shows(s, runner, wave, d.cutins) &&
                s.banner &&
                !s.frozen)
              s,
        ];
        final current = shown.where((s) => !s.flung).lastOrNull;
        final flung = shown.where((s) => s.flung).toList();
        final procs = widget.procs;
        procs?.expire(runner.viewMs);
        return IgnorePointer(
          child: Stack(
            children: [
              for (final (i, s) in flung.indexed)
                _frieze(s, ValueKey('frieze-flung-$i')),
              if (current != null) _frieze(current, const ValueKey('frieze-0')),
              if (d.cutins != Cutins.off && procs != null)
                for (final p in procs.shows) ?_procPlaque(p),
              if (runner.chain >= 2) _chain(),
            ],
          ),
        );
      },
    );
  }

  /// Slide in, hold, slide out over the show (scales with battle speed
  /// because ageMs is at battle speed; the ultimate slow motion doesn't
  /// slow it, Q72). Eased, decelerating in and accelerating out, so it
  /// reads as one fluid move rather than a linear jump.
  double _slide(UltShow s) {
    const d = ShowTiming.slideMs;
    final a = s.ageMs;
    if (a < d) return 1 - Curves.easeOutCubic.transform(a / d);
    if (a > ShowTiming.showMs - d) {
      final p = ((a - (ShowTiming.showMs - d)) / d).clamp(0.0, 1.0);
      return Curves.easeInCubic.transform(p);
    }
    return 0;
  }

  Widget _frieze(UltShow s, Key key) {
    // Each pantheon's art at its own height (a fixed 98 stretched the
    // Egyptian, Norse and Mesopotamian art) with its own text band.
    final art = UltOverlay.friezeFor(s.pantheon);
    final img = art.path;
    final off = s.flung ? 0.0 : _slide(s);
    // Mockup 09: art at its own size at (250, 112) on the 960 layout,
    // centred on the grid (Home's tall stage: 120 in from the left on
    // 20:9), its top just under the pediment (which ends at 98). Drawn
    // larger on a fractional grid (k > 1) it keeps its right end at 681,
    // clear of the chain counter.
    final grid = UiGrid.maybeOf(context);
    final k = grid == null ? 1.0 : UltOverlay.friezeScale(grid.physicalScale);
    final fw = friezeW * k;
    final cx = (width - 960) / 2;
    final x0 = k > 1 ? UltOverlay.friezeRight - fw : friezeLeft;
    final left = cx + x0 - off * (width / 2 + fw);
    // A newer ultimate flings this banner off screen (Q63): up and out to
    // the right, turning, over [ShowTiming.flingMs].
    final p = s.flung ? (s.flungMs / ShowTiming.flingMs).clamp(0.0, 1.0) : 0.0;
    final fling = Curves.easeIn.transform(p);
    final top = (friezeTop - fling * 60).roundToDouble();
    final flingX = fling * (width - (cx + x0) + 40);
    final band = art.band;
    // Gods and Primordials: stone to full colour over the first half of
    // the show. Lower tiers show the bust in full colour from the start
    // (owner, handoff-check Q58).
    final colour = s.stoneReveal
        ? (s.ageMs / (ShowTiming.showMs / 2)).clamp(0.0, 1.0)
        : null;
    final tier = t('unit.tier.t${s.tier}');
    final target = _target(s);
    final nameSize = 22 * k;
    // The ui-spec §9 Large-text step on wide phones (10 → 13).
    final captionSize = (grid?.textSize(10) ?? 10) * k;
    return Positioned(
      key: key,
      left: (left + flingX).roundToDouble(),
      top: top,
      width: fw,
      height: art.height * k,
      child: Transform.rotate(
        angle: fling * 0.35,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(child: Kit(img)),
            // The bust breaks out of the banner's left end. The mockup scales
            // it to 112; the 128 sprite stays at a whole scale on the same
            // centre (CLAUDE.md rule 8).
            Positioned(
              left: -20 * k,
              top: -28 * k,
              width: 128 * k,
              height: 128 * k,
              child: _StoneToColour(
                path: 'assets/units/unit_${s.unitId}.png',
                colour: colour,
              ),
            ),
            // Name and caption centred exactly in the open marble band (art
            // rows 43–86 between the key band and the bottom rule, columns
            // 110–398 between the bust and the scroll), with equal padding
            // (ui-spec §2.3): each line is centred on its glyphs, a line too
            // long for the band shrinks to fit rather than run off one side.
            Positioned(
              key: const ValueKey('frieze-band'),
              left: band.left * k,
              top: band.top * k,
              width: band.width * k,
              height: band.height * k,
              // The same clear margin each side, so a long caption that
              // shrinks to fit never touches the ornament.
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: UltOverlay.bandPadX * k,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _BandLine(
                      key: const ValueKey('frieze-name'),
                      text: t(s.skillNameKey).toUpperCase(),
                      style: TextStyle(
                        fontFamily: 'PixelifySans',
                        fontWeight: FontWeight.w700,
                        fontSize: nameSize,
                        height: 1,
                        letterSpacing: 1,
                        color: gold,
                        shadows: const [
                          Shadow(
                            color: Color(0xFF5E3D0F),
                            offset: Offset(0, 2),
                          ),
                          Shadow(color: ink, offset: Offset(1, 0)),
                          Shadow(color: ink, offset: Offset(-1, 0)),
                          Shadow(color: ink, offset: Offset(0, -1)),
                          Shadow(color: ink, offset: Offset(0, 3)),
                        ],
                      ),
                    ),
                    SizedBox(height: 2 * k),
                    _BandLine(
                      key: const ValueKey('frieze-caption'),
                      text: [
                        unitShortName(t, s.unitId),
                        tier,
                        ?target,
                      ].join(' · ').toUpperCase(),
                      style: TextStyle(
                        fontFamily: 'PixelifySans',
                        fontWeight: FontWeight.w600,
                        fontSize: captionSize,
                        height: 1,
                        letterSpacing: .5,
                        color: navy2,
                        shadows: const [
                          Shadow(
                            color: Color(0xFFFFFFFF),
                            offset: Offset(0, 1),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Who the ultimate hits (mockup 09 caption "Zeus · God · all enemies"):
  /// the first effect target of the unit's ultimate, from units.json.
  String? _target(UltShow s) {
    final ult = runner.content.unitById[s.unitId]?.skills.ultimate;
    for (final e in ult?.effects ?? const []) {
      final key = 'tgt.${e.target}';
      if (e.target != null && t.has(key)) {
        final n = e.n;
        return t(key, {
          'n': n == null
              ? ''
              : (n == n.roundToDouble() ? '${n.round()}' : '$n'),
        });
      }
    }
    return null;
  }

  Widget? _procPlaque(ProcShow p) {
    final a = runner.actor(p.casterId);
    if (a == null) return null;
    final screen = game.worldToScreen(a.x, a.y - 120);
    final x = screen.dx / uiScale;
    final y = screen.dy / uiScale;
    // Fades in and out over the banner's slide time, within a 1 s show.
    const d = ShowTiming.slideMs;
    final age = runner.viewMs - p.startMs;
    final fade = age < d
        ? age / d
        : age > ProcFeed.showMs - d
        ? (ProcFeed.showMs - age) / d
        : 1.0;
    return Positioned(
      key: ValueKey('proc-${p.casterId}'),
      left: (x - ProcFeed.plaqueW / 2).roundToDouble(),
      top: math.max(100, y - 16).roundToDouble(),
      child: Opacity(
        opacity: fade.clamp(0.0, 1.0),
        child: Framed(
          image: 'assets/ui/ui_plaque.png',
          width: ProcFeed.plaqueW,
          height: ProcFeed.plaqueH,
          child: PixText(t(p.nameKey), size: 8, color: ink),
        ),
      ),
    );
  }

  Widget _chain() {
    // combat §3.5: link n adds bonus_per_link × n.
    final per = runner.content.combat.constants.chain.bonusPerLink;
    final pct = (runner.chain * per * 100).round();
    final (count, prompt) = UltOverlay.chainLines(t, runner.chain, pct);
    // Mockup 09: a column at (700, 118) on the 960 grid, lines centred on
    // each other: "CHAIN x2" in light gold Silkscreen 16, then "+20% · TAP
    // ANOTHER!" in gold 11.
    return Positioned(
      left: (width - 960) / 2 + 700,
      top: 118,
      child: Column(
        key: const ValueKey('chain'),
        mainAxisSize: MainAxisSize.min,
        children: [
          // A plain column line in the mockup, without the 1-unit lift
          // NumText gives numbers centred in frames.
          Transform.translate(
            offset: const Offset(0, 1),
            child: NumText(count, size: 16, color: const Color(0xFFFFF2B3)),
          ),
          PixText(prompt, size: 11, color: gold),
        ],
      ),
    );
  }
}

/// One line of the banner's text, centred on its glyphs: Flutter adds the
/// letter spacing after every glyph, the last too, so the same space goes
/// before the first; the line box is one em with the font's ascent and
/// descent split evenly in it; a line wider
/// than the band scales down to fit instead of running off one side.
class _BandLine extends StatelessWidget {
  const _BandLine({super.key, required this.text, required this.style});

  final String text;
  final TextStyle style;

  // A 1-em line box with the font's ascent and descent placed evenly in
  // it, so the box's centre is the glyphs' centre.
  static const _even = TextHeightBehavior(
    leadingDistribution: TextLeadingDistribution.even,
  );

  @override
  Widget build(BuildContext context) => FittedBox(
    fit: BoxFit.scaleDown,
    child: Padding(
      padding: EdgeInsets.only(left: style.letterSpacing ?? 0),
      child: Text(
        text,
        maxLines: 1,
        softWrap: false,
        textAlign: TextAlign.center,
        textHeightBehavior: _even,
        style: style,
      ),
    ),
  );
}

/// The unit sprite carved in stone, turning to full colour (GDD §4.8), for
/// Gods and Primordials; with [colour] null (lower tiers) the plain sprite.
class _StoneToColour extends StatelessWidget {
  const _StoneToColour({required this.path, required this.colour});

  final String path;
  final double? colour;

  static const _stone = ColorFilter.matrix(<double>[
    0.30, 0.59, 0.11, 0, 20, //
    0.30, 0.59, 0.11, 0, 16, //
    0.30, 0.59, 0.11, 0, 8, //
    0, 0, 0, 1, 0,
  ]);

  @override
  Widget build(BuildContext context) {
    // A kit picture fills the box the frieze gives it at a whole physical
    // scale (rule 8; a plain Image would sample 2.5 px per pixel on 20:9).
    final img = Kit(path);
    final c = colour;
    if (c == null) return KeyedSubtree(key: const ValueKey('bust'), child: img);
    return Stack(
      children: [
        ColorFiltered(
          key: const ValueKey('bust-stone'),
          colorFilter: _stone,
          child: img,
        ),
        Opacity(opacity: c, child: img),
      ],
    );
  }
}

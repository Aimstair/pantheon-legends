import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';

import '../audio/audio_data.dart';
import '../audio/audio_service.dart';
import '../audio/music_manager.dart';
import '../core/boot.dart';
import 'kit.dart';
import 'portrait_tile.dart';
import 'wide_panel.dart' show artBox, coverArt;
import 'summon_cutscene.dart';

// PL-49 colours used by the summon screens (mockup.css).
const _n2 = Color(0xFF3A3350);
const _n4 = Color(0xFF847C96);
const _n5 = Color(0xFFB3ABC0);
const _n6 = Color(0xFFDCD6E4);
const _g2 = Color(0xFFD4A02A);
const _g3 = Color(0xFFF2D065);
const _g4 = Color(0xFFFFF2B3);
const _f2 = Color(0xFFE0502A);
const _ice2 = Color(0xFF6FB2E0);
const _ice3 = Color(0xFFBFE8FF);

/// The margin each side of a results name inside its cell.
const nameGap = 1.0;

/// The gap between the reveal counter's words (mockup `.ctr` gap 4 px).
const counterGap = 4.0;

/// The tier colour of the reveal stage and card (build_reveal.py `TIER`).
const revealTierColors = {
  1: _n4,
  2: Color(0xFFC4823E),
  3: _n6,
  4: _g3,
  5: Color(0xFFC98CE8),
};

/// One pull as the reveal and the results show it.
class SummonPull {
  const SummonPull(this.result, {required this.isNew});
  final SummonResult result;

  /// The first copy of the unit (not owned before, not earlier in the batch).
  final bool isNew;

  String get unitId => result.unitId;
  int get tier => result.tier;
  bool get shiny => result.shiny;
  bool get fed => result.autoAction == 'fed';
  bool get released => result.autoAction == 'released';
  bool get consumed => fed || released;

  /// Pulls in roll order with their NEW flag.
  static List<SummonPull> of(
    List<SummonResult> results,
    Set<String> ownedBefore,
  ) {
    final seen = {...ownedBefore};
    return [for (final r in results) SummonPull(r, isNew: seen.add(r.unitId))];
  }

  /// Results order (ui-spec §6.6, owner rule): kept units first, rarest
  /// first (shiny, then new, then other kept copies); then consumed copies,
  /// rarest first, fed to Ascension before released. Stable otherwise.
  static List<SummonPull> sorted(List<SummonPull> pulls) {
    int group(SummonPull p) => p.consumed ? 1 : 0;
    int sub(SummonPull p) => p.consumed
        ? (p.fed ? 0 : 1)
        : p.shiny
        ? 0
        : p.isNew
        ? 1
        : 2;
    final idx = [for (var i = 0; i < pulls.length; i++) i];
    idx.sort((a, b) {
      final x = pulls[a], y = pulls[b];
      return [
        group(x) - group(y),
        y.tier - x.tier,
        sub(x) - sub(y),
        a - b,
      ].firstWhere((v) => v != 0, orElse: () => 0);
    });
    return [for (final i in idx) pulls[i]];
  }

  /// With Summon Skip only the rarest pull's cutscene plays (GDD §6.1):
  /// Primordial over God, shiny over normal, then the first rolled. Only
  /// pulls that would play a cutscene count ([cutsceneTiers]; with "New
  /// units only", [newOnly], first copies). Null when none would.
  static SummonPull? rarestCutscene(
    List<SummonPull> pulls,
    List<int> cutsceneTiers, {
    bool newOnly = false,
  }) {
    SummonPull? best;
    for (final p in pulls) {
      if (!cutsceneTiers.contains(p.tier)) continue;
      if (newOnly && !p.isNew) continue;
      if (best == null ||
          p.tier > best.tier ||
          (p.tier == best.tier && p.shiny && !best.shiny)) {
        best = p;
      }
    }
    return best;
  }

  /// The rarest pull of a batch (tier, then shiny, then first rolled), for
  /// the Summon Skip sound when no cutscene plays.
  static SummonPull best(List<SummonPull> pulls) => pulls.reduce(
    (a, b) =>
        b.tier > a.tier || (b.tier == a.tier && b.shiny && !a.shiny) ? b : a,
  );
}

/// CSS `grayscale(1) brightness(b)` for consumed copies (ui-spec §6.6).
ColorFilter greyFilter(double b) => ColorFilter.matrix([
  0.2126 * b, 0.7152 * b, 0.0722 * b, 0, 0, //
  0.2126 * b, 0.7152 * b, 0.0722 * b, 0, 0, //
  0.2126 * b, 0.7152 * b, 0.0722 * b, 0, 0, //
  0, 0, 0, 1, 0,
]);

/// The small pixel padlock on locked buttons and banners (mockup
/// `img/ic/lock.png`; that icon isn't in app/assets yet).
class PixLock extends StatelessWidget {
  const PixLock({super.key, this.size = 12, this.color = _g3});
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: size,
    height: size,
    child: CustomPaint(painter: _LockPainter(color)),
  );
}

class _LockPainter extends CustomPainter {
  _LockPainter(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final u = size.width / 12;
    final p = Paint()
      ..isAntiAlias = false
      ..color = ink;
    final c = Paint()
      ..isAntiAlias = false
      ..color = color;
    // Shackle.
    canvas.drawRect(Rect.fromLTWH(3 * u, 0, 6 * u, 6 * u), p);
    canvas.drawRect(Rect.fromLTWH(4 * u, 1 * u, 4 * u, 5 * u), c);
    canvas.drawRect(Rect.fromLTWH(5 * u, 2 * u, 2 * u, 4 * u), p);
    // Body.
    canvas.drawRect(Rect.fromLTWH(1 * u, 5 * u, 10 * u, 7 * u), p);
    canvas.drawRect(Rect.fromLTWH(2 * u, 6 * u, 8 * u, 5 * u), c);
    canvas.drawRect(Rect.fromLTWH(5 * u, 7 * u, 2 * u, 3 * u), p);
  }

  @override
  bool shouldRepaint(_LockPainter old) => old.color != color;
}

/// Keeps a label at its natural size, shrinking it only if a font runs
/// wider than its frame.
Widget fitLabel(Widget child) => FittedBox(fit: BoxFit.scaleDown, child: child);

/// A kit badge (mockup `.badge3`): flat colour, 2 px ink border, centred.
class SummonBadge extends StatelessWidget {
  const SummonBadge({
    super.key,
    required this.color,
    required this.width,
    required this.height,
    required this.child,
  });
  final Color color;
  final double width;
  final double height;
  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      color: color,
      border: Border.all(color: ink, width: 2),
    ),
    child: Center(child: fitLabel(child)),
  );
}

/// A cost on a summon button (mockup 03 / 04 `.N` 14 px, lifted 1): ink
/// text on gold carries no outline, white text on navy keeps it.
Widget costNumber(String text, {required Color color, double size = 14}) =>
    Transform.translate(
      offset: const Offset(0, -1),
      child: Text(
        text,
        maxLines: 1,
        softWrap: false,
        style: TextStyle(
          fontFamily: 'Silkscreen',
          fontWeight: FontWeight.w400,
          fontSize: size,
          height: 1.0,
          color: color,
          shadows: color == ink
              ? null
              : const [
                  Shadow(color: ink, offset: Offset(1, 0)),
                  Shadow(color: ink, offset: Offset(-1, 0)),
                  Shadow(color: ink, offset: Offset(0, 1)),
                  Shadow(color: ink, offset: Offset(0, -1)),
                ],
        ),
      ),
    );

/// Plain Pixelify label (mockup `.L` without the outline).
class _Label extends StatelessWidget {
  const _Label(this.text, {this.size = 10});
  final String text;
  final double size;

  @override
  Widget build(BuildContext context) => Text(
    text.toUpperCase(),
    maxLines: 1,
    softWrap: false,
    style: TextStyle(
      fontFamily: 'PixelifySans',
      fontWeight: FontWeight.w600,
      fontSize: size,
      height: 1,
      color: cream,
    ),
  );
}

/// A badge label whose glyphs the pixel fonts lack, composed from art
/// (mockup 04 / 33 "→ ★"): "→" is a pixel arrow, "★" the kit's 9 px
/// `star_on` at 1×, a space a 3 px gap; other runs are plain labels.
Widget glyphLabel(String text, {double size = 10}) {
  final parts = <Widget>[];
  final run = StringBuffer();
  void flush() {
    if (run.isEmpty) return;
    parts.add(_Label(run.toString(), size: size));
    run.clear();
  }

  for (final ch in text.runes.map(String.fromCharCode)) {
    switch (ch) {
      case '→':
        flush();
        parts.add(const PixArrow(key: ValueKey('glyph_arrow')));
      case '★':
        flush();
        parts.add(
          Kit(
            Kit.built('star_on'),
            key: const ValueKey('glyph_star'),
            width: 9,
            height: 9,
          ),
        );
      case ' ':
        flush();
        parts.add(const SizedBox(width: 3));
      default:
        run.write(ch);
    }
  }
  flush();
  return Row(mainAxisSize: MainAxisSize.min, children: parts);
}

/// A white 8 × 7 pixel arrow pointing right, drawn on the 1-unit grid.
class PixArrow extends StatelessWidget {
  const PixArrow({super.key, this.color = cream});
  final Color color;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 8,
    height: 7,
    child: CustomPaint(painter: _ArrowPainter(color)),
  );
}

class _ArrowPainter extends CustomPainter {
  _ArrowPainter(this.color);
  final Color color;

  // Rows of the arrow: start column and width of each filled run.
  static const _rows = [(4, 1), (4, 2), (4, 3), (0, 8), (4, 3), (4, 2), (4, 1)];

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..isAntiAlias = false
      ..color = color;
    for (final (y, (x, w)) in _rows.indexed) {
      canvas.drawRect(
        Rect.fromLTWH(x.toDouble(), y.toDouble(), w.toDouble(), 1),
        p,
      );
    }
  }

  @override
  bool shouldRepaint(_ArrowPainter old) => old.color != color;
}

/// The outcome badge of a pull: NEW (red), "→ ★" (gold, fed to Ascension),
/// "+N" with the Essence icon (ice, released).
Widget? outcomeBadge(Strings t, SummonPull p, {required double h}) {
  final size = h >= 20 ? 10.0 : 12.0;
  if (p.released) {
    final parts = t('summon.results.tag_essence', {
      'n': p.result.releaseEssence,
    }).split('{icon:essence}');
    return SummonBadge(
      key: const ValueKey('badge_released'),
      color: _ice2,
      width: h >= 20 ? 40 : 42,
      height: h,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          NumText(parts.first.trim(), size: 12),
          const SizedBox(width: 2),
          const Kit(
            'assets/icons/cur_divine_essence.png',
            width: 16,
            height: 16,
          ),
        ],
      ),
    );
  }
  if (p.fed) {
    return SummonBadge(
      key: const ValueKey('badge_fed'),
      color: _g2,
      width: 36,
      height: h,
      child: glyphLabel(t('summon.results.tag_feed'), size: size),
    );
  }
  if (p.isNew) {
    return SummonBadge(
      key: const ValueKey('badge_new'),
      color: _f2,
      width: 36,
      height: h,
      child: _Label(t('summon.results.tag_new'), size: size),
    );
  }
  return null;
}

// ---------------------------------------------------------------- reveal

/// The reveal stage's glow (mockup 32): `radial-gradient(ellipse 360px
/// 300px at 480px 250px, tier, ink 70%)` on the 960 × 540 stage. The circle
/// has the 300 px vertical radius and is stretched ×1.2 across.
RadialGradient revealGlow(Color tier) => RadialGradient(
  center: const Alignment(0, (250 - 270) / 270),
  radius: 300 / 540,
  stops: const [0, 0.7],
  colors: [tier, ink],
  transform: const _StretchX(360 / 300, 250 / 540),
);

/// Scales a gradient across by [sx] about its centre ([cy] of the height).
class _StretchX extends GradientTransform {
  const _StretchX(this.sx, this.cy);
  final double sx;
  final double cy;

  @override
  Matrix4 transform(Rect bounds, {TextDirection? textDirection}) {
    final x = bounds.center.dx, y = bounds.top + bounds.height * cy;
    return Matrix4.identity()
      ..translateByDouble(x, y, 0, 1)
      ..scaleByDouble(sx, 1, 1, 1)
      ..translateByDouble(-x, -y, 0, 1);
  }
}

/// One-by-one reveal (ui-spec §6.6, mockup 32): one tier-framed card per
/// pull on a dark stage, tap anywhere for the next. A God or Primordial plays
/// its cutscene in its turn instead of a card (with "New units only", only
/// for a first copy). Top-right: the locked "Skip · Pass" button, or for a
/// pass owner with Summon Skip off a working Skip ([onSkip]).
///
/// Auto-summon ([onMore]): each tap after the last card asks for the next
/// pull, rolled as it is revealed; the counter shows the running count and
/// a Stop button ([onStop]) ends the run.
class SummonReveal extends StatefulWidget {
  const SummonReveal({
    super.key,
    required this.pulls,
    required this.content,
    required this.t,
    required this.onFinished,
    this.hintText,
    this.hintName,
    this.onSkipLocked,
    this.onSkip,
    this.newUnitsOnly = false,
    this.onMore,
    this.onStop,
    this.initialIndex = 0,
  });

  final List<SummonPull> pulls;
  final Content content;
  final Strings t;
  final VoidCallback onFinished;

  /// Pythia's hint on the Demigod's card (ftue T3b, `ftue.summon.result`).
  final String? hintText;

  /// Name on the hint's plaque (Pythia).
  final String? hintName;

  /// Tapping the locked "Skip · Pass" button.
  final VoidCallback? onSkipLocked;

  /// A working Skip (pass owned, Summon Skip off): jumps to the results.
  /// Null shows the locked button.
  final VoidCallback? onSkip;

  /// Settings → Summon cutscenes: New units only (GDD §6.1): a duplicate
  /// God or Primordial gets the short card reveal.
  final bool newUnitsOnly;

  /// Auto-summon: appends the next pull to [pulls] and returns true, or
  /// returns false when the run is over (stop hit, Offerings out).
  final bool Function()? onMore;

  /// Auto-summon's Stop button.
  final VoidCallback? onStop;
  final int initialIndex;

  @override
  State<SummonReveal> createState() => SummonRevealState();
}

class SummonRevealState extends State<SummonReveal>
    with SingleTickerProviderStateMixin {
  late int index = widget.initialIndex;

  /// Entry: a tier-colour flash and the card pops in from 85 % over the
  /// first 0.3 s; a consumed copy then shows 0.3 s in colour before the grey
  /// and the stamp land with `summon_card_settle` (ui-spec §6.6).
  late final AnimationController _entry =
      AnimationController(
          vsync: this,
          duration: const Duration(milliseconds: 600),
        )
        ..addStatusListener(_onEntryStatus)
        ..forward();

  SummonPull get pull => widget.pulls[index];

  List<int> get _cutsceneTiers => widget.content.gacha.cutscenes.tiers;

  int get _primordialTier =>
      widget.content.gacha.tierRates.keys.reduce(math.max);

  /// A God or Primordial plays its cutscene, unless "New units only" is on
  /// and this is a duplicate (GDD §6.1).
  bool get isCutscene =>
      _cutsceneTiers.contains(pull.tier) &&
      (!widget.newUnitsOnly || pull.isNew);

  /// True once a consumed copy's grey and stamp have landed.
  bool get settled => _entry.value >= 1;

  @override
  void initState() {
    super.initState();
    _onEntry();
  }

  void _onEntryStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed && pull.consumed && !isCutscene) {
      AudioService.instance.sfx?.play('summon_card_settle');
    }
  }

  /// A card enters: its tier's sounds (audio.md §5) and haptic (§7). The
  /// God and Primordial cutscenes play their own cue sheet and haptic on
  /// their first flash.
  void _onEntry() {
    if (isCutscene) return;
    final p = pull;
    playSummonHaptic(p.tier, primordialTier: _primordialTier, shiny: p.shiny);
    final audio = AudioService.instance;
    if (_cutsceneTiers.contains(p.tier)) {
      // Short reveal of a duplicate God / Primordial: its stinger, not the
      // full cue sheet.
      audio.music?.revealSting(
        p.tier >= _primordialTier
            ? MusicIds.summonPrimordial
            : MusicIds.summonGod,
      );
      audio.sfx?.play('summon_card_settle');
      if (p.shiny) {
        audio.music?.revealSting(MusicIds.summonShiny, replace: false);
        audio.sfx?.play('summon_shiny_sparkle');
      }
      return;
    }
    audio.ui.summonCard(
      SummonTier.values[(p.tier - 1).clamp(0, SummonTier.values.length - 1)],
      shiny: p.shiny,
    );
  }

  @override
  void dispose() {
    _entry.dispose();
    super.dispose();
  }

  void next() {
    if (index + 1 >= widget.pulls.length) {
      final more = widget.onMore?.call() ?? false;
      if (!more || index + 1 >= widget.pulls.length) {
        widget.onFinished();
        return;
      }
    }
    setState(() => index++);
    _entry.forward(from: 0);
    _onEntry();
  }

  @override
  Widget build(BuildContext context) {
    final p = pull;
    if (isCutscene) {
      return SummonCutscene(
        key: ValueKey('cutscene_$index'),
        unit: widget.content.unitById[p.unitId]!,
        shiny: p.shiny,
        t: widget.t,
        skipAfterS: widget.content.gacha.cutscenes.skipAfterS,
        onDone: next,
      );
    }
    final auto = widget.onMore != null;
    final t = widget.t;
    final glow = revealTierColors[p.tier] ?? _n4;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: next,
      child: ColoredBox(
        color: ink,
        // Revised Q59 (round 2 phone check): the reveal is a fixed
        // composition, so it lays out on the tall stage — 540 units at a
        // whole ×2 on 1080p phones, mockup 32 centred across the wider
        // grid ([UiGrid.sideInset]), small text one step up. On the
        // 960 × 432 grid the ×2.5 scale snapped the card's pixel art to ×3,
        // pushing the frame, counter and NEW tag off screen.
        child: UiStage.tall(
          gridBuilder: (context, grid) {
            final ox = grid.sideInset;
            final oy = math.max(0.0, (grid.height - 540) / 2);
            final dy = grid.height - 540;
            return AnimatedBuilder(
              animation: _entry,
              builder: (context, _) {
                final e = (_entry.value * 2).clamp(0.0, 1.0);
                final done = settled;
                final sc = 0.85 + 0.15 * (1 - math.pow(1 - e, 3));
                return Stack(
                  children: [
                    // Stage: soft radial glow in the tier colour.
                    Positioned.fill(
                      child: DecoratedBox(
                        key: const ValueKey('reveal_glow'),
                        decoration: BoxDecoration(
                          gradient: revealGlow(
                            (p.consumed ? const Color(0xFF5C5470) : glow)
                                .withValues(alpha: p.consumed ? 0.13 : 0.2),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      key: const ValueKey('reveal_counter_plaque'),
                      left: ox + 420,
                      top: oy + 30,
                      child: Framed(
                        image: Kit.built('plq_120x24'),
                        width: 120,
                        height: 24,
                        child: _counter(
                          auto
                              ? fmtNum(index + 1)
                              : t('summon.reveal.counter', {
                                  'n': index + 1,
                                  'total': widget.pulls.length,
                                }),
                        ),
                      ),
                    ),
                    Positioned(
                      key: const ValueKey('reveal_card'),
                      left: ox + 330 - 20,
                      top: oy + 54,
                      child: Opacity(
                        opacity: e.clamp(0.0, 1.0),
                        child: Transform.scale(
                          scale: sc,
                          filterQuality: FilterQuality.none,
                          child: SizedBox(
                            width: 340,
                            height: 412,
                            child: _card(grid, p, done),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      key: const ValueKey('reveal_tap'),
                      left: ox + 330,
                      width: 300,
                      top: oy + 470,
                      child: Center(
                        child: PixText(
                          t('summon.reveal.tap'),
                          size: 15,
                          color: _n5,
                        ),
                      ),
                    ),
                    Positioned(
                      left: ox + 790,
                      top: oy + 20,
                      child: widget.onSkip != null
                          ? KitButton(
                              key: const ValueKey('skip'),
                              color: 'stone',
                              width: 150,
                              height: 46,
                              onTap: widget.onSkip,
                              child: PixText(
                                t('summon.reveal.skip'),
                                size: 14,
                                color: _n6,
                              ),
                            )
                          : _lockedSkip(t),
                    ),
                    if (widget.onStop != null) ...[
                      Positioned(
                        left: ox + 20,
                        top: 482 + dy,
                        child: PixText(
                          t('summon.auto.running', {'done': fmtNum(index + 1)}),
                          size: 13,
                          color: _n5,
                          upper: false,
                        ),
                      ),
                      Positioned(
                        left: ox + 790,
                        top: 470 + dy,
                        child: KitButton(
                          key: const ValueKey('auto_stop'),
                          color: 'navy',
                          width: 150,
                          height: 48,
                          onTap: widget.onStop,
                          child: PixText(t('summon.auto.stop'), size: 15),
                        ),
                      ),
                    ],
                    if (widget.hintText != null && p.tier == 3)
                      Positioned(
                        left: ox + 20,
                        top: oy + 20,
                        child: HintBubble(
                          text: widget.hintText!,
                          name: widget.hintName,
                        ),
                      ),
                    // Tier-colour flash on entry.
                    if (e < 1)
                      Positioned.fill(
                        child: IgnorePointer(
                          child: ColoredBox(
                            color: glow.withValues(
                              alpha: math.max(0, 0.55 * (1 - e * 1.6)),
                            ),
                          ),
                        ),
                      ),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }

  /// "4 / 10" (32-summon-reveal.html): the mockup's `.ctr` lays the
  /// spans out as flex items 4 px apart, so each space is narrowed from
  /// Silkscreen's 0.5 em (7.5 px at 15) to 4 px. Silkscreen 15 px g4.
  Widget _counter(String text) => Transform.translate(
    offset: const Offset(0, -1),
    child: Text(
      text,
      key: const ValueKey('reveal_counter'),
      maxLines: 1,
      softWrap: false,
      style: const TextStyle(
        fontFamily: 'Silkscreen',
        fontWeight: FontWeight.w400,
        fontSize: 15,
        height: 1.0,
        wordSpacing: counterGap - 15 * 0.5,
        color: _g4,
        shadows: [
          Shadow(color: ink, offset: Offset(1, 0)),
          Shadow(color: ink, offset: Offset(-1, 0)),
          Shadow(color: ink, offset: Offset(0, 1)),
          Shadow(color: ink, offset: Offset(0, -1)),
        ],
      ),
    ),
  );

  /// The locked "Skip · Pass" stone button (no pass): tapping it calls
  /// [SummonReveal.onSkipLocked].
  Widget _lockedSkip(Strings t) => GestureDetector(
    key: const ValueKey('skip_locked'),
    onTap: widget.onSkipLocked ?? () {},
    child: Framed(
      image: Kit.built('btn_stone_150x46'),
      width: 150,
      height: 46,
      lip: 3,
      child: fitLabel(
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const PixLock(size: 14),
            const SizedBox(width: 6),
            PixText(t('summon.reveal.skip_locked'), size: 14, color: _n6),
          ],
        ),
      ),
    ),
  );

  /// The card, laid out 20 px inside a 340 × 412 box (room for the shiny
  /// mark and the NEW badge over the frame's corners). A consumed copy turns
  /// grey and gets its stamp once [settled].
  Widget _card(UiGrid grid, SummonPull p, bool settled) {
    final t = widget.t;
    const fx = 20.0, fy = 20.0, fw = 300.0, fh = 372.0;
    final glow = revealTierColors[p.tier] ?? _n4;
    // Gods and Primordials have 256 px showcase art; the rest use their
    // 128 px sprite, drawn at exactly ×2 in the same 256 box.
    final big = p.tier >= 4;
    // The largest whole art scale that fits the 256 box (×2.5 phones draw
    // the 256 px showcase art at ×2 physical, not ×3 past the frame).
    final art = artBox(grid, big ? 256 : 128, 256, atMost: true);
    final sprite =
        'assets/units/unit_${p.unitId}${big ? '_256' : ''}'
        '${p.shiny ? '_shiny' : ''}.png';
    final tierName = [
      t('unit.tier.t${p.tier}'),
      if (p.shiny) t('summon.cut.shiny'),
    ].join(' · ');
    const px = fx + 20, py = fy + fh - 74 - 20;
    const star = 18.0; // star_on is 9 px: ×2 (whole-number scaling)
    final card = Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned(
          key: const ValueKey('reveal_frame'),
          left: fx,
          top: fy,
          child: Kit(
            Kit.built('rv_frame_t${p.tier.clamp(1, 4)}'),
            width: fw,
            height: fh,
          ),
        ),
        Positioned(
          left: fx + 4,
          top: fy + 4,
          width: fw - 8,
          height: fh - 8,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0, -0.24),
                radius: 0.62,
                colors: [
                  glow.withValues(alpha: 0x55 / 255),
                  glow.withValues(alpha: 0),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          left: fx + (fw - art) / 2,
          top: fy + 2 + 256 - art,
          child: Kit(sprite, width: art, height: art),
        ),
        if (p.shiny) ..._sparkles(fx, fy),
        for (var i = 0; i < 5; i++)
          Positioned(
            left: fx + fw / 2 - 48 + i * 20 - 1,
            top: py - 26 - 1,
            child: Kit(
              Kit.built(i < p.tier ? 'star_on' : 'star_off'),
              width: star,
              height: star,
            ),
          ),
        Positioned(
          left: px,
          top: py,
          child: Kit(Kit.built('rv_plate'), width: 260, height: 74),
        ),
        Positioned(
          left: px,
          top: py + 8,
          width: 260,
          height: 30,
          child: Center(child: PixText(t('unit.${p.unitId}.name'), size: 20)),
        ),
        Positioned(
          left: px,
          top: py + 40,
          width: 260,
          height: 24,
          child: Center(
            child: fitLabel(PixText(tierName, size: 14, color: glow)),
          ),
        ),
      ],
    );
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned.fill(
          child: p.consumed && settled
              ? ColorFiltered(colorFilter: greyFilter(0.62), child: card)
              : card,
        ),
        if (p.consumed)
          Positioned.fill(
            child: Opacity(
              opacity: settled ? 1 : 0,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  if (p.released) ...[
                    Positioned(
                      left: fx,
                      top: fy,
                      child: Kit(
                        Kit.built('crack_card'),
                        width: fw,
                        height: fh,
                      ),
                    ),
                    for (final (dx, dy, k) in const [
                      (60.0, 40.0, 8.0),
                      (230.0, 70.0, 10.0),
                      (196.0, 20.0, 6.0),
                      (92.0, 110.0, 7.0),
                      (262.0, 150.0, 6.0),
                      (36.0, 170.0, 9.0),
                    ])
                      Positioned(
                        left: fx + dx,
                        top: fy + dy - 30,
                        child: Transform.rotate(
                          angle: math.pi / 4,
                          child: Container(
                            width: k,
                            height: k,
                            decoration: BoxDecoration(
                              color: _ice3.withValues(alpha: 0.9),
                              border: Border.all(
                                color: const Color(0xFF3A6F9E),
                                width: 2,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                  if (p.consumed) _stamp(p, fx, fy, fw),
                ],
              ),
            ),
          ),
        if (p.shiny)
          Positioned(
            left: fx - 12,
            top: fy - 12,
            child: Kit(Kit.built('shiny_mark_35'), width: 35, height: 35),
          ),
        if (p.isNew)
          Positioned(
            left: fx + 244,
            top: fy - 12,
            child: SummonBadge(
              key: const ValueKey('reveal_new'),
              color: _f2,
              width: 52,
              height: 24,
              child: _Label(t('summon.results.tag_new'), size: 14),
            ),
          ),
      ],
    );
  }

  List<Widget> _sparkles(double fx, double fy) => [
    for (final (dx, dy, k) in const [
      (40.0, 60.0, 10.0),
      (250.0, 90.0, 8.0),
      (70.0, 190.0, 7.0),
      (232.0, 200.0, 10.0),
      (150.0, 40.0, 6.0),
    ])
      Positioned(
        left: fx + dx,
        top: fy + dy,
        child: Transform.rotate(
          angle: math.pi / 4,
          child: Container(width: k, height: k, color: cream),
        ),
      ),
  ];

  /// The stamp across a consumed copy's card: 280 × 70, rotated -8°, at
  /// card y +128 (ui-spec §6.6).
  Widget _stamp(SummonPull p, double fx, double fy, double fw) {
    final t = widget.t;
    final rel = p.released;
    final col = rel ? _ice2 : _g2;
    final edge = rel ? _ice3 : _g4;
    return Positioned(
      left: fx + 10,
      top: fy + 128,
      child: Transform.rotate(
        key: ValueKey(rel ? 'stamp_released' : 'stamp_fed'),
        angle: -8 * math.pi / 180,
        child: Container(
          width: fw - 20,
          height: 70,
          decoration: BoxDecoration(
            color: col.withValues(alpha: 0.9),
            border: Border.all(color: ink, width: 3),
          ),
          foregroundDecoration: BoxDecoration(
            border: Border.all(color: edge, width: 2),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              fitLabel(
                PixText(
                  t(
                    rel
                        ? 'summon.reveal.stamp_released'
                        : 'summon.reveal.stamp_fed',
                  ),
                  size: 22,
                ),
              ),
              const SizedBox(height: 4),
              fitLabel(
                PixText(
                  rel
                      ? t('summon.reveal.stamp_released_sub', {
                          'n': p.result.releaseEssence,
                        })
                      : t('summon.reveal.stamp_fed_sub', {
                          'unit': t('unit.${p.unitId}.name'),
                        }),
                  size: 15,
                  upper: false,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------- results

/// Results grid (ui-spec §6.6): x10 (mockup 04) — 5 × 2 grid; x100 and
/// auto-summon (mockup 33) — 10 per row in 92-wide cells, scrolling. Every
/// pull is a roster-size card with its name (owner Q61, superseding the
/// mockups' 72 and 56 px tiles). World background, ribbon, outcome badges,
/// summary plaque, Again (gold) and Done (navy).
class SummonResultsView extends StatefulWidget {
  const SummonResultsView({
    super.key,
    required this.pulls,
    required this.t,
    required this.againCost,
    required this.onDone,
    this.onAgain,
    this.againAfford = true,
    this.title,
    this.list = false,
    this.againLabel,
    this.maxStars,
  });

  /// Star slots on each card (gacha.json: the highest Ascension star);
  /// null draws none.
  final int? maxStars;

  /// In roll order; the view sorts them.
  final List<SummonPull> pulls;
  final Strings t;
  final int againCost;
  final VoidCallback onDone;

  /// Null hides nothing but disables Again (tutorial, or not unlocked).
  final VoidCallback? onAgain;
  final bool againAfford;

  /// Ribbon text; defaults to the x10 / x100 titles (auto-summon passes its
  /// title with the total).
  final String? title;

  /// The x100 list layout whatever the count (auto-summon, ui-spec §6.6).
  final bool list;

  /// Again's label; defaults to "Again x{n}".
  final String? againLabel;

  @override
  State<SummonResultsView> createState() => _SummonResultsViewState();
}

class _SummonResultsViewState extends State<SummonResultsView> {
  final _scroll = ScrollController();
  late final sorted = SummonPull.sorted(widget.pulls);

  bool get big => widget.list || widget.pulls.length > 10;

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.t;
    final n = widget.pulls.length;
    final fed = sorted.where((p) => p.fed).length;
    final released = sorted.where((p) => p.released).toList();
    final essence = released.fold<int>(
      0,
      (a, p) => a + p.result.releaseEssence,
    );
    return Scaffold(
      backgroundColor: ink,
      // Q59 grid, 960 wide and 432–720 tall: mockups 04 and 33 at 540. The
      // summary and buttons keep to the bottom edge; the x10 rows pull up
      // and close in, the x100 list shows fewer rows and scrolls.
      body: UiStage.grid(
        gridBuilder: (context, grid) {
          final k = (grid.shortBy / 108).clamp(0.0, 1.0);
          double lerp(double a, double b) => a + (b - a) * k;
          final dy = grid.height - 540;
          final ribbonY = big ? 16.0 : lerp(30, 12);
          final summaryY = (big ? 434.0 : 412.0) + dy;
          final btnY = (big ? 476.0 : 462.0) + dy;
          return Stack(
            children: [
              // The Othrys plaza (mockups 04 / 33: img/bg_othrys_960.png),
              // drawn at ×1.5 (whole-number on device), dimmed 70 %.
              coverArt(
                'assets/backgrounds/bg_othrys_b.png',
                boxW: grid.width,
                boxH: grid.height,
                left: -120,
                top: 0,
              ),
              Positioned.fill(
                child: ColoredBox(color: ink.withValues(alpha: 0.7)),
              ),
              Positioned(
                left: 350,
                top: ribbonY,
                child: Framed(
                  image: Kit.built('plq_ribbon_260x34'),
                  width: 260,
                  height: 34,
                  child: PixText(
                    widget.title ??
                        t(
                          n == 100
                              ? 'summon.results.title_x100'
                              : 'summon.results.title',
                        ),
                    size: 16,
                    color: _g4,
                  ),
                ),
              ),
              if (big)
                ..._list(grid, summaryY - 8 - 62)
              else
                ..._grid(grid, lerp(104, 58), lerp(150, 120)),
              Positioned(
                key: const ValueKey('results_summary'),
                left: 230,
                top: summaryY,
                child: Framed(
                  image: Kit.built('row_500x34'),
                  width: 500,
                  height: 34,
                  child: fitLabel(
                    PixText(
                      t('summon.results.summary', {
                        'new': sorted.where((p) => p.isNew).length,
                        'fed': fed,
                        'released': released.length,
                        'essence': fmtNum(essence),
                      }),
                      size: 11,
                      upper: false,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 280,
                top: btnY,
                child: SizedBox(
                  width: 200,
                  height: 56,
                  child: Center(
                    child: KitButton.std(
                      key: const ValueKey('summon_again'),
                      color: 'gold',
                      wide: true,
                      onTap: widget.againAfford ? widget.onAgain : null,
                      child: fitLabel(
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            PixText(
                              widget.againLabel ??
                                  t('summon.results.again', {'n': n}),
                              size: 15,
                              color: ink,
                            ),
                            const SizedBox(height: 3),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Kit(
                                  'assets/icons/cur_offerings.png',
                                  width: 16,
                                  height: 16,
                                ),
                                const SizedBox(width: 3),
                                costNumber(
                                  fmtNum(widget.againCost),
                                  color: widget.againAfford
                                      ? ink
                                      : const Color(0xFFFF6A5A),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 500,
                top: btnY + 2,
                child: SizedBox(
                  width: 180,
                  height: 52,
                  child: Center(
                    child: KitButton.std(
                      key: const ValueKey('summon_done'),
                      color: 'navy',
                      onTap: widget.onDone,
                      child: PixText(t('common.done'), size: 15),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  /// x10: rows of up to 5, cells 160 apart, centred on x 480 (mockup 04:
  /// tiles at x 124 + 160 i, rows at y 112 and 262).
  List<Widget> _grid(UiGrid grid, double top, double step) {
    final out = <Widget>[];
    for (var i = 0; i < sorted.length; i++) {
      final row = i ~/ 5;
      final k = math.min(5, sorted.length - row * 5);
      final cx = 480 + ((i % 5) - (k - 1) / 2) * 160;
      out.add(
        Positioned(
          left: cx - 70,
          top: top + row * step,
          child: _tile(sorted[i], cell: 140, small: false),
        ),
      );
    }
    return out;
  }

  /// One pull at the roster card size (owner Q61): the shared
  /// [PortraitTile] (tier rim, face window, every star slot — a new copy
  /// at 0★ shows them empty, Q62 — and the name under it, on one line
  /// inside the [cell] less a [nameGap] each side), with the outcome
  /// badge, the shiny rim, sparkles and mark, the crack on released copies
  /// and greyscale on consumed ones. [small] is the x100 list's cell.
  Widget _tile(SummonPull p, {required double cell, required bool small}) {
    final t = widget.t;
    const ty = 8.0;
    final tx = (cell - tileCardW) / 2;
    final badge = outcomeBadge(t, p, h: small ? 18 : 20);
    final keptGlow = !p.consumed && p.tier >= 3 && small;
    final nameW = cell - 2 * nameGap;
    return SizedBox(
      key: ValueKey('tile_${p.unitId}'),
      width: cell,
      height: ty + tileFullH(null),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          if (keptGlow)
            Positioned(
              left: cell / 2 - 44,
              top: ty - 6,
              child: Container(
                width: 88,
                height: 88,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    stops: [0, 0.7],
                    colors: [Color(0x80F2D065), Color(0x00F2D065)],
                  ),
                ),
              ),
            ),
          // Shiny glow sits behind the card so the art stays visible.
          if (p.shiny)
            Positioned(
              left: tx,
              top: ty,
              child: Container(
                width: tileCardW,
                height: tileCardH,
                decoration: const BoxDecoration(
                  boxShadow: [BoxShadow(color: _ice3, blurRadius: 8)],
                ),
              ),
            ),
          Positioned(
            left: nameGap,
            top: ty,
            width: nameW,
            height: tileFullH(null),
            child: PortraitTile(
              tier: p.tier,
              art72: rosterTileArt(p.unitId, shiny: p.shiny),
              name: unitShortName(t, p.unitId),
              nameW: nameW,
              nameKey: ValueKey('name_${p.unitId}'),
              nameColor: p.consumed ? _n4 : cream,
              stars: widget.maxStars == null ? null : 0,
              maxStars: widget.maxStars ?? 0,
              grey: p.consumed,
              overlays: [
                if (p.released)
                  Positioned(
                    left: 4,
                    top: 4,
                    child: Kit(Kit.built('crack_56'), width: 56, height: 56),
                  ),
                if (p.shiny) ...[
                  Positioned.fill(
                    child: Container(
                      key: const ValueKey('shiny_rim'),
                      decoration: BoxDecoration(
                        border: Border.all(color: cream, width: 2),
                      ),
                    ),
                  ),
                  for (final (sx, sy, k) in const [
                    (8.0, 9.0, 7.0),
                    (48.0, 16.0, 6.0),
                    (39.0, 42.0, 8.0),
                    (14.0, 44.0, 5.0),
                  ])
                    Positioned(
                      left: sx,
                      top: sy,
                      child: Transform.rotate(
                        angle: math.pi / 4,
                        child: Container(width: k, height: k, color: cream),
                      ),
                    ),
                  Positioned(
                    left: -11,
                    top: -11,
                    child: Kit(
                      Kit.built('shiny_mark_27'),
                      width: 27,
                      height: 27,
                    ),
                  ),
                ],
                if (badge != null)
                  Positioned(
                    left: small ? (p.released ? 24 : 30) : 34,
                    top: small ? -6 : -8,
                    child: badge,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// x100 / auto-summon: 916 × 364 at x 20, y 62; 10 per row in 92 × 84
  /// cells; fade on the bottom edge and a gold scrollbar at x 942.
  List<Widget> _list(UiGrid grid, double viewH) {
    final rows = (sorted.length / 10).ceil();
    // Roster-size cards (Q61): taller rows than the mockup's 84, so the
    // list scrolls more.
    final rowH = 8 + tileFullH(null) + 4;
    final contentH = rows * rowH + 12;
    return [
      Positioned(
        key: const ValueKey('results_list'),
        left: 20,
        top: 62,
        width: 916,
        height: viewH,
        child: ClipRect(
          child: Stack(
            children: [
              Positioned.fill(
                child: SingleChildScrollView(
                  key: const ValueKey('results_scroll'),
                  controller: _scroll,
                  child: SizedBox(
                    width: 916,
                    height: contentH,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        for (var i = 0; i < sorted.length; i++)
                          Positioned(
                            left: (i % 10) * 92.0,
                            top: 4.0 + (i ~/ 10) * rowH,
                            child: _tile(sorted[i], cell: 92, small: true),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                height: 40,
                child: IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          ink.withValues(alpha: 0),
                          ink.withValues(alpha: 0.85),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      Positioned(
        left: 942,
        top: 62,
        child: Container(
          width: 6,
          height: viewH,
          decoration: BoxDecoration(
            color: ink.withValues(alpha: 0.6),
            border: Border.all(color: _n2),
          ),
        ),
      ),
      Positioned(
        left: 942,
        top: 62,
        child: ListenableBuilder(
          listenable: _scroll,
          builder: (context, _) {
            final thumb = math.min(viewH, viewH * viewH / contentH);
            final max = math.max(1.0, contentH - viewH);
            final off = _scroll.hasClients ? _scroll.offset : 0.0;
            return Transform.translate(
              offset: Offset(0, (viewH - thumb) * (off / max).clamp(0.0, 1.0)),
              child: Container(
                width: 6,
                height: thumb,
                decoration: BoxDecoration(
                  color: _g3,
                  border: Border.all(color: ink),
                ),
              ),
            );
          },
        ),
      ),
    ];
  }
}

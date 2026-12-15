import 'package:flutter/material.dart';
import 'package:pl_sim/pl_sim.dart';

import '../core/boot.dart';
import '../state/game.dart';
import 'kit.dart';
import 'reward_fly.dart';
import 'transitions.dart';

/// What the player picked on a result modal. [backToMap] is the clear
/// modal's "Back to map" (ui-spec §6.16).
enum ResultChoice { next, repeat, revive, retreat, backToMap }

String _clock(int ticks, int tickMs) {
  final s = ticks * tickMs ~/ 1000;
  return '${s ~/ 60}:${(s % 60).toString().padLeft(2, '0')}';
}

const _n5 = Color(0xFFB3ABC0);
const _g1 = Color(0xFF9A6A1C);
const _g4 = Color(0xFFFFF2B3);
const _g2 = Color(0xFFD4A02A);
const _f2 = Color(0xFFE0502A);

/// The kit's label letter spacing, 0.5 (`.L` in the mockups).
Widget _spaced(Widget child) => DefaultTextStyle.merge(
  style: const TextStyle(letterSpacing: 0.5),
  child: child,
);

/// The modal barrier of the mockups: ink at 62 % (`rgba(13,11,20,.62)`).
const modalBarrier = modalScrim;

/// An act's name for display: strings.md marks boss acts as
/// "**Gorgon's Garden** (Medusa)"; the bold markers and the boss note in
/// brackets are writer markup, not part of the name.
String actDisplayName(String raw) => raw
    .replaceAll('**', '')
    .replaceFirst(RegExp(r'\s*\([^)]*\)\s*$'), '')
    .trim();

/// "Act 1-3 · The Satyr Grove" for [chapter]-[act] (`modes.act_row`).
String actRowLine(Strings t, int chapter, int act) => t('modes.act_row', {
  'n': '$chapter-$act',
  'name': actDisplayName(t('act.$chapter.$act')),
});

/// A unit's round gold medallion (mockup 10, 56 px): the 56 px tile
/// cropped round at 1:1 (rule 8) under a 2 ink, 3 gold (light top half),
/// 1 ink rim, the way the Ultimate medallion rims its portrait.
class SquadMedal extends StatelessWidget {
  const SquadMedal({super.key, required this.unitId});

  final String unitId;

  static const size = 56.0;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: size,
    height: size,
    child: Stack(
      children: [
        ClipOval(
          child: Kit(Kit.built('tile_${unitId}_56'), width: size, height: size),
        ),
        const Positioned.fill(child: CustomPaint(painter: _MedalRim())),
      ],
    ),
  );
}

class _MedalRim extends CustomPainter {
  const _MedalRim();

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width / 2;
    void ring(double outer, double inner, Color color, {bool top = false}) {
      final path = Path()
        ..fillType = PathFillType.evenOdd
        ..addOval(Rect.fromCircle(center: c, radius: outer))
        ..addOval(Rect.fromCircle(center: c, radius: inner));
      if (top) {
        canvas.save();
        canvas.clipRect(Rect.fromLTWH(0, 0, size.width, size.height / 2));
      }
      canvas.drawPath(
        path,
        Paint()
          ..color = color
          ..isAntiAlias = false,
      );
      if (top) canvas.restore();
    }

    ring(r, r - 2, ink);
    ring(r - 2, r - 5, _g2);
    ring(r - 2, r - 5, gold, top: true);
    ring(r - 5, r - 6, ink);
  }

  @override
  bool shouldRepaint(_MedalRim old) => false;
}

/// Battle result (ui-spec §6.16, mockup 10; grid positions from
/// screens/src/10-result-clear.html): the 560 × 380 modal with the ribbon,
/// the act and time, the squad row, the reward tiles and Back to map /
/// Repeat / Next act.
Future<ResultChoice?> showResultModal(
  BuildContext context, {
  required Strings t,
  required GameModel g,
  required RunResult result,
  ActRewards? rewards,
  bool firstTutorial = false,
}) {
  return showKitDialog<ResultChoice>(
    context: context,
    builder: (ctx) => Material(
      type: MaterialType.transparency,
      child: ResultCard(
        t: t,
        g: g,
        result: result,
        rewards: rewards,
        firstTutorial: firstTutorial,
        onChoice: (c) => Navigator.of(ctx).pop(c),
      ),
    ),
  );
}

/// The body of [showResultModal].
class ResultCard extends StatelessWidget {
  const ResultCard({
    super.key,
    required this.t,
    required this.g,
    required this.result,
    this.rewards,
    this.firstTutorial = false,
    required this.onChoice,
  });

  final Strings t;
  final GameModel g;
  final RunResult result;
  final ActRewards? rewards;
  final bool firstTutorial;
  final ValueChanged<ResultChoice> onChoice;

  @override
  Widget build(BuildContext context) {
    final win = result.outcome == RunOutcome.win;
    final stage = g.currentStage();
    const tickMs = BattleSim.tickMs;
    final rw = rewards;
    final tiles = <(String, String, int, String)>[
      if (win && rw != null) ...[
        ('gold', 'cur_offerings', rw.offerings, t('item.offerings')),
        ('bronze', 'cur_xp_scroll', rw.xpScrolls, t('item.xp_scroll')),
        ('bronze', 'cur_gold', rw.gold, t('item.gold')),
        if (rw.sigils > 0)
          ('silver', sigilIcon(rw.myth), rw.sigils, t('item.sigil.${rw.myth}')),
      ],
    ];
    final squad = [
      for (final slot in const [Slot.fl, Slot.fr, Slot.bl, Slot.br])
        if (g.s.squad[slot] case final iid?) g.s.unitByIid(iid),
    ].nonNulls.toList();
    // The revised Q59 stage (owner 2026-12-15): the card keeps its full
    // mockup layout on every phone, Pythia's first-clear hint included.
    return ModalStage(
      tall: true,
      builder: (ctx, grid) {
        // Leaving a won act claims its rewards: the tile icons fly to the
        // header counters (ui-spec §8 "Reward claim").
        void claim(ResultChoice c) {
          if (tiles.isNotEmpty) RewardFly.launch(ctx);
          onChoice(c);
        }

        return Stack(
          children: [
            Positioned(
              left: 200,
              top: 96,
              child: Kit(Kit.built('mod_560x380'), width: 560, height: 380),
            ),
            Positioned(
              left: win ? 290.0 : 300.0,
              top: 74,
              child: Framed(
                image: Kit.built(
                  win ? 'ttl_380x46_e0502a' : 'ttl_360x46_52206e',
                ),
                width: win ? 380 : 360,
                height: 46,
                child: PixText(
                  t(win ? 'result.victory' : 'result.defeat'),
                  size: 22,
                  color: _g4,
                ),
              ),
            ),
            Positioned(
              left: 200,
              width: 560,
              top: 134,
              height: 16,
              child: Center(
                child: _spaced(
                  PixText(
                    actRowLine(t, g.s.chapter, g.s.act),
                    size: 14,
                    color: gold,
                    maxLines: 1,
                  ),
                ),
              ),
            ),
            Positioned(
              left: 200,
              width: 560,
              top: 154,
              height: 14,
              child: Center(
                child: _spaced(
                  PixText(
                    t('result.time', {
                      'waves':
                          '${win ? stage.waves.length : result.wavesCleared} / ${stage.waves.length}',
                      'time': _clock(result.ticks, tickMs),
                    }),
                    size: 11,
                    color: _n5,
                    upper: false,
                    outline: false,
                    maxLines: 1,
                  ),
                ),
              ),
            ),
            // The squad row: portraits 112 apart on the mockup's centre
            // (x 472), name and level under each in a 96-wide box. With the
            // ui-spec §9 Large-text step (wide phones: names 10 → 13) the
            // row spreads to 120 apart and the boxes to 118, inside the
            // card's padding, so long names ("Spartan Hoplite") still fit.
            for (final (i, u) in squad.indexed) ...[
              Positioned(
                left: squadMedalLeft(grid, i),
                top: 178,
                child: SquadMedal(unitId: u.unitId),
              ),
              // 14-tall boxes on the mockup's centres (242, 257), room for
              // the stepped size.
              Positioned(
                left: squadMedalLeft(grid, i) + 28 - squadNameW(grid) / 2,
                top: 235,
                width: squadNameW(grid),
                height: 14,
                child: Center(
                  child: PixText(unitShortName(t, u.unitId), size: 10),
                ),
              ),
              Positioned(
                left: squadMedalLeft(grid, i) + 28 - squadNameW(grid) / 2,
                top: 250,
                width: squadNameW(grid),
                height: 14,
                child: Center(
                  child: NumText(
                    t('common.lv', {'level': u.level}),
                    size: 10,
                    color: _n5,
                  ),
                ),
              ),
            ],
            Positioned(
              left: 224,
              top: 270,
              child: Container(width: 512, height: 2, color: _g1),
            ),
            if (win && rw != null) ...[
              Positioned(
                left: 200,
                width: 560,
                top: 278,
                height: 14,
                child: Center(
                  child: PixText(
                    t(
                      rw.firstClear ? 'modes.first_clear' : 'modes.each_replay',
                    ),
                    size: 11,
                    color: gold,
                  ),
                ),
              ),
              // Item frame A tiles 84 apart, centred (mockup: five from 284).
              for (final (i, (frame, icon, n, label)) in tiles.indexed)
                _tile(
                  480 - (56 + 84.0 * (tiles.length - 1)) / 2 + 84 * i,
                  frame,
                  icon,
                  n,
                  label,
                  top: 308,
                ),
              if (firstTutorial)
                Positioned(
                  left: 520,
                  top: 454,
                  child: HintBubble(
                    text: t('ftue.clear.first'),
                    name: t('ftue.pythia.name'),
                  ),
                ),
            ],
            if (win) ...[
              Positioned(
                left: 228,
                top: 404,
                child: SizedBox(
                  width: 150,
                  height: 48,
                  child: Center(
                    child: KitButton.std(
                      color: 'navy',
                      onTap: () => claim(ResultChoice.backToMap),
                      child: PixText(t('result.back_to_map'), size: 15),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 390,
                top: 404,
                child: SizedBox(
                  width: 150,
                  height: 48,
                  child: Center(
                    child: KitButton.std(
                      color: 'navy',
                      onTap: () => claim(ResultChoice.repeat),
                      child: PixText(t('result.repeat'), size: 15),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 552,
                top: 402,
                child: Pulse(
                  on: firstTutorial,
                  child: SizedBox(
                    width: 180,
                    height: 52,
                    child: Center(
                      child: KitButton.std(
                        color: 'gold',
                        wide: true,
                        onTap: g.hasNextAct
                            ? () => claim(ResultChoice.next)
                            : null,
                        child: PixText(
                          t(firstTutorial ? 'common.claim' : 'result.next_act'),
                          size: 15,
                          color: ink,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ] else
              Positioned(
                left: 390,
                top: 402,
                child: SizedBox(
                  width: 180,
                  height: 52,
                  child: Center(
                    child: KitButton.std(
                      color: 'gold',
                      wide: true,
                      onTap: () => onChoice(ResultChoice.retreat),
                      child: PixText(
                        t('result.get_stronger'),
                        size: 15,
                        color: ink,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

/// The result card's squad step: 112 as mockup 10, 120 with the ui-spec §9
/// Large-text step (see [ResultCard]).
double squadStep(UiGrid g) => g.smallTextStep ? 120 : 112;

/// The left edge of squad medal [i] on the result card (mockup 10: 276 +
/// 112 i, centred on x 472).
double squadMedalLeft(UiGrid g, int i) => 472 - 28 + squadStep(g) * (i - 1.5);

/// The width of a squad name and level box on the result card.
double squadNameW(UiGrid g) => squadStep(g) - (g.smallTextStep ? 2 : 16);

/// A reward tile (mockups 10 and 12): item frame A 56, icon, amount on the
/// frame's foot and the name under it; [x] is the frame's left edge.
Widget _tile(
  double x,
  String frame,
  String icon,
  int n,
  String label, {
  double top = 308,
}) => Positioned(
  // 96 wide (the 88 tile and 4 each side) so the stepped name (ui-spec §9,
  // 10 → 13 on wide phones) fits; still centred on the 56 frame.
  left: x - 20,
  top: top,
  width: 96,
  height: 76,
  child: Stack(
    alignment: Alignment.topCenter,
    children: [
      Positioned(
        top: 0,
        child: Kit(Kit.built('itf_A56_$frame'), width: 56, height: 56),
      ),
      Positioned(
        top: 7,
        child: RewardSource(
          icon: icon,
          child: Kit('assets/icons/$icon.png', width: 32, height: 32),
        ),
      ),
      Positioned(top: 37, child: NumText(fmtNum(n), size: 12)),
      Positioned(
        top: 60,
        left: 0,
        right: 0,
        height: 14,
        child: Center(
          child: _spaced(
            PixText(label, size: 10, upper: false, color: _n5, outline: false),
          ),
        ),
      ),
    ],
  ),
);

Widget _reward(String icon, int n, String label) => SizedBox(
  width: 96,
  child: Column(
    children: [
      Container(
        width: 64,
        height: 64,
        decoration: BoxDecoration(
          color: const Color(0xFF221B36),
          border: Border.all(color: const Color(0xFFB98B3E), width: 2),
        ),
        child: Stack(
          children: [
            Center(child: Kit('assets/icons/$icon.png', width: 32, height: 32)),
            Positioned(
              left: 0,
              right: 0,
              bottom: 2,
              child: Center(child: NumText(fmtNum(n), size: 11)),
            ),
          ],
        ),
      ),
      const SizedBox(height: 4),
      PixText(label, size: 11, upper: false),
    ],
  ),
);

/// Wipe (mockup 11): Revive once per act, or Retreat.
Future<ResultChoice?> showWipeModal(
  BuildContext context, {
  required Strings t,
  required GameModel g,
  required bool canRevive,
  double? bossHp,
}) {
  return showKitDialog<ResultChoice>(
    context: context,
    builder: (ctx) => Material(
      type: MaterialType.transparency,
      child: WipeCard(
        t: t,
        g: g,
        canRevive: canRevive,
        bossHp: bossHp,
        onChoice: (c) => Navigator.of(ctx).pop(c),
      ),
    ),
  );
}

/// The body of [showWipeModal] (grid positions from
/// screens/src/11-result-wipe.html): the 520 × 360 modal, the ribbon, the
/// act line, Revive with its line, the Get stronger tips and Retreat.
class WipeCard extends StatelessWidget {
  const WipeCard({
    super.key,
    required this.t,
    required this.g,
    required this.canRevive,
    required this.onChoice,
    this.bossHp,
  });

  final Strings t;
  final GameModel g;
  final bool canRevive;
  final ValueChanged<ResultChoice> onChoice;

  /// The act boss's HP left (0..1) when the squad fell on the boss wave;
  /// null hides the boss bar and sprite (mockup 11). The boss is the
  /// current act's.
  final double? bossHp;

  /// The current act's boss id (a `boss` slot in its waves), if any.
  String? get bossId {
    for (final w in g.currentStage().waves) {
      for (final s in w.slots) {
        if (s.boss != null) return s.boss;
      }
    }
    return null;
  }

  Widget _tip(double x, String icon, String label, double lift) => Positioned(
    left: x,
    top: 342 - lift,
    child: Framed(
      image: Kit.built('tip_110x38'),
      width: 110,
      height: 38,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Kit('assets/icons/$icon.png', width: 16, height: 16),
          const SizedBox(width: 6),
          // Loose: the same layout when the label fits (it does in the
          // kit font); a wider fallback font can no longer overflow the
          // tip now that the card paints from its first opening frame.
          Flexible(child: PixText(label, size: 9, upper: false)),
        ],
      ),
    ),
  );

  @override
  Widget build(BuildContext context) => ModalStage(
    tall: true,
    builder: (ctx, _) {
      final boss = bossId;
      final hp = bossHp;
      // No boss on this wave: no bar and sprite, so the card closes up by
      // their height instead of leaving a gap.
      final lift = (boss != null && hp != null) ? 0.0 : wipeNoBossLift;
      return Stack(
        children: [
          Positioned(
            left: 220,
            top: 100,
            child: lift == 0
                ? Kit(Kit.built('mod_520x360'), width: 520, height: 360)
                : wipeShortCard(360 - lift),
          ),
          Positioned(
            left: 300,
            top: 78,
            child: Framed(
              image: Kit.built('ttl_360x46_52206e'),
              width: 360,
              height: 46,
              child: PixText(t('result.defeat'), size: 22, color: _g4),
            ),
          ),
          Positioned(
            left: 220,
            width: 520,
            top: 128,
            height: 16,
            child: Center(
              child: _spaced(
                PixText(
                  [
                    actRowLine(t, g.s.chapter, g.s.act),
                    if (boss != null && hp != null)
                      t('result.boss_left', {
                        'boss': t(g.content.bossById[boss]!.nameKey),
                        'pct': (hp * 100).round(),
                      }),
                  ].join(' · '),
                  size: 12,
                  upper: false,
                  color: gold,
                  maxLines: 1,
                ),
              ),
            ),
          ),
          if (boss != null && hp != null) ...[
            // Boss HP bar 360 × 14: ink trough, 1 g1 border, f2 fill.
            Positioned(
              left: 300,
              top: 148,
              child: Container(
                width: 360,
                height: 14,
                decoration: BoxDecoration(
                  color: ink,
                  border: Border.all(color: _g1),
                ),
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  key: const ValueKey('wipe.boss_hp'),
                  widthFactor: hp.clamp(0.0, 1.0),
                  heightFactor: 1,
                  child: const ColoredBox(color: _f2),
                ),
              ),
            ),
            // The 256 px boss art at half size (128 physical px on a 1080p
            // phone, whole-number sampling) on the mockup's 72 px box
            // centre, a little greyed.
            Positioned(
              left: 448,
              top: 170,
              child: ColorFiltered(
                colorFilter: const ColorFilter.matrix(_grey20),
                child: Kit(
                  'assets/bosses/boss_$boss.png',
                  width: 64,
                  height: 64,
                ),
              ),
            ),
          ],
          Positioned(
            left: 342,
            top: 244 - lift,
            child: SizedBox(
              width: 276,
              height: 46,
              child: Center(
                child: KitButton.std(
                  color: 'green',
                  wide: true,
                  onTap: canRevive ? () => onChoice(ResultChoice.revive) : null,
                  child: PixText(t('result.revive'), size: 15),
                ),
              ),
            ),
          ),
          Positioned(
            left: 220,
            width: 520,
            top: 296 - lift,
            height: 14,
            child: Center(
              child: _spaced(
                PixText(
                  t('result.revive_sub'),
                  size: 10,
                  upper: false,
                  color: _n5,
                  outline: false,
                ),
              ),
            ),
          ),
          Positioned(
            left: 248,
            top: 316 - lift,
            child: Container(width: 464, height: 2, color: _g1),
          ),
          Positioned(
            left: 248,
            top: 324 - lift,
            child: _spaced(
              PixText(t('result.get_stronger'), size: 11, color: gold),
            ),
          ),
          // The Recommended Power tip (first slot) needs the stage RP and
          // the squad's Power here; not drawn yet.
          _tip(366, 'ui_squad', t('squad.equip_best'), lift),
          _tip(484, 'cur_offerings', t('home.nav.summon'), lift),
          _tip(602, 'cur_xp_scroll', t('unit.level_up'), lift),
          Positioned(
            left: 405,
            top: 389 - lift,
            child: SizedBox(
              width: 150,
              height: 44,
              child: Center(
                child: KitButton.std(
                  color: 'navy',
                  onTap: () => onChoice(ResultChoice.retreat),
                  child: PixText(t('result.retreat'), size: 15),
                ),
              ),
            ),
          ),
        ],
      );
    },
  );
}

/// How far the wipe card closes up when the wave has no boss (the bar and
/// sprite block, mockup 11 y 148–244).
const double wipeNoBossLift = 96;

/// The 520 × 360 modal frame cut to [height]: its top and bottom edges
/// stacked, so the art is never stretched (rule 8).
Widget wipeShortCard(double height) {
  const top = 120.0;
  Widget part(Alignment a, double h) => ClipRect(
    child: Align(
      alignment: a,
      heightFactor: h / 360,
      child: Kit(Kit.built('mod_520x360'), width: 520, height: 360),
    ),
  );
  return SizedBox(
    key: const ValueKey('wipe.short_card'),
    width: 520,
    height: height,
    child: Column(
      children: [
        part(Alignment.topCenter, top),
        part(Alignment.bottomCenter, height - top),
      ],
    ),
  );
}

/// CSS `grayscale(.2)`: 20 % toward Rec. 709 luma.
const _grey20 = <double>[
  0.8 + 0.2 * 0.2126, 0.2 * 0.7152, 0.2 * 0.0722, 0, 0, //
  0.2 * 0.2126, 0.8 + 0.2 * 0.7152, 0.2 * 0.0722, 0, 0, //
  0.2 * 0.2126, 0.2 * 0.7152, 0.8 + 0.2 * 0.0722, 0, 0, //
  0, 0, 0, 1, 0,
];

/// One reward tile on [showModeResultModal].
typedef RewardTile = ({String icon, int n, String label});

/// Icon file (assets/icons) of a myth's Sigils.
String sigilIcon(String myth) =>
    myth == 'mesopotamian' ? 'sigil_meso' : 'sigil_$myth';

/// Result of an Infinite run or a Legend Stage (ui-spec §6.16, layout of
/// mockup 10): ribbon [title], a [line] under it, the reward tiles that
/// are above zero, and Back to map.
Future<void> showModeResultModal(
  BuildContext context, {
  required Strings t,
  required String title,
  required bool win,
  required String line,
  String? sub,
  required List<RewardTile> rewards,
}) {
  final shown = [
    for (final r in rewards)
      if (r.n > 0) r,
  ];
  return showKitDialog<void>(
    context: context,
    builder: (ctx) => Material(
      type: MaterialType.transparency,
      child: ModalStage(
        tall: true,
        builder: (ctx, _) {
          const left = 200.0;
          return Stack(
            children: [
              Positioned(
                left: left,
                top: 96,
                child: Kit(Kit.built('mod_560x380'), width: 560, height: 380),
              ),
              Positioned(
                left: left + 100,
                top: 76,
                child: Framed(
                  image: Kit.built(
                    win ? 'ttl_360x46_3d6be0' : 'ttl_360x46_52206e',
                  ),
                  width: 360,
                  height: 46,
                  child: PixText(title, size: 24),
                ),
              ),
              Positioned(
                left: left,
                width: 560,
                top: 140,
                child: Column(
                  children: [
                    PixText(line, size: 13, color: gold),
                    if (sub != null) ...[
                      const SizedBox(height: 6),
                      PixText(sub, size: 11, upper: false),
                    ],
                  ],
                ),
              ),
              Positioned(
                left: left,
                width: 560,
                top: 226,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (final (i, r) in shown.indexed) ...[
                      if (i > 0) const SizedBox(width: 16),
                      _reward(r.icon, r.n, r.label),
                    ],
                  ],
                ),
              ),
              Positioned(
                left: left,
                width: 560,
                top: 400,
                child: Center(
                  child: SizedBox(
                    width: 200,
                    height: 44,
                    child: Center(
                      child: KitButton.std(
                        color: 'gold',
                        wide: true,
                        onTap: () => Navigator.of(ctx).pop(),
                        child: PixText(t('result.back_to_map'), size: 16),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    ),
  );
}

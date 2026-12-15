import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:pl_content/pl_content.dart';

import '../core/assets/assets_manifest.g.dart';
import '../core/boot.dart';
import 'kit.dart';

/// Vertical reflow on the Q59 grid (handoff-check Q59): the store and
/// Marketplace screens are laid out for the mockups' 540-tall grid and fit
/// 432–720. Below 540 the middle tightens: [k] runs 0 (540) → 1 (432, a
/// 20:9 phone) and [lerp] moves a mockup value towards its compact value.
/// Above 540 (tablets) the body keeps its mockup size and centres under
/// the header ([dy]).
@immutable
class Reflow {
  const Reflow(this.grid);
  final UiGrid grid;

  /// The tallest shortfall a screen reflows for (540 → 432, 20:9).
  static const span = 108.0;

  /// 0 on 16:9 and taller, 1 on 20:9 (and wider).
  double get k => (grid.shortBy / span).clamp(0.0, 1.0);

  /// Units the grid is short of 540.
  double get s => grid.shortBy;

  /// Extra height on a grid taller than 540, split above and below.
  double get dy =>
      (math.max(0.0, grid.height - UiStage.gridH) / 2).floorToDouble();

  /// [a] (the mockup's value) moved towards [b] (the 432 value), whole.
  double lerp(double a, double b) => (a + (b - a) * k).roundToDouble();

  /// A body y: [a] at 540, [b] at 432, centred on taller grids.
  double y(double a, [double? b]) => (b == null ? a : lerp(a, b)) + dy;

  /// A bottom-band y: keeps its distance from the bottom edge (tall grids
  /// centre it with the body instead).
  double bottom(double a) => a - s + dy;
}

/// 9-slice insets of the store's marble-gold card pictures (`shop_feat`,
/// `shop_card`, `pack_card`, `offer_modal`: a 4-px gold rim with corner
/// studs and, on the large ones, the meander strip along the top), so they
/// fill any box on the Q59 grid exactly instead of snapping as pictures.
const cardSlice = EdgeInsets.fromLTRB(12, 18, 12, 12);

/// A vertical scroll viewport for a list on a short grid: the kit's bottom
/// fade and gold bar (as Bag and Squad) appear once [contentH] exceeds [h].
List<Widget> scrollArea({
  required double left,
  required double top,
  required double w,
  required double h,
  required double contentH,
  required Widget child,
  double barGap = 6,
  Key? key,
}) => [
  Positioned(
    key: key,
    left: left,
    top: top,
    width: w,
    height: h,
    child: ClipRect(
      child: SingleChildScrollView(
        physics: contentH > h ? null : const NeverScrollableScrollPhysics(),
        child: SizedBox(width: w, height: math.max(contentH, h), child: child),
      ),
    ),
  ),
  if (contentH > h) ...[
    Positioned(
      left: left,
      top: top + h - 26,
      width: w,
      height: 26,
      child: const IgnorePointer(
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0x001A162C), Color(0xF21A162C)],
            ),
          ),
        ),
      ),
    ),
    Positioned(
      left: left + w + barGap,
      top: top,
      width: 6,
      height: h,
      child: ColoredBox(
        color: n1,
        child: Align(
          alignment: Alignment.topCenter,
          child: SizedBox(
            height: h * h / contentH,
            width: 6,
            child: const ColoredBox(color: g2),
          ),
        ),
      ),
    ),
  ],
];

/// What a reward item tile (ui-spec §5.4b, style A Plinth) shows for one
/// grant: the icon on the plinth, the rarity frame, the amount on the
/// plate and the item's name key. Shared by the Shop, Pass and Event
/// screens.
typedef RewardLook = ({
  String? icon,
  String frame,
  String? amount,
  String? nameKey,
  String? unitTile,
});

/// The look of [g]. Frames follow the mockups (35, 16, 17) and the Bag's
/// tiers (bronze XP Scrolls, silver Ore, gold Gold/Offerings, prismatic
/// Fate Threads, Dust and Ichor). Frames, skins and titles have no icon in
/// `assets/icons` (handoff-check Q45): the nearest kit icon stands in.
/// [season] fills `{season_unit}`-style ids (C3 §4.3).
RewardLook rewardLook(Grant g, {PassSeason? season}) {
  String? n(int? v) => v == null ? null : fmtNum(v);
  switch (g.item) {
    case 'offerings':
      return (
        icon: 'cur_offerings',
        frame: 'gold',
        amount: n(g.n),
        nameKey: 'item.offerings',
        unitTile: null,
      );
    case 'gold':
      return (
        icon: 'cur_gold',
        frame: 'gold',
        amount: n(g.n),
        nameKey: 'item.gold',
        unitTile: null,
      );
    case 'xp_scroll':
      return (
        icon: 'cur_xp_scroll',
        frame: 'bronze',
        amount: n(g.n),
        nameKey: 'item.xp_scroll',
        unitTile: null,
      );
    case 'ore':
      return (
        icon: 'cur_ore',
        frame: 'silver',
        amount: n(g.n),
        nameKey: 'item.ore',
        unitTile: null,
      );
    case 'fate_thread':
      return (
        icon: 'cur_fate_thread',
        frame: 'prism',
        amount: n(g.n),
        nameKey: 'item.fate_thread',
        unitTile: null,
      );
    case 'dust':
      return (
        icon: 'cur_eternal_dust',
        frame: 'prism',
        amount: n(g.n),
        nameKey: 'item.dust',
        unitTile: null,
      );
    case 'ichor':
      return (
        icon: 'cur_ichor',
        frame: 'prism',
        amount: n(g.n),
        nameKey: 'item.ichor',
        unitTile: null,
      );
    case 'event_relic':
      // Mockup 17 draws Event Relics with the Dust icon in a silver frame.
      return (
        icon: 'cur_eternal_dust',
        frame: 'silver',
        amount: n(g.n),
        nameKey: 'item.event_relic',
        unitTile: null,
      );
    case 'perk':
      return (
        icon: switch (g.id) {
          'speed_3x' => 'ui_speed',
          'summon_skip' => 'ui_summon',
          'ad_free' => 'ui_chest',
          _ => 'ui_shop',
        },
        frame: 'gold',
        amount: g.days == null ? null : '${g.days}d',
        nameKey: null,
        unitTile: null,
      );
    case 'frame':
      return (
        icon: 'ui_pass',
        frame: 'prism',
        amount: 'x1',
        nameKey: null,
        unitTile: null,
      );
    case 'effect':
      return (
        icon: 'el_flame',
        frame: 'gold',
        amount: null,
        nameKey: null,
        unitTile: null,
      );
    case 'skin':
      return (
        icon: 'ui_units',
        frame: 'gold',
        amount: null,
        nameKey: null,
        unitTile: null,
      );
    case 'unit' || 'unit_choice':
      final id = g.id == '{season_unit}' ? season?.unit : g.id;
      // Units show their 56 px tile; where that art is missing (e.g.
      // tile_volva_56, handoff-check Q55) the Units icon stands in.
      final tile =
          id != null && kAssetFiles.contains(Kit.built('tile_${id}_56'));
      return (
        icon: tile ? null : 'ui_units',
        frame: 'gold',
        amount: g.n == null ? null : fmtNum(g.n!),
        nameKey: id == null ? null : 'unit.$id.name',
        unitTile: tile ? id : null,
      );
    default:
      return (
        icon: 'ui_chest',
        frame: 'bronze',
        amount: n(g.n),
        nameKey: null,
        unitTile: null,
      );
  }
}

/// Item frame A (ui-spec §5.4b): 64 × 64 (shop, with the name under it) or
/// 56 × 56 (pass and event tracks). Units show their 56 px tile instead of
/// the frame. [dim] draws a not-yet-reached reward at 45 % (mockups 16, 17).
class RewardTile extends StatelessWidget {
  const RewardTile({
    super.key,
    required this.look,
    this.size = 64,
    this.dim = false,
    this.label,
    this.labelLines = 1,
  });

  final RewardLook look;
  final double size;
  final bool dim;

  /// The name under a 64 px tile (12 px, mockup 35).
  final String? label;

  /// Lines the name may take (16 units each). 2 lets a long name wrap into
  /// free space below the tile once the Large-text step makes it 16 px.
  final int labelLines;

  @override
  Widget build(BuildContext context) {
    final big = size >= 64;
    final amount = look.amount;
    final hasPlate = amount != null;
    final frame = big
        ? Kit.built('itf_A_${look.frame}${hasPlate ? '' : '_np'}')
        : Kit.built('itf_A56_${look.frame}');
    final tile = SizedBox(
      width: size,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [
          if (look.unitTile != null)
            Kit(Kit.built('tile_${look.unitTile}_56'), width: 56, height: 56)
          else
            Kit(frame, width: size, height: size),
          if (look.icon != null)
            Positioned(
              top: big ? (hasPlate ? 10 : 16) : 7,
              child: Kit(
                'assets/icons/${look.icon}.png',
                width: 32,
                height: 32,
              ),
            ),
          if (hasPlate)
            Positioned(
              left: 5,
              right: 5,
              top: big ? 45 : 37,
              height: 14,
              // Long amounts ("300.0K") shrink to the plate, still centred.
              child: Center(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: NumText(amount, size: big ? 13 : 12),
                ),
              ),
            ),
        ],
      ),
    );
    return Opacity(
      opacity: dim ? 0.45 : 1,
      child: label == null
          ? tile
          : SizedBox(
              width: size,
              height: size,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  tile,
                  Positioned(
                    left: -16,
                    width: size + 32,
                    top: size + 4,
                    height: 16.0 * labelLines,
                    // One line centres in the plate; a name allowed two
                    // lines starts at the top, so one-line names line up.
                    child: Align(
                      alignment: labelLines > 1
                          ? Alignment.topCenter
                          : Alignment.center,
                      child: PixText(
                        label!,
                        size: 12,
                        upper: false,
                        maxLines: labelLines,
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}

/// A countdown in its largest two units (ui-spec §5.12 "Timers"):
/// 2d 4h · 6h 12m · 45s.
String fmtTimer(Duration d) {
  if (d.isNegative) d = Duration.zero;
  final days = d.inDays, h = d.inHours % 24, m = d.inMinutes % 60;
  final s = d.inSeconds % 60;
  if (days > 0) return '${days}d ${h}h';
  if (d.inHours > 0) return '${d.inHours}h ${m}m';
  if (d.inMinutes > 0) return '${d.inMinutes}m ${s}s';
  return '${s}s';
}

/// The text of a strings.md line before and after its [token] (e.g.
/// `{time}` in "Ends in {time}"), so the value can be drawn in its own
/// font and colour between them.
(String, String) splitAround(String line, String token) {
  final i = line.indexOf(token);
  if (i < 0) return (line, '');
  return (line.substring(0, i).trim(), line.substring(i + token.length).trim());
}

/// What every purchase, claim and unlock does while the screens run on
/// local preview data (the cloud, M6, isn't approved): the button has
/// already played its press, and the offline toast (`state.offline`,
/// ui-spec §5.10, §7) says it needs a connection. Nothing is bought,
/// granted or saved, and no store is called.
void showOfflineToast(BuildContext context, Strings t) =>
    showToast(context, t('state.offline'));

// Palette (mockup.css).
const n1 = Color(0xFF1F1A2E);
const n2 = Color(0xFF3A3350);
const n4 = Color(0xFF847C96);
const n5 = Color(0xFFB3ABC0);
const n6 = Color(0xFFDCD6E4);
const g1 = Color(0xFF9A6A1C);
const g2 = Color(0xFFD4A02A);
const g4 = Color(0xFFFFF2B3);
const f2 = Color(0xFFE0502A);
const f3 = Color(0xFFFF9A3C);
const ab2 = Color(0xFF8A3FB0);

/// A gold glow behind featured art (the mockups' radial gradients).
Widget glow(double w, double h, double alpha) => IgnorePointer(
  child: SizedBox(
    width: w,
    height: h,
    child: DecoratedBox(
      decoration: BoxDecoration(
        gradient: RadialGradient(
          radius: 0.74,
          colors: [
            gold.withValues(alpha: alpha),
            gold.withValues(alpha: 0),
          ],
          stops: const [0, 0.66],
        ),
      ),
    ),
  ),
);

/// A tab of the top strip (ui-spec §5.3): the gold `tab_on` piece with an
/// ink label when selected, the navy `tab_off` piece with an outlined
/// label otherwise; the label sits in the exact centre (§2.3).
class KitTab extends StatelessWidget {
  const KitTab({
    super.key,
    required this.label,
    required this.on,
    required this.onTap,
    this.width = 110,
    this.offColor = cream,
  });

  final String label;
  final bool on;
  final VoidCallback onTap;
  final double width;
  final Color offColor;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Framed(
      image: Kit.built('tab_${on ? 'on' : 'off'}_${width.round()}x30'),
      width: width,
      height: 30,
      child: PixText(label, size: 12, color: on ? ink : offColor),
    ),
  );
}

/// A gold price button: the placeholder price (or another short label),
/// 15 px ink, centred on the face.
class PriceButton extends StatelessWidget {
  const PriceButton({
    super.key,
    required this.label,
    required this.onTap,
    this.width = 120,
    this.height = 40,
    this.top,
  }) : std = false;

  /// The Q70 standard size ([KitButton.std], owner 2026-12-15); the two
  /// lines keep their mockup sizes in tall-stage units and shrink only if
  /// the face is too small.
  const PriceButton.std({
    super.key,
    required this.label,
    required this.onTap,
    this.top,
  }) : width = 0,
       height = 0,
       std = true;

  final String label;
  final VoidCallback onTap;
  final double width;
  final double height;

  /// Sized by [KitButton.stdSize] ([PriceButton.std]).
  final bool std;

  /// An optional first line ("Buy") over [label] (mockups 08, 16, 35).
  final String? top;

  @override
  Widget build(BuildContext context) => std
      ? KitButton.std(color: 'gold', onTap: onTap, child: _label())
      : KitButton(
          color: 'gold',
          width: width,
          height: height,
          onTap: onTap,
          child: _label(),
        );

  Widget _label() => top == null
      ? PixText(label, size: 15, color: ink)
      : Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            PixText(top!, size: 15, color: ink),
            const SizedBox(height: 3),
            PixText(label, size: 14, color: ink),
          ],
        );
}

/// A flat flame badge with a 2 px ink border (mockup 41's "+10% bonus"
/// ribbon, drawn flat rather than stretching the title ribbon art, rule 8).
class FlameBadge extends StatelessWidget {
  const FlameBadge({super.key, required this.label, this.width = 96});
  final String label;
  final double width;

  @override
  Widget build(BuildContext context) => Container(
    width: width,
    height: 28,
    decoration: BoxDecoration(
      color: f2,
      border: Border.all(color: ink, width: 2),
      boxShadow: const [BoxShadow(color: flame1, offset: Offset(0, 2))],
    ),
    alignment: Alignment.center,
    child: PixText(label, size: 12, color: g4),
  );
}

/// A grant's display name, or null when strings.md has none.
String? rewardName(Strings t, RewardLook look) {
  final k = look.nameKey;
  return k != null && t.has(k) ? t(k) : null;
}

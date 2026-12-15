import 'package:flutter/material.dart';

import '../core/assets/assets_manifest.g.dart';
import 'kit.dart';
import 'wide_panel.dart' show artBox;

// The Squad roster card (ui-spec §6.3, mockup 05) as the one portrait size
// for units, items and pets on every grid that shows them (owner Q61,
// 2026-12-15), with the 0★ empty stars (Q62) and the selected highlight
// (Q64).

const _band = Color(0xFF151A3C);
const _g3 = Color(0xFFF2D065);
const _g4 = Color(0xFFFFF2B3);

/// The card body: 64 wide, 76 tall (portrait 54 × 50, stars band under it).
const tileCardW = 64.0;
const tileCardH = 76.0;

/// Card rims by tier (Mortal, Hero, Demigod, God, Primordial): highlight,
/// metal and shade, sampled from mockup 05's cards.
const tierRims = {
  1: (Color(0xFFB3ABC0), Color(0xFF847C96), Color(0xFF3A3350)),
  2: (Color(0xFFF7DCC0), Color(0xFFE8B58C), Color(0xFF8F5527)),
  3: (Color(0xFFFFFFFF), Color(0xFFDCD6E4), Color(0xFF847C96)),
  4: (Color(0xFFFFF2B3), Color(0xFFF2D065), Color(0xFF9A6A1C)),
  5: (Color(0xFFFFFFFF), Color(0xFFC98CE8), Color(0xFF52206E)),
};

/// An item frame A tier (mockup 26) as the rim tier it shares colours with:
/// bronze = Hero copper, silver = Demigod silver, gold = God, prism =
/// Primordial.
int itemFrameTier(String frame) => switch (frame) {
  'prism' => 5,
  'gold' => 4,
  'silver' => 3,
  'bronze' => 2,
  _ => 1,
};

/// Where the card's 54 × 50 portrait window sits in a 72 px tile.
const rosterFaceOffset = Offset(9, 6);

/// The 72 px tile for a unit's card; the shiny one when it exists.
String rosterTileArt(String unitId, {bool shiny = false}) {
  final s = Kit.built('tile_${unitId}_shiny_72');
  if (shiny && kAssetFiles.contains(s)) return s;
  return Kit.built('tile_${unitId}_72');
}

/// The name box's height under the card: 12 for the mockup's 10 px names,
/// 17 at the Large-text step (13).
double tileNameH(UiGrid? grid) => (grid?.smallTextStep ?? false) ? 17 : 12;

/// A tile's full height: card, 2 gap, name.
double tileFullH(UiGrid? grid, {bool name = true}) =>
    name ? tileCardH + 2 + tileNameH(grid) : tileCardH;

/// A scrolling tile grid's view height snapped to whole rows (round 2 phone
/// check): the tallest height up to [avail] whose last row at rest, name
/// included, is whole, rows [pitch] apart from [top]. At least one row.
/// No fade is drawn over the view, so the last visible row's names stay
/// readable; the gold scrollbar shows there is more.
double wholeRowsViewH(
  double avail,
  double pitch,
  double tileH, {
  double top = 4,
}) {
  final k = ((avail - top - tileH) / pitch).floor() + 1;
  final rows = k < 1 ? 1 : k;
  final h = top + (rows - 1) * pitch + tileH;
  return h < avail ? h : avail;
}

/// The selected highlight (Q64): a 2-unit g4 rim just outside [child]
/// with a gold glow, and the child lifted 2 units. Off, it is [child].
class SelectGlow extends StatelessWidget {
  const SelectGlow({super.key, required this.on, required this.child});

  final bool on;
  final Widget child;

  /// How far the selected tile lifts.
  static const lift = 2.0;

  @override
  Widget build(BuildContext context) {
    if (!on) return child;
    // The glow paints under the child (an unfilled box's shadow would tint
    // it, as Q60 found on the Helper picker), the rim over it.
    Widget ring({required bool glow}) => Positioned(
      left: -2,
      top: -2,
      right: -2,
      bottom: -2,
      child: IgnorePointer(
        child: DecoratedBox(
          key: glow ? null : const ValueKey('select_glow'),
          decoration: glow
              ? const BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Color(0xCCF2D065),
                      blurRadius: 10,
                      spreadRadius: 3,
                    ),
                  ],
                )
              : const BoxDecoration(
                  border: Border.fromBorderSide(
                    BorderSide(color: _g4, width: 2),
                  ),
                ),
        ),
      ),
    );
    return Transform.translate(
      offset: const Offset(0, -lift),
      child: Stack(
        clipBehavior: Clip.none,
        children: [ring(glow: true), child, ring(glow: false)],
      ),
    );
  }
}

/// One unit, item or pet at the roster card size (owner Q61): a 64 × 76
/// card with the tier rim, the portrait window, the level on a dark fade,
/// and a band under the portrait holding the stars (every slot drawn:
/// `star_off` for the ones not earned, so 0★ shows five empty stars, Q62)
/// or a count; the name sits under the card in a box [nameW] wide.
///
/// The widget is [nameW] (at least 64) wide with the card centred, and
/// [tileFullH] tall ([tileCardH] without a name). [selected] lifts the card
/// with the gold rim (Q64). [overlays] are positioned on the card's own
/// 64 × 76 coordinates (badges, checks).
class PortraitTile extends StatelessWidget {
  const PortraitTile({
    super.key,
    required this.tier,
    this.art72,
    this.icon,
    this.name,
    this.nameW = 80,
    this.level,
    this.lvLabel,
    this.stars,
    this.maxStars = 0,
    this.count,
    this.selected = false,
    this.grey = false,
    this.unknown = false,
    this.dim = 1,
    this.onTap,
    this.cardKey,
    this.nameKey,
    this.nameColor = cream,
    this.overlays = const [],
  });

  /// Rim tier, 1–5 ([tierRims]).
  final int tier;

  /// A 72 px tile cropped to the face window (units, pets, silhouettes).
  final String? art72;

  /// A 32 px icon centred in the window (items), when [art72] is null.
  final String? icon;

  final String? name;
  final double nameW;
  final int? level;

  /// The "Lv" before the level (strings `common.lv` without its number).
  final String? lvLabel;

  /// Earned stars; null draws no stars (the band holds [count] or nothing).
  final int? stars;

  /// Star slots drawn (from data: the highest Ascension star).
  final int maxStars;

  /// The band's number when there are no stars (item amounts).
  final String? count;
  final bool selected;

  /// The portrait in greyscale (consumed pulls, never-owned units).
  final bool grey;

  /// Never owned: a '?' over the portrait.
  final bool unknown;

  /// Opacity of the whole card (empty items).
  final double dim;
  final VoidCallback? onTap;
  final Key? cardKey;
  final Key? nameKey;
  final Color nameColor;
  final List<Widget> overlays;

  @override
  Widget build(BuildContext context) {
    final grid = UiGrid.maybeOf(context);
    final w = nameW < tileCardW ? tileCardW : nameW;
    final cx = (w - tileCardW) / 2;
    final nameH = tileNameH(grid);
    Widget card = _card(grid);
    if (dim < 1) card = Opacity(opacity: dim, child: card);
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: w,
        height: name == null ? tileCardH : tileCardH + 2 + nameH,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // [cardKey] marks the card's place (the lift is paint only).
            Positioned(
              key: cardKey,
              left: cx,
              top: 0,
              width: tileCardW,
              height: tileCardH,
              child: SelectGlow(
                on: selected,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned.fill(child: card),
                    ...overlays,
                  ],
                ),
              ),
            ),
            if (name != null)
              Positioned(
                left: 0,
                top: tileCardH + 2,
                width: w,
                height: nameH,
                child: Center(
                  child: FittedBox(
                    key: nameKey,
                    fit: BoxFit.scaleDown,
                    child: PixText(
                      name!,
                      size: 10,
                      maxLines: 1,
                      color: nameColor,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _portrait(UiGrid? grid) {
    if (art72 != null) {
      // The 72 px tile at the whole art scale nearest 1:1, cut to the
      // 54 × 50 window at the face (mockup 05's card crop), without the
      // tile's own baked frame.
      final tile = grid == null ? 72.0 : artBox(grid, 72, 72);
      return ClipRect(
        child: OverflowBox(
          alignment: Alignment.topLeft,
          maxWidth: tile,
          maxHeight: tile,
          child: Transform.translate(
            offset: -rosterFaceOffset * (tile / 72),
            child: Kit(art72!, width: tile, height: tile),
          ),
        ),
      );
    }
    if (icon != null) {
      final s = grid == null ? 32.0 : artBox(grid, 32, 32, atMost: true);
      return Align(
        alignment: const Alignment(0, -0.4),
        child: Kit(icon!, width: s, height: s),
      );
    }
    return const SizedBox.shrink();
  }

  Widget _card(UiGrid? grid) {
    final (hi, metal, shade) = tierRims[tier.clamp(1, 5)]!;
    Widget portrait = _portrait(grid);
    if (grey) {
      portrait = ColorFiltered(colorFilter: _grey, child: portrait);
    }
    final slots = stars == null ? 0 : maxStars;
    final starsW = slots * 11.0 - 2;
    return Stack(
      children: [
        const Positioned.fill(child: ColoredBox(color: ink)),
        Positioned(
          left: 1,
          top: 1,
          right: 1,
          bottom: 1,
          child: ColoredBox(color: hi),
        ),
        Positioned(
          left: 2,
          top: 2,
          right: 1,
          bottom: 2,
          child: ColoredBox(color: metal),
        ),
        const Positioned(
          left: 4,
          top: 4,
          right: 4,
          bottom: 5,
          child: ColoredBox(color: ink),
        ),
        Positioned(
          left: 60,
          top: 4,
          right: 1,
          bottom: 2,
          child: ColoredBox(color: shade),
        ),
        Positioned(
          left: 4,
          top: 71,
          right: 4,
          bottom: 2,
          child: ColoredBox(color: shade),
        ),
        Positioned(left: 5, top: 5, width: 54, height: 50, child: portrait),
        if (unknown)
          const Positioned(
            left: 5,
            top: 5,
            width: 54,
            height: 50,
            child: Center(
              child: PixText('?', key: ValueKey('tile_unknown'), size: 24),
            ),
          ),
        const Positioned(
          left: 5,
          top: 55,
          width: 54,
          height: 15,
          child: ColoredBox(color: _band),
        ),
        if (level != null)
          Positioned(
            left: 5,
            top: 41,
            width: 54,
            height: 14,
            child: DecoratedBox(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x000D0B14), Color(0xE60D0B14)],
                  stops: [0, 0.45],
                ),
              ),
              child: Center(child: _Level(level!, lvLabel)),
            ),
          ),
        for (var s = 0; s < slots; s++)
          Positioned(
            left: 32 - starsW / 2 + 11.0 * s,
            top: 59,
            child: Kit(
              Kit.built(s < stars! ? 'star_on' : 'star_off'),
              width: 9,
              height: 9,
            ),
          ),
        if (stars == null && count != null)
          Positioned(
            left: 5,
            top: 55,
            width: 54,
            height: 15,
            child: Center(child: NumText(count!, size: 10)),
          ),
      ],
    );
  }
}

/// "Lv" small in gold, the level larger (mockup 05's card).
class _Level extends StatelessWidget {
  const _Level(this.level, this.lv);
  final int level;
  final String? lv;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      if (lv != null && lv!.isNotEmpty) ...[
        NumText(lv!, size: 8, color: _g3),
        const SizedBox(width: 2),
      ],
      NumText('$level', size: 10),
    ],
  );
}

const _grey = ColorFilter.matrix([
  0.2126 * 0.55, 0.7152 * 0.55, 0.0722 * 0.55, 0, 0, //
  0.2126 * 0.55, 0.7152 * 0.55, 0.0722 * 0.55, 0, 0, //
  0.2126 * 0.55, 0.7152 * 0.55, 0.0722 * 0.55, 0, 0, //
  0, 0, 0, 1, 0,
]);

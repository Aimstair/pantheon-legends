import 'package:flutter/material.dart';
import 'package:pl_content/pl_content.dart';

import '../core/boot.dart';
import '../preview/market_preview.dart';
import '../state/game.dart';
import 'kit.dart';
import 'screen_frame.dart' show PageBricks;
import 'summon_reveal.dart' show PixLock, greyFilter;

// Mockup palette (kit3.css / mockup.css) for the Marketplace screens.
const mN1 = Color(0xFF1F1A2E);
const mN4 = Color(0xFF847C96);
const mN5 = Color(0xFFB3ABC0);
const mN6 = Color(0xFFDCD6E4);
const mG2 = Color(0xFFD4A02A);
const mG3 = Color(0xFFF2D065);
const mG4 = Color(0xFFFFF2B3);
const mAb3 = Color(0xFFC98CE8);
const mF3 = Color(0xFFFF9A3C);
const mIce2 = Color(0xFF6FB2E0);
const mWarnText = Color(0xFFF7DCC0);
const mChipNavy = Color(0xFF1B2350);

/// The mockups' label letter spacing (`.L`: 0.5 px).
const marketLetterSpacing = TextStyle(letterSpacing: 0.5);

/// Every Marketplace action that needs the server (Buy, List, Cancel, Open
/// mail) ends here while the cloud isn't built: the button has already
/// pressed, and the offline toast (`state.offline`, ui-spec §5.10) shows.
/// Nothing is saved and no service is called.
void marketOffline(BuildContext context, Strings t) =>
    showToast(context, t('state.offline'));

/// "41h" under two days, "2d" from two days (the mockups' time-left form;
/// the unit letters sit inside `market.time_left`'s `{time}`, as
/// `offline.away` does with [fmtAway]).
String fmtLeft(Duration d) {
  final h = d.inHours;
  return h >= 48 ? '${d.inDays}d' : '${h}h';
}

/// "Shiny Thor" for a shiny unit (`unit.form.shiny` + its name), else the
/// unit's, gear piece's or material's name.
String marketName(Strings t, MarketItem item, {bool shinyPrefix = false}) {
  switch (item.kind) {
    case MarketKind.unit:
      final n = t('unit.${item.id}.name');
      return shinyPrefix && item.shiny ? '${t('unit.form.shiny')} $n' : n;
    case MarketKind.gear:
      return t('gear.piece.${item.gearSlot}', {
        'set': t('gear.set.${item.gearSet}'),
      });
    case MarketKind.material:
      return t.has('item.${item.id}')
          ? t('item.${item.id}')
          : t('item.${item.itemKey}');
    case MarketKind.cosmetic:
      return item.id;
  }
}

/// The grey sub-line on a listing card: Shiny God / Shiny Primordial /
/// Season unit for units, the rarity for gear, nothing for materials.
String marketSubline(Strings t, Content c, MarketItem item) {
  switch (item.kind) {
    case MarketKind.unit:
      final def = c.unitById[item.id]!;
      if (def.tradableWhen == 'shiny_paid') return t('market.tier.season');
      return def.tier >= 5
          ? t('market.tier.shiny_primordial')
          : t('market.tier.shiny_god');
    case MarketKind.gear:
      return t('gear.rarity.${item.rarity}');
    case MarketKind.material:
    case MarketKind.cosmetic:
      return '';
  }
}

/// Name colour by tier on listing cards (mockup 36: Gods gold, Primordials
/// violet, the season unit light).
Color marketNameColor(Content c, MarketItem item) {
  if (item.kind != MarketKind.unit) return mG3;
  final def = c.unitById[item.id]!;
  if (def.tradableWhen == 'shiny_paid') return mN6;
  return def.tier >= 5 ? mAb3 : mG3;
}

/// The element icon of a unit, or null.
String? marketElementIcon(Content c, MarketItem item) =>
    item.kind == MarketKind.unit
    ? 'assets/icons/el_${c.unitById[item.id]!.element}.png'
    : null;

/// The Offerings icon and a price (currency shows its icon, never its name).
class PriceLabel extends StatelessWidget {
  const PriceLabel(this.price, {super.key, this.size = 12, this.icon = 16});

  final int price;
  final double size;
  final double icon;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Kit('assets/icons/cur_offerings.png', width: icon, height: icon),
      const SizedBox(width: 3),
      NumText(fmtNum(price), size: size),
    ],
  );
}

/// The kit button label: Pixelify 700, upper case, 15 px (mockups' `.L`
/// at 15 with `font-weight:700`).
Widget marketButtonLabel(
  String text, {
  Color color = cream,
  double size = 15,
}) => Text(
  text.toUpperCase(),
  maxLines: 1,
  textHeightBehavior: const TextHeightBehavior(
    applyHeightToFirstAscent: false,
    applyHeightToLastDescent: false,
    leadingDistribution: TextLeadingDistribution.even,
  ),
  style: TextStyle(
    fontFamily: 'PixelifySans',
    fontWeight: FontWeight.w700,
    fontSize: size,
    height: 1.0,
    letterSpacing: 0.5,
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
);

/// A kit tab (tab_on / tab_off bitmaps): the on tab carries an ink label,
/// the off tab a grey outlined one.
class MarketTabButton extends StatelessWidget {
  const MarketTabButton({
    super.key,
    required this.label,
    required this.on,
    required this.width,
    this.onTap,
  });

  final String label;
  final bool on;
  final double width;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Framed(
      image: Kit.built('tab_${on ? 'on' : 'off'}_${width.round()}x30'),
      width: width,
      height: 30,
      child: PixText(label, size: 12, color: on ? ink : mN4),
    ),
  );
}

/// The flat chip of mockup 38 (Units · Gear · Materials · Cosmetics):
/// gold when on, navy when off, 2 px ink border.
class MarketChip extends StatelessWidget {
  const MarketChip({
    super.key,
    required this.label,
    required this.on,
    this.width = 116,
    this.onTap,
  });

  final String label;
  final bool on;
  final double width;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      width: width,
      height: 26,
      decoration: BoxDecoration(
        color: on ? mG2 : mChipNavy,
        border: Border.all(color: ink, width: 2),
      ),
      alignment: Alignment.center,
      child: PixText(label, size: 10, upper: false, color: on ? ink : mN5),
    ),
  );
}

/// A market item's tile: a unit's portrait (shiny mark on shinies), or a
/// gear piece / material in its item frame with the stack count. [grey]
/// draws a bound item greyed with a lock (ui-spec §6.18).
class MarketItemTile extends StatelessWidget {
  const MarketItemTile({
    super.key,
    required this.item,
    this.size = 72,
    this.grey = false,
  });

  final MarketItem item;
  final double size;
  final bool grey;

  @override
  Widget build(BuildContext context) {
    final mark = size >= 72 ? 27.0 : 19.0;
    Widget body;
    if (item.kind == MarketKind.unit) {
      body = Kit(
        marketUnitTile(item.id, shiny: item.shiny, size: size >= 72 ? 72 : 56),
        width: size,
        height: size,
      );
    } else {
      final frame = switch (item.itemKey) {
        'core' => 'prism',
        'crest' => 'gold',
        'dust' || 'fate_thread' => 'prism',
        'sigil' || 'ore' => 'silver',
        _ => item.rarity == 'legendary' ? 'gold' : 'silver',
      };
      final f = size >= 64 ? 64.0 : 56.0;
      final ic = size >= 64 ? 32.0 : 16.0;
      body = SizedBox(
        width: size,
        height: size,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Kit(
              Kit.built(f == 64 ? 'itf_A_$frame' : 'itf_A56_$frame'),
              width: f,
              height: f,
            ),
            Kit(marketItemIcon(item), width: ic, height: ic),
            if (item.qty > 1)
              Positioned(
                right: (size - f) / 2 + 4,
                bottom: (size - f) / 2 + 3,
                child: NumText('x${fmtNum(item.qty)}', size: 8, bold: true),
              ),
            if (item.kind == MarketKind.gear && item.enhance > 0)
              Positioned(
                left: (size - f) / 2 + 4,
                top: (size - f) / 2 + 4,
                child: NumText('+${item.enhance}', size: 8, bold: true),
              ),
          ],
        ),
      );
    }
    if (grey) {
      body = ColorFiltered(colorFilter: greyFilter(0.6), child: body);
    }
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          body,
          if (grey)
            const Positioned.fill(child: Center(child: PixLock(size: 16))),
          if (!grey && item.shiny)
            Positioned(
              left: -6,
              top: -6,
              child: Kit(
                Kit.built('shiny_mark_${mark.round()}'),
                width: mark,
                height: mark,
              ),
            ),
        ],
      ),
    );
  }
}

/// The Marketplace header (ui-spec §5.2, mockups 36–40): back coin, title,
/// and the currency tablet with Offerings and Gold (the mockups' pair), on
/// the Q59 grid (960 wide, 432–720 tall); [builder] lays the body out.
class MarketFrame extends StatelessWidget {
  const MarketFrame({
    super.key,
    required this.title,
    required this.g,
    required this.builder,
  });

  final String title;
  final GameModel g;
  final List<Widget> Function(UiGrid grid) builder;

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: PageBricks.mortar,
    body: UiStage.grid(
      // The mockups' `.L` labels carry 0.5 px letter spacing.
      gridBuilder: (context, grid) => DefaultTextStyle.merge(
        style: marketLetterSpacing,
        child: Stack(
          children: [
            // The mockups' page: navy bricks (bg_page.png, Q60).
            const Positioned.fill(child: PageBricks()),
            Positioned(
              left: 0,
              top: 0,
              width: grid.width,
              height: 64,
              child: Kit(Kit.built('hdr_960x64')),
            ),
            Positioned(
              left: 12,
              top: 10,
              child: GestureDetector(
                key: const ValueKey('market.back'),
                onTap: () => Navigator.of(context).maybePop(),
                child: Kit(Kit.built('coin_back'), width: 44, height: 44),
              ),
            ),
            Positioned(
              left: 66,
              top: 20,
              child: PixText(title, size: 22, color: gold),
            ),
            Positioned(
              left: grid.width - 10 - 282,
              top: 16,
              child: SizedBox(
                width: 282,
                height: 32,
                child: Stack(
                  children: [
                    Positioned.fill(child: Kit(Kit.built('tablet_282x32'))),
                    Positioned.fill(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _cur('cur_offerings', g.s.offerings),
                          const SizedBox(width: 22),
                          _cur('cur_gold', g.s.gold),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            ...builder(grid),
          ],
        ),
      ),
    ),
  );

  static Widget _cur(String icon, int v) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Kit('assets/icons/$icon.png', width: 16, height: 16),
      const SizedBox(width: 3),
      NumText(fmtNum(v), size: 13),
    ],
  );
}

/// A down caret (▾) or arrow (↑ / ↓), painted: the pixel font has no
/// glyph for them.
class MarketArrow extends StatelessWidget {
  const MarketArrow({super.key, required this.up});

  final bool up;

  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: const Size(7, 9), painter: _ArrowPainter(up));
}

class _ArrowPainter extends CustomPainter {
  const _ArrowPainter(this.up);
  final bool up;

  @override
  void paint(Canvas canvas, Size size) {
    // A 5-wide head over 3 rows and a 1-wide shaft, in a 1 px ink outline.
    final rects = <Rect>[
      for (final (i, x, w) in const [(0, 3, 1), (1, 2, 3), (2, 1, 5)])
        Rect.fromLTWH(x.toDouble(), up ? i + 1.0 : 7.0 - i, w.toDouble(), 1),
      Rect.fromLTWH(3, up ? 4 : 1, 1, 4),
    ];
    final o = Paint()
      ..isAntiAlias = false
      ..color = ink;
    final p = Paint()
      ..isAntiAlias = false
      ..color = cream;
    for (final d in const [
      Offset(1, 0),
      Offset(-1, 0),
      Offset(0, 1),
      Offset(0, -1),
    ]) {
      for (final r in rects) {
        canvas.drawRect(r.shift(d), o);
      }
    }
    for (final r in rects) {
      canvas.drawRect(r, p);
    }
  }

  @override
  bool shouldRepaint(_ArrowPainter old) => old.up != up;
}

/// A vertically scrolling area with the kit's bottom fade and gold
/// scrollbar (as Bag and Squad) once [contentH] exceeds [h].
List<Widget> marketScrollArea({
  required double left,
  required double top,
  required double w,
  required double h,
  required double contentH,
  required Widget child,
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
        child: SizedBox(width: w, height: contentH, child: child),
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
      left: left + w + 6,
      top: top,
      width: 6,
      height: h,
      child: ColoredBox(
        color: mN1,
        child: Align(
          alignment: Alignment.topCenter,
          child: SizedBox(
            height: h * h / contentH,
            width: 6,
            child: const ColoredBox(color: mG2),
          ),
        ),
      ),
    ),
  ],
];

/// The close cross on the red close button (mockup 37 "✕"), painted in
/// whole units with an ink outline.
class MarketCross extends StatelessWidget {
  const MarketCross({super.key});

  @override
  Widget build(BuildContext context) =>
      const CustomPaint(size: Size(12, 12), painter: _CrossPainter());
}

class _CrossPainter extends CustomPainter {
  const _CrossPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final o = Paint()
      ..isAntiAlias = false
      ..color = ink;
    final p = Paint()
      ..isAntiAlias = false
      ..color = cream;
    // Two 2-wide diagonals, a 2 x 2 step per row.
    final rects = <Rect>[
      for (var i = 0; i < 6; i++) ...[
        Rect.fromLTWH(2.0 * i, 2.0 * i, 2, 2),
        Rect.fromLTWH(10.0 - 2 * i, 2.0 * i, 2, 2),
      ],
    ];
    for (final r in rects) {
      canvas.drawRect(r.inflate(1), o);
    }
    for (final r in rects) {
      canvas.drawRect(r, p);
    }
  }

  @override
  bool shouldRepaint(_CrossPainter old) => false;
}

import 'dart:ui' show PointMode;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pl_content/pl_content.dart';

import '../app.dart';
import '../core/boot.dart';
import '../preview/market_preview.dart';
import '../state/game.dart';
import 'kit.dart';
import 'market_widgets.dart';
import 'transitions.dart';

/// Opens the item detail over Browse (ui-spec §6.18, mockup 37).
Future<void> showMarketItem(
  BuildContext context, {
  required MarketListing listing,
}) => showKitDialog<void>(
  context: context,
  builder: (_) => MarketItemModal(listing: listing),
);

/// Marketplace item detail (mockup 37; positions from
/// screens/src/37-market-item.html, here relative to the 760 × 440 card):
/// the showcase with name and tags, base-form stats (units arrive at
/// level 1), the 7-day price line with its average and band (or open
/// pricing in the item's first week), the price and Buy, the relist note
/// and the listing's times. Buy shows the offline toast. Centred on the Q59
/// grid; on a short one (432) the card shortens by up to 24: the showcase
/// and the price line give the height, the rows below them move up.
class MarketItemModal extends ConsumerWidget {
  const MarketItemModal({super.key, required this.listing});

  final MarketListing listing;

  static const cardW = 760.0;
  static const cardH = 440.0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final g = ref.read(gameProvider);
    final t = ref.read(stringsProvider);
    final p = ref.watch(marketPreviewProvider);
    return UiStage.grid(
      gridBuilder: (context, grid) {
        final ch = (grid.height - 16).clamp(cardH - 24, cardH).floorToDouble();
        return Stack(
          children: [
            Positioned(
              left: ((grid.width - cardW) / 2).floorToDouble(),
              top: ((grid.height - ch) / 2).floorToDouble(),
              width: cardW,
              height: ch,
              child: Material(
                type: MaterialType.transparency,
                textStyle: marketLetterSpacing,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: _card(context, g, t, p, cardH - ch),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  List<Widget> _card(
    BuildContext context,
    GameModel g,
    Strings t,
    MarketPreview p,
    double d,
  ) {
    final c = g.content;
    final it = listing.item;
    final m = c.market;
    final band = priceBand(
      m,
      average: listing.average,
      openDaysLeft: listing.openDaysLeft,
      sales: listing.sales,
    );
    final el = marketElementIcon(c, it);
    return [
      Kit(Kit.built('mkd_760x440'), width: cardW, height: cardH - d),
      Positioned(
        left: 712,
        top: 12,
        child: KitButton(
          key: const ValueKey('market.item.close'),
          color: 'red',
          width: 40,
          height: 36,
          onTap: () => Navigator.of(context).pop(),
          child: const MarketCross(),
        ),
      ),
      // ---------------------------------------------------- showcase
      Positioned(
        left: 24,
        top: 26,
        child: Kit(Kit.built('mkd_show_280x300'), width: 280, height: 300 - d),
      ),
      if (it.shiny)
        Positioned(
          left: 24,
          top: 26,
          width: 280,
          height: 300 - d,
          child: const IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment(0, 0.1),
                  radius: 0.6,
                  colors: [Color(0x59F2D065), Color(0x00F2D065)],
                ),
              ),
            ),
          ),
        ),
      Positioned(left: 36 + d / 2, top: 34, child: _showcase(c, it, 256 - d)),
      if (it.shiny)
        for (final (x, y) in [
          (50.0, 54.0),
          (270.0, 80.0),
          (60.0, 250.0 - d),
          (280.0, 270.0 - d),
          (160.0, 40.0),
        ])
          Positioned(
            left: x,
            top: y,
            child: Kit(Kit.built('shiny_mark_19'), width: 19, height: 19),
          ),
      Positioned(
        left: 24,
        top: 290 - d,
        width: 280,
        height: 28,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (el != null) ...[
              Kit(el, width: 16, height: 16),
              const SizedBox(width: 5),
            ],
            PixText(
              marketName(t, it, shinyPrefix: true),
              size: 18,
              upper: false,
              color: mG3,
            ),
          ],
        ),
      ),
      Positioned(
        left: 24,
        top: 332 - d,
        width: 280,
        height: 16,
        child: Center(
          child: PixText(
            _tags(t, c, it),
            size: 10,
            upper: false,
            color: mN5,
            outline: false,
          ),
        ),
      ),
      Positioned(
        left: 24,
        top: 354 - d,
        width: 280,
        height: 32,
        child: Center(
          child: PixText(
            t('market.relist_hold'),
            size: 9,
            upper: false,
            color: mN4,
            outline: false,
          ),
        ),
      ),
      // ------------------------------------------------------- stats
      if (it.kind == MarketKind.unit)
        Positioned(
          left: 328,
          top: 26,
          width: 400,
          height: 20,
          child: Align(
            alignment: Alignment.centerLeft,
            child: PixText(
              t('market.arrives_as'),
              size: 11,
              upper: false,
              color: mG4,
            ),
          ),
        ),
      ..._stats(g, t, it),
      if (it.shiny)
        Positioned(
          left: 328,
          top: 124,
          width: 400,
          height: 14,
          child: Align(
            alignment: Alignment.centerLeft,
            child: PixText(
              t('market.shiny_kept'),
              size: 9,
              upper: false,
              color: mN5,
              outline: false,
            ),
          ),
        ),
      // -------------------------------------------------- price line
      Positioned(
        left: 328,
        top: 146,
        child: PixText(t('market.last7'), size: 11, color: mG3),
      ),
      Positioned(
        left: 548,
        top: 144,
        width: 180,
        height: 16,
        child: Align(
          alignment: Alignment.centerRight,
          child: PixText(
            t('market.median', {'price': fmtNum(listing.average)}),
            size: 10,
            upper: false,
            color: mN5,
            outline: false,
          ),
        ),
      ),
      Positioned(
        left: 328,
        top: 166,
        child: Kit(Kit.built('spark_400x96'), width: 400, height: 96 - d),
      ),
      Positioned(
        left: 328,
        top: 166,
        width: 400,
        height: 96 - d,
        child: CustomPaint(
          painter: MarketSparkline(listing.week, listing.average),
        ),
      ),
      Positioned(
        left: 328,
        top: 266 - d,
        width: 400,
        height: 14,
        child: Align(
          alignment: Alignment.centerLeft,
          child: PixText(
            band.open
                ? t('market.band_open', {'days': listing.openDaysLeft})
                : t('market.band', {
                    'min': fmtNum(band.min),
                    'max': fmtNum(band.max),
                    'pct': m.pricing.bandPct,
                  }),
            key: const ValueKey('market.item.band'),
            size: 9,
            upper: false,
            color: mN5,
            outline: false,
          ),
        ),
      ),
      // ------------------------------------------------- price + Buy
      Positioned(
        left: 328,
        top: 288 - d,
        child: Kit(Kit.built('mkprice_400x48'), width: 400, height: 48),
      ),
      Positioned(
        left: 340,
        top: 288 - d,
        width: 120,
        height: 48,
        child: Align(
          alignment: Alignment.centerLeft,
          child: PixText(t('market.price'), size: 12, color: mN5),
        ),
      ),
      Positioned(
        left: 468,
        top: 288 - d,
        width: 248,
        height: 48,
        child: Align(
          alignment: Alignment.centerRight,
          child: PriceLabel(listing.price, size: 16),
        ),
      ),
      Positioned(
        left: 328,
        top: 346 - d,
        child: KitButton(
          key: const ValueKey('market.buy'),
          color: 'gold',
          width: 400,
          height: 46,
          onTap: () => marketOffline(context, t),
          child: marketButtonLabel(t('market.buy')),
        ),
      ),
      Positioned(
        left: 24,
        top: 396 - d,
        width: 704,
        height: 30,
        child: Center(
          child: PixText(
            t('market.listed_meta', {
              'ago': fmtLeft(listing.listedAgo),
              'left': fmtLeft(listing.left),
              'n': p.purchasesToday,
            }),
            size: 10,
            upper: false,
            color: mN5,
            outline: false,
          ),
        ),
      ),
    ];
  }

  /// The 256 px showcase (units), or the item's 32 px icon at ×8, in a
  /// [size] box (smaller on a short grid; the art snaps to a whole scale).
  Widget _showcase(Content c, MarketItem it, double size) {
    if (it.kind != MarketKind.unit) {
      return SizedBox(
        width: size,
        height: size,
        child: Center(child: Kit(marketItemIcon(it), width: 128, height: 128)),
      );
    }
    final a = c.unitById[it.id]!.art;
    final show = it.shiny ? (a.shinyShowcase ?? a.showcase) : a.showcase;
    return Kit(
      'assets/${show ?? (it.shiny ? a.shinySprite : a.sprite)}',
      width: size,
      height: size,
    );
  }

  /// "God · Storm · Mystic" (tier, element, role), or the gear's set and
  /// rarity, or nothing.
  static String _tags(Strings t, Content c, MarketItem it) {
    switch (it.kind) {
      case MarketKind.unit:
        final d = c.unitById[it.id]!;
        return [
          t('unit.tier.t${d.tier}'),
          t('element.${d.element}'),
          t('role.${d.primaryRole}'),
        ].join(' · ');
      case MarketKind.gear:
        return [
          t('gear.set.${it.gearSet}'),
          t('gear.rarity.${it.rarity}'),
        ].join(' · ');
      case MarketKind.material:
      case MarketKind.cosmetic:
        return '';
    }
  }

  /// Four stat tiles: base-form level-1 stats for units (ui-spec §6.18),
  /// main stat, Enhance, Ascension and rarity for gear; materials show
  /// their description.
  List<Widget> _stats(GameModel g, Strings t, MarketItem it) {
    final c = g.content;
    List<(String, String, String)> rows;
    switch (it.kind) {
      case MarketKind.unit:
        final d = c.unitById[it.id]!;
        final r = c.market.unitReset;
        final s = g.builder.pipeline.compute(
          d,
          level: r.level,
          ascension: r.ascension,
          shiny: it.shiny,
        );
        rows = [
          ('cur_ichor', t('unit.stats.hp'), fmtNum(s.hp)),
          ('role_striker', t('unit.stats.atk'), fmtNum(s.atk)),
          ('ui_squad', t('unit.stats.def'), fmtNum(s.def)),
          ('ui_speed', t('unit.stats.spd'), fmtNum(s.spd)),
        ];
      case MarketKind.gear:
        final stat = c.gear.slots[it.gearSlot]!.first;
        final base = c.gear.mainValue[it.rarity]![stat]!;
        final v = base * (1 + c.gear.enhance.perLevelOfBase * it.enhance);
        rows = [
          (
            'role_striker',
            t('stat.${stat.replaceAll('_pct', '')}'),
            '${v.round()}%',
          ),
          ('ui_event', t('gear.enhance'), '+${it.enhance}'),
          ('ui_quests', t('market.reset.ascension'), '${it.stars}★'),
          ('ui_chest', t('gear.rarity.${it.rarity}'), ''),
        ];
      case MarketKind.material:
      case MarketKind.cosmetic:
        return [
          Positioned(
            left: 328,
            top: 52,
            width: 400,
            height: 62,
            child: Text(
              t.has('item.${it.itemKey}.desc')
                  ? t('item.${it.itemKey}.desc')
                  : '',
              maxLines: 3,
              style: const TextStyle(
                fontFamily: 'PixelifySans',
                fontWeight: FontWeight.w600,
                fontSize: 11,
                height: 1.4,
                letterSpacing: 0.5,
                color: mN6,
              ),
            ),
          ),
        ];
    }
    return [
      for (final (i, (icon, label, value)) in rows.indexed) ...[
        Positioned(
          left: 328 + 204.0 * (i % 2),
          top: 52 + 34.0 * (i ~/ 2),
          child: Kit(Kit.built('mst_196x28'), width: 196, height: 28),
        ),
        Positioned(
          left: 334 + 204.0 * (i % 2),
          top: 52 + 34.0 * (i ~/ 2),
          width: 22,
          height: 28,
          child: Center(
            child: Kit('assets/icons/$icon.png', width: 16, height: 16),
          ),
        ),
        Positioned(
          left: 360 + 204.0 * (i % 2),
          top: 52 + 34.0 * (i ~/ 2),
          width: 80,
          height: 28,
          child: Align(
            alignment: Alignment.centerLeft,
            child: PixText(label, size: 11, upper: false),
          ),
        ),
        Positioned(
          left: 440 + 204.0 * (i % 2),
          top: 52 + 34.0 * (i ~/ 2),
          width: 74,
          height: 28,
          child: Align(
            alignment: Alignment.centerRight,
            child: NumText(value, size: 13),
          ),
        ),
      ],
    ];
  }
}

/// The 7-day price line (mockup 37): a dashed average line, the gold
/// polyline and a square marker per day, scaled so the widest swing from
/// the average fills 30 units either side of it.
class MarketSparkline extends CustomPainter {
  MarketSparkline(this.week, this.average);

  final List<int> week;
  final int average;

  @override
  void paint(Canvas canvas, Size size) {
    if (week.isEmpty || average <= 0) return;
    // Mockup 37: the average at 51 of 96, swings up to 30 either side;
    // a shorter line (Q59, short grid) keeps the proportions.
    const left = 14.0, right = 14.0;
    final mid = (51 * size.height / 96).roundToDouble();
    final dash = Paint()
      ..isAntiAlias = false
      ..color = mN4;
    for (var x = 10.0; x < size.width - 10; x += 8) {
      canvas.drawRect(Rect.fromLTWH(x, mid, 4, 1), dash);
    }
    var dev = 0.0;
    for (final p in week) {
      dev = dev < (p / average - 1).abs() ? (p / average - 1).abs() : dev;
    }
    final k = dev == 0 ? 0.0 : 30 * size.height / 96 / dev;
    final step = week.length > 1
        ? (size.width - left - right) / (week.length - 1)
        : 0.0;
    final pts = [
      for (final (i, p) in week.indexed)
        Offset(
          (left + step * i).roundToDouble(),
          (mid - (p / average - 1) * k).roundToDouble(),
        ),
    ];
    final line = Paint()
      ..isAntiAlias = false
      ..color = mG3
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    canvas.drawPoints(PointMode.polygon, pts, line);
    final dot = Paint()
      ..isAntiAlias = false
      ..color = mG4;
    final rim = Paint()
      ..isAntiAlias = false
      ..color = ink;
    for (final o in pts) {
      canvas.drawRect(Rect.fromLTWH(o.dx - 3, o.dy - 3, 6, 6), rim);
      canvas.drawRect(Rect.fromLTWH(o.dx - 2, o.dy - 2, 4, 4), dot);
    }
  }

  @override
  bool shouldRepaint(MarketSparkline old) =>
      old.week != week || old.average != average;
}

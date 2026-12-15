import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pl_content/pl_content.dart';

import '../app.dart';
import '../core/boot.dart';
import '../preview/market_preview.dart';
import '../state/game.dart';
import 'kit.dart';
import 'market_widgets.dart';
import 'portrait_tile.dart' show SelectGlow;
import 'store_kit.dart' show Reflow;
import 'transitions.dart';

/// Rounds [v] to three significant figures, so the price shown with the
/// K/M rule is the price listed.
int marketRound(num v) {
  if (v < 1000) return v.round();
  final mag = math.pow(10, (math.log(v) / math.ln10).floor() - 2).toInt();
  return (v / mag).round() * mag;
}

/// Marketplace Sell (ui-spec §6.18, mockup 38; positions from
/// screens/src/38-market-sell.html): the seller's inventory on the left
/// (Units · Gear · Materials · Cosmetics; bound items greyed with a lock
/// and the reason) and the chosen item on the right with the price field,
/// its band, the fee and tax preview and List. Units go through the reset
/// warning (39) first; the final confirm shows the offline toast. On the
/// Q59 grid below 540 both panels shorten (the inventory scrolls) and the
/// right panel's rows close up; above 540 the screen centres.
class MarketSellScreen extends ConsumerStatefulWidget {
  const MarketSellScreen({super.key, this.tab = MarketTab.units});

  final MarketTab tab;

  @override
  ConsumerState<MarketSellScreen> createState() => MarketSellScreenState();
}

class MarketSellScreenState extends ConsumerState<MarketSellScreen> {
  late final GameModel g = ref.read(gameProvider);
  late final Strings t = ref.read(stringsProvider);
  late MarketTab _tab = widget.tab;
  SellEntry? _picked;
  int? _price;

  Content get c => g.content;
  MarketFile get m => c.market;

  List<SellEntry> _entries(MarketPreview p) => [
    for (final e in p.inventory)
      if (e.item.tab == _tab) e,
  ];

  String? _block(MarketPreview p, SellEntry e) =>
      tradeBlock(c, e.item, region: p.region);

  SellEntry? _current(MarketPreview p) {
    final list = _entries(p);
    if (_picked != null && list.contains(_picked)) return _picked;
    return list.where((e) => _block(p, e) == null).firstOrNull;
  }

  ({int min, int max, bool open}) _band(SellEntry e) =>
      priceBand(m, average: e.average, openDaysLeft: e.openDaysLeft, sales: 99);

  int _priceOf(SellEntry e) {
    final b = _band(e);
    return (_price ?? e.average ?? b.min).clamp(b.min, b.max);
  }

  /// The slider position (0..1) of [price]: linear inside a band, log
  /// scale over open pricing's floor-to-ceiling range.
  double _pos(SellEntry e, int price) {
    final b = _band(e);
    if (b.max <= b.min) return 0;
    if (!b.open) return (price - b.min) / (b.max - b.min);
    return math.log(price / b.min) / math.log(b.max / b.min);
  }

  int _fromPos(SellEntry e, double x) {
    final b = _band(e);
    final v = b.open
        ? b.min * math.pow(b.max / b.min, x)
        : b.min + (b.max - b.min) * x;
    return marketRound(v).clamp(b.min, b.max);
  }

  void _pick(SellEntry e) => setState(() {
    _picked = e;
    _price = null;
  });

  Future<void> _list(MarketPreview p, SellEntry e, int price) async {
    if (e.item.kind == MarketKind.unit) {
      final go = await showKitDialog<bool>(
        context: context,
        builder: (_) => MarketResetModal(entry: e, price: price),
      );
      if (go != true || !mounted) return;
    }
    if (mounted) marketOffline(context, t);
  }

  Widget _tile(MarketPreview p, SellEntry e, double x, double y, bool on) {
    final block = _block(p, e);
    final ok = block == null;
    final reason = ok
        ? t('market.sell.tradable')
        : (t.has(block) ? t(block) : '');
    return Positioned(
      left: x - 18,
      top: y,
      width: 108,
      height: 112,
      child: GestureDetector(
        key: ValueKey('market.sell.item.${e.item.id}.${e.item.shiny}'),
        onTap: ok ? () => _pick(e) : null,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // The chosen item (Q64): lifted with the gold rim.
            Positioned(
              left: 18,
              top: 0,
              child: SelectGlow(
                key: ValueKey('market.sell.glow.${e.item.id}.${e.item.shiny}'),
                on: on,
                child: MarketItemTile(item: e.item, grey: !ok),
              ),
            ),
            Positioned(
              left: 0,
              top: 78,
              width: 108,
              height: 14,
              child: Center(
                child: PixText(
                  marketName(t, e.item, shinyPrefix: true),
                  size: 10,
                  upper: false,
                  maxLines: 1,
                  color: ok ? cream : mN4,
                  outline: ok,
                ),
              ),
            ),
            Positioned(
              left: 0,
              top: 94,
              width: 108,
              height: 14,
              child: Center(
                child: PixText(
                  reason,
                  key: ValueKey('market.sell.reason.${e.item.id}'),
                  size: 9,
                  upper: false,
                  color: ok ? leaf3 : mN4,
                  outline: false,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// "God · Storm · Striker · Lv 60 · 5★", or the gear's tags, or the
  /// stack size.
  String _sub(SellEntry e) {
    final it = e.item;
    switch (it.kind) {
      case MarketKind.unit:
        final d = c.unitById[it.id]!;
        return [
          t('unit.tier.t${d.tier}'),
          t('element.${d.element}'),
          t('role.${d.primaryRole}'),
          t('common.lv', {'level': e.level}),
          if (e.stars > 0) '${e.stars}★',
        ].join(' · ');
      case MarketKind.gear:
        return [
          t('gear.set.${it.gearSet}'),
          t('gear.rarity.${it.rarity}'),
          '+${it.enhance}',
          if (it.stars > 0) '${it.stars}★',
        ].join(' · ');
      case MarketKind.material:
      case MarketKind.cosmetic:
        return 'x${fmtNum(it.qty)}';
    }
  }

  Widget _feeRow(
    double rx,
    double y,
    double h,
    String label,
    Widget value, {
    bool passRate = false,
    Color color = mN6,
    Key? key,
  }) => Positioned(
    left: rx + 20,
    top: y,
    width: 352,
    height: h,
    child: Stack(
      children: [
        Kit(Kit.built('frow_352x30'), width: 352, height: h),
        Positioned(
          left: 10,
          top: 0,
          width: 232,
          height: h,
          child: Row(
            children: [
              PixText(
                label,
                key: key,
                size: 10,
                upper: false,
                color: color,
                outline: color != mN6,
              ),
              if (passRate) ...[
                const SizedBox(width: 6),
                PixText(
                  t('market.sell.pass_rate'),
                  size: 10,
                  upper: false,
                  color: mG3,
                ),
              ],
            ],
          ),
        ),
        Positioned(
          right: 10,
          top: 0,
          width: 100,
          height: h,
          child: Align(alignment: Alignment.centerRight, child: value),
        ),
      ],
    ),
  );

  List<Widget> _right(MarketPreview p, Reflow r, double rx, SellEntry e) {
    final it = e.item;
    final pass = p.hasPass;
    final price = _priceOf(e);
    final b = _band(e);
    final fee = listingFee(m, price, pass: pass);
    final tax = saleTax(m, price, pass: pass);
    final cap = listingCap(m, pass: pass);
    final full = p.mine.length >= cap;
    final pos = _pos(e, price).clamp(0.0, 1.0);
    const trackW = 352.0;
    // Mockup 38's rows at 540, closing up to their 432 places.
    final ts = r.lerp(72, 56);
    final rowH = r.lerp(30, 26);
    final rowPitch = r.lerp(34, 28);
    final fee0 = r.y(290, 246);
    final listY = r.y(418, 346);
    final upsell = full && !pass;
    return [
      Positioned(
        left: rx + 20,
        top: r.y(92, 88),
        child: MarketItemTile(item: it, size: ts),
      ),
      Positioned(
        left: rx + 108,
        top: r.y(98, 90),
        child: PixText(
          marketName(t, it, shinyPrefix: true),
          size: 16,
          upper: false,
          color: mG3,
        ),
      ),
      Positioned(
        left: rx + 108,
        top: r.y(122, 110),
        child: PixText(
          _sub(e),
          size: 10,
          upper: false,
          color: mN5,
          outline: false,
        ),
      ),
      if (it.kind == MarketKind.unit)
        Positioned(
          left: rx + 108,
          top: r.y(140, 126),
          width: 264,
          height: 16,
          child: Align(
            alignment: Alignment.centerLeft,
            child: PixText(
              t('market.sell.resets'),
              size: 9,
              upper: false,
              color: mF3,
              outline: false,
            ),
          ),
        ),
      Positioned(
        left: rx + 20,
        top: r.y(180, 150),
        child: PixText(t('market.sell.your_price'), size: 11, color: mG3),
      ),
      Positioned(
        left: rx + 20,
        top: r.y(198, 166),
        child: Kit(
          Kit.built('pfield_352x40'),
          width: 352,
          height: r.lerp(40, 38),
        ),
      ),
      Positioned(
        left: rx + 30,
        top: r.y(198, 166),
        width: 332,
        height: r.lerp(40, 38),
        child: Align(
          alignment: Alignment.centerLeft,
          child: PriceLabel(
            price,
            key: const ValueKey('market.sell.price'),
            size: 16,
          ),
        ),
      ),
      Positioned(
        left: rx + 20,
        top: r.y(242, 206),
        width: 352,
        height: 14,
        child: Align(
          alignment: Alignment.centerLeft,
          child: PixText(
            b.open
                ? t('market.band_open', {'days': e.openDaysLeft})
                : t('market.sell.allowed', {
                    'min': fmtNum(b.min),
                    'max': fmtNum(b.max),
                    'avg': fmtNum(e.average ?? price),
                  }),
            key: const ValueKey('market.sell.band'),
            size: 9,
            upper: false,
            color: mN5,
            outline: false,
          ),
        ),
      ),
      // Price slider: drag or tap along the track.
      Positioned(
        left: rx + 20,
        top: r.y(256, 220),
        width: trackW,
        height: 22,
        child: GestureDetector(
          key: const ValueKey('market.sell.slider'),
          behavior: HitTestBehavior.opaque,
          onTapDown: (d) => setState(
            () =>
                _price = _fromPos(e, (d.localPosition.dx / trackW).clamp(0, 1)),
          ),
          onHorizontalDragUpdate: (d) => setState(
            () =>
                _price = _fromPos(e, (d.localPosition.dx / trackW).clamp(0, 1)),
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                left: 0,
                top: 8,
                width: trackW,
                height: 8,
                child: Container(
                  decoration: BoxDecoration(
                    color: mN1,
                    border: Border.all(color: ink, width: 2),
                  ),
                  alignment: Alignment.centerLeft,
                  child: SizedBox(
                    width: ((trackW - 4) * pos).roundToDouble(),
                    height: 4,
                    child: const ColoredBox(color: mG2),
                  ),
                ),
              ),
              Positioned(
                left: ((trackW - 12) * pos).roundToDouble(),
                top: 2,
                child: Container(
                  width: 12,
                  height: 18,
                  decoration: BoxDecoration(
                    color: mG3,
                    border: Border.all(color: ink, width: 2),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      _feeRow(
        rx,
        fee0,
        rowH,
        t('market.sell.fee', {'pct': pctOf(feeRate(m, pass: pass))}),
        NumText('-${fmtNum(fee)}', size: 12),
        passRate: pass,
        key: const ValueKey('market.sell.fee'),
      ),
      _feeRow(
        rx,
        fee0 + rowPitch,
        rowH,
        t('market.sell.tax', {'pct': pctOf(taxRate(m, pass: pass))}),
        NumText('-${fmtNum(tax)}', size: 12),
        passRate: pass,
        key: const ValueKey('market.sell.tax'),
      ),
      _feeRow(
        rx,
        fee0 + rowPitch * 2,
        rowH,
        t('market.sell.receive'),
        PriceLabel(
          sellerReceives(m, price, pass: pass),
          key: const ValueKey('market.sell.receive'),
        ),
        color: mG4,
      ),
      Positioned(
        left: rx + 20,
        top: r.y(394, 330),
        width: 352,
        height: 14,
        child: Center(
          child: PixText(
            t('market.sell.runs'),
            size: 9,
            upper: false,
            color: mN5,
            outline: false,
          ),
        ),
      ),
      Positioned(
        left: rx + 20,
        top: listY,
        child: KitButton(
          key: const ValueKey('market.sell.list'),
          color: 'green',
          width: 352,
          height: 46,
          onTap: full ? null : () => _list(p, e, price),
          child: marketButtonLabel(
            full
                ? t('market.sell.cap_full', {'n': p.mine.length, 'max': cap})
                : t('market.sell.list', {'price': fmtNum(price)}),
            size: full ? 12 : 15,
          ),
        ),
      ),
      if (upsell)
        Positioned(
          left: rx + 20,
          top: listY + 48,
          width: 352,
          height: 14,
          child: Center(
            child: PixText(
              t('market.sell.pass_upsell'),
              key: const ValueKey('market.sell.upsell'),
              size: 9,
              upper: false,
              color: mG3,
              outline: false,
            ),
          ),
        ),
      Positioned(
        left: rx + 20,
        top:
            listY +
            (upsell ? 64 : 58) -
            (upsell ? r.lerp(0, 2) : r.lerp(0, 10)),
        width: 352,
        height: upsell ? r.lerp(24, 14) : r.lerp(30, 26),
        child: Center(
          child: PixText(
            t('market.sell.rmt'),
            size: 9,
            upper: false,
            color: mN4,
            outline: false,
          ),
        ),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final p = ref.watch(marketPreviewProvider);
    final list = _entries(p);
    final cur = _current(p);
    return MarketFrame(
      title: t('market.sell').replaceAll('+', '').trim(),
      g: g,
      builder: (grid) {
        final r = Reflow(grid);
        const cols = 4;
        const pad = 0.0;
        final rows = (list.length + cols - 1) ~/ cols;
        final gridH = rows * 132.0;
        const rx = 552.0;
        return [
          Positioned(
            left: 16,
            top: r.y(72),
            child: Kit(Kit.built('sl_520x456'), width: 520, height: 456 - r.s),
          ),
          Positioned(
            left: 36,
            top: r.y(88),
            child: PixText(t('market.sell.pick'), size: 14, color: mG3),
          ),
          for (final (i, (tab, key)) in const [
            (MarketTab.units, 'market.tab.units'),
            (MarketTab.gear, 'market.tab.gear'),
            (MarketTab.materials, 'market.tab.materials'),
            (MarketTab.cosmetics, 'market.tab.cosmetics'),
          ].indexed)
            Positioned(
              left: 36 + 118.0 * i,
              top: r.y(116),
              child: MarketChip(
                key: ValueKey('market.sell.tab.${tab.name}'),
                label: t(key),
                on: _tab == tab,
                onTap: () => setState(() {
                  _tab = tab;
                  _picked = null;
                  _price = null;
                }),
              ),
            ),
          ...marketScrollArea(
            left: 36,
            top: r.y(150),
            w: 480,
            h: 270 - r.s,
            contentH: gridH,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                for (final (i, e) in list.indexed)
                  _tile(
                    p,
                    e,
                    pad + 22 + 122.0 * (i % cols),
                    6 + 132.0 * (i ~/ cols),
                    identical(e, cur),
                  ),
              ],
            ),
          ),
          if (list.isEmpty)
            Positioned(
              left: 36,
              top: r.y(150),
              width: 480,
              height: 270 - r.s,
              child: Center(
                child: PixText(
                  t('empty.search'),
                  size: 11,
                  upper: false,
                  color: mN4,
                ),
              ),
            ),
          if (_tab == MarketTab.units)
            Positioned(
              left: 36,
              top: r.bottom(432),
              width: 480,
              height: 30,
              child: Center(
                child: PixText(
                  t('market.sell.only'),
                  size: 9,
                  upper: false,
                  color: mN4,
                  outline: false,
                ),
              ),
            ),
          Positioned(
            left: 36,
            top: r.bottom(468),
            width: 480,
            height: 40,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                PixText(
                  t('market.sell.active', {'n': p.mine.length}),
                  key: const ValueKey('market.sell.active'),
                  size: 11,
                  upper: false,
                  color: mN5,
                ),
                if (p.hasPass) ...[
                  const SizedBox(width: 6),
                  const Kit(
                    'assets/icons/ui_pass.png',
                    key: ValueKey('market.pass_badge'),
                    width: 16,
                    height: 16,
                  ),
                ],
              ],
            ),
          ),
          Positioned(
            left: rx,
            top: r.y(72),
            child: Kit(Kit.built('sr_392x456'), width: 392, height: 456 - r.s),
          ),
          if (cur != null) ..._right(p, r, rx, cur),
        ];
      },
    );
  }
}

/// The reset warning before a unit is listed (ui-spec §6.18 "need a second
/// tap", GDD §9.11; mockup 39, positions relative to the 560 × 400 card):
/// every loss from market.json `unit_reset`, the gear that comes back, and
/// the listing fee. Pops true on "Tap again to list".
class MarketResetModal extends ConsumerWidget {
  const MarketResetModal({super.key, required this.entry, required this.price});

  final SellEntry entry;
  final int price;

  static const cardW = 560.0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final g = ref.read(gameProvider);
    final t = ref.read(stringsProvider);
    final p = ref.watch(marketPreviewProvider);
    final m = g.content.market;
    final r = m.unitReset;
    final e = entry;
    final name = marketName(t, e.item, shinyPrefix: true);
    String lv(int n) => t('common.lv', {'level': n});
    final rows = <(String, String)>[
      (t('market.reset.level'), '${lv(e.level)} → ${lv(r.level)}'),
      (t('market.reset.ascension'), '${e.stars}★ → ${r.ascension}★'),
      // The form is kept (market.json `form: kept`): its name, unchanged.
      (t('market.reset.evolution'), t('unit.${e.item.id}.name')),
      (
        t('market.reset.skills'),
        '${t('unit.skill.ultimate')} ${e.ultLevel} · '
            '${t('unit.skill.passive')} ${e.passiveLevel} → '
            '${r.skills} · ${r.skills}',
      ),
      (
        t('market.reset.blessing'),
        e.blessing == null
            ? t('unit.blessing.none')
            : '${t('blessing.${e.blessing}.name')} '
                  '(${t('blessing.rarity.${_rarity(g, e.blessing!)}')}) → '
                  '${t('unit.blessing.none')}',
      ),
    ];
    final fee = listingFee(m, price, pass: p.hasPass);
    return UiStage.grid(
      // Centred on the Q59 grid (70 from the top at 540, 16 at 432).
      gridBuilder: (context, grid) => Stack(
        children: [
          Positioned(
            left: ((grid.width - cardW) / 2).floorToDouble(),
            top: ((grid.height - 400) / 2).floorToDouble(),
            width: cardW,
            height: 400,
            child: Material(
              type: MaterialType.transparency,
              textStyle: marketLetterSpacing,
              child: Stack(
                children: [
                  Kit(Kit.built('warn_560x400'), width: cardW, height: 400),
                  Positioned(
                    left: 0,
                    top: 16,
                    width: cardW,
                    height: 30,
                    child: Center(
                      child: PixText(
                        t('market.reset.title', {'unit': name}),
                        size: 18,
                        upper: false,
                        color: mG4,
                      ),
                    ),
                  ),
                  Positioned(
                    left: 20,
                    top: 48,
                    width: 520,
                    height: 16,
                    child: Center(
                      child: PixText(
                        t('market.reset.body'),
                        size: 10,
                        upper: false,
                        color: mWarnText,
                        outline: false,
                      ),
                    ),
                  ),
                  for (final (i, (label, value)) in rows.indexed) ...[
                    Positioned(
                      left: 30,
                      top: 76 + 34.0 * i,
                      child: Kit(
                        Kit.built('lrow_500x30'),
                        width: 500,
                        height: 30,
                      ),
                    ),
                    Positioned(
                      left: 42,
                      top: 76 + 34.0 * i,
                      width: 150,
                      height: 30,
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: PixText(
                          label,
                          size: 11,
                          upper: false,
                          color: mWarnText,
                        ),
                      ),
                    ),
                    Positioned(
                      left: 192,
                      top: 76 + 34.0 * i,
                      width: 326,
                      height: 30,
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: PixText(
                          value,
                          size: 11,
                          upper: false,
                          color: mF3,
                        ),
                      ),
                    ),
                  ],
                  if (e.gearCount > 0)
                    Positioned(
                      left: 30,
                      top: 252,
                      width: 500,
                      height: 18,
                      child: Center(
                        child: PixText(
                          t('market.reset.gear', {'n': e.gearCount}),
                          size: 10,
                          upper: false,
                          color: leaf3,
                          outline: false,
                        ),
                      ),
                    ),
                  Positioned(
                    left: 60,
                    top: 290,
                    child: SizedBox(
                      width: 200,
                      height: 48,
                      child: Center(
                        child: KitButton.std(
                          key: const ValueKey('market.reset.cancel'),
                          color: 'navy',
                          onTap: () => Navigator.of(context).pop(false),
                          child: marketButtonLabel(t('common.cancel')),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 280,
                    top: 290,
                    child: SizedBox(
                      width: 220,
                      height: 48,
                      child: Center(
                        child: KitButton.std(
                          key: const ValueKey('market.reset.confirm'),
                          color: 'red',
                          wide: true,
                          onTap: () => Navigator.of(context).pop(true),
                          child: marketButtonLabel(t('market.reset.confirm')),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 0,
                    top: 350,
                    width: cardW,
                    height: 30,
                    child: Center(
                      child: PixText(
                        t('market.reset.fee', {'fee': fmtNum(fee)}),
                        key: const ValueKey('market.reset.fee'),
                        size: 9,
                        upper: false,
                        color: mWarnText,
                        outline: false,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  static String _rarity(GameModel g, String id) =>
      g.content.blessingById[id]?.rarity ?? 'common';
}

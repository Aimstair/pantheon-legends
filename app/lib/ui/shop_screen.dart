import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pl_content/pl_content.dart';

import '../app.dart';
import '../core/boot.dart';
import '../preview/shop_preview.dart';
import '../state/game.dart';
import 'kit.dart';
import 'screen_frame.dart';
import 'store_kit.dart';
import 'transitions.dart';

/// The Shop's tabs (ui-spec §6.11, labels from strings.md §4.11).
enum ShopTab { offers, offerings, passes, cosmetics, ichor }

/// Opens the Shop as a full screen (slides up 180 ms, ui-spec §4) on
/// [tab]. Runs on [preview] (local data from shop.json) until the cloud
/// (M6) is approved: purchases show the offline toast.
Future<void> openShop(
  BuildContext context, {
  ShopTab tab = ShopTab.offers,
  ShopPreview? preview,
}) => Navigator.of(context)
    .push<void>(SlideUpRoute(ShopScreen(initialTab: tab, preview: preview)));

const _tabKeys = {
  ShopTab.offers: 'shop.tab.offers',
  ShopTab.offerings: 'shop.tab.offerings',
  ShopTab.passes: 'shop.tab.pass',
  ShopTab.cosmetics: 'shop.tab.cosmetics',
  ShopTab.ichor: 'shop.tab.ichor',
};

/// ColorFilter for the mockups' `brightness(.8)` on the side Gods.
const _dim08 = ColorFilter.matrix([
  0.8, 0, 0, 0, 0, //
  0, 0.8, 0, 0, 0, //
  0, 0, 0.8, 0, 0, //
  0, 0, 0, 1, 0,
]);

/// The Newcomer's Offer God fan (mockups 08, 35): two side Gods turned
/// ±10° and dimmed, the centre God in front with the "?" badge, over a
/// gold glow. [x], [y] place the glow box's corner.
List<Widget> godFan(List<String> gods, double x, double y) {
  Widget side(String id, double dx, double deg) => Positioned(
    left: x + dx,
    top: y + 56,
    child: Transform.rotate(
      angle: deg * math.pi / 180,
      filterQuality: FilterQuality.none,
      child: ColorFiltered(
        colorFilter: _dim08,
        child: Kit(Kit.built('tile_${id}_72'), width: 72, height: 72),
      ),
    ),
  );
  return [
    Positioned(left: x, top: y, child: glow(220, 200, 0.45)),
    if (gods.isNotEmpty) side(gods[0], 6, -10),
    if (gods.length > 2) side(gods[2], 142, 10),
    // The mockup draws the centre God at 96 / 104 px; the 72 px tile stays
    // 1:1 on the same centre (rule 8).
    if (gods.length > 1)
      Positioned(
        key: const ValueKey('shop.newcomer.god'),
        left: x + 74,
        top: y + 42,
        child: Kit(Kit.built('tile_${gods[1]}_72'), width: 72, height: 72),
      ),
    Positioned(
      left: x + 136,
      top: y + 22,
      child: Container(
        width: 30,
        height: 24,
        decoration: BoxDecoration(
          color: g2,
          border: Border.all(color: ink, width: 2),
        ),
        alignment: Alignment.center,
        child: const PixText('?', size: 16),
      ),
    ),
  ];
}

/// "Ends in [time]" with the time in Silkscreen flame, then [tail]
/// (mockups 08, 35).
Widget endsLine(Strings t, String time, String tail, {double numSize = 14}) {
  final (pre, post) = splitAround(t('common.ends_in'), '{time}');
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      PixText(pre, size: 13, upper: false),
      const SizedBox(width: 8),
      NumText(time, size: numSize, color: f3),
      const SizedBox(width: 8),
      PixText(
        [if (post.isNotEmpty) post, '· $tail'].join(' '),
        size: 13,
        upper: false,
      ),
    ],
  );
}

/// The Newcomer's Offer reward tiles (every grant except the God, which
/// the fan shows), in shop.json order, laid out 3 + 2 at a 100 × 110 pitch
/// from ([x], [y]) (mockup 35) or 104 × 112 (mockup 08). A short last row
/// is centred under the first (owner, handoff-check Q71). Each tile has
/// its name under it ([newcomerTileName]).
List<Widget> newcomerTiles(
  Strings t,
  Product offer,
  double x,
  double y, {
  double dx = 100,
  double dy = 110,
}) {
  const perRow = 3;
  final grants = offer.grants.where((g) => g.item != 'unit_choice').toList();
  return [
    for (final (i, g) in grants.indexed)
      () {
        final look = rewardLook(g);
        final row = i ~/ perRow;
        final inRow = math.min(perRow, grants.length - row * perRow);
        final name = newcomerTileName(t, g, look);
        return Positioned(
          key: ValueKey('shop.newcomer.tile.${g.item}'),
          left: x + dx * (i % perRow) + dx * (perRow - inRow) / 2,
          top: y + dy * row,
          child: RewardTile(
            look: look,
            label: name,
            // The Newcomer rows of strings.md are long ("3x battle speed
            // for 3 days"): they may wrap to a second line.
            labelLines: name != null && name.length > 14 ? 2 : 1,
          ),
        );
      }(),
  ];
}

/// The name under a Newcomer's Offer tile: the item name (`item.*`), or for
/// the speed perk and the frame, which have no item name, their strings.md
/// Newcomer rows `shop.newcomer.speed` / `shop.newcomer.frame`. Those rows
/// are not in strings.json yet (handoff-check Q55 (a): the §4.11 table is
/// split by a blank line), so until the table is joined the two tiles show
/// no name; no text is made up for them.
String? newcomerTileName(Strings t, Grant g, RewardLook look) {
  final own = rewardName(t, look);
  if (own != null) return own;
  final k = switch (g.item) {
    'perk' when g.id == 'speed_3x' => 'shop.newcomer.speed',
    'frame' => 'shop.newcomer.frame',
    _ => null,
  };
  return k != null && t.has(k) ? t(k) : null;
}

/// The Shop (ui-spec §6.11, mockups 35 and 41; positions from
/// screens/src/35-shop.html and 41-shop-offerings.html), on the Q59 grid:
/// below 540 the featured card shortens (its Buy button moves under the God
/// fan) and the product cards and pack grid scroll.
class ShopScreen extends ConsumerStatefulWidget {
  const ShopScreen({super.key, this.initialTab = ShopTab.offers, this.preview});

  final ShopTab initialTab;
  final ShopPreview? preview;

  @override
  ConsumerState<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends ConsumerState<ShopScreen> {
  late final GameModel g = ref.read(gameProvider);
  late final Strings t = ref.read(stringsProvider);
  late final ShopPreview p = widget.preview ?? ShopPreview(g.content);
  late ShopTab _tab = _visible.contains(widget.initialTab)
      ? widget.initialTab
      : ShopTab.offers;
  late Duration _left = p.newcomerLeft;
  Timer? _tick;

  /// Tabs shown: Offerings is hidden where the region switch is off.
  List<ShopTab> get _visible => [
    for (final tab in ShopTab.values)
      if (tab != ShopTab.offerings || p.offeringPacksOn) tab,
  ];

  @override
  void initState() {
    super.initState();
    // The offer's countdown is genuine (ui-spec §6.11): it ticks down and
    // the offer leaves the featured slot when it reaches zero.
    if (p.newcomerActive) {
      _tick = Timer.periodic(const Duration(seconds: 1), (_) {
        setState(() => _left -= const Duration(seconds: 1));
        if (_left <= Duration.zero) _tick?.cancel();
      });
    }
  }

  @override
  void dispose() {
    _tick?.cancel();
    super.dispose();
  }

  void _buy() => showOfflineToast(context, t);

  @override
  Widget build(BuildContext context) {
    return ScreenFrame.grid(
      title: t('shop.title'),
      g: g,
      gridBuilder: (grid) {
        final r = Reflow(grid);
        return [
          for (final (i, tab) in _visible.indexed)
            Positioned(
              key: ValueKey('shop.tab.${tab.name}'),
              left: 16 + 114.0 * i,
              top: r.y(74),
              child: KitTab(
                label: t(_tabKeys[tab]!),
                on: tab == _tab,
                onTap: () => setState(() => _tab = tab),
              ),
            ),
          ...switch (_tab) {
            ShopTab.offers => _offers(r),
            ShopTab.offerings => _packs(
              r,
              p.offeringPacks,
              'cur_offerings',
              offerings: true,
            ),
            ShopTab.passes => _passes(r),
            ShopTab.cosmetics => _skins(r),
            ShopTab.ichor => _packs(r, p.ichorPacks, 'cur_ichor'),
          },
        ];
      },
    );
  }

  // ------------------------------------------------------------ Offers tab

  /// Below this reflow the featured card switches to its compact layout
  /// (Buy under the God fan, the tiles closer).
  static const _compactFrom = 0.15;

  List<Widget> _offers(Reflow r) {
    final offer = p.newcomer;
    final active = offer != null && _left > Duration.zero;
    final cards = <(Product, String, String, String, String?)>[
      if (p.supporter case final s?)
        (s, 'cur_ichor', 'prism', t('shop.supporter.title'), null),
      if (p.adFree case final a?)
        (
          a,
          'ui_chest',
          'gold',
          t('shop.ad_free.title'),
          t('shop.ad_free.body'),
        ),
      if (p.pass case final ps?)
        (ps, 'ui_pass', 'gold', t('pass.title'), t('pass.perk.speed')),
    ];
    return [
      Positioned(
        key: const ValueKey('shop.featured'),
        left: 16,
        top: r.y(116),
        child: Kit(
          Kit.built('shop_feat'),
          width: 580,
          height: 400 - r.s,
          slice: cardSlice,
        ),
      ),
      if (active)
        ..._newcomerCard(offer, r)
      else if (p.pass != null)
        ..._passFeature(p.pass!, r),
      // The product cards scroll where the grid is short of 540 (Q59).
      ...scrollArea(
        key: const ValueKey('shop.cards'),
        left: 612,
        top: r.y(116),
        w: 332,
        h: 400 - r.s,
        contentH: 132.0 * cards.length - 8,
        child: Stack(
          children: [
            for (final (i, (prod, icon, frame, title, sub)) in cards.indexed)
              ..._productCard(
                prod,
                0,
                132.0 * i,
                icon: icon,
                frame: frame,
                title: title,
                sub: sub,
                timer: prod == p.pass ? fmtTimer(p.passLeft) : null,
              ),
          ],
        ),
      ),
    ];
  }

  List<Widget> _newcomerCard(Product offer, Reflow r) {
    final compact = r.k > _compactFrom;
    final buy = KitButton.stdSize(r.grid);
    return [
      Positioned(
        left: 116,
        top: r.y(106),
        child: Framed(
          image: Kit.built('ttl_380x46_e0502a'),
          width: 380,
          height: 46,
          lip: 3,
          child: PixText(t('shop.newcomer.title'), size: 18, color: g4),
        ),
      ),
      Positioned(
        key: const ValueKey('shop.newcomer.ends'),
        left: 16,
        top: r.y(160),
        width: 580,
        height: 20,
        child: Center(
          child: endsLine(t, fmtTimer(_left), t('shop.newcomer.once')),
        ),
      ),
      // "God of your choice · pick 1 of 8" waits for its strings
      // (shop.newcomer.god, handoff-check Q55).
      ...godFan(p.fanGods, 46, r.y(compact ? 164 : 182)),
      ...newcomerTiles(
        t,
        offer,
        284,
        r.y(compact ? 186 : 200),
        dy: compact ? 96 : 110,
      ),
      // Compact: Buy sits under the God fan, on the card's bottom band. Q70
      // standard size, on the centre of the mockup's 220 × 60 button.
      Positioned(
        left: ((compact ? 156 : 306) - buy.width / 2).roundToDouble(),
        top: (r.bottom(422) + 30 - buy.height / 2).roundToDouble(),
        child: PriceButton.std(
          key: ValueKey('shop.price.${offer.id}'),
          top: splitAround(t('shop.buy'), '{price}').$1,
          label: ShopPreview.price(offer),
          onTap: _buy,
        ),
      ),
    ];
  }

  /// After the Newcomer's Offer ends the featured slot shows the season
  /// pass (ui-spec §6.11).
  List<Widget> _passFeature(Product pass, Reflow r) => [
    Positioned(
      left: 116,
      top: r.y(106),
      child: Framed(
        image: Kit.built('ttl_380x46_e0502a'),
        width: 380,
        height: 46,
        lip: 3,
        child: PixText(t('pass.title'), size: 18, color: g4),
      ),
    ),
    Positioned(
      left: 16,
      top: r.y(160),
      width: 580,
      height: 20,
      child: Center(
        child: PixText(
          t('common.ends_in', {'time': fmtTimer(p.passLeft)}),
          size: 13,
          upper: false,
        ),
      ),
    ),
    for (final (i, k) in const [
      'pass.perk.speed',
      'pass.perk.summon_skip',
      'pass.perk.shiny',
      'pass.perk.skin',
      'pass.perk.ichor',
    ].indexed)
      Positioned(
        left: 76,
        top: r.y(210, 192) + r.lerp(36, 22) * i,
        child: Row(
          children: [
            Kit('assets/icons/ui_pass.png', width: 16, height: 16),
            const SizedBox(width: 10),
            PixText(t(k), size: 13, upper: false),
          ],
        ),
      ),
    Positioned(
      left: 196,
      top: r.bottom(422),
      child: PriceButton(
        key: ValueKey('shop.price.${pass.id}'),
        top: splitAround(t('pass.unlock'), '{price}').$1,
        label: ShopPreview.price(pass),
        width: 220,
        height: 60,
        onTap: _buy,
      ),
    ),
  ];

  /// A product card (332 × 124, mockup 35 right column): reward tile,
  /// name, one-line contents, optional countdown and the price button.
  List<Widget> _productCard(
    Product prod,
    double x,
    double y, {
    required String icon,
    required String frame,
    required String title,
    String? sub,
    String? timer,
  }) => [
    Positioned(
      key: ValueKey('shop.card.${prod.id}'),
      left: x,
      top: y,
      child: Kit(
        Kit.built('shop_card'),
        width: 332,
        height: 124,
        slice: cardSlice,
      ),
    ),
    Positioned(
      left: x + 14,
      top: y + 30,
      child: RewardTile(
        look: (
          icon: icon,
          frame: frame,
          amount: null,
          nameKey: null,
          unitTile: null,
        ),
      ),
    ),
    Positioned(
      left: x + 92,
      top: y + 22,
      child: PixText(title, size: 16, color: gold),
    ),
    if (sub != null)
      Positioned(
        left: x + 92,
        top: y + 46,
        width: 226,
        child: Text(
          sub,
          maxLines: 2,
          style: const TextStyle(
            fontFamily: 'PixelifySans',
            fontWeight: FontWeight.w600,
            fontSize: 12,
            height: 1.2,
            letterSpacing: 0.5,
            color: n5,
          ),
        ),
      ),
    if (timer != null)
      Positioned(
        left: x + 92,
        top: y + 78,
        child: PixText(
          t('common.ends_in', {'time': timer}),
          size: 12,
          color: f3,
          upper: false,
        ),
      ),
    Positioned(
      left: x + 196,
      top: y + 74,
      child: PriceButton(
        key: ValueKey('shop.price.${prod.id}'),
        label: ShopPreview.price(prod),
        onTap: _buy,
      ),
    ),
  ];

  // ----------------------------------------------- Offerings and Ichor tabs

  /// The pack cards' width and the second column's x in the grid (mockup
  /// 41: 488 on the screen).
  static const _cw = 456.0, _x2 = 472.0;

  /// The 2 × 2 pack grid in its scroll viewport (from y 108, the first
  /// row's bonus ribbon 8 above the cards): [cards] are laid out from local
  /// y 8; below 540 the grid scrolls above the footer (Q59).
  List<Widget> _packGrid(Reflow r, int n, List<Widget> cards) => scrollArea(
    key: const ValueKey('shop.packs'),
    left: 16,
    top: r.y(108),
    w: 928,
    h: 392 - r.s,
    contentH: n == 0 ? 0 : 8 + 192.0 * ((n + 1) ~/ 2) - 12,
    child: Stack(clipBehavior: Clip.none, children: cards),
  );

  /// A 2 × 2 grid of pack cards (456 × 180, mockup 41): a pile of [icon]s
  /// that grows with the pack, the amount, the contents line, a bonus
  /// ribbon on the larger Offerings packs and the price button.
  List<Widget> _packs(
    Reflow r,
    List<Product> packs,
    String icon, {
    bool offerings = false,
  }) {
    const cw = _cw;
    // Bowl piles at 64 px (the 32 px icon ×2, rule 8), placed on the
    // mockup's centres.
    const piles = [
      [Offset(48, 34)],
      [Offset(39, 37), Offset(69, 29)],
      [Offset(42, 40), Offset(72, 32), Offset(42, 66)],
      [Offset(46, 44), Offset(76, 36), Offset(46, 70), Offset(76, 62)],
    ];
    const glows = [0.30, 0.38, 0.46, 0.54];
    final out = <Widget>[];
    for (final (i, pack) in packs.take(4).indexed) {
      final x = i.isEven ? 0.0 : _x2;
      final y = 8.0 + 192 * (i ~/ 2);
      final n = pack.grants.single.n!;
      final bonus = offerings ? ShopPreview.bonusPct(packs, pack) : null;
      out.addAll([
        Positioned(
          key: ValueKey('shop.card.${pack.id}'),
          left: x,
          top: y,
          child: Kit(
            Kit.built('pack_card'),
            width: cw,
            height: 180,
            slice: cardSlice,
          ),
        ),
        Positioned(left: x + 16, top: y + 16, child: glow(150, 140, glows[i])),
        for (final o in piles[i])
          Positioned(
            left: x + o.dx,
            top: y + o.dy,
            child: Kit('assets/icons/$icon.png', width: 64, height: 64),
          ),
        Positioned(
          left: x + 176,
          top: y + 34,
          height: 30,
          child: Row(
            children: [
              Kit('assets/icons/$icon.png', width: 16, height: 16),
              const SizedBox(width: 4),
              // Silkscreen's line box sits 2 px low against the mockup.
              Transform.translate(
                offset: const Offset(0, -2),
                child: NumText(fmtNum(n), size: 26, color: g4),
              ),
            ],
          ),
        ),
        Positioned(
          left: x + 176,
          top: y + 68,
          height: 18,
          child: Center(
            child: PixText(
              offerings
                  ? t('shop.offerings.pack', {
                      'n': fmtNum(n),
                      'summons': fmtNum(p.summons(n)),
                    })
                  : t('item.ichor'),
              size: 13,
              color: n5,
              upper: false,
            ),
          ),
        ),
        if (bonus != null)
          Positioned(
            left: x + cw - 104,
            top: y - 8,
            child: FlameBadge(
              key: ValueKey('shop.bonus.${pack.id}'),
              label: t('shop.offerings.bonus', {'pct': bonus}),
            ),
          ),
        Positioned(
          left: x + cw - 180,
          top: y + 114,
          // Q70: the standard button, centred in the old 160 × 50 slot.
          child: SizedBox(
            width: 160,
            height: 50,
            child: Center(
              child: PriceButton.std(
                key: ValueKey('shop.price.${pack.id}'),
                label: ShopPreview.price(pack),
                onTap: _buy,
              ),
            ),
          ),
        ),
      ]);
    }
    final grid = _packGrid(r, packs.take(4).length, out);
    if (offerings) {
      grid.add(
        Positioned(
          key: const ValueKey('shop.offerings.note'),
          left: 16,
          top: r.bottom(500),
          width: 928,
          height: 18,
          child: Center(
            child: PixText(
              t('shop.offerings.note'),
              size: 12,
              color: n5,
              upper: false,
              outline: false,
            ),
          ),
        ),
      );
    }
    return grid;
  }

  // ------------------------------------------------------------ Passes tab

  List<Widget> _passes(Reflow r) => [
    for (final (i, prod) in p.passes.indexed)
      ..._productCard(
        prod,
        16 + 344.0 * i,
        r.y(116),
        icon: prod == p.pass ? 'ui_pass' : 'ui_chest',
        frame: 'gold',
        title: prod == p.pass ? t('pass.title') : t('shop.ad_free.title'),
        sub: prod == p.pass ? t('pass.perk.speed') : t('shop.ad_free.body'),
        timer: prod == p.pass ? fmtTimer(p.passLeft) : null,
      ),
  ];

  // --------------------------------------------------------- Cosmetics tab

  /// Skin cards in the pack-card grid: the skin on its unit sprite (128 px,
  /// ui-spec §6.11 "preview on the unit sprite"), name and line, the Ichor
  /// price (icon, never the word, rule 6) and the cash price.
  List<Widget> _skins(Reflow r) {
    const cw = _cw;
    final out = <Widget>[];
    for (final (i, prod) in p.skins.take(4).indexed) {
      final x = i.isEven ? 0.0 : _x2;
      final y = 8.0 + 192 * (i ~/ 2);
      final skin = prod.grants.single.id!;
      final key = 'skin.${skin.replaceFirst('skin_', '')}';
      out.addAll([
        Positioned(
          key: ValueKey('shop.card.${prod.id}'),
          left: x,
          top: y,
          child: Kit(
            Kit.built('pack_card'),
            width: cw,
            height: 180,
            slice: cardSlice,
          ),
        ),
        Positioned(left: x + 16, top: y + 16, child: glow(150, 140, 0.38)),
        Positioned(
          left: x + 26,
          top: y + 26,
          child: Kit('assets/units/$skin.png', width: 128, height: 128),
        ),
        if (t.has('$key.name'))
          Positioned(
            left: x + 176,
            top: y + 30,
            child: PixText(t('$key.name'), size: 16, color: gold),
          ),
        if (t.has('$key.line'))
          Positioned(
            left: x + 176,
            top: y + 56,
            width: cw - 196,
            child: Text(
              t('$key.line'),
              maxLines: 2,
              style: const TextStyle(
                fontFamily: 'PixelifySans',
                fontWeight: FontWeight.w600,
                fontSize: 12,
                height: 1.3,
                letterSpacing: 0.5,
                color: n5,
              ),
            ),
          ),
        if (prod.ichor != null)
          Positioned(
            left: x + cw - 308,
            top: y + 119,
            child: KitButton(
              key: ValueKey('shop.ichor.${prod.id}'),
              color: 'navy',
              width: 120,
              height: 40,
              onTap: _buy,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Kit('assets/icons/cur_ichor.png', width: 16, height: 16),
                  const SizedBox(width: 6),
                  NumText(fmtNum(prod.ichor!), size: 14),
                ],
              ),
            ),
          ),
        Positioned(
          left: x + cw - 180,
          top: y + 114,
          // Q70: the standard button, centred in the old 160 × 50 slot.
          child: SizedBox(
            width: 160,
            height: 50,
            child: Center(
              child: PriceButton.std(
                key: ValueKey('shop.price.${prod.id}'),
                label: ShopPreview.price(prod),
                onTap: _buy,
              ),
            ),
          ),
        ),
      ]);
    }
    return _packGrid(r, p.skins.take(4).length, out);
  }
}

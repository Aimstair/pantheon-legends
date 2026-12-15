import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pl_content/pl_content.dart';

import '../app.dart';
import '../core/boot.dart';
import '../preview/market_preview.dart';
import '../state/game.dart';
import 'kit.dart';
import 'market_item_modal.dart';
import 'market_listings_screen.dart';
import 'market_sell_screen.dart';
import 'market_widgets.dart';
import 'transitions.dart';

/// Opens the Marketplace on [tab] (ui-spec §6.18; Home menu → Marketplace).
/// The screens run on local preview data until the cloud (M6) is built.
Future<void> openMarket(
  BuildContext context, {
  MarketTab tab = MarketTab.units,
}) => Navigator.of(context).push(SlideUpRoute(MarketScreen(tab: tab)));

/// Browse sort orders (ui-spec §6.18 "Sort: price, newest").
enum MarketSort { priceUp, priceDown, newest }

/// Marketplace Browse (ui-spec §6.18, mockup 36; positions from
/// screens/src/36-market-browse.html): tabs, My listings and + Sell, the
/// search and filter row, and the listing grid (4 cards a row). On the Q59
/// grid the panel and the scrolling grid take the height there is (432 on a
/// 20:9 phone, 720 on a tablet). Tapping a card opens its detail (37).
class MarketScreen extends ConsumerStatefulWidget {
  const MarketScreen({super.key, this.tab = MarketTab.units});

  final MarketTab tab;

  @override
  ConsumerState<MarketScreen> createState() => MarketScreenState();
}

class MarketScreenState extends ConsumerState<MarketScreen> {
  late final GameModel g = ref.read(gameProvider);
  late final Strings t = ref.read(stringsProvider);
  late MarketTab _tab = widget.tab;
  MarketSort _sort = MarketSort.priceUp;
  String _query = '';
  String? _myth, _element, _role, _set, _slot;
  int? _tier;
  String? _lastOpened;

  Content get c => g.content;

  /// Filter values, in data order.
  List<String> get _myths => {
    for (final u in c.units.units)
      if (u.tradableWhen != null) u.pantheon,
  }.toList();
  List<int> get _tiers => const [4, 5];
  List<String> get _elements =>
      {for (final u in c.units.units) u.element}.toList();
  List<String> get _roles =>
      {for (final u in c.units.units) u.primaryRole}.toList();
  List<String> get _sets => c.gear.sets.keys.toList();
  List<String> get _slots => c.gear.slots.keys.toList();

  /// The listings this tab, filters, search and sort show.
  List<MarketListing> shown(MarketPreview p) {
    final q = _query.trim().toLowerCase();
    final list = [
      for (final l in p.listings)
        if (l.item.tab == _tab &&
            _passes(l.item) &&
            (q.isEmpty || marketName(t, l.item).toLowerCase().contains(q)))
          l,
    ];
    switch (_sort) {
      case MarketSort.priceUp:
        list.sort((a, b) => a.price.compareTo(b.price));
      case MarketSort.priceDown:
        list.sort((a, b) => b.price.compareTo(a.price));
      case MarketSort.newest:
        list.sort((a, b) => a.listedAgo.compareTo(b.listedAgo));
    }
    return list;
  }

  bool _passes(MarketItem it) {
    if (it.kind == MarketKind.unit) {
      final d = c.unitById[it.id]!;
      final tier = d.tradableWhen == 'shiny_paid' ? 4 : d.tier.clamp(4, 5);
      return (_myth == null || d.pantheon == _myth) &&
          (_tier == null || tier == _tier) &&
          (_element == null || d.element == _element) &&
          (_role == null || d.roles.contains(_role));
    }
    if (it.kind == MarketKind.gear) {
      return (_set == null || it.gearSet == _set) &&
          (_slot == null || it.gearSlot == _slot);
    }
    return true;
  }

  static T? _next<T>(List<T> values, T? now) {
    if (now == null) return values.first;
    final i = values.indexOf(now);
    return i + 1 < values.length ? values[i + 1] : null;
  }

  /// Taps step a filter through its values and back to all.
  void cycleFilter(String which) => setState(() {
    switch (which) {
      case 'myth':
        _myth = _next(_myths, _myth);
      case 'tier':
        _tier = _next(_tiers, _tier);
      case 'element':
        _element = _next(_elements, _element);
      case 'role':
        _role = _next(_roles, _role);
      case 'set':
        _set = _next(_sets, _set);
      case 'slot':
        _slot = _next(_slots, _slot);
      case 'sort':
        _sort = MarketSort.values[(_sort.index + 1) % MarketSort.values.length];
    }
  });

  /// A filter's label: its value when set, else its name (or All where
  /// strings.md has no name yet, handoff-check §3).
  Widget _filterLabel(String which) {
    Widget txt(String s) => PixText(s, size: 10, upper: false);
    Widget icon(String p) => Kit(p, width: 16, height: 16);
    final all = t('inventory.chip.all');
    switch (which) {
      case 'myth':
        return _myth == null
            ? txt(t('squad.filter.myth'))
            : icon(
                'assets/icons/sigil_${_myth == 'mesopotamian' ? 'meso' : _myth}.png',
              );
      case 'tier':
        return txt(
          _tier == null ? t('squad.sort.tier') : t('unit.tier.t$_tier'),
        );
      case 'element':
        if (_element == null) return txt(all);
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            icon('assets/icons/el_$_element.png'),
            const SizedBox(width: 3),
            txt(t('element.$_element')),
          ],
        );
      case 'role':
        return txt(_role == null ? t('squad.filter.role') : t('role.$_role'));
      case 'set':
        return txt(_set == null ? all : t('gear.set.$_set'));
      case 'slot':
        return _slot == null
            ? txt(all)
            : icon(marketItemIcon(MarketItem.gear(_sets.first, _slot!)));
      default:
        final by = _sort == MarketSort.newest
            ? t('squad.sort.new')
            : t('market.price');
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            txt(t('inventory.sort', {'by': by})),
            if (_sort != MarketSort.newest) ...[
              const SizedBox(width: 4),
              MarketArrow(up: _sort == MarketSort.priceUp),
            ],
          ],
        );
    }
  }

  Widget _filter(String which, double x, double width) => Positioned(
    left: x,
    top: 124,
    child: KitButton(
      key: ValueKey('market.filter.$which'),
      color: 'navy',
      width: width,
      height: 28,
      onTap: () => cycleFilter(which),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _filterLabel(which),
          const SizedBox(width: 4),
          const MarketArrow(up: false),
        ],
      ),
    ),
  );

  Widget _card(MarketListing l, double x, double y) {
    final it = l.item;
    final el = marketElementIcon(c, it);
    final sub = marketSubline(t, c, it);
    return Positioned(
      left: x,
      top: y,
      width: 218,
      height: 96,
      child: GestureDetector(
        key: ValueKey('market.card.${l.id}'),
        onTap: () async {
          setState(() => _lastOpened = l.id);
          await showMarketItem(context, listing: l);
        },
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Kit(
              Kit.built(
                _lastOpened == l.id ? 'lcard_218x96_on' : 'lcard_218x96',
              ),
              width: 218,
              height: 96,
            ),
            Positioned(left: 12, top: 12, child: MarketItemTile(item: it)),
            Positioned(
              left: 94,
              top: 10,
              width: 76,
              height: 22,
              child: Row(
                children: [
                  if (el != null) ...[
                    Kit(el, width: 16, height: 16),
                    const SizedBox(width: 4),
                  ],
                  Flexible(
                    child: PixText(
                      marketName(t, it),
                      size: it.kind == MarketKind.unit ? 13 : 10,
                      upper: false,
                      maxLines: 1,
                      align: TextAlign.left,
                      color: marketNameColor(c, it),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              left: 168,
              top: 10,
              width: 40,
              height: 14,
              child: Align(
                alignment: Alignment.centerRight,
                child: PixText(
                  t('market.time_left', {'time': fmtLeft(l.left)}),
                  size: 9,
                  upper: false,
                  color: mN4,
                  outline: false,
                ),
              ),
            ),
            if (sub.isNotEmpty)
              Positioned(
                left: 94,
                top: 32,
                width: 114,
                height: 14,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: PixText(
                    sub,
                    size: 9,
                    upper: false,
                    color: mN5,
                    outline: false,
                  ),
                ),
              ),
            Positioned(
              left: 94,
              top: 56,
              child: Framed(
                image: Kit.built('price_112x26'),
                width: 112,
                height: 26,
                child: PriceLabel(l.price),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = ref.watch(marketPreviewProvider);
    final list = shown(p);
    return MarketFrame(
      title: t('market.title'),
      g: g,
      builder: (grid) {
        // The panel and the listing grid grow or shrink with the grid's
        // height (Q59); everything above them keeps its mockup place.
        final extra = grid.height - 540;
        const cols = 4;
        const pad = 0.0;
        final rows = (list.length + cols - 1) ~/ cols;
        final gridH = rows == 0 ? 0.0 : rows * 104.0 - 8;
        final filters = switch (_tab) {
          MarketTab.units => const [
            ('myth', 262.0, 104.0),
            ('tier', 372.0, 96.0),
            ('element', 474.0, 92.0),
            ('role', 572.0, 76.0),
          ],
          MarketTab.gear => const [
            ('set', 262.0, 104.0),
            ('slot', 372.0, 96.0),
          ],
          _ => const <(String, double, double)>[],
        };
        return [
          for (final (i, (tab, key)) in const [
            (MarketTab.units, 'market.tab.units'),
            (MarketTab.gear, 'market.tab.gear'),
            (MarketTab.materials, 'market.tab.materials'),
            (MarketTab.cosmetics, 'market.tab.cosmetics'),
          ].indexed)
            Positioned(
              left: 16 + 124.0 * i,
              top: 72,
              child: MarketTabButton(
                key: ValueKey('market.tab.${tab.name}'),
                label: t(key),
                on: _tab == tab,
                width: 120,
                onTap: () => setState(() => _tab = tab),
              ),
            ),
          Positioned(
            left: 676,
            top: 72,
            child: KitButton(
              key: const ValueKey('market.my_listings'),
              color: 'navy',
              width: 132,
              height: 30,
              onTap: () =>
                  Navigator.of(context)
                      .push(SlideUpRoute(const MarketListingsScreen())),
              child: marketButtonLabel(t('market.my_listings')),
            ),
          ),
          Positioned(
            left: 812,
            top: 72,
            child: KitButton(
              key: const ValueKey('market.sell'),
              color: 'green',
              width: 132,
              height: 30,
              onTap: () => Navigator.of(context).push(
                SlideUpRoute(
                  MarketSellScreen(
                    tab: _tab == MarketTab.cosmetics ? MarketTab.units : _tab,
                  ),
                ),
              ),
              child: marketButtonLabel(t('market.sell')),
            ),
          ),
          Positioned(
            left: 16,
            top: 108,
            child: Kit(
              Kit.built('mk_928x420'),
              width: 928,
              height: 420 + extra,
            ),
          ),
          Positioned(
            left: 32,
            top: 124,
            child: Kit(Kit.built('msearch_220x28'), width: 220, height: 28),
          ),
          Positioned(
            left: 42,
            top: 124,
            width: 200,
            height: 28,
            child: Center(
              child: TextField(
                key: const ValueKey('market.search'),
                onChanged: (v) => setState(() => _query = v),
                cursorColor: mG3,
                cursorWidth: 1,
                style: const TextStyle(
                  fontFamily: 'PixelifySans',
                  fontWeight: FontWeight.w600,
                  fontSize: 11,
                  height: 1,
                  color: cream,
                ),
                decoration: InputDecoration.collapsed(
                  hintText: t('market.search'),
                  hintStyle: const TextStyle(
                    fontFamily: 'PixelifySans',
                    fontWeight: FontWeight.w600,
                    fontSize: 11,
                    height: 1,
                    letterSpacing: 0.5,
                    color: mN4,
                  ),
                ),
              ),
            ),
          ),
          for (final (which, x, wd) in filters) _filter(which, x, wd),
          _filter('sort', 654, 128),
          Positioned(
            left: 800,
            top: 124,
            width: 128,
            height: 28,
            child: Align(
              alignment: Alignment.centerRight,
              child: PixText(
                t('market.count', {'n': list.length}),
                key: const ValueKey('market.count'),
                size: 10,
                upper: false,
                color: mN5,
                outline: false,
              ),
            ),
          ),
          if (list.isEmpty)
            Positioned(
              left: 32,
              top: 162,
              width: 888,
              height: 350 + extra,
              child: Center(
                child: PixText(
                  t('empty.search'),
                  size: 11,
                  upper: false,
                  color: mN4,
                ),
              ),
            ),
          ...marketScrollArea(
            key: const ValueKey('market.grid'),
            left: 32,
            top: 162,
            w: 888,
            h: 350 + extra,
            contentH: gridH,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                for (final (i, l) in list.indexed)
                  _card(l, pad + 224.0 * (i % cols), 104.0 * (i ~/ cols)),
              ],
            ),
          ),
        ];
      },
    );
  }
}

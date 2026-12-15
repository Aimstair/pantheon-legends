import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pl_content/pl_content.dart';

import '../app.dart';
import '../core/boot.dart';
import '../state/game.dart';
import '../state/game_units.dart';
import 'bag_codex_tab.dart';
import 'bag_pets_tab.dart';
import 'kit.dart';
import 'online_only.dart' show kitTabs;
import 'portrait_tile.dart';
import 'screen_frame.dart';
import 'transitions.dart';

/// The Bag's tabs (ui-spec §6.4), in strip order.
enum BagTab { pets, inventory, codex }

/// Opens the Bag (ui-spec §6.4) on [tab], sliding up (§4).
Future<void> openBag(BuildContext context, {BagTab tab = BagTab.inventory}) =>
    Navigator.of(context).push(SlideUpRoute<void>(BagScreen(tab: tab)));

/// Inventory type chips (ui-spec §6.4): All · Upgrade · Evolution · Sigils ·
/// Tickets · Event.
enum InvChip { all, upgrade, evolution, sigils, tickets, event }

/// One inventory item: its count key, strings key, icon, item frame A tier
/// (mockup 26) and the chip it files under.
typedef InvItem = ({
  String key,
  String name,
  String icon,
  String frame,
  InvChip chip,
});

/// Frame tiers, rarest first (the grid's sort order).
const _frameRank = ['prism', 'gold', 'silver', 'bronze'];

/// The items the build tracks. Legend Crests are left out until strings.md
/// names each line's crest ("Hoplite Crest"); Event Relics come with events.
const invItems = <InvItem>[
  (
    key: 'dust',
    name: 'item.dust',
    icon: 'cur_eternal_dust',
    frame: 'prism',
    chip: InvChip.upgrade,
  ),
  (
    key: 'fate_thread',
    name: 'item.fate_thread',
    icon: 'cur_fate_thread',
    frame: 'prism',
    chip: InvChip.tickets,
  ),
  (
    key: 'core',
    name: 'item.core',
    icon: 'cur_divine_core',
    frame: 'prism',
    chip: InvChip.evolution,
  ),
  (
    key: 'relic.greek',
    name: 'item.relic.greek',
    icon: 'relic_ambrosia',
    frame: 'gold',
    chip: InvChip.all,
  ),
  (
    key: 'relic.norse',
    name: 'item.relic.norse',
    icon: 'relic_golden_apple',
    frame: 'gold',
    chip: InvChip.all,
  ),
  (
    key: 'relic.egyptian',
    name: 'item.relic.egyptian',
    icon: 'relic_scarab_amulet',
    frame: 'gold',
    chip: InvChip.all,
  ),
  (
    key: 'relic.mesopotamian',
    name: 'item.relic.mesopotamian',
    icon: 'relic_tablet_destinies',
    frame: 'gold',
    chip: InvChip.all,
  ),
  (
    key: 'ore',
    name: 'item.ore',
    icon: 'cur_ore',
    frame: 'silver',
    chip: InvChip.upgrade,
  ),
  (
    key: 'sigil.greek',
    name: 'item.sigil.greek',
    icon: 'sigil_greek',
    frame: 'silver',
    chip: InvChip.sigils,
  ),
  (
    key: 'sigil.norse',
    name: 'item.sigil.norse',
    icon: 'sigil_norse',
    frame: 'silver',
    chip: InvChip.sigils,
  ),
  (
    key: 'sigil.egyptian',
    name: 'item.sigil.egyptian',
    icon: 'sigil_egyptian',
    frame: 'silver',
    chip: InvChip.sigils,
  ),
  (
    key: 'sigil.mesopotamian',
    name: 'item.sigil.mesopotamian',
    icon: 'sigil_meso',
    frame: 'silver',
    chip: InvChip.sigils,
  ),
  (
    key: 'xp_scroll',
    name: 'item.xp_scroll',
    icon: 'cur_xp_scroll',
    frame: 'bronze',
    chip: InvChip.upgrade,
  ),
  (
    key: 'beast_spirit',
    name: 'item.beast_spirit',
    icon: 'cur_beast_spirit',
    frame: 'bronze',
    chip: InvChip.upgrade,
  ),
];

/// Whether an inventory item sits on the earned side of the currency wall
/// (items.json `wall`, C5 §2): no purchase grants it, so its source panel
/// says it is never sold. Per-myth and per-line items ("sigil.greek") use
/// their base entry.
bool itemEarnedOnly(Content content, String key) {
  final def =
      content.items.items[key] ?? content.items.items[key.split('.').first];
  return def?.wall == Wall.earned;
}

/// A 7 × 4 pixel down caret with an ink outline, after the sort label.
class SortCaret extends StatelessWidget {
  const SortCaret({super.key});

  @override
  Widget build(BuildContext context) =>
      const CustomPaint(size: Size(9, 6), painter: _CaretPainter());
}

class _CaretPainter extends CustomPainter {
  const _CaretPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final inkP = Paint()..color = ink;
    final white = Paint()..color = Colors.white;
    // Ink rows 9, 7, 5, 3 wide; white 7, 5, 3, 1 inside them.
    for (var r = 0; r < 4; r++) {
      canvas.drawRect(
        Rect.fromLTWH(r.toDouble(), r.toDouble(), 9 - 2.0 * r, 2),
        inkP,
      );
    }
    for (var r = 0; r < 4; r++) {
      canvas.drawRect(
        Rect.fromLTWH(1.0 + r, r.toDouble(), 7 - 2.0 * r, 1),
        white,
      );
    }
  }

  @override
  bool shouldRepaint(_CaretPainter old) => false;
}

const _n1 = Color(0xFF2A2440);
const _n4 = Color(0xFF847C96);
const _n5 = Color(0xFFB3ABC0);
const _g2 = Color(0xFFD4A02A);
const _g4 = Color(0xFFFFF2B3);

const _chipNavy = Color(0xFF1B2350);

/// Bag, Inventory tab (ui-spec §6.4, mockup 26; grid positions from
/// screens/src/26-inventory.html): the inventory frame with search, sort
/// and Hide empty, the type chips, one scrolling grid of item tiles at the
/// roster card size (Q61; 5 per row, rarest first, then amount; empty items
/// last and dimmed; the chosen one highlighted, Q64) and
/// the source panel for the chosen item. On the Q59 grid (960 wide, 432–720
/// tall) the frames run from the tabs to the bottom margin: below 540 the
/// grid's viewport shrinks and scrolls and the never-sold note keeps to the
/// bottom; above 540 the mockup's layout is centred under the header.
class BagScreen extends ConsumerStatefulWidget {
  const BagScreen({super.key, this.tab = BagTab.inventory});

  /// The tab shown first (ui-spec §6.4: Pets · Inventory · Codex).
  final BagTab tab;

  @override
  ConsumerState<BagScreen> createState() => _BagScreenState();
}

class _BagScreenState extends ConsumerState<BagScreen> {
  late final GameModel g = ref.read(gameProvider);
  late final Strings t = ref.read(stringsProvider);
  late BagTab _tab = widget.tab;
  InvChip _chip = InvChip.all;
  bool _hideEmpty = false;
  String? _picked;

  int _count(InvItem it) => switch (it.key) {
    'ore' => g.s.ore,
    'xp_scroll' => g.s.xpScrolls,
    _ => g.itemCount(it.key),
  };

  List<InvItem> _shown() {
    final list = [
      for (final it in invItems)
        if ((_chip == InvChip.all || it.chip == _chip) &&
            (!_hideEmpty || _count(it) > 0))
          it,
    ];
    int rank(InvItem it) => _frameRank.indexOf(it.frame);
    list.sort((a, b) {
      final ea = _count(a) == 0, eb = _count(b) == 0;
      if (ea != eb) return ea ? 1 : -1;
      final r = rank(a).compareTo(rank(b));
      return r != 0 ? r : _count(b).compareTo(_count(a));
    });
    return list;
  }

  /// One item at the roster card size (owner Q61): the shared
  /// [PortraitTile] with the frame tier's rim, the icon, the amount in the
  /// band and the name under it; empty items dimmed; the chosen one
  /// highlighted (Q64). ([x], [y]) is the [w]-wide cell's corner.
  Widget _tile(InvItem it, double x, double y, double w, bool on) {
    final n = _count(it);
    return Positioned(
      key: ValueKey('bag.item.${it.key}'),
      left: x,
      top: y,
      width: w,
      height: tileFullH(null),
      child: PortraitTile(
        tier: itemFrameTier(it.frame),
        icon: 'assets/icons/${it.icon}.png',
        count: fmtNum(n),
        name: t(it.name),
        nameW: w,
        nameColor: _n5,
        dim: n == 0 ? 0.45 : 1,
        selected: on,
        onTap: () => setState(() => _picked = it.key),
      ),
    );
  }

  Widget _chipButton(InvChip c, String key, double x) {
    final on = _chip == c;
    return Positioned(
      left: x,
      top: 182,
      child: GestureDetector(
        onTap: () => setState(() => _chip = c),
        child: Container(
          width: 83,
          height: 26,
          decoration: BoxDecoration(
            color: on ? _g2 : _chipNavy,
            border: Border.all(color: ink, width: 2),
          ),
          alignment: Alignment.center,
          child: on
              ? Text(
                  t(key),
                  style: const TextStyle(
                    fontFamily: 'PixelifySans',
                    fontWeight: FontWeight.w600,
                    fontSize: 10,
                    height: 1,
                    letterSpacing: 0.5,
                    color: ink,
                  ),
                )
              : PixText(t(key), size: 10, upper: false, color: _n5),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ScreenFrame.grid(
      title: t('home.nav.bag'),
      g: g,
      gridBuilder: (grid) {
        // The body lays out on the mockup's 540 (or shorter) grid; taller
        // grids centre it under the header.
        final dy = ((grid.height - UiStage.gridH) / 2)
            .clamp(0.0, double.infinity)
            .floorToDouble();
        final h = grid.height - dy;
        return [
          Positioned(
            left: 0,
            top: dy,
            width: grid.width,
            height: h,
            child: Stack(
              clipBehavior: Clip.none,
              children: _body(grid.shortBy.clamp(0.0, 108.0), h),
            ),
          ),
        ];
      },
    );
  }

  /// The body on a grid [s] units short of 540, [h] tall (Q59).
  List<Widget> _body(double s, double h) {
    final shown = _shown();
    final picked =
        invItems.where((i) => i.key == _picked).firstOrNull ??
        shown.firstOrNull;
    final frameH = 420 - s;
    // Whole rows only, names included and 4 clear of the frame's inner
    // edge (round 2 phone check); rows 92 apart (card, name, 2 spare).
    const pitch = 92.0;
    final viewH = wholeRowsViewH(298 - s - 4, pitch, tileFullH(null));
    // Tab strip (mockups 25, 26: 140 × 30 at x 16, 160, 304). The middle
    // (inventory) tab reads the Home Bag button's 'Bag' (Q71).
    final tabs = kitTabs(
      labels: [t('unlock.pets'), t('home.nav.bag'), t('unlock.codex')],
      selected: _tab.index,
      width: 140,
      keyPrefix: 'bag.tab',
      onTap: (i) => setState(() => _tab = BagTab.values[i]),
    );
    if (_tab == BagTab.pets) {
      return [...tabs, Positioned.fill(child: BagPetsTab(h: h))];
    }
    if (_tab == BagTab.codex) {
      return [...tabs, Positioned.fill(child: BagCodexTab(h: h))];
    }
    const ex = 0.0;
    final cols = bagGridColumns(ex);
    // The mockup's five columns at a 101 pitch.
    const pad = 0.0;
    final rows = (shown.length + cols - 1) ~/ cols;
    final gridH = rows * pitch + 4;
    return [
      ...tabs,
      Positioned(
        key: const ValueKey('bag.inventory'),
        left: 16,
        top: 112,
        child: Kit(Kit.built('inv_560x420'), width: 560, height: frameH),
      ),
      // Search field (ui-spec §6.4). Typing to filter comes with the
      // text-input kit; the field shows its placeholder.
      Positioned(
        left: 40,
        top: 144,
        child: Kit(Kit.built('isearch_244x28'), width: 244, height: 28),
      ),
      Positioned(
        left: 50,
        top: 144,
        width: 224,
        height: 28,
        child: Align(
          alignment: Alignment.centerLeft,
          child: PixText(
            t('inventory.search'),
            size: 11,
            upper: false,
            color: _n4,
          ),
        ),
      ),
      // Sort: rarity (the grid's order).
      Positioned(
        left: 292,
        top: 144,
        child: Framed(
          image: Kit.built('btn_navy_120x28'),
          width: 120,
          height: 28,
          lip: 3,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              PixText(
                t('inventory.sort', {'by': t('inventory.sort.rarity')}),
                size: 10,
                upper: false,
              ),
              // The mockup's "▾", painted (no glyph in the pixel font).
              const SizedBox(width: 4),
              const SortCaret(),
            ],
          ),
        ),
      ),
      // Hide empty switch.
      Positioned(
        left: 428,
        top: 148,
        child: GestureDetector(
          onTap: () => setState(() => _hideEmpty = !_hideEmpty),
          child: Container(
            width: 40,
            height: 20,
            decoration: BoxDecoration(
              color: _n1,
              border: Border.all(color: ink, width: 2),
            ),
            child: Stack(
              children: [
                Positioned(
                  left: _hideEmpty ? 21 : 2,
                  top: 2,
                  child: Container(
                    width: 13,
                    height: 12,
                    decoration: BoxDecoration(
                      color: gold,
                      border: Border.all(color: ink),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      Positioned(
        left: 474,
        top: 144,
        height: 28,
        child: Center(
          child: PixText(
            t('inventory.hide_empty'),
            size: 10,
            upper: false,
            color: _n5,
          ),
        ),
      ),
      for (final (i, (c, key)) in const [
        (InvChip.all, 'inventory.chip.all'),
        (InvChip.upgrade, 'inventory.chip.upgrade'),
        (InvChip.evolution, 'inventory.chip.evolution'),
        (InvChip.sigils, 'inventory.chip.sigils'),
        (InvChip.tickets, 'inventory.chip.tickets'),
        (InvChip.event, 'inventory.chip.event'),
      ].indexed)
        _chipButton(c, key, 40 + 85.0 * i),
      // The grid scrolls inside 506 × 298 (less below 540), cut to whole
      // rows, with a gold scrollbar when it holds more rows than show.
      Positioned(
        key: const ValueKey('bag.grid'),
        left: 40,
        top: 218,
        width: 506 + ex,
        height: viewH,
        child: ClipRect(
          child: SingleChildScrollView(
            child: SizedBox(
              width: 506 + ex,
              height: gridH,
              child: Stack(
                children: [
                  for (final (i, it) in shown.indexed)
                    _tile(
                      it,
                      pad + 1 + 101.0 * (i % cols),
                      4 + pitch * (i ~/ cols),
                      99,
                      it.key == picked?.key,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
      if (gridH > viewH) ...[
        Positioned(
          left: 552 + ex,
          top: 218,
          width: 6,
          height: viewH,
          child: ColoredBox(
            color: _n1,
            child: Align(
              alignment: Alignment.topCenter,
              child: SizedBox(
                height: viewH * viewH / gridH,
                width: 6,
                child: const ColoredBox(color: _g2),
              ),
            ),
          ),
        ),
      ],
      // Source panel for the chosen item (ui-spec §5.11). Where-to-get
      // rows need the source table (not in the data yet).
      Positioned(
        key: const ValueKey('bag.source'),
        left: 584 + ex,
        top: 112,
        child: Kit(Kit.built('src_360x420'), width: 360, height: frameH),
      ),
      if (picked != null) ...[
        Positioned(
          left: 600 + ex,
          top: 128,
          child: Kit('assets/icons/${picked.icon}.png', width: 32, height: 32),
        ),
        Positioned(
          left: 642 + ex,
          top: 128,
          child: PixText(t(picked.name), size: 16, upper: false, color: _g4),
        ),
        Positioned(
          left: 642 + ex,
          top: 150,
          child: PixText(
            t('inventory.you_have', {'n': fmtNum(_count(picked))}),
            size: 10,
            upper: false,
            color: _n5,
          ),
        ),
        Positioned(
          left: 600 + ex,
          top: 172,
          width: 328,
          height: 40,
          child: Text(
            t('${picked.name}.desc'),
            maxLines: 2,
            style: const TextStyle(
              fontFamily: 'PixelifySans',
              fontWeight: FontWeight.w600,
              fontSize: 10,
              height: 1.4,
              letterSpacing: 0.5,
              color: textLight,
            ),
          ),
        ),
        // Where to get (mockup 26). The source rows wait for the source
        // table; the heading and the never-sold note are data-backed.
        Positioned(
          left: 600 + ex,
          top: 222,
          child: DefaultTextStyle.merge(
            style: const TextStyle(letterSpacing: 0.5),
            child: PixText(t('common.where_to_get'), size: 11, color: gold),
          ),
        ),
        if (itemEarnedOnly(g.content, picked.key))
          Positioned(
            left: 600 + ex,
            top: 440 - s,
            width: 328,
            height: 30,
            child: Center(
              child: DefaultTextStyle.merge(
                style: const TextStyle(letterSpacing: 0.5),
                child: PixText(
                  t('common.never_sold', {'item': t(picked.name)}),
                  key: const ValueKey('bag.never_sold'),
                  size: 9,
                  color: _n4,
                  upper: false,
                  outline: false,
                ),
              ),
            ),
          ),
      ],
    ];
  }
}

/// Grid columns on the Bag for [extra] width ([wideExtra]): the mockup's
/// five, plus each whole 101-unit column the extra width holds.
int bagGridColumns(double extra) => 5 + (extra / 101).floor();

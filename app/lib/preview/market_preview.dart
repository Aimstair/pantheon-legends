// Local preview data for the Marketplace screens (ui-spec §6.18, GDD §9.11).
//
// The cloud (M6) isn't built, so the Marketplace screens run on this sample
// state: listings, the seller's inventory, active listings and history, made
// from market.json, units.json, gear.json and items.json. Nothing here reads
// or writes the save, and no action calls a service: Buy, List, Cancel and
// Open mail show the offline toast. The rule helpers (fees, tax, band, caps,
// tradability) read market.json, so the numbers the screens show are the
// data's; only the sample prices and times are made up for the preview.
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pl_content/pl_content.dart';

import '../app.dart';
import '../core/assets/assets_manifest.g.dart';

/// Browse and Sell tabs (ui-spec §6.18).
enum MarketTab { units, gear, materials, cosmetics }

/// What a market item is.
enum MarketKind { unit, gear, material, cosmetic }

/// One sellable thing: a unit (shiny or not), a gear piece or a material
/// stack.
class MarketItem {
  const MarketItem.unit(this.id, {this.shiny = true})
    : kind = MarketKind.unit,
      gearSet = null,
      gearSlot = null,
      rarity = null,
      enhance = 0,
      stars = 0,
      qty = 1;

  const MarketItem.gear(
    String set,
    String slot, {
    this.rarity = 'legendary',
    this.enhance = 0,
    this.stars = 0,
  }) : kind = MarketKind.gear,
       id = '$set.$slot',
       gearSet = set,
       gearSlot = slot,
       shiny = false,
       qty = 1;

  /// [key] is an items.json key, or `crest.<line>` for a line's crest.
  const MarketItem.material(String key, {this.qty = 1})
    : kind = MarketKind.material,
      id = key,
      shiny = false,
      gearSet = null,
      gearSlot = null,
      rarity = null,
      enhance = 0,
      stars = 0;

  final MarketKind kind;
  final String id;
  final bool shiny;
  final String? gearSet;
  final String? gearSlot;
  final String? rarity;
  final int enhance;
  final int stars;
  final int qty;

  MarketTab get tab => switch (kind) {
    MarketKind.unit => MarketTab.units,
    MarketKind.gear => MarketTab.gear,
    MarketKind.material => MarketTab.materials,
    MarketKind.cosmetic => MarketTab.cosmetics,
  };

  /// The items.json key ("crest" for `crest.hoplite`).
  String get itemKey => id.split('.').first;
}

/// A listing on Browse.
class MarketListing {
  const MarketListing({
    required this.id,
    required this.item,
    required this.price,
    required this.left,
    required this.listedAgo,
    required this.week,
    this.sales = 0,
    this.openDaysLeft = 0,
  });

  final String id;
  final MarketItem item;
  final int price;
  final Duration left;
  final Duration listedAgo;

  /// The item's average sale price on each of the last 7 days.
  final List<int> week;

  /// Sales of this item so far (the band applies from `min_sales_to_cap`).
  final int sales;

  /// Days of open pricing left in the item's first week on the market.
  final int openDaysLeft;

  /// The 7-day average (the preview's stand-in for the server's trimmed
  /// mean).
  int get average => week.isEmpty
      ? price
      : (week.reduce((a, b) => a + b) / week.length).round();
}

/// A thing in the seller's inventory on Sell.
class SellEntry {
  const SellEntry({
    required this.item,
    this.level = 1,
    this.stars = 0,
    this.ultLevel = 1,
    this.passiveLevel = 1,
    this.blessing,
    this.gearCount = 0,
    this.average,
    this.openDaysLeft = 0,
  });

  final MarketItem item;
  final int level;
  final int stars;
  final int ultLevel;
  final int passiveLevel;

  /// blessings.json id, or none.
  final String? blessing;
  final int gearCount;

  /// The item's 7-day average sale price, when it has one.
  final int? average;
  final int openDaysLeft;
}

/// One of the player's active listings.
class MyListing {
  const MyListing({
    required this.item,
    required this.price,
    required this.left,
    this.endingSoon = false,
  });

  final MarketItem item;
  final int price;
  final Duration left;
  final bool endingSoon;
}

enum HistoryStatus { sold, expired, bought }

/// A finished trade on My listings.
class HistoryEntry {
  const HistoryEntry({
    required this.item,
    required this.status,
    required this.price,
    this.relistDays = 0,
  });

  final MarketItem item;
  final HistoryStatus status;
  final int price;
  final int relistDays;
}

/// Everything the Marketplace screens show.
class MarketPreview {
  const MarketPreview({
    required this.listings,
    required this.inventory,
    required this.mine,
    required this.history,
    this.hasPass = true,
    this.purchasesToday = 0,
    this.region,
  });

  final List<MarketListing> listings;
  final List<SellEntry> inventory;
  final List<MyListing> mine;
  final List<HistoryEntry> history;
  final bool hasPass;
  final int purchasesToday;

  /// The player's region code for the paid-item switch (`BE`, `NL`,
  /// `BR_under18`), or null.
  final String? region;

  MarketPreview copyWith({
    List<MyListing>? mine,
    bool? hasPass,
    String? region,
    List<SellEntry>? inventory,
  }) => MarketPreview(
    listings: listings,
    inventory: inventory ?? this.inventory,
    mine: mine ?? this.mine,
    history: history,
    hasPass: hasPass ?? this.hasPass,
    purchasesToday: purchasesToday,
    region: region ?? this.region,
  );
}

// ------------------------------------------------------------------ rules

/// The listing fee rate (5 %, or 3 % with the pass).
double feeRate(MarketFile m, {required bool pass}) =>
    (pass ? m.fee.pass : m.fee.base).toDouble();

/// The sales tax rate (30 %, or 20 % with the pass).
double taxRate(MarketFile m, {required bool pass}) =>
    (pass ? m.tax.pass : m.tax.base).toDouble();

/// Whole percent for a rate (0.03 → 3).
int pctOf(double rate) => (rate * 100).round();

/// The listing fee for [price], charged when the listing goes up.
int listingFee(MarketFile m, int price, {required bool pass}) =>
    (price * feeRate(m, pass: pass)).round();

/// The tax taken from [price] on sale.
int saleTax(MarketFile m, int price, {required bool pass}) =>
    (price * taxRate(m, pass: pass)).round();

/// What a seller nets if the listing sells: price less fee and tax.
int sellerReceives(MarketFile m, int price, {required bool pass}) =>
    price - listingFee(m, price, pass: pass) - saleTax(m, price, pass: pass);

/// What the sale mail carries: price less tax (the fee was paid up front).
int saleMail(MarketFile m, int price, {required bool pass}) =>
    price - saleTax(m, price, pass: pass);

/// Active listings allowed (1, or 10 with the pass).
int listingCap(MarketFile m, {required bool pass}) =>
    (pass ? m.listings.pass : m.listings.base).toInt();

/// The allowed price range: open pricing (global floor to ceiling) in the
/// item's first week or before it has `min_sales_to_cap` sales, else
/// ±`band_pct` of the 7-day average, kept inside floor and ceiling.
({int min, int max, bool open}) priceBand(
  MarketFile m, {
  required int? average,
  required int openDaysLeft,
  int sales = 0,
}) {
  final p = m.pricing;
  if (average == null || openDaysLeft > 0 || sales < p.minSalesToCap) {
    return (min: p.floor, max: p.ceiling, open: true);
  }
  final pct = p.bandPct / 100;
  final lo = (average * (1 - pct)).round().clamp(p.floor, p.ceiling);
  final hi = (average * (1 + pct)).round().clamp(p.floor, p.ceiling);
  return (min: lo, max: hi, open: false);
}

/// Why [item] can't be listed (a strings key), or null when it can
/// (GDD §9.11 "What can be sold" / "Never sellable"; market.json
/// `tradable` and `region_block_paid_items`; units.json `tradable_when`;
/// items.json `tradable`).
String? tradeBlock(Content c, MarketItem item, {String? region}) {
  switch (item.kind) {
    case MarketKind.unit:
      final def = c.unitById[item.id];
      final when = def?.tradableWhen;
      if (def == null || when == null) return 'market.sell.below_god';
      if (!item.shiny) return 'market.sell.not_shiny';
      if (when == 'shiny_paid' &&
          region != null &&
          c.market.regionBlockPaidItems.contains(region)) {
        return 'market.sell.region';
      }
      return null;
    case MarketKind.gear:
      // Limited event and Raid gear: every gear.json set comes from a Raid.
      final set = c.gear.sets[item.gearSet];
      return set != null && c.market.tradable.contains('raid_gear')
          ? null
          : marketBoundKey;
    case MarketKind.material:
      final def = c.items.items[item.itemKey];
      return def != null && def.tradable ? null : marketBoundKey;
    case MarketKind.cosmetic:
      return null;
  }
}

/// The "Not tradable" tag (ui-spec §6.18). strings.md has no key for it
/// yet (planning/handoff-check.md §3); screens show the lock alone.
const marketBoundKey = 'market.sell.bound';

/// The 72 / 56 px unit tile, shiny when that art exists.
String marketUnitTile(String unitId, {required bool shiny, int size = 72}) {
  String p(String n) => 'assets/ui/built/$n.png';
  final s = p('tile_${unitId}_shiny_$size');
  if (shiny && kAssetFiles.contains(s)) return s;
  if (shiny && kAssetFiles.contains(p('tile_${unitId}_shiny_72'))) {
    return p('tile_${unitId}_shiny_72');
  }
  final n = p('tile_${unitId}_$size');
  return kAssetFiles.contains(n) ? n : p('tile_${unitId}_72');
}

/// The 32 px icon of a gear piece or material.
String marketItemIcon(MarketItem item) {
  if (item.kind == MarketKind.gear) {
    final set = item.gearSet!.replaceAll('_', '');
    const art = {'head': 'helm', 'arm': 'bracer'};
    final body = set == 'liongate' ? 'robe' : 'cuirass';
    return 'assets/icons/gear_${set}_${art[item.gearSlot] ?? body}.png';
  }
  return switch (item.itemKey) {
    'crest' => 'assets/icons/crest_${item.id.split('.').last}.png',
    'core' => 'assets/icons/cur_divine_core.png',
    'dust' => 'assets/icons/cur_eternal_dust.png',
    'fate_thread' => 'assets/icons/cur_fate_thread.png',
    'sigil' => 'assets/icons/sigil_${item.id.split('.').last}.png',
    'ore' => 'assets/icons/cur_ore.png',
    _ => 'assets/icons/cur_${item.itemKey}.png',
  };
}

// ----------------------------------------------------------------- sample

/// The sample market, as on mockups 36–40: shiny Gods, Primordials, the
/// shiny season unit and shiny evolved forms on Units; Raid gear on Gear;
/// Legend Crests and Divine Cores on Materials. Prices are multiples of
/// the global floor so they move with the data. Cosmetics is empty: no
/// season skin, frame or effect art exists yet.
MarketPreview buildMarketPreview(Content c) {
  final f = c.market.pricing.floor;
  final hold = c.market.relistHoldDays;
  final hours = c.market.listingHours;
  int k(num x) => (x * f).round();
  List<int> week(num avg, List<num> mult) => [for (final m in mult) k(avg * m)];
  const wave = [1.08, 1.04, 1.0, 1.02, 0.97, 0.99, 1.0];
  const flat = [0.98, 1.0, 1.01, 0.99, 1.0, 1.02, 1.0];

  MarketListing unit(
    String id,
    num price,
    int leftH,
    int agoH, {
    num? avg,
    int sales = 40,
    int open = 0,
  }) => MarketListing(
    id: 'l_$id$price',
    item: MarketItem.unit(id),
    price: k(price),
    left: Duration(hours: leftH.clamp(0, hours)),
    listedAgo: Duration(hours: agoH),
    week: week(avg ?? price, wave),
    sales: sales,
    openDaysLeft: open,
  );

  final listings = <MarketListing>[
    unit('zeus', 1100, 41, 7, avg: 1100),
    unit('thor', 985, 6, 42, avg: 985),
    unit('anubis', 1000, 22, 26),
    unit('ra', 1300, 47, 1, avg: 1250),
    unit('ishtar', 960, 13, 35),
    unit('loki', 889, 35, 13, avg: 900),
    unit('athena', 1200, 9, 39),
    unit('marduk', 1000, 27, 21),
    unit('kronos', 22000, 44, 4, avg: 21000),
    unit('ymir', 19600, 3, 45, avg: 20000),
    unit('volva', 52, 18, 30, sales: 6, open: 4),
    unit('apep', 26000, 30, 18, avg: 25000),
    unit('heracles_ascended', 1800, 20, 28, avg: 1750),
    unit('valkyrie_queen', 1600, 38, 10, avg: 1650),
    unit('zeus', 1150, 46, 2, avg: 1100),
    unit('tiamat', 24500, 12, 36, avg: 24000),
    for (final (set, slot, p, enh, st) in const [
      ('titanbane', 'head', 120, 6, 2),
      ('titanbane', 'body', 140, 8, 3),
      ('titanbane', 'arm', 95, 3, 0),
      ('lion_gate', 'head', 110, 5, 1),
      ('lion_gate', 'body', 180, 10, 4),
      ('lion_gate', 'arm', 88, 0, 0),
    ])
      MarketListing(
        id: 'g_$set$slot',
        item: MarketItem.gear(set, slot, enhance: enh, stars: st),
        price: k(p),
        left: Duration(hours: (enh * 4 + 3).clamp(0, hours)),
        listedAgo: Duration(hours: 10 + enh),
        week: week(p, flat),
        sales: 25,
      ),
    for (final (key, qty, p, leftH) in const [
      ('core', 5, 60, 30),
      ('core', 1, 13, 8),
      ('crest.hoplite', 10, 25, 40),
      ('crest.valkyrie', 5, 18, 15),
      ('crest.medjay', 3, 9, 4),
      ('crest.priestess', 8, 21, 26),
    ])
      MarketListing(
        id: 'm_$key$qty',
        item: MarketItem.material(key, qty: qty),
        price: k(p),
        left: Duration(hours: leftH.clamp(0, hours)),
        listedAgo: Duration(hours: hours - leftH),
        week: week(p, flat),
        sales: 60,
      ),
  ];

  final inventory = <SellEntry>[
    SellEntry(
      item: const MarketItem.unit('thor'),
      level: 60,
      stars: 5,
      ultLevel: 4,
      passiveLevel: 3,
      blessing: 'bloodthirsty',
      gearCount: 3,
      average: k(985),
    ),
    const SellEntry(item: MarketItem.unit('zeus', shiny: false), level: 40),
    SellEntry(
      item: const MarketItem.unit('volva'),
      level: 30,
      stars: 1,
      ultLevel: 2,
      passiveLevel: 1,
      average: k(52),
      openDaysLeft: 4,
    ),
    SellEntry(
      item: const MarketItem.unit('loki'),
      level: 45,
      stars: 2,
      ultLevel: 3,
      passiveLevel: 2,
      blessing: 'storm_sage',
      gearCount: 2,
      average: k(900),
    ),
    const SellEntry(item: MarketItem.unit('kronos', shiny: false), level: 20),
    const SellEntry(item: MarketItem.unit('heracles'), level: 50, stars: 3),
    const SellEntry(item: MarketItem.unit('sigurd', shiny: false), level: 35),
    const SellEntry(item: MarketItem.unit('hoplite', shiny: false), level: 60),
    SellEntry(
      item: const MarketItem.gear('titanbane', 'head', enhance: 6, stars: 2),
      average: k(120),
    ),
    SellEntry(
      item: const MarketItem.gear('lion_gate', 'arm', enhance: 2),
      average: k(88),
    ),
    SellEntry(item: const MarketItem.material('core', qty: 4), average: k(48)),
    SellEntry(
      item: const MarketItem.material('crest.hoplite', qty: 6),
      average: k(15),
    ),
    const SellEntry(item: MarketItem.material('dust', qty: 20)),
    const SellEntry(item: MarketItem.material('fate_thread', qty: 3)),
    const SellEntry(item: MarketItem.material('sigil.greek', qty: 124)),
    const SellEntry(item: MarketItem.material('ore', qty: 4000)),
  ];

  return MarketPreview(
    listings: listings,
    inventory: inventory,
    mine: [
      MyListing(
        item: const MarketItem.unit('thor'),
        price: k(1100),
        left: Duration(hours: hours - 1),
      ),
      MyListing(
        item: const MarketItem.unit('volva'),
        price: k(52),
        left: const Duration(hours: 20),
      ),
      MyListing(
        item: const MarketItem.unit('loki'),
        price: k(860),
        left: const Duration(hours: 2),
        endingSoon: true,
      ),
    ],
    history: [
      HistoryEntry(
        item: const MarketItem.unit('ra'),
        status: HistoryStatus.sold,
        price: k(1200),
      ),
      HistoryEntry(
        item: const MarketItem.unit('athena'),
        status: HistoryStatus.expired,
        price: k(2400),
      ),
      HistoryEntry(
        item: const MarketItem.unit('anubis'),
        status: HistoryStatus.bought,
        price: k(1000),
        relistDays: (hold - 2).clamp(1, hold),
      ),
    ],
    hasPass: true,
    purchasesToday: 2,
  );
}

/// The Marketplace's preview state (no save, no service).
final marketPreviewProvider = Provider<MarketPreview>(
  (ref) => buildMarketPreview(ref.watch(gameProvider).content),
);

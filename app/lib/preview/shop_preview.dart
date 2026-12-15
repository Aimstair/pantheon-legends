import 'package:pl_content/pl_content.dart';

/// LOCAL PREVIEW DATA for the Shop (M6, the cloud, isn't approved yet).
///
/// Every product comes from `data/shop.json` (C5 §2: the screens show only
/// what the shop file defines); only the player's state around them (how
/// long the Newcomer's Offer has left, the region switch, what is owned) is
/// sample state. Prices are the data's USD tier shown as a placeholder:
/// the real local price comes from Google Play Billing via RevenueCat
/// (ui-spec §6.11). Nothing here buys, grants or saves anything: the
/// screens show the offline toast on every purchase while this preview is
/// in use.
class ShopPreview {
  ShopPreview(
    this.content, {
    this.newcomerLeft = const Duration(hours: 71, minutes: 58),
    this.offeringPacksOn = true,
    this.passLeft = const Duration(days: 38, hours: 6),
  });

  final Content content;

  /// Time left on the Newcomer's Offer; zero once it has ended (it never
  /// returns, ui-spec §6.11).
  final Duration newcomerLeft;

  /// The `ff_offering_packs_<CC>` region switch (ui-spec §6.11).
  final bool offeringPacksOn;

  /// Time left in the current pass season.
  final Duration passLeft;

  List<Product> get products => content.shop.products;

  bool get newcomerActive => newcomer != null && newcomerLeft > Duration.zero;

  static bool _only(Product p, String item) =>
      p.grants.length == 1 && p.grants.single.item == item;

  /// The once-per-account timed offer (`once` with a `window_h`).
  Product? get newcomer =>
      products.where((p) => p.once == true && p.windowH != null).firstOrNull;

  /// The Supporter Pack: the non-consumable that grants a title.
  Product? get supporter => products
      .where(
        (p) =>
            p.type == 'non_consumable' &&
            p.grants.any((g) => g.item == 'title'),
      )
      .firstOrNull;

  /// The Ad-Free Pass: grants the `ad_free` perk.
  Product? get adFree => products
      .where((p) => p.grants.any((g) => g.item == 'perk' && g.id == 'ad_free'))
      .firstOrNull;

  /// The season pass product.
  Product? get pass => products
      .where((p) => p.grants.any((g) => g.item == 'pass_paid'))
      .firstOrNull;

  /// Products for the Passes tab: the season pass and the Ad-Free Pass.
  List<Product> get passes => [?pass, ?adFree];

  /// The cash Offerings packs, cheapest first; empty where the region
  /// switch hides them.
  List<Product> get offeringPacks => offeringPacksOn
      ? (products.where((p) => _only(p, 'offerings')).toList()
          ..sort((a, b) => a.usd.compareTo(b.usd)))
      : const [];

  /// The Ichor packs, cheapest first.
  List<Product> get ichorPacks =>
      products
          .where((p) => p.type == 'consumable' && _only(p, 'ichor'))
          .toList()
        ..sort((a, b) => a.usd.compareTo(b.usd));

  /// Skins on sale (pass-only skins have no product and don't appear).
  List<Product> get skins => products.where((p) => _only(p, 'skin')).toList();

  /// The placeholder price label for [p] (the data's USD tier).
  static String price(Product p) => '\$${p.usd.toStringAsFixed(2)}';

  /// Summons a pack of [offerings] buys (gacha.json price).
  int summons(int offerings) =>
      offerings ~/ content.gacha.price.offeringsPerSummon;

  /// The bonus a pack gives over the cheapest pack of the same item, per
  /// whole price tier (a $4.99 pack is five $0.99 tiers): 110,000 against
  /// 5 × 20,000 is +10%. Null for the cheapest pack.
  static int? bonusPct(List<Product> packs, Product p) {
    if (packs.isEmpty || identical(packs.first, p)) return null;
    final base = packs.first;
    final tiers = (p.usd + 0.01) / (base.usd + 0.01);
    final pct =
        (p.grants.single.n! / (base.grants.single.n! * tiers) - 1) * 100;
    final r = pct.round();
    return r > 0 ? r : null;
  }

  /// The three launch Gods fanned on the Newcomer's Offer (mockups 08, 35:
  /// Ra, Zeus, Thor), from the tier-4 units in the data.
  List<String> get fanGods {
    final gods = {
      for (final u in content.units.units)
        if (u.tier == 4) u.id,
    };
    final pick = [
      for (final id in const ['ra', 'zeus', 'thor'])
        if (gods.contains(id)) id,
    ];
    return pick.length == 3 ? pick : gods.take(3).toList();
  }
}

import 'package:pl_content/pl_content.dart';

import 'shop_preview.dart';

/// LOCAL PREVIEW DATA for the Pilgrimage Pass (M6, the cloud, isn't
/// approved yet).
///
/// The tiers, their rewards, the season (unit, skin) and the XP per tier
/// come from `data/rewards.json` and `data/economy.json`; the price comes
/// from `data/shop.json`. The player's place on the track (tier 12, 180 XP
/// into it, free rewards up to tier 11 claimed, the paid track not bought,
/// 38 days 6 hours left) is sample state, as on mockup 16. Claims and the
/// unlock show the offline toast and change nothing.
class PassPreview {
  PassPreview(
    this.content, {
    this.season = 1,
    this.tier = 12,
    this.xp = 180,
    this.claimedFreeThrough = 11,
    this.paidOwned = false,
    this.left = const Duration(days: 38, hours: 6),
  });

  final Content content;
  final int season;

  /// The tier reached.
  final int tier;

  /// Pass XP into the next tier.
  final int xp;

  /// Free rewards claimed up to and including this tier.
  final int claimedFreeThrough;
  final bool paidOwned;
  final Duration left;

  PassDef get def => content.rewards.pass;
  PassXpRules get rules => content.economy.passXp;
  PassSeason? get seasonDef => def.seasons[season];
  List<PassTier> get tiers => def.tiers;

  /// XP a tier takes (economy.json `pass_xp.per_tier`).
  int get perTier => rules.perTier;

  /// Weeks in the season (economy.json `pass_xp.season_days`).
  int get weeks => rules.seasonDays ~/ 7;

  /// The paid track's product (shop.json).
  Product? get product => ShopPreview(content).pass;

  bool freeClaimed(int t) => t <= claimedFreeThrough;
  bool freeClaimable(int t) => t <= tier && !freeClaimed(t);
  bool reached(int t) => t <= tier;
}

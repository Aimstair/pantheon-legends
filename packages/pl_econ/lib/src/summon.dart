// Summon roller (C5 §3–4). In the hook slice it runs locally; from Stage 1
// the same steps run in the `summon` Cloud Function.
import 'package:meta/meta.dart';
import 'package:pl_content/pl_content.dart';

@immutable
class SummonResult {
  const SummonResult({
    required this.unitId,
    required this.tier,
    required this.shiny,
    required this.byPity,
    required this.essence,
    this.autoAction,
    this.fedCopy,
  });
  final String unitId;
  final int tier;
  final bool shiny;
  final bool byPity;

  /// Essence every summon gives for its tier (GDD §6.3, C5 §3 step 7).
  final int essence;

  /// 'fed' (to Ascension) or 'released', when auto-release acted.
  final String? autoAction;

  /// For a 'fed' pull: which copy got the star, as an index into the
  /// `owned` list passed to [SummonRoller.roll] followed by the kept pulls
  /// of the same roll, in order.
  final int? fedCopy;

  bool get fed => autoAction == 'fed';
  bool get released => autoAction == 'released';

  /// Essence the release adds on top of [essence] (economy §4: a released
  /// copy pays its tier's Essence again).
  int get releaseEssence => released ? essence : 0;

  /// All Essence this pull grants.
  int get totalEssence => essence + releaseEssence;

  @override
  String toString() =>
      'SummonResult($unitId t$tier${shiny ? ' shiny' : ''}${byPity ? ' pity' : ''}'
      '${autoAction == null ? '' : ' $autoAction'})';
}

/// One owned copy, as auto-release sees it.
@immutable
class OwnedCopy {
  const OwnedCopy({
    required this.unitId,
    this.stars = 0,
    this.locked = false,
    this.paidOrigin = false,
    this.shiny = false,
  });
  final String unitId;
  final int stars;
  final bool locked;
  final bool paidOrigin;
  final bool shiny;
}

/// What auto-release does with a new copy of a tier (GDD §6.4).
enum AutoReleaseAction {
  /// Release to Essence.
  release,

  /// Feed to Ascension; at max stars the copy is released instead.
  feed,
}

/// The player's auto-release choices (GDD §6.4, ui-spec §6.4): one action
/// per tier (a missing tier is Off) and the tiers whose Include shinies
/// switch is on.
@immutable
class AutoReleaseSettings {
  const AutoReleaseSettings({
    this.modes = const {},
    this.includeShinies = const {},
  });
  final Map<int, AutoReleaseAction> modes;
  final Set<int> includeShinies;

  /// Off everywhere (the tutorial x10 and the default).
  static const off = AutoReleaseSettings();

  bool get isOff => modes.isEmpty;
}

/// Auto-summon stop conditions (GDD §6.1; gacha.json `auto_summon.stops`):
/// `tier_N_plus` (tier N or better), `tier_N` (exactly tier N), `shiny`,
/// and `count` (after [count] summons). Offerings running out always stops.
@immutable
class AutoSummonPlan {
  const AutoSummonPlan({this.stops = const {}, this.count});

  /// Stop ids from gacha.json `auto_summon.stops`.
  final Set<String> stops;

  /// Summons for the `count` stop.
  final int? count;

  static final _tierPlus = RegExp(r'^tier_(\d+)_plus$');
  static final _tier = RegExp(r'^tier_(\d+)$');

  /// Whether a single stop id hits on [r], the [done]-th summon of the run.
  static bool stopHits(String id, SummonResult r, int done, {int? count}) {
    if (id == 'shiny') return r.shiny;
    if (id == 'count') return count != null && done >= count;
    final plus = _tierPlus.firstMatch(id);
    if (plus != null) return r.tier >= int.parse(plus[1]!);
    final exact = _tier.firstMatch(id);
    if (exact != null) return r.tier == int.parse(exact[1]!);
    return false;
  }

  /// True when the run stops after [r], its [done]-th summon.
  bool hits(SummonResult r, int done) =>
      stops.any((id) => stopHits(id, r, done, count: count));
}

class SummonRoller {
  SummonRoller(
    this.content, {
    required this.random,
    this.pantheons,
    this.bossesBeaten = const {},
  });

  final Content content;

  /// Uniform [0, 1). The server uses crypto RNG; tests inject a seeded one.
  final double Function() random;

  /// Restricts the pool to these pantheons (the web hook slice: 3).
  final Set<String>? pantheons;

  /// Story bosses beaten, for the Primordial pool rule.
  final Set<String> bossesBeaten;

  GachaFile get _g => content.gacha;

  /// Summonable units of [tier] in the player's pool.
  List<String> poolFor(int tier) {
    final out = <String>[];
    for (final u in content.units.units) {
      if (!u.summonable || u.tier != tier) continue;
      if (u.event != null || u.season != null) continue;
      if (pantheons != null && !pantheons!.contains(u.pantheon)) continue;
      if (tier == _primordialTier) {
        final boss = u.unlock?.boss;
        if (boss == null || !bossesBeaten.contains(boss)) continue;
      }
      out.add(u.id);
    }
    return out;
  }

  int get _primordialTier => _g.tierRates.keys.reduce((a, b) => a > b ? a : b);

  /// Tier rates after the Primordial pool rule.
  Map<int, double> effectiveRates() {
    final r = Map<int, double>.of(_g.tierRates);
    if (poolFor(_primordialTier).isEmpty) {
      r[_g.pity.tier] = r[_g.pity.tier]! + r[_primordialTier]!;
      r[_primordialTier] = 0;
    }
    return r;
  }

  /// Rolls [count] summons from [pity] (summons since the last God).
  /// [featured] is the featured God on the Featured Shrine.
  ({List<SummonResult> results, int pity}) roll(
    int count, {
    required int pity,
    String? featured,
    List<OwnedCopy> owned = const [],
    AutoReleaseSettings autoRelease = AutoReleaseSettings.off,
  }) {
    final rates = effectiveRates();
    final tiers = rates.keys.toList()..sort();
    final results = <SummonResult>[];
    final roster = List<OwnedCopy>.of(owned);
    var p = pity;
    for (var i = 0; i < count; i++) {
      p += 1;
      final u = random();
      var acc = 0.0;
      var tier = tiers.first;
      for (final t in tiers) {
        acc += rates[t]!;
        if (u < acc) {
          tier = t;
          break;
        }
        tier = t;
      }
      var byPity = false;
      if (p >= _g.pity.at && tier < _g.pity.tier) {
        tier = _g.pity.tier;
        byPity = true;
      }
      final unitId = _pickUnit(tier, featured);
      final shiny = random() < _g.shinyRate;
      if (_g.pity.resetOnTiers.contains(tier)) p = 0;
      final act = _autoRelease(unitId, tier, shiny, roster, autoRelease);
      if (act.action == null) {
        roster.add(OwnedCopy(unitId: unitId, shiny: shiny));
      }
      results.add(
        SummonResult(
          unitId: unitId,
          tier: tier,
          shiny: shiny,
          byPity: byPity,
          essence: _g.essence[tier] ?? 0,
          autoAction: act.action,
          fedCopy: act.fed,
        ),
      );
    }
    return (results: results, pity: p);
  }

  String _pickUnit(int tier, String? featured) {
    final pool = poolFor(tier);
    if (pool.isEmpty) throw StateError('empty pool for tier $tier');
    if (featured != null && tier == _g.pity.tier && pool.contains(featured)) {
      final share = _g.banners.featured.featuredShareOfGod!;
      if (random() < share) return featured;
      final others = pool.where((x) => x != featured).toList();
      return others[(random() * others.length).floor().clamp(
        0,
        others.length - 1,
      )];
    }
    return pool[(random() * pool.length).floor().clamp(0, pool.length - 1)];
  }

  /// An evolution line counts as one unit (GDD §7.3).
  String _line(String id) => content.unitById[id]?.line ?? id;

  /// GDD §6.4 / C5 §3 step 8. Returns the action ('released', 'fed' or
  /// null for kept) and, when fed, the index of the copy that got the star.
  ///
  /// Never: tiers outside gacha.auto_release.tiers (Primordials), the first
  /// copy, shinies unless the tier's Include shinies is on. Locked and
  /// paid-origin copies are never consumed and don't count as an owned
  /// copy, so a pull whose only other copies are locked or paid is kept.
  /// Feeding adds one star per copy (gacha.ascension_copies); if the next
  /// star needs more than one copy, the copy is kept for a manual Ascend.
  ({String? action, int? fed}) _autoRelease(
    String unitId,
    int tier,
    bool shiny,
    List<OwnedCopy> roster,
    AutoReleaseSettings s,
  ) {
    const kept = (action: null, fed: null);
    final mode = s.modes[tier];
    if (mode == null) return kept;
    if (!_g.autoRelease.tiers.contains(tier)) return kept;
    if (tier == _primordialTier) return kept;
    if (shiny && !s.includeShinies.contains(tier)) return kept;
    final line = _line(unitId);
    final free = [
      for (var i = 0; i < roster.length; i++)
        if (_line(roster[i].unitId) == line &&
            !roster[i].locked &&
            !roster[i].paidOrigin)
          i,
    ];
    if (free.isEmpty) return kept; // first copy (or only locked / paid)
    if (mode == AutoReleaseAction.release) {
      return (action: 'released', fed: null);
    }
    final maxStars = _g.ascensionCopies.length;
    // Feed the copy closest to max (most stars below it), first owned on ties.
    int? target;
    for (final i in free) {
      if (roster[i].stars >= maxStars) continue;
      if (target == null || roster[i].stars > roster[target].stars) target = i;
    }
    if (target == null) return (action: 'released', fed: null);
    final c = roster[target];
    if ((_g.ascensionCopies[c.stars + 1] ?? 0) != 1) return kept;
    roster[target] = OwnedCopy(
      unitId: c.unitId,
      stars: c.stars + 1,
      locked: c.locked,
      paidOrigin: c.paidOrigin,
      shiny: c.shiny,
    );
    return (action: 'fed', fed: target);
  }
}

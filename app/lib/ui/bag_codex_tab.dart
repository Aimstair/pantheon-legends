import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pl_content/pl_content.dart';

import '../app.dart';
import '../core/boot.dart';
import '../state/game.dart';
import '../state/game_units.dart';
import 'bag_screen.dart' show SortCaret;
import 'kit.dart';
import 'online_only.dart';
import 'portrait_tile.dart';
import 'transitions.dart';
import 'unit_detail_screen.dart' show skillText;
import 'wide_panel.dart';

/// The myths in Codex row order (GDD realms order).
const codexMyths = ['greek', 'norse', 'egyptian', 'mesopotamian'];

/// Roles in filter order (strings.md `role.*`).
const codexRoles = ['guardian', 'striker', 'mystic', 'support'];

/// A myth's name. strings.md has no myth-name string (Q46), so it is the
/// first word of the myth's synergy title (`synergy.greek` "Greek Glory"),
/// as the Squad synergy plaque does.
String mythName(Strings t, String myth) {
  final title = t('synergy.$myth');
  final cut = title.indexOf(' ');
  return cut < 0 ? title : title.substring(0, cut);
}

/// The Codex filters (owner Q66): myth, role, tier and a name query.
/// Never-owned units have no name on screen, so a query only finds owned
/// ones.
typedef CodexFilter = ({String? myth, String? role, int? tier, String query});

/// Every unit the Codex lists (GDD §8 "all units and evolved forms"), in
/// data order, passing [f]; [owned] holds the owned unit ids.
List<UnitDef> codexUnits(
  Content content,
  Strings t,
  Set<String> owned,
  CodexFilter f,
) {
  final q = f.query.trim().toLowerCase();
  return [
    for (final u in content.units.units)
      if ((f.myth == null || u.pantheon == f.myth) &&
          (f.role == null || u.roles.contains(f.role)) &&
          (f.tier == null || u.tier == f.tier) &&
          (q.isEmpty ||
              (owned.contains(u.id) &&
                  (t(u.nameKey).toLowerCase().contains(q) ||
                      unitShortName(t, u.id).toLowerCase().contains(q)))))
        u,
  ];
}

/// Owned / total per myth over every unit (the per-pantheon count, Q66).
Map<String, (int, int)> codexMythCounts(Content content, Set<String> owned) => {
  for (final m in codexMyths)
    m: (
      content.units.units
          .where((u) => u.pantheon == m && owned.contains(u.id))
          .length,
      content.units.units.where((u) => u.pantheon == m).length,
    ),
};

/// Bag › Codex tab (ui-spec §6.4 "units by myth (owned / silhouettes)",
/// owner Q66): the search field and the Myth, Role and Tier filters (the
/// Squad's navy filter buttons), then one section per myth with its owned
/// / total count and every unit and evolved form at the roster card size
/// (Q61) — owned ones with their name, tier rim and best stars, never-owned
/// ones greyed with "?". Tapping a unit highlights it (Q64) and opens its
/// read-only card ([CodexUnitCard]). No mockup or strings exist yet for the
/// bestiary, comic rewatch and milestone track (Q51). Fills the Bag's body,
/// [h] tall on the 960-wide Q59 grid: the sections scroll inside the panel.
class BagCodexTab extends ConsumerStatefulWidget {
  const BagCodexTab({super.key, this.h = UiStage.gridH});

  /// The body's height on the grid (540 on 16:9, 432 on 20:9).
  final double h;

  /// The panel [height] tall: its top and its last 40 rows, so the frame
  /// keeps its own pixels at any height.
  static Widget panel(double height) {
    Widget part(double top, double h, double shift) => Positioned(
      left: 0,
      top: top,
      width: 928,
      height: h,
      child: ClipRect(
        child: OverflowBox(
          alignment: Alignment.topLeft,
          maxHeight: 420,
          minHeight: 420,
          child: Transform.translate(
            offset: Offset(0, shift),
            child: WidePanel(
              Kit.built('pnl_662x420'),
              baseWidth: 662,
              height: 420,
              width: 928,
            ),
          ),
        ),
      ),
    );
    if (height >= 420) {
      return WidePanel(
        Kit.built('pnl_662x420'),
        baseWidth: 662,
        height: 420,
        width: 928,
      );
    }
    return SizedBox(
      width: 928,
      height: height,
      child: Stack(
        children: [part(0, height - 40, 0), part(height - 40, 40, -380)],
      ),
    );
  }

  /// Tile columns: 10 at an 88 pitch across the 880 inside the panel.
  static const cols = 10;
  static const pitch = 88.0;

  /// A myth section's header height above its tiles.
  static const headH = 22.0;

  @override
  ConsumerState<BagCodexTab> createState() => _BagCodexTabState();
}

class _BagCodexTabState extends ConsumerState<BagCodexTab> {
  late final GameModel g = ref.read(gameProvider);
  late final Strings t = ref.read(stringsProvider);
  String? _myth;
  String? _role;
  int? _tier;
  String _query = '';
  String? _picked;

  List<int> get _tiers =>
      ({for (final u in g.content.units.units) u.tier}.toList()..sort());

  /// The next value of a filter cycle: null (all), then each value.
  T? _next<T>(List<T> all, T? v) {
    final i = v == null ? -1 : all.indexOf(v);
    return i + 1 < all.length ? all[i + 1] : null;
  }

  Widget _filter(double x, String label, String key, VoidCallback onTap) =>
      Positioned(
        left: x,
        top: 126,
        child: GestureDetector(
          key: ValueKey(key),
          onTap: onTap,
          child: Framed(
            image: Kit.built('btn_navy_120x28'),
            width: 120,
            height: 28,
            lip: 3,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: PixText(label, size: 10),
                  ),
                ),
                const SizedBox(width: 4),
                const SortCaret(),
              ],
            ),
          ),
        ),
      );

  Future<void> _open(UnitDef u, bool owned) async {
    setState(() => _picked = u.id);
    await showKitDialog<void>(
      context: context,
      builder: (_) => CodexUnitCard(unitId: u.id, owned: owned),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = (UiStage.gridH - widget.h).clamp(0.0, 108.0);
    final panelH = 420 - s;
    const viewT = 164.0;
    final viewH = 112 + panelH - 14 - viewT;
    final best = <String, int>{};
    for (final u in g.s.roster) {
      best[u.unitId] = (best[u.unitId] ?? 0) > u.stars
          ? best[u.unitId]!
          : u.stars;
    }
    final owned = best.keys.toSet();
    final f = (myth: _myth, role: _role, tier: _tier, query: _query);
    final shown = codexUnits(g.content, t, owned, f);
    final counts = codexMythCounts(g.content, owned);
    final all = g.content.units.units;
    const cols = BagCodexTab.cols, pitch = BagCodexTab.pitch;
    final rowPitch = tileFullH(null) + 8;
    // Sections laid out top to bottom: header, then rows of tiles.
    final children = <Widget>[];
    var y = 4.0;
    for (final m in codexMyths) {
      final units = shown.where((u) => u.pantheon == m).toList();
      if (units.isEmpty) continue;
      final (have, total) = counts[m]!;
      children.add(
        Positioned(
          key: ValueKey('codex.myth.$m'),
          left: 24,
          top: y,
          height: BagCodexTab.headH,
          child: Row(
            children: [
              PixText(mythName(t, m), size: 12, color: gold),
              const SizedBox(width: 8),
              NumText(
                '$have / $total',
                key: ValueKey('codex.myth_count.$m'),
                size: 12,
                color: have == total ? leaf3 : cream,
              ),
            ],
          ),
        ),
      );
      y += BagCodexTab.headH + 4;
      for (final (i, u) in units.indexed) {
        final have = owned.contains(u.id);
        children.add(
          Positioned(
            key: ValueKey('codex.${u.id}'),
            left: 24 + pitch * (i % cols),
            top: y + rowPitch * (i ~/ cols),
            width: pitch - 2,
            height: tileFullH(null),
            child: PortraitTile(
              tier: u.tier,
              art72: have
                  ? rosterTileArt(u.id)
                  : Kit.built('tile_sil_t${u.tier}_72'),
              name: have ? unitShortName(t, u.id) : '?',
              nameW: pitch - 2,
              nameColor: have ? cream : n4,
              stars: have ? best[u.id] : null,
              maxStars: g.maxStars,
              grey: !have,
              unknown: !have,
              selected: _picked == u.id,
              cardKey: ValueKey('codex.card.${u.id}'),
              onTap: () => _open(u, have),
            ),
          ),
        );
      }
      y += rowPitch * ((units.length + cols - 1) ~/ cols) + 4;
    }
    final contentH = y;
    return SizedBox(
      width: UiStage.gridW,
      height: widget.h,
      child: Stack(
        children: [
          Positioned(
            key: const ValueKey('codex.panel'),
            left: 16,
            top: 112,
            child: BagCodexTab.panel(panelH),
          ),
          Positioned(
            left: 784,
            top: 80,
            width: 160,
            height: 20,
            child: Align(
              alignment: Alignment.centerRight,
              child: NumText(
                '${all.where((u) => owned.contains(u.id)).length} / ${all.length}',
                key: const ValueKey('codex.count'),
                size: 13,
              ),
            ),
          ),
          // Search (the Inventory's field, typing as on the Market).
          Positioned(
            left: 40,
            top: 126,
            child: Kit(Kit.built('isearch_244x28'), width: 244, height: 28),
          ),
          Positioned(
            left: 50,
            top: 126,
            width: 224,
            height: 28,
            child: Center(
              child: TextField(
                key: const ValueKey('codex.search'),
                onChanged: (v) => setState(() => _query = v),
                cursorColor: gold,
                cursorWidth: 1,
                style: const TextStyle(
                  fontFamily: 'PixelifySans',
                  fontWeight: FontWeight.w600,
                  fontSize: 11,
                  height: 1,
                  color: cream,
                ),
                decoration: InputDecoration.collapsed(
                  hintText: t('squad.filter.search'),
                  hintStyle: const TextStyle(
                    fontFamily: 'PixelifySans',
                    fontWeight: FontWeight.w600,
                    fontSize: 11,
                    height: 1,
                    letterSpacing: 0.5,
                    color: n4,
                  ),
                ),
              ),
            ),
          ),
          _filter(
            292,
            _myth == null ? t('squad.filter.myth') : mythName(t, _myth!),
            'codex.filter.myth',
            () => setState(() => _myth = _next(codexMyths, _myth)),
          ),
          _filter(
            420,
            _role == null ? t('squad.filter.role') : t('role.$_role'),
            'codex.filter.role',
            () => setState(() => _role = _next(codexRoles, _role)),
          ),
          _filter(
            548,
            _tier == null ? t('squad.sort.tier') : t('unit.tier.t$_tier'),
            'codex.filter.tier',
            () => setState(() => _tier = _next(_tiers, _tier)),
          ),
          Positioned(
            key: const ValueKey('codex.rows'),
            left: 16,
            top: viewT,
            width: 928,
            height: viewH,
            child: ClipRect(
              child: shown.isEmpty
                  ? Center(
                      child: PixText(
                        t('empty.search'),
                        size: 11,
                        upper: false,
                        color: n5,
                      ),
                    )
                  : SingleChildScrollView(
                      child: SizedBox(
                        width: 928,
                        height: contentH,
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: children,
                        ),
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A unit's read-only Codex card (owner Q66): the unit's art, name, tier,
/// element and role, its base stats at level 1 with no stars (stat
/// pipeline from units.json and combat.json), and its ultimate, passives
/// and basic attack in the strings.md effect templates. A never-owned unit
/// shows its silhouette, "?" and its tier only (GDD §8: silhouettes for
/// units not yet owned).
class CodexUnitCard extends ConsumerWidget {
  const CodexUnitCard({super.key, required this.unitId, required this.owned});

  final String unitId;
  final bool owned;

  static Widget _text(
    String s, {
    double size = 10,
    Color color = textLight,
    int? maxLines,
    Key? key,
  }) => Text(
    s,
    key: key,
    maxLines: maxLines,
    overflow: maxLines == null ? null : TextOverflow.ellipsis,
    style: TextStyle(
      fontFamily: 'PixelifySans',
      fontWeight: FontWeight.w600,
      fontSize: size,
      height: 1.4,
      letterSpacing: 0.5,
      color: color,
    ),
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final GameModel g = ref.read(gameProvider);
    final Strings t = ref.read(stringsProvider);
    final def = g.content.unitById[unitId]!;
    final base = g.builder.pipeline.compute(def, level: 1, ascension: 0);
    String pct(double v) => '${(v * 100).round()}%';
    final stats = [
      (t('unit.stats.hp'), fmtNum(base.hp)),
      (t('unit.stats.atk'), fmtNum(base.atk)),
      (t('unit.stats.def'), fmtNum(base.def)),
      (t('unit.stats.spd'), fmtNum(base.spd)),
      (t('unit.stats.crit'), pct(base.crit)),
      (t('unit.stats.crit_dmg'), pct(base.critDmg)),
    ];
    final sk = def.skills;
    return Material(
      type: MaterialType.transparency,
      child: ModalStage(
        tall: true,
        builder: (context, grid) {
          final art = artBox(grid, 128, 128);
          Widget unit = Kit(
            'assets/units/unit_$unitId.png',
            width: art,
            height: art,
          );
          if (!owned) {
            unit = ColorFiltered(
              colorFilter: const ColorFilter.mode(n1, BlendMode.srcIn),
              child: unit,
            );
          }
          return Stack(
            children: [
              Positioned(
                key: const ValueKey('codex.unit_card'),
                left: 170,
                top: 58,
                child: Kit(Kit.built('pnl_620x424'), width: 620, height: 424),
              ),
              Positioned(
                left: 734,
                top: 74,
                child: KitButton(
                  key: const ValueKey('codex.card.close'),
                  color: 'red',
                  width: 40,
                  height: 36,
                  onTap: () => Navigator.of(context).pop(),
                  child: const PixCross(),
                ),
              ),
              Positioned(
                key: const ValueKey('codex.card.art'),
                left: 280 - art / 2,
                top: 86,
                child: unit,
              ),
              Positioned(
                left: 190,
                top: 222,
                width: 180,
                height: 24,
                child: Center(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: PixText(
                      owned ? t(def.nameKey) : '?',
                      key: const ValueKey('codex.card.name'),
                      size: 16,
                      color: g4,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 190,
                top: 248,
                width: 180,
                height: 16,
                child: Center(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: PixText(
                      [
                        t('unit.tier.t${def.tier}'),
                        if (owned) t('element.${def.element}'),
                        if (owned) t('role.${def.roles.first}'),
                      ].join(' · '),
                      key: const ValueKey('codex.card.meta'),
                      size: 10,
                      upper: false,
                      color: n5,
                      outline: false,
                    ),
                  ),
                ),
              ),
              if (owned)
                for (final (i, (label, value)) in stats.indexed)
                  Positioned(
                    key: ValueKey('codex.card.stat.$i'),
                    left: 194,
                    top: 276.0 + 22 * i,
                    width: 172,
                    height: 20,
                    child: Row(
                      children: [
                        PixText(label, size: 10, color: n5),
                        const Spacer(),
                        NumText(value, size: 11),
                      ],
                    ),
                  ),
              if (owned)
                Positioned(
                  key: const ValueKey('codex.card.skills'),
                  left: 390,
                  top: 124,
                  width: 370,
                  height: 340,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      PixText(
                        '${t('unit.skill.ultimate')} · ${t(sk.ultimate.nameKey)}',
                        size: 11,
                        color: gold,
                      ),
                      const SizedBox(height: 4),
                      _text(skillText(t, sk.ultimate), maxLines: 4),
                      const SizedBox(height: 10),
                      for (final p in sk.passives) ...[
                        PixText(
                          '${t('unit.skill.passive')} · ${t(p.nameKey)}',
                          size: 11,
                          color: gold,
                        ),
                        const SizedBox(height: 4),
                        _text(skillText(t, p), maxLines: 4),
                        const SizedBox(height: 10),
                      ],
                      PixText(t('unit.skill.basic'), size: 11, color: gold),
                      const SizedBox(height: 4),
                      _text(skillText(t, sk.basic), maxLines: 3, color: n5),
                    ],
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

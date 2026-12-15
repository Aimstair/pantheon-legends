import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pl_content/pl_content.dart';

import '../app.dart';
import '../core/boot.dart';
import '../preview/pass_preview.dart';
import '../preview/shop_preview.dart';
import '../state/game.dart';
import 'kit.dart';
import 'squad_screen.dart' show PixCheck;
import 'screen_frame.dart';
import 'store_kit.dart';
import 'summon_reveal.dart' show PixLock;
import 'transitions.dart';

/// Opens the Pilgrimage Pass as a full screen (slides up 180 ms, ui-spec
/// §4). Runs on [preview] (rewards.json tiers, shop.json price) until the
/// cloud (M6) is approved: claims and Unlock show the offline toast.
/// [onQuests] opens the Quests panel; without it the button shows the
/// offline toast too (quests need the server).
Future<void> openPass(
  BuildContext context, {
  PassPreview? preview,
  VoidCallback? onQuests,
}) => Navigator.of(context)
    .push<void>(SlideUpRoute(PassScreen(preview: preview, onQuests: onQuests)));

/// Tier column pitch and the first column's x (mockup 16).
const _pitch = 92.0;
const _col0 = 130.0;

/// The left edge of the scrolling track window.
const _trackLeft = 120.0;

/// The track window's top and height (mockup 16: y 140, 262 high) and the
/// perks band's top and height (y 414, 110 high).
const _trackTop = 140.0;
const _trackH = 262.0;
const _perksTop = 414.0;
const _perksH = 110.0;

/// Where the 960 × 540 mockup layout sits on the tall stage (Q59 revised):
/// [x] units in from the left (the side inset, 120 on 20:9) and [y] down
/// (0 on phones; tablets taller than 540 centre it under the header).
@immutable
class _At {
  _At(UiGrid g)
    : x = g.sideInset.roundToDouble(),
      y = ((g.height - UiStage.gridH) / 2)
          .clamp(0.0, double.infinity)
          .floorToDouble();
  final double x;
  final double y;
}

/// The Pilgrimage Pass (ui-spec §6.10, mockup 16; positions from
/// screens/src/16-pass.html): season band with tier and pass XP, the Free
/// and Pilgrim tracks as a horizontal scroll of all 50 tiers (opened on
/// the current tier), the tier-50 season unit and its shiny, and the paid
/// track's perks with the Unlock price. Laid out at the mockup's full 540
/// height on the tall stage (Q59 revised), the 960 layout centred and the
/// header across the full width.
class PassScreen extends ConsumerStatefulWidget {
  const PassScreen({super.key, this.preview, this.onQuests});

  final PassPreview? preview;
  final VoidCallback? onQuests;

  @override
  ConsumerState<PassScreen> createState() => _PassScreenState();
}

class _PassScreenState extends ConsumerState<PassScreen> {
  late final GameModel g = ref.read(gameProvider);
  late final Strings t = ref.read(stringsProvider);
  late final PassPreview p = widget.preview ?? PassPreview(g.content);

  /// Opens with the current tier in the third column (mockup 16: tiers
  /// 10–16 with 12 current).
  late final ScrollController _scroll = ScrollController(
    initialScrollOffset: _pitch * (p.tier - 3).clamp(0, p.tiers.length),
  );

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _offline() => showOfflineToast(context, t);

  /// The grid takes the ui-spec §9 Large-text step (set while building).
  bool _step = false;

  @override
  Widget build(BuildContext context) {
    return ScreenFrame.tall(
      title: t('pass.title'),
      g: g,
      gridBuilder: (grid) {
        final a = _At(grid);
        _step = grid.smallTextStep;
        return [
          Positioned(
            left: a.x,
            top: a.y,
            width: UiStage.gridW,
            height: UiStage.gridH,
            child: Stack(
              clipBehavior: Clip.none,
              children: [..._band(), ..._tracks(), ..._final(), ..._perks()],
            ),
          ),
        ];
      },
    );
  }

  // ------------------------------------------------------------ top band

  List<Widget> _band() {
    final fill = (p.xp / p.perTier).clamp(0.0, 1.0);
    return [
      Positioned(
        key: const ValueKey('pass.band'),
        left: 16,
        top: 72,
        child: Kit(Kit.built('pass_top_928x60'), width: 928, height: 60),
      ),
      // Mockup y 82 is its line box; the glyphs land 1 px higher there.
      Positioned(
        left: 30,
        top: 81,
        child: PixText(
          t('pass.season', {'n': p.season}),
          size: 16,
          color: gold,
        ),
      ),
      // The mockup's "6-week season · 38d 6h left" has no string (Q55); the
      // countdown uses common.ends_in.
      Positioned(
        left: 30,
        top: 104,
        child: PixText(
          t('common.ends_in', {'time': fmtTimer(p.left)}),
          size: 10,
          color: n5,
          upper: false,
          outline: false,
        ),
      ),
      Positioned(
        key: const ValueKey('pass.tier'),
        left: 250,
        top: 78,
        child: Container(
          width: 70,
          height: 48,
          decoration: BoxDecoration(
            color: ink,
            border: Border.all(color: g2, width: 2),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              PixText(t('pass.tier'), size: 9, color: n5, outline: false),
              const SizedBox(height: 4),
              NumText('${p.tier}', size: 20, color: g4),
            ],
          ),
        ),
      ),
      Positioned(
        key: const ValueKey('pass.xp_bar'),
        left: 334,
        top: 94,
        child: Container(
          width: 420,
          height: 14,
          decoration: BoxDecoration(
            color: ink,
            border: Border.all(color: g1),
          ),
          alignment: Alignment.centerLeft,
          child: FractionallySizedBox(
            widthFactor: fill,
            heightFactor: 1,
            child: const ColoredBox(color: ab2),
          ),
        ),
      ),
      Positioned(
        left: 334,
        top: 110,
        height: 18,
        child: Center(
          child: PixText(
            t('pass.xp', {'xp': fmtNum(p.xp), 'need': fmtNum(p.perTier)}),
            size: 11,
            upper: false,
          ),
        ),
      ),
      Positioned(
        left: 768,
        top: 80,
        child: SizedBox(
          width: 160,
          height: 44,
          child: Center(
            child: KitButton.std(
              key: const ValueKey('pass.quests'),
              color: 'violet',
              onTap: widget.onQuests ?? _offline,
              child: PixText(t('quests.title'), size: 15),
            ),
          ),
        ),
      ),
    ];
  }

  // -------------------------------------------------------------- tracks

  Widget _trackLabel(double y, double h, Color bg, Color rim, Widget child) =>
      Positioned(
        left: 16,
        top: y,
        child: Container(
          width: 88,
          height: h,
          decoration: BoxDecoration(
            color: bg,
            border: Border.all(color: ink, width: 2),
          ),
          child: Container(
            decoration: BoxDecoration(border: Border.all(color: rim)),
            alignment: Alignment.center,
            child: child,
          ),
        ),
      );

  List<Widget> _tracks() {
    final season = p.seasonDef;
    const viewW = 640.0;
    const th = _trackH;
    const top = _trackTop;
    const paidTop = top + 138;
    return [
      _trackLabel(
        top + 10,
        120,
        const Color(0xFF1B2350),
        g1,
        PixText(t('pass.track.free'), size: 13),
      ),
      _trackLabel(
        paidTop,
        top + th - 4 - paidTop,
        const Color(0xFF3A1650),
        g2,
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            PixText(t('pass.track.paid'), size: 13, color: g4),
            if (!p.paidOwned) ...[
              const SizedBox(height: 6),
              const PixLock(size: 12),
            ],
          ],
        ),
      ),
      // The 50 tiers scroll sideways inside the track window.
      Positioned(
        key: const ValueKey('pass.track'),
        left: _trackLeft,
        top: top,
        width: viewW,
        height: th,
        child: ClipRect(
          child: SingleChildScrollView(
            controller: _scroll,
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: _pitch * p.tiers.length + (_col0 - _trackLeft) * 2,
              height: th,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  for (final tier in p.tiers) ..._column(tier, season),
                ],
              ),
            ),
          ),
        ),
      ),
      Positioned(
        left: 762,
        top: top + 10,
        child: Container(width: 2, height: th - 14, color: g1),
      ),
    ];
  }

  /// One tier column, in the track window's coordinates (y 0 = grid 140):
  /// number, Free reward, Claim, Pilgrim reward.
  List<Widget> _column(PassTier tier, PassSeason? season) {
    final n = tier.tier;
    final x = _col0 - _trackLeft + _pitch * (n - 1);
    final current = n == p.tier;
    final claimed = p.freeClaimed(n);
    final claimable = p.freeClaimable(n);
    final freeDim = !p.reached(n);
    const numY = 10.0;
    const freeY = 46.0;
    const claimY = 108.0;
    const paidY = 174.0;
    return [
      Positioned(
        left: x,
        top: numY,
        child: Container(
          width: 50,
          height: 22,
          decoration: BoxDecoration(
            color: current ? g2 : n1,
            border: Border.all(color: ink, width: 2),
          ),
          alignment: Alignment.center,
          child: NumText('$n', size: 11),
        ),
      ),
      if (current)
        Positioned(
          left: x - 3,
          top: freeY - 3,
          child: Container(
            width: 62,
            height: 62,
            decoration: BoxDecoration(
              border: Border.all(color: g4, width: 2),
              boxShadow: const [
                BoxShadow(
                  color: Color(0xB3F2D065),
                  blurRadius: 10,
                  spreadRadius: 3,
                ),
              ],
            ),
          ),
        ),
      if (tier.free.isNotEmpty)
        Positioned(
          key: ValueKey('pass.free.$n'),
          left: x,
          top: freeY,
          child: RewardTile(
            look: rewardLook(tier.free.first, season: season),
            size: 56,
            dim: freeDim,
          ),
        ),
      if (claimed)
        Positioned(
          key: ValueKey('pass.claimed.$n'),
          left: x + 38,
          top: freeY - 4,
          child: Transform.scale(
            scale: 2,
            alignment: Alignment.topLeft,
            filterQuality: FilterQuality.none,
            child: const PixCheck(),
          ),
        ),
      if (claimable)
        Positioned(
          left: x - 14,
          top: claimY,
          child: KitButton(
            key: ValueKey('pass.claim.$n'),
            color: 'gold',
            width: 84,
            height: 30,
            onTap: _offline,
            child: PixText(t('common.claim'), size: 15, color: ink),
          ),
        ),
      if (tier.paid.isNotEmpty) ...[
        Positioned(
          key: ValueKey('pass.paid.$n'),
          left: x,
          top: paidY,
          child: RewardTile(
            look: rewardLook(tier.paid.first, season: season),
            size: 56,
            dim: !p.paidOwned || !p.reached(n),
          ),
        ),
        if (!p.paidOwned)
          Positioned(
            left: x + 22,
            top: paidY + 20,
            child: const PixLock(size: 12),
          ),
      ],
    ];
  }

  // -------------------------------------------------- tier 50 season unit

  List<Widget> _final() {
    final unit = p.seasonDef?.unit;
    if (unit == null) return const [];
    const x = 780.0;
    // Tag, the unit, its name, the shiny and its name, stacked.
    const ts = 72.0;
    const tag = _trackTop + 10;
    const t1 = tag + 30;
    const n1 = t1 + ts + 4;
    const t2 = n1 + 52;
    const n2 = t2 + ts + 4;
    const tx = x + 44;
    return [
      Positioned(
        left: x + 20,
        top: tag,
        child: Container(
          width: 120,
          height: 22,
          decoration: BoxDecoration(
            color: gold,
            border: Border.all(color: ink, width: 2),
          ),
          alignment: Alignment.center,
          child: PixText(t('pass.final'), size: 10, color: ink),
        ),
      ),
      Positioned(
        key: const ValueKey('pass.season_unit'),
        left: tx,
        top: t1,
        child: Kit(Kit.built('tile_${unit}_72'), width: ts, height: ts),
      ),
      Positioned(
        left: x,
        top: n1,
        width: 160,
        child: PixText(t('unit.$unit.name'), size: 10, upper: false),
      ),
      Positioned(
        key: const ValueKey('pass.season_unit_shiny'),
        left: tx,
        top: t2,
        child: Kit(Kit.built('tile_${unit}_shiny_72'), width: ts, height: ts),
      ),
      Positioned(
        left: tx - 11,
        top: t2 - 11,
        child: Kit(Kit.built('shiny_mark_27'), width: 27, height: 27),
      ),
      Positioned(
        left: x,
        top: n2,
        width: 160,
        child: PixText(t('pass.shiny_unit'), size: 10, color: g4, upper: false),
      ),
    ];
  }

  // ---------------------------------------------------------- paid perks

  List<Widget> _perks() {
    final prod = p.product;
    const perks = [
      'pass.perk.speed',
      'pass.perk.shiny',
      'pass.perk.skin',
      'pass.perk.ichor',
      'pass.perk.summon_skip',
    ];
    const top = _perksTop;
    // Mockup 16: three columns 196 apart, rows 26 apart. With the ui-spec
    // §9 Large-text step (13 px) the lines need about 290 units, so the
    // five perks take two columns 336 apart (up to the Unlock button) and
    // three rows 24 apart, still inside the band.
    final cols = _step ? 2 : 3;
    final pitch = _step ? 336.0 : 196.0;
    final rowTop = _step ? 34.0 : 38.0;
    final rowPitch = _step ? 24.0 : 26.0;
    return [
      Positioned(
        key: const ValueKey('pass.perks'),
        left: 16,
        top: top,
        child: Kit(Kit.built('pass_btm_928x110'), width: 928, height: _perksH),
      ),
      Positioned(
        left: 32,
        top: top + 12,
        child: PixText(
          '${t('pass.perks.title')} · ${t('pass.season', {'n': p.season})}',
          size: 14,
          color: g4,
        ),
      ),
      for (final (i, k) in perks.indexed) ...[
        Positioned(
          key: ValueKey('pass.star.$i'),
          left: 32 + pitch * (i % cols),
          top: top + rowTop + rowPitch * (i ~/ cols),
          child: Kit(Kit.built('star_on'), width: 18, height: 18),
        ),
        Positioned(
          key: ValueKey('pass.perk.$i'),
          left: 56 + pitch * (i % cols),
          top: top + rowTop + 4 + rowPitch * (i ~/ cols),
          child: PixText(t(k), size: 10, color: n6, upper: false),
        ),
      ],
      if (prod != null && !p.paidOwned)
        Positioned(
          left: 708,
          top: top + 26,
          child: PriceButton(
            key: ValueKey('pass.price.${prod.id}'),
            top: splitAround(t('pass.unlock'), '{price}').$1,
            label: ShopPreview.price(prod),
            width: 220,
            height: 60,
            onTap: _offline,
          ),
        ),
    ];
  }
}

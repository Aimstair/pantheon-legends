import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app.dart';
import '../core/boot.dart';
import '../preview/market_preview.dart';
import '../state/game.dart';
import 'kit.dart';
import 'market_widgets.dart';

/// My listings (ui-spec §6.18, mockup 40; positions from
/// screens/src/40-market-listings.html): Active shows the active listings
/// with Cancel (the fee isn't refunded) over the recent sold, expired and
/// bought rows with their mail links; History shows every finished trade.
/// Cancel, Open mail and View show the offline toast. On the Q59 grid the
/// two Active panels share the height there is and scroll their rows when
/// short; History's list takes the whole height.
class MarketListingsScreen extends ConsumerStatefulWidget {
  const MarketListingsScreen({super.key});

  @override
  ConsumerState<MarketListingsScreen> createState() =>
      _MarketListingsScreenState();
}

class _MarketListingsScreenState extends ConsumerState<MarketListingsScreen> {
  late final GameModel g = ref.read(gameProvider);
  late final Strings t = ref.read(stringsProvider);
  bool _history = false;

  Widget _active(MyListing l, int i) {
    final y = 76.0 * i;
    return Positioned(
      left: 32,
      top: y,
      width: 896.0,
      height: 70,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Kit(Kit.built('arow_896x70'), width: 896, height: 70),
          Positioned(
            left: 12,
            top: 7,
            child: MarketItemTile(item: l.item, size: 56),
          ),
          Positioned(
            left: 80,
            top: 0,
            width: 260,
            height: 70,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PixText(
                  marketName(t, l.item, shinyPrefix: true),
                  size: 13,
                  upper: false,
                  color: mG3,
                ),
                const SizedBox(height: 6),
                PixText(
                  t(
                    l.endingSoon ? 'market.mine.ending' : 'market.mine.no_sale',
                  ),
                  size: 10,
                  upper: false,
                  color: mN5,
                  outline: false,
                ),
              ],
            ),
          ),
          Positioned(
            left: 352,
            top: 0,
            width: 180,
            height: 70,
            child: Center(child: PriceLabel(l.price, size: 13)),
          ),
          Positioned(
            left: 540,
            top: 0,
            width: 140,
            height: 70,
            child: Center(
              child: PixText(
                t('market.time_left', {
                  'time': t('home.raid_timer', {'time': fmtLeft(l.left)}),
                }),
                size: 10,
                upper: false,
                color: l.endingSoon ? mF3 : mN5,
              ),
            ),
          ),
          Positioned(
            left: 700,
            top: 15,
            child: SizedBox(
              width: 180,
              height: 40,
              // Q70: the standard button (44 tall on 16:9) may stand 2
              // past the old 40 slot above and below.
              child: OverflowBox(
                maxHeight: double.infinity,
                child: KitButton.std(
                  key: ValueKey('market.mine.cancel.$i'),
                  color: 'navy',
                  wide: true,
                  onTap: () => marketOffline(context, t),
                  child: marketButtonLabel(t('market.mine.cancel')),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _done(HistoryEntry h, int i, double top, bool pass) {
    final (status, color) = switch (h.status) {
      HistoryStatus.sold => (t('market.mine.sold'), leaf3),
      HistoryStatus.expired => (t('market.mine.expired'), mN4),
      HistoryStatus.bought => (t('market.mine.bought'), mIce2),
    };
    final m = g.content.market;
    final info = switch (h.status) {
      HistoryStatus.sold => t('market.mine.got', {
        'price': fmtNum(saleMail(m, h.price, pass: pass)),
      }),
      HistoryStatus.expired => t('market.mine.returned'),
      HistoryStatus.bought => t('market.mine.relist_in', {
        'days': h.relistDays,
      }),
    };
    final button = h.status == HistoryStatus.bought
        ? t('market.mine.view')
        : t('market.mine.open_mail');
    return Positioned(
      left: 32,
      top: top + 44.0 * i,
      width: 896.0,
      height: 40,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Kit(Kit.built('hrow_896x40'), width: 896, height: 40),
          // The 56 px tile at half grid size: 1:1 device pixels on the ×2
          // grid (rule 8).
          Positioned(
            left: 10,
            top: 6,
            child: h.item.kind == MarketKind.unit
                ? Kit(
                    marketUnitTile(h.item.id, shiny: h.item.shiny, size: 56),
                    width: 28,
                    height: 28,
                  )
                : Kit(marketItemIcon(h.item), width: 28, height: 28),
          ),
          Positioned(
            left: 50,
            top: 0,
            width: 200,
            height: 40,
            child: Align(
              alignment: Alignment.centerLeft,
              child: PixText(
                marketName(t, h.item, shinyPrefix: true),
                size: 11,
                upper: false,
              ),
            ),
          ),
          Positioned(
            left: 252,
            top: 0,
            width: 90,
            height: 40,
            child: Center(
              child: PixText(status, size: 11, upper: false, color: color),
            ),
          ),
          Positioned(
            left: 348,
            top: 0,
            width: 150,
            height: 40,
            child: Center(child: PriceLabel(h.price)),
          ),
          Positioned(
            left: 504,
            top: 0,
            width: 240,
            height: 40,
            child: Center(
              child: PixText(
                info,
                key: ValueKey('market.mine.info.$i'),
                size: 10,
                upper: false,
                color: mN5,
                outline: false,
              ),
            ),
          ),
          Positioned(
            left: 764,
            top: 5,
            child: KitButton(
              key: ValueKey('market.mine.mail.$i'),
              color: 'navy',
              width: 120,
              height: 30,
              onTap: () => marketOffline(context, t),
              child: marketButtonLabel(button),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = ref.watch(marketPreviewProvider);
    return MarketFrame(
      title: t('market.my_listings'),
      g: g,
      builder: (grid) {
        // Q59: below 540 the Active panel gives 60 % of the shortfall and
        // the Recent panel 40 %, their rows scrolling; above it the screen
        // centres under the header. History's list takes the height there
        // is.
        final short = grid.shortBy;
        final a = (short * 0.6).roundToDouble();
        final b = short - a;
        final dy = grid.height > 540
            ? ((grid.height - 540) / 2).floorToDouble()
            : 0.0;
        final extra = grid.height - 540;
        final active = p.mine.take(3).toList();
        final recent = p.history.take(3).toList();
        return [
          Positioned(
            left: 16,
            top: 72,
            child: MarketTabButton(
              key: const ValueKey('market.mine.tab.active'),
              label: t('market.mine.active'),
              on: !_history,
              width: 140,
              onTap: () => setState(() => _history = false),
            ),
          ),
          Positioned(
            left: 160,
            top: 72,
            child: MarketTabButton(
              key: const ValueKey('market.mine.tab.history'),
              label: t('market.mine.history'),
              on: _history,
              width: 140,
              onTap: () => setState(() => _history = true),
            ),
          ),
          Positioned(
            left: 600,
            top: 72,
            width: 344,
            height: 30,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (p.hasPass) ...[
                  const Kit('assets/icons/ui_pass.png', width: 16, height: 16),
                  const SizedBox(width: 6),
                ],
                PixText(
                  t('market.mine.caps', {
                    'n': p.mine.length,
                    'm': p.purchasesToday,
                  }),
                  key: const ValueKey('market.mine.caps'),
                  size: 11,
                  upper: false,
                  color: mN5,
                ),
              ],
            ),
          ),
          if (!_history) ...[
            Positioned(
              left: 16,
              top: 108 + dy,
              child: Kit(Kit.built('ml_928x250'), width: 928, height: 250 - a),
            ),
            ...marketScrollArea(
              key: const ValueKey('market.mine.active_rows'),
              left: 0,
              top: 124 + dy,
              w: 928,
              h: 228 - a,
              contentH: active.isEmpty ? 0 : 76.0 * active.length - 6,
              child: Stack(
                children: [for (final (i, l) in active.indexed) _active(l, i)],
              ),
            ),
            Positioned(
              left: 32,
              top: 360 - a + dy,
              height: 18,
              child: Align(
                alignment: Alignment.centerLeft,
                child: PixText(t('market.mine.recent'), size: 12, color: mG3),
              ),
            ),
            Positioned(
              left: 600,
              top: 360 - a + dy,
              width: 344,
              height: 18,
              child: Align(
                alignment: Alignment.centerRight,
                child: PixText(
                  t('market.mine.cancel_note'),
                  size: 9,
                  upper: false,
                  color: mN4,
                  outline: false,
                ),
              ),
            ),
            Positioned(
              left: 16,
              top: 382 - a + dy,
              child: Kit(Kit.built('mh_928x148'), width: 928, height: 148 - b),
            ),
            ...marketScrollArea(
              key: const ValueKey('market.mine.recent_rows'),
              left: 0,
              top: 392 - a + dy,
              w: 928,
              h: 132 - b,
              contentH: recent.isEmpty ? 0 : 44.0 * recent.length - 4,
              child: Stack(
                children: [
                  for (final (i, h) in recent.indexed)
                    _done(h, i, 0, p.hasPass),
                ],
              ),
            ),
          ] else ...[
            Positioned(
              left: 16,
              top: 108,
              child: Kit(
                Kit.built('mk_928x420'),
                width: 928,
                height: 420 + extra,
              ),
            ),
            ...marketScrollArea(
              left: 0,
              top: 124,
              w: 928,
              h: 388 + extra,
              contentH: p.history.length * 44.0,
              child: Stack(
                children: [
                  for (final (i, h) in p.history.indexed)
                    _done(h, i, 0, p.hasPass),
                ],
              ),
            ),
          ],
        ];
      },
    );
  }
}

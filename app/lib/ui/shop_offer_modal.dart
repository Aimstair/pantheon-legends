import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pl_content/pl_content.dart';

import '../app.dart';
import '../audio/audio_service.dart';
import '../core/boot.dart';
import '../preview/shop_preview.dart';
import 'kit.dart';
import 'pixel_image.dart' show PixelSettledScale;
import 'shop_screen.dart' show endsLine, godFan, newcomerTiles;
import 'store_kit.dart';
import 'transitions.dart';

/// Opens the Newcomer's Offer popup (ui-spec §6.11, mockup 08): a 620 × 420
/// modal over the dimmed screen with the God fan, the five reward tiles,
/// Buy and Later. Runs on [preview] (shop.json) until the cloud (M6) is
/// approved: Buy shows the offline toast. Does nothing once the offer has
/// ended (it never returns).
Future<void> openNewcomerOffer(
  BuildContext context, {
  ShopPreview? preview,
}) async {
  final c = ProviderScope.containerOf(context, listen: false);
  final t = c.read(stringsProvider);
  final p = preview ?? ShopPreview(c.read(gameProvider).content);
  final offer = p.newcomer;
  if (offer == null || !p.newcomerActive) return;
  await showKitDialog<void>(
    context: context,
    builder: (ctx) => NewcomerOfferCard(t: t, preview: p, offer: offer),
  );
}

/// The popup's card, laid out on the Q59 grid (screens/src/08-shop-offer.html,
/// card at x 170, y 86 on the 960 × 540 grid). Below 540 the card shortens
/// by up to 12 (the tiles' rows, Buy and Later close up) and moves up so the
/// ribbon stays on screen; above 540 it sits lower in the same proportion.
class NewcomerOfferCard extends StatefulWidget {
  const NewcomerOfferCard({
    super.key,
    required this.t,
    required this.preview,
    required this.offer,
  });

  final Strings t;
  final ShopPreview preview;
  final Product offer;

  @override
  State<NewcomerOfferCard> createState() => _NewcomerOfferCardState();
}

class _NewcomerOfferCardState extends State<NewcomerOfferCard> {
  late Duration _left = widget.preview.newcomerLeft;
  Timer? _tick;

  @override
  void initState() {
    super.initState();
    _tick = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() => _left -= const Duration(seconds: 1));
      if (_left <= Duration.zero) {
        _tick?.cancel();
        Navigator.of(context).maybePop();
      }
    });
  }

  @override
  void dispose() {
    _tick?.cancel();
    super.dispose();
  }

  void _close() {
    AudioService.instance.ui.back();
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.t;
    return Material(
      type: MaterialType.transparency,
      // The God portrait and tiles keep their final whole-pixel size while
      // the modal scales in (Q71; see PixelSettledScale).
      child: PixelSettledScale(child: _stage(t)),
    );
  }

  Widget _stage(Strings t) => UiStage.grid(
    gridBuilder: (context, grid) {
      final x = ((grid.width - 620) / 2).floorToDouble();
      // The card (with the 14-unit ribbon above it) keeps the mockup's
      // split of the free height: 72 above, 34 below at 540.
      final ch = (grid.height - 24).clamp(408.0, 420.0).floorToDouble();
      final d = 420 - ch;
      final free = math.max(0.0, grid.height - ch - 14);
      final y = (14 + free * 72 / 106).floorToDouble();
      final buy = KitButton.stdSize(grid);
      return Stack(
        children: [
          Positioned(
            key: const ValueKey('offer.card'),
            left: x,
            top: y,
            child: Kit(
              Kit.built('offer_modal'),
              width: 620,
              height: ch,
              slice: cardSlice,
            ),
          ),
          Positioned(
            left: x + 120,
            top: y - 14,
            child: Framed(
              image: Kit.built('ttl_380x46_e0502a'),
              width: 380,
              height: 46,
              lip: 3,
              child: PixText(t('shop.newcomer.title'), size: 18, color: g4),
            ),
          ),
          // The mockup's 32 px back coin; the 44 px coin stays 1:1 on
          // the same centre (rule 8).
          Positioned(
            left: x + 566,
            top: y + 8,
            child: GestureDetector(
              key: const ValueKey('offer.back'),
              onTap: _close,
              child: Kit(Kit.built('coin_back'), width: 44, height: 44),
            ),
          ),
          // "· never returns" waits for shop.newcomer.ends (Q55).
          Positioned(
            key: const ValueKey('offer.ends'),
            left: x,
            top: y + 42,
            width: 620,
            height: 20,
            child: Center(
              child: endsLine(
                t,
                fmtTimer(_left),
                t('shop.newcomer.once'),
                numSize: 15,
              ),
            ),
          ),
          ...godFan(widget.preview.fanGods, x + 40, y + 80),
          ...newcomerTiles(
            t,
            widget.offer,
            x + 296,
            y + 92,
            dx: 104,
            dy: 112 - d,
          ),
          // Q70 standard button, on the mockup's 220 × 60 button's
          // centre (x + 310, y + 342).
          Positioned(
            left: (x + 310 - buy.width / 2).roundToDouble(),
            top: (y + 342 - d - buy.height / 2).roundToDouble(),
            child: PriceButton.std(
              key: ValueKey('offer.price.${widget.offer.id}'),
              top: splitAround(t('shop.buy'), '{price}').$1,
              label: ShopPreview.price(widget.offer),
              onTap: () => showOfflineToast(context, t),
            ),
          ),
          Positioned(
            left: x,
            top: y + 378 - d,
            width: 620,
            height: 18,
            child: GestureDetector(
              key: const ValueKey('offer.later'),
              behavior: HitTestBehavior.opaque,
              onTap: _close,
              child: Center(
                child: PixText(t('common.later'), size: 14, color: n5),
              ),
            ),
          ),
        ],
      );
    },
  );
}

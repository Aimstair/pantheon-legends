import 'package:flutter/material.dart';

import '../audio/audio_service.dart';
import 'kit.dart';
import 'pixel_image.dart';

/// Open types (ui-spec §4 table, §8 motion hooks): a modal scales
/// 0.9 → 1.0 in 120 ms over the scrim; a full screen slides up 180 ms
/// ease-out and slides back down on close.

/// The modal scrim: ink at 50 %. The mockups draw `rgba(13,11,20,.62)`
/// over a brighter battle than the game's backgrounds, so 62 % left the
/// phone visibly darker around the card than mockups 10, 11 and 12; at
/// 50 % the dimmed battle matches their mean luminance (owner, handoff-check
/// Q60: match the mockups).
const modalScrim = Color(0x800D0B14);

/// Modal open time (ui-spec: "Scale 0.9 → 1.0 in 120 ms over the scrim").
const modalOpenDuration = Duration(milliseconds: 120);

/// The modal's first scale.
const modalStartScale = 0.9;

/// Full-screen slide time (ui-spec: "Slides up 180 ms").
const screenSlideDuration = Duration(milliseconds: 180);

/// The modal scale for route progress [t] (0..1, ease-out). Exactly 1.0
/// once the route has opened, so the settled frame is whole-pixel.
double modalScaleAt(double t) {
  if (t >= 1) return 1.0;
  if (t <= 0) return modalStartScale;
  return modalStartScale + (1 - modalStartScale) * Curves.easeOut.transform(t);
}

/// The shared `transitionBuilder` of every kit modal: the card scales
/// 0.9 → 1.0 about the screen centre while the barrier fades in. During
/// the 120 ms the pixel art is sampled nearest-neighbour
/// ([FilterQuality.none]); at 1.0 no filter is applied at all.
Widget modalTransition(
  BuildContext context,
  Animation<double> animation,
  Animation<double> secondaryAnimation,
  Widget child,
) => ModalScale(animation: animation, child: child);

/// A transition that leaves the content still (the barrier still fades):
/// for cards that run their own entrance (the unlock card, §8).
Widget modalNoTransition(
  BuildContext context,
  Animation<double> animation,
  Animation<double> secondaryAnimation,
  Widget child,
) => child;

/// The scale half of [modalTransition].
class ModalScale extends AnimatedWidget {
  const ModalScale({
    super.key,
    required Animation<double> animation,
    required this.child,
  }) : super(listenable: animation);

  final Widget child;

  Animation<double> get animation => listenable as Animation<double>;

  @override
  Widget build(BuildContext context) {
    final s = modalScaleAt(animation.value);
    return Transform.scale(
      scale: s,
      filterQuality: s == 1.0 ? null : FilterQuality.none,
      // Art picks its whole-number scale as if settled, so pictures don't
      // snap from ×2 to ×3 on the last frame of the open (Newcomer fix).
      child: PixelSettledScale(child: child),
    );
  }
}

/// `showGeneralDialog` with the kit modal look: the 62 % ink scrim, no
/// tap-outside dismiss, the 120 ms scale-in and the `ui_open` / `ui_close`
/// sounds (ui-spec §8). [openSound] false skips `ui_open` for modals with
/// their own opening sound (unlock, offline rewards). [scale] false keeps
/// the card still for cards with their own entrance.
Future<T?> showKitDialog<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  Color barrierColor = modalScrim,
  bool openSound = true,
  bool scale = true,
}) async {
  if (openSound) AudioService.instance.ui.open();
  final r = await showGeneralDialog<T>(
    context: context,
    barrierDismissible: false,
    barrierColor: barrierColor,
    transitionDuration: modalOpenDuration,
    transitionBuilder: scale ? modalTransition : modalNoTransition,
    pageBuilder: (ctx, _, _) => builder(ctx),
  );
  AudioService.instance.ui.close();
  return r;
}

/// A modal card laid out in the mockups' 960 × 540 coordinates on the Q59
/// UI grid (handoff-check Q59): the grid is 960 wide and 432–720 tall, so
/// the 540-tall mockup frame is placed [top] units down — by default
/// centred, `(height − 540) / 2` (−54 on a 20:9 phone, 0 on 16:9). Modal
/// cards sit in the middle of the mockups, so centring keeps every card on
/// screen from 432 up; [builder] draws the frame's [Stack] as before.
///
/// With [tall] (the revised Q59, owner 2026-12-15: the result cards) the
/// card lays out on [UiStage.tall] instead: the grid is 540 tall and wider
/// on wide phones (1200 on 20:9), and the 960 × 540 frame sits centred in
/// it ([UiGrid.sideInset] from the left), exactly at its mockup size.
class ModalStage extends StatelessWidget {
  const ModalStage({
    super.key,
    required this.builder,
    this.top,
    this.tall = false,
  });

  /// Builds the mockup frame's content, in mockup units, given the grid.
  final Widget Function(BuildContext context, UiGrid grid) builder;

  /// Where the 540 frame's top goes on [UiGrid]; null centres it.
  final double Function(UiGrid grid)? top;

  /// Lay out on [UiStage.tall] (full mockup layout, width grows).
  final bool tall;

  /// The default [top]: the frame centred on the grid.
  static double centred(UiGrid g) =>
      ((g.height - UiStage.gridH) / 2).roundToDouble();

  @override
  Widget build(BuildContext context) => tall
      ? UiStage.tall(gridBuilder: _frame)
      : UiStage.grid(gridBuilder: _frame);

  Widget _frame(BuildContext context, UiGrid g) => Stack(
    clipBehavior: Clip.none,
    children: [
      Positioned(
        left: g.sideInset.roundToDouble(),
        top: (top ?? centred)(g),
        width: UiStage.gridW,
        height: UiStage.gridH,
        child: builder(context, g),
      ),
    ],
  );
}

/// The vertical offset of a sliding screen of height [h] at route
/// progress [t], snapped to whole physical pixels for [dpr]. Exactly 0
/// once open.
double slideOffsetAt(double t, double h, double dpr) {
  if (t >= 1) return 0;
  final e = Curves.easeOut.transform(t.clamp(0.0, 1.0));
  return ((1 - e) * h * dpr).roundToDouble() / dpr;
}

/// The full-screen route (ui-spec: "Full screen · Slides up 180 ms"):
/// the screen rises from the bottom edge with an ease-out and drops back
/// on close. Not opaque, so the battle keeps drawing beneath it, as the
/// fade route it replaces did. Plays `ui_open` when pushed.
class SlideUpRoute<T> extends PageRouteBuilder<T> {
  SlideUpRoute(Widget page, {super.settings})
    : super(
        opaque: false,
        transitionDuration: screenSlideDuration,
        reverseTransitionDuration: screenSlideDuration,
        pageBuilder: (_, _, _) => page,
        transitionsBuilder: slideUpTransition,
      );

  @override
  TickerFuture didPush() {
    AudioService.instance.ui.open();
    return super.didPush();
  }
}

/// The `transitionsBuilder` of [SlideUpRoute].
Widget slideUpTransition(
  BuildContext context,
  Animation<double> animation,
  Animation<double> secondaryAnimation,
  Widget child,
) => SlideUp(animation: animation, child: child);

/// The slide of [SlideUpRoute], whole-pixel at every frame.
class SlideUp extends AnimatedWidget {
  const SlideUp({
    super.key,
    required Animation<double> animation,
    required this.child,
  }) : super(listenable: animation);

  final Widget child;

  Animation<double> get animation => listenable as Animation<double>;

  @override
  Widget build(BuildContext context) {
    final dpr = MediaQuery.devicePixelRatioOf(context);
    return LayoutBuilder(
      builder: (context, c) => Transform.translate(
        offset: Offset(0, slideOffsetAt(animation.value, c.maxHeight, dpr)),
        child: child,
      ),
    );
  }
}

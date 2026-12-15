import 'package:flutter/material.dart';

import '../audio/audio_service.dart';
import 'kit.dart';
import 'transitions.dart' show screenSlideDuration;

/// Side panels (ui-spec §4 "Side panel": slides from its edge 180 ms, the
/// battle stays visible beside it; tap outside or swipe toward the edge to
/// close) and the small pieces the Quests, Mail and Chat panels share.
/// The offline toast, red dot, check and cross come from online_only.dart.

/// Which screen edge a panel slides from.
enum PanelSide { left, right }

/// The panel art's width on the UI grid (mockups 14, 15, 19: side_420x540).
const sidePanelWidth = 420.0;

/// The dim over the battle beside an open panel (mockups: ink at 35 %).
const sidePanelScrim = Color(0x590D0B14);

/// A horizontal fling faster than this (logical px/s) toward the panel's
/// edge closes it.
const _flingClose = 300.0;

/// The panel's slide, in whole UI units, at route progress [t] (0..1,
/// ease-out): [sidePanelWidth] off-screen at 0, exactly 0 once open.
double panelSlideAt(double t) {
  if (t >= 1) return 0;
  final e = Curves.easeOut.transform(t.clamp(0.0, 1.0));
  return ((1 - e) * sidePanelWidth).roundToDouble();
}

/// Opens a side panel on [side]. [builder] draws the 420-wide panel body,
/// as tall as the UI grid (the side_420x540 frame is drawn underneath). Plays `ui_open` /
/// `ui_close` (ui-spec §8).
Future<T?> showSidePanel<T>(
  BuildContext context, {
  required PanelSide side,
  required WidgetBuilder builder,
}) async {
  AudioService.instance.ui.open();
  final r = await Navigator.of(context).push<T>(
    PageRouteBuilder<T>(
      opaque: false,
      transitionDuration: screenSlideDuration,
      reverseTransitionDuration: screenSlideDuration,
      pageBuilder: (ctx, animation, _) =>
          SidePanelFrame(side: side, animation: animation, child: builder(ctx)),
    ),
  );
  AudioService.instance.ui.close();
  return r;
}

/// The panel on its edge over the scrim, sliding with [animation].
class SidePanelFrame extends AnimatedWidget {
  const SidePanelFrame({
    super.key,
    required this.side,
    required Animation<double> animation,
    required this.child,
  }) : super(listenable: animation);

  final PanelSide side;
  final Widget child;

  Animation<double> get animation => listenable as Animation<double>;

  @override
  Widget build(BuildContext context) {
    final t = animation.value;
    final slide = panelSlideAt(t);
    final right = side == PanelSide.right;
    void close() => Navigator.of(context).maybePop();
    return Material(
      type: MaterialType.transparency,
      // Q59 revised (owner 2026-12-15): the tall stage, 540 tall on every
      // phone (1200 wide on 20:9), so the panel keeps its full mockup
      // layout, anchored to the real screen edge with the battle visible
      // beside it. Taller grids (tablets) anchor the bottom band with
      // [panelDy].
      child: UiStage.tall(
        gridBuilder: (context, g) => Stack(
          children: [
            // Tap outside closes; the battle stays visible under the dim.
            Positioned(
              key: const ValueKey('side_panel.scrim'),
              left: right ? 0 : sidePanelWidth,
              top: 0,
              width: g.width - sidePanelWidth,
              height: g.height,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: close,
                child: Opacity(
                  opacity: t.clamp(0.0, 1.0),
                  child: const ColoredBox(color: sidePanelScrim),
                ),
              ),
            ),
            Positioned(
              key: const ValueKey('side_panel.panel'),
              left: right ? g.width - sidePanelWidth + slide : -slide,
              top: 0,
              width: sidePanelWidth,
              height: g.height,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onHorizontalDragEnd: (d) {
                  final v = d.primaryVelocity ?? 0;
                  if (right ? v > _flingClose : v < -_flingClose) close();
                },
                child: Stack(
                  children: [
                    Positioned.fill(child: Kit(Kit.built('side_420x540'))),
                    Positioned.fill(child: child),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// How far a panel's bottom band moves from its mockup y: the grid height
/// less 540 (0 on every phone on the tall stage, +180 on a 4:3 tablet), so
/// the band keeps its mockup gap to the bottom edge and the list between
/// the bands takes what is left. Whole units.
double panelDy(BuildContext context) {
  final g = UiGrid.maybeOf(context);
  return g == null ? 0 : (g.height - UiStage.gridH).roundToDouble();
}

/// The vertical shift that centres a modal laid out on the 540 mockup grid
/// on the current grid (Q59), in whole units: −54 on 20:9, 0 on 16:9.
double modalDy(UiGrid g) => ((g.height - UiStage.gridH) / 2).roundToDouble();

/// A modal laid out in mockup coordinates (960 × 540) on the Q59 grid:
/// [children] are positioned as in the mockup, and the whole 540-tall
/// canvas is centred vertically on the grid ([modalDy]). Content past the
/// canvas edges still paints and hit-tests within the grid.
Widget modalCanvas(UiGrid grid, List<Widget> children) => Stack(
  clipBehavior: Clip.none,
  children: [
    Positioned(
      left: 0,
      top: modalDy(grid),
      width: UiStage.gridW,
      height: UiStage.gridH,
      child: Stack(clipBehavior: Clip.none, children: children),
    ),
  ],
);

/// Splits [cut] units of height over gaps that can give up to [max] units
/// each, in proportion (Q59 reflow: tighter spacing on shorter phones).
/// Returns each gap's cut in whole units; their sum is [cut] rounded,
/// capped at the sum of [max].
List<double> squeeze(List<double> max, double cut) {
  final total = max.fold(0.0, (a, b) => a + b);
  if (cut <= 0 || total <= 0) return [for (final _ in max) 0];
  final want = cut.clamp(0.0, total).roundToDouble();
  final out = <double>[];
  var given = 0.0;
  var acc = 0.0;
  for (final m in max) {
    acc += m;
    final upTo = (want * acc / total).roundToDouble();
    out.add(upTo - given);
    given = upTo;
  }
  return out;
}

// ------------------------------------------------------------ shared kit

// Mockup palette (screens/src/mockup.css) not in kit.dart.
const panelN1 = Color(0xFF1F1A2E);
const panelN4 = Color(0xFF847C96);
const panelN5 = Color(0xFFB3ABC0);
const panelN6 = Color(0xFFDCD6E4);
const panelG1 = Color(0xFF9A6A1C);
const panelG4 = Color(0xFFFFF2B3);
const panelAb2 = Color(0xFF8A3FB0);
const panelF1 = Color(0xFFA3261E);
const panelF2 = Color(0xFFE0502A);
const panelF3 = Color(0xFFFF9A3C);

/// A gold (on) or navy (off) tab of the kit, [label] centred exactly.
class PanelTab extends StatelessWidget {
  const PanelTab({
    super.key,
    required this.label,
    required this.on,
    required this.width,
    this.onTap,
  });

  final String label;
  final bool on;
  final double width;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Framed(
      image: Kit.built('tab_${on ? 'on' : 'off'}_${width.round()}x30'),
      width: width,
      height: 30,
      child: PixText(label, size: 12, color: on ? ink : panelN4),
    ),
  );
}

/// A progress bar of the mockups: ink well, 1-unit dark gold rim, [fill]
/// colour for [value] of 1.
class PanelBar extends StatelessWidget {
  const PanelBar({
    super.key,
    required this.value,
    required this.fill,
    this.width = 170,
    this.height = 10,
  });

  final double value;
  final Color fill;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) => Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      color: ink,
      border: Border.all(color: panelG1),
    ),
    alignment: Alignment.centerLeft,
    child: FractionallySizedBox(
      widthFactor: value.clamp(0.0, 1.0),
      heightFactor: 1,
      child: ColoredBox(color: fill),
    ),
  );
}

/// The icon of a granted item (rewards.json `item`), from assets/icons.
String grantIcon(String item) => switch (item) {
  'offerings' => 'cur_offerings',
  'gold' => 'cur_gold',
  'fate_thread' => 'cur_fate_thread',
  'core' => 'cur_divine_core',
  'ichor' => 'cur_ichor',
  'ore' => 'cur_ore',
  'xp_scroll' => 'cur_xp_scroll',
  'dust' => 'cur_eternal_dust',
  'essence' => 'cur_divine_essence',
  'raid_ticket' => 'cur_raid_ticket',
  'beast_spirit' => 'cur_beast_spirit',
  'event_points' => 'cur_event_points',
  _ => 'cur_offerings',
};

/// Item frame A tier for a granted item, as the Bag files them (mockups
/// 15, 26).
String grantFrame(String item) => switch (item) {
  'fate_thread' || 'core' || 'dust' => 'prism',
  'offerings' || 'ichor' || 'raid_ticket' => 'gold',
  'ore' || 'essence' => 'silver',
  _ => 'bronze',
};

/// Largest two units of a span (ui-spec §5.12 "6h 12m · 2d 4h · 45s");
/// a zero second unit is dropped ("29d").
String fmtSpan(Duration d) {
  if (d.isNegative) d = Duration.zero;
  final parts = <(int, String)>[
    (d.inDays, 'd'),
    (d.inHours % 24, 'h'),
    (d.inMinutes % 60, 'm'),
    (d.inSeconds % 60, 's'),
  ];
  final first = parts.indexWhere((p) => p.$1 > 0);
  if (first < 0) return '0s';
  final a = parts[first];
  if (first == parts.length - 1 || parts[first + 1].$1 == 0) {
    return '${a.$1}${a.$2}';
  }
  final b = parts[first + 1];
  return '${a.$1}${a.$2} ${b.$1}${b.$2}';
}

/// A plain text line of the mockups: Pixelify 600, mixed case, no outline
/// unless [outline]; digits in Silkscreen (via [PixText]).
Widget panelText(
  String s, {
  double size = 10,
  Color color = panelN5,
  bool outline = false,
  bool upper = false,
  TextAlign align = TextAlign.left,
  int? maxLines = 1,
}) => PixText(
  s,
  size: size,
  color: color,
  upper: upper,
  outline: outline,
  align: align,
  maxLines: maxLines,
);

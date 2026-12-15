import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../audio/audio_service.dart';
import 'kit.dart';

/// Reward claim motion (ui-spec §8: "Icons fly to counters 400 ms", sound
/// `reward_small` / `reward_big`, then `currency_tick` … `currency_end`).
///
/// Reward tiles wrap their icon in a [RewardSource]; header counters wrap
/// theirs in a [RewardTarget]. [RewardFly.launch] finds the sources under
/// a card and flies a copy of each icon from its tile to the matching
/// counter on the app's root overlay, so the flight outlives the modal.
/// With no matching counter on screen the icon heads for the top-right
/// currency tablet.

/// Marks a reward tile's icon as a flight start; [icon] is its
/// `assets/icons` name (`cur_gold`).
class RewardSource extends StatelessWidget {
  const RewardSource({super.key, required this.icon, required this.child});

  final String icon;
  final Widget child;

  @override
  Widget build(BuildContext context) => child;
}

/// Marks a header counter's icon as the landing point for [icon].
class RewardTarget extends StatefulWidget {
  const RewardTarget({super.key, required this.icon, required this.child});

  final String icon;
  final Widget child;

  /// The mounted targets, oldest first (the newest is the topmost screen).
  static final List<RewardTargetState> _live = [];

  /// The global rect of the newest on-screen counter for [icon], if any.
  static Rect? rectFor(String icon) {
    for (final s in _live.reversed) {
      if (s.widget.icon != icon || !s.mounted) continue;
      final box = s.context.findRenderObject();
      if (box is! RenderBox || !box.attached || !box.hasSize) continue;
      return box.localToGlobal(Offset.zero) & box.size;
    }
    return null;
  }

  @override
  State<RewardTarget> createState() => RewardTargetState();
}

class RewardTargetState extends State<RewardTarget> {
  @override
  void initState() {
    super.initState();
    RewardTarget._live.add(this);
  }

  @override
  void dispose() {
    RewardTarget._live.remove(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// One flying icon, for tests.
class RewardFlyIcon extends StatelessWidget {
  const RewardFlyIcon({super.key, required this.icon, required this.size});

  final String icon;
  final double size;

  @override
  Widget build(BuildContext context) =>
      Kit('assets/icons/$icon.png', width: size, height: size);
}

/// A flight from a tile to a counter, in UI units of the screen.
class _Flight {
  _Flight(this.icon, this.from, this.to, this.start, this.end);
  final String icon;
  final Offset from; // icon centre, UI units
  final Offset to;
  final double start; // 0..1 of the whole flight
  final double end;
}

abstract final class RewardFly {
  /// The whole flight, last icon landed (ui-spec §8).
  static const duration = Duration(milliseconds: 400);

  /// Gap between two icons' take-offs.
  static const stagger = Duration(milliseconds: 40);

  /// Icon size in flight: tile size, then counter size for the second half
  /// (whole sizes only, rule 8).
  static const bigSize = 32.0;
  static const smallSize = 16.0;

  /// Where an icon heads with no counter on screen: the currency tablet's
  /// centre, top right (ui-spec §3.1: tablet 282 × 32, 10 from the right
  /// edge), in UI units from the right edge and the grid top.
  static const fallbackFromRight = 151.0;
  static const fallbackTop = 24.0;

  /// Flies every [RewardSource] icon under [context] to its counter.
  /// Returns how many icons took off.
  static int launch(BuildContext context) {
    final sources = <(String, Rect)>[];
    void visit(Element e) {
      final w = e.widget;
      if (w is RewardSource) {
        final box = e.findRenderObject();
        if (box is RenderBox && box.attached && box.hasSize) {
          sources.add((w.icon, box.localToGlobal(Offset.zero) & box.size));
        }
      }
      e.visitChildren(visit);
    }

    (context as Element).visitChildren(visit);
    if (sources.isEmpty) return 0;

    // Flights run in units of the Q59 UI grid (960 wide, top-anchored),
    // the grid every screen now lays out on.
    final mq = MediaQuery.of(context);
    final u = UiGrid.fit(mq.size, mq.devicePixelRatio).scale;
    Offset toUnits(Offset p) => Offset(p.dx / u, p.dy / u);
    const fallback = Offset(UiStage.gridW - fallbackFromRight, fallbackTop);

    final n = sources.length;
    final step = stagger.inMicroseconds / duration.inMicroseconds;
    final each = 1 - step * (n - 1).clamp(0, 5);
    final flights = [
      for (final (i, (icon, r)) in sources.indexed)
        _Flight(
          icon,
          toUnits(r.center),
          switch (RewardTarget.rectFor(icon)) {
            final t? => toUnits(t.center),
            null => fallback,
          },
          step * i.clamp(0, 5),
          step * i.clamp(0, 5) + each,
        ),
    ];

    AudioService.instance.ui.rewardClaim(big: n > 1);
    final overlay = Overlay.of(context, rootOverlay: true);
    late OverlayEntry entry;
    entry = OverlayEntry(
      // Overlay text has no Material above it: start from the kit style.
      builder: (_) => kitTextScope(
        _FlyLayer(
          flights: flights,
          onDone: () {
            if (entry.mounted) entry.remove();
            entry.dispose();
          },
        ),
      ),
    );
    overlay.insert(entry);
    return n;
  }
}

class _FlyLayer extends StatefulWidget {
  const _FlyLayer({required this.flights, required this.onDone});

  final List<_Flight> flights;
  final VoidCallback onDone;

  @override
  State<_FlyLayer> createState() => _FlyLayerState();
}

class _FlyLayerState extends State<_FlyLayer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: RewardFly.duration,
  );
  final _landed = <int>{};

  @override
  void initState() {
    super.initState();
    _c.addListener(_tick);
    _c.forward().whenComplete(() {
      AudioService.instance.ui.currencyEnd();
      widget.onDone();
    });
  }

  void _tick() {
    for (final (i, f) in widget.flights.indexed) {
      if (_c.value >= f.end && _landed.add(i)) {
        AudioService.instance.ui.currencyTick();
      }
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  // On a grid stage, so the icons snap to whole physical scales like every
  // other kit picture (rule 8).
  Widget build(BuildContext context) => IgnorePointer(
    child: UiStage.grid(
      gridBuilder: (context, _) => AnimatedBuilder(
        animation: _c,
        builder: (context, _) {
          final v = _c.value;
          return Stack(
            children: [
              for (final f in widget.flights)
                if (v >= f.start && v < f.end) _icon(f, v),
            ],
          );
        },
      ),
    ),
  );

  Widget _icon(_Flight f, double v) {
    final p = ((v - f.start) / (f.end - f.start)).clamp(0.0, 1.0);
    final e = Curves.easeIn.transform(p);
    // A low arc up toward the header, in whole UI units.
    final lift = math.sin(p * math.pi) * 24;
    final c = Offset.lerp(f.from, f.to, e)! - Offset(0, lift);
    final size = p < 0.5 ? RewardFly.bigSize : RewardFly.smallSize;
    final left = (c.dx - size / 2).roundToDouble();
    final top = (c.dy - size / 2).roundToDouble();
    return Positioned(
      left: left,
      top: top,
      width: size,
      height: size,
      child: RewardFlyIcon(icon: f.icon, size: size),
    );
  }
}

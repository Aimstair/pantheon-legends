import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app.dart';
import '../core/boot.dart';
import '../preview/event_preview.dart';
import '../state/game.dart';
import 'kit.dart';
import 'squad_screen.dart' show PixCheck;
import 'screen_frame.dart';
import 'store_kit.dart';
import 'transitions.dart';
import 'wide_panel.dart' show coverArt;

/// The Event screen's tabs (ui-spec §6.7).
enum EventTab { story, milestones, shop }

/// Opens the Event as a full screen (slides up 180 ms, ui-spec §4) on
/// [tab]. Runs on [preview] (the GDD §9.5 example event, sample values)
/// until the cloud (M6) is approved: claims, purchases and Play event show
/// the offline toast.
Future<void> openEvent(
  BuildContext context, {
  EventTab tab = EventTab.milestones,
  EventPreview? preview,
}) => Navigator.of(context)
    .push<void>(SlideUpRoute(EventScreen(initialTab: tab, preview: preview)));

const _tabKeys = {
  EventTab.story: 'event.tab.story',
  EventTab.milestones: 'event.tab.milestones',
  EventTab.shop: 'event.tab.shop',
};

/// The Event (ui-spec §6.7, mockup 17; positions from
/// screens/src/17-event.html): header art with the countdown, the Story ·
/// Milestones · Shop tabs and the player's points, the limited unit card
/// ("Earnable free") and the tab's panel. Laid out at the mockup's full
/// 540 height on the tall stage (Q59 revised), the 960 layout centred and
/// the header across the full width.
class EventScreen extends ConsumerStatefulWidget {
  const EventScreen({
    super.key,
    this.initialTab = EventTab.milestones,
    this.preview,
  });

  final EventTab initialTab;
  final EventPreview? preview;

  @override
  ConsumerState<EventScreen> createState() => _EventScreenState();
}

class _EventScreenState extends ConsumerState<EventScreen> {
  late final GameModel g = ref.read(gameProvider);
  late final Strings t = ref.read(stringsProvider);
  late final EventPreview p = widget.preview ?? EventPreview(g.content);
  late EventTab _tab = widget.initialTab;

  /// The grid takes the ui-spec §9 Large-text step (set while building).
  bool _step = false;

  void _offline() => showOfflineToast(context, t);

  /// The tab row's y, and the card and panel's top and height (mockup 17).
  static const _tabsY = 176.0;
  static const _panelY = 214.0;
  static const _panelH = 316.0;

  /// A y [a] units below the panel's top.
  static double _in(double a) => _panelY + a;

  @override
  Widget build(BuildContext context) {
    return ScreenFrame.tall(
      // Mockup 17's "Event": the Home shortcut's label (home.coin.events).
      title: t('home.coin.events'),
      g: g,
      gridBuilder: (grid) {
        // The 960 × 540 mockup layout, centred (the side inset on 20:9;
        // tablets taller than 540 centre it under the header too).
        final ax = grid.sideInset.roundToDouble();
        final ay = ((grid.height - UiStage.gridH) / 2)
            .clamp(0.0, double.infinity)
            .floorToDouble();
        _step = grid.smallTextStep;
        return [
          Positioned(
            left: ax,
            top: ay,
            width: UiStage.gridW,
            height: UiStage.gridH,
            child: Stack(clipBehavior: Clip.none, children: _layout()),
          ),
        ];
      },
    );
  }

  List<Widget> _layout() => [
    ..._banner(),
    for (final (i, tab) in EventTab.values.indexed)
      Positioned(
        key: ValueKey('event.tab.${tab.name}'),
        left: 16 + 126.0 * i,
        top: _tabsY,
        child: KitTab(
          label: t(_tabKeys[tab]!),
          on: tab == _tab,
          width: 122,
          offColor: n4,
          onTap: () => setState(() => _tab = tab),
        ),
      ),
    ..._points(),
    ..._unitCard(),
    Positioned(
      key: const ValueKey('event.panel'),
      left: 294,
      top: _panelY,
      child: Kit(Kit.built('ev_track_650x316'), width: 650, height: _panelH),
    ),
    ...switch (_tab) {
      EventTab.story => _story(),
      EventTab.milestones => _milestones(),
      EventTab.shop => _shop(),
    },
  ];

  // --------------------------------------------------------------- banner

  List<Widget> _banner() {
    const bw = 928.0;
    const bh = 92.0;
    final (pre, _) = splitAround(t('event.ends'), '{time}');
    return [
      Positioned(
        key: const ValueKey('event.banner'),
        left: 16,
        top: 72.0,
        width: bw,
        height: bh,
        child: ClipRect(
          child: Stack(
            children: [
              // The scene at ×2 (rule 8), cropped to the band.
              coverArt(
                p.banner,
                boxW: bw,
                boxH: bh,
                left: 0,
                top: -250,
                artW: 1600,
                artH: 720,
                unitW: 800,
                unitH: 360,
              ),
              const Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xBF0D0B14), Color(0x330D0B14)],
                    ),
                  ),
                ),
              ),
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    border: Border.all(color: ink, width: 2),
                  ),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      border: Border.all(color: g2, width: 2),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      // The event's name has no string yet (Q55); its vignette's opening
      // caption (strings.md §10.6) heads the banner.
      Positioned(
        left: 36,
        top: 86.0,
        child: PixText(t('${p.vignette}.01.caption'), size: 24, color: g4),
      ),
      Positioned(
        left: 36,
        top: 118.0,
        child: PixText(t('event.echo'), size: 10, color: n6, upper: false),
      ),
      Positioned(
        key: const ValueKey('event.ends'),
        left: 790,
        top: 100.0,
        child: Container(
          width: 136,
          height: 36,
          decoration: BoxDecoration(
            color: const Color(0xD90D0B14),
            border: Border.all(color: ink, width: 2),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              PixText(pre, size: 10, color: n5),
              const SizedBox(width: 6),
              NumText(fmtTimer(p.left), size: 14, color: f3),
            ],
          ),
        ),
      ),
    ];
  }

  List<Widget> _points() {
    final (pre, post) = splitAround(t('event.points'), '{n}');
    return [
      Positioned(
        key: const ValueKey('event.points'),
        left: 770,
        top: _tabsY,
        width: 174,
        height: 30,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Kit('assets/icons/cur_event_points.png', width: 16, height: 16),
            const SizedBox(width: 6),
            if (pre.isNotEmpty) PixText(pre, size: 9, color: n5),
            NumText(fmtNum(p.points), size: 14),
            const SizedBox(width: 6),
            PixText(post, size: 9, color: n5, outline: false),
          ],
        ),
      ),
    ];
  }

  // ------------------------------------------------------------ unit card

  /// The limited unit's card.
  List<Widget> _unitCard() {
    final u = p.unitDef;
    const ts = 96.0;
    return [
      Positioned(
        key: const ValueKey('event.unit_card'),
        left: 16,
        top: _panelY,
        child: Kit(Kit.built('ev_card_270x316'), width: 270, height: _panelH),
      ),
      Positioned(
        key: const ValueKey('event.unit'),
        left: 151 - ts / 2,
        top: _in(16),
        child: Kit(Kit.built('tile_${p.unit}_96'), width: ts, height: ts),
      ),
      Positioned(
        key: const ValueKey('event.earnable'),
        left: 78,
        top: _in(120),
        child: Container(
          width: 146,
          height: 24,
          decoration: BoxDecoration(
            color: leaf2,
            border: Border.all(color: ink, width: 2),
          ),
          alignment: Alignment.center,
          child: PixText(t('event.earnable'), size: 11),
        ),
      ),
      Positioned(
        left: 16,
        top: _in(154),
        width: 270,
        child: PixText(t('unit.${p.unit}.name'), size: 18, color: g4),
      ),
      if (u != null)
        Positioned(
          left: 16,
          top: _in(178),
          width: 270,
          child: PixText(
            [
              t('unit.tier.t${u.tier}'),
              for (final r in u.roles)
                if (t.has('role.$r')) t('role.$r'),
            ].join(' · '),
            size: 10,
            color: n5,
            upper: false,
            outline: false,
          ),
        ),
      Positioned(
        left: 36,
        top: _in(200),
        child: Container(width: 230, height: 2, color: g1),
      ),
      Positioned(
        left: 26,
        top: _in(210),
        width: 250,
        child: Text(
          t('event.evolves', {'unit': t('unit.${p.evolvesTo}.name')}),
          textAlign: TextAlign.center,
          maxLines: 2,
          style: const TextStyle(
            fontFamily: 'PixelifySans',
            fontWeight: FontWeight.w600,
            fontSize: 10,
            height: 1.5,
            letterSpacing: 0.5,
            color: n6,
          ),
        ),
      ),
      // "View details" has no string (Q55); the Squad's Details label is
      // the nearest. Limited-unit details need the event data (M6).
      Positioned(
        left: 51,
        top: _panelY + _panelH - 60.0,
        child: SizedBox(
          width: 200,
          height: 44,
          child: Center(
            child: KitButton.std(
              key: const ValueKey('event.details'),
              color: 'navy',
              onTap: _offline,
              child: PixText(t('squad.details'), size: 15),
            ),
          ),
        ),
      ),
    ];
  }

  Widget _playButton() => Positioned(
    left: 728,
    top: _panelY + _panelH - 62,
    child: SizedBox(
      width: 200,
      height: 48,
      child: Center(
        child: KitButton.std(
          key: const ValueKey('event.play'),
          color: 'gold',
          onTap: _offline,
          child: PixText(t('event.play'), size: 15, color: ink),
        ),
      ),
    ),
  );

  Widget _panelTitle(String key) => Positioned(
    left: 310,
    top: _in(14),
    child: PixText(t(key), size: 14, color: gold),
  );

  // ----------------------------------------------------------- milestones

  List<Widget> _milestones() {
    final ms = p.milestones;
    const pitch = 88.0;
    double cx(int k) => 324 + pitch * k + 28;
    // The bar fills to the player's points between the two nodes around it.
    var fillTo = 330.0;
    for (var k = 0; k < ms.length; k++) {
      if (p.points >= ms[k].points) {
        fillTo = cx(k);
        if (k + 1 < ms.length) {
          final f =
              (p.points - ms[k].points) / (ms[k + 1].points - ms[k].points);
          fillTo += (cx(k + 1) - cx(k)) * f.clamp(0.0, 1.0);
        }
      }
    }
    const barW = 580.0;
    final barY = _in(142);
    return [
      _panelTitle('event.tab.milestones'),
      Positioned(
        left: 330,
        top: barY,
        child: Container(
          width: barW,
          height: 10,
          decoration: BoxDecoration(
            color: ink,
            border: Border.all(color: g1),
          ),
          alignment: Alignment.centerLeft,
          child: SizedBox(
            width: (fillTo - 331).clamp(0.0, barW - 2),
            height: 8,
            child: const ColoredBox(color: gold),
          ),
        ),
      ),
      for (final (k, m) in ms.indexed)
        ...() {
          final x = 324 + pitch * k;
          final reached = p.points >= m.points;
          final look = rewardLook(m.reward);
          final name = rewardName(t, look);
          return [
            Positioned(
              key: ValueKey('event.milestone.$k'),
              left: x,
              top: _in(48),
              child: RewardTile(look: look, size: 56, dim: !reached),
            ),
            if (k < p.claimed)
              Positioned(
                key: ValueKey('event.claimed.$k'),
                left: x + 38,
                top: _in(42),
                child: Transform.scale(
                  scale: 2,
                  alignment: Alignment.topLeft,
                  filterQuality: FilterQuality.none,
                  child: const PixCheck(),
                ),
              )
            else if (reached)
              Positioned(
                left: x - 14,
                top: _in(108),
                child: KitButton(
                  key: ValueKey('event.claim.$k'),
                  color: 'gold',
                  width: 84,
                  height: 30,
                  onTap: _offline,
                  child: PixText(t('common.claim'), size: 15, color: ink),
                ),
              ),
            Positioned(
              left: x + 22,
              top: barY - 3,
              child: Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: reached ? gold : n2,
                  shape: BoxShape.circle,
                  border: Border.all(color: ink, width: 2),
                ),
              ),
            ),
            Positioned(
              left: x - 12,
              top: _in(162),
              width: 80,
              child: Center(
                child: NumText(
                  fmtNum(m.points),
                  size: 11,
                  color: reached ? gold : n5,
                ),
              ),
            ),
            if (name != null)
              Positioned(
                left: x - 12,
                top: _in(180),
                width: 80,
                child: PixText(
                  name,
                  size: 9,
                  color: m.reward.item == 'unit' ? g4 : n5,
                  upper: false,
                  outline: false,
                ),
              ),
          ];
        }(),
      Positioned(
        left: 314,
        top: _in(208),
        child: Container(width: 610, height: 2, color: g1),
      ),
      _playButton(),
    ];
  }

  // ---------------------------------------------------------------- story

  /// Event stages as a row of nodes (cleared, current, locked) with their
  /// numbers, and Play event.
  List<Widget> _story() {
    const pitch = 58.0;
    return [
      _panelTitle('event.tab.story'),
      for (var i = 0; i < p.stages; i++) ...[
        Positioned(
          key: ValueKey('event.stage.$i'),
          left: 330 + pitch * i,
          top: _in(86),
          child: Kit(
            Kit.built(
              i < p.cleared
                  ? 'node_done'
                  : i == p.cleared
                  ? 'node_now'
                  : 'node_lock',
            ),
            width: 40,
            height: 40,
          ),
        ),
        Positioned(
          left: 330 + pitch * i,
          top: _in(134),
          width: 40,
          child: Center(
            child: NumText(
              '${i + 1}',
              size: 11,
              color: i <= p.cleared ? gold : n5,
            ),
          ),
        ),
      ],
      Positioned(
        left: 314,
        top: _in(208),
        child: Container(width: 610, height: 2, color: g1),
      ),
      _playButton(),
    ];
  }

  // ----------------------------------------------------------------- shop

  /// The Event Point exchange: each item tile with its name and a navy cost
  /// button (Event Points icon and amount, never the word, rule 6).
  List<Widget> _shop() {
    const pitch = 104.0;
    return [
      _panelTitle('event.tab.shop'),
      for (final (i, e) in p.shop.indexed)
        ...() {
          final x = 318 + pitch * i;
          final look = rewardLook(e.item);
          return [
            Positioned(
              key: ValueKey('event.shop.$i'),
              left: x + 16,
              top: _in(56),
              // With the Large-text step a long name ("Event Relics" at
              // 16 px) takes a second line above the buy button.
              child: RewardTile(
                look: look,
                label: rewardName(t, look),
                labelLines: _step ? 2 : 1,
              ),
            ),
            Positioned(
              left: x,
              // Two-line names (text step) push the buy row down 14.
              top: _in(_step ? 172 : 158),
              child: KitButton(
                key: ValueKey('event.buy.$i'),
                color: 'navy',
                width: 96,
                height: 32,
                onTap: _offline,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Kit(
                      'assets/icons/cur_event_points.png',
                      width: 16,
                      height: 16,
                    ),
                    const SizedBox(width: 6),
                    NumText(fmtNum(e.cost), size: 12),
                  ],
                ),
              ),
            ),
          ];
        }(),
    ];
  }
}

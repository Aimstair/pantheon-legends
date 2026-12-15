import 'package:flutter/material.dart';
import 'package:pl_econ/pl_econ.dart';

import '../core/boot.dart';
import '../state/game.dart';
import 'kit.dart';
import 'transitions.dart';

/// The stop conditions of gacha.json `auto_summon.stops` that strings.md
/// words (handoff-check Q38): `tier_3_plus` (Demigod or better) and
/// `count` (after N summons) have no string yet, so they aren't offered.
const autoSummonStopKeys = <String, String>{
  'tier_4_plus': 'summon.auto.stop_god',
  'tier_5': 'summon.auto.stop_primordial',
  'shiny': 'summon.auto.stop_shiny',
};

/// The stops the modal offers: data order, worded ones only.
List<String> autoSummonStops(GameModel g) => [
  for (final id in g.content.gacha.autoSummon.stops)
    if (autoSummonStopKeys.containsKey(id)) id,
];

/// Auto-summon (GDD §6.1, ui-spec §6.6): stop conditions and Start. The
/// run always stops when the Offerings run out. Returns the plan, or null
/// when cancelled.
Future<AutoSummonPlan?> showAutoSummonModal(
  BuildContext context, {
  required Strings t,
  required GameModel g,
  Set<String> initial = const {},
}) => showKitDialog<AutoSummonPlan>(
  context: context,
  builder: (ctx) => AutoSummonCard(t: t, g: g, initial: initial),
);

class AutoSummonCard extends StatefulWidget {
  const AutoSummonCard({
    super.key,
    required this.t,
    required this.g,
    this.initial = const {},
  });

  final Strings t;
  final GameModel g;
  final Set<String> initial;

  @override
  State<AutoSummonCard> createState() => _AutoSummonCardState();
}

class _AutoSummonCardState extends State<AutoSummonCard> {
  late final List<String> stops = autoSummonStops(widget.g);
  late final Set<String> on = {
    for (final id in widget.initial)
      if (stops.contains(id)) id,
  };

  @override
  Widget build(BuildContext context) {
    final t = widget.t;
    final g = widget.g;
    final afford = g.canSummon(1);
    return Material(
      type: MaterialType.transparency,
      child: ModalStage(
        builder: (context, _) {
          return Stack(
            children: [
              Positioned(
                left: 210,
                top: 100,
                child: Kit(Kit.built('mod_540x336'), width: 540, height: 336),
              ),
              Positioned(
                left: 300,
                top: 78,
                child: Framed(
                  image: Kit.built('ttl_360x46_3d6be0'),
                  width: 360,
                  height: 46,
                  child: PixText(
                    t('summon.auto.title'),
                    size: 22,
                    color: const Color(0xFFFFF2B3),
                  ),
                ),
              ),
              Positioned(
                left: 210,
                top: 142,
                width: 540,
                height: 18,
                child: Center(
                  child: PixText(
                    t('summon.auto.stop_on'),
                    size: 14,
                    upper: false,
                    color: gold,
                  ),
                ),
              ),
              for (final (i, id) in stops.indexed)
                Positioned(
                  left: 330,
                  top: 178.0 + 46 * i,
                  width: 300,
                  height: 32,
                  child: GestureDetector(
                    key: ValueKey('auto_stop_$id'),
                    behavior: HitTestBehavior.opaque,
                    onTap: () => setState(() {
                      if (!on.remove(id)) on.add(id);
                    }),
                    child: Row(
                      children: [
                        PixSwitch(on: on.contains(id)),
                        const SizedBox(width: 14),
                        PixText(
                          t(autoSummonStopKeys[id]!),
                          size: 14,
                          upper: false,
                        ),
                      ],
                    ),
                  ),
                ),
              Positioned(
                left: 272,
                top: 356,
                child: SizedBox(
                  width: 200,
                  height: 52,
                  child: Center(
                    child: KitButton.std(
                      key: const ValueKey('auto_cancel'),
                      color: 'navy',
                      onTap: () => Navigator.of(context).pop(),
                      child: PixText(t('common.cancel'), size: 15),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 488,
                top: 356,
                child: SizedBox(
                  width: 200,
                  height: 52,
                  child: Center(
                    child: KitButton.std(
                      key: const ValueKey('auto_start'),
                      color: 'gold',
                      onTap: afford
                          ? () =>
                                Navigator.of(context)
                                    .pop(AutoSummonPlan(stops: {...on}))
                          : null,
                      // Short of Offerings: a tap shakes it (§8 not enough).
                      insufficient: !afford,
                      // Same two-line fit as the Summon cost buttons, so the
                      // label stays centred on the button face.
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Column(
                          key: const ValueKey('auto_start_label'),
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            PixText(
                              t('summon.auto.start'),
                              size: 15,
                              color: ink,
                            ),
                            const SizedBox(height: 3),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Kit(
                                  'assets/icons/cur_offerings.png',
                                  width: 16,
                                  height: 16,
                                ),
                                const SizedBox(width: 3),
                                NumText(
                                  fmtNum(g.summonPrice),
                                  size: 14,
                                  color: afford
                                      ? cream
                                      : const Color(0xFFFF6A5A),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// The 40 × 20 toggle (mockup 07's Auto-Next switch).
class PixSwitch extends StatelessWidget {
  const PixSwitch({super.key, required this.on});
  final bool on;

  @override
  Widget build(BuildContext context) => Container(
    width: 40,
    height: 20,
    decoration: BoxDecoration(
      color: on ? leaf2 : const Color(0xFF1F1A2E),
      border: Border.all(color: ink, width: 2),
    ),
    child: Stack(
      children: [
        Positioned(
          left: on ? 19 : 0,
          top: 0,
          child: Container(
            width: 15,
            height: 14,
            decoration: BoxDecoration(
              color: gold,
              border: Border.all(color: ink, width: 1),
            ),
          ),
        ),
      ],
    ),
  );
}

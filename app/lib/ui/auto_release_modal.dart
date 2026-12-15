import 'package:flutter/material.dart';

import '../core/boot.dart';
import '../save/summon_settings.dart';
import '../state/game.dart';
import 'auto_summon_modal.dart';
import 'kit.dart';
import 'transitions.dart';

/// Auto-release (GDD §6.4, ui-spec §6.4): one row per tier of
/// gacha.json `auto_release.tiers` (Mortal to God) with Off · Release to
/// Essence · Feed to Ascension and an Include shinies switch (default off;
/// turning it on asks first). Footer: what is always kept. Changes save as
/// they are made.
Future<void> showAutoReleaseModal(
  BuildContext context, {
  required Strings t,
  required GameModel g,
}) => showKitDialog<void>(
  context: context,
  builder: (ctx) => AutoReleaseCard(t: t, g: g),
);

/// The choices of one row, left to right, with their strings.
const autoReleaseOptions = [
  (AutoReleaseMode.off, 'auto_release.off'),
  (AutoReleaseMode.release, 'auto_release.essence'),
  (AutoReleaseMode.feed, 'auto_release.feed'),
];

class AutoReleaseCard extends StatefulWidget {
  const AutoReleaseCard({super.key, required this.t, required this.g});

  final Strings t;
  final GameModel g;

  @override
  State<AutoReleaseCard> createState() => _AutoReleaseCardState();
}

class _AutoReleaseCardState extends State<AutoReleaseCard> {
  SummonSettings get _s => widget.g.s.summonSettings;

  void _setMode(int tier, AutoReleaseMode m) {
    setState(() {
      if (m == AutoReleaseMode.off) {
        _s.autoRelease.remove(tier);
      } else {
        _s.autoRelease[tier] = m;
      }
    });
    widget.g.commit();
  }

  Future<void> _toggleShiny(int tier) async {
    if (_s.includeShinies.contains(tier)) {
      setState(() => _s.includeShinies.remove(tier));
      widget.g.commit();
      return;
    }
    final ok = await showKitDialog<bool>(
      context: context,
      builder: (ctx) => _ShinyConfirm(t: widget.t),
    );
    if (ok != true || !mounted) return;
    setState(() => _s.includeShinies.add(tier));
    widget.g.commit();
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.t;
    final rules = widget.g.content.gacha.autoRelease;
    return Material(
      type: MaterialType.transparency,
      child: ModalStage(
        builder: (context, _) {
          return Stack(
            children: [
              Positioned(
                left: 100,
                top: 120,
                child: Kit(Kit.built('mod_760x300'), width: 760, height: 300),
              ),
              Positioned(
                left: 300,
                top: 98,
                child: Framed(
                  image: Kit.built('ttl_360x46_3d6be0'),
                  width: 360,
                  height: 46,
                  child: PixText(
                    t('auto_release.title'),
                    size: 22,
                    color: const Color(0xFFFFF2B3),
                  ),
                ),
              ),
              if (rules.shinyOption)
                Positioned(
                  left: 700,
                  top: 154,
                  width: 160,
                  height: 14,
                  child: Center(
                    child: fitText(
                      PixText(
                        t('auto_release.include_shiny'),
                        size: 10,
                        color: const Color(0xFFB3ABC0),
                      ),
                    ),
                  ),
                ),
              for (final (i, tier) in rules.tiers.indexed)
                ..._row(176.0 + 42 * i, tier, rules.shinyOption),
              Positioned(
                left: 100,
                top: 342,
                width: 760,
                height: 14,
                child: Center(
                  child: PixText(
                    t('auto_release.always_kept'),
                    size: 11,
                    upper: false,
                    color: const Color(0xFFB3ABC0),
                  ),
                ),
              ),
              Positioned(
                left: 400,
                top: 362,
                child: SizedBox(
                  width: 160,
                  height: 44,
                  child: Center(
                    child: KitButton.std(
                      key: const ValueKey('auto_release_done'),
                      color: 'navy',
                      onTap: () => Navigator.of(context).pop(),
                      child: PixText(t('common.done'), size: 15),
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

  List<Widget> _row(double y, int tier, bool shinyOption) {
    final t = widget.t;
    final mode = _s.modeFor(tier);
    return [
      Positioned(
        left: 124,
        top: y,
        width: 120,
        height: 30,
        child: Align(
          alignment: Alignment.centerLeft,
          child: fitText(
            PixText(
              t('auto_release.tier_row', {'tier': t('unit.tier.t$tier')}),
              size: 12,
              align: TextAlign.left,
            ),
          ),
        ),
      ),
      for (final (j, (m, key)) in autoReleaseOptions.indexed)
        Positioned(
          left: 252 + 144.0 * j,
          top: y,
          child: GestureDetector(
            key: ValueKey('ar_${tier}_${m.name}'),
            onTap: () => _setMode(tier, m),
            child: Framed(
              image: Kit.built(m == mode ? 'tab_on_140x30' : 'tab_off_140x30'),
              width: 140,
              height: 30,
              child: fitText(
                PixText(t(key), size: 11, color: m == mode ? ink : cream),
              ),
            ),
          ),
        ),
      if (shinyOption)
        Positioned(
          left: 760,
          top: y + 5,
          child: GestureDetector(
            key: ValueKey('ar_shiny_$tier'),
            onTap: () => _toggleShiny(tier),
            child: PixSwitch(on: _s.includeShinies.contains(tier)),
          ),
        ),
    ];
  }
}

/// Labels keep their natural size and only shrink if a font runs wider
/// than the frame.
Widget fitText(Widget child) => FittedBox(fit: BoxFit.scaleDown, child: child);

/// "Shiny copies will be released too…" with Cancel / Confirm.
class _ShinyConfirm extends StatelessWidget {
  const _ShinyConfirm({required this.t});
  final Strings t;

  @override
  Widget build(BuildContext context) => Material(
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
                  t('auto_release.include_shiny'),
                  size: 22,
                  color: const Color(0xFFFFF2B3),
                ),
              ),
            ),
            Positioned(
              left: 250,
              top: 160,
              width: 460,
              height: 160,
              child: Center(
                child: PixText(
                  t('auto_release.include_shiny_confirm'),
                  size: 15,
                  upper: false,
                  maxLines: 4,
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
                    key: const ValueKey('shiny_cancel'),
                    color: 'navy',
                    onTap: () => Navigator.of(context).pop(false),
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
                    key: const ValueKey('shiny_confirm'),
                    color: 'gold',
                    onTap: () => Navigator.of(context).pop(true),
                    child: PixText(t('common.confirm'), size: 15, color: ink),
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

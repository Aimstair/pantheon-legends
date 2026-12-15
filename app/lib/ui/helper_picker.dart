import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app.dart';
import '../core/boot.dart';
import '../preview/panels_preview.dart';
import '../state/game.dart';
import 'kit.dart';
import 'online_only.dart' show PixCross, showOfflineToast;
import 'portrait_tile.dart';
import 'result_modal.dart' show actRowLine;
import 'side_panel.dart';
import 'transitions.dart';

/// Opens the Helper picker (ui-spec §4 "Stage info modal → Helper picker
/// modal → battle", GDD §9.6, mockup 24) for Story act [chapter]-[act].
/// Returns true when the player starts the battle without a helper ("No
/// helper"), false or null when closed. Borrowing a helper is
/// server-owned (snapshots, Friendship Points), so Fight with a helper
/// picked shows the offline toast until the cloud is on.
Future<bool?> openHelperPicker(
  BuildContext context, {
  required int chapter,
  required int act,
}) => showKitDialog<bool>(
  context: context,
  builder: (_) => HelperPickerCard(chapter: chapter, act: act),
);

/// The 700 × 440 picker (positions from screens/src/24-helper.html): the
/// act strip with Recommended and your Power, Friends / Recommended tabs,
/// a 2 × 2 grid of helper cards (the unit at the roster card size, Q61;
/// used-today friends dimmed; the picked one lifted with a gold rim, Q64), the rules
/// line, the Friendship Points line, No helper and Fight.
class HelperPickerCard extends ConsumerStatefulWidget {
  const HelperPickerCard({super.key, required this.chapter, required this.act});

  final int chapter;
  final int act;

  @override
  ConsumerState<HelperPickerCard> createState() => _HelperPickerCardState();
}

class _HelperPickerCardState extends ConsumerState<HelperPickerCard> {
  late final GameModel g = ref.read(gameProvider);
  late final Strings t = ref.read(stringsProvider);
  late final PanelsPreview data = ref.read(panelsPreviewProvider);
  bool _friends = true;
  String? _picked;

  List<HelperCard> get _cards => data.helpers(friends: _friends);

  @override
  void initState() {
    super.initState();
    _picked = _firstFree();
  }

  String? _firstFree() =>
      _cards.where((c) => !c.usedToday).map((c) => c.id).firstOrNull;

  /// Units the picker widens by on each side with the Large-text step
  /// (20:9, ui-spec §9): the 16 px names ("Spartan Hoplite 45" is 157
  /// units) need a 180-wide column, so the card takes 30 of the spare
  /// width each side and each helper card grows by 30 (9-sliced frames).
  static const _stepWiden = 30.0;

  /// One helper card, [wx] units wider than the mockup's 326.
  Widget _card(HelperCard c, double x, double y, double h, double wx) {
    final on = c.id == _picked;
    return Positioned(
      key: ValueKey('helper.card.${c.id}'),
      left: x,
      top: y,
      width: 326 + wx,
      height: h,
      child: GestureDetector(
        onTap: c.usedToday ? null : () => setState(() => _picked = c.id),
        // Selected (Q64): lifted 2 units with the gold rim below.
        child: Transform.translate(
          offset: Offset(0, on ? -SelectGlow.lift : 0),
          child: Opacity(
            opacity: c.usedToday ? 0.5 : 1,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                // Selected: the lighter navy _on card with mockup 24's
                // `box-shadow: 0 0 0 2px g4, 0 0 10px 2px rgba(242,208,101,
                // .55)`: a g4 rim outside the card and a gold glow under it.
                // (Q60: the glow used to be painted over the card, tinting
                // it tan.)
                if (on)
                  Positioned(
                    left: -2,
                    top: -2,
                    right: -2,
                    bottom: -2,
                    child: IgnorePointer(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          border: Border.all(color: panelG4, width: 2),
                          boxShadow: const [
                            // CSS blur 10 = sigma 5 = Flutter blurRadius 7.8.
                            BoxShadow(
                              color: Color(0x8CF2D065),
                              blurRadius: 7.8,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                Positioned.fill(
                  child: Kit(
                    Kit.built(on ? 'hcard_326x84_on' : 'hcard_326x84'),
                  ),
                ),
                // The helper's unit at the roster card size (owner Q61).
                Positioned(
                  key: ValueKey('helper.portrait.${c.id}'),
                  left: 10,
                  top: (h - tileCardH) / 2,
                  child: PortraitTile(
                    tier: g.content.unitById[c.unitId]?.tier ?? 1,
                    art72: rosterTileArt(c.unitId),
                  ),
                ),
                Positioned(
                  left: 82,
                  top: 0,
                  width: 150 + wx,
                  height: h,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          panelText(
                            unitShortName(t, c.unitId),
                            size: 13,
                            color: cream,
                            outline: true,
                          ),
                          const SizedBox(width: 4),
                          NumText('${c.level}', size: 11, color: gold),
                        ],
                      ),
                      const SizedBox(height: 6),
                      panelText(c.owner, size: 9),
                    ],
                  ),
                ),
                Positioned(
                  left: 228 + wx,
                  top: (h - 44) / 2,
                  width: 86,
                  height: 44,
                  child: Center(
                    child: c.usedToday
                        ? panelText(
                            t('helper.used_today'),
                            size: 9,
                            color: panelN4,
                          )
                        : Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Kit(
                                'assets/icons/role_striker.png',
                                width: 16,
                                height: 16,
                              ),
                              const SizedBox(width: 5),
                              NumText(fmtNum(c.power), size: 12),
                            ],
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final stage = g.content.waves.acts
        .where((a) => a.chapter == widget.chapter && a.act == widget.act)
        .firstOrNull;
    final waves = stage?.waves ?? const [];
    final bossWave = waves
        .where(
          (w) => w.slots.any((s) => s.boss != null || (s.actBoss ?? false)),
        )
        .map((w) => w.wave)
        .firstOrNull;
    final d = waves.isEmpty ? 0.0 : (waves.last.d ?? 0).toDouble();
    final rp = g.power.recommended(widget.chapter, d);
    final power = g.squadPower();
    final cards = _cards;
    final picked = cards.where((c) => c.id == _picked).firstOrNull;
    return Material(
      type: MaterialType.transparency,
      // Q59 revised (owner 2026-12-15): the tall stage, so the card keeps
      // its full mockup size (700 × 440, title plate at 50) on every phone,
      // centred on the 1200-wide 20:9 grid; tablets centre it vertically.
      child: UiStage.tall(
        gridBuilder: (context, grid) {
          final ox = grid.sideInset.roundToDouble();
          final wx = grid.smallTextStep ? _stepWiden : 0.0;
          final oy = ((grid.height - UiStage.gridH) / 2)
              .clamp(0.0, double.infinity)
              .floorToDouble();
          return Stack(
            children: [
              Positioned(
                left: ox,
                top: oy,
                width: UiStage.gridW,
                height: UiStage.gridH,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                      key: const ValueKey('helper.card'),
                      left: 130 - wx,
                      top: 72.0,
                      child: Kit(
                        Kit.built('help_700x440'),
                        width: 700 + 2 * wx,
                        height: 440,
                      ),
                    ),
                    Positioned(
                      left: 330,
                      top: 50.0,
                      child: Framed(
                        image: Kit.built('ttl_300x46_3d6be0'),
                        width: 300,
                        height: 46,
                        child: PixText(
                          t('helper.title'),
                          size: 20,
                          color: panelG4,
                        ),
                      ),
                    ),
                    Positioned(
                      left: 766 + wx,
                      top: 120.0,
                      child: KitButton(
                        key: const ValueKey('helper.close'),
                        color: 'red',
                        width: 40,
                        height: 36,
                        onTap: () => Navigator.of(context).pop(false),
                        child: const PixCross(),
                      ),
                    ),
                    Positioned(
                      left: 150 - wx,
                      top: 116.0,
                      child: Kit(
                        Kit.built('hstage_604x44'),
                        width: 604 + 2 * wx,
                        height: 44,
                      ),
                    ),
                    Positioned(
                      left: 162 - wx,
                      top: 116.0,
                      width: 390,
                      height: 44,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          panelText(
                            actRowLine(t, widget.chapter, widget.act),
                            size: 12,
                            color: gold,
                            outline: true,
                          ),
                          const SizedBox(height: 5),
                          panelText(
                            [
                              t('modes.waves', {'n': waves.length}),
                              if (bossWave != null)
                                t('modes.boss_on', {'n': bossWave}),
                            ].join(' · '),
                            size: 9,
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      key: const ValueKey('helper.rp'),
                      left: 556 + wx,
                      top: 116.0,
                      width: 190,
                      height: 44,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          PixText(
                            t('modes.rp', {'rp': fmtNum(rp)}),
                            size: 9,
                            color: panelN5,
                          ),
                          const SizedBox(width: 8),
                          PixText(
                            t('modes.your_power', {'power': fmtNum(power)}),
                            size: 9,
                            color: power >= rp ? leaf3 : panelF2,
                          ),
                        ],
                      ),
                    ),
                    for (final (i, (friends, key)) in const [
                      (true, 'helper.tab.friends'),
                      (false, 'helper.tab.recommended'),
                    ].indexed)
                      Positioned(
                        left: 150 - wx + 164.0 * i,
                        top: 168.0,
                        child: PanelTab(
                          key: ValueKey('helper.tab.$i'),
                          label: t(key),
                          on: _friends == friends,
                          width: 160,
                          onTap: () => setState(() {
                            _friends = friends;
                            _picked = _firstFree();
                          }),
                        ),
                      ),
                    for (final (i, c) in cards.take(4).indexed)
                      _card(
                        c,
                        i.isEven ? 150 - wx : 484,
                        208.0 + 92 * (i ~/ 2),
                        84,
                        wx,
                      ),
                    Positioned(
                      key: const ValueKey('helper.rules'),
                      left: 150 - wx,
                      top: 394.0,
                      width: 660 + 2 * wx,
                      height: 20,
                      child: Center(
                        child: panelText(t('helper.rules'), size: 9),
                      ),
                    ),
                    Positioned(
                      key: const ValueKey('helper.fpline'),
                      left: 150 - wx,
                      top: 412.0,
                      width: 660 + 2 * wx,
                      height: 18,
                      child: Center(
                        child: panelText(
                          t('helper.fp', {'n': data.helperFp}),
                          size: 9,
                          color: leaf3,
                        ),
                      ),
                    ),
                    Positioned(
                      left: 296,
                      top: 438.0,
                      child: SizedBox(
                        width: 180,
                        height: 48,
                        child: Center(
                          child: KitButton.std(
                            key: const ValueKey('helper.none'),
                            color: 'navy',
                            onTap: () => Navigator.of(context).pop(true),
                            child: PixText(t('helper.none'), size: 15),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 484,
                      top: 438.0,
                      child: SizedBox(
                        width: 180,
                        height: 48,
                        child: Center(
                          child: KitButton.std(
                            key: const ValueKey('helper.fight'),
                            color: 'gold',
                            onTap: picked == null
                                ? () => Navigator.of(context).pop(true)
                                : () => showOfflineToast(context, t),
                            child: PixText(
                              t('modes.fight'),
                              size: 15,
                              color: ink,
                            ),
                          ),
                        ),
                      ),
                    ),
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

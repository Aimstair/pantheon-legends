import 'package:flutter/material.dart';

import '../audio/audio_service.dart';
import '../core/boot.dart';
import '../state/game.dart';
import 'kit.dart';
import 'reward_fly.dart';
import 'transitions.dart';

/// Offline rewards (ui-spec §6.15, mockup 12): "Welcome back!", the chest,
/// time away against the cap, five reward tiles and Claim / Claim 2x. The
/// 2x needs a rewarded ad (M8); until then it shows as unavailable.
/// Returns true when claimed.
Future<bool> showOfflineModal(
  BuildContext context, {
  required Strings t,
  required GameModel g,
  required OfflineChest chest,
}) async {
  AudioService.instance.ui.offlineRewardsOpen();
  final r = await showKitDialog<bool>(
    context: context,
    openSound: false,
    builder: (ctx) => OfflineCard(t: t, chest: chest),
  );
  if (r == true) g.claimOffline(chest);
  return r ?? false;
}

/// "6h 42m" from strings-free parts (numbers only; h/m come from the
/// mockup's unit letters, which strings.md writes inside `offline.away`).
String fmtAway(Duration d) {
  final h = d.inHours;
  final m = d.inMinutes % 60;
  return h > 0 ? '${h}h ${m}m' : '${m}m';
}

class OfflineCard extends StatelessWidget {
  const OfflineCard({super.key, required this.t, required this.chest});

  final Strings t;
  final OfflineChest chest;

  /// One reward tile; [x] is the item frame's left edge (mockup 12).
  Widget _tile(double x, String frame, String icon, int v, String label) =>
      // 96 wide (the 88 tile and 4 each side) so the stepped name (ui-spec
      // §9, 10 → 13 on wide phones) fits; still centred on the 56 frame.
      Positioned(
        left: x - 20,
        top: 262,
        width: 96,
        height: 76,
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            Positioned(
              top: 0,
              child: Kit(Kit.built('itf_A56_$frame'), width: 56, height: 56),
            ),
            Positioned(
              top: 7,
              child: RewardSource(
                icon: icon,
                child: Kit('assets/icons/$icon.png', width: 32, height: 32),
              ),
            ),
            Positioned(top: 37, child: NumText(fmtNum(v), size: 12)),
            Positioned(
              top: 60,
              left: 0,
              right: 0,
              height: 14,
              child: Center(
                child: PixText(
                  label,
                  size: 10,
                  upper: false,
                  color: const Color(0xFFB3ABC0),
                  outline: false,
                ),
              ),
            ),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    final capH = chest.capHours;
    final fill = (chest.away.inSeconds / 3600 / capH).clamp(0.0, 1.0);
    final cap = Duration(minutes: (capH * 60).round());
    return Material(
      type: MaterialType.transparency,
      child: ModalStage(
        tall: true,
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
                    t('offline.title'),
                    size: 22,
                    color: const Color(0xFFFFF2B3),
                  ),
                ),
              ),
              Positioned(
                left: 444,
                top: 126,
                child: Kit(Kit.built('btm_chest'), width: 72, height: 72),
              ),
              Positioned(
                left: 210,
                top: 200,
                width: 540,
                height: 18,
                child: Center(
                  child: PixText(
                    t('offline.away', {
                      'time': fmtAway(chest.away),
                      'cap': fmtAway(cap),
                    }),
                    size: 14,
                    color: gold,
                  ),
                ),
              ),
              Positioned(
                left: 330,
                top: 222,
                width: 300,
                height: 12,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: ink,
                    border: Border.all(color: const Color(0xFF9A6A1C)),
                  ),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: FractionallySizedBox(
                      widthFactor: fill,
                      heightFactor: 1,
                      child: const ColoredBox(color: gold),
                    ),
                  ),
                ),
              ),
              if (chest.offerings == 0)
                Positioned(
                  left: 210,
                  top: 238,
                  width: 540,
                  height: 14,
                  child: Center(
                    child: PixText(
                      t('offline.no_offerings_yet'),
                      size: 10,
                      upper: false,
                      color: const Color(0xFFB3ABC0),
                      outline: false,
                    ),
                  ),
                ),
              _tile(284, 'bronze', 'cur_gold', chest.gold, t('item.gold')),
              _tile(
                368,
                'bronze',
                'cur_xp_scroll',
                chest.xpScrolls,
                t('item.xp_scroll'),
              ),
              _tile(452, 'silver', 'cur_ore', chest.ore, t('item.ore')),
              _tile(
                536,
                'gold',
                'cur_offerings',
                chest.offerings,
                t('item.offerings'),
              ),
              _tile(
                620,
                'prism',
                'cur_eternal_dust',
                chest.dust,
                t('item.dust'),
              ),
              Positioned(
                left: 272,
                top: 356,
                child: SizedBox(
                  width: 200,
                  height: 52,
                  child: Center(
                    child: KitButton.std(
                      color: 'navy',
                      onTap: () {
                        // Icons fly to the counters as the modal closes (§8).
                        RewardFly.launch(context);
                        Navigator.of(context).pop(true);
                      },
                      child: PixText(t('offline.claim'), size: 15),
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
                      color: 'green',
                      wide: true,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          PixText(t('offline.claim_2x'), size: 15),
                          const SizedBox(height: 3),
                          PixText(
                            t('state.ad_unavailable'),
                            size: 9,
                            upper: false,
                          ),
                        ],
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

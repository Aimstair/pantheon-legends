import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app.dart';
import '../core/boot.dart';
import '../preview/panels_preview.dart';
import '../save/player_save.dart';
import '../state/game.dart';
import 'kit.dart';
import 'online_only.dart' show PixCross, showOfflineToast;
import 'settings_screen.dart';
import 'side_panel.dart';
import 'transitions.dart';

/// Opens the Profile modal (ui-spec §3.1, §6.17, mockup 22) from the
/// player medallion.
Future<void> openProfile(BuildContext context) =>
    showKitDialog<void>(context: context, builder: (_) => const ProfileCard());

/// The Summoner level's progress into the next level (0..1); 1 at the cap.
double summonerLevelProgress(GameModel g) {
  final lv = g.s.summonerLevel;
  if (lv >= g.content.economy.summonerLevel.cap) return 1;
  final need = g.rewards.summonerXpToNext(lv);
  return need <= 0 ? 0 : (g.s.summonerXp / need).clamp(0.0, 1.0);
}

/// The owned unit shown as the Support unit until the Social service picks
/// it (preview): the strongest unit.
OwnedUnit? previewSupportUnit(GameModel g) {
  OwnedUnit? best;
  var bestP = -1;
  for (final u in g.s.roster) {
    final p = g.unitPower(u);
    if (p > bestP) {
      best = u;
      bestP = p;
    }
  }
  return best;
}

/// The 560 × 356 profile card (positions from screens/src/22-profile.html):
/// identity column (avatar, Rename, level and XP bar), four stat tiles,
/// the player ID with Copy, the guest banner with Link account, and
/// Settings. Rename and Link account need the server: they show the
/// offline toast.
class ProfileCard extends ConsumerWidget {
  const ProfileCard({super.key});

  Widget _stat(
    double x,
    double y,
    String icon,
    String label,
    String value,
    String key,
  ) => Positioned(
    key: ValueKey('profile.stat.$key'),
    left: x,
    top: y,
    width: 164,
    height: 68,
    child: Stack(
      children: [
        Positioned.fill(child: Kit(Kit.built('pstat_164x68'))),
        Positioned(
          left: 8,
          top: 12,
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: ink,
              border: Border.all(color: panelG1, width: 2),
            ),
            alignment: Alignment.center,
            child: Kit('assets/icons/$icon.png', width: 32, height: 32),
          ),
        ),
        Positioned(
          left: 60,
          top: 0,
          width: 100,
          height: 68,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              panelText(label, size: 9),
              const SizedBox(height: 5),
              panelText(value, size: 12, color: gold, outline: true),
            ],
          ),
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final g = ref.read(gameProvider);
    final t = ref.read(stringsProvider);
    final data = ref.read(panelsPreviewProvider);
    final progress = summonerLevelProgress(g);
    final support = previewSupportUnit(g);
    final owned = {for (final u in g.s.roster) u.unitId}.length;
    void offline() => showOfflineToast(context, t);
    return Material(
      type: MaterialType.transparency,
      // Q59: the card keeps its mockup layout on the 960-wide grid and is
      // centred vertically (74..452 fits a 432-tall grid).
      child: UiStage.grid(
        gridBuilder: (context, grid) {
          return ListenableBuilder(
            listenable: g,
            builder: (context, _) => modalCanvas(grid, [
              Positioned(
                key: const ValueKey('profile.card'),
                left: 200,
                top: 96,
                child: Kit(Kit.built('prof_560x356'), width: 560, height: 356),
              ),
              Positioned(
                left: 330,
                top: 74,
                child: Framed(
                  image: Kit.built('ttl_300x46_3d6be0'),
                  width: 300,
                  height: 46,
                  child: PixText(t('profile.title'), size: 20, color: panelG4),
                ),
              ),
              Positioned(
                left: 724,
                top: 104,
                child: KitButton(
                  key: const ValueKey('profile.close'),
                  color: 'red',
                  width: 40,
                  height: 36,
                  onTap: () => Navigator.of(context).pop(),
                  child: const PixCross(),
                ),
              ),
              // Identity column: avatar glow, the 64 px medallion at 1:1
              // on the mockup's 88 px centre (rule 8).
              Positioned(
                left: 248,
                top: 126,
                child: Container(
                  width: 112,
                  height: 112,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [Color(0x59F2D065), Color(0x00F2D065)],
                      stops: [0, 0.7],
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 272,
                top: 146,
                child: Kit(Kit.built('med_player'), width: 64, height: 64),
              ),
              // The player's name has no source yet (handoff Q52).
              Positioned(
                left: 266,
                top: 254,
                child: KitButton(
                  key: const ValueKey('profile.rename'),
                  color: 'navy',
                  width: 76,
                  height: 26,
                  onTap: offline,
                  child: PixText(t('profile.rename'), size: 13, maxLines: 1),
                ),
              ),
              Positioned(
                left: 224,
                top: 290,
                width: 160,
                height: 16,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    PixText(
                      t('home.player.lv', {'level': g.s.summonerLevel}),
                      size: 12,
                      color: gold,
                    ),
                    const SizedBox(width: 5),
                    NumText(
                      '· ${(progress * 100).floor()}%',
                      size: 9,
                      color: panelN5,
                    ),
                  ],
                ),
              ),
              Positioned(
                left: 232,
                top: 310,
                child: PanelBar(
                  value: progress,
                  fill: panelAb2,
                  width: 144,
                  height: 8,
                ),
              ),
              _stat(
                400,
                128,
                'role_striker',
                t('squad.power'),
                fmtNum(g.squadPower()),
                'power',
              ),
              _stat(
                572,
                128,
                'ui_units', // the laurel (mockup 22)
                t('profile.story'),
                t('home.wave_place', {
                  'place': t('chapter.${g.s.chapter}.short'),
                  'act': g.s.act,
                }),
                'story',
              ),
              _stat(
                400,
                204,
                'ui_pass', // the crown (mockup 22)
                t('profile.collection'),
                t('profile.collection_value', {
                  'n': owned,
                  'total': g.content.units.units.length,
                }),
                'collection',
              ),
              _stat(
                572,
                204,
                'ui_social',
                t('profile.support'),
                support == null
                    ? ''
                    : '${unitShortName(t, support.unitId)} '
                          '${t('common.lv', {'level': support.level})}',
                'support',
              ),
              Positioned(
                left: 400,
                top: 284,
                child: Kit(Kit.built('pid_336x34'), width: 336, height: 34),
              ),
              Positioned(
                left: 412,
                top: 284,
                height: 34,
                child: Row(
                  children: [
                    PixText(t('profile.player_id'), size: 9, color: panelN5),
                    const SizedBox(width: 8),
                    NumText(data.playerId, size: 13),
                  ],
                ),
              ),
              Positioned(
                left: 664,
                top: 288,
                child: KitButton(
                  key: const ValueKey('profile.copy'),
                  color: 'navy',
                  width: 64,
                  height: 26,
                  onTap: () {
                    Clipboard.setData(ClipboardData(text: data.playerId));
                    showToast(context, t('common.copied'));
                  },
                  child: PixText(t('common.copy'), size: 13, maxLines: 1),
                ),
              ),
              if (data.guest) ...[
                Positioned(
                  left: 224,
                  top: 332,
                  child: Kit(Kit.built('plink_512x60'), width: 512, height: 60),
                ),
                Positioned(
                  left: 240,
                  top: 332,
                  width: 320,
                  height: 60,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      PixText(t('profile.guest'), size: 12, color: panelF3),
                      const SizedBox(height: 6),
                      panelText(t('profile.guest_sub'), size: 9),
                    ],
                  ),
                ),
                Positioned(
                  left: 572,
                  top: 340,
                  child: SizedBox(
                    width: 150,
                    height: 44,
                    child: Center(
                      child: KitButton.std(
                        key: const ValueKey('profile.link'),
                        color: 'green',
                        onTap: offline,
                        child: PixText(t('profile.link'), size: 15),
                      ),
                    ),
                  ),
                ),
              ],
              Positioned(
                left: 405,
                top: 401,
                child: SizedBox(
                  width: 150,
                  height: 44,
                  child: Center(
                    child: KitButton.std(
                      key: const ValueKey('profile.settings'),
                      color: 'navy',
                      onTap: () =>
                          Navigator.of(context)
                              .push(SlideUpRoute(const SettingsScreen())),
                      child: PixText(t('profile.settings'), size: 15),
                    ),
                  ),
                ),
              ),
            ]),
          );
        },
      ),
    );
  }
}

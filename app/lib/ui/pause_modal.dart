import 'package:flutter/material.dart';

import '../core/boot.dart';
import 'kit.dart';
import 'transitions.dart';

/// What the player chose in the Pause modal.
enum PauseChoice { resume, settings }

/// Pause modal (ui-spec §3.3: Resume, Retreat, Settings). The hook slice
/// has Settings and Close (resume); Retreat waits on handoff-check §3.
Future<PauseChoice> showPauseModal(
  BuildContext context, {
  required Strings t,
}) async {
  final r = await showKitDialog<PauseChoice>(
    context: context,
    builder: (ctx) => PauseCard(t: t),
  );
  return r ?? PauseChoice.resume;
}

class PauseCard extends StatelessWidget {
  const PauseCard({super.key, required this.t});

  final Strings t;

  @override
  Widget build(BuildContext context) => Material(
    type: MaterialType.transparency,
    child: ModalStage(
      builder: (context, _) {
        return Stack(
          children: [
            Positioned(
              left: 250,
              top: 160,
              child: Kit(Kit.built('upd_460x220'), width: 460, height: 220),
            ),
            Positioned(
              left: 330,
              top: 138,
              child: Framed(
                image: Kit.built('ttl_300x46_3d6be0'),
                width: 300,
                height: 46,
                child: PixText(t('home.paused'), size: 20),
              ),
            ),
            Positioned(
              left: 380,
              top: 222,
              child: SizedBox(
                width: 200,
                height: 48,
                child: Center(
                  child: KitButton.std(
                    key: const ValueKey('pause.settings'),
                    color: 'navy',
                    onTap: () =>
                        Navigator.of(context).pop(PauseChoice.settings),
                    child: PixText(t('settings.title'), size: 15),
                  ),
                ),
              ),
            ),
            Positioned(
              left: 380,
              top: 294,
              child: SizedBox(
                width: 200,
                height: 48,
                child: Center(
                  child: KitButton.std(
                    key: const ValueKey('pause.close'),
                    color: 'gold',
                    onTap: () => Navigator.of(context).pop(PauseChoice.resume),
                    child: PixText(t('common.close'), size: 15, color: ink),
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

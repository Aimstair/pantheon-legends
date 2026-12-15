import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/boot.dart';
import '../preview/login_preview.dart';
import 'login_screen.dart' show SystemCard;
import 'online_only.dart';
import 'transitions.dart';

/// Update required (ui-spec §6.1, mockup 30): covers the title screen when
/// the installed version is below `min_supported_version`. No close
/// button; Back exits the app ([onExit], default `SystemNavigator.pop`).
/// Update would start Play's immediate in-app update, which needs the
/// version service and Play integration (M6); until then it presses and
/// shows the offline toast. Never returns while shown.
Future<void> showUpdateRequired(
  BuildContext context, {
  required Strings t,
  String current = previewInstalledVersion,
  required String required,
  VoidCallback? onExit,
}) => showKitDialog<void>(
  context: context,
  builder: (ctx) => PopScope(
    canPop: false,
    onPopInvokedWithResult: (didPop, _) {
      if (!didPop) (onExit ?? SystemNavigator.pop)();
    },
    child: SystemCard(
      title: t('update.required.title'),
      body: t('update.required.body'),
      sub: t('update.required.versions', {
        'current': current,
        'required': required,
      }),
      buttons: [
        (
          key: 'update.go',
          color: 'gold',
          label: t('update.go'),
          onTap: () => showOfflineToast(ctx, t),
        ),
      ],
    ),
  ),
);

/// Update available (ui-spec §6.1, mockup 31): shown once per new version
/// after loading. Later closes it and returns false (the caller remembers
/// the version); Update would start Play's flexible update (M6), so it
/// shows the offline toast and keeps the modal open.
Future<bool> showUpdateAvailable(
  BuildContext context, {
  required Strings t,
  String current = previewInstalledVersion,
  String latest = previewLatestVersion,
}) async {
  final r = await showKitDialog<bool>(
    context: context,
    builder: (ctx) => SystemCard(
      title: t('update.available.title'),
      body: t('update.available.body'),
      sub: t('update.available.versions', {
        'current': current,
        'latest': latest,
      }),
      buttons: [
        (
          key: 'update.later',
          color: 'navy',
          label: t('update.later'),
          onTap: () => Navigator.of(ctx).pop(false),
        ),
        (
          key: 'update.go',
          color: 'gold',
          label: t('update.go'),
          onTap: () => showOfflineToast(ctx, t),
        ),
      ],
    ),
  );
  return r ?? false;
}

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// The owner's review switch: unlocks every Home HUD button and the debug
/// "Screens" list so every built screen can be opened on a phone.
///
/// - Release builds: off, unless built with `--dart-define=PREVIEW_ALL=true`
///   (then always on).
/// - Debug builds: available, off until switched on in the Screens list
///   (long-press Pause), so debug play still shows the real locked states.
///
/// Never ships on: the store build has no `PREVIEW_ALL` define and is not a
/// debug build, so [available] and [on] are both false there.
abstract final class PreviewAll {
  /// `--dart-define=PREVIEW_ALL=true`.
  static const flag = bool.fromEnvironment('PREVIEW_ALL');

  /// The debug-build toggle (ignored in release builds).
  static final ValueNotifier<bool> debugSwitch = ValueNotifier(false);

  /// Whether the Screens list can be opened at all.
  static bool get available => flag || kDebugMode;

  /// Whether every HUD button is unlocked.
  static bool get on => flag || (kDebugMode && debugSwitch.value);
}

/// One row of the debug Screens list.
typedef PreviewEntry = ({String label, Future<void> Function() open});

/// The debug-only "Screens" list (PREVIEW_ALL): every screen the build has,
/// including the ones with no Home entry in the docs (update modals,
/// account link, login rewards, Marketplace). Its text is plain English on
/// purpose: it never ships (see [PreviewAll]).
Future<void> showPreviewScreens(
  BuildContext context, {
  required List<PreviewEntry> entries,
}) async {
  if (!PreviewAll.available) return;
  final pick = await showDialog<PreviewEntry>(
    context: context,
    builder: (ctx) => Dialog(
      key: const ValueKey('preview.screens'),
      child: SizedBox(
        width: 360,
        child: ListView(
          shrinkWrap: true,
          children: [
            if (!PreviewAll.flag)
              ValueListenableBuilder<bool>(
                valueListenable: PreviewAll.debugSwitch,
                builder: (_, v, _) => SwitchListTile(
                  key: const ValueKey('preview.switch'),
                  title: const Text('Preview all (unlock every HUD button)'),
                  value: v,
                  onChanged: (on) => PreviewAll.debugSwitch.value = on,
                ),
              ),
            for (final e in entries)
              ListTile(
                key: ValueKey('preview.${e.label}'),
                dense: true,
                title: Text(e.label),
                onTap: () => Navigator.of(ctx).pop(e),
              ),
          ],
        ),
      ),
    ),
  );
  if (pick != null && context.mounted) await pick.open();
}

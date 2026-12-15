import 'dart:async';

import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The haptic moments of art/audio.md §7 (ui-spec §8).
enum HapticEvent {
  /// Tab, slider snap.
  selection,

  /// Ultimate tap (Mortal to Demigod).
  ultimate,

  /// Ultimate tap by a God or Primordial.
  ultimateRare,

  /// One Pantheon Chain link.
  chainLink,

  /// Pantheon Chain finisher.
  chainFinisher,

  /// Boss telegraph: two light pulses.
  bossTelegraph,

  /// Act clear, boss defeated.
  actClear,
  summonDemigod,
  summonGod,
  summonPrimordial,
  summonShiny,

  /// Level-up, evolution, Ascension.
  progress,

  /// Error, not enough currency.
  error,
}

/// The device call behind each event (art/audio.md §7).
enum HapticCall { selectionClick, light, medium, heavy, doubleLight }

/// Flutter `HapticFeedback` behind one global toggle, at most one every
/// 100 ms (art/audio.md §7). Tests swap [perform] for a recorder.
class Haptics {
  Haptics._();
  static final Haptics instance = Haptics._();

  static const kEnabled = 'haptics.on';

  /// Gap between two haptics (art/audio.md §7: at most one per 100 ms).
  static const minGap = Duration(milliseconds: 100);

  /// Pause between the two pulses of a boss telegraph.
  static const pulseGap = Duration(milliseconds: 120);

  bool enabled = true;

  /// Battle speed, for the "combat haptics off at 2x and 3x" rule.
  int battleSpeed = 1;

  /// Clock, swappable in tests.
  DateTime Function() now = DateTime.now;

  /// Runs one device call; tests replace it.
  void Function(HapticCall call) perform = _device;

  DateTime? _last;

  static HapticCall callFor(HapticEvent e) => switch (e) {
    HapticEvent.selection => HapticCall.selectionClick,
    HapticEvent.ultimate => HapticCall.light,
    HapticEvent.ultimateRare => HapticCall.medium,
    HapticEvent.chainLink => HapticCall.light,
    HapticEvent.chainFinisher => HapticCall.heavy,
    HapticEvent.bossTelegraph => HapticCall.doubleLight,
    HapticEvent.actClear => HapticCall.medium,
    HapticEvent.summonDemigod => HapticCall.light,
    HapticEvent.summonGod => HapticCall.heavy,
    HapticEvent.summonPrimordial => HapticCall.heavy,
    HapticEvent.summonShiny => HapticCall.selectionClick,
    HapticEvent.progress => HapticCall.medium,
    HapticEvent.error => HapticCall.light,
  };

  /// Combat events that go quiet at 2x and 3x (ultimates and boss
  /// telegraphs stay).
  static bool _isRoutineCombat(HapticEvent e) =>
      e == HapticEvent.chainLink ||
      e == HapticEvent.chainFinisher ||
      e == HapticEvent.actClear;

  /// Plays [e] if haptics are on and the 100 ms gap has passed. Returns
  /// whether it played.
  bool play(HapticEvent e) {
    if (!enabled) return false;
    if (battleSpeed > 1 && _isRoutineCombat(e)) return false;
    final t = now();
    if (_last != null && t.difference(_last!) < minGap) return false;
    _last = t;
    perform(callFor(e));
    return true;
  }

  Future<void> load() async {
    try {
      final p = await SharedPreferences.getInstance();
      enabled = p.getBool(kEnabled) ?? true;
    } catch (_) {}
  }

  Future<void> setEnabled(bool on) async {
    enabled = on;
    try {
      final p = await SharedPreferences.getInstance();
      await p.setBool(kEnabled, on);
    } catch (_) {}
  }

  /// Back to defaults (tests).
  void reset() {
    enabled = true;
    battleSpeed = 1;
    now = DateTime.now;
    perform = _device;
    _last = null;
  }

  static void _device(HapticCall c) {
    switch (c) {
      case HapticCall.selectionClick:
        unawaited(HapticFeedback.selectionClick());
      case HapticCall.light:
        unawaited(HapticFeedback.lightImpact());
      case HapticCall.medium:
        unawaited(HapticFeedback.mediumImpact());
      case HapticCall.heavy:
        unawaited(HapticFeedback.heavyImpact());
      case HapticCall.doubleLight:
        unawaited(HapticFeedback.lightImpact());
        Timer(pulseGap, () => unawaited(HapticFeedback.lightImpact()));
    }
  }
}

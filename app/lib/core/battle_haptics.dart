import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';

import 'haptics.dart';

/// Battle haptics (art/audio.md §7): which [HapticEvent]s a batch of sim
/// events asks for. [tierOf] gives a squad actor's unit tier (null for
/// enemies).
List<HapticEvent> battleHaptics(
  Content content,
  List<SimEvent> events,
  int? Function(ActorId) tierOf,
) {
  // God and Primordial ultimates hit harder (the God tier and above).
  final rareTier = content.gacha.pity.tier;
  final maxLinks = content.combat.constants.chain.maxLinks;
  final out = <HapticEvent>[];
  for (final e in events) {
    switch (e) {
      case UltCast(:final unit, :final manual) when manual:
        final tier = tierOf(unit) ?? 0;
        out.add(
          tier >= rareTier ? HapticEvent.ultimateRare : HapticEvent.ultimate,
        );
      case ChainEvent(:final n) when n >= 1:
        out.add(
          n >= maxLinks ? HapticEvent.chainFinisher : HapticEvent.chainLink,
        );
      case MechanicWarn():
        out.add(HapticEvent.bossTelegraph);
      case RunEnd(:final result) when result.outcome == RunOutcome.win:
        out.add(HapticEvent.actClear);
      default:
        break;
    }
  }
  return out;
}

/// Plays [battleHaptics] for [events] at [speed] (combat haptics are quiet
/// at 2x and 3x except ultimates and telegraphs).
void playBattleHaptics(
  Content content,
  List<SimEvent> events,
  int? Function(ActorId) tierOf, {
  required int speed,
}) {
  final h = Haptics.instance..battleSpeed = speed;
  for (final e in battleHaptics(content, events, tierOf)) {
    h.play(e);
  }
}

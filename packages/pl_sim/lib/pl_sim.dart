/// Deterministic combat engine (C2): pure Dart, headless, render-independent.
library;

export 'src/actor.dart' show Actor, ActorKind, Side;
export 'src/events.dart';
export 'src/rng.dart';
export 'src/sim.dart' show BattleSim, SimState;
export 'src/snapshot.dart';

import 'dart:io';

import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';

Content? _content;

String dataDir() {
  var d = Directory.current;
  for (var i = 0; i < 6; i++) {
    final p = Directory('${d.path}/planning/data');
    if (p.existsSync()) return p.path;
    d = d.parent;
  }
  throw StateError('planning/data not found');
}

Future<Content> content() async => _content ??= await Content.load(
  (f) => File('${dataDir()}/$f').readAsString(),
);

/// A plain snapshot with hand-set stats, so tests can check formulas exactly.
UnitSnapshot snap(
  String id, {
  int hp = 10000,
  int atk = 1000,
  int def = 0,
  double spd = 100,
  double crit = 0,
  double critDmg = 1.5,
  double energyGain = 1.0,
  double dodge = 0,
  String? blessing,
  double blessingScale = 1.0,
  Map<String, double> bonus = const {},
}) => UnitSnapshot(
  unitId: id,
  hp: hp,
  atk: atk,
  def: def,
  spd: spd,
  crit: crit,
  critDmg: critDmg,
  energyGain: energyGain,
  dodge: dodge,
  blessingId: blessing,
  blessingScale: blessingScale,
  bonus: bonus,
);

/// One wave with the given enemy slots at difficulty [d].
StageSpec oneWave(
  List<WaveSlot> slots, {
  double d = 0,
  int chapter = 1,
  StageRules rules = const StageRules(),
  int waves = 1,
}) => StageSpec(
  id: 'test',
  mode: StageMode.story,
  chapter: chapter,
  waves: [
    for (var i = 0; i < waves; i++) WaveDef(wave: i + 1, d: d, slots: slots),
  ],
  rules: rules,
);

WaveSlot enemy(
  String id, {
  String row = 'front',
  int pos = 1,
  bool elite = false,
  String? skill,
}) => WaveSlot(enemy: id, row: row, pos: pos, elite: elite, eliteSkill: skill);

WaveSlot boss(String id) => WaveSlot(boss: id, row: 'front', pos: 2);

BattleSim sim(
  Content c,
  Map<Slot, UnitSnapshot> units,
  StageSpec stage, {
  int seed = 1,
  bool auto = true,
  UnitSnapshot? helper,
  PetSnapshot? pet,
}) => BattleSim(
  content: c,
  squad: SquadSnapshot(units: units, helper: helper, pet: pet),
  stage: stage,
  seed: U64(0, seed),
  auto: auto,
);

/// Advances until [until] holds or [maxTicks] pass; returns all events.
List<SimEvent> runUntil(
  BattleSim s,
  bool Function(BattleSim) until, {
  int maxTicks = 20000,
}) {
  final out = <SimEvent>[];
  var n = 0;
  while (!until(s) && n++ < maxTicks && s.result == null) {
    out.addAll(s.advance(const Duration(milliseconds: 50)));
    if (s.state == SimState.wiped) break;
  }
  return out;
}

List<SimEvent> runAll(BattleSim s, {int maxTicks = 40000}) =>
    runUntil(s, (x) => x.result != null, maxTicks: maxTicks);

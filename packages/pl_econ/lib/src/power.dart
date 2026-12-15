// Power and Recommended Power, combat §12. Constants from combat.json and
// stages.json.
import 'dart:math' as math;

import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';

class PowerCalc {
  PowerCalc(this.content);
  final Content content;

  PowerConstants get _p => content.constants.power;

  /// Unit Power (combat §12.1) from final stats (synergies excluded).
  double unit(UnitSnapshot s) {
    final core = s.hp / _p.hpDiv + s.atk * _p.atkMult + s.def * _p.defMult;
    final levels = (s.ultLevel - 1) + (s.passiveLevel - 1);
    return core *
        (1 + s.crit * (s.critDmg - 1)) *
        (s.spd / 100) *
        math.sqrt(s.energyGain) *
        (1 + _p.skillLevelBonus * levels);
  }

  /// Squad Power (combat §12.2). [unitsNoSynergy] are the units' snapshots
  /// without synergy bonuses; [synergyAvg] is the active pantheon and
  /// Balanced Court percentage averaged over HP, ATK and DEF.
  double squad(
    List<UnitSnapshot> unitsNoSynergy, {
    double synergyAvg = 0,
    PetSnapshot? pet,
  }) {
    final sum = unitsNoSynergy.fold<double>(0, (a, u) => a + unit(u));
    var petFactor = 0.0;
    if (pet != null) {
      final r = content.pets.rules;
      petFactor =
          (_p.petFactorL1 +
              (_p.petFactorL60 - _p.petFactorL1) *
                  (pet.level - 1) /
                  math.max(1, r.levelMax - 1)) *
          (r.ascensionMult[pet.ascension] ?? 1.0) *
          (pet.shiny ? r.shinyMult : 1.0);
    }
    return sum * (1 + synergyAvg) * (1 + petFactor);
  }

  /// RP(D) = base_chapter × growth^D (combat §12.3, stages.json).
  double recommended(int chapter, double d) {
    final rp = content.stages.recommendedPower;
    final base = rp.perChapterBase[chapter] ?? rp.perChapterBase.values.first;
    return base * math.pow(rp.growth, d);
  }

  /// UI colour band (GDD §9.9): green ≥ 100%, yellow 80–99%, red below.
  String colour(double power, double rp) {
    final c = content.constants.powerColours;
    final r = power / rp;
    if (r >= c.greenAt) return 'green';
    if (r >= c.yellowAt) return 'yellow';
    return 'red';
  }
}

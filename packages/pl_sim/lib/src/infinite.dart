// Infinite wave generation, C2 §5 and stages.json `infinite` (C3 §4).
// Waves are made at wave start from the chapter's rules with the battle RNG,
// so a run is reproducible from its seed (C2 §6.1, §8).
import 'package:meta/meta.dart';
import 'package:pl_content/pl_content.dart';

import 'rng.dart';

/// Builds the waves of one chapter's Infinite (GDD §9.3).
@immutable
class InfiniteGen {
  InfiniteGen(this.content, this.chapter)
    : rules = content.stages.infinite,
      ch =
          content.stages.infinite.perChapter[chapter] ??
          (throw ArgumentError('no Infinite for chapter $chapter'));

  final Content content;
  final int chapter;
  final InfiniteRules rules;
  final InfiniteChapter ch;

  /// D of wave [n] (1-based): `d_start + d_per_wave × (n − 1)`.
  double d(int n) => ch.dStart.toDouble() + ch.dPerWave * (n - 1);

  /// Every `boss_every`-th wave is a boss wave.
  bool isBossWave(int n) => n % ch.bossEvery == 0;

  /// Boss HP multiplier on boss waves (`boss_wave.boss_hp_mult`).
  double get bossHpMult => rules.bossWave.bossHpMult;

  /// Enemy count of a regular wave, from the `wave_size` ranges
  /// (`"1-19"`, `"20-99"`, `"100+"`).
  int size(int n) {
    for (final e in rules.waveSize.entries) {
      final k = e.key;
      if (k.endsWith('+')) {
        if (n >= int.parse(k.substring(0, k.length - 1))) return e.value;
        continue;
      }
      final parts = k.split('-');
      final lo = int.parse(parts[0]);
      final hi = int.parse(parts[1]);
      if (n >= lo && n <= hi) return e.value;
    }
    throw StateError('no Infinite wave size for wave $n');
  }

  /// Whether wave [n] may roll an Elite (`elite_chance.from_wave`).
  bool eliteEligible(int n) =>
      !isBossWave(n) && n >= rules.eliteChance.fromWave;

  /// Wave [n] (1-based). Rolls, in this order, on [rng]: the Elite chance
  /// (eligible waves only), then the Elite skill, then the boss (pools of
  /// more than one). Regular enemies cycle through the chapter's list
  /// (GAP: the docs name no composition rule; see the modes report) and take
  /// their archetype's preferred row (C2 §4.1 placement).
  WaveDef wave(int n, Rng rng) {
    final slots = <_Slot>[];
    if (isBossWave(n)) {
      final pool = ch.bossPool;
      final boss = pool.length == 1
          ? pool.first
          : pool[rng.nextInt(pool.length)];
      slots.add(_Slot(boss: boss));
      for (var i = 0; i < rules.bossWave.adds; i++) {
        slots.add(_Slot(enemy: _enemyFor(n, i)));
      }
    } else {
      final count = size(n);
      for (var i = 0; i < count; i++) {
        slots.add(_Slot(enemy: _enemyFor(n, i)));
      }
      if (eliteEligible(n) && rng.nextDouble() < rules.eliteChance.chance) {
        final skills = content.enemies.eliteSkills.keys.toList();
        slots.first
          ..elite = true
          ..eliteSkill = skills[rng.nextInt(skills.length)];
      }
    }
    return WaveDef(wave: n, d: d(n), slots: _place(slots));
  }

  String _enemyFor(int n, int i) {
    final list = ch.enemies;
    return list[(n - 1 + i) % list.length];
  }

  /// Bosses take front pos 2; others their preferred row in lane order
  /// top (1), bottom (3), middle (2), overflowing to the other row.
  List<WaveSlot> _place(List<_Slot> slots) {
    final taken = {'front': <int>{}, 'back': <int>{}};
    const order = [1, 3, 2];
    final out = <WaveSlot>[];
    for (final s in slots) {
      if (s.boss != null) {
        taken['front']!.add(2);
        out.add(WaveSlot(boss: s.boss, row: 'front', pos: 2));
      }
    }
    for (final s in slots) {
      if (s.boss != null) continue;
      final def = content.enemyById[s.enemy]!;
      final pref = content.enemies.archetypes[def.archetype]!.row;
      final rows = pref == 'back' ? ['back', 'front'] : ['front', 'back'];
      var placed = false;
      for (final row in rows) {
        final free = order.where((p) => !taken[row]!.contains(p));
        if (free.isEmpty) continue;
        final p = free.first;
        taken[row]!.add(p);
        out.add(
          WaveSlot(
            enemy: s.enemy,
            row: row,
            pos: p,
            elite: s.elite ? true : null,
            eliteSkill: s.eliteSkill,
          ),
        );
        placed = true;
        break;
      }
      if (!placed) throw StateError('more than 6 enemies in wave');
    }
    return out;
  }
}

class _Slot {
  _Slot({this.enemy, this.boss});
  final String? enemy;
  final String? boss;
  bool elite = false;
  String? eliteSkill;
}

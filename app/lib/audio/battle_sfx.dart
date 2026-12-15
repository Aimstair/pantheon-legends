import 'dart:math' as math;

import 'package:pl_sim/pl_sim.dart';

import '../battle/battle_runner.dart';
import 'audio_data.dart';
import 'music_manager.dart';
import 'sfx_manager.dart';

/// What the battle sound mapping needs to know about an actor.
class SfxActor {
  const SfxActor({
    required this.side,
    required this.kind,
    this.defId = '',
    this.element,
    this.pantheon,
    this.tier = 0,
    this.basicVfx,
    this.archetype,
    this.ultSkillId,
  });

  final Side side;
  final ActorKind kind;
  final String defId;

  /// flame · tide · storm · divine · abyss (null = physical).
  final String? element;

  /// greek · norse · egyptian · mesopotamian (units only).
  final String? pantheon;

  /// GDD tier 1 Mortal … 5 Primordial (units only).
  final int tier;

  /// The basic attack's vfx pack (units) — picks the weapon sound.
  final String? basicVfx;

  /// Enemy archetype (grunt, brute, skirmisher, ranged).
  final String? archetype;

  /// Ultimate skill id (`zeus.ult`), for its signature layer.
  final String? ultSkillId;
}

typedef SfxActorLookup = SfxActor? Function(String actorId);

/// Weapon families of art/audio.md §4 "Combat: weapons": the sound when an
/// attack starts (null = none) and when it lands.
enum Weapon {
  blade('atk_blade_swing', 'atk_blade_hit'),
  blunt('atk_blunt_swing', 'atk_blunt_hit'),
  spear(null, 'atk_spear_thrust'),
  unarmed(null, 'atk_unarmed_hit'),
  bow('atk_bow_release', 'atk_arrow_hit'),
  bolt('atk_bolt_launch', 'atk_bolt_hit'),
  thrown('atk_thrown_launch', 'atk_thrown_hit'),
  spell('atk_spell_launch', 'atk_spell_hit');

  const Weapon(this.start, this.hit);
  final String? start;
  final String hit;

  bool get ranged => index >= Weapon.bow.index;
}

/// Unit basic-attack vfx pack → weapon family. OPEN QUESTION: no doc maps
/// units to weapon sounds; this follows the triggers in audio.md §4 ("club/
/// hammer", "claw / bite / punch", "dagger / chakram / page", "orb / magic
/// projectile") and each unit's basic-attack art. Unknown packs fall back to
/// melee → unarmed, `proj_*` → spell.
const unitWeaponByVfx = <String, Weapon>{
  'melee_hoplite': Weapon.spear,
  'melee_athena': Weapon.spear,
  'melee_valkyrie': Weapon.spear,
  'melee_heracles': Weapon.blunt,
  'melee_thor': Weapon.blunt,
  'melee_marduk': Weapon.blunt,
  'melee_gilgamesh': Weapon.blade,
  'melee_perseus': Weapon.blade,
  'melee_shieldmaiden': Weapon.blade,
  'melee_sigurd': Weapon.blade,
  'melee_enkidu': Weapon.unarmed,
  'melee_sphinx': Weapon.unarmed,
  'melee_apep': Weapon.unarmed,
  'fx_ymir_roar': Weapon.unarmed,
  'proj_arrow': Weapon.bow,
  'proj_medjay_captain': Weapon.bow,
  'proj_medjay_sun': Weapon.bow,
  'proj_zeus_bolt': Weapon.bolt,
  'proj_loki_dagger': Weapon.thrown,
  'proj_ra_chakram': Weapon.thrown,
  'proj_setne_page': Weapon.thrown,
  'proj_anubis_claw': Weapon.spell,
  'proj_high_priestess': Weapon.spell,
  'proj_ishtar_star': Weapon.spell,
  'proj_kronos_sand': Weapon.spell,
  'proj_oracle_orb': Weapon.spell,
  'proj_priestess_drop': Weapon.spell,
  'proj_tiamat_serpent': Weapon.spell,
  'proj_volva_rune': Weapon.spell,
};

/// Ranged enemies shoot their element's generic projectile (vfx-list §3):
/// the star arrow sounds like a bow, the bolt like a thunderbolt, orbs and
/// fireballs like magic. Melee enemies, bosses and minions: claw/bite.
const enemyRangedWeaponByElement = <String, Weapon>{
  'flame': Weapon.spell,
  'tide': Weapon.spell,
  'abyss': Weapon.spell,
  'storm': Weapon.bolt,
  'divine': Weapon.bow,
};

Weapon weaponOf(SfxActor a) {
  switch (a.kind) {
    case ActorKind.unit:
    case ActorKind.helper:
      final v = a.basicVfx;
      if (v == null) return Weapon.unarmed;
      return unitWeaponByVfx[v] ??
          (v.startsWith('proj_') ? Weapon.spell : Weapon.unarmed);
    case ActorKind.enemy:
      if (a.archetype == 'ranged') {
        return enemyRangedWeaponByElement[a.element] ?? Weapon.spell;
      }
      return Weapon.unarmed;
    case ActorKind.boss:
    case ActorKind.minion:
      return Weapon.unarmed;
  }
}

const _elements = {'flame', 'tide', 'storm', 'divine', 'abyss'};

/// Pantheon → ultimate layer (§5 Layering).
const pantheonLayer = {
  'greek': 'layer_greek',
  'norse': 'layer_norse',
  'egyptian': 'layer_egypt',
  'mesopotamian': 'layer_meso',
};

/// Sim status → status sound (§4 "Status effects").
const statusSound = {
  'burn': 'st_burn',
  'freeze': 'st_freeze',
  'stun': 'st_stun',
  'poison': 'st_poison',
  'petrify': 'st_stone',
  'silence': 'st_silence',
  'slow': 'st_slow',
  'mark': 'st_mark',
  'taunt': 'st_taunt',
};

/// Music moments the battle triggers.
enum BattleMusicCue {
  bossWave,
  bossDefeated,
  win,
  defeat,
  friezeGod,
  friezePrimordial,
  chainFinisher,
  ultFreeze,
}

/// One planned sound.
class PlannedSfx {
  const PlannedSfx(this.id, {this.delayMs = 0});
  final String id;

  /// Real-time delay (hit-stop, projectile flight).
  final double delayMs;

  @override
  bool operator ==(Object other) =>
      other is PlannedSfx && other.id == id && other.delayMs == delayMs;

  @override
  int get hashCode => Object.hash(id, delayMs);

  @override
  String toString() => delayMs == 0 ? id : '$id@${delayMs.round()}ms';
}

/// What a batch of events should sound like.
class BattleSoundPlan {
  final List<PlannedSfx> sfx = [];
  final List<BattleMusicCue> music = [];

  /// Ids only, in order (handy for tests).
  List<String> get ids => [for (final s in sfx) s.id];
}

/// Turns the battle's event stream (C2 §7) into sounds and music cues per
/// art/audio.md §4–§5. Call [onEvents] with the same list the runner gives
/// its `onEvents` callback; it never touches the battle.
class BattleSfx {
  BattleSfx({
    required this.lookup,
    required this._skills,
    SfxManager? Function()? sfx,
    MusicManager? Function()? music,
    this.hitStopMs,
    this.petElement,
    int Function()? speed,
    this.finalWave,
    this.raid = false,
  }) : _sfx = sfx ?? (() => null),
       _music = music ?? (() => null),
       _speed = speed ?? (() => 1);

  /// Wires a [BattleRunner]: actor data from its content, its battle speed,
  /// and the hit-stop it applies to ultimates (combat §3.5).
  factory BattleSfx.forRunner(
    BattleRunner runner, {
    required SkillSoundMap Function() skills,
    SfxManager? Function()? sfx,
    MusicManager? Function()? music,
  }) {
    final content = runner.content;
    SfxActor? lookup(String id) {
      final a = runner.actor(id);
      if (a == null) return null;
      switch (a.kind) {
        case ActorKind.unit:
        case ActorKind.helper:
          final d = content.unitById[a.defId];
          return SfxActor(
            side: a.side,
            kind: a.kind,
            defId: a.defId,
            element: d?.element,
            pantheon: d?.pantheon,
            tier: d?.tier ?? 0,
            basicVfx: d?.skills.basic.vfx,
            ultSkillId: d?.skills.ultimate.id,
          );
        case ActorKind.enemy:
          final d = content.enemyById[a.defId];
          return SfxActor(
            side: a.side,
            kind: a.kind,
            defId: a.defId,
            element: d?.element,
            archetype: d?.archetype,
          );
        case ActorKind.boss:
          final d = content.bossById[a.defId];
          return SfxActor(
            side: a.side,
            kind: a.kind,
            defId: a.defId,
            element: d?.element,
          );
        case ActorKind.minion:
          return SfxActor(side: a.side, kind: a.kind, defId: a.defId);
      }
    }

    // The runner hands over an UltCast right as its pause starts (Q63:
    // every ultimate), so the pause left is the whole pause; the skill's
    // sounds wait for it, as its hits do.
    double hitStop(int tier, bool manual, int chainLink) => runner.hitStopMs;

    final stage = runner.stage;
    return BattleSfx(
      lookup: lookup,
      skills: skills,
      sfx: sfx,
      music: music,
      hitStopMs: hitStop,
      petElement: (id) => content.petById[id]?.element,
      speed: () => runner.speed,
      finalWave: stage.endless != null || stage.waves.isEmpty
          ? null
          : stage.waves.length,
      raid: stage.mode == StageMode.raid,
    );
  }

  final SfxActorLookup lookup;
  final SkillSoundMap Function() _skills;

  /// The skill → signature map (read when sounds are planned).
  SkillSoundMap get skills => _skills();
  final SfxManager? Function() _sfx;
  final MusicManager? Function() _music;

  /// Real-time hit-stop of an ultimate, in ms (0 = no freeze).
  final double Function(int tier, bool manual, int chainLink)? hitStopMs;
  final String? Function(String petId)? petElement;
  final int Function() _speed;

  /// The stage's last wave (null for Infinite).
  final int? finalWave;
  final bool raid;

  /// Feed the runner's events here (same shape as `BattleRunner.onEvents`).
  void onEvents(List<SimEvent> events) {
    final sfx = _sfx();
    final music = _music();
    if (sfx == null && music == null) return;
    final plan = this.plan(events);
    if (sfx != null) {
      sfx.battleSpeed = _speed();
      for (final s in plan.sfx) {
        sfx.play(
          s.id,
          battle: true,
          delay: Duration(microseconds: (s.delayMs * 1000).round()),
        );
      }
    }
    for (final m in plan.music) {
      switch (m) {
        case BattleMusicCue.ultFreeze:
          sfx?.duckUlt();
          music?.ultFreeze();
        case BattleMusicCue.bossWave:
          music?.enterBoss();
        case BattleMusicCue.bossDefeated:
          music?.exitBoss();
        case BattleMusicCue.win:
          music?.resultSting(win: true);
        case BattleMusicCue.defeat:
          music?.resultSting(win: false);
        case BattleMusicCue.friezeGod:
          music?.playSting(MusicIds.stingFriezeGod);
        case BattleMusicCue.friezePrimordial:
          music?.playSting(MusicIds.stingFriezePrimordial);
        case BattleMusicCue.chainFinisher:
          music?.playSting(MusicIds.stingChainFinisher);
      }
    }
  }

  /// A panel or modal opened over the running battle (§5 Ducking).
  void setOverlayOpen(bool open) => _sfx()?.setOverlayDuck(open);

  /// Plans the sounds for a batch of events without playing anything.
  BattleSoundPlan plan(List<SimEvent> events) {
    final p = BattleSoundPlan();
    final kinds = _hitKinds(events);
    final flightMs = ShowTiming.flightMs / math.max(1, _speed());
    for (final (i, e) in events.indexed) {
      switch (e) {
        case WaveStart(:final wave, :final enemies):
          final boss = enemies.any((x) => x.boss);
          final elite = enemies.any((x) => x.elite);
          if (wave == 1) {
            p.sfx.add(PlannedSfx(raid ? 'raid_start' : 'stage_start_horn'));
          }
          if (boss) p.sfx.add(const PlannedSfx('boss_intro_roar'));
          // Boss theme: any boss, or the Elite of a Story act's last wave
          // (§3 story_boss_theme). Raids keep their own theme.
          if (!raid && (boss || (elite && wave == finalWave))) {
            p.music.add(BattleMusicCue.bossWave);
          }
        case Attack(:final actor, :final kind, :final skillId):
          _attack(p, actor, kind, skillId);
        case Hit():
          _hit(p, e, kinds[i], flightMs);
        case Heal(:final amount):
          if (amount > 0) p.sfx.add(const PlannedSfx('st_heal'));
        case ShieldGained():
          p.sfx.add(const PlannedSfx('st_shield_up'));
        case StatusApplied(:final status):
          final id = statusSound[status];
          if (id != null) p.sfx.add(PlannedSfx(id));
        case UltCast():
          _ult(p, e);
        case ChainEvent(:final n):
          if (n >= 1) p.sfx.add(PlannedSfx('chain_link_${math.min(n, 6)}'));
          if (n == 4) {
            p.sfx.add(const PlannedSfx('chain_finisher_hit'));
            p.music.add(BattleMusicCue.chainFinisher);
          }
        case MechanicWarn():
          p.sfx
            ..add(const PlannedSfx('boss_telegraph_warn'))
            ..add(const PlannedSfx('boss_telegraph_charge'));
        case MechanicFire(:final boss, :final mechanicId):
          final b = lookup(boss);
          final layers = b == null
              ? null
              : skills.bosses['${b.defId}.$mechanicId'];
          for (final id in layers ?? const <String>[]) {
            p.sfx.add(PlannedSfx(id));
          }
        case Death(:final unit):
          final a = lookup(unit);
          if (a == null) break;
          if (a.kind == ActorKind.boss) {
            p.sfx.add(const PlannedSfx('boss_defeat'));
            p.music.add(BattleMusicCue.bossDefeated);
          } else if (a.side == Side.enemy) {
            p.sfx.add(const PlannedSfx('enemy_pop'));
          } else if (a.kind == ActorKind.unit || a.kind == ActorKind.helper) {
            p.sfx.add(const PlannedSfx('ally_down'));
          }
        case Revive():
          p.sfx.add(const PlannedSfx('revive'));
        case WaveEnd(:final wave, :final result):
          if (result == WaveResult.win && wave != finalWave) {
            p.sfx.add(const PlannedSfx('wave_clear'));
          }
        case RunEnd(:final result):
          if (raid && result.outcome == RunOutcome.timeout) {
            p.sfx.add(const PlannedSfx('raid_end'));
          }
          if (result.outcome == RunOutcome.win ||
              (raid && result.outcome == RunOutcome.timeout)) {
            p.music.add(BattleMusicCue.win);
          } else if (result.outcome != RunOutcome.abandoned) {
            p.music.add(BattleMusicCue.defeat);
          }
        default:
          break;
      }
    }
    return p;
  }

  /// Hits come before the Attack that caused them (C2 §7 emit order), and
  /// boss mechanics emit MechanicFire then their hits with no Attack. Tags
  /// each Hit index with its attack kind (null = proc or unknown).
  Map<int, (AttackKind?, String?)> _hitKinds(List<SimEvent> events) {
    final out = <int, (AttackKind?, String?)>{};
    final later = <String, AttackKind>{};
    for (var i = events.length - 1; i >= 0; i--) {
      final e = events[i];
      if (e is Attack) later[e.actor] = e.kind;
      if (e is Hit) out[i] = (later[e.source], null);
    }
    final mech = <String, String>{};
    for (var i = 0; i < events.length; i++) {
      final e = events[i];
      if (e is MechanicFire) mech[e.boss] = e.mechanicId;
      if (e is Attack) mech.remove(e.actor);
      if (e is Hit) {
        final m = mech[e.source];
        if (m != null) out[i] = (AttackKind.mechanic, m);
      }
    }
    return out;
  }

  void _attack(BattleSoundPlan p, String actor, AttackKind kind, String skill) {
    switch (kind) {
      case AttackKind.basic:
        final a = lookup(actor);
        if (a == null) return;
        final start = weaponOf(a).start;
        if (start != null) p.sfx.add(PlannedSfx(start));
      case AttackKind.pet:
        // pet_skill + element, then the pet's signature (§5.2).
        final petId = skill.split('.').first;
        p.sfx.add(const PlannedSfx('pet_skill'));
        final el = petElement?.call(petId);
        if (el != null && _elements.contains(el)) {
          p.sfx.add(PlannedSfx('elem_${el}_hit'));
        }
        for (final id in skills.pets[petId] ?? const <String>[]) {
          p.sfx.add(PlannedSfx(id));
        }
      case AttackKind.proc:
        final layers = skill.startsWith('elite.')
            ? skills.elites[skill.substring(6)]
            : skills.passives[skill];
        for (final id in layers ?? const <String>[]) {
          p.sfx.add(PlannedSfx(id));
        }
      case AttackKind.ult:
      case AttackKind.mechanic:
        // Ultimates sound on UltCast; mechanics on MechanicFire.
        break;
    }
  }

  void _hit(
    BattleSoundPlan p,
    Hit h,
    (AttackKind?, String?)? kind,
    double flightMs,
  ) {
    if (h.dot) return; // DoT ticks are silent (damage numbers are, §5).
    if (h.dodged) {
      p.sfx.add(const PlannedSfx('dodge_whiff'));
      return;
    }
    final k = kind?.$1;
    final src = lookup(h.source);
    if (k == AttackKind.mechanic) {
      // The boss's heavy attack lands, unless the move has its own
      // signature layer, which replaces the generic slam (§5.2).
      final mech = kind?.$2;
      final sig = src == null ? null : skills.bosses['${src.defId}.$mech'];
      if (sig == null) p.sfx.add(const PlannedSfx('boss_heavy_impact'));
      if (h.crit) p.sfx.add(const PlannedSfx('hit_crit'));
      return;
    }
    if (k == AttackKind.basic && src != null) {
      final w = weaponOf(src);
      final delay = w.ranged ? flightMs : 0.0;
      if (h.amount == 0 && h.shieldAbsorbed > 0) {
        p.sfx.add(PlannedSfx('hit_shield', delayMs: delay));
      } else {
        p.sfx.add(PlannedSfx(w.hit, delayMs: delay));
        final el = src.element;
        if (el != null && _elements.contains(el)) {
          p.sfx.add(PlannedSfx('elem_${el}_hit', delayMs: delay));
        }
      }
      if (h.crit) p.sfx.add(PlannedSfx('hit_crit', delayMs: delay));
    } else if (h.crit) {
      p.sfx.add(const PlannedSfx('hit_crit'));
    }
    if (h.shieldAbsorbed > 0 && h.amount > 0) {
      p.sfx.add(const PlannedSfx('st_shield_break'));
    }
  }

  void _ult(BattleSoundPlan p, UltCast e) {
    final a = lookup(e.unit);
    if (a == null) return;
    final stop = hitStopMs?.call(a.tier, e.manual, e.chainLink) ?? 0;
    // §5 Layering: ult_activate on the tap, ult_freeze_swell on the freeze,
    // then element ult + pantheon layer (+ signature) on release.
    if (e.manual) p.sfx.add(const PlannedSfx('ult_activate'));
    if (stop > 0) {
      p.sfx.add(const PlannedSfx('ult_freeze_swell'));
      p.music.add(BattleMusicCue.ultFreeze);
    }
    if (a.tier >= 4) {
      // Living Frieze banner (GDD §4.8) and its sting (§5 Layering).
      p.sfx.add(const PlannedSfx('ult_banner_whoosh'));
      p.music.add(
        a.tier >= 5
            ? BattleMusicCue.friezePrimordial
            : BattleMusicCue.friezeGod,
      );
    }
    final el = a.element;
    if (el != null && _elements.contains(el)) {
      p.sfx.add(PlannedSfx('ult_$el', delayMs: stop));
    }
    final layer = pantheonLayer[a.pantheon];
    if (layer != null) p.sfx.add(PlannedSfx(layer, delayMs: stop));
    for (final id in skills.ultimates[a.ultSkillId] ?? const <String>[]) {
      p.sfx.add(PlannedSfx(id, delayMs: stop));
    }
  }
}

/// Every sound id the battle mapping can name outside the skill map (for the
/// manifest test).
Set<String> battleSfxIds() => {
  for (final w in Weapon.values) ...[?w.start, w.hit],
  for (final e in _elements) ...['elem_${e}_hit', 'ult_$e'],
  ...pantheonLayer.values,
  ...statusSound.values,
  for (var n = 1; n <= 6; n++) 'chain_link_$n',
  'stage_start_horn',
  'raid_start',
  'raid_end',
  'boss_intro_roar',
  'st_heal',
  'st_shield_up',
  'st_shield_break',
  'chain_finisher_hit',
  'boss_telegraph_warn',
  'boss_telegraph_charge',
  'boss_defeat',
  'boss_heavy_impact',
  'enemy_pop',
  'ally_down',
  'revive',
  'wave_clear',
  'dodge_whiff',
  'hit_shield',
  'hit_crit',
  'ult_activate',
  'ult_freeze_swell',
  'ult_banner_whoosh',
  'pet_skill',
};

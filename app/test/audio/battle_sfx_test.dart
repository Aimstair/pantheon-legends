import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/audio/audio_backend.dart';
import 'package:pantheon_legends/audio/battle_sfx.dart';
import 'package:pantheon_legends/audio/fake_audio_backend.dart';
import 'package:pantheon_legends/audio/music_manager.dart';
import 'package:pantheon_legends/audio/sfx_manager.dart';
import 'package:pantheon_legends/battle/battle_runner.dart';
import 'package:pl_sim/pl_sim.dart';

import 'helpers.dart';

const _actors = <String, SfxActor>{
  // Sigurd-like blade, storm.
  'p0': SfxActor(
    side: Side.player,
    kind: ActorKind.unit,
    defId: 'sigurd',
    element: 'storm',
    pantheon: 'norse',
    tier: 3,
    basicVfx: 'melee_sigurd',
    ultSkillId: 'sigurd.ult',
  ),
  // Medjay-like archer, divine.
  'p1': SfxActor(
    side: Side.player,
    kind: ActorKind.unit,
    defId: 'medjay',
    element: 'divine',
    pantheon: 'egyptian',
    tier: 1,
    basicVfx: 'proj_arrow',
    ultSkillId: 'medjay.ult',
  ),
  // Zeus, God tier.
  'p2': SfxActor(
    side: Side.player,
    kind: ActorKind.unit,
    defId: 'zeus',
    element: 'storm',
    pantheon: 'greek',
    tier: 4,
    basicVfx: 'proj_zeus_bolt',
    ultSkillId: 'zeus.ult',
  ),
  // Kronos, Primordial.
  'p3': SfxActor(
    side: Side.player,
    kind: ActorKind.unit,
    defId: 'kronos',
    element: 'abyss',
    pantheon: 'greek',
    tier: 5,
    basicVfx: 'proj_kronos_sand',
    ultSkillId: 'kronos.ult',
  ),
  'e0': SfxActor(
    side: Side.enemy,
    kind: ActorKind.enemy,
    defId: 'minotaur',
    element: 'storm',
    archetype: 'grunt',
  ),
  'e1': SfxActor(
    side: Side.enemy,
    kind: ActorKind.enemy,
    defId: 'harpy',
    element: 'flame',
    archetype: 'ranged',
  ),
  'e5': SfxActor(
    side: Side.enemy,
    kind: ActorKind.boss,
    defId: 'medusa',
    element: 'abyss',
  ),
  'e4': SfxActor(
    side: Side.enemy,
    kind: ActorKind.boss,
    defId: 'humbaba',
    element: 'divine',
  ),
  'm': SfxActor(side: Side.player, kind: ActorKind.minion),
};

void main() {
  final skills = realSkillMap();

  BattleSfx make({
    int speed = 1,
    int? finalWave = 15,
    bool raid = false,
    SfxManager? sfx,
    MusicManager? music,
  }) => BattleSfx(
    lookup: (id) => _actors[id],
    skills: () => skills,
    sfx: () => sfx,
    music: () => music,
    // Manual tap: 400 ms by tier 4+, 250 ms below; chained 100 ms; auto 0.
    hitStopMs: (tier, manual, chain) => !manual
        ? 0
        : chain >= 2
        ? 100 / speed
        : (tier >= 4 ? 400 : 250) / speed,
    petElement: (id) => id == 'scarab' ? 'flame' : null,
    speed: () => speed,
    finalWave: finalWave,
    raid: raid,
  );

  List<String> ids(List<SimEvent> ev, {BattleSfx? b}) =>
      (b ?? make()).plan(ev).ids;

  group('basic attacks (§4 weapons, §5 layering)', () {
    test('blade: swing on attack, hit + element sweetener on landing', () {
      // Hits are emitted before the Attack that caused them.
      expect(
        ids([
          const Hit(1, 'p0', 'e0', 120),
          const Attack(1, 'p0', ['e0'], 'sigurd.basic', AttackKind.basic),
        ]),
        ['atk_blade_hit', 'elem_storm_hit', 'atk_blade_swing'],
      );
    });

    test('crits layer hit_crit; damage numbers are otherwise silent', () {
      expect(
        ids([
          const Hit(1, 'p0', 'e0', 300, crit: true),
          const Attack(1, 'p0', ['e0'], 'sigurd.basic', AttackKind.basic),
        ]),
        ['atk_blade_hit', 'elem_storm_hit', 'hit_crit', 'atk_blade_swing'],
      );
    });

    test('a dodge plays only the whiff', () {
      expect(
        ids([
          const Hit(1, 'p0', 'e0', 0, dodged: true),
          const Attack(1, 'p0', ['e0'], 'sigurd.basic', AttackKind.basic),
        ]),
        ['dodge_whiff', 'atk_blade_swing'],
      );
    });

    test(
      'ranged: release now, the arrow lands after the projectile flight',
      () {
        final p = make(speed: 2).plan([
          const Hit(1, 'p1', 'e0', 50),
          const Attack(1, 'p1', ['e0'], 'medjay.basic', AttackKind.basic),
        ]);
        final flight = ShowTiming.flightMs / 2;
        expect(p.sfx, [
          PlannedSfx('atk_arrow_hit', delayMs: flight),
          PlannedSfx('elem_divine_hit', delayMs: flight),
          const PlannedSfx('atk_bow_release'),
        ]);
      },
    );

    test('enemies: melee claw/bite, ranged by element', () {
      expect(
        ids([
          const Hit(1, 'e0', 'p0', 50),
          const Attack(1, 'e0', ['p0'], 'minotaur.basic', AttackKind.basic),
        ]),
        ['atk_unarmed_hit', 'elem_storm_hit'],
      );
      expect(
        ids([
          const Hit(1, 'e1', 'p0', 50),
          const Attack(1, 'e1', ['p0'], 'harpy.basic', AttackKind.basic),
        ]),
        ['atk_spell_hit', 'elem_flame_hit', 'atk_spell_launch'],
      );
    });

    test('a hit fully absorbed by a shield; a shield that breaks', () {
      expect(
        ids([
          const Hit(1, 'e0', 'p0', 0, shieldAbsorbed: 40),
          const Attack(1, 'e0', ['p0'], 'minotaur.basic', AttackKind.basic),
        ]),
        ['hit_shield'],
      );
      expect(
        ids([
          const Hit(1, 'e0', 'p0', 10, shieldAbsorbed: 40),
          const Attack(1, 'e0', ['p0'], 'minotaur.basic', AttackKind.basic),
        ]),
        ['atk_unarmed_hit', 'elem_storm_hit', 'st_shield_break'],
      );
    });

    test('damage over time ticks are silent', () {
      expect(ids([const Hit(1, 'p0', 'e0', 10, dot: true)]), isEmpty);
    });
  });

  group('ultimates (§5 layering)', () {
    test('manual God ult: tap, freeze, banner + frieze sting, then element '
        'ult + pantheon layer + signature on release', () {
      final p = make().plan([
        const UltCast(1, 'p2', true, 1),
        const Hit(1, 'p2', 'e0', 900),
        const Attack(1, 'p2', ['e0'], 'zeus.ult', AttackKind.ult),
      ]);
      expect(p.sfx, [
        const PlannedSfx('ult_activate'),
        const PlannedSfx('ult_freeze_swell'),
        const PlannedSfx('ult_banner_whoosh'),
        const PlannedSfx('ult_storm', delayMs: 400),
        const PlannedSfx('layer_greek', delayMs: 400),
        const PlannedSfx('sig_aegis_thunder', delayMs: 400),
      ]);
      expect(p.music, [BattleMusicCue.ultFreeze, BattleMusicCue.friezeGod]);
    });

    test('Primordial ult uses the Primordial frieze sting', () {
      final p = make().plan([const UltCast(1, 'p3', true, 1)]);
      expect(p.music, contains(BattleMusicCue.friezePrimordial));
      expect(p.ids, contains('sig_scythe_ages'));
      expect(p.ids, contains('ult_abyss'));
    });

    test('auto ult: no tap sound, no freeze, releases at once', () {
      final p = make().plan([const UltCast(1, 'p0', false, 1)]);
      expect(p.sfx, [
        const PlannedSfx('ult_storm'),
        const PlannedSfx('layer_norse'),
        const PlannedSfx('sig_gram_slash'),
      ]);
      expect(p.music, isEmpty);
    });

    test('ult hits do not add weapon sounds, but crits still sound', () {
      final p = make().plan([
        const UltCast(1, 'p0', false, 1),
        const Hit(1, 'p0', 'e0', 900, crit: true),
        const Attack(1, 'p0', ['e0'], 'sigurd.ult', AttackKind.ult),
      ]);
      expect(p.ids.where((i) => i.startsWith('atk_')), isEmpty);
      expect(p.ids, contains('hit_crit'));
    });
  });

  test('Pantheon Chain: link n plays chain_link_n; the 4th adds the '
      'finisher hit and sting', () {
    for (var n = 1; n <= 3; n++) {
      final p = make().plan([ChainEvent(1, n)]);
      expect(p.ids, ['chain_link_$n']);
      expect(p.music, isEmpty);
    }
    final p = make().plan([const ChainEvent(1, 4)]);
    expect(p.ids, ['chain_link_4', 'chain_finisher_hit']);
    expect(p.music, [BattleMusicCue.chainFinisher]);
  });

  test('statuses, shields and heals', () {
    expect(
      ids([
        const StatusApplied(1, 'e0', 'burn', 60),
        const StatusApplied(1, 'e0', 'freeze', 60),
        const StatusApplied(1, 'e0', 'stun', 60),
        const StatusApplied(1, 'e0', 'poison', 60),
        const StatusApplied(1, 'e0', 'petrify', 60),
        const StatusApplied(1, 'e0', 'silence', 60),
        const StatusApplied(1, 'e0', 'slow', 60),
        const StatusApplied(1, 'e0', 'mark', 60),
        const StatusApplied(1, 'e0', 'taunt', 60),
        const StatusApplied(1, 'e0', 'atk_up', 60),
        const ShieldGained(1, 'p0', 100),
        const Heal(1, 'p0', 'p0', 50),
        const Heal(1, 'p0', 'p0', 0),
      ]),
      [
        'st_burn',
        'st_freeze',
        'st_stun',
        'st_poison',
        'st_stone',
        'st_silence',
        'st_slow',
        'st_mark',
        'st_taunt',
        'st_shield_up',
        'st_heal',
      ],
    );
  });

  group('bosses (§4 bosses, §5.2 signature layers)', () {
    test('telegraph: warn + charge', () {
      expect(ids([const MechanicWarn(1, 'e5', 'stone_gaze', null, 2)]), [
        'boss_telegraph_warn',
        'boss_telegraph_charge',
      ]);
    });

    test('a mapped move plays its signature, replacing the generic slam', () {
      expect(
        ids([
          const MechanicFire(1, 'e5', 'stone_gaze'),
          const Hit(1, 'e5', 'p0', 200),
        ]),
        ['sig_boss_medusa_gaze'],
      );
    });

    test('an unmapped move lands as boss_heavy_impact', () {
      expect(
        ids([
          const MechanicFire(1, 'e4', 'radiance_regrow'),
          const Hit(1, 'e4', 'p0', 200),
        ]),
        ['boss_heavy_impact'],
      );
    });

    test('boss wave: roar + boss music; boss defeat returns the music', () {
      final p = make().plan([
        const WaveStart(1, 5, [SpawnedEnemy('e5', 'medusa', false, true, 900)]),
      ]);
      expect(p.ids, ['boss_intro_roar']);
      expect(p.music, [BattleMusicCue.bossWave]);
      final d = make().plan([const Death(2, 'e5')]);
      expect(d.ids, ['boss_defeat']);
      expect(d.music, [BattleMusicCue.bossDefeated]);
    });

    test('the Elite of a Story act\'s last wave gets the boss theme', () {
      final elite = [const SpawnedEnemy('e0', 'minotaur', true, false, 90)];
      expect(make().plan([WaveStart(1, 15, elite)]).music, [
        BattleMusicCue.bossWave,
      ]);
      expect(make().plan([WaveStart(1, 7, elite)]).music, isEmpty);
    });

    test('raids keep their theme and open with raid_start', () {
      final p = make(raid: true, finalWave: 1).plan([
        const WaveStart(1, 1, [
          SpawnedEnemy('e5', 'typhon', false, true, 9000),
        ]),
      ]);
      expect(p.ids, ['raid_start', 'boss_intro_roar']);
      expect(p.music, isEmpty);
    });
  });

  test('stage start horn on wave 1; wave_clear except on the last wave', () {
    expect(ids([const WaveStart(1, 1, [])]), ['stage_start_horn']);
    expect(ids([const WaveStart(1, 2, [])]), isEmpty);
    expect(ids([const WaveEnd(1, 3, WaveResult.win)]), ['wave_clear']);
    expect(ids([const WaveEnd(1, 15, WaveResult.win)]), isEmpty);
    expect(ids([const WaveEnd(1, 3, WaveResult.wipe)]), isEmpty);
  });

  test('deaths and revives', () {
    expect(ids([const Death(1, 'e0')]), ['enemy_pop']);
    expect(ids([const Death(1, 'p0')]), ['ally_down']);
    expect(ids([const Death(1, 'm')]), isEmpty);
    expect(ids([const Revive(1, 'p0')]), ['revive']);
  });

  RunResult result(RunOutcome o) => RunResult(
    outcome: o,
    wavesCleared: 1,
    ticks: 1,
    damageByUnit: const {},
    kills: const {},
    revivesUsed: 0,
  );

  test('run end: act clear or defeat sting; raid timer end', () {
    expect(make().plan([RunEnd(1, result(RunOutcome.win))]).music, [
      BattleMusicCue.win,
    ]);
    expect(make().plan([RunEnd(1, result(RunOutcome.wipe))]).music, [
      BattleMusicCue.defeat,
    ]);
    expect(
      make().plan([RunEnd(1, result(RunOutcome.abandoned))]).music,
      isEmpty,
    );
    final raid = make(raid: true).plan([RunEnd(1, result(RunOutcome.timeout))]);
    expect(raid.ids, ['raid_end']);
    expect(raid.music, [BattleMusicCue.win]);
  });

  test('pet skill: pet_skill + element + the pet signature', () {
    expect(
      ids([
        const Attack(1, 'pet', ['e0'], 'scarab.active', AttackKind.pet),
      ]),
      ['pet_skill', 'elem_flame_hit', 'sig_pet_scarab'],
    );
  });

  test('visible passives and Elite moves play their mapped layer', () {
    expect(
      ids([
        const Attack(1, 'p0', ['e0'], 'thor.mjolnir', AttackKind.proc),
      ]),
      ['sig_hammer_return'],
    );
    expect(
      ids([
        const Attack(1, 'e0', ['p0'], 'elite.venom', AttackKind.proc),
      ]),
      ['sig_elite_venom'],
    );
    expect(
      ids([
        const Attack(1, 'p0', ['e0'], 'burn', AttackKind.proc),
      ]),
      isEmpty,
    );
  });

  test(
    'onEvents plays through the sound manager and ducks on the freeze',
    () async {
      final clock = ManualClock();
      final backend = FakeAudioBackend();
      final sfx = SfxManager(
        backend: backend,
        manifest: realManifest(),
        random: math.Random(1),
        nowMs: clock.nowMs,
        schedule: clock.schedule,
      );
      await sfx.preload();
      final b = make(speed: 2, sfx: sfx);
      b.onEvents([const UltCast(1, 'p2', true, 1)]);
      expect(sfx.battleSpeed, 2);
      expect(sfx.ultDucked, isTrue);
      final now = backend.playedAssets.map((a) => a.split('/').last).toList();
      expect(now, [
        'ult_activate.ogg',
        'ult_freeze_swell.ogg',
        'ult_banner_whoosh.ogg',
      ]);
      clock.advance(200); // 400 ms hit-stop at 2x
      final later = backend.playedAssets.map((a) => a.split('/').last).toList();
      expect(later.sublist(3), [
        'ult_storm.ogg',
        'layer_greek.ogg',
        'sig_aegis_thunder.ogg',
      ]);
      expect(backend.started.every((v) => v.speed == 1), isTrue);
      b.setOverlayOpen(true);
      expect(sfx.overlayDucked, isTrue);
    },
  );

  test('onEvents with audio not started is a no-op', () {
    expect(() => make().onEvents([const Death(1, 'e0')]), returnsNormally);
  });

  test('every unit basic-attack vfx in units.json has a weapon sound', () {
    final units =
        (jsonDecode(File('assets/data/units.json').readAsStringSync())
                as Map<String, dynamic>)['units']
            as List<dynamic>;
    final missing = <String>{};
    for (final u in units.cast<Map<String, dynamic>>()) {
      final basic =
          (u['skills'] as Map<String, dynamic>)['basic']
              as Map<String, dynamic>;
      final v = basic['vfx'] as String?;
      if (v != null && !unitWeaponByVfx.containsKey(v)) missing.add(v);
    }
    expect(missing, isEmpty);
  });

  test('dbToGain sanity', () {
    expect(dbToGain(0), 1);
    expect(dbToGain(-120), 0);
    expect(dbToGain(-6), closeTo(0.501, 0.001));
  });
}

import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/audio/fake_audio_backend.dart';
import 'package:pantheon_legends/audio/music_manager.dart';
import 'package:pantheon_legends/audio/sfx_manager.dart';
import 'package:pantheon_legends/audio/summon_cues.dart';
import 'package:pantheon_legends/audio/ui_sounds.dart';

import 'helpers.dart';

void main() {
  late ManualClock clock;
  late FakeAudioBackend backend;
  late SfxManager sfx;
  late MusicManager music;
  late UiSounds ui;

  setUp(() async {
    clock = ManualClock();
    backend = FakeAudioBackend();
    sfx = SfxManager(
      backend: backend,
      manifest: realManifest(),
      random: math.Random(3),
      nowMs: clock.nowMs,
      schedule: clock.schedule,
    );
    await sfx.preload();
    music = MusicManager(
      backend: backend,
      catalog: realCatalog(),
      schedule: clock.schedule,
    );
    ui = UiSounds(sfx: () => sfx, music: () => music, schedule: clock.schedule);
  });

  List<String> names() => [
    for (final a in backend.playedAssets) a.split('/').last,
  ];

  test('calls before audio starts do nothing (and never throw)', () {
    final idle = UiSounds(sfx: () => null, music: () => null);
    expect(() {
      idle
        ..tap()
        ..rewardClaim(big: true)
        ..levelUp()
        ..summonCard(SummonTier.god)
        ..realmUnlock();
    }, returnsNormally);
  });

  test('buttons, reward claims and level up', () {
    ui
      ..tap()
      ..rewardClaim()
      ..rewardClaim(big: true)
      ..levelUp()
      ..blessingLand(9)
      ..toggle(false);
    expect(names(), [
      'ui_tap.ogg',
      'reward_small.ogg',
      'reward_big.ogg',
      'level_up.ogg',
      'blessing_land_5.ogg',
      'ui_toggle_off.ogg',
    ]);
  });

  test('hold-to-confirm stops on release', () {
    ui.confirmHoldStart();
    ui.confirmHoldEnd();
    expect(backend.started.single.stopped, isTrue);
  });

  test(
    'Mortal / Hero: card settle + tier stinger; altar ducks 12 dB',
    () async {
      ui.summonCard(SummonTier.hero);
      await flush();
      expect(names().length, 2);
      expect(names().first, startsWith('summon_card_settle'));
      expect(names().last, 'summon_hero.ogg');
      expect(music.duckDb, -12);
    },
  );

  test('Demigod: summon_build_1 + summon_demigod; shiny layers', () async {
    ui.summonCard(SummonTier.demigod, shiny: true);
    await flush();
    expect(
      names(),
      containsAll([
        'summon_build_1.ogg',
        'summon_demigod.ogg',
        'summon_shiny.ogg',
        'summon_shiny_sparkle.ogg',
      ]),
    );
  });

  test('one by one: the next card fades the previous stinger', () async {
    ui.summonCard(SummonTier.mortal);
    await flush();
    ui.summonCard(SummonTier.hero);
    await flush();
    final mortal = backend.started.firstWhere(
      (v) => v.asset.endsWith('summon_mortal.ogg'),
    );
    expect(mortal.fadeOutTime, const Duration(milliseconds: 150));
  });

  test('God cutscene follows the cue sheet', () async {
    ui.playCutscene(primordial: false);
    expect(music.duckDb, -120);
    // At 0 s: summon_invoke + cs_rune_circle.
    expect(names(), ['summon_invoke.ogg', 'cs_rune_circle.ogg']);
    clock.advance(4850);
    await flush();
    expect(names(), contains('summon_god.ogg'));
    expect(
      names()
          .where((n) => n == 'atk_bolt_hit.ogg' || n.startsWith('atk_bolt_hit'))
          .length,
      2,
    );
    clock.advance(3000);
    await flush();
    expect(names().where((n) => n.startsWith('ui_text_tick')).length, 4);
    expect(names().where((n) => n.startsWith('chain_link_')).length, 4);
  });

  test(
    'Primordial cutscene cuts "cut after" sounds with a 0.08 s fade',
    () async {
      ui.playCutscene(primordial: true);
      clock.advance(1500);
      final gears = backend.started.firstWhere(
        (v) => v.asset.endsWith('cs_gears_grind.ogg'),
      );
      expect(gears.stopped, isFalse);
      clock.advance(1000);
      expect(gears.fadeOutTime, const Duration(milliseconds: 80));
    },
  );

  test('Summon Skip: only the rarest cutscene, then the summary', () async {
    ui.summonSkipped(SummonTier.primordial);
    clock.advance(12000);
    await flush();
    expect(names(), contains('summon_primordial.ogg'));
    // The summary is the last effect (stingers load async in this fake).
    final effects = [
      for (final v in backend.started)
        if (v.asset.contains('/sfx/')) v.asset.split('/').last,
    ];
    expect(effects.last, 'summon_batch_summary.ogg');
    expect(names(), isNot(contains('summon_mortal.ogg')));
  });

  group('cutsceneSheet', () {
    test('Zeus sample: 4 letter ticks, 4 star notes, storm sounds', () {
      final s = cutsceneSheet(primordial: false);
      expect(s.where((c) => c.id == 'ui_text_tick').map((c) => c.atS), [
        6.0,
        6.1,
        6.2,
        6.3,
      ]);
      expect(s.where((c) => c.id.startsWith('chain_link_')).map((c) => c.atS), [
        6.5,
        6.6,
        6.7,
        6.8,
      ]);
      expect(s.map((c) => c.id), contains('ult_storm'));
      expect(s.firstWhere((c) => c.id == 'summon_god').atS, 4.85);
      expect(s.firstWhere((c) => c.id == 'bed_in').atS, 7.0);
    });

    test('Kronos sample: 6 ticks and 5 notes', () {
      final s = cutsceneSheet(primordial: true);
      expect(s.where((c) => c.id == 'ui_text_tick').length, 6);
      expect(s.where((c) => c.id.startsWith('chain_link_')).map((c) => c.id), [
        'chain_link_1',
        'chain_link_2',
        'chain_link_3',
        'chain_link_4',
        'chain_link_5',
      ]);
      expect(s.firstWhere((c) => c.id == 'summon_primordial').atS, 3.40);
      expect(s.where((c) => c.cutAfterS != null).length, 4);
    });

    test('name length, stars and element follow the unit', () {
      final s = cutsceneSheet(
        primordial: false,
        element: 'tide',
        nameLength: 6,
        stars: 3,
      );
      expect(s.where((c) => c.id == 'ui_text_tick').length, 6);
      expect(s.where((c) => c.id.startsWith('chain_link_')).length, 3);
      expect(s.map((c) => c.id), containsAll(['ult_tide', 'elem_tide_hit']));
      expect(s.map((c) => c.id), isNot(contains('ult_storm')));
    });

    test('shiny adds summon_shiny on the reveal and the sparkle after', () {
      final s = cutsceneSheet(primordial: false, shiny: true);
      expect(s.firstWhere((c) => c.id == 'summon_shiny').atS, 4.85);
      expect(s.firstWhere((c) => c.id == 'summon_shiny_sparkle').atS, 4.95);
    });

    test('the sheet is in time order', () {
      for (final p in [true, false]) {
        final s = cutsceneSheet(primordial: p, shiny: true);
        for (var i = 1; i < s.length; i++) {
          expect(s[i].atS, greaterThanOrEqualTo(s[i - 1].atS));
        }
      }
    });
  });
}

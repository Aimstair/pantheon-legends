import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/audio/audio_backend.dart';
import 'package:pantheon_legends/audio/audio_data.dart';
import 'package:pantheon_legends/audio/audio_rules.dart';
import 'package:pantheon_legends/audio/fake_audio_backend.dart';
import 'package:pantheon_legends/audio/music_manager.dart';

import 'helpers.dart';

String asset(String id) => 'assets/audio/music/$id.ogg';

void main() {
  late ManualClock clock;
  late FakeAudioBackend backend;
  late MusicManager m;
  final catalog = realCatalog();

  setUp(() {
    clock = ManualClock();
    backend = FakeAudioBackend();
    m = MusicManager(
      backend: backend,
      catalog: catalog,
      schedule: clock.schedule,
    );
  });

  FakeVoice voiceOf(String id) =>
      backend.started.lastWhere((v) => v.asset == asset(id));

  group('selectMusic (audio.md §3 "Plays")', () {
    test('title, realms, summon, raids, comics', () {
      expect(selectMusic(const TitleMusic()), 'main_theme');
      expect(selectMusic(const RealmMusic(1)), 'othrys_battle_loop');
      expect(selectMusic(const RealmMusic(2)), 'ginnungagap_battle_loop');
      expect(selectMusic(const RealmMusic(3)), 'amduat_battle_loop');
      expect(selectMusic(const RealmMusic(4)), 'apsu_battle_loop');
      expect(selectMusic(const SummonMusic()), 'summon_altar');
      expect(selectMusic(const RaidMusic('typhon')), 'raid_etna_typhon');
      expect(selectMusic(const RaidMusic('bull_heaven')), 'raid_uruk_bull');
      expect(selectMusic(const ComicMusic('comic_tale')), 'comic_tale');
      expect(selectMusic(const ComicMusic('comic_dread')), 'comic_dread');
      expect(selectMusic(const ComicMusic('summon_god')), isNull);
      expect(selectMusic(const NoMusic()), isNull);
    });

    test('a pack that is not ready plays Othrys in its place', () {
      bool ready(String id) => !MusicIds.notInInstallPack.contains(id);
      expect(
        selectMusic(const RealmMusic(3), available: ready),
        'othrys_battle_loop',
      );
      expect(
        selectMusic(const RaidMusic('typhon'), available: ready),
        'othrys_battle_loop',
      );
      expect(selectMusic(const RealmMusic(9)), 'othrys_battle_loop');
    });
  });

  test('loop points come from the cue JSON (frames / sample rate)', () {
    final c = catalog['othrys_battle_loop']!;
    expect(c.loop, isTrue);
    expect(c.loopStartFrame, 497152);
    expect(c.loopEndFrame, 4135516);
    expect(c.loopStart.inMicroseconds, (497152 / 44100 * 1e6).round());
    expect(catalog['sting_defeat']!.loop, isFalse);
  });

  test('every loop cue has loop_start before loop_end', () {
    for (final c in catalog.cues.values.where((c) => c.loop)) {
      expect(c.loopStartFrame, greaterThan(0), reason: c.id);
      expect(c.loopEndFrame, greaterThan(c.loopStartFrame), reason: c.id);
      expect(
        c.loopEndFrame / c.sampleRate,
        lessThanOrEqualTo(c.seconds + 0.05),
        reason: c.id,
      );
    }
  });

  test('a loop plays from 0, looping back to loop_start', () async {
    await m.play(const RealmMusic(1));
    final v = voiceOf('othrys_battle_loop');
    expect(v.loop, isTrue);
    expect(v.loopStart, catalog['othrys_battle_loop']!.loopStart);
    expect(v.seekedTo, isNull);
    expect(v.volume, closeTo(AudioRules.defaultMusicVolume, 1e-9));
    expect(backend.loaded, contains(asset('othrys_battle_loop')));
  });

  test('the title theme plays once', () async {
    await m.play(const TitleMusic());
    expect(voiceOf('main_theme').loop, isFalse);
  });

  test('switching modes crossfades over 0.8 s', () async {
    await m.play(const RealmMusic(1));
    await m.play(const SummonMusic());
    final old = voiceOf('othrys_battle_loop');
    final now = voiceOf('summon_altar');
    expect(old.fadeOutTime, const Duration(milliseconds: 800));
    expect(now.fades.single.$2, const Duration(milliseconds: 800));
    expect(now.fades.single.$1, closeTo(AudioRules.defaultMusicVolume, 1e-9));
  });

  test('comic panels crossfade over 0.6 s when the cue changes', () async {
    await m.play(const ComicMusic('comic_tale'));
    await m.play(const ComicMusic('comic_tale'));
    expect(backend.started.length, 1); // same cue: keeps playing
    await m.play(const ComicMusic('comic_dread'));
    expect(
      voiceOf('comic_tale').fadeOutTime,
      const Duration(milliseconds: 600),
    );
  });

  test('boss wave: sting, loop ducks to silence over 0.5 s, then the boss '
      'theme from 0; after: 1.0 s back to the realm loop_start', () async {
    await m.play(const RealmMusic(1));
    await m.enterBoss();
    await flush();
    final realm = voiceOf('othrys_battle_loop');
    expect(realm.fades.last, (0.0, const Duration(milliseconds: 500)));
    expect(backend.playedAssets, contains(asset('sting_boss_appears')));
    expect(backend.playedAssets, isNot(contains(asset('story_boss_theme'))));

    final stingMs = (catalog['sting_boss_appears']!.seconds * 1000).round();
    clock.advance(stingMs);
    await flush();
    final boss = voiceOf('story_boss_theme');
    expect(boss.seekedTo, isNull);
    expect(boss.loop, isTrue);
    expect(m.current, 'story_boss_theme');
    expect(m.duckDb, 0);

    await m.exitBoss();
    final back = voiceOf('othrys_battle_loop');
    expect(identical(back, realm), isFalse);
    expect(back.seekedTo, catalog['othrys_battle_loop']!.loopStart);
    expect(boss.fadeOutTime, const Duration(milliseconds: 1000));
  });

  test('result screens duck the loop 10 dB, then return over 1 s', () async {
    await m.play(const RealmMusic(1));
    await m.resultSting(win: true);
    final loop = voiceOf('othrys_battle_loop');
    final ducked = AudioRules.defaultMusicVolume * dbToGain(-10);
    expect(loop.volume, closeTo(ducked, 1e-9));
    expect(backend.playedAssets, contains(asset('sting_act_clear')));
    clock.advance((catalog['sting_act_clear']!.seconds * 1000).round());
    expect(loop.fades.last.$2, const Duration(milliseconds: 1000));
    expect(loop.volume, closeTo(AudioRules.defaultMusicVolume, 1e-9));

    await m.resultSting(win: false);
    expect(backend.playedAssets, contains(asset('sting_defeat')));
  });

  test(
    'summon reveal ducks the altar 12 dB; God/Primordial to silence',
    () async {
      await m.play(const SummonMusic());
      final altar = voiceOf('summon_altar');
      m.summonRevealDuck(SummonTier.hero);
      expect(
        altar.volume,
        closeTo(AudioRules.defaultMusicVolume * dbToGain(-12), 1e-9),
      );
      m.summonRevealEnd();
      expect(altar.volume, closeTo(AudioRules.defaultMusicVolume, 1e-9));
      m.summonRevealDuck(SummonTier.god);
      expect(altar.volume, 0);
      expect(altar.fades.last.$2, const Duration(milliseconds: 600));
    },
  );

  test('bed_in: the altar fades back from its loop start over 0.8 s', () async {
    await m.play(const SummonMusic());
    m.summonRevealDuck(SummonTier.primordial);
    m.bedIn();
    final altar = voiceOf('summon_altar');
    expect(altar.seekedTo, catalog['summon_altar']!.loopStart);
    expect(altar.fades.last.$2, const Duration(milliseconds: 800));
    expect(altar.volume, closeTo(AudioRules.defaultMusicVolume, 1e-9));
  });

  test(
    'one-by-one stingers: the next fades the previous over 0.15 s',
    () async {
      await m.revealSting('summon_hero');
      await m.revealSting('summon_mortal');
      expect(
        voiceOf('summon_hero').fadeOutTime,
        const Duration(milliseconds: 150),
      );
      expect(voiceOf('summon_mortal').playing, isTrue);
      // A layered shiny stinger does not cut the tier stinger.
      await m.revealSting('summon_shiny', replace: false);
      expect(voiceOf('summon_mortal').playing, isTrue);
    },
  );

  test('ultimate freeze: 6 dB duck and 1.2 kHz low-pass for 0.5 s', () async {
    await m.play(const RealmMusic(1));
    m.ultFreeze();
    final v = voiceOf('othrys_battle_loop');
    expect(
      v.volume,
      closeTo(AudioRules.defaultMusicVolume * dbToGain(-6), 1e-9),
    );
    expect(v.lowPassHz, 1200);
    clock.advance(500);
    expect(v.lowPassHz, isNull);
    expect(v.volume, closeTo(AudioRules.defaultMusicVolume, 1e-9));
  });

  test('volume and silencing (mute all / other apps\' music)', () async {
    await m.play(const RealmMusic(1));
    final v = voiceOf('othrys_battle_loop');
    m.setVolume(0.4);
    expect(v.volume, closeTo(0.4, 1e-9));
    m.setSilenced(true);
    expect(v.volume, 0);
    m.setSilenced(false);
    expect(v.volume, closeTo(0.4, 1e-9));
  });

  test('pause and resume', () async {
    await m.play(const RealmMusic(1));
    m.pauseAll(true);
    expect(voiceOf('othrys_battle_loop').paused, isTrue);
    m.pauseAll(false);
    expect(voiceOf('othrys_battle_loop').paused, isFalse);
  });

  test('battle speed is not a music input (§3.2)', () async {
    // MusicManager has no speed control: every voice plays at 1.0.
    await m.play(const RealmMusic(1));
    await m.enterBoss();
    clock.advance(5000);
    await flush();
    expect(backend.started.length, greaterThanOrEqualTo(3));
    expect(backend.started.every((v) => v.speed == 1), isTrue);
  });
}

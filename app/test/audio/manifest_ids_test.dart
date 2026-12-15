import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:pantheon_legends/audio/audio_data.dart';
import 'package:pantheon_legends/audio/battle_sfx.dart';
import 'package:pantheon_legends/audio/fake_audio_backend.dart';
import 'package:pantheon_legends/audio/music_manager.dart';
import 'package:pantheon_legends/audio/sfx_manager.dart';
import 'package:pantheon_legends/audio/summon_cues.dart';
import 'package:pantheon_legends/audio/ui_sounds.dart';

import 'helpers.dart';

/// Records every id asked for.
class _RecordingSfx extends SfxManager {
  _RecordingSfx(SfxManifest m, ManualClock c)
    : super(
        backend: FakeAudioBackend(),
        manifest: m,
        nowMs: c.nowMs,
        schedule: c.schedule,
      );

  final Set<String> asked = {};

  @override
  SfxResult? play(
    String id, {
    double gainDb = 0,
    Duration delay = Duration.zero,
    bool battle = false,
    bool force = false,
    void Function(SfxResult r)? onPlayed,
  }) {
    asked.add(id);
    return super.play(
      id,
      gainDb: gainDb,
      delay: delay,
      battle: battle,
      force: force,
      onPlayed: onPlayed,
    );
  }
}

/// Records every music cue asked for.
class _RecordingMusic extends MusicManager {
  _RecordingMusic(MusicCatalog cat, ManualClock c)
    : super(backend: FakeAudioBackend(), catalog: cat, schedule: c.schedule);

  final Set<String> asked = {};

  @override
  Future<int?> playSting(
    String id, {
    double? duckDb,
    Duration returnTime = const Duration(milliseconds: 1000),
    bool reveal = false,
  }) {
    asked.add(id);
    return super.playSting(
      id,
      duckDb: duckDb,
      returnTime: returnTime,
      reveal: reveal,
    );
  }
}

void main() {
  final manifest = realManifest();
  final skills = realSkillMap();

  test('every file in the SFX manifest exists', () {
    for (final d in manifest.sounds.values) {
      for (final f in d.files) {
        expect(File(f).existsSync(), isTrue, reason: '${d.id}: $f');
      }
    }
  });

  test('every music cue has its .ogg and JSON sidecar', () {
    for (final id in MusicIds.all) {
      expect(
        File('assets/audio/music/$id.ogg').existsSync(),
        isTrue,
        reason: id,
      );
      expect(File(MusicCatalog.jsonPath(id)).existsSync(), isTrue, reason: id);
    }
    // ...and nothing in the folder is missing from the list.
    final onDisk = Directory('assets/audio/music')
        .listSync()
        .map((f) => f.uri.pathSegments.last)
        .where((n) => n.endsWith('.ogg'))
        .map((n) => n.substring(0, n.length - 4))
        .toSet();
    expect(onDisk, MusicIds.all.toSet());
  });

  test('every battle sound id exists in the manifest', () {
    final missing = battleSfxIds().where((id) => !manifest.contains(id));
    expect(missing, isEmpty);
  });

  test('every skill signature layer exists in the manifest', () {
    final missing = skills.allIds.where((id) => !manifest.contains(id));
    expect(missing.toSet(), isEmpty);
  });

  test(
    'every cue-sheet sound exists (sfx in the manifest, stings in music)',
    () {
      for (final p in [true, false]) {
        for (final c in cutsceneSheet(primordial: p, shiny: true)) {
          switch (c.kind) {
            case CueKind.sfx:
              expect(manifest.contains(c.id), isTrue, reason: c.id);
            case CueKind.sting:
              expect(MusicIds.all, contains(c.id));
            case CueKind.bedIn:
            case CueKind.heartbeat:
              break;
          }
        }
      }
      for (final el in ['flame', 'tide', 'storm', 'divine', 'abyss']) {
        for (final c in cutsceneSheet(primordial: false, element: el)) {
          if (c.kind == CueKind.sfx) {
            expect(manifest.contains(c.id), isTrue, reason: c.id);
          }
        }
      }
    },
  );

  test('every UI sound and stinger the screens can ask for exists', () async {
    final clock = ManualClock();
    final sfx = _RecordingSfx(manifest, clock);
    final music = _RecordingMusic(realCatalog(), clock);
    final ui = UiSounds(
      sfx: () => sfx,
      music: () => music,
      schedule: clock.schedule,
    );
    ui
      ..tap()
      ..back()
      ..open()
      ..close()
      ..tab()
      ..toggle(true)
      ..toggle(false)
      ..popup()
      ..error()
      ..insufficient()
      ..scrollTick()
      ..textTick()
      ..panelAdvance()
      ..confirmHoldStart()
      ..nodeSelect()
      ..notification()
      ..speedToggle()
      ..autoToggle()
      ..rewardClaim()
      ..rewardClaim(big: true)
      ..badgeDot()
      ..questComplete()
      ..currencyTick()
      ..currencyEnd()
      ..purchaseOk()
      ..loginStamp()
      ..loginStamp(day7: true)
      ..coinPickup()
      ..unlock()
      ..passTierUp()
      ..achievement()
      ..marketListed()
      ..marketSold()
      ..offlineRewardsOpen()
      ..offlineChestOpen()
      ..realmUnlock()
      ..levelUp()
      ..evolutionBuild()
      ..evolutionResolve()
      ..ascensionBuild()
      ..ascensionResolve()
      ..gearEquip()
      ..gearAscend()
      ..petFeed()
      ..petLevel()
      ..blessingRoll()
      ..summonInvoke()
      ..summonSkip()
      ..summonAutoTick()
      ..summonBatchSummary();
    for (var r = 1; r <= 5; r++) {
      ui.blessingLand(r);
    }
    for (final t in SummonTier.values) {
      ui.summonCard(t, shiny: true);
    }
    clock.advance(15000);
    await flush();
    expect(sfx.asked.where((id) => !manifest.contains(id)), isEmpty);
    expect(music.asked.where((id) => !MusicIds.all.contains(id)), isEmpty);
    expect(sfx.asked.length, greaterThan(60));
  });

  test('music ids used by the managers are real cues', () {
    final ids = {
      ...MusicIds.realmByChapter.values,
      ...MusicIds.raidByBoss.values,
      ...MusicIds.notInInstallPack,
      for (final c in const [
        TitleMusic(),
        SummonMusic(),
        RealmMusic(1),
        ComicMusic('comic_tale'),
        ComicMusic('comic_dread'),
      ])
        ?selectMusic(c),
    };
    expect(ids.difference(MusicIds.all.toSet()), isEmpty);
  });

  test('raid music keys are raid boss ids in bosses.json', () {
    final text = File('assets/data/bosses.json').readAsStringSync();
    for (final id in MusicIds.raidByBoss.keys) {
      expect(text, contains('"id": "$id"'));
    }
  });
}

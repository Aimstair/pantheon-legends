import 'dart:convert';
import 'dart:io';

import 'package:pantheon_legends/audio/audio_data.dart';

/// A manual clock: `now` for the managers and a scheduler that only fires
/// when the test advances time.
class ManualClock {
  int now = 0;
  final List<(int, int, void Function())> _tasks = [];
  int _seq = 0;

  int nowMs() => now;

  void schedule(Duration delay, void Function() fn) {
    if (delay <= Duration.zero) {
      fn();
      return;
    }
    _tasks.add((now + delay.inMicroseconds ~/ 1000, _seq++, fn));
  }

  int get pending => _tasks.length;

  /// Advances [ms], firing due tasks in time order.
  void advance(int ms) {
    final end = now + ms;
    while (true) {
      _tasks.sort((a, b) => a.$1 != b.$1 ? a.$1 - b.$1 : a.$2 - b.$2);
      if (_tasks.isEmpty || _tasks.first.$1 > end) break;
      final t = _tasks.removeAt(0);
      now = t.$1;
      t.$3();
    }
    now = end;
  }
}

/// Lets pending futures (fake asset loads) complete.
Future<void> flush() async {
  for (var i = 0; i < 10; i++) {
    await Future<void>.delayed(Duration.zero);
  }
}

Map<String, dynamic> _json(String path) =>
    jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;

/// The real manifests from app/assets (tests run with app/ as cwd).
SfxManifest realManifest() => SfxManifest.fromJson(_json(SfxManifest.path));

SkillSoundMap realSkillMap() =>
    SkillSoundMap.fromJson(_json(SkillSoundMap.path));

MusicCatalog realCatalog() => MusicCatalog({
  for (final id in MusicIds.all)
    id: MusicCue.fromJson(id, _json(MusicCatalog.jsonPath(id))),
});

/// A small synthetic manifest entry.
SfxDef def(
  String id, {
  int priority = 2,
  int maxInstances = 2,
  int retriggerMs = 0,
  double seconds = 1,
  List<String>? files,
  double pitchJitter = 0,
  double gainJitterDb = 0,
}) => SfxDef(
  id: id,
  files: files ?? ['assets/audio/sfx/$id.ogg'],
  mixClass: 'combat',
  priority: priority,
  maxInstances: maxInstances,
  retriggerMs: retriggerMs,
  seconds: seconds,
  pitchJitter: pitchJitter,
  gainJitterDb: gainJitterDb,
);

SfxManifest manifestOf(List<SfxDef> defs) =>
    SfxManifest({for (final d in defs) d.id: d});

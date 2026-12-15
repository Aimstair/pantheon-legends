// The string keys the data uses: a port of the "check every key the data
// uses" part of planning/tech/tools/build_strings.py. Keep the two in step.

/// Store product types share the `type` field with effects; they aren't effects.
const _skipTypes = {'consumable', 'non_consumable', 'non_consumable_seasonal'};

/// Effect files whose effects need a strings.md §6.7 phrase.
const _fxFiles = [
  'units',
  'pets',
  'blessings',
  'gear',
  'synergies',
  'bosses',
  'enemies',
];

/// Every key [files] (data file name → JSON) needs in `strings.json`:
/// each `*_key` / `key` value without a `{` template, plus the `fx.*`,
/// `tgt.*`, `stat.*`, `cond.*` and `trig.*` phrases for the effects.
Set<String> usedStringKeys(Map<String, Map<String, dynamic>> files) {
  final need = <String>{};

  void walk(Object? o) {
    if (o is Map<String, dynamic>) {
      for (final e in o.entries) {
        final v = e.value;
        if ((e.key.endsWith('_key') || e.key == 'key') &&
            v is String &&
            !v.contains('{')) {
          need.add(v);
        }
        walk(v);
      }
    } else if (o is List) {
      o.forEach(walk);
    }
  }

  void walkFx(Object? o) {
    if (o is Map<String, dynamic>) {
      final t = o['type'];
      if (t is String &&
          !o.containsKey('effects') &&
          !_skipTypes.contains(t) &&
          (o.containsKey('target') ||
              o.containsKey('pct') ||
              o.containsKey('s') ||
              o.containsKey('n') ||
              const {
                'scripted',
                'cleanse',
                'survive_lethal',
                'block_control',
              }.contains(t))) {
        need.add('fx.$t');
        if (o['target'] is String) need.add('tgt.${o['target']}');
        if (o['stat'] is String) need.add('stat.${o['stat']}');
        final cond = o['condition'];
        if (cond is Map) {
          for (final c in cond.keys) {
            need.add('cond.$c');
          }
        }
      }
      if (o['on'] is String) need.add('trig.${o['on']}');
      o.values.forEach(walkFx);
    } else if (o is List) {
      o.forEach(walkFx);
    }
  }

  for (final f in files.values) {
    walk(f);
  }
  for (final name in _fxFiles) {
    if (files.containsKey(name)) walkFx(files[name]);
  }
  return need;
}

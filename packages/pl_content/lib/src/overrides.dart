/// Remote Config balance overrides (C3 §5, C6 §5).
///
/// Keys are C3 JSON paths starting with the file stem, e.g.
/// `economy.offerings.wave_value.base`; Remote Config prefixes them with
/// `data.`. Overrides change numbers only, are applied once at load (never
/// mid-session) and are logged.
library;

/// One override as applied, for the session log.
class AppliedOverride {
  const AppliedOverride(this.path, this.from, this.to);

  final String path;
  final num from;
  final num to;

  @override
  String toString() => '$path: $from -> $to';
}

abstract interface class ContentOverrides {
  /// Changes [raw] (file stem → decoded JSON) in place and returns what
  /// changed.
  List<AppliedOverride> apply(Map<String, Map<String, dynamic>> raw);
}

/// The default: bundled data as shipped. M1 uses this everywhere; the
/// Remote Config source arrives with Firebase in M6.
class NoOverrides implements ContentOverrides {
  const NoOverrides();

  @override
  List<AppliedOverride> apply(Map<String, Map<String, dynamic>> raw) =>
      const [];
}

class OverrideException implements Exception {
  OverrideException(this.path, this.message);

  final String path;
  final String message;

  @override
  String toString() => 'OverrideException($path): $message';
}

/// Number overrides by JSON path. A path that doesn't exist, or that points
/// at something other than a number, is refused: overrides can't add ids or
/// change structure (new content needs a release, C3 §8).
class PathOverrides implements ContentOverrides {
  PathOverrides(Map<String, num> values) : values = Map.unmodifiable(values);

  /// Takes Remote Config values and keeps the `data.` keys (C6 §5).
  factory PathOverrides.fromRemoteConfig(Map<String, Object?> config) {
    const prefix = 'data.';
    final values = <String, num>{};
    for (final e in config.entries) {
      if (!e.key.startsWith(prefix)) continue;
      final v = e.value;
      final n = v is num ? v : num.tryParse('$v');
      if (n == null) {
        throw OverrideException(e.key, 'value "$v" is not a number');
      }
      values[e.key.substring(prefix.length)] = n;
    }
    return PathOverrides(values);
  }

  final Map<String, num> values;

  @override
  List<AppliedOverride> apply(Map<String, Map<String, dynamic>> raw) {
    final applied = <AppliedOverride>[];
    for (final e in values.entries) {
      final parts = e.key.split('.');
      if (parts.length < 2) {
        throw OverrideException(e.key, 'path needs a file and a field');
      }
      Object? node = raw[parts.first];
      if (node == null) throw OverrideException(e.key, 'unknown file');
      for (var i = 1; i < parts.length - 1; i++) {
        node = _child(node, parts[i], e.key);
      }
      final last = parts.last;
      final current = _child(node, last, e.key);
      if (current is! num || current is bool) {
        throw OverrideException(e.key, 'target is not a number');
      }
      // Keep whole numbers whole so int fields stay ints.
      final to = (current is int && e.value == e.value.roundToDouble())
          ? e.value.toInt()
          : e.value;
      if (node is Map) {
        node[last] = to;
      } else if (node is List) {
        node[int.parse(last)] = to;
      }
      applied.add(AppliedOverride(e.key, current, to));
    }
    return applied;
  }

  static Object? _child(Object? node, String key, String path) {
    if (node is Map) {
      if (!node.containsKey(key)) {
        throw OverrideException(path, 'no field "$key"');
      }
      return node[key];
    }
    if (node is List) {
      final i = int.tryParse(key);
      if (i == null || i < 0 || i >= node.length) {
        throw OverrideException(path, 'no index "$key"');
      }
      return node[i];
    }
    throw OverrideException(path, '"$key" is inside a value, not an object');
  }
}

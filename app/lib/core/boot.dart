import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:pl_content/pl_content.dart';

/// Loads the content files bundled under assets/data (C1 §9).
Future<Content> loadContent() =>
    Content.load((f) => rootBundle.loadString('assets/data/$f'));

/// Player-facing text from data/strings.json, built from strings.md
/// (CLAUDE.md rule 7). Keys follow strings.md; `{name}` placeholders.
class Strings {
  Strings(this._map);

  final Map<String, String> _map;

  static Future<Strings> load() async {
    final raw = jsonDecode(
      await rootBundle.loadString('assets/data/strings.json'),
    ) as Map<String, dynamic>;
    final m = (raw['strings'] as Map<String, dynamic>).map(
      (k, v) => MapEntry(k, v.toString()),
    );
    return Strings(m);
  }

  bool has(String key) => _map.containsKey(key);

  String call(String key, [Map<String, Object> args = const {}]) {
    var s = _map[key];
    if (s == null) {
      assert(false, 'missing string $key');
      return key;
    }
    args.forEach((k, v) => s = s!.replaceAll('{$k}', '$v'));
    return s!;
  }
}

/// ui-spec §5.12: numbers of 1,000 or more use one decimal with K/M.
String fmtNum(num v) {
  final a = v.abs();
  String one(double x) => (x).toStringAsFixed(1);
  if (a >= 1e9) return '${one((v / 1e9).toDouble())}B';
  if (a >= 1e6) return '${one((v / 1e6).toDouble())}M';
  if (a >= 1e3) return '${one((v / 1e3).toDouble())}K';
  return v.round().toString();
}

import 'package:collection/collection.dart';
import 'package:pl_content/pl_content.dart';
import 'package:test/test.dart';

import 'support.dart';

/// Drops null values so `"x": null` and an absent `x` compare equal; the one
/// place that difference matters (`"s": null`) has its own test.
Object? _stripNulls(Object? v) => switch (v) {
  Map() => {
    for (final e in v.entries)
      if (e.value != null) e.key: _stripNulls(e.value),
  },
  List() => [for (final x in v) _stripNulls(x)],
  _ => v,
};

/// Paths where two JSON values differ (numbers compare by value).
List<String> _diff(Object? a, Object? b, [String path = r'$']) {
  if (a is Map && b is Map) {
    final keys = {...a.keys, ...b.keys};
    return [
      for (final k in keys)
        if (!a.containsKey(k))
          '$path.$k: missing in data'
        else if (!b.containsKey(k))
          '$path.$k: dropped by model'
        else
          ..._diff(a[k], b[k], '$path.$k'),
    ];
  }
  if (a is List && b is List) {
    if (a.length != b.length) {
      return ['$path: length ${a.length} vs ${b.length}'];
    }
    return [
      for (var i = 0; i < a.length; i++) ..._diff(a[i], b[i], '$path[$i]'),
    ];
  }
  return a == b ? const [] : ['$path: $a vs $b'];
}

void main() {
  group('M1 content load', () {
    test('loads all 18 files', () async {
      final c = await content();
      expect(contentFiles, hasLength(18));
      expect(c.toJson().keys, unorderedEquals(contentFiles));
      expect(c.units.units, hasLength(39));
      expect(c.enemies.enemies, hasLength(18));
      expect(c.bosses.bosses, hasLength(10));
      expect(c.appliedOverrides, isEmpty);
    });

    test(
      'models are lossless: every file round-trips to the same JSON',
      () async {
        final c = await content();
        final raw = rawData();
        final out = c.toJson();
        for (final f in contentFiles) {
          final d = _diff(_stripNulls(raw[f]), _stripNulls(out[f]));
          expect(d, isEmpty, reason: '$f.json: ${d.take(10).join('; ')}');
        }
      },
    );

    test('an unknown key is a load error naming the file', () {
      final raw = rawData();
      (raw['units']!['units'] as List).first['surprise'] = 1;
      expect(
        () => Content.parse(raw),
        throwsA(
          isA<ContentLoadException>().having((e) => e.file, 'file', 'units'),
        ),
      );
    });

    test('an unknown effect type is a load error (needs a release, C3 §8)', () {
      final raw = rawData();
      final zeus = (raw['units']!['units'] as List).firstWhere(
        (u) => u['id'] == 'zeus',
      );
      zeus['skills']['ultimate']['effects'][0]['type'] = 'teleport';
      expect(() => Content.parse(raw), throwsA(isA<ContentLoadException>()));
    });

    test('a missing file is a load error', () {
      final raw = rawData()..remove('market');
      expect(
        () => Content.parse(raw),
        throwsA(
          isA<ContentLoadException>().having((e) => e.file, 'file', 'market'),
        ),
      );
    });

    test('"s": null means no expiry; an absent s does not', () async {
      final c = await content();
      final kingsHall = c.blessings.blessings
          .expand((b) => b.effects)
          .where((e) => e.whileHolderAlive == true)
          .single;
      expect(kingsHall.s, isNull);
      expect(kingsHall.noExpiry, isTrue);
      final zeusUlt = c.unit('zeus').skills.ultimate.effects;
      expect(zeusUlt.map((e) => e.noExpiry), everyElement(isFalse));
    });

    test('typed access matches the data', () async {
      final c = await content();
      final zeus = c.unit('zeus');
      expect(zeus.tier, 4);
      expect(zeus.primaryRole, 'mystic');
      expect(zeus.tweak, {'atk': 0.1, 'hp': -0.05});
      expect(zeus.skills.ultimate.effects.first.type, EffectType.chain);
      expect(c.constants.tiers[4]!.mult, 2.0);
      expect(c.constants.ascensionMult[3], 0.2);
      expect(c.items.items['ichor']!.wall, Wall.premium);
      expect(
        c.unlocks.unlocks.firstWhere((u) => u.system == 'combat').at.tutorial,
        isTrue,
      );
      expect(
        c.unlocks.unlocks.firstWhere((u) => u.system == 'pets').at,
        const UnlockRule(chapter: 3, act: 1),
      );
    });

    test('content does not change its input maps', () {
      final raw = rawData();
      final before = const DeepCollectionEquality().hash(raw);
      Content.parse(
        raw,
        overrides: PathOverrides({'economy.offerings.wave_value.base': 60}),
      );
      expect(const DeepCollectionEquality().hash(raw), before);
    });
  });
}

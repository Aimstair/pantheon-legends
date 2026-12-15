// The Remote Config override hook (C3 §5, C6 §5).
import 'package:pl_content/pl_content.dart';
import 'package:test/test.dart';

import 'support.dart';

void main() {
  test('the default applies nothing', () async {
    final c = await content();
    expect(c.appliedOverrides, isEmpty);
    expect(c.economy.offerings.waveValue.base, 53);
  });

  test('a number override changes the typed value and is logged', () {
    final c = Content.parse(
      rawData(),
      overrides: PathOverrides({
        'economy.offerings.wave_value.base': 60,
        'combat.constants.tiers.4.mult': 2.1,
        'economy.crests.first_clear.0': 7,
      }),
    );
    expect(c.economy.offerings.waveValue.base, 60);
    expect(c.constants.tiers[4]!.mult, 2.1);
    expect(c.economy.crests.firstClear.first, 7);
    expect(c.appliedOverrides.map((o) => '$o'), [
      'economy.offerings.wave_value.base: 53 -> 60',
      'combat.constants.tiers.4.mult: 2.0 -> 2.1',
      'economy.crests.first_clear.0: 2 -> 7',
    ]);
  });

  test('whole numbers stay ints so int fields still parse', () {
    final c = Content.parse(
      rawData(),
      overrides: PathOverrides({'gacha.pity.at': 900.0}),
    );
    expect(c.gacha.pity.at, 900);
  });

  group('refused overrides', () {
    void refused(String path, num value) => expect(
      () => Content.parse(rawData(), overrides: PathOverrides({path: value})),
      throwsA(isA<OverrideException>()),
      reason: path,
    );

    test('unknown file', () => refused('nope.x', 1));
    test('unknown field (overrides cannot add data)', () {
      refused('economy.offerings.brand_new', 1);
    });
    test('a path to an object, not a number', () {
      refused('economy.offerings.wave_value', 1);
    });
    test('a string field', () => refused('combat.constants.source', 1));
    test('list index out of range', () {
      refused('economy.crests.first_clear.9', 1);
    });
  });

  test('Remote Config keys: only data.* are read, strings are parsed', () {
    final o = PathOverrides.fromRemoteConfig({
      'data.economy.offerings.wave_value.base': '58',
      'data.gacha.shiny_rate': 0.0002,
      'ff_offering_packs': true,
      'min_version_code': 12,
    });
    expect(o.values, {
      'economy.offerings.wave_value.base': 58,
      'gacha.shiny_rate': 0.0002,
    });
    expect(
      () => PathOverrides.fromRemoteConfig({'data.gacha.shiny_rate': 'high'}),
      throwsA(isA<OverrideException>()),
    );
  });
}

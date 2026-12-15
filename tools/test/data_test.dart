// T-DATA-1…6 (C7 §2). The checks run on the real planning/data; the
// "catches" tests break a copy of the data to prove each check works.
import 'dart:convert';
import 'dart:io';

import 'package:pl_tools/pl_tools.dart';
import 'package:test/test.dart';

late Repo repo;
late DataSet data;

/// A deep copy of [d] whose files can be changed freely.
DataSet copyOf(DataSet d, {Map<String, String>? strings}) => DataSet(
  files: (jsonDecode(jsonEncode(d.files)) as Map<String, dynamic>).map(
    (k, v) => MapEntry(k, v as Map<String, dynamic>),
  ),
  schemas: d.schemas,
  strings: strings ?? Map.of(d.strings),
  assetFiles: d.assetFiles,
  vfxIds: d.vfxIds,
  musicIds: d.musicIds,
  sfxIds: d.sfxIds,
  soundMap: d.soundMap,
);

List<Issue> issues(DataSet d, String test) =>
    DataValidator(d).run().where((i) => i.test == test).toList();

Map<String, dynamic> unit(DataSet d, String id) => (d['units']['units'] as List)
    .cast<Map<String, dynamic>>()
    .firstWhere((u) => u['id'] == id);

void main() {
  setUpAll(() {
    repo = Repo.find();
    data = DataSet.load(repo);
  });

  test('loads all 18 schema-backed data files plus strings', () {
    expect(data.files.keys, containsAll(schemaNames));
    expect(data.schemas, hasLength(18));
    expect(data.strings, isNotEmpty);
  });

  group('T-DATA-1 schemas', () {
    test('every data file matches its schema', () {
      expect(issues(data, 'T-DATA-1'), isEmpty);
    });
    test('catches a unit missing a required field', () {
      final d = copyOf(data);
      unit(d, 'zeus').remove('element');
      expect(issues(d, 'T-DATA-1'), isNotEmpty);
    });
    test('catches an out-of-range tier', () {
      final d = copyOf(data);
      unit(d, 'zeus')['tier'] = 9;
      expect(issues(d, 'T-DATA-1'), isNotEmpty);
    });
  });

  group('T-DATA-2 references', () {
    test('every reference resolves', () {
      expect(issues(data, 'T-DATA-2'), isEmpty);
    });
    test('catches an unknown effect target', () {
      final d = copyOf(data);
      final ult = (unit(d, 'zeus')['skills'] as Map)['ultimate'] as Map;
      ((ult['effects'] as List).first as Map)['target'] = 'nobody';
      expect(
        issues(d, 'T-DATA-2').map((i) => i.message),
        contains(contains('unknown target nobody')),
      );
    });
    test('catches a missing sprite', () {
      final d = copyOf(data);
      (unit(d, 'zeus')['art'] as Map)['sprite'] = 'units/nope.png';
      expect(
        issues(d, 'T-DATA-2').map((i) => i.message),
        contains(contains('missing units/nope.png')),
      );
    });
    test('catches an enemy off the 2x3 grid', () {
      final d = copyOf(data);
      final act = (d['waves']['acts'] as List).first as Map;
      final slot =
          (((act['waves'] as List).first as Map)['slots'] as List).first as Map;
      slot['pos'] = 4;
      expect(
        issues(d, 'T-DATA-2').map((i) => i.message),
        contains(contains('off the 2x3 grid')),
      );
    });
    test('catches a string key missing from strings.json', () {
      final d = copyOf(
        data,
        strings: Map.of(data.strings)..remove(unit(data, 'zeus')['name_key']),
      );
      expect(issues(d, 'T-DATA-2'), isNotEmpty);
    });
  });

  group('T-DATA-3 sums', () {
    test('rates, odds and weights sum to 1', () {
      expect(issues(data, 'T-DATA-3'), isEmpty);
    });
    test('catches gacha tier rates that do not sum to 1', () {
      final d = copyOf(data);
      final rates = d['gacha']['tier_rates'] as Map<String, dynamic>;
      final first = rates.keys.first;
      rates[first] = (rates[first] as num) + 0.01;
      expect(issues(d, 'T-DATA-3'), isNotEmpty);
    });
  });

  group('T-DATA-4 counts', () {
    test('24 summonable, 8 Gods, 4 Primordials, 40 acts x 15 waves', () {
      expect(issues(data, 'T-DATA-4'), isEmpty);
    });
    test('catches a missing summonable God', () {
      final d = copyOf(data);
      unit(d, 'zeus')['summonable'] = false;
      expect(issues(d, 'T-DATA-4'), hasLength(2)); // 7 Gods and 23 summonable
    });
  });

  group('T-DATA-5 currency firewall', () {
    test('no product or paid pass tier grants an earned-only item', () {
      expect(issues(data, 'T-DATA-5'), isEmpty);
    });
    test('catches a product that grants Fate Threads', () {
      final d = copyOf(data);
      final product = (d['shop']['products'] as List).first as Map;
      (product['grants'] as List).add({'item': 'fate_thread', 'n': 1});
      expect(issues(d, 'T-DATA-5'), isNotEmpty);
    });
    test('catches a paid pass tier that grants Divine Essence', () {
      final d = copyOf(data);
      final tier =
          ((d['rewards']['pass'] as Map)['tiers'] as List).first as Map;
      (tier['paid'] as List).add({'item': 'essence', 'n': 1});
      expect(issues(d, 'T-DATA-5'), isNotEmpty);
    });
  });

  group('T-DATA-6 ARB', () {
    late Map<String, dynamic> arb;
    setUpAll(() {
      final f = File(repo.arbFile);
      if (!f.existsSync()) {
        fail(
          'app/assets/l10n/app_en.arb missing: run dart run tools/strings_to_arb.dart',
        );
      }
      arb = readJson(f.path) as Map<String, dynamic>;
    });

    test('the ARB is the current build of strings.json', () {
      final built = buildArb(data.strings);
      expect(built.errors, isEmpty);
      expect(
        arb,
        equals(jsonDecode(jsonEncode(built.arb))),
        reason: 'app_en.arb is stale: run dart run tools/strings_to_arb.dart',
      );
    });
    test('every data key is in the ARB and no string is over its limit', () {
      final check = validateArb(data, arb);
      for (final w in check.pending) {
        printOnFailure('pending: $w');
      }
      expect(check.issues, isEmpty);
    });
    test('pending length answers are still over their limit', () {
      // Once an owner answer fixes one, drop it from pendingLengthAnswers.
      final check = validateArb(data, arb);
      expect(check.pending, hasLength(pendingLengthAnswers.length));
    });
    test('catches a data key missing from the ARB', () {
      final key = unit(data, 'zeus')['name_key'] as String;
      final broken = Map.of(arb)..remove(arbId(key));
      expect(validateArb(data, broken).issues, isNotEmpty);
    });
    test('catches a string over its length limit', () {
      final broken = Map.of(arb)..['homeNavBag'] = 'A very long plaque';
      expect(
        validateArb(data, broken).issues.map((i) => i.message),
        contains(contains('home.nav.bag')),
      );
    });
  });
}

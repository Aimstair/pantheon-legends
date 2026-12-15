import 'package:pl_tools/pl_tools.dart';
import 'package:test/test.dart';

void main() {
  group('arbId (C1 §9: dots become camelCase)', () {
    test('converts dotted keys', () {
      expect(arbId('home.summon'), 'homeSummon');
      expect(arbId('panel.prologue.01.caption'), 'panelPrologue01Caption');
      expect(arbId('fx.damage_ignore_def'), 'fxDamage_ignore_def');
      expect(arbId('odds'), 'odds');
    });
  });

  group('isValidStringKey', () {
    test('accepts build_strings keys and rejects malformed ones', () {
      expect(isValidStringKey('unit.zeus.name'), isTrue);
      expect(isValidStringKey('panel.prologue.01.caption'), isTrue);
      expect(isValidStringKey('pet.lamassu (Egg II).name'), isFalse);
      expect(isValidStringKey('Unit.zeus'), isFalse);
    });
  });

  group('parsePlaceholders (ICU, strings.md §1.1)', () {
    test('plain text has none', () {
      expect(parsePlaceholders('Summon new champions!'), isEmpty);
    });
    test('simple placeholders', () {
      final ph = parsePlaceholders('v{version} · ID {player_id}');
      expect(ph.map((p) => p.name), ['version', 'player_id']);
      expect(ph.every((p) => p.kind == 'simple'), isTrue);
    });
    test('plural with a nested placeholder and one-word branches', () {
      final ph = parsePlaceholders(
        '{count, plural, =1{Release 1 unit} other{Release {count} units}} for {essence} Divine Essence?',
      );
      expect(
        {for (final p in ph) p.name: p.kind},
        {'count': 'plural', 'essence': 'simple'},
      );
      final oneWord = parsePlaceholders('{n, plural, =1{Pet} other{Pets}}');
      expect(oneWord.map((p) => p.name), ['n']);
    });
    test('rejects broken braces', () {
      expect(
        () => parsePlaceholders('Lv {level'),
        throwsA(isA<IcuFormatException>()),
      );
      expect(
        () => parsePlaceholders('oops }'),
        throwsA(isA<IcuFormatException>()),
      );
      expect(
        () => parsePlaceholders('{n, plural, =1 Pet}'),
        throwsA(isA<IcuFormatException>()),
      );
    });
  });

  group('buildArb', () {
    test('writes text, the source key and typed placeholders', () {
      final b = buildArb({
        'common.lv': 'Lv {level}',
        'release.body': '{count, plural, =1{One} other{{count}}} for {essence}',
      });
      expect(b.errors, isEmpty);
      expect(b.arb['commonLv'], 'Lv {level}');
      expect(b.arb['@commonLv'], {
        'description': 'common.lv',
        'placeholders': {
          'level': {'type': 'String'},
        },
      });
      expect((b.arb['@releaseBody'] as Map)['placeholders'], {
        'count': {'type': 'int'},
        'essence': {'type': 'String'},
      });
    });
    test('skips malformed keys and reports collisions', () {
      final b = buildArb({
        'pet.lamassu (Egg II).name': 'Lamassu Cub',
        // Digit segments have no upper case, so these both become `act110`.
        'act.1.10': 'one',
        'act.110': 'two',
      });
      expect(b.skipped.keys, ['pet.lamassu (Egg II).name']);
      expect(b.errors.single, contains('act110'));
    });
    test('renames placeholders that are Dart keywords, keeping the text', () {
      final b = buildArb({
        'auto_release.summary': '{new} new · {released} released',
      });
      expect(
        b.arb['auto_releaseSummary'],
        '{newValue} new · {released} released',
      );
      expect((b.arb['@auto_releaseSummary'] as Map)['placeholders'], {
        'newValue': {'type': 'String'},
        'released': {'type': 'String'},
      });
      // A keyword used as a plural selector is renamed in every position.
      final p = buildArb({'x.y': '{new, plural, =1{One} other{{new} new}}'});
      expect(p.arb['xY'], '{newValue, plural, =1{One} other{{newValue} new}}');
    });
    test('broken ICU fails unless it is waiting on an owner answer', () {
      final b = buildArb({
        'summon.results.tag_essence': '+{n} {icon:essence}',
        'other.key': '+{n} {icon:gold}',
      });
      expect(b.skipped.keys, ['summon.results.tag_essence']);
      expect(b.errors.single, startsWith('other.key'));
    });
  });

  group('lengthLimit (strings.md §1.4)', () {
    const strings = {'unit.hoplite_colossus.short': 'Bronze Colossus'};
    test('maps key families to their component limit', () {
      expect(lengthLimit('home.nav.bag', strings), 8);
      expect(lengthLimit('home.coin.quests', strings), 8);
      expect(lengthLimit('shop.tab.offers', strings), 14);
      expect(lengthLimit('state.locked_toast', strings), 60);
      expect(lengthLimit('hint.chain', strings), 90);
      expect(lengthLimit('ftue.summon.open', strings), 90);
      expect(lengthLimit('unit.zeus.lore', strings), 260);
      expect(lengthLimit('push.daily', strings), 30);
      expect(lengthLimit('push.daily.body', strings), 90);
      expect(lengthLimit('unit.zeus.name', strings), 16);
      expect(lengthLimit('unit.hoplite_colossus.name', strings), isNull);
      expect(lengthLimit('summon.title', strings), isNull);
    });
  });
}

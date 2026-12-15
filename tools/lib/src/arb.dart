// strings.json → app_en.arb (C1 §9, strings.md §1.1).

/// A string key as built by build_strings.py: lower-case segments of
/// letters, digits and underscores separated by dots.
final _validKey = RegExp(r'^[a-z][a-z0-9_]*(\.[a-z0-9_]+)*$');

bool isValidStringKey(String key) => _validKey.hasMatch(key);

/// ARB id for a dotted string key. C1 §9: "keys with dots become camelCase
/// ARB ids": `home.summon` → `homeSummon`, `panel.prologue.01.caption` →
/// `panelPrologue01Caption`. Underscores inside a segment are kept.
///
/// strings.md §1.1 says dots become underscores instead; that conflict is
/// logged as handoff-check §3 Q6. Only this function changes if the owner
/// picks the other form.
String arbId(String key) {
  final parts = key.split('.');
  final b = StringBuffer(parts.first);
  for (final part in parts.skip(1)) {
    if (part.isEmpty) continue;
    b
      ..write(part[0].toUpperCase())
      ..write(part.substring(1));
  }
  return b.toString();
}

/// Dart reserved words. gen-l10n turns placeholders into Dart parameters, so
/// a placeholder with one of these names (strings.md uses `{new}`) is renamed
/// to `<name>Value` in the ARB. The English text shown to players is the same.
const dartReservedWords = {
  'assert', 'await', 'break', 'case', 'catch', 'class', 'const', 'continue', //
  'default', 'do', 'else', 'enum', 'extends', 'false', 'final', 'finally',
  'for', 'if', 'in', 'is', 'new', 'null', 'rethrow', 'return', 'super',
  'switch', 'this', 'throw', 'true', 'try', 'var', 'void', 'while', 'with',
  'yield',
};

/// The ARB placeholder name for a strings.md placeholder.
String arbPlaceholderName(String name) =>
    dartReservedWords.contains(name) ? '${name}Value' : name;

/// Rewrites [text] so every argument uses [arbPlaceholderName]. Only names in
/// argument position change (`{new}`, `{new, plural, …}`), never plain text.
String renamePlaceholders(String text, Iterable<Placeholder> placeholders) {
  var out = text;
  for (final ph in placeholders) {
    final to = arbPlaceholderName(ph.name);
    if (to == ph.name) continue;
    out = out.replaceAllMapped(
      RegExp('\\{(\\s*)${RegExp.escape(ph.name)}(\\s*)([,}])'),
      (m) => '{${m[1]}$to${m[2]}${m[3]}',
    );
  }
  return out;
}

/// A placeholder found in an ICU message.
class Placeholder {
  Placeholder(this.name, this.kind);
  final String name;

  /// `simple` ({name}), or the ICU argument type: plural, select, selectordinal.
  final String kind;
}

/// Thrown for a message whose braces don't form valid ICU.
class IcuFormatException implements Exception {
  IcuFormatException(this.message, this.text);
  final String message;
  final String text;
  @override
  String toString() => 'IcuFormatException: $message in "$text"';
}

final _ident = RegExp(r'[A-Za-z_][A-Za-z0-9_]*');

/// The placeholders in [text], parsed as ICU MessageFormat (strings.md §1.1:
/// `{count}`, `{name}`, `{count, plural, =1{1 pet} other{{count} pets}}`).
/// A name used both as a plural selector and inside a branch is reported
/// once with its plural kind.
List<Placeholder> parsePlaceholders(String text) {
  final found = <String, Placeholder>{};
  var i = 0;

  void skipSpaces() {
    while (i < text.length && text[i].trim().isEmpty) {
      i++;
    }
  }

  String readIdent() {
    final m = _ident.matchAsPrefix(text, i);
    if (m == null) throw IcuFormatException('expected a name at $i', text);
    i = m.end;
    return m[0]!;
  }

  late void Function({required bool nested}) message;

  // Called with i just after a '{' that opens an argument.
  void argument() {
    skipSpaces();
    final name = readIdent();
    skipSpaces();
    if (i >= text.length) throw IcuFormatException('unclosed {', text);
    if (text[i] == '}') {
      i++;
      found.putIfAbsent(name, () => Placeholder(name, 'simple'));
      return;
    }
    if (text[i] != ',') {
      throw IcuFormatException('expected , or } after $name', text);
    }
    i++;
    skipSpaces();
    final kind = readIdent();
    if (!const {'plural', 'select', 'selectordinal'}.contains(kind)) {
      throw IcuFormatException('unsupported argument type $kind', text);
    }
    found[name] = Placeholder(name, kind);
    skipSpaces();
    if (i < text.length && text[i] == ',') i++;
    // Branches: selector{message} ... until the closing '}'.
    while (true) {
      skipSpaces();
      if (i >= text.length) throw IcuFormatException('unclosed $kind', text);
      if (text[i] == '}') {
        i++;
        return;
      }
      final m = RegExp(r'=?[A-Za-z0-9_]+').matchAsPrefix(text, i);
      if (m == null) throw IcuFormatException('bad selector at $i', text);
      i = m.end;
      skipSpaces();
      if (i >= text.length || text[i] != '{') {
        throw IcuFormatException('expected { after selector ${m[0]}', text);
      }
      i++;
      message(nested: true);
    }
  }

  // Reads message text until the end (top level) or a closing '}' (nested).
  message = ({required bool nested}) {
    while (i < text.length) {
      final c = text[i];
      if (c == '{') {
        i++;
        argument();
      } else if (c == '}') {
        if (!nested) throw IcuFormatException('unmatched } at $i', text);
        i++;
        return;
      } else {
        i++;
      }
    }
    if (nested) throw IcuFormatException('unclosed branch', text);
  };

  message(nested: false);
  return found.values.toList();
}

/// The result of converting strings.json to ARB.
class ArbBuild {
  ArbBuild(this.arb, this.skipped, this.errors);

  /// The ARB document, ready to encode as JSON.
  final Map<String, Object?> arb;

  /// Keys left out because they aren't valid string keys (with the reason).
  final Map<String, String> skipped;

  /// Problems that make the ARB unusable (collisions, broken ICU).
  final List<String> errors;
}

/// Strings whose text isn't valid ICU and is waiting on an owner answer in
/// planning/handoff-check.md §3. They are left out of the ARB (with a
/// message) instead of failing the build; any other broken ICU still fails.
/// Remove an entry once strings.md is fixed.
const pendingIcuAnswers = {
  // `{icon:essence}` inline icon token: not ICU and not defined in the docs.
  'summon.results.tag_essence': 'Q9',
};

/// Builds the ARB document for [strings] (key → English text). Each entry
/// gets `@id` metadata holding the original dotted key as its description,
/// so code and tests can map ARB ids back to data keys.
ArbBuild buildArb(Map<String, String> strings) {
  final arb = <String, Object?>{'@@locale': 'en'};
  final skipped = <String, String>{};
  final errors = <String>[];
  final owner = <String, String>{};
  for (final key in strings.keys.toList()..sort()) {
    if (!isValidStringKey(key)) {
      skipped[key] = 'not a valid string key (letters, digits, _ and dots)';
      continue;
    }
    final id = arbId(key);
    final previous = owner[id];
    if (previous != null) {
      errors.add('ARB id $id is made by both "$previous" and "$key"');
      continue;
    }
    owner[id] = key;
    final text = strings[key]!;
    List<Placeholder> placeholders;
    try {
      placeholders = parsePlaceholders(text);
    } on IcuFormatException catch (e) {
      final q = pendingIcuAnswers[key];
      if (q != null) {
        skipped[key] =
            'not valid ICU (${e.message}); waiting on handoff-check §3 $q';
      } else {
        errors.add('$key: ${e.message}');
      }
      continue;
    }
    arb[id] = renamePlaceholders(text, placeholders);
    arb['@$id'] = {
      'description': key,
      if (placeholders.isNotEmpty)
        'placeholders': {
          for (final ph in placeholders)
            arbPlaceholderName(ph.name): {
              // Numbers are formatted by code and passed in as strings
              // (strings.md §1.1); only plural selectors need a number.
              'type': ph.kind == 'plural' || ph.kind == 'selectordinal'
                  ? 'int'
                  : 'String',
            },
        },
    };
  }
  return ArbBuild(arb, skipped, errors);
}

/// Maximum characters for a key under strings.md §1.4, or null when the key
/// isn't tied to one component. Only key families that name their component
/// are checked; skill descriptions (140) are assembled at runtime from §6.7
/// phrases and are checked where they are built.
int? lengthLimit(String key, Map<String, String> strings) {
  final parts = key.split('.');
  if (key.startsWith('home.nav.') || key.startsWith('home.coin.')) return 8;
  if (parts.length >= 3 && parts[parts.length - 2] == 'tab') return 14;
  if (parts.last.contains('toast')) return 60;
  if (parts.first == 'hint' || parts.first == 'ftue') return 90;
  if (parts.last == 'lore') return 260;
  if (parts.first == 'push') {
    if (parts.length == 2) return 30;
    if (parts.last == 'body') return 90;
  }
  // Unit names on cards: 16, unless the unit has a short form (§6.2).
  if (parts.length == 3 &&
      parts.first == 'unit' &&
      parts.last == 'name' &&
      !strings.containsKey('unit.${parts[1]}.short')) {
    return 16;
  }
  return null;
}

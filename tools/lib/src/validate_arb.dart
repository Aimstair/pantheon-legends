import 'arb.dart';
import 'data_set.dart';
import 'string_keys.dart';
import 'validate.dart';

/// Strings over their strings.md §1.4 limit that are waiting on an owner
/// answer in planning/handoff-check.md §3. They are reported as warnings,
/// not failures; remove an entry once the answer lands in strings.md.
const pendingLengthAnswers = {
  'unit.perseus_slayer.name': 'Q7',
  'unit.priestess.name': 'Q7',
  'social.tab.shop': 'Q7',
};

/// T-DATA-6 results: failures and owner-pending warnings.
class ArbCheck {
  ArbCheck(this.issues, this.pending);
  final List<Issue> issues;
  final List<String> pending;
}

/// T-DATA-6: every string key the data uses exists in [arb], and no ARB
/// string is longer than its strings.md §1.4 limit.
ArbCheck validateArb(DataSet d, Map<String, dynamic> arb) {
  final issues = <Issue>[];
  final pending = <String>[];
  for (final key in usedStringKeys(d.files).toList()..sort()) {
    if (!arb.containsKey(arbId(key))) {
      issues.add(
        Issue(
          'T-DATA-6',
          'data key $key (ARB id ${arbId(key)}) is missing from app_en.arb',
        ),
      );
    }
  }
  // Map ARB ids back to keys through the @id description.
  for (final e in arb.entries) {
    if (e.key.startsWith('@')) continue;
    final meta = arb['@${e.key}'] as Map<String, dynamic>?;
    final key = meta?['description'] as String?;
    if (key == null) {
      issues.add(Issue('T-DATA-6', 'ARB entry ${e.key} has no @ metadata'));
      continue;
    }
    final text = e.value as String;
    final limit = lengthLimit(key, d.strings);
    if (limit == null || text.length <= limit) continue;
    final msg = '$key is ${text.length} characters (limit $limit): "$text"';
    final q = pendingLengthAnswers[key];
    if (q != null) {
      pending.add('$msg — waiting on handoff-check §3 $q');
    } else {
      issues.add(Issue('T-DATA-6', msg));
    }
  }
  return ArbCheck(issues, pending);
}

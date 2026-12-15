import 'package:json_schema/json_schema.dart';

import 'data_set.dart';
import 'string_keys.dart';

// Dart port of planning/tech/tools/validate_data.py (C7 §2, T-DATA-1…5).
// Keep the two in step: a check added to the Python validator gets added here.

// ---------------------------------------------------------------- the effect language (C3 §6)
const effectTypes = {
  'damage',
  'damage_ignore_def',
  'damage_ignore_shield',
  'chain',
  'multi_hit', //
  'splash', 'overflow', 'repeat_hit', 'heal', 'heal_from_damage', 'shield',
  'taunt', 'stun', 'freeze', 'petrify', 'silence', 'slow', 'burn', 'poison',
  'mark', 'status', 'buff', 'debuff', 'dispel_buffs', 'cleanse', 'energy',
  'energy_set', 'energy_start', 'execute', 'revive', 'survive_lethal',
  'summon', 'spawn', 'passive_stat', 'every_n', 'block_control', 'immune',
  'expose_back_row', 'scripted',
};
const enemyTargets = {
  'front', 'random', 'random_n', 'all', 'all_except_front', 'lowest_hp', //
  'highest_hp', 'highest_atk', 'highest_atk_n', 'back_most', 'front_row',
  'back_row', 'chain', 'chain_first', 'chain_next', 'adjacent', 'same',
  'attacker', 'marked', 'next_lowest_hp', 'enemy.all', 'enemy.allies',
};
const allyTargets = {
  'self', 'ally.all', 'ally.front_row', 'ally.back_row', 'ally.lowest_hp', //
  'ally.lowest_hp_pct', 'ally.least_energy', 'ally.adjacent',
  'ally.first_fallen', 'ally.revived', 'ally.random', 'ally.any',
  'ally.all_split', 'ally.slot_minion', 'ally.role.striker',
};
final targets = {...enemyTargets, ...allyTargets};
const stats = {
  'hp', 'atk', 'def', 'spd', 'crit', 'crit_dmg', 'energy_gain', 'healing', //
  'shield_given', 'shield_received', 'lifesteal', 'dodge',
  'damage_taken_reduction', 'damage_dealt', 'damage_vs_elite_boss',
  'ult_damage', 'ult_damage_vs_boss', 'taunt_duration', 'enemy_charge_rate',
  'all',
};
const scriptedHandlers = {'same_target_stack', 'death_roll', 'radiance_layers'};

/// Items a purchase may never grant (GDD §8, C5 §2). Offerings are sold
/// directly since 2026-12-13 (owner decision), so they are not on this list.
const firewallItems = {
  'fate_thread', 'essence', 'egg', 'raid_ticket', 'sigil', 'relic', 'crest', //
  'dust', 'core',
};

/// One problem found in the data, tagged with the C7 test id it fails.
class Issue {
  const Issue(this.test, this.message);
  final String test;
  final String message;
  @override
  String toString() => '[$test] $message';
}

/// An effect found while walking a data tree, with a path for messages.
typedef Found = ({Map<String, dynamic> effect, String where});

/// Every effect object anywhere under [node] (same rule as the Python
/// `walk_effects`: a map whose `type` is an effect type).
Iterable<Found> walkEffects(Object? node, String where) sync* {
  if (node is Map<String, dynamic>) {
    final t = node['type'];
    if (t is String && (effectTypes.contains(t) || t == 'bad')) {
      yield (effect: node, where: where);
    }
    for (final e in node.entries) {
      yield* walkEffects(e.value, '$where.${e.key}');
    }
  } else if (node is List) {
    for (var i = 0; i < node.length; i++) {
      yield* walkEffects(node[i], '$where[$i]');
    }
  }
}

class DataValidator {
  DataValidator(this.d);
  final DataSet d;
  final List<Issue> _issues = [];

  void _err(String test, String msg) => _issues.add(Issue(test, msg));

  /// Runs every check and returns the problems found (empty = data OK).
  List<Issue> run() {
    _issues.clear();
    _schemas();
    _effects();
    _units();
    _evolutions();
    _enemiesAndBosses();
    _wavesAndStages();
    _sums();
    _firewall();
    _musicAndPools();
    _soundMap();
    _stringKeys();
    return List.unmodifiable(_issues);
  }

  // ---------------------------------------------------------------- T-DATA-1
  void _schemas() {
    for (final e in d.schemas.entries) {
      final data = d.files[e.key];
      if (data == null) {
        _err('T-DATA-1', '${e.key}.json is missing');
        continue;
      }
      final schema = JsonSchema.create(e.value);
      final result = schema.validate(data);
      for (final error in result.errors) {
        _err(
          'T-DATA-1',
          '${e.key}.json schema: ${error.message} '
              'at ${error.instancePath}',
        );
      }
    }
  }

  // ---------------------------------------------------------------- T-DATA-2
  void _effects() {
    for (final name in const [
      'units',
      'pets',
      'blessings',
      'gear',
      'synergies',
      'bosses',
      'enemies',
    ]) {
      for (final f in walkEffects(d[name], name)) {
        final t = f.effect['target'];
        if (t != null && !targets.contains(t)) {
          _err('T-DATA-2', '${f.where}: unknown target $t');
        }
        final st = f.effect['stat'];
        if (const {
              'passive_stat',
              'buff',
              'debuff',
            }.contains(f.effect['type']) &&
            !stats.contains(st)) {
          _err('T-DATA-2', '${f.where}: unknown stat $st');
        }
        if (f.effect['type'] == 'scripted' &&
            !scriptedHandlers.contains(f.effect['handler'])) {
          _err('T-DATA-2', '${f.where}: unknown handler');
        }
      }
    }
  }

  List<Map<String, dynamic>> _list(String file, String key) =>
      (d[file][key] as List).cast<Map<String, dynamic>>();

  Map<String, Map<String, dynamic>> _byId(String file, String key) => {
    for (final x in _list(file, key)) x['id'] as String: x,
  };

  bool _hasString(Object? key) => key is String && d.strings.containsKey(key);

  List<Map<String, dynamic>> _skills(Map<String, dynamic> u) {
    final s = u['skills'] as Map<String, dynamic>;
    return [
      s['basic'] as Map<String, dynamic>,
      s['ultimate'] as Map<String, dynamic>,
      ...(s['passives'] as List).cast<Map<String, dynamic>>(),
    ];
  }

  void _units() {
    final units = _byId('units', 'units');
    final bosses = _byId('bosses', 'bosses');
    for (final MapEntry(key: uid, value: u) in units.entries) {
      final art = u['art'] as Map<String, dynamic>;
      for (final k in const ['sprite', 'showcase']) {
        if (art.containsKey(k) && !d.assetFiles.contains(art[k])) {
          _err('T-DATA-2', 'units.$uid: missing ${art[k]}');
        }
      }
      if (!_hasString(u['name_key'])) {
        _err('T-DATA-2', 'units.$uid: no strings row for ${u['name_key']}');
      }
      for (final sk in _skills(u)) {
        final vfx = sk['vfx'];
        if (vfx != null && !d.vfxIds.contains(vfx)) {
          _err(
            'T-DATA-2',
            'units.$uid.${sk['id']}: missing effect '
                'assets/vfx/$vfx',
          );
        }
      }
      final unlockBoss = (u['unlock'] as Map?)?['boss'];
      if (unlockBoss != null && !bosses.containsKey(unlockBoss)) {
        _err('T-DATA-2', 'units.$uid: unlock boss missing');
      }
      final evolvesTo = u['evolves_to'];
      if (evolvesTo != null && !units.containsKey(evolvesTo)) {
        _err('T-DATA-2', 'units.$uid: evolves_to missing');
      }
      if ((u['tier'] as int) >= 4 &&
          !art.containsKey('showcase') &&
          u['evolved'] != true) {
        _err(
          'T-DATA-2',
          'units.$uid: God/Primordial without a 256 px showcase',
        );
      }
      final cs = u['cutscene'] as Map?;
      if (cs != null && !d.vfxIds.contains(cs['signature_vfx'])) {
        _err('T-DATA-2', 'units.$uid: cutscene vfx missing');
      }
    }
    // ---------------------------------------------------------------- T-DATA-4
    final gods = units.values.where(
      (u) => u['tier'] == 4 && u['summonable'] == true,
    );
    final prims = units.values.where((u) => u['tier'] == 5);
    final summonable = units.values.where((u) => u['summonable'] == true);
    if (gods.length != 8) {
      _err('T-DATA-4', 'expected 8 summonable Gods, found ${gods.length}');
    }
    if (prims.length != 4) {
      _err('T-DATA-4', 'expected 4 Primordials, found ${prims.length}');
    }
    if (summonable.length != 24) {
      _err(
        'T-DATA-4',
        'expected 24 summonable units (GDD §5.3), '
            'found ${summonable.length}',
      );
    }
    final acts = (d['waves']['acts'] as List).cast<Map<String, dynamic>>();
    if (acts.length != 40) {
      _err('T-DATA-4', 'expected 40 acts, found ${acts.length}');
    }
    for (final act in acts) {
      final n = (act['waves'] as List).length;
      if (n != 15) _err('T-DATA-4', 'act ${act['id']}: $n waves, expected 15');
    }
  }

  void _evolutions() {
    final units = _byId('units', 'units');
    for (final e in _list('evolutions', 'evolutions')) {
      for (final k in const ['from', 'to']) {
        if (!units.containsKey(e[k])) {
          _err('T-DATA-2', 'evolutions: ${e[k]} not a unit');
        }
      }
      final vfx = e['vfx'];
      if (vfx != null && !d.vfxIds.contains(vfx)) {
        _err('T-DATA-2', 'evolutions ${e['to']}: missing $vfx');
      }
    }
  }

  void _enemiesAndBosses() {
    final enemies = _byId('enemies', 'enemies');
    for (final MapEntry(key: eid, value: e) in enemies.entries) {
      if (!d.assetFiles.contains(e['sprite'])) {
        _err('T-DATA-2', 'enemies.$eid: missing ${e['sprite']}');
      }
      if (!_hasString(e['name_key'])) {
        _err('T-DATA-2', 'enemies.$eid: no strings row');
      }
    }
    for (final MapEntry(key: bid, value: b) in _byId(
      'bosses',
      'bosses',
    ).entries) {
      if (!d.assetFiles.contains(b['sprite'])) {
        _err('T-DATA-2', 'bosses.$bid: missing ${b['sprite']}');
      }
      if (!_hasString(b['name_key'])) {
        _err('T-DATA-2', 'bosses.$bid: no strings row');
      }
      for (final m in (b['mechanics'] as List).cast<Map<String, dynamic>>()) {
        final vfx = m['vfx'];
        if (vfx != null && !d.vfxIds.contains(vfx)) {
          _err('T-DATA-2', 'bosses.$bid.${m['id']}: missing effect $vfx');
        }
        final warn = m['warn_key'];
        if (warn != null && !_hasString(warn)) {
          _err(
            'T-DATA-2',
            'bosses.$bid.${m['id']}: warn key $warn not in strings',
          );
        }
        for (final f in walkEffects(m, bid)) {
          if (f.effect['type'] == 'spawn' &&
              !enemies.containsKey(f.effect['enemy'])) {
            _err(
              'T-DATA-2',
              'bosses.$bid: spawns unknown ${f.effect['enemy']}',
            );
          }
        }
      }
    }
  }

  void _wavesAndStages() {
    final enemies = _byId('enemies', 'enemies');
    final bosses = _byId('bosses', 'bosses');
    for (final act
        in (d['waves']['acts'] as List).cast<Map<String, dynamic>>()) {
      for (final w in (act['waves'] as List).cast<Map<String, dynamic>>()) {
        final slots = (w['slots'] as List).cast<Map<String, dynamic>>();
        final at = 'waves.${act['id']} w${w['wave']}';
        if (slots.length < 3 || slots.length > 6) {
          _err('T-DATA-2', '$at: ${slots.length} slots');
        }
        final cells = [for (final s in slots) '${s['row']}/${s['pos']}'];
        final offGrid = slots.any(
          (s) =>
              !const {'front', 'back'}.contains(s['row']) ||
              !const {1, 2, 3}.contains(s['pos']),
        );
        if (cells.length != cells.toSet().length || offGrid) {
          _err('T-DATA-2', '$at: slots off the 2x3 grid (C2 §4)');
        }
        for (final s in slots) {
          final ref = s['enemy'] ?? s['boss'];
          if (!enemies.containsKey(ref) && !bosses.containsKey(ref)) {
            _err('T-DATA-2', '$at: unknown $ref');
            continue;
          }
          final enemy = s['enemy'];
          if (enemy != null && enemies[enemy]!['chapter'] != act['chapter']) {
            _err(
              'T-DATA-2',
              'waves.${act['id']}: $enemy not from chapter '
                  '${act['chapter']}',
            );
          }
        }
      }
    }
    final st = d['stages'];
    final lines = {
      for (final e in _list('evolutions', 'evolutions')) e['line'],
    };
    final legend = st['legend'] as Map<String, dynamic>;
    for (final s in (legend['stages'] as List).cast<Map<String, dynamic>>()) {
      if (!lines.contains(s['line'])) {
        _err('T-DATA-2', 'legend ${s['id']}: unknown line');
      }
    }
    for (final ch in (st['chapters'] as List).cast<Map<String, dynamic>>()) {
      for (final bg in [...(ch['bg'] as List), ch['boss_bg']]) {
        if (!d.assetFiles.contains('backgrounds/$bg.png')) {
          _err('T-DATA-2', 'chapter ${ch['id']}: missing $bg');
        }
      }
    }
    for (final r in (st['raids'] as List).cast<Map<String, dynamic>>()) {
      if (!bosses.containsKey(r['boss'])) {
        _err('T-DATA-2', 'raid ${r['id']}: unknown boss');
      }
    }
  }

  // ---------------------------------------------------------------- T-DATA-3
  void _sums() {
    bool isOne(Iterable<dynamic> xs) =>
        (xs.fold<num>(0, (a, b) => a + (b as num)) - 1.0).abs() <= 1e-9;
    final rates = (d['gacha']['tier_rates'] as Map).values;
    if (!isOne(rates)) {
      _err(
        'T-DATA-3',
        'gacha tier rates sum to '
            '${rates.fold<num>(0, (a, b) => a + (b as num))}',
      );
    }
    final rules = d['blessings']['rules'] as Map<String, dynamic>;
    if (!isOne((rules['rarity_odds'] as Map).values)) {
      _err('T-DATA-3', "Blessing rarity odds don't sum to 1");
    }
    final pets = d['pets'];
    for (final e in (pets['eggs'] as Map<String, dynamic>).entries) {
      if (!isOne(((e.value as Map)['pets'] as Map).values)) {
        _err('T-DATA-3', "egg ${e.key} weights don't sum to 1");
      }
    }
    for (final pet in (pets['pets'] as List).cast<Map<String, dynamic>>()) {
      final vfx = pet['vfx'];
      if (vfx != null && !d.vfxIds.contains(vfx)) {
        _err('T-DATA-2', 'pet ${pet['id']}: missing $vfx');
      }
    }
  }

  // ---------------------------------------------------------------- T-DATA-5
  void _firewall() {
    for (final prod in _list('shop', 'products')) {
      for (final g in (prod['grants'] as List).cast<Map<String, dynamic>>()) {
        if (firewallItems.contains(g['item'])) {
          _err(
            'T-DATA-5',
            'shop ${prod['id']}: grants firewall item ${g['item']}',
          );
        }
      }
    }
    final pass = d['rewards']['pass'] as Map<String, dynamic>;
    for (final t in (pass['tiers'] as List).cast<Map<String, dynamic>>()) {
      for (final g in (t['paid'] as List).cast<Map<String, dynamic>>()) {
        if (firewallItems.contains(g['item'])) {
          _err(
            'T-DATA-5',
            'pass tier ${t['tier']}: paid track grants ${g['item']}',
          );
        }
      }
    }
  }

  void _musicAndPools() {
    void walk(Object? o, String where) {
      if (o is Map<String, dynamic>) {
        for (final e in o.entries) {
          if (e.key == 'music' &&
              e.value is String &&
              !d.musicIds.contains(e.value)) {
            _err('T-DATA-2', '$where: music ${e.value} has no file');
          }
          walk(e.value, where);
        }
      } else if (o is List) {
        for (final v in o) {
          walk(v, where);
        }
      }
    }

    for (final f in const ['stages', 'world', 'events', 'rewards']) {
      if (d.files.containsKey(f)) walk(d[f], f);
    }
    final uids = _byId('units', 'units').keys.toSet();
    final pools = (d['gacha']['pools'] as Map<String, dynamic>?) ?? const {};
    for (final k in const ['launch_gods', 'tutorial_demigods']) {
      for (final uid in (pools[k] as List?) ?? const []) {
        if (!uids.contains(uid)) {
          _err('T-DATA-2', 'gacha pool $k: unknown unit $uid');
        }
      }
    }
  }

  void _soundMap() {
    final units = _list('units', 'units');
    final skillIds = {
      for (final u in units)
        for (final s in _skills(u)) s['id'],
    };
    final mechIds = {
      for (final b in _list('bosses', 'bosses'))
        for (final m
            in (b['mechanics'] as List? ?? const [])
                .cast<Map<String, dynamic>>())
          '${b['id']}.${m['id']}',
    };
    final petIds = {for (final pet in _list('pets', 'pets')) pet['id']};
    final sections = {
      'ultimates': skillIds,
      'passives': skillIds,
      'pets': petIds,
      'bosses': mechIds,
    };
    for (final MapEntry(key: sec, value: valid) in sections.entries) {
      final map = (d.soundMap[sec] as Map<String, dynamic>?) ?? const {};
      for (final MapEntry(key: k, value: v) in map.entries) {
        if (!valid.contains(k)) {
          _err('T-DATA-2', 'skill_sound_map $sec: unknown id $k');
        }
        for (final name in v is String ? [v] : (v as List).cast<String>()) {
          final variant = RegExp('^${RegExp.escape(name)}_\\d+\$');
          if (!d.sfxIds.contains(name) && !d.sfxIds.any(variant.hasMatch)) {
            _err('T-DATA-2', 'skill_sound_map $sec.$k: no sound $name');
          }
        }
      }
    }
  }

  /// Every string key the data uses resolves in `strings.json` (the same set
  /// `build_strings.py` checks). T-DATA-6 checks the same keys in the ARB.
  void _stringKeys() {
    for (final key in usedStringKeys(d.files)) {
      if (!d.strings.containsKey(key)) {
        _err(
          'T-DATA-2',
          'string key $key is used by the data but missing '
              'from strings.json (design/strings.md)',
        );
      }
    }
  }
}

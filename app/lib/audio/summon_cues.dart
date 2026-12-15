/// The rare-pull cutscene cue sheets of art/audio.md §5.1, as data.
///
/// Times are from the cutscene's first frame. `summon_god` /
/// `summon_primordial` / `summon_shiny` are music stingers; `bed_in` brings
/// the altar back; `heartbeat` is a code-made thump (see [CueKind.heartbeat]).
library;

enum CueKind {
  /// A sound effect from sfx_manifest.json.
  sfx,

  /// A music stinger (assets/audio/music).
  sting,

  /// The summon altar fading back in from its loop start (§5.1 `bed_in`).
  bedIn,

  /// The soft 55 Hz double thump "made in code" (§5.1). There is no file
  /// for it yet; the player skips it (open question).
  heartbeat,
}

class CueEvent {
  const CueEvent(
    this.atS,
    this.id, {
    this.gainDb = 0,
    this.cutAfterS,
    this.kind = CueKind.sfx,
  });

  final double atS;
  final String id;
  final double gainDb;

  /// "cut after": stop with a 0.08 s fade after this long.
  final double? cutAfterS;
  final CueKind kind;

  CueEvent withId(String newId) =>
      CueEvent(atS, newId, gainDb: gainDb, cutAfterS: cutAfterS, kind: kind);

  @override
  String toString() => '${atS.toStringAsFixed(2)} $id';
}

const _god = <CueEvent>[
  CueEvent(0.00, 'summon_invoke', gainDb: -3),
  CueEvent(0.00, 'cs_rune_circle', gainDb: -1),
  CueEvent(0.25, 'cs_motes_swirl', gainDb: -3),
  CueEvent(0.70, 'cs_rune_circle', gainDb: -8),
  CueEvent(0.90, 'cs_orb_charge', gainDb: 0),
  CueEvent(1.00, 'summon_build_2', gainDb: -5),
  CueEvent(1.70, 'ult_activate', gainDb: -3),
  CueEvent(1.85, 'cs_pillar_launch', gainDb: 0),
  CueEvent(1.85, 'ult_banner_whoosh', gainDb: -7),
  CueEvent(2.30, 'ascension_resolve', gainDb: -2),
  CueEvent(2.55, 'cs_storm_gather', gainDb: -2),
  CueEvent(2.85, 'atk_bolt_hit', gainDb: -1),
  CueEvent(3.25, 'atk_bolt_hit', gainDb: -1),
  CueEvent(3.65, 'ult_storm', gainDb: 0),
  CueEvent(4.05, 'ult_banner_whoosh', gainDb: -3),
  CueEvent(4.05, 'boss_telegraph_charge', gainDb: -9),
  CueEvent(4.35, 'badge_dot', gainDb: -2),
  CueEvent(4.65, 'dodge_whiff', gainDb: -4),
  CueEvent(4.85, 'summon_god', gainDb: 1, kind: CueKind.sting),
  CueEvent(4.85, 'chain_finisher_hit', gainDb: -2),
  CueEvent(4.95, 'ascension_resolve', gainDb: -7),
  CueEvent(4.95, 'elem_storm_hit', gainDb: -9),
  CueEvent(5.20, 'elem_storm_hit', gainDb: -11),
  CueEvent(5.20, 'cs_motes_swirl', gainDb: -6),
  CueEvent(5.75, 'ui_open', gainDb: -2),
  CueEvent(7.00, 'bed_in', gainDb: 4, kind: CueKind.bedIn),
];

const _primordial = <CueEvent>[
  CueEvent(0.00, 'summon_invoke', gainDb: -3),
  CueEvent(0.05, 'cs_colour_drain', gainDb: -1),
  CueEvent(0.40, 'cs_void_drone', gainDb: -5),
  CueEvent(0.50, 'heartbeat', gainDb: 3, kind: CueKind.heartbeat),
  CueEvent(0.50, 'cs_void_pulse', gainDb: -3),
  CueEvent(0.95, 'heartbeat', gainDb: 3, kind: CueKind.heartbeat),
  CueEvent(0.95, 'cs_void_pulse', gainDb: -3),
  CueEvent(1.40, 'cs_clock_appear', gainDb: -1),
  CueEvent(1.40, 'summon_build_3', gainDb: -5),
  CueEvent(1.50, 'cs_gears_grind', gainDb: -5, cutAfterS: 1.00),
  CueEvent(1.55, 'ui_scroll_tick', gainDb: -2),
  CueEvent(1.65, 'ui_scroll_tick', gainDb: -2),
  CueEvent(1.70, 'cs_rewind_whir', gainDb: -3, cutAfterS: 0.80),
  CueEvent(1.75, 'ui_scroll_tick', gainDb: -2),
  CueEvent(1.85, 'ui_scroll_tick', gainDb: -2),
  CueEvent(1.90, 'ui_scroll_tick', gainDb: -2),
  CueEvent(1.95, 'cs_focus_rush', gainDb: -5, cutAfterS: 0.55),
  CueEvent(1.95, 'ui_scroll_tick', gainDb: -2),
  CueEvent(2.00, 'ui_scroll_tick', gainDb: -2),
  CueEvent(2.05, 'cs_clock_tremble', gainDb: -4, cutAfterS: 0.45),
  CueEvent(2.05, 'ui_scroll_tick', gainDb: -2),
  CueEvent(2.05, 'ui_scroll_tick', gainDb: -2),
  CueEvent(2.10, 'ui_scroll_tick', gainDb: -2),
  CueEvent(2.15, 'ui_scroll_tick', gainDb: -2),
  CueEvent(2.15, 'ui_scroll_tick', gainDb: -2),
  CueEvent(2.20, 'ui_scroll_tick', gainDb: -2),
  CueEvent(2.20, 'ui_scroll_tick', gainDb: -2),
  CueEvent(2.25, 'ui_scroll_tick', gainDb: -2),
  CueEvent(2.30, 'ui_scroll_tick', gainDb: -2),
  CueEvent(2.30, 'ui_scroll_tick', gainDb: -2),
  CueEvent(2.35, 'ult_freeze_swell', gainDb: -1),
  CueEvent(2.35, 'ui_scroll_tick', gainDb: -2),
  CueEvent(2.35, 'ui_scroll_tick', gainDb: -2),
  CueEvent(2.40, 'ui_scroll_tick', gainDb: -2),
  CueEvent(2.50, 'st_slow', gainDb: -3),
  CueEvent(2.55, 'cs_colour_drain', gainDb: -6),
  CueEvent(2.65, 'st_shield_break', gainDb: -2),
  CueEvent(2.85, 'st_shield_break', gainDb: -1),
  CueEvent(3.05, 'st_shield_break', gainDb: 0),
  CueEvent(3.10, 'cs_glass_tinkle', gainDb: -2),
  CueEvent(3.40, 'boss_heavy_impact', gainDb: 0),
  CueEvent(3.40, 'summon_primordial', gainDb: 1, kind: CueKind.sting),
  CueEvent(3.40, 'cs_shards_fly', gainDb: -1),
  CueEvent(3.50, 'cs_void_swirl', gainDb: -5),
  CueEvent(4.00, 'cs_void_swirl', gainDb: -7),
  CueEvent(4.00, 'cs_void_drone', gainDb: -8),
  CueEvent(4.10, 'cs_eyes_flare', gainDb: -3),
  CueEvent(4.30, 'boss_telegraph_warn', gainDb: -9),
  CueEvent(5.00, 'cs_eyes_flare', gainDb: -1),
  CueEvent(5.00, 'cs_focus_rush', gainDb: -4),
  CueEvent(5.20, 'ult_banner_whoosh', gainDb: -1),
  CueEvent(5.20, 'atk_blade_swing', gainDb: -2),
  CueEvent(5.60, 'hit_crit', gainDb: -2),
  CueEvent(5.60, 'ult_abyss', gainDb: -4),
  CueEvent(5.60, 'cs_cut_sizzle', gainDb: -2),
  CueEvent(5.90, 'boss_heavy_impact', gainDb: -3),
  CueEvent(5.90, 'cs_light_pour', gainDb: -1),
  CueEvent(6.40, 'cs_dark_aura', gainDb: -4),
  CueEvent(6.40, 'cs_debris_rise', gainDb: -5),
  CueEvent(6.50, 'cs_gears_grind', gainDb: -14),
  CueEvent(7.45, 'chain_finisher_hit', gainDb: -1),
  CueEvent(7.50, 'cs_motes_swirl', gainDb: -8),
  CueEvent(8.00, 'cs_dark_aura', gainDb: -10),
  CueEvent(8.60, 'ui_open', gainDb: -2),
  CueEvent(8.60, 'cs_dark_aura', gainDb: -7),
  CueEvent(8.80, 'cs_motes_swirl', gainDb: -7),
  CueEvent(9.50, 'bed_in', gainDb: 4, kind: CueKind.bedIn),
];

/// Builds a cue sheet. Every God (or Primordial) uses the same sheet
/// (§5.1); the letter ticks follow the name length and the star notes the
/// star count, 0.1 s apart. The sample sheets are Zeus (storm, 4 letters,
/// 4 stars) and Kronos (abyss, 6 letters, 5 stars); the element ultimate
/// and element hits follow the unit's element.
///
/// OPEN QUESTION: "the unit's signature beat swaps to its own ultimate's
/// sounds" is not specified beyond Zeus's lightning; those beats are kept.
List<CueEvent> cutsceneSheet({
  required bool primordial,
  String? element,
  int? nameLength,
  int? stars,
  bool shiny = false,
}) {
  final base = primordial ? _primordial : _god;
  final sampleElement = primordial ? 'abyss' : 'storm';
  final el = element ?? sampleElement;
  final letters = nameLength ?? (primordial ? 6 : 4);
  final notes = (stars ?? (primordial ? 5 : 4)).clamp(1, 6);
  final tickStart = primordial ? 8.85 : 6.00;
  final noteStart = primordial ? 9.55 : 6.50;

  final out = <CueEvent>[
    for (final c in base)
      c.id == 'ult_$sampleElement'
          ? c.withId('ult_$el')
          : c.id == 'elem_${sampleElement}_hit'
          ? c.withId('elem_${el}_hit')
          : c,
    for (var i = 0; i < letters; i++)
      CueEvent(_r(tickStart + i * 0.1), 'ui_text_tick', gainDb: 2),
    for (var i = 0; i < notes; i++)
      CueEvent(_r(noteStart + i * 0.1), 'chain_link_${i + 1}', gainDb: -4),
  ];
  if (shiny) {
    // §5.1: shiny adds summon_shiny on the reveal and the sparkle 0.1 s on.
    final reveal = primordial ? 3.40 : 4.85;
    out
      ..add(CueEvent(reveal, 'summon_shiny', kind: CueKind.sting))
      ..add(CueEvent(_r(reveal + 0.1), 'summon_shiny_sparkle'));
  }
  out.sort((a, b) => a.atS.compareTo(b.atS));
  return out;
}

double _r(double v) => (v * 100).round() / 100;

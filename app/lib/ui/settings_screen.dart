import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../app.dart';
import '../audio/audio_service.dart';
import '../audio/audio_settings.dart';
import '../core/boot.dart';
import '../core/haptics.dart';
import '../save/summon_settings.dart';
import '../state/game.dart';
import 'kit.dart';
import 'screen_frame.dart';

/// Settings sections, in nav order (ui-spec §6.14, mockup 21).
enum SettingsSection {
  sound,
  display,
  notifications,
  account,
  privacy,
  chat,
  support,
  delete,
}

/// Sections whose settings exist in this build. The others show their tab
/// (strings.md has every `settings.sec.*`) but cannot be opened until
/// their systems are built: notifications (FCM), account and delete (sign
/// in), privacy and support (web pages), chat.
const settingsOpenSections = {SettingsSection.sound, SettingsSection.display};

/// Damage numbers over enemies (`settings.damage_numbers`).
enum DamageNumbers { on, critsOnly, off }

/// Ultimate cut-ins (`settings.cutins`).
enum Cutins { all, firstPerWave, off }

/// The Display section's client-only settings (ui-spec §6.14), stored in
/// shared_preferences. Read them through [DisplaySettings.instance].
@immutable
class DisplaySettings {
  const DisplaySettings({
    this.largeText = false,
    this.reduceFlashing = false,
    this.damageNumbers = DamageNumbers.on,
    this.cutins = Cutins.all,
    this.leftHanded = false,
    this.batterySaver = false,
    this.showTips = true,
  });

  final bool largeText;
  final bool reduceFlashing;
  final DamageNumbers damageNumbers;
  final Cutins cutins;
  final bool leftHanded;
  final bool batterySaver;
  final bool showTips;

  /// The current settings; listen for changes. [load] fills it from
  /// storage.
  static final instance = ValueNotifier<DisplaySettings>(
    const DisplaySettings(),
  );

  static const kLargeText = 'display.large_text';
  static const kReduceFlashing = 'display.reduce_flashing';
  static const kDamageNumbers = 'display.damage_numbers';
  static const kCutins = 'display.cutins';
  static const kLeftHanded = 'display.left_handed';
  static const kBatterySaver = 'display.battery_saver';
  static const kShowTips = 'display.show_tips';

  static bool _loaded = false;

  /// Reads the stored settings into [instance] (once).
  static Future<DisplaySettings> load() async {
    if (_loaded) return instance.value;
    try {
      final p = await SharedPreferences.getInstance();
      const d = DisplaySettings();
      T pick<T extends Enum>(List<T> values, String? name, T fallback) =>
          values.where((v) => v.name == name).firstOrNull ?? fallback;
      instance.value = DisplaySettings(
        largeText: p.getBool(kLargeText) ?? d.largeText,
        reduceFlashing: p.getBool(kReduceFlashing) ?? d.reduceFlashing,
        damageNumbers: pick(
          DamageNumbers.values,
          p.getString(kDamageNumbers),
          d.damageNumbers,
        ),
        cutins: pick(Cutins.values, p.getString(kCutins), d.cutins),
        leftHanded: p.getBool(kLeftHanded) ?? d.leftHanded,
        batterySaver: p.getBool(kBatterySaver) ?? d.batterySaver,
        showTips: p.getBool(kShowTips) ?? d.showTips,
      );
      _loaded = true;
    } catch (_) {
      // No storage (tests without a mock): keep the defaults.
    }
    return instance.value;
  }

  /// Sets [s] as current and stores it.
  static Future<void> save(DisplaySettings s) async {
    instance.value = s;
    _loaded = true;
    try {
      final p = await SharedPreferences.getInstance();
      await p.setBool(kLargeText, s.largeText);
      await p.setBool(kReduceFlashing, s.reduceFlashing);
      await p.setString(kDamageNumbers, s.damageNumbers.name);
      await p.setString(kCutins, s.cutins.name);
      await p.setBool(kLeftHanded, s.leftHanded);
      await p.setBool(kBatterySaver, s.batterySaver);
      await p.setBool(kShowTips, s.showTips);
    } catch (_) {
      // Stored next time; the value already applies.
    }
  }

  /// Forgets the loaded state (tests).
  @visibleForTesting
  static void reset() {
    _loaded = false;
    instance.value = const DisplaySettings();
  }

  DisplaySettings copyWith({
    bool? largeText,
    bool? reduceFlashing,
    DamageNumbers? damageNumbers,
    Cutins? cutins,
    bool? leftHanded,
    bool? batterySaver,
    bool? showTips,
  }) => DisplaySettings(
    largeText: largeText ?? this.largeText,
    reduceFlashing: reduceFlashing ?? this.reduceFlashing,
    damageNumbers: damageNumbers ?? this.damageNumbers,
    cutins: cutins ?? this.cutins,
    leftHanded: leftHanded ?? this.leftHanded,
    batterySaver: batterySaver ?? this.batterySaver,
    showTips: showTips ?? this.showTips,
  );
}

/// Settings (ui-spec §6.14, mockup 21): the eight section tabs on the left,
/// the open section's rows on the right and the version line under them.
class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({
    super.key,
    this.passActive = false,
    this.initialSection = SettingsSection.sound,
  });

  /// Season pass owned (Summon Skip row). No purchases exist yet (M9).
  final bool passActive;

  final SettingsSection initialSection;

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

/// Slider steps (one haptic tick per step, art/audio.md §7).
const settingsSliderSteps = 10;

// Mockup 21 palette (kit3.css) not in kit.dart.
const _navy = Color(0xFF1B2350);
const _n4 = Color(0xFF847C96);
const _n5 = Color(0xFFB3ABC0);
const _g1 = Color(0xFF9A6A1C);
const _g2 = Color(0xFFD4A02A);
const _f3 = Color(0xFFFF9A3C);
const _n1 = Color(0xFF1F1A2E);

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  late final GameModel g = ref.read(gameProvider);
  late final Strings t = ref.read(stringsProvider);
  late SettingsSection _section =
      settingsOpenSections.contains(widget.initialSection)
      ? widget.initialSection
      : SettingsSection.sound;

  static const _row = 48.0;

  /// Kept 0: on the Q59 grid (always 960 wide) rows keep the mockup width.
  final double _ex = 0;

  SummonSettings get _ss => g.s.summonSettings;
  DisplaySettings get _ds => DisplaySettings.instance.value;

  @override
  void initState() {
    super.initState();
    DisplaySettings.load().then((_) {
      if (mounted) setState(() {});
    });
  }

  void _setDisplay(DisplaySettings s) {
    DisplaySettings.save(s);
    setState(() {});
  }

  List<Widget Function(double x, double y)> _soundRows() {
    final a = AudioService.instance.settings;
    return [
      (x, y) => _rowFrame(
        x,
        y,
        title: t('settings.music'),
        control: _Slider(
          key: const ValueKey('settings.music'),
          value: a.music,
          onChanged: (v) => _setAudio(a.copyWith(music: v)),
        ),
      ),
      (x, y) => _rowFrame(
        x,
        y,
        title: t('settings.effects'),
        control: _Slider(
          key: const ValueKey('settings.effects'),
          value: a.effects,
          onChanged: (v) => _setAudio(a.copyWith(effects: v)),
        ),
      ),
      (x, y) => _rowFrame(
        x,
        y,
        title: t('settings.summon_cutscenes'),
        control: _Segments(
          options: [
            (
              CutsceneMode.always,
              t('settings.summon_cutscenes.always'),
              const ValueKey('settings.cutscenes.always'),
            ),
            (
              CutsceneMode.newUnitsOnly,
              t('settings.summon_cutscenes.new'),
              const ValueKey('settings.cutscenes.new'),
            ),
          ],
          selected: _ss.cutscenes,
          onSelect: (m) => setState(() {
            _ss.cutscenes = m;
            g.commit();
          }),
        ),
      ),
      if (widget.passActive)
        (x, y) => _rowFrame(
          x,
          y,
          title: t('settings.summon_skip'),
          sub: t('settings.summon_skip.desc'),
          control: SettingsToggle(
            key: const ValueKey('settings.summon_skip'),
            on: _ss.summonSkip,
            onChanged: (v) => setState(() {
              _ss.summonSkip = v;
              g.commit();
            }),
          ),
        ),
    ];
  }

  /// Display rows in mockup 21's order. The clip-mode guide row waits for
  /// clip mode.
  List<Widget Function(double x, double y)> _displayRows() {
    final d = _ds;
    Widget Function(double, double) toggle(
      String key,
      bool on,
      DisplaySettings Function(bool v) set,
    ) =>
        (x, y) => _rowFrame(
          x,
          y,
          title: t('settings.$key'),
          sub: t('settings.$key.sub'),
          control: SettingsToggle(
            key: ValueKey('settings.$key'),
            on: on,
            onChanged: (v) => _setDisplay(set(v)),
          ),
        );
    return [
      toggle('large_text', d.largeText, (v) => _ds.copyWith(largeText: v)),
      toggle(
        'reduce_flashing',
        d.reduceFlashing,
        (v) => _ds.copyWith(reduceFlashing: v),
      ),
      (x, y) => _rowFrame(
        x,
        y,
        title: t('settings.damage_numbers'),
        sub: t('settings.damage_numbers.sub'),
        control: _Segments(
          options: [
            for (final (v, k) in const [
              (DamageNumbers.on, 'on'),
              (DamageNumbers.critsOnly, 'crits'),
              (DamageNumbers.off, 'off'),
            ])
              (v, t('settings.opt.$k'), ValueKey('settings.damage.$k')),
          ],
          selected: d.damageNumbers,
          onSelect: (v) => _setDisplay(_ds.copyWith(damageNumbers: v)),
        ),
      ),
      (x, y) => _rowFrame(
        x,
        y,
        title: t('settings.cutins'),
        sub: t('settings.cutins.sub'),
        control: _Segments(
          options: [
            for (final (v, k) in const [
              (Cutins.all, 'all'),
              (Cutins.firstPerWave, 'first_wave'),
              (Cutins.off, 'off'),
            ])
              (v, t('settings.opt.$k'), ValueKey('settings.cutins.$k')),
          ],
          selected: d.cutins,
          onSelect: (v) => _setDisplay(_ds.copyWith(cutins: v)),
        ),
      ),
      toggle('left_handed', d.leftHanded, (v) => _ds.copyWith(leftHanded: v)),
      toggle('battery', d.batterySaver, (v) => _ds.copyWith(batterySaver: v)),
      (x, y) => _rowFrame(
        x,
        y,
        title: t('settings.tips'),
        sub: t('settings.tips.sub'),
        control: SettingsToggle(
          key: const ValueKey('settings.tips'),
          on: d.showTips,
          onChanged: (v) => _setDisplay(_ds.copyWith(showTips: v)),
        ),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final rows = _section == SettingsSection.display
        ? _displayRows()
        : _soundRows();
    return ScreenFrame.grid(
      title: t('settings.title'),
      g: g,
      gridBuilder: (grid) {
        // Q59: the nav and the section panel run from the header to the
        // bottom margin. Below 540 the nav tabs tighten (42 tall, 50 apart
        // at 540; 36 and 40 at 432) and the rows scroll above the version
        // line, which keeps to the bottom edge; above 540 the mockup's
        // layout is centred under the header.
        final s = grid.shortBy.clamp(0.0, 108.0);
        final k = s / 108;
        final dy = ((grid.height - UiStage.gridH) / 2).clamp(
          0.0,
          double.infinity,
        );
        final frameH = 456 - s;
        final tabH = (42 - 6 * k).roundToDouble();
        final tabPitch = (50 - 10 * k).roundToDouble();
        final version = 508 - s + dy;
        final rowsTop = 122 + dy;
        final rowsH = version - 6 - rowsTop;
        final contentH = rows.isEmpty ? 0.0 : _row * rows.length - 4;
        return [
          Positioned(
            left: 16,
            top: 76 + dy,
            child: Kit(
              Kit.built('set_nav_220x456'),
              width: 220,
              height: frameH,
            ),
          ),
          for (final (i, sec) in SettingsSection.values.indexed)
            Positioned(
              left: 30,
              top: 90 + tabPitch * i + dy,
              child: _NavTab(
                key: ValueKey('settings.sec.${sec.name}'),
                label: t('settings.sec.${sec.name}'),
                selected: sec == _section,
                danger: sec == SettingsSection.delete,
                height: tabH,
                onTap: settingsOpenSections.contains(sec) && sec != _section
                    ? () {
                        AudioService.instance.ui.tap();
                        setState(() => _section = sec);
                      }
                    : null,
              ),
            ),
          Positioned(
            key: const ValueKey('settings.panel'),
            left: 244,
            top: 76 + dy,
            child: Kit(
              Kit.built('set_main_700x456'),
              width: 700,
              height: frameH,
            ),
          ),
          Positioned(
            left: 262,
            top: 90 + dy,
            child: DefaultTextStyle.merge(
              style: const TextStyle(letterSpacing: 0.5),
              child: PixText(
                t('settings.sec.${_section.name}'),
                size: 16,
                color: gold,
              ),
            ),
          ),
          Positioned(
            key: const ValueKey('settings.rows'),
            left: 260,
            top: rowsTop,
            width: 668,
            height: rowsH,
            child: ClipRect(
              child: SingleChildScrollView(
                key: ValueKey('settings.rows.${_section.name}'),
                child: SizedBox(
                  width: 668,
                  height: contentH,
                  child: Stack(
                    children: [
                      for (final (i, row) in rows.indexed) row(0, _row * i),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            key: const ValueKey('settings.version'),
            left: 244,
            width: 700,
            top: version,
            height: 14,
            child: Center(
              child: PixText(
                t('settings.version', {'version': appVersion, 'id': '-'}),
                size: 9,
                color: _n4,
                upper: false,
                outline: false,
              ),
            ),
          ),
        ];
      },
    );
  }

  Future<void> _setAudio(AudioSettings s) async {
    await AudioService.instance.updateSettings(s);
    if (mounted) setState(() {});
  }

  /// A 668 × 44 row (wider by [_ex] on wider phones): title (12, outlined)
  /// over the grey sub-line (9, no outline), centred as a column with a 5
  /// gap; the control's right edge 16 in from the row's (x 912 on the grid).
  Widget _rowFrame(
    double x,
    double y, {
    required String title,
    String? sub,
    required Widget control,
  }) => Positioned(
    left: x,
    top: y,
    child: SizedBox(
      width: 668 + _ex,
      height: 44,
      child: Stack(
        children: [
          Positioned.fill(
            child: WideKit(
              Kit.built('set_row_668x44'),
              srcWidth: 668,
              width: 668 + _ex,
              height: 44,
            ),
          ),
          Positioned(
            left: 14,
            top: 0,
            bottom: 0,
            width: 380,
            // The kit's label letter spacing, 0.5 (`.L`).
            child: DefaultTextStyle.merge(
              style: const TextStyle(letterSpacing: 0.5),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PixText(title, size: 12, upper: false),
                  if (sub != null) ...[
                    const SizedBox(height: 5),
                    PixText(
                      sub,
                      size: 9,
                      color: _n5,
                      upper: false,
                      outline: false,
                    ),
                  ],
                ],
              ),
            ),
          ),
          Positioned(
            right: 16,
            top: 0,
            bottom: 0,
            child: Center(child: control),
          ),
        ],
      ),
    ),
  );
}

/// The extra width a full screen gains on a phone wider than 16:9 (ui-spec
/// §5.1: "Wider phones: content stretches to the full width"): `w − 960`,
/// rounded down to an even number of units so widened frames keep their
/// 2-unit marble pattern (see [WideKit]). 0 on the 960 grid.
double wideExtra(double w) =>
    w <= UiStage.gridW ? 0 : ((w - UiStage.gridW) / 2).floorToDouble() * 2;

/// A fixed-size frame bitmap ([srcWidth] × [height] grid units) drawn
/// [width] wide without stretching its pixels (rule 8): whole copies of the
/// bitmap side by side, each clipped so the seams fall in the frame's
/// repeating middle, [inset] or more from either end. The frames' middles
/// repeat every 1 or 2 columns, so with even offsets (see [wideExtra]) the
/// seams do not show. At [srcWidth] it is the plain [Kit].
class WideKit extends StatelessWidget {
  const WideKit(
    this.path, {
    super.key,
    required this.srcWidth,
    required this.width,
    required this.height,
    this.inset = 32,
  });

  final String path;
  final double srcWidth;
  final double width;
  final double height;
  final double inset;

  /// Where each copy starts (grid units from the left edge).
  static List<double> copyOffsets(double srcWidth, double width, double inset) {
    final extra = width - srcWidth;
    if (extra <= 0) return const [0];
    // Largest even step that keeps every seam inside the repeating middle.
    final step = ((srcWidth - 2 * inset) / 2).floorToDouble() * 2;
    final out = <double>[0];
    while (out.last + step < extra) {
      out.add(out.last + step);
    }
    out.add(extra);
    return out;
  }

  @override
  Widget build(BuildContext context) {
    if (width <= srcWidth) {
      return Kit(path, width: width, height: height);
    }
    final offsets = copyOffsets(srcWidth, width, inset);
    return SizedBox(
      width: width,
      height: height,
      child: Stack(
        children: [
          for (final (i, o) in offsets.indexed)
            () {
              final from = i == 0 ? 0.0 : o + inset;
              final to = i == offsets.length - 1
                  ? width
                  : offsets[i + 1] + inset;
              return Positioned(
                left: from,
                top: 0,
                width: to - from,
                height: height,
                child: ClipRect(
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Positioned(
                        left: o - from,
                        top: 0,
                        width: srcWidth,
                        height: height,
                        child: Kit(path, width: srcWidth, height: height),
                      ),
                    ],
                  ),
                ),
              );
            }(),
        ],
      ),
    );
  }
}

/// A flat nav tab (mockup 21): 192 × [height] (42 on the mockup), navy with a 2 ink border and a
/// 12 px n6 label, or gold-filled with an ink label when selected; Delete
/// account reads in f3.
class _NavTab extends StatelessWidget {
  const _NavTab({
    super.key,
    required this.label,
    required this.selected,
    required this.danger,
    this.height = 42,
    this.onTap,
  });

  final String label;
  final bool selected;
  final bool danger;
  final double height;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      width: 192,
      height: height,
      decoration: BoxDecoration(
        color: selected ? _g2 : _navy,
        border: Border.all(color: ink, width: 2),
      ),
      alignment: Alignment.center,
      child: PixText(
        label,
        size: 12,
        color: selected ? ink : (danger ? _f3 : textLight),
      ),
    ),
  );
}

/// A stepped volume slider: bronze track, gold fill, value in percent.
class _Slider extends StatelessWidget {
  const _Slider({super.key, required this.value, required this.onChanged});

  final double value;
  final ValueChanged<double> onChanged;

  static const _w = 200.0;

  void _at(double dx) {
    final step = (dx / _w * settingsSliderSteps).round().clamp(
      0,
      settingsSliderSteps,
    );
    final v = step / settingsSliderSteps;
    if (v == value) return;
    Haptics.instance.play(HapticEvent.selection);
    onChanged(v);
  }

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (d) => _at(d.localPosition.dx),
        onHorizontalDragUpdate: (d) => _at(d.localPosition.dx),
        child: SizedBox(
          width: _w,
          height: 24,
          child: Center(
            child: Container(
              width: _w,
              height: 12,
              decoration: BoxDecoration(
                color: _n1,
                border: Border.all(color: const Color(0xFFB98B3E), width: 2),
              ),
              alignment: Alignment.centerLeft,
              child: FractionallySizedBox(
                widthFactor: value.clamp(0.0, 1.0),
                heightFactor: 1,
                child: const ColoredBox(color: goldDone),
              ),
            ),
          ),
        ),
      ),
      SizedBox(
        width: 44,
        child: Align(
          alignment: Alignment.centerRight,
          child: NumText('${(value * 100).round()}', size: 12),
        ),
      ),
    ],
  );
}

/// Segmented choice (mockup 21): flat 102 × 26 boxes 2 apart with a 2 ink
/// border; the selected one gold with a 10 px ink label, the others navy
/// with an outlined n5 label.
class _Segments<T> extends StatelessWidget {
  const _Segments({
    required this.options,
    required this.selected,
    required this.onSelect,
  });

  final List<(T, String, Key)> options;
  final T selected;
  final ValueChanged<T> onSelect;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      for (final (i, (v, label, key)) in options.indexed) ...[
        if (i > 0) const SizedBox(width: 2),
        GestureDetector(
          key: key,
          onTap: () {
            if (v == selected) return;
            Haptics.instance.play(HapticEvent.selection);
            AudioService.instance.ui.tap();
            onSelect(v);
          },
          child: Container(
            width: 102,
            height: 26,
            decoration: BoxDecoration(
              color: v == selected ? _g2 : _navy,
              border: Border.all(color: ink, width: 2),
            ),
            alignment: Alignment.center,
            child: PixText(
              label,
              size: 10,
              upper: false,
              color: v == selected ? ink : _n5,
            ),
          ),
        ),
      ],
    ],
  );
}

/// On/off switch (mockups 07 and 21): 40 × 20, green track when on (n1
/// off), 2 ink border with a 1 px g1 line inside it, and a 13 × 12 gold
/// knob with an ink border, 2 in from the left when off, 21 when on.
class SettingsToggle extends StatelessWidget {
  const SettingsToggle({super.key, required this.on, required this.onChanged});

  final bool on;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: () {
      Haptics.instance.play(HapticEvent.selection);
      AudioService.instance.ui.tap();
      onChanged(!on);
    },
    child: SettingsToggleFace(on: on),
  );
}

/// The look of [SettingsToggle], without the tap.
class SettingsToggleFace extends StatelessWidget {
  const SettingsToggleFace({super.key, required this.on});

  final bool on;

  @override
  Widget build(BuildContext context) => Container(
    width: 40,
    height: 20,
    decoration: BoxDecoration(
      color: on ? leaf2 : _n1,
      border: Border.all(color: ink, width: 2),
    ),
    child: Stack(
      children: [
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(border: Border.all(color: _g1)),
          ),
        ),
        Positioned(
          left: on ? 21 : 2,
          top: 2,
          child: Container(
            width: 15,
            height: 14,
            decoration: BoxDecoration(
              color: gold,
              border: Border.all(color: ink),
            ),
          ),
        ),
      ],
    ),
  );
}

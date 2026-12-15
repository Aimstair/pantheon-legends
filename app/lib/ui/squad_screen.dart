import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_sim/pl_sim.dart';

import '../app.dart';
import '../core/boot.dart';
import '../save/player_save.dart';
import '../state/game_units.dart';
import 'auto_release_modal.dart';
import 'bag_screen.dart';
import 'helper_picker.dart';
import 'kit.dart';
import 'portrait_tile.dart';
import 'preview_all.dart';
import 'screen_frame.dart';
import 'unit_detail_screen.dart';
import 'wide_panel.dart';

export 'portrait_tile.dart' show rosterFaceOffset, rosterTileArt;

// Mockup 05 palette (screens/src/05-squad.html).
const _n1 = Color(0xFF2A2440);
const _n4 = Color(0xFF847C96);
const _n5 = Color(0xFFB3ABC0);
const _leaf3 = leaf3;
const _g2 = Color(0xFFD4A02A);
const _g3 = Color(0xFFF2D065);
const _leaf2 = Color(0xFF5BB04A);
const _brown = Color(0xFF5E3D0F);
const _brownMid = Color(0xFF6B3A2A);
const _brownInk = Color(0xFF3D2219);
const _copper = Color(0xFFC98A5E);

/// A label the way the mockups set it: Pixelify Sans 600 with every run of
/// digits in Silkscreen (`.L` with `.N` spans, ui-spec §2.1). Sizes take
/// the grid's Large-text step ([UiGrid.textSize]) on wide phones.
Widget _mixed(
  String text, {
  required double size,
  required Color color,
  bool upper = true,
  bool outline = true,
  double? digitSize,
  Color? digitColor,
  TextAlign align = TextAlign.center,
  FontWeight weight = FontWeight.w600,
  double? firstDigitSize,
}) => Builder(
  builder: (context) {
    final grid = UiGrid.maybeOf(context);
    double ts(double v) => grid?.textSize(v) ?? v;
    final s = upper ? text.toUpperCase() : text;
    final shadows = outline
        ? const [
            Shadow(color: ink, offset: Offset(1, 0)),
            Shadow(color: ink, offset: Offset(-1, 0)),
            Shadow(color: ink, offset: Offset(0, 1)),
            Shadow(color: ink, offset: Offset(0, -1)),
          ]
        : null;
    final word = TextStyle(
      fontFamily: 'PixelifySans',
      fontWeight: weight,
      letterSpacing: 0.5,
    );
    final digits = TextStyle(
      fontFamily: 'Silkscreen',
      letterSpacing: 0,
      fontSize: digitSize == null ? null : ts(digitSize),
      color: digitColor,
    );
    final spans = <TextSpan>[];
    var at = 0;
    for (final m in RegExp(r'[\d.]+[KM%]?').allMatches(s)) {
      if (m.start > at) {
        spans.add(TextSpan(text: s.substring(at, m.start), style: word));
      }
      spans.add(
        TextSpan(
          text: m[0],
          style: firstDigitSize != null && spans.length <= 1
              ? digits.copyWith(fontSize: ts(firstDigitSize))
              : digits,
        ),
      );
      at = m.end;
    }
    if (at < s.length) spans.add(TextSpan(text: s.substring(at), style: word));
    return Text.rich(
      TextSpan(children: spans),
      textAlign: align,
      maxLines: 1,
      softWrap: false,
      style: TextStyle(
        fontSize: ts(size),
        height: 1.0,
        color: color,
        shadows: shadows,
      ),
    );
  },
);

/// Squad (ui-spec §6.3 "Frieze & Scroll", mockup 05; grid positions from
/// screens/src/05-squad.html): the frieze with the four units on the ledge
/// and Equip Best, the roster of unit cards, and the detail scroll for the
/// chosen unit with Swap in and Upgrade. Pops `true` when the player should
/// fight.
class SquadScreen extends ConsumerStatefulWidget {
  const SquadScreen({super.key, this.onTutorialLevelUp});

  /// ftue T7: called after the tutorial's level up (Home turns on T8).
  final VoidCallback? onTutorialLevelUp;

  @override
  ConsumerState<SquadScreen> createState() => _SquadScreenState();
}

class _SquadScreenState extends ConsumerState<SquadScreen> {
  late final g = ref.read(gameProvider);
  late final Strings t = ref.read(stringsProvider);
  int? _selected;
  Slot? _target;

  /// Frieze order, left to right (ui-spec §6.3).
  static const _order = [Slot.bl, Slot.br, Slot.fl, Slot.fr];

  void _tutorialLevelled() {
    if (g.s.tutorial == TutorialStep.levelUp) widget.onTutorialLevelUp?.call();
  }

  Future<void> _openDetail(int iid) async {
    final full = await Navigator.of(context).push<int>(
      MaterialPageRoute(
        builder: (_) => UnitDetailScreen(
          iid: iid,
          tutorialPointer: g.s.tutorial == TutorialStep.levelUp,
          onTutorialLevelUp: _tutorialLevelled,
        ),
      ),
    );
    if (!mounted) return;
    setState(() {
      // Squad full on "Add to squad": pick the slot to replace next.
      if (full != null) _selected = full;
    });
  }

  static const _slotKey = {
    Slot.fl: 'squad.slot.front_l',
    Slot.fr: 'squad.slot.front_r',
    Slot.bl: 'squad.slot.back_l',
    Slot.br: 'squad.slot.back_r',
  };

  void _equipBest() {
    g.equipBestSquad();
    if (g.s.tutorial == TutorialStep.equipBest) {
      g.advanceTutorial(TutorialStep.fight);
    }
    setState(() {});
  }

  void _close() => Navigator.of(context).pop(g.s.squad.isNotEmpty);

  /// Squad members first in frieze order, then rarest (tier), then level.
  List<OwnedUnit> _roster() {
    final inSquad = [
      for (final s in _order)
        if (g.s.squad[s] != null) g.s.squad[s]!,
    ];
    int tier(OwnedUnit u) => g.content.unitById[u.unitId]!.tier;
    return [...g.s.roster]..sort((a, b) {
      final ia = inSquad.indexOf(a.iid), ib = inSquad.indexOf(b.iid);
      if (ia != ib) {
        if (ia < 0) return 1;
        if (ib < 0) return -1;
        return ia.compareTo(ib);
      }
      final tr = tier(b).compareTo(tier(a));
      return tr != 0 ? tr : b.level.compareTo(a.level);
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _close();
      },
      child: ScreenFrame.tall(
        title: t('squad.title'),
        g: g,
        onBack: _close,
        gridBuilder: _body,
      ),
    );
  }

  /// Pet slot: Bag › Pets once pets are open (ui-spec §6.3, §4).
  void _tapPet() {
    if (PreviewAll.on || g.unlocked('pets')) {
      openBag(context, tab: BagTab.pets);
    } else {
      _lockedToast('pets');
    }
  }

  /// Helper slot: the Helper picker once helpers are open.
  void _tapHelper() {
    if (PreviewAll.on || g.unlocked('helper')) {
      openHelperPicker(context, chapter: g.s.chapter, act: g.s.act);
    } else {
      _lockedToast('helper');
    }
  }

  void _lockedToast(String system) {
    final lv = g.unlockLevel(system);
    if (lv != null) showToast(context, t('state.locked_level', {'n': lv}));
  }

  /// The screen on the revised-Q59 tall grid (owner 2026-12-15): mockup 05
  /// at its full 540 height, 960 wide on 16:9 and wider on wide phones
  /// (1200 on 20:9). The frieze spans the width with its units spread
  /// evenly between the left end (squad Power) and the right end (Equip
  /// Best, pet and helper), each end pinned to its screen edge; the roster
  /// (a list) takes the extra width for more card columns; the detail
  /// scroll stays at its mockup size on the right edge. Taller grids
  /// (tablets) give the roster and the scroll the extra height.
  List<Widget> _body(UiGrid grid) {
    final w = grid.width;
    final side = grid.sideInset;
    final roster = _roster();
    _selected ??= roster.firstOrNull?.iid;
    final sel = _selected == null ? null : g.s.unitByIid(_selected!);
    final inSquad = g.s.squad.values.toSet();
    // Frieze band (mockup 05: panel 8, 76, 944 × 150).
    const fT = 76.0, fH = 150.0;
    const innerT = fT + 8, innerH = fH - 16;
    const ledgeH = 34.0;
    const ledgeT = innerT + innerH + 4 - ledgeH;
    const feet = ledgeT + 6;
    // The four units: 150 apart on the 960 grid, spread by half the spare
    // width so the gaps to both ends stay even.
    final spacing = 150 + side / 2;
    double unitX(int i) => (w / 2 - 29 + (i - 1.5) * spacing).roundToDouble();
    // Lower panels: from under the frieze to the bottom margin.
    const pT = fT + fH + 8;
    final pB = grid.height - 8;
    final pH = pB - pT;
    final rosterW = 600 + 2 * side;
    final gridW = rosterW - 40;
    final pitch = cardPitch(grid);
    final cols = rosterColumns(gridW, pitch);
    final rows = (roster.length + cols - 1) ~/ cols;
    // The view runs from under the filters to Auto-release (pB - 48) and
    // shows two whole rows, card and name (owner phone check 2026-12-15).
    const gridT = pT + 56;
    final viewH = pB - 48 - gridT;
    final nameH = grid.smallTextStep ? 17.0 : 12.0;
    final rowFull = 78 + nameH;
    final rowPitch = rosterRowPitch(viewH, rowFull);
    final cardsH = rows == 0 ? 0.0 : 4 + (rows - 1) * rowPitch + rowFull;
    final lead = rosterLead(pitch);
    final scrollL = w - 344;
    final synergy = _synergyLine();
    return [
      // ---------------------------------------------------------- frieze
      Positioned(
        left: 8,
        top: fT,
        child: _panel('pnl_944x150', 944, 150, w - 16, fH),
      ),
      Positioned(
        left: 16,
        top: innerT,
        width: w - 32,
        height: innerH,
        child: ClipRect(
          child: Stack(
            children: [
              // The Othrys plaza (mockup 05: img/bg_othrys_960.png, the
              // plaza art at ×1.2, at -16, -144). The build draws the 800 ×
              // 360 art at ×1.5 (1200 × 540, ×3 on the ×2 UI grid: whole-
              // number on device), centred on the same point of the art,
              // and keeps its floor under the units' feet.
              coverArt(
                'assets/backgrounds/bg_othrys_b.png',
                key: const ValueKey('frieze_bg'),
                boxW: w - 32,
                boxH: innerH,
                left: -136 + side,
                top: -197 + (feet - 194),
              ),
              const Positioned.fill(
                child: ColoredBox(color: Color(0x330D0B14)),
              ),
            ],
          ),
        ),
      ),
      // Marble ledge.
      Positioned(
        left: 16,
        top: ledgeT,
        width: w - 32,
        height: ledgeH,
        child: const DecoratedBox(
          decoration: BoxDecoration(
            border: Border.symmetric(
              horizontal: BorderSide(color: ink, width: 2),
            ),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFFDCD6E4),
                Color(0xFFDCD6E4),
                Color(0xFFB3ABC0),
                Color(0xFFB3ABC0),
                _n4,
                _n4,
              ],
              stops: [0, 3 / 30, 3 / 30, 22 / 30, 22 / 30, 1],
            ),
          ),
        ),
      ),
      // The four units, clipped to the frieze so the art never pokes above
      // its frame; drawn at the whole art scale nearest 128 units.
      Positioned(
        left: 16,
        top: innerT,
        width: w - 32,
        height: innerH,
        child: ClipRect(
          key: const ValueKey('frieze_clip'),
          child: Stack(
            clipBehavior: Clip.hardEdge,
            children: [
              for (final (i, slot) in _order.indexed)
                _slotSprite(
                  slot,
                  unitX(i),
                  feet - innerT,
                  artBox(grid, 128, 128),
                ),
            ],
          ),
        ),
      ),
      for (final (i, slot) in _order.indexed)
        _slotLabel(slot, unitX(i), ledgeT + (ledgeH - 16) / 2, 160 + side / 2),
      // Synergy plaque, centre top (ui-spec §6.3; mockup 420 × 24 at 270,
      // 66): the active pantheon and role bonuses.
      if (synergy != null) ...[
        Positioned(
          key: const ValueKey('squad_synergy'),
          left: (w / 2 - 210).roundToDouble(),
          top: 66,
          width: 420,
          height: 24,
          child: Framed(
            image: Kit.built('plq_420x24'),
            width: 420,
            height: 24,
            child: FittedBox(
              key: const ValueKey('squad_synergy_text'),
              fit: BoxFit.scaleDown,
              child: synergy,
            ),
          ),
        ),
      ],
      // Squad Power (left end, pinned to the left edge). The preset chips
      // above it (Q48) are not built yet.
      Positioned(
        key: const ValueKey('squad_power'),
        left: 30,
        top: 150,
        child: Row(
          children: [
            const Kit('assets/icons/role_striker.png', width: 16, height: 16),
            const SizedBox(width: 4),
            NumText(fmtNum(g.squadPower()), size: 15, color: _g3),
          ],
        ),
      ),
      // Right end, pinned to the right edge: Equip Best, then the pet and
      // helper slots under it (mockup 05: 788, 96; 786, 146; 850, 142).
      Positioned(
        left: w - 172,
        top: fT + 20,
        child: Pulse(
          on: g.s.tutorial == TutorialStep.equipBest,
          child: KitButton(
            key: const ValueKey('squad_equip_best'),
            color: 'gold',
            width: 140,
            height: 44,
            onTap: g.s.roster.isEmpty ? null : _equipBest,
            child: _buttonLabel(t('squad.equip_best'), ink),
          ),
        ),
      ),
      if (g.s.tutorial != TutorialStep.fight) ..._petHelper(grid, w),
      // ftue T4a "Tap Fight": Fight stands over the pet and helper slots
      // while the tutorial asks for it.
      if (g.s.tutorial == TutorialStep.fight)
        Positioned(
          left: w - 177,
          top: fT + 70,
          child: Pulse(
            on: true,
            child: SizedBox(
              width: 150,
              height: 44,
              child: Center(
                child: KitButton.std(
                  color: 'green',
                  onTap: g.s.squad.isEmpty ? null : _close,
                  child: _buttonLabel(t('modes.fight'), cream),
                ),
              ),
            ),
          ),
        ),
      // ---------------------------------------------------------- roster
      Positioned(
        left: 8,
        top: pT,
        child: _panel('pnl_600x298', 600, 298, rosterW, pH),
      ),
      Positioned(
        left: 28,
        top: pT + 20,
        child: Kit(Kit.built('plq_130x28'), width: 130, height: 28),
      ),
      Positioned(
        left: 38,
        top: pT + 20,
        width: 110,
        height: 28,
        child: Align(
          alignment: Alignment.centerLeft,
          child: PixText(t('squad.filter.search'), size: 11, color: _n4),
        ),
      ),
      for (final (i, key) in const [
        'squad.filter.role',
        'squad.filter.myth',
        'squad.filter.sort',
      ].indexed)
        Positioned(
          left: 166 + 126.0 * i,
          top: pT + 20,
          child: Framed(
            key: ValueKey('squad_filter_$i'),
            image: Kit.built('btn_navy_120x28'),
            width: 120,
            height: 28,
            lip: 3,
            child: PixText(t(key), size: 10),
          ),
        ),
      Positioned(
        key: const ValueKey('squad_roster_view'),
        // 8 wider left and 4 right (to the scrollbar) than the grid so the
        // end columns' name boxes are never cut (a cut "MEDJAY ARCHER" read "DJAY ARCHER").
        left: 20,
        top: gridT,
        width: gridW + 12,
        height: viewH,
        child: ClipRect(
          child: SingleChildScrollView(
            child: SizedBox(
              width: gridW + 12,
              height: cardsH,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  for (final (i, u) in roster.indexed)
                    _card(
                      grid,
                      u,
                      8 + lead + pitch * (i % cols),
                      4 + rowPitch * (i ~/ cols),
                      inSquad,
                      pitch,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
      // Scrollbar (mockup 05: always shown; the thumb fills it when every
      // card fits).
      if (roster.isNotEmpty) ...[
        Positioned(
          left: 32 + gridW,
          top: gridT,
          width: 4,
          height: viewH,
          child: ColoredBox(
            color: _n1,
            child: Align(
              alignment: Alignment.topCenter,
              child: SizedBox(
                width: 4,
                height: viewH * math.min(1.0, viewH / cardsH),
                child: const ColoredBox(color: _g2),
              ),
            ),
          ),
        ),
      ],
      // Under the roster (ui-spec §6.3, §6.4; mockup 05 navy 276 × 36 at
      // 312, 484, 20 in from the panel's right end): Auto-release opens its
      // modal. Bulk Release (28, 484) isn't in this build: it needs
      // multi-select and hold to confirm, and a "Release" label (Q46).
      Positioned(
        left: 8 + rosterW - 20 - 276,
        top: pB - 48,
        child: KitButton(
          key: const ValueKey('squad_auto_release'),
          color: 'navy',
          width: 276,
          height: 36,
          onTap: () => showAutoReleaseModal(context, t: t, g: g),
          child: _buttonLabel(t('auto_release.title'), cream),
        ),
      ),
      // ---------------------------------------------------------- scroll
      Positioned(
        left: scrollL,
        top: pT,
        child: _panel('scroll_336x298', 336, 298, 336, pH),
      ),
      Positioned(
        left: scrollL - 8,
        top: pT - 6,
        child: Container(
          width: 352,
          height: 14,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF9A6A1C), _brown],
            ),
            border: Border.all(color: ink, width: 2),
            borderRadius: BorderRadius.circular(7),
          ),
        ),
      ),
      if (sel != null)
        ..._detail(grid, scrollL - 616, pT, pH, sel, inSquad.contains(sel.iid)),
      if (g.s.tutorial == TutorialStep.equipBest)
        Positioned(
          left: w - 512,
          top: fT + 20,
          child: HintBubble(
            text: t('ftue.squad.equip_best'),
            name: t('ftue.pythia.name'),
          ),
        ),
      if (g.s.tutorial == TutorialStep.fight)
        Positioned(
          left: w - 512,
          top: fT + 64,
          child: HintBubble(
            text: t('ftue.squad.rows'),
            name: t('ftue.pythia.name'),
          ),
        ),
    ];
  }

  /// A kit panel [w] × [h]: the meander frame widened tile by tile when
  /// only its width grows (wide phones), else 9-sliced (tablets' height).
  Widget _panel(String name, double bw, double bh, double w, double h) =>
      w > bw + 0.5 && (h - bh).abs() < 0.5
      ? WidePanel(Kit.built(name), baseWidth: bw, height: bh, width: w)
      : SlicedPanel(
          Kit.built(name),
          baseWidth: bw,
          baseHeight: bh,
          width: w,
          height: h,
        );

  /// The pet and helper slots at the frieze's right end (mockup 05: pet
  /// coin 36 at 786, 146 with "Pet" at 824; helper medallion 40 at 850, 142
  /// with "Helper" at 892). The coins draw at the largest whole art scale
  /// within the mockup's size (rule 8), centred where the mockup has them.
  List<Widget> _petHelper(UiGrid grid, double w) {
    final pet = artBox(grid, 46, 36, atMost: true);
    final helper = artBox(grid, 64, 40, atMost: true);
    return [
      Positioned(
        key: const ValueKey('squad_pet'),
        left: (w - 174 + 18 - pet / 2).roundToDouble(),
        top: (164 - pet / 2).roundToDouble(),
        child: GestureDetector(
          onTap: _tapPet,
          child: Kit(Kit.built('btm_pet'), width: pet, height: pet),
        ),
      ),
      Positioned(
        key: const ValueKey('squad_pet_label'),
        left: w - 136,
        top: 152,
        child: GestureDetector(
          onTap: _tapPet,
          child: PixText(t('squad.pet'), size: 10, color: _n5),
        ),
      ),
      Positioned(
        key: const ValueKey('squad_helper'),
        left: (w - 110 + 20 - helper / 2).roundToDouble(),
        top: (162 - helper / 2).roundToDouble(),
        child: GestureDetector(
          onTap: _tapHelper,
          child: Kit(Kit.built('med_helper'), width: helper, height: helper),
        ),
      ),
      Positioned(
        key: const ValueKey('squad_helper_label'),
        left: w - 68,
        top: 152,
        child: GestureDetector(
          onTap: _tapHelper,
          child: PixText(t('squad.helper'), size: 9, color: _n5),
        ),
      ),
    ];
  }

  /// The synergy plaque's line (mockup 05: "Greek ×4 · Glory +30% ·
  /// Balanced Court +10%"), pantheon parts in gold and the role bonus in
  /// green; null when the squad has no active synergy.
  Widget? _synergyLine() {
    final defs = [
      for (final iid in g.s.squad.values)
        if (g.s.unitByIid(iid) case final u?) g.content.unitById[u.unitId]!,
    ];
    final s = squadSynergies(g.content, defs);
    if (s.pantheons.isEmpty && s.balancedPct == null) return null;
    final parts = <(String, Color)>[
      for (final p in s.pantheons) (_pantheonText(p), _g3),
      if (s.balancedPct case final pct?)
        (t('squad.synergy.balanced', {'pct': fmtPct(pct)}), _leaf3),
    ];
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final (i, (text, color)) in parts.indexed) ...[
          if (i > 0) _mixed(' · ', size: 10, color: cream, upper: false),
          _mixed(text, size: 10, color: color, upper: false),
        ],
      ],
    );
  }

  /// "{myth} ×{n} · {name} +{pct}%". strings.md has no myth-name string
  /// (Q46), so the myth and the synergy's name come from its title
  /// `synergy.<pantheon>` ("Greek Glory": myth "Greek", name "Glory").
  String _pantheonText(PantheonSynergy p) {
    final title = t('synergy.${p.pantheon}');
    final cut = title.indexOf(' ');
    return t('squad.synergy.pantheon', {
      'myth': cut < 0 ? title : title.substring(0, cut),
      'n': p.count,
      'name': cut < 0 ? title : title.substring(cut + 1),
      'pct': fmtPct(p.pct),
    });
  }

  /// Button label, 15 px bold (mockup `.ctr L` on buttons, 3 px lip).
  Widget _buttonLabel(String text, Color color) => Text(
    text.toUpperCase(),
    maxLines: 1,
    style: TextStyle(
      fontFamily: 'PixelifySans',
      fontWeight: FontWeight.w700,
      fontSize: 15,
      height: 1.0,
      letterSpacing: 0.5,
      color: color,
      shadows: color == ink
          ? null
          : const [
              Shadow(color: ink, offset: Offset(1, 0)),
              Shadow(color: ink, offset: Offset(-1, 0)),
              Shadow(color: ink, offset: Offset(0, 1)),
              Shadow(color: ink, offset: Offset(0, -1)),
            ],
    ),
  );

  /// Taps on a frieze slot: put the chosen unit there, or target it.
  void _tapSlot(Slot slot) {
    final iid = g.s.squad[slot];
    final u = iid == null ? null : g.s.unitByIid(iid);
    setState(() {
      if (_selected != null && !(u != null && u.iid == _selected)) {
        g.setSlot(slot, _selected);
        _target = null;
      } else {
        _target = _target == slot ? null : slot;
      }
    });
  }

  /// One frieze slot's unit on the ledge, the 128 px art drawn [size]
  /// units square, centred on grid x [cx], with its feet at [feet] in the
  /// frieze's clip (origin 16 across; feet at y 194 on the 540 grid).
  Widget _slotSprite(Slot slot, double cx, double feet, double size) {
    final iid = g.s.squad[slot];
    final u = iid == null ? null : g.s.unitByIid(iid);
    final targeted = _target == slot;
    return Positioned(
      left: cx - size / 2 - 16,
      top: feet - size * 125 / 128,
      width: size,
      height: size,
      child: GestureDetector(
        onTap: () => _tapSlot(slot),
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            if (u != null)
              Kit(
                'assets/units/unit_${u.unitId}${u.shiny ? '_shiny' : ''}.png',
                width: size,
                height: size,
              )
            else
              Positioned(
                bottom: 6,
                child: Kit(Kit.built('slot_empty_96'), width: 96, height: 96),
              ),
            if (targeted)
              Positioned(
                bottom: 6,
                child: Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    border: Border.all(color: gold, width: 2),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// One frieze slot's label on the ledge under the unit at [cx], kept on
  /// one line in its [boxW] box (160 on the 960 grid, wider with the
  /// units' spacing on wide phones; scaled down only when longer).
  Widget _slotLabel(Slot slot, double cx, double top, double boxW) {
    final iid = g.s.squad[slot];
    final u = iid == null ? null : g.s.unitByIid(iid);
    return Positioned(
      left: (cx - 1.5 - boxW / 2).roundToDouble(),
      top: top,
      width: boxW,
      height: 16,
      child: GestureDetector(
        onTap: () => _tapSlot(slot),
        child: Center(
          child: FittedBox(
            key: ValueKey('ledge_${slot.name}'),
            fit: BoxFit.scaleDown,
            child: _mixed(
              u == null
                  ? '${t(_slotKey[slot]!)} · ${t('squad.slot.empty')}'
                  : '${t(_slotKey[slot]!)} · ${unitShortName(t, u.unitId)} ${u.level}',
              size: 11,
              color: ink,
              outline: false,
              weight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }

  /// A unit can be upgraded now: enough copies for its next Ascension star,
  /// or every evolve requirement met (the red dot, mockup 05).
  bool upgradeReady(OwnedUnit u) {
    final need = g.ascensionNeed(u);
    if (need != null && g.ascensionCopies(u) >= need) return true;
    return g.evolveCheck(u).ok;
  }

  /// Unit card, 64 × 76 (ui-spec §6.3): the shared [PortraitTile] with
  /// the level, every star slot (Q62), the name under the card, a green
  /// check for squad members and the red dot when an upgrade is ready. [x],
  /// [y] are the card's corner; the name gets the column [pitch] less 2 (80
  /// on the 960 grid). The chosen unit is highlighted (Q64).
  Widget _card(
    UiGrid grid,
    OwnedUnit u,
    double x,
    double y,
    Set<int> inSquad,
    double pitch,
  ) {
    final nameW = pitch - 2;
    final def = g.content.unitById[u.unitId]!;
    return Positioned(
      left: x + 32 - nameW / 2,
      top: y,
      width: nameW,
      height: tileFullH(grid),
      child: PortraitTile(
        tier: def.tier,
        art72: rosterTileArt(u.unitId, shiny: u.shiny),
        name: unitShortName(t, u.unitId),
        nameW: nameW,
        level: u.level,
        lvLabel: t('common.lv', {'level': ''}).trim(),
        stars: u.stars,
        maxStars: g.maxStars,
        selected: u.iid == _selected,
        cardKey: ValueKey('card_${u.iid}'),
        nameKey: ValueKey('card_name_${u.iid}'),
        onTap: () {
          if (_target == null && u.iid == _selected) {
            _openDetail(u.iid); // second tap: Unit detail (06)
            return;
          }
          setState(() {
            if (_target != null) {
              g.setSlot(_target!, u.iid);
              _target = null;
            }
            _selected = u.iid;
          });
        },
        overlays: [
          if (inSquad.contains(u.iid))
            Positioned(
              left: 4,
              top: 6,
              child: Container(
                width: 14,
                height: 14,
                decoration: BoxDecoration(
                  color: _leaf2,
                  shape: BoxShape.circle,
                  border: Border.all(color: ink, width: 2),
                ),
                alignment: Alignment.center,
                child: const PixCheck(key: ValueKey('squad_check')),
              ),
            ),
          if (upgradeReady(u))
            const Positioned(
              left: 50,
              top: -2,
              child: RedDot(key: ValueKey('upgrade_dot'), size: 12),
            ),
        ],
      ),
    );
  }

  /// The detail scroll's content, on the scroll at [top], [h] tall, at
  /// its mockup x moved [dx] (the scroll pins to the right edge).
  List<Widget> _detail(
    UiGrid grid,
    double dx,
    double top,
    double h,
    OwnedUnit u,
    bool inSquad,
  ) {
    final def = g.content.unitById[u.unitId]!;
    final snap = g.builder.snapshot(g.buildOf(u), inSquad: false);
    final cap = g.levelCap(u);
    final art = artBox(grid, 128, 128);
    final need = g.ascensionNeed(u);
    final copies = g.ascensionCopies(u);
    final ts = grid.textSize(10);
    final plain = TextStyle(
      fontFamily: 'PixelifySans',
      fontWeight: FontWeight.w600,
      fontSize: ts,
      height: 17 / ts,
      letterSpacing: 0.5,
      color: _brownInk,
    );
    return [
      // The unit at the whole art scale nearest 128 units (the mockup's
      // 120 is not a whole-number scale), centred on its column.
      Positioned(
        key: const ValueKey('squad_detail_art'),
        left: dx + 686 - art / 2,
        top: top + 16,
        child: Kit(
          'assets/units/unit_${u.unitId}${u.shiny ? '_shiny' : ''}.png',
          width: art,
          height: art,
        ),
      ),
      Positioned(
        left: dx + 754,
        top: top + 26.5,
        child: Text(
          unitShortName(t, u.unitId).toUpperCase(),
          style: const TextStyle(
            fontFamily: 'PixelifySans',
            fontWeight: FontWeight.w700,
            fontSize: 20,
            height: 1.0,
            letterSpacing: 0.5,
            color: _brown,
          ),
        ),
      ),
      Positioned(
        left: dx + 754,
        top: top + 51,
        child: _mixed(
          '${t('unit.tier.t${def.tier}')} · ${t('element.${def.element}')} · ${t('role.${def.roles.first}')}',
          size: 10,
          color: _brownMid,
          outline: false,
          align: TextAlign.left,
        ),
      ),
      Positioned(
        left: dx + 754,
        top: top + 71.5,
        child: _mixed(
          '${t('common.lv', {'level': u.level})} / $cap',
          size: 11,
          color: _brownMid,
          outline: false,
          align: TextAlign.left,
          // The level reads large (15), the cap small (mockup 05).
          firstDigitSize: 15,
          digitColor: _brownInk,
        ),
      ),
      for (var s = 0; s < g.maxStars; s++)
        Positioned(
          left: dx + 754 + 11.0 * s,
          top: top + 92,
          child: Kit(
            Kit.built(s < u.stars ? 'star_on' : 'star_off'),
            width: 9,
            height: 9,
          ),
        ),
      Positioned(
        left: dx + 754,
        top: top + 111.5,
        child: _mixed(
          '${t('unit.stats.hp')} ${fmtNum(snap.hp)}',
          size: 10,
          color: _brownMid,
          outline: false,
          digitSize: 12,
          digitColor: _brownInk,
          align: TextAlign.left,
        ),
      ),
      Positioned(
        left: dx + 754,
        top: top + 127.5,
        child: _mixed(
          '${t('unit.stats.atk')} ${fmtNum(snap.atk)}  ${t('common.power')} ${fmtNum(g.unitPower(u))}',
          size: 10,
          color: _brownMid,
          outline: false,
          digitSize: 12,
          digitColor: _brownInk,
          align: TextAlign.left,
        ),
      ),
      Positioned(
        left: dx + 634,
        top: top + 154,
        width: 300,
        height: 2,
        child: const ColoredBox(color: _copper),
      ),
      Positioned(
        key: const ValueKey('squad_detail_skills'),
        left: dx + 634,
        top: top + 164,
        width: 300,
        child: Text(
          '${t('unit.skill.passive')} · ${t('skill.${def.skills.passives.first.id}.name')}\n'
          '${t('unit.skill.ultimate')} · ${t('skill.${def.skills.ultimate.id}.name')}\n'
          // Blessings come with their milestone; until then the unit has
          // none (as Unit detail shows).
          '${t('unit.blessing')} · ${t('unit.blessing.none')}',
          style: plain,
        ),
      ),
      Positioned(
        left: dx + 634,
        top: top + h - 76,
        child: KitButton(
          key: const ValueKey('squad_swap_in'),
          color: 'navy',
          width: 140,
          height: 44,
          onTap: inSquad
              ? null
              : () => setState(() {
                  // Swap into the chosen slot, else the first empty one.
                  final slot =
                      _target ??
                      _order.firstWhere(
                        (s) => !g.s.squad.containsKey(s),
                        orElse: () => Slot.fl,
                      );
                  _target = null;
                  g.setSlot(slot, u.iid);
                }),
          child: _buttonLabel(t('squad.swap_in'), cream),
        ),
      ),
      // Upgrade opens Unit detail (ui-spec §6.3); Level up lives there.
      Positioned(
        left: dx + 786,
        top: top + h - 76,
        child: KitButton(
          key: const ValueKey('squad_upgrade'),
          color: 'gold',
          width: 140,
          height: 44,
          onTap: () => _openDetail(u.iid),
          child: _buttonLabel(t('squad.upgrade'), ink),
        ),
      ),
      if (upgradeReady(u))
        Positioned(
          left: dx + 918,
          top: top + h - 82,
          child: const RedDot(key: ValueKey('upgrade_button_dot'), size: 14),
        ),
      Positioned(
        key: const ValueKey('squad_details_link'),
        left: dx + 616,
        top: top + h - 26,
        width: 336,
        child: GestureDetector(
          onTap: () => _openDetail(u.iid),
          child: Text(
            [
              // Mockup 05: "2 copies ready · Details ›".
              if (need != null && copies >= need)
                t('unit.ascend.ready')
              else if (need != null && copies > 0)
                t('unit.ascend.copies', {'have': copies, 'need': need}),
              t('squad.details'),
            ].join(' · '),
            textAlign: TextAlign.center,
            style: plain.copyWith(height: 1.0, color: const Color(0xFF9A6A1C)),
          ),
        ),
      ),
    ];
  }
}

/// How far the roster's first column moves right so its name box (the
/// pitch less 2, centred on the 64-unit card) stays inside the roster view,
/// which itself reaches 8 units left of the grid (0 at the mockup's 82).
double rosterLead(double pitch) => math.max(0, (pitch - 2) / 2 - 32 - 8);

/// Whole card columns [pitch] apart whose cards and name boxes all fit a
/// roster grid [gridW] wide (the view reaches 4 past it, to the
/// scrollbar): 7 on the 960 grid at 82, 7 on 20:9 at 105.
int rosterColumns(double gridW, [double pitch = 82]) {
  final lead = rosterLead(pitch) + 32 + (pitch - 2) / 2;
  return ((gridW + 4 - lead) ~/ pitch) + 1;
}

/// The roster's row pitch: the mockup's 106 where it leaves two full rows
/// (card and name, [rowFull] tall) in a view [viewH] tall with a 4-unit top
/// pad, else tighter so both rows show whole (never under [rowFull]).
double rosterRowPitch(double viewH, double rowFull) =>
    math.max(rowFull, math.min(106, viewH - 4 - rowFull));

/// The roster's column pitch: the mockup's 82, or, where small text takes
/// the Large-text step (wide phones), the mockup's 7 columns spread across
/// the widened roster (116 on 20:9) so card names get a wider box at 13
/// and no gap is left on the right. 7 columns fill the view when
/// 7 · pitch - 2 = the grid + 12 (see [rosterLead]).
double cardPitch(UiGrid grid) => grid.smallTextStep
    ? ((560 + 2 * grid.sideInset + 14) / 7).floorToDouble()
    : 82;

/// A percentage from data for a label: whole numbers without decimals.
String fmtPct(num v) => v == v.roundToDouble() ? '${v.round()}' : '$v';

/// One active pantheon bonus: [count] units of [pantheon] in the squad
/// give [pct] % to its signature stat (combat §5, synergies.json).
typedef PantheonSynergy = ({String pantheon, int count, num pct});

/// The squad's active synergies for the plaque (ui-spec §6.3 "pantheon
/// bonus, role bonus"), from data: each pantheon with at least the
/// smallest counted group, and Balanced Court's all-stats percent when
/// every required primary role is present. Counts the squad only.
({List<PantheonSynergy> pantheons, num? balancedPct}) squadSynergies(
  Content content,
  List<UnitDef> squad,
) {
  final counts = <String, int>{};
  for (final u in squad) {
    counts[u.pantheon] = (counts[u.pantheon] ?? 0) + 1;
  }
  final syn = content.synergies;
  final out = <PantheonSynergy>[];
  for (final e in counts.entries) {
    final p = syn.pantheon[e.key];
    if (p == null) continue;
    num? pct;
    for (var k = e.value; k >= 1 && pct == null; k--) {
      pct = p.pct[k];
    }
    if (pct != null) out.add((pantheon: e.key, count: e.value, pct: pct));
  }
  out.sort((a, b) => b.count.compareTo(a.count));
  final bc = syn.balancedCourt;
  final primaries = squad.map((u) => u.roles.first).toSet();
  final balanced = bc.requiresRoles.every(primaries.contains);
  return (pantheons: out, balancedPct: balanced ? bc.pctAllStats : null);
}

/// The red "something to do" dot (mockup 05 `.rd`): f2 fill, 2 px ink
/// border, [size] across including the border.
class RedDot extends StatelessWidget {
  const RedDot({super.key, this.size = 12});
  final double size;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      color: const Color(0xFFE0502A),
      shape: BoxShape.circle,
      border: Border.all(color: ink, width: 2),
    ),
  );
}

/// The squad member's white check, a 7 × 5 pixel tick on the 1-unit grid
/// (the pixel fonts have no "✓").
class PixCheck extends StatelessWidget {
  const PixCheck({super.key});

  @override
  Widget build(BuildContext context) => const SizedBox(
    width: 7,
    height: 5,
    child: CustomPaint(painter: _CheckPainter()),
  );
}

class _CheckPainter extends CustomPainter {
  const _CheckPainter();

  // Filled runs per row: (start column, width).
  static const _rows = [
    [(5, 2)],
    [(4, 2)],
    [(0, 2), (3, 2)],
    [(1, 3)],
    [(2, 1)],
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..isAntiAlias = false
      ..color = cream;
    for (final (y, runs) in _rows.indexed) {
      for (final (x, w) in runs) {
        canvas.drawRect(
          Rect.fromLTWH(x.toDouble(), y.toDouble(), w.toDouble(), 1),
          p,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_CheckPainter old) => false;
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pl_content/pl_content.dart';

import '../app.dart';
import '../core/boot.dart';
import '../preview/pets_preview.dart';
import '../state/game.dart';
import '../state/game_units.dart';
import 'bag_screen.dart' show SortCaret;
import 'kit.dart';
import 'online_only.dart';
import 'portrait_tile.dart';

/// The pet elements in chip order (ui-spec §6.4, mockup 25).
const petElements = ['flame', 'tide', 'storm', 'divine', 'abyss'];

/// Pet sorts (ui-spec §6.4: Rarest, Level, Newest, Name).
enum PetSort { rarest, level, newest, name }

/// Builds pet skill text from pets.json with the strings.md §6.7 effect
/// templates (`fx.*`, `tgt.*`, `stat.*`), as Unit detail does for skills.
String petEffectText(Strings t, List<Effect> effects) {
  String snake(String n) =>
      n.replaceAllMapped(RegExp('[A-Z]'), (m) => '_${m[0]!.toLowerCase()}');
  String num0(num? v) =>
      v == null ? '' : (v == v.roundToDouble() ? '${v.round()}' : '$v');
  final parts = <String>[];
  for (final e in effects) {
    final key = 'fx.${snake(e.type.name)}';
    if (!t.has(key)) continue;
    final target = e.target != null && t.has('tgt.${e.target}')
        ? t('tgt.${e.target}', {'n': num0(e.n)})
        : '';
    final source = e.source?.split('.').first;
    parts.add(
      t(key, {
        'pct': num0(e.pct),
        'n': num0(e.n),
        's': num0(e.s),
        'ignore': num0(e.ignore),
        'target': target,
        'stat': e.stat != null && t.has('stat.${e.stat}')
            ? t('stat.${e.stat}')
            : '',
        'source': source != null && t.has('tgt.$source')
            ? t('tgt.$source')
            : '',
      }),
    );
  }
  final text = parts.join('; ');
  if (text.isEmpty) return text;
  return '${text[0].toUpperCase()}${text.substring(1)}';
}

/// Bag › Pets tab (ui-spec §6.4, mockup 25; positions from
/// screens/src/25-pets.html): the pets frame with search, Sort and Tier,
/// the element chips, one scrolling grid of pet tiles at the roster card
/// size (Q61; 6 per row, whole rows in view, gold scrollbar), Hatch · Sell / Salvage · Egg odds pinned under
/// it, and the detail panel for the chosen pet. Fills the Bag's body, [h]
/// tall on the 960-wide Q59 grid (432–540): below 540 the frames end at
/// the bottom margin, the filters tighten, the grid's viewport shrinks and
/// scrolls, the buttons keep to the bottom, and the detail panel sets the
/// portrait beside the name with slimmer skill plates.
///
/// The save has no pets yet, so the tab shows [previewPets]. Sort, Tier and
/// the chips work locally; every pet action (Equip, Level up, Ascend, Lock,
/// Hatch, Sell / Salvage, Egg odds) presses and shows the offline toast,
/// and nothing changes the save.
class BagPetsTab extends ConsumerStatefulWidget {
  const BagPetsTab({
    super.key,
    this.h = UiStage.gridH,
    this.pets = previewPets,
  });

  /// The body's height on the grid (540 on 16:9, 432 on 20:9).
  final double h;
  final List<PreviewPet> pets;

  @override
  ConsumerState<BagPetsTab> createState() => _BagPetsTabState();
}

class _BagPetsTabState extends ConsumerState<BagPetsTab> {
  late final GameModel g = ref.read(gameProvider);
  late final Strings t = ref.read(stringsProvider);
  String? _element;
  PetSort _sort = PetSort.rarest;
  int? _tier;
  int? _picked = previewSelectedPet;

  PetDef? _def(PreviewPet p) => g.content.petById[p.petId];

  List<int> get _tiers =>
      ({for (final p in g.content.pets.pets) p.tier}.toList()..sort());

  List<PreviewPet> _shown() {
    final list = [
      for (final p in widget.pets)
        if (_def(p) case final d?)
          if ((_element == null || d.element == _element) &&
              (_tier == null || d.tier == _tier))
            p,
    ];
    int byName(PreviewPet a, PreviewPet b) =>
        t(_def(a)!.nameKey).compareTo(t(_def(b)!.nameKey));
    list.sort(
      (a, b) => switch (_sort) {
        PetSort.rarest =>
          _def(b)!.tier != _def(a)!.tier
              ? _def(b)!.tier.compareTo(_def(a)!.tier)
              : b.level.compareTo(a.level),
        PetSort.level => b.level.compareTo(a.level),
        PetSort.newest => b.iid.compareTo(a.iid),
        PetSort.name => byName(a, b),
      },
    );
    return list;
  }

  void _offline() => showOfflineToast(context, t);

  /// Units the body is short of 540 (0–108), and the same as 0–1.
  double get _s => (UiStage.gridH - widget.h).clamp(0.0, 108.0);
  double get _k => _s / 108;

  /// The filter rows' y: search 144 → 126, chips 182 → 158, grid 218 → 186
  /// (Q70: with the standard buttons, the grid takes the room for two whole
  /// rows of roster tiles at 432).
  double get _searchY => (144 - 18 * _k).roundToDouble();
  double get _chipY => (182 - 24 * _k).roundToDouble();
  double get _gridY => (218 - 32 * _k).roundToDouble();

  /// The standard button rows' bottom edge, 12 inside the frames' bottom.
  double get _btnBottom => 520 - _s;

  Widget _dropdown(double x, String label, String key, VoidCallback onTap) =>
      Positioned(
        left: x,
        top: _searchY,
        child: GestureDetector(
          key: ValueKey(key),
          onTap: onTap,
          child: Framed(
            image: Kit.built('btn_navy_120x28'),
            width: 120,
            height: 28,
            lip: 3,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                PixText(label, size: 10, upper: false),
                const SizedBox(width: 4),
                const SortCaret(),
              ],
            ),
          ),
        ),
      );

  Widget _chip(String? element, double x) {
    final on = _element == element;
    final label = element == null ? t('pets.chip.all') : t('element.$element');
    return Positioned(
      left: x,
      top: _chipY,
      child: GestureDetector(
        key: ValueKey('pets.chip.${element ?? 'all'}'),
        onTap: () => setState(() => _element = element),
        child: Container(
          width: 83,
          height: 26,
          decoration: BoxDecoration(
            color: on ? g2 : chipNavy,
            border: Border.all(color: ink, width: 2),
          ),
          alignment: Alignment.center,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (element != null) ...[
                Kit('assets/icons/el_$element.png', width: 16, height: 16),
                const SizedBox(width: 4),
              ],
              PixText(label, size: 10, upper: false, color: on ? ink : n5),
            ],
          ),
        ),
      ),
    );
  }

  /// Pet star slots (pets.json `rules.ascension_mult`: its highest key).
  int get _maxStars =>
      g.content.pets.rules.ascensionMult.keys.fold(0, (a, b) => a > b ? a : b);

  /// One pet at the roster card size (owner Q61): the shared
  /// [PortraitTile] with the tier rim, the level, every star slot (Q62),
  /// the element at the corner and the name under it; the chosen one
  /// highlighted (Q64). ([x], [y]) is the [w]-wide cell's corner.
  Widget _tile(PreviewPet p, double x, double y, double w) {
    final d = _def(p)!;
    return Positioned(
      key: ValueKey('pets.tile.${p.iid}'),
      left: x,
      top: y,
      width: w,
      height: tileFullH(null),
      child: PortraitTile(
        tier: d.tier,
        art72: Kit.built('tile_pet_${p.petId}_72'),
        name: t(d.nameKey),
        nameW: w,
        nameColor: n5,
        level: p.level,
        lvLabel: t('common.lv', {'level': ''}).trim(),
        stars: p.stars,
        maxStars: _maxStars,
        selected: p.iid == _picked,
        onTap: () => setState(() => _picked = p.iid),
        overlays: [
          Positioned(
            left: 42,
            top: 6,
            child: Kit(
              'assets/icons/el_${d.element}.png',
              width: 16,
              height: 16,
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _detail(PreviewPet p, double x) {
    final d = _def(p)!;
    final rules = g.content.pets.rules;
    final cost = (g.content.economy.beastSpirit.perLevelK * p.level).round();
    final spirit = g.itemCount('beast_spirit');
    final maxed = p.level >= rules.levelMax;
    // Below 540 (Q59) the portrait stands left of the name and meta line,
    // the skill plates slim to 34 and the buttons keep to the bottom; half
    // the extra height above 432 ([e]) goes above the plates.
    final compact = _s > 0.5;
    final e = 108 - _s;
    final nameX = compact ? x + 120 : x;
    final nameW = compact ? 228.0 : 360.0;
    final nameY = compact ? 142.0 : 232.0;
    final metaY = compact ? 172.0 : 258.0;
    final skillY = compact ? 222.0 + (e / 2).roundToDouble() : 286.0;
    final skillH = compact ? 34.0 : 52.0;
    final skillPitch = compact ? 36.0 : 58.0;
    // Q70: the four actions are standard buttons, two by two, centred in
    // the panel and ending at the frame's bottom margin.
    final std = KitButton.stdSize(UiGrid.of(context));
    const gap = 10.0;
    final bx1 = x + 180 - gap / 2 - std.width;
    final bx2 = x + 180 + gap / 2;
    final btn2 = _btnBottom - 2 - std.height;
    final btn1 = btn2 - 6 - std.height;
    return [
      Positioned(
        key: const ValueKey('pets.detail.portrait'),
        left: compact ? x + 20 : x + 132,
        top: compact ? 122 : 128,
        child: Kit(Kit.built('tile_pet_${p.petId}_96'), width: 96, height: 96),
      ),
      Positioned(
        left: nameX,
        top: nameY,
        width: nameW,
        height: 26,
        child: Center(
          child: PixText(
            t(d.nameKey),
            key: const ValueKey('pets.detail.name'),
            size: 18,
            color: g4,
          ),
        ),
      ),
      Positioned(
        left: nameX,
        top: metaY,
        width: nameW,
        height: 18,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            PixText(
              [
                t('pets.tier', {'tier': d.tier}),
                t('element.${d.element}'),
                t('common.lv', {'level': '${p.level} / ${rules.levelMax}'}),
                '${p.stars}',
              ].join(' · '),
              size: 10,
              upper: false,
              color: n5,
              outline: false,
            ),
            const SizedBox(width: 2),
            Kit(Kit.built('star_on'), width: 9, height: 9),
          ],
        ),
      ),
      for (final (i, (label, text)) in [
        (
          t('pets.active', {'s': '${rules.cooldownS}'}),
          petEffectText(t, d.active),
        ),
        (t('pets.passive'), petEffectText(t, [d.passive])),
      ].indexed)
        Positioned(
          key: ValueKey('pets.detail.skill.$i'),
          left: x + 16,
          top: skillY + skillPitch * i,
          width: 328,
          height: skillH,
          child: Stack(
            children: [
              Positioned.fill(
                child: Kit(Kit.built('pskill_328x52'), height: skillH),
              ),
              Positioned(
                left: 12,
                right: 12,
                top: 0,
                bottom: 0,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    PixText(label, size: 10, upper: false, color: gold),
                    SizedBox(height: compact ? 4 : 6),
                    FlowText(text, size: 10, maxLines: 1, lineHeight: 12),
                  ],
                ),
              ),
            ],
          ),
        ),
      Positioned(
        left: bx1,
        top: btn1,
        child: KitButton.std(
          key: const ValueKey('pets.equip'),
          color: 'green',
          onTap: _offline,
          child: PixText(t('pets.equip'), size: KitButton.stdLabel),
        ),
      ),
      Positioned(
        left: bx2,
        top: btn1,
        child: KitButton.std(
          key: const ValueKey('pets.level_up'),
          color: 'gold',
          onTap: !maxed && spirit >= cost ? _offline : null,
          insufficient: !maxed && spirit < cost,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              PixText(t('pets.level_up'), size: 15, color: ink),
              const SizedBox(height: 3),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Kit(
                    'assets/icons/cur_beast_spirit.png',
                    width: 16,
                    height: 16,
                  ),
                  const SizedBox(width: 3),
                  NumText(
                    fmtNum(cost),
                    size: 14,
                    color: spirit >= cost ? ink : flame1,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      Positioned(
        left: bx1,
        top: btn2,
        child: KitButton.std(
          key: const ValueKey('pets.ascend'),
          color: 'violet',
          onTap: _offline,
          child: PixText(t('unit.ascend'), size: KitButton.stdLabel),
        ),
      ),
      Positioned(
        left: bx2,
        top: btn2,
        child: KitButton.std(
          key: const ValueKey('pets.lock'),
          color: 'navy',
          onTap: _offline,
          child: PixText(t('unit.lock'), size: KitButton.stdLabel),
        ),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    const w = UiStage.gridW;
    const ex = 0.0;
    const cols = 6;
    const pad = 0.0;
    final s = _s;
    final shown = _shown();
    final picked =
        widget.pets.where((p) => p.iid == _picked).firstOrNull ??
        shown.firstOrNull;
    final rows = (shown.length + cols - 1) ~/ cols;
    // Card, name and room for the selected lift and rim (2 + 2; Q61, Q64).
    final rowPitch = tileFullH(null) + 4;
    final gridH = rows * rowPitch + 4;
    final gridY = _gridY;
    // Q70: the standard buttons, centred under the grid in its frame
    // (x 16–576): Hatch and Sell / Salvage take the wide variant.
    final grid = UiGrid.of(context);
    final std = KitButton.stdSize(grid);
    final wide = KitButton.stdSize(grid, wide: true);
    const gap = 10.0;
    final btnTop = _btnBottom - std.height;
    final bx0 = 296 - (2 * wide.width + std.width + 2 * gap) / 2;
    // The grid's viewport runs to 2 above the buttons; whole rows only,
    // names included (round 2 phone check): two rows at 432 (Q70).
    final viewH = wholeRowsViewH(btnTop - 2 - gridY, rowPitch, tileFullH(null));
    final eggs = g.content.pets.eggs.keys.firstOrNull ?? 'amduat';
    return SizedBox(
      width: w,
      height: widget.h,
      child: Stack(
        children: [
          Positioned(
            left: 460,
            top: 72,
            width: 140,
            height: 30,
            child: Center(
              child: PixText(
                t('pets.count', {
                  'n': widget.pets.length,
                  'cap': g.content.pets.rules.storageSlots,
                }),
                key: const ValueKey('pets.count'),
                size: 11,
                upper: false,
                color: widget.pets.length >= g.content.pets.rules.storageSlots
                    ? f2
                    : cream,
              ),
            ),
          ),
          Positioned(
            key: const ValueKey('pets.grid'),
            left: 16,
            top: 112,
            child: Kit(
              Kit.built('pets_grid_560x420'),
              width: 560,
              height: 420 - s,
            ),
          ),
          // Search field: typing comes with the text-input kit (as the
          // Inventory's); the field shows its placeholder.
          Positioned(
            left: 40,
            top: _searchY,
            child: Kit(Kit.built('isearch_244x28'), width: 244, height: 28),
          ),
          Positioned(
            left: 50,
            top: _searchY,
            width: 224,
            height: 28,
            child: Align(
              alignment: Alignment.centerLeft,
              child: PixText(
                t('pets.search'),
                size: 11,
                upper: false,
                color: n4,
              ),
            ),
          ),
          _dropdown(
            292,
            t('pets.sort', {'by': t('pets.sort.${_sort.name}')}),
            'pets.sort',
            () => setState(
              () => _sort =
                  PetSort.values[(_sort.index + 1) % PetSort.values.length],
            ),
          ),
          _dropdown(
            420,
            t('pets.tier', {'tier': _tier?.toString() ?? t('pets.tier.all')}),
            'pets.tier',
            () => setState(() {
              final tiers = _tiers;
              final i = _tier == null ? -1 : tiers.indexOf(_tier!);
              _tier = i + 1 < tiers.length ? tiers[i + 1] : null;
            }),
          ),
          _chip(null, 40),
          for (final (i, e) in petElements.indexed) _chip(e, 125 + 85.0 * i),
          Positioned(
            key: const ValueKey('pets.view'),
            left: 40,
            top: gridY,
            width: 506 + ex,
            height: viewH,
            child: ClipRect(
              child: shown.isEmpty
                  ? Center(
                      child: PixText(
                        t('empty.pets'),
                        size: 11,
                        upper: false,
                        color: n5,
                      ),
                    )
                  : SingleChildScrollView(
                      child: SizedBox(
                        width: 506 + ex,
                        height: gridH,
                        child: Stack(
                          children: [
                            for (final (i, p) in shown.indexed)
                              _tile(
                                p,
                                pad + 1 + 84.0 * (i % cols),
                                4 + rowPitch * (i ~/ cols),
                                82,
                              ),
                          ],
                        ),
                      ),
                    ),
            ),
          ),
          if (gridH > viewH) ...[
            Positioned(
              left: 552 + ex,
              top: gridY,
              width: 6,
              height: viewH,
              child: ColoredBox(
                color: n1,
                child: Align(
                  alignment: Alignment.topCenter,
                  child: SizedBox(
                    height: viewH * viewH / gridH,
                    width: 6,
                    child: const ColoredBox(color: g2),
                  ),
                ),
              ),
            ),
          ],
          Positioned(
            left: bx0,
            top: btnTop,
            child: KitButton.std(
              key: const ValueKey('pets.hatch'),
              color: 'violet',
              wide: true,
              onTap: previewEggs > 0 ? _offline : null,
              child: PixText(
                t('pets.hatch', {'egg': t('item.egg.$eggs'), 'n': previewEggs}),
                size: KitButton.stdLabel,
              ),
            ),
          ),
          Positioned(
            left: bx0 + wide.width + gap,
            top: btnTop,
            child: KitButton.std(
              key: const ValueKey('pets.sell'),
              color: 'navy',
              wide: true,
              onTap: _offline,
              child: PixText(t('pets.sell_salvage'), size: KitButton.stdLabel),
            ),
          ),
          Positioned(
            left: bx0 + 2 * (wide.width + gap),
            top: btnTop,
            child: KitButton.std(
              key: const ValueKey('pets.egg_odds'),
              color: 'navy',
              onTap: _offline,
              child: PixText(t('pets.egg_odds'), size: KitButton.stdLabel),
            ),
          ),
          Positioned(
            key: const ValueKey('pets.detail'),
            left: 584 + ex,
            top: 112,
            child: Kit(
              Kit.built('pet_det_360x420'),
              width: 360,
              height: 420 - s,
            ),
          ),
          if (picked != null) ..._detail(picked, 584 + ex),
        ],
      ),
    );
  }
}

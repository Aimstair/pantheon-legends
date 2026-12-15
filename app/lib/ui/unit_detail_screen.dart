import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';
import 'package:pl_sim/pl_sim.dart' show Slot, UnitSnapshot;

import '../app.dart';
import '../core/boot.dart';
import '../core/haptics.dart';
import '../save/player_save.dart';
import '../state/game.dart';
import '../state/game_units.dart';
import 'kit.dart';
import 'portrait_tile.dart' show SelectGlow;
import 'screen_frame.dart';
import 'transitions.dart';
import 'wide_panel.dart';

// Mockup palette (kit3.css) for the pieces kit.dart has no constant for.
const _g0 = Color(0xFF5E3D0F);
const _g1 = Color(0xFF9A6A1C);
const _n1 = Color(0xFF1F1A2E);
const _n4 = Color(0xFF847C96);
const _n5 = Color(0xFFB3ABC0);
const _ab2 = Color(0xFF8A3FB0);
const _ab3 = Color(0xFFC98CE8);
const _lap = Color(0xFF2A4FB8);
const _f3 = Color(0xFFFF9A3C);

/// Unit detail (ui-spec §6.5, mockup 06, "Shrine" layout): stats with Level
/// up and Max on the left, the shrine with form switch, badges and gear rack
/// in the centre, Ascension / Power / Blessing and Add to squad · Ascend ·
/// Evolve under it, and skills and lore on the right.
///
/// Hook slice (E1 M5): Level up, Max and Evolution T1 → T2 work; Ascend,
/// Enhance, gear and skins belong to later milestones and are shown only.
class UnitDetailScreen extends ConsumerStatefulWidget {
  const UnitDetailScreen({
    super.key,
    required this.iid,
    this.tutorialPointer = false,
    this.onTutorialLevelUp,
    this.onAddToSquad,
  });

  /// The owned unit's instance id (it survives evolution).
  final int iid;

  /// T7 (ftue §3): pulse Level up and show Pythia's hint.
  final bool tutorialPointer;

  /// Called after a Level up made while [tutorialPointer] is on.
  final VoidCallback? onTutorialLevelUp;

  /// Overrides Add to squad. By default the unit takes the first empty
  /// slot; with a full squad the screen pops with the unit's iid so the
  /// caller can pick a slot to swap.
  final VoidCallback? onAddToSquad;

  @override
  ConsumerState<UnitDetailScreen> createState() => _UnitDetailScreenState();
}

class _UnitDetailScreenState extends ConsumerState<UnitDetailScreen> {
  late final g = ref.read(gameProvider);
  late final Strings t = ref.read(stringsProvider);
  bool _shinyView = false;

  static const _slotOrder = [Slot.fl, Slot.fr, Slot.bl, Slot.br];

  /// A key from strings.md when it exists, else nothing (no hard-coded
  /// text; missing keys are listed for strings.md).
  String _o(String key, [Map<String, Object> args = const {}]) =>
      t.has(key) ? t(key, args) : '';

  OwnedUnit get _u => g.s.unitByIid(widget.iid)!;

  @override
  Widget build(BuildContext context) {
    final u = _u;
    return ScreenFrame.tall(
      title: t('unit.${u.unitId}.name'),
      g: g,
      gridBuilder: (grid) => _body(grid, _u),
    );
  }

  /// Units of spare width on each side of the 960 mockup (0 on 16:9,
  /// 120 on 20:9; set by [_body]).
  double _e = 0;

  /// The screen on the revised-Q59 tall grid (owner 2026-12-15): mockup 06
  /// at its full 540 height. On wide phones (1200 on 20:9) the stats and
  /// skills panels pin to the left and right edges and each take a quarter
  /// of the spare width (room for the stepped-up text), and the shrine
  /// column in the middle takes the other half, its content centred.
  /// Taller grids (tablets) stretch the panels down to 8 above the bottom.
  List<Widget> _body(UiGrid grid, OwnedUnit u) {
    final def = g.content.unitById[u.unitId]!;
    _e = grid.sideInset;
    final pB = grid.height - 8;
    const belowH = 150.0;
    final shrineB = pB - belowH - 6;
    final stats = _stats(u, def, pB);
    return [
      ...stats,
      ..._shrine(grid, u, def, shrineB),
      ..._below(u, shrineB + 6, belowH),
      ..._skills(u, def, pB),
      if (widget.tutorialPointer)
        Positioned(
          left: 140,
          top: _levelBtnY - 78,
          child: HintBubble(
            text: t('ftue.level.up'),
            name: t('ftue.pythia.name'),
          ),
        ),
    ];
  }

  // ----------------------------------------------------------------- stats

  /// Top of Level up and Max (set by [_stats]).
  double _levelBtnY = 414;

  List<Widget> _stats(OwnedUnit u, UnitDef def, double pB) {
    final snap = _snapshot(u);
    final base = g.builder.pipeline.compute(
      def,
      level: u.level,
      ascension: u.stars,
      shiny: u.shiny,
    );
    String pct(double v) => '${(v * 100).round()}%';
    String plus(num v, String Function(num) f) => v > 0 ? '+${f(v)}' : '';
    final lifesteal = (snap.bonus['lifesteal'] ?? 0).toDouble();
    final rows = [
      (
        'cur_ichor',
        _o('unit.stats.hp'),
        fmtNum(snap.hp),
        plus(snap.hp - base.hp, fmtNum),
      ),
      (
        'role_striker',
        _o('unit.stats.atk'),
        fmtNum(snap.atk),
        plus(snap.atk - base.atk, fmtNum),
      ),
      (
        'ui_squad',
        _o('unit.stats.def'),
        fmtNum(snap.def),
        plus(snap.def - base.def, fmtNum),
      ),
      (
        'ui_speed',
        _o('unit.stats.spd'),
        fmtNum(snap.spd),
        plus(snap.spd / base.spd - 1, (v) => pct(v.toDouble())),
      ),
      (
        'ui_event',
        _o('unit.stats.crit'),
        pct(snap.crit),
        plus(snap.crit - base.crit, (v) => pct(v.toDouble())),
      ),
      (
        'el_storm',
        _o('unit.stats.crit_dmg'),
        pct(snap.critDmg),
        plus(snap.critDmg - base.critDmg, (v) => pct(v.toDouble())),
      ),
      (
        'el_divine',
        _o('unit.stats.energy'),
        '+${pct(snap.energyGain - 1)}',
        '',
      ),
      (
        'el_flame',
        t.has('unit.stats.lifesteal')
            ? t('unit.stats.lifesteal')
            : _o('stat.lifesteal'),
        pct(lifesteal),
        '',
      ),
    ];
    final cap = g.levelCap(u);
    final cost = g.levelCost(u);
    final canLv = g.canLevelUp(u);
    const rowT = 118.0, step = 31.0, rowH = 30.0;
    const inset = (rowH - 22) / 2;
    // The panel's extra width (a quarter of the spare) goes to the labels.
    final x = _e / 2;
    final levelY = rowT + step * (rows.length - 1) + rowH + 7;
    final barY = levelY + 24;
    final btnY = _levelBtnY = barY + 18;
    final costY = btnY + 42;
    return [
      Positioned(
        left: 8,
        top: 76,
        child: _panel('pnl_250x456', 250, 456, 250 + x, pB - 76),
      ),
      Positioned(
        left: 28,
        top: 96,
        child: PixText(_o('unit.stats'), size: 13, color: gold),
      ),
      for (final (i, (icon, label, value, bonus)) in rows.indexed) ...[
        Positioned(
          key: ValueKey('unit_stat_$i'),
          left: 28,
          top: rowT + step * i,
          child: SlicedPanel(
            Kit.built('stat_210x30'),
            baseWidth: 210,
            baseHeight: 30,
            width: 210 + x,
            height: rowH,
          ),
        ),
        Positioned(
          left: 34,
          top: rowT + inset + step * i,
          width: 20,
          height: 22,
          child: Center(
            child: Kit('assets/icons/$icon.png', width: 16, height: 16),
          ),
        ),
        Positioned(
          left: 58,
          top: rowT + inset + step * i,
          width: 70 + x,
          height: 22,
          child: Align(
            alignment: Alignment.centerLeft,
            child: PixText(label, size: 11, maxLines: 1),
          ),
        ),
        Positioned(
          left: 128 + x,
          top: rowT + inset + step * i,
          width: 54,
          height: 22,
          child: Align(
            alignment: Alignment.centerRight,
            child: NumText(value, size: 12),
          ),
        ),
        if (bonus.isNotEmpty)
          Positioned(
            left: 182 + x,
            top: rowT + inset + step * i,
            width: 48,
            height: 22,
            child: Align(
              alignment: Alignment.centerRight,
              child: _Plain(bonus, size: 11, color: leaf3, number: true),
            ),
          ),
      ],
      Positioned(
        left: 28,
        top: levelY,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            PixText(_o('unit.level'), size: 11),
            const SizedBox(width: 4),
            NumText('${u.level}', size: 18, color: gold),
            NumText('/$cap', size: 11, color: _n4),
          ],
        ),
      ),
      Positioned(
        left: 28,
        top: barY,
        width: 210 + x,
        height: 10,
        child: Container(
          decoration: BoxDecoration(
            color: ink,
            border: Border.all(color: _g1),
          ),
          alignment: Alignment.centerLeft,
          child: FractionallySizedBox(
            widthFactor: (u.level / cap).clamp(0.0, 1.0),
            heightFactor: 1,
            child: const ColoredBox(color: _ab2),
          ),
        ),
      ),
      Positioned(
        left: 28,
        top: btnY,
        child: Pulse(
          on: widget.tutorialPointer,
          child: KitButton(
            key: const Key('unit.levelUp'),
            color: 'gold',
            width: 102,
            height: 36,
            onTap: canLv ? _levelUp : null,
            child: _Plain(
              t('unit.level_up').toUpperCase(),
              size: 15,
              color: ink,
              spacing: 0.5,
            ),
          ),
        ),
      ),
      Positioned(
        left: 136 + x,
        top: btnY,
        child: KitButton(
          key: const Key('unit.max'),
          color: 'navy',
          width: 102,
          height: 36,
          onTap: canLv
              ? () {
                  setState(() => g.levelUpMax(_u));
                  Haptics.instance.play(HapticEvent.progress);
                }
              : null,
          child: PixText(t('unit.level_max'), size: 15),
        ),
      ),
      if (u.level < cap)
        Positioned(
          key: const ValueKey('unit_level_cost'),
          left: 28,
          top: costY,
          height: 22,
          child: Row(
            children: [
              const Kit(
                'assets/icons/cur_xp_scroll.png',
                width: 16,
                height: 16,
              ),
              const SizedBox(width: 5),
              NumText(fmtNum(cost.scrolls), size: 11),
              const SizedBox(width: 16),
              const Kit('assets/icons/cur_gold.png', width: 16, height: 16),
              const SizedBox(width: 5),
              NumText(fmtNum(cost.gold), size: 11),
            ],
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

  UnitSnapshot _snapshot(OwnedUnit u) {
    // In the squad, its stats include the squad's synergy bonuses.
    final slot = g.s.squad.entries
        .where((e) => e.value == u.iid)
        .map((e) => e.key)
        .firstOrNull;
    if (slot != null) {
      for (final s in g.squadSnapshot().units.values) {
        if (s.unitId == u.unitId) return s;
      }
    }
    return g.builder.snapshot(g.buildOf(u), inSquad: false);
  }

  void _levelUp() {
    setState(() => g.levelUp(_u));
    Haptics.instance.play(HapticEvent.progress);
    if (widget.tutorialPointer) widget.onTutorialLevelUp?.call();
  }

  // ---------------------------------------------------------------- shrine

  /// The shrine panel from 76 to [sB].
  List<Widget> _shrine(UiGrid grid, OwnedUnit u, UnitDef def, double sB) {
    final pedY = sB - 58;
    final unit = artBox(grid, 128, 192);
    final shinyOwned = g.s.roster.any((r) => r.unitId == u.unitId && r.shiny);
    final shiny = u.shiny || (_shinyView && shinyOwned);
    final showShiny = _shinyView && shinyOwned;
    // Left-hand pieces keep their place in the widened panel, the centre
    // (forms, pedestal, unit) moves to its middle, the right-hand pieces
    // (tier, gear) to its right end.
    final l = _e / 2, c = _e, r = _e * 1.5;
    Widget form(String label, double x, bool on, VoidCallback? tap) =>
        Positioned(
          left: x,
          top: 96,
          child: GestureDetector(
            onTap: tap,
            // The form on show (Q64): lifted with the gold rim.
            child: SelectGlow(
              on: on,
              child: Framed(
                image: Kit.built('btn_${on ? 'gold' : 'navy'}_96x32'),
                width: 96,
                height: 32,
                lip: 3,
                child: on
                    ? _Plain(label.toUpperCase(), size: 11, color: ink)
                    : PixText(label, size: 11),
              ),
            ),
          ),
        );
    Widget badge(double x, double y, String text, Color bg, Color fg) =>
        Positioned(
          left: x,
          top: y,
          child: Container(
            height: 24,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              color: bg,
              border: Border.all(color: ink, width: 2),
            ),
            foregroundDecoration: BoxDecoration(border: Border.all(color: _g1)),
            alignment: Alignment.center,
            child: PixText(text, size: 11, color: fg),
          ),
        );
    Widget gearSlot(double y, String key, String icon) => Positioned(
      key: ValueKey('unit_gear_$key'),
      left: 626 + r,
      top: y,
      child: Framed(
        image: Kit.built('gslot_52_empty'),
        width: 52,
        height: 52,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            NumText(t(key).toUpperCase(), size: 8, color: _n5, bold: true),
            const SizedBox(height: 2),
            Opacity(
              opacity: 0.3,
              child: ColorFiltered(
                colorFilter: const ColorFilter.matrix(_greyscale),
                child: Kit('assets/icons/$icon.png', width: 30, height: 30),
              ),
            ),
          ],
        ),
      ),
    );
    return [
      Positioned(
        left: 260 + l,
        top: 76,
        child: _panel('pnl_440x300', 440, 300, 440 + _e, sB - 76),
      ),
      // The myth's temple backdrop (mockup img/bg_othrys_960.png: the
      // Othrys plaza strip from x 80, shown at the page's scale).
      Positioned(
        left: 268 + l,
        top: 84,
        width: 424 + _e,
        height: sB - 92,
        child: ClipRect(
          child: Stack(
            children: [
              coverArt(
                'assets/backgrounds/bg_othrys_b.png',
                key: const ValueKey('shrine_bg'),
                boxW: 424 + _e,
                boxH: sB - 92,
                left: -388 - l,
                top: -144 + (pedY - 318),
              ),
              Positioned.fill(
                child: ColoredBox(color: ink.withValues(alpha: 0.15)),
              ),
            ],
          ),
        ),
      ),
      Positioned(
        left: 384 + c,
        top: pedY,
        child: Kit(Kit.built('pedestal'), width: 180, height: 36),
      ),
      // The unit at the whole art scale nearest 192 (154 on a 432 grid);
      // the form switch draws over its halo there.
      Positioned(
        key: const ValueKey('unit_shrine_art'),
        left: 476 + c - unit / 2,
        top: pedY + 4 - unit,
        child: Kit(
          'assets/units/unit_${u.unitId}${shiny ? '_shiny' : ''}.png',
          width: unit,
          height: unit,
        ),
      ),
      form(
        t('unit.form.normal'),
        300 + c,
        !showShiny,
        () => setState(() => _shinyView = false),
      ),
      form(
        t('unit.form.shiny'),
        402 + c,
        showShiny,
        shinyOwned ? () => setState(() => _shinyView = true) : null,
      ),
      form(t('unit.form.skins'), 504 + c, false, null),
      Positioned(
        left: 284 + l,
        top: 138,
        child: Kit(Kit.built('el_${def.element}'), width: 30, height: 30),
      ),
      badge(282 + l, 174, t('element.${def.element}'), _n1, cream),
      for (final (i, role) in def.roles.indexed)
        badge(282 + l, 202.0 + 28 * i, t('role.$role'), _n1, _ab3),
      if (t.has('pantheon.${def.pantheon}'))
        badge(
          282 + l,
          202.0 + 28 * def.roles.length,
          t('pantheon.${def.pantheon}'),
          _lap,
          cream,
        ),
      badge(630 + r, 136, t('unit.tier.t${def.tier}'), _g0, gold),
      for (final (i, (key, icon)) in const [
        ('unit.gear.head', 'gear_titanbane_helm'),
        ('unit.gear.body', 'gear_titanbane_cuirass'),
        ('unit.gear.arm', 'gear_titanbane_bracer'),
      ].indexed)
        gearSlot(170 + 60.0 * i, key, icon),
    ];
  }

  // ------------------------------------------------------ below the shrine

  /// The panel under the shrine at [top], [h] tall.
  List<Widget> _below(OwnedUnit u, double top, double h) {
    final linesY = top + 30;
    final blessY = top + 62;
    final btnY = top + 86;
    final inSquad = g.s.squad.values.contains(u.iid);
    final l = _e / 2, c = _e, r = _e * 1.5;
    final copies = g.ascensionCopies(u);
    final need = g.ascensionNeed(u);
    final evo = g.evolveCheck(u);
    final evoReady = evo.ok;
    final ascLine = [
      '${_o('unlock.ascension')} ${u.stars}★',
      if (need != null && copies >= need)
        t('unit.ascend.ready')
      else if (need != null)
        t('unit.ascend.copies', {'have': copies, 'need': need}),
    ].join(' · ');
    return [
      Positioned(
        left: 260 + l,
        top: top,
        child: _panel('pnl_440x150', 440, 150, 440 + _e, h),
      ),
      Positioned(
        left: 280 + l,
        top: linesY,
        height: 22,
        child: Row(
          children: [
            for (var i = 1; i <= g.maxStars; i++) ...[
              Kit(
                Kit.built(i <= u.stars ? 'star_on' : 'star_off'),
                width: 9,
                height: 9,
              ),
              const SizedBox(width: 2),
            ],
            const SizedBox(width: 6),
            _Plain(ascLine, size: 10, color: _f3),
          ],
        ),
      ),
      Positioned(
        left: 540 + r,
        top: linesY,
        width: 140,
        height: 22,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            const Kit('assets/icons/role_striker.png', width: 16, height: 16),
            const SizedBox(width: 6),
            NumText(fmtNum(g.unitPower(u)), size: 15, color: gold),
          ],
        ),
      ),
      Positioned(
        left: 280 + l,
        top: blessY,
        width: 400 + _e,
        height: 14,
        child: Align(
          alignment: Alignment.centerLeft,
          child: _Plain(
            '${t('unit.blessing')} · ${t('unit.blessing.none')}',
            size: 10,
            color: _n5,
          ),
        ),
      ),
      Positioned(
        left: 280 + c,
        top: btnY,
        child: SizedBox(
          width: 176,
          height: 44,
          child: Center(
            child: KitButton.std(
              key: const Key('unit.addToSquad'),
              color: 'green',
              wide: true,
              onTap: inSquad ? null : _addToSquad,
              child: PixText(
                inSquad ? t('squad.in_squad') : t('unit.add_to_squad'),
                size: 15,
              ),
            ),
          ),
        ),
      ),
      // Ascension unlocks later (Summoner level 7, GDD §7.3); shown only.
      Positioned(
        left: 464 + c,
        top: btnY,
        child: GestureDetector(
          child: Framed(
            image: Kit.built('btn_violet_104x44'),
            width: 104,
            height: 44,
            lip: 3,
            child: PixText(t('unit.ascend'), size: 15),
          ),
        ),
      ),
      Positioned(
        left: (evoReady ? 577 : 576) + c,
        top: btnY,
        child: GestureDetector(
          key: const Key('unit.evolve'),
          onTap: () => _evolveTapped(evo),
          child: Framed(
            image: Kit.built(evoReady ? 'btn_gold_103x44' : 'btn_stone_104x44'),
            width: evoReady ? 103 : 104,
            height: 44,
            lip: 3,
            child: PixText(
              t('unit.evolve'),
              size: 15,
              color: evoReady ? ink : cream,
            ),
          ),
        ),
      ),
    ];
  }

  void _addToSquad() {
    if (widget.onAddToSquad != null) {
      widget.onAddToSquad!();
      setState(() {});
      return;
    }
    final free = _slotOrder.where((s) => !g.s.squad.containsKey(s));
    if (free.isEmpty) {
      Navigator.of(context).pop(widget.iid);
      return;
    }
    setState(() => g.setSlot(free.first, widget.iid));
  }

  void _evolveTapped(EvolveCheck k) {
    if (k.step == null) {
      showToast(context, t('unit.evolve.no_line'));
      return;
    }
    if (k.blocks.contains(EvolveBlock.locked)) {
      final lv = g.unlockLevel('evolution');
      if (lv != null) {
        showToast(
          context,
          t('common.unlocks_at', {
            'condition': t('common.lv', {'level': lv}),
          }),
        );
      }
      return;
    }
    showDialog<void>(
      context: context,
      barrierColor: const Color(0x990D0B14),
      builder: (_) => _EvolveSheet(
        g: g,
        t: t,
        unit: _u,
        onConfirm: () {
          g.evolve(_u);
          Haptics.instance.play(HapticEvent.progress);
          Navigator.of(context).pop();
          setState(() {});
        },
      ),
    );
  }

  // ---------------------------------------------------------------- skills

  List<Widget> _skills(OwnedUnit u, UnitDef def, double pB) {
    final sk = def.skills;
    // Pinned to the right edge; a quarter of the spare width widens it.
    final x = 728 + _e * 1.5;
    final tw = 210 + _e / 2;
    final passive = sk.passives.first;
    return [
      Positioned(
        left: 708 + _e * 1.5,
        top: 76,
        child: _panel('pnl_250x456', 250, 456, 250 + _e / 2, pB - 76),
      ),
      Positioned(
        left: x,
        top: 96,
        child: PixText(_o('unit.skills'), size: 13, color: gold),
      ),
      Positioned(
        left: x,
        top: 120,
        child: _Plain(
          '${t('unit.skill.ultimate')} · ${t(sk.ultimate.nameKey)}'
              .toUpperCase(),
          size: 12,
          color: gold,
          outline: true,
          spacing: 0.5,
        ),
      ),
      Positioned(
        left: x,
        top: 140,
        width: tw,
        child: _Plain(skillText(t, sk.ultimate), size: 10, lineHeight: 15),
      ),
      // Skill enhancement comes with Myth Relics (M7); shown only.
      Positioned(
        left: x,
        top: 204,
        child: Framed(
          image: Kit.built('btn_navy_110x32'),
          width: 110,
          height: 32,
          lip: 3,
          child: PixText(t('unit.skill.enhance'), size: 15),
        ),
      ),
      Positioned(
        left: 846 + _e * 1.5,
        top: 212,
        child: NumText(t('common.lv', {'level': 1}), size: 12),
      ),
      Positioned(
        left: x,
        top: 252,
        child: _Plain(
          '${t('unit.skill.passive')} · ${t(passive.nameKey)}'.toUpperCase(),
          size: 12,
          color: gold,
          outline: true,
          spacing: 0.5,
        ),
      ),
      Positioned(
        left: x,
        top: 272,
        width: tw,
        child: _Plain(
          [for (final p in sk.passives) skillText(t, p)].join('\n'),
          size: 10,
          lineHeight: 15,
          maxLines: 4,
        ),
      ),
      Positioned(
        left: x,
        top: 334,
        width: tw,
        child: _Plain(
          '${t('unit.skill.basic')} · ${skillText(t, sk.basic)}',
          size: 10,
          color: _n5,
          maxLines: 1,
        ),
      ),
      Positioned(
        left: x,
        top: 362,
        width: tw,
        height: 2,
        child: const ColoredBox(color: _g1),
      ),
      Positioned(
        left: x,
        top: 374,
        child: PixText(t('unit.lore'), size: 12, color: gold),
      ),
      Positioned(
        key: const ValueKey('unit_lore'),
        left: x,
        top: 394,
        width: tw,
        child: _Plain(
          _o('unit.${u.unitId}.lore'),
          size: 10,
          color: _n5,
          lineHeight: 15,
        ),
      ),
    ];
  }
}

/// Builds a skill's effect text from data with the strings.md §6.7
/// templates: one template per effect joined by "; ", the trigger phrase
/// in front for passives. Numbers come from units.json.
String skillText(Strings t, Skill s) {
  String snake(String n) =>
      n.replaceAllMapped(RegExp('[A-Z]'), (m) => '_${m[0]!.toLowerCase()}');
  String num0(num? v) =>
      v == null ? '' : (v == v.roundToDouble() ? '${v.round()}' : '$v');
  final parts = <String>[];
  for (final e in s.effects) {
    final key = 'fx.${snake(e.type.name)}';
    if (!t.has(key)) continue;
    final target = e.target == null
        ? ''
        : t.has('tgt.${e.target}')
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
  var text = parts.join('; ');
  final trig = s.trigger;
  if (trig != null && t.has('trig.${trig.on}')) {
    text =
        '${t('trig.${trig.on}', {'s': num0(trig.s), 'threshold': num0(trig.threshold == null ? null : trig.threshold! * 100), 'once': trig.oncePer ?? ''})} $text';
  }
  if (text.isEmpty) return text;
  return '${text[0].toUpperCase()}${text.substring(1)}.';
}

/// The evolve checklist (ui-spec §6.5): what the unit becomes, each
/// requirement with have / need, and Confirm when every one is met.
class _EvolveSheet extends StatelessWidget {
  const _EvolveSheet({
    required this.g,
    required this.t,
    required this.unit,
    required this.onConfirm,
  });

  final GameModel g;
  final Strings t;
  final OwnedUnit unit;
  final VoidCallback onConfirm;

  static String icon(String item) {
    if (item.startsWith('sigil.')) {
      final myth = item.substring(6);
      return 'sigil_${myth == 'mesopotamian' ? 'meso' : myth}';
    }
    if (item.startsWith('crest.')) return 'crest_${item.substring(6)}';
    return switch (item) {
      EvoItem.dust => 'cur_eternal_dust',
      EvoItem.core => 'cur_divine_core',
      EvoItem.gold => 'cur_gold',
      _ => 'cur_event_points',
    };
  }

  static String nameKey(String item) {
    if (item.startsWith('sigil.')) return 'item.$item';
    if (item.startsWith('crest.')) return 'item.crest';
    if (item.startsWith('event_relic.')) return 'item.event_relic';
    return 'item.$item';
  }

  @override
  Widget build(BuildContext context) {
    final k = g.evolveCheck(unit);
    final step = k.step!;
    final name = t('unit.${unit.unitId}.name');
    final next = t('unit.${step.to}.name');
    Widget row(bool met, Widget lead, String text, String amount) => SizedBox(
      height: 26,
      child: Row(
        children: [
          SizedBox(width: 20, child: Center(child: lead)),
          const SizedBox(width: 8),
          Expanded(
            child: PixText(text, size: 11, upper: false, align: TextAlign.left),
          ),
          _Plain(amount, size: 11, color: met ? leaf3 : flame1, outline: true),
        ],
      ),
    );
    final itemRows = [
      for (final e in k.cost.entries)
        row(
          !k.missing.containsKey(e.key),
          Kit('assets/icons/${icon(e.key)}.png', width: 16, height: 16),
          t(nameKey(e.key)),
          '${fmtNum(g.itemCount(e.key))}/${fmtNum(e.value)}',
        ),
    ];
    // On the tall stage with the screen (owner 2026-12-15): the 540 × 336
    // card at its place in the centred 960 × 540 frame.
    return ModalStage(
      tall: true,
      builder: (context, _) => Stack(
        children: [
          Positioned(
            key: const ValueKey('evolve_card'),
            left: 210,
            top: 102,
            width: 540,
            height: 336,
            child: Material(
              type: MaterialType.transparency,
              child: Stack(
                children: [
                  Positioned.fill(child: Kit(Kit.built('mod_540x336'))),
                  Positioned(
                    left: 0,
                    right: 0,
                    top: 22,
                    child: PixText(
                      t('evolve.title', {'unit': name}),
                      size: 16,
                      color: gold,
                    ),
                  ),
                  Positioned(
                    left: 40,
                    right: 40,
                    top: 50,
                    child: PixText(
                      t('evolve.body', {'unit': name, 'next': next}),
                      size: 11,
                      upper: false,
                    ),
                  ),
                  Positioned(
                    left: 60,
                    right: 60,
                    top: 88,
                    child: Column(
                      children: [
                        row(
                          !k.blocks.contains(EvolveBlock.belowLevelCap),
                          const Kit(
                            'assets/icons/cur_xp_scroll.png',
                            width: 16,
                            height: 16,
                          ),
                          t('unit.level_max'),
                          '${t('common.lv', {'level': unit.level})}/${k.levelCap}',
                        ),
                        row(
                          !k.blocks.contains(EvolveBlock.belowAscension),
                          Kit(Kit.built('star_on'), width: 9, height: 9),
                          t('unlock.ascension'),
                          '${unit.stars}★/${step.requires.minAscension}★',
                        ),
                        ...itemRows,
                      ],
                    ),
                  ),
                  if (k.missing.isNotEmpty)
                    Positioned(
                      left: 40,
                      right: 40,
                      top: 250,
                      child: PixText(
                        key: const ValueKey('evolve_need'),
                        t('unit.evolve.need', {
                          'materials': [
                            for (final e in k.missing.entries)
                              '${fmtNum(e.value)} ${t(nameKey(e.key))}',
                          ].join(', '),
                        }),
                        size: 11,
                        color: _f3,
                        upper: false,
                        maxLines: 2,
                      ),
                    ),
                  Positioned(
                    left: 270 - 8 - 140,
                    bottom: 18,
                    child: KitButton(
                      color: 'navy',
                      width: 140,
                      height: 40,
                      onTap: () => Navigator.of(context).pop(),
                      child: PixText(t('common.cancel'), size: 15),
                    ),
                  ),
                  Positioned(
                    left: 270 + 8,
                    bottom: 18,
                    child: KitButton(
                      key: const Key('evolve.confirm'),
                      color: 'gold',
                      width: 120,
                      height: 40,
                      onTap: k.ok ? onConfirm : null,
                      child: PixText(t('common.confirm'), size: 15, color: ink),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Runs of a label as the mockups set them (06-unit-detail.html): every
/// number (with its decimals and "%") in Silkscreen like the `.N` spans,
/// and "★", which the pixel fonts lack, as the kit's 9 px `star_on` at 1×.
List<InlineSpan> richSpans(String text) {
  const num = TextStyle(fontFamily: 'Silkscreen', fontWeight: FontWeight.w400);
  final spans = <InlineSpan>[];
  var at = 0;
  for (final m in RegExp(r'\d+(?:\.\d+)?[%KMB]?|★').allMatches(text)) {
    if (m.start > at) spans.add(TextSpan(text: text.substring(at, m.start)));
    spans.add(
      m[0] == '★'
          ? WidgetSpan(
              alignment: PlaceholderAlignment.middle,
              child: Kit(
                Kit.built('star_on'),
                key: const ValueKey('inline_star'),
                width: 9,
                height: 9,
              ),
            )
          : TextSpan(text: m[0], style: num),
    );
    at = m.end;
  }
  if (at < text.length) spans.add(TextSpan(text: text.substring(at)));
  return spans;
}

/// Text without the ink outline (mockup labels without `.ol`), mixed case.
class _Plain extends StatelessWidget {
  const _Plain(
    this.text, {
    required this.size,
    this.color = textLight,
    this.number = false,
    this.lineHeight,
    this.maxLines,
    this.outline = false,
    this.spacing = 0,
  });

  final String text;
  final double size;
  final Color color;
  final bool number;
  final double? lineHeight;
  final int? maxLines;

  /// The 1 px ink outline of `.ol` labels.
  final bool outline;

  /// Letter spacing of the mockup's `.L` labels (0.5 UI px).
  final double spacing;

  @override
  Widget build(BuildContext context) {
    // ui-spec §9 Large-text step on wide phones; the line pitch grows by
    // the same amount.
    final fs = UiGrid.maybeOf(context)?.textSize(size) ?? size;
    final lh = lineHeight == null ? null : lineHeight! + fs - size;
    // Q65: ink labels on gold or wooden button faces draw cream, outlined.
    final onGold = color == ink && GoldFace.of(context);
    return _text(fs, lh, onGold ? cream : color, outline || onGold);
  }

  Widget _text(double size, double? lineHeight, Color color, bool outline) =>
      Text.rich(
        number ? TextSpan(text: text) : TextSpan(children: richSpans(text)),
        maxLines: maxLines,
        overflow: maxLines == null ? null : TextOverflow.clip,
        textHeightBehavior: const TextHeightBehavior(
          leadingDistribution: TextLeadingDistribution.even,
        ),
        style: TextStyle(
          fontFamily: number ? 'Silkscreen' : 'PixelifySans',
          fontWeight: number ? FontWeight.w400 : FontWeight.w600,
          fontSize: size,
          height: lineHeight == null ? 1.0 : lineHeight / size,
          color: color,
          letterSpacing: spacing,
          shadows: outline
              ? [
                  for (final o in const [
                    Offset(1, 0),
                    Offset(-1, 0),
                    Offset(0, 1),
                    Offset(0, -1),
                  ])
                    Shadow(color: ink, offset: o),
                ]
              : null,
        ),
      );
}

const _greyscale = <double>[
  0.2126, 0.7152, 0.0722, 0, 0, //
  0.2126, 0.7152, 0.0722, 0, 0, //
  0.2126, 0.7152, 0.0722, 0, 0, //
  0, 0, 0, 1, 0,
];

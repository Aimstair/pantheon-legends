import 'dart:math' as math;
import 'dart:ui' show PointerDeviceKind;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pl_content/pl_content.dart';
import 'package:pl_econ/pl_econ.dart';
import 'package:pl_sim/pl_sim.dart';

import '../app.dart';
import '../core/boot.dart';
import '../state/game.dart';
import '../state/game_modes.dart';
import 'kit.dart';
import 'pixel_image.dart' show snapArtScale;
import 'result_modal.dart' show actDisplayName, actRowLine, sigilIcon;
import 'screen_frame.dart';
import 'settings_screen.dart' show SettingsToggleFace;
import 'wide_panel.dart' show SlicedPanel;

/// Mode tabs (ui-spec §6.2).
enum ModesTab { story, infinite, legends, raids, events }

// Mockup palette (kit3.css) not in kit.dart.
const _n4 = Color(0xFF847C96);
const _n5 = Color(0xFFB3ABC0);
const _g1 = Color(0xFF9A6A1C);
const _g2 = Color(0xFFD4A02A);
const _f2 = Color(0xFFE0502A);
const _f3 = Color(0xFFFF9A3C);
const _ink = ink;

/// Modes (ui-spec §6.2, mockup 07 "Temple Steps"): tabs, then three columns
/// (chapters / acts, milestones or trials / detail). Story pops `true` after
/// moving the save to the chosen act (Home starts it as before); Infinite
/// and Legend pop a [ModeRun] for Home to start and pay (M5 report).
/// On the Q59 grid (960 wide, 432–720 tall) the tabs keep to the header and
/// the three columns run to the bottom margin: below 540 the chapter cards,
/// the act rows and the detail panel's body (preview strip to rewards, at
/// the mockup's sizes) scroll in their columns, with the detail title on
/// top and Fight anchored to the bottom; above 540 the mockup's layout is
/// centred under the header.
class ModesScreen extends ConsumerStatefulWidget {
  const ModesScreen({super.key, this.initialTab = ModesTab.story});

  final ModesTab initialTab;

  @override
  ConsumerState<ModesScreen> createState() => _ModesScreenState();
}

class _ModesScreenState extends ConsumerState<ModesScreen> {
  late final GameModel g = ref.read(gameProvider);
  late final Strings t = ref.read(stringsProvider);
  late final ModesProgress p = ref.read(modesProgressProvider);
  late final ModeRewards mr = g.modeRewards;
  late ModesTab _tab = widget.initialTab;
  late int _chapter = g.s.chapter;
  late int _act = g.s.act;
  String? _legendId;

  /// The grid this build lays out on (Q59).
  UiGrid _grid = const UiGrid(width: 960, height: 540, scale: 1);

  /// Units the grid is short of 540 (0–108).
  double get _s => _grid.shortBy.clamp(0.0, 108.0);

  /// Above 540: the mockup's body moves down by half the extra height.
  double get _dy =>
      ((_grid.height - UiStage.gridH) / 2).clamp(0.0, double.infinity);

  /// The columns' height (430 on the mockup).
  double get _colH => 430 - _s;

  // ---------------------------------------------------------------- story

  bool _cleared(int ch, int act) =>
      ch < g.s.clearedChapter ||
      (ch == g.s.clearedChapter && act <= g.s.clearedAct);

  bool _actOpen(int ch, int act) {
    if (_cleared(ch, act)) return true;
    final s = g.s;
    if (s.clearedChapter == 0) return ch == 1 && act == 1;
    if (s.clearedAct >= 10) return ch == s.clearedChapter + 1 && act == 1;
    return ch == s.clearedChapter && act == s.clearedAct + 1;
  }

  bool _isNext(int ch, int act) => _actOpen(ch, act) && !_cleared(ch, act);

  List<StoryAct> _acts(int ch) =>
      g.content.waves.acts.where((a) => a.chapter == ch).toList()
        ..sort((a, b) => a.act.compareTo(b.act));

  int _actsCleared(int ch) =>
      _acts(ch).where((a) => _cleared(ch, a.act)).length;

  bool _chapterReached(int ch) => ch == 1 || g.s.chaptersCleared() >= ch - 1;

  String _place(int ch) => t('chapter.$ch.short');

  // ---------------------------------------------------------------- tabs

  bool _tabOpen(ModesTab tab) => switch (tab) {
    ModesTab.story => true,
    ModesTab.infinite => g.infiniteOpen(1),
    ModesTab.legends => g.legendOpen(p, 1),
    ModesTab.raids => false,
    ModesTab.events => false,
  };

  String _lockReason(ModesTab tab) => switch (tab) {
    ModesTab.raids => t('unlock_cond.chapter', {'place': _place(2)}),
    ModesTab.events => t('unlock_cond.level', {
      'n': g.unlockLevel('events') ?? 0,
    }),
    _ => t('unlock_cond.chapter', {'place': _place(1)}),
  };

  void _pickTab(ModesTab tab) {
    if (!_tabOpen(tab)) {
      showToast(context, _lockReason(tab));
      return;
    }
    setState(() {
      _tab = tab;
      if (tab != ModesTab.story) _chapter = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ScreenFrame.grid(
      title: t('modes.tab.${_tab.name}'),
      g: g,
      gridBuilder: (grid) {
        _grid = grid;
        return [
          for (final (i, tab) in ModesTab.values.indexed)
            Positioned(
              left: 16 + 100.0 * i,
              top: 70 + _dy,
              child: GestureDetector(
                key: ValueKey('modes_tab_${tab.name}'),
                onTap: () => _pickTab(tab),
                child: Framed(
                  image: Kit.built(
                    tab == _tab ? 'tab_on_96x30' : 'tab_off_96x30',
                  ),
                  width: 96,
                  height: 30,
                  child: PixText(
                    t('modes.tab.${tab.name}'),
                    size: 12,
                    color: tab == _tab ? _ink : (_tabOpen(tab) ? cream : _n4),
                  ),
                ),
              ),
            ),
          ..._chapterColumn(),
          ...switch (_tab) {
            ModesTab.infinite => _infinite(),
            ModesTab.legends => _legends(),
            _ => _story(),
          },
        ];
      },
    );
  }

  // ---------------------------------------------------------- chapters

  List<Widget> _chapterColumn() {
    final chapters = g.content.stages.chapters.take(4).toList();
    // The cards scroll inside the column when it is shorter than the four
    // of them (below 540, Q59).
    final top = 118 + _dy;
    final viewH = _colH - 28;
    return [
      Positioned(
        left: 8,
        top: 104 + _dy,
        child: Kit(Kit.built('col_220x430'), width: 220, height: _colH),
      ),
      Positioned(
        key: const ValueKey('modes_chapters'),
        left: 8,
        top: top,
        width: 220,
        height: viewH,
        child: ClipRect(
          child: SingleChildScrollView(
            child: SizedBox(
              width: 220,
              height: 6 + 98.0 * chapters.length,
              child: Stack(
                children: [
                  for (final (i, c) in chapters.indexed)
                    ..._chapterCard(i, c, -8, -118),
                ],
              ),
            ),
          ),
        ),
      ),
    ];
  }

  List<Widget> _chapterCard(int i, ChapterDef c, double ox, double oy) {
    final y = 124.0 + 98 * i + oy;
    final open =
        _chapterReached(c.id) &&
        g.content.waves.acts.any((a) => a.chapter == c.id);
    final on = c.id == _chapter;
    final total = _acts(c.id).length;
    return [
      Positioned(
        left: 28 + ox,
        top: y,
        child: GestureDetector(
          key: ValueKey('modes_chapter_${c.id}'),
          onTap: open && _tab == ModesTab.story
              ? () => setState(() {
                  _chapter = c.id;
                  _act = _acts(c.id)
                      .firstWhere(
                        (a) => _isNext(c.id, a.act),
                        orElse: () => _acts(c.id).first,
                      )
                      .act;
                })
              : null,
          child: Kit(
            Kit.built(on ? 'chv_180x92_on' : 'chv_180x92'),
            width: 180,
            height: 92,
          ),
        ),
      ),
      Positioned(
        left: 36 + ox,
        top: y + 8,
        child: _BgCrop(
          bg: c.bg.first,
          width: 164,
          height: 42,
          dx: 0,
          dy: 0,
          dim: !open,
        ),
      ),
      _text(38 + ox, y + 56, t('chapter.${c.id}.myth_part'), 9, _n4),
      _text(38 + ox, y + 68, _place(c.id), 13, open ? gold : _n4),
      Positioned(
        left: 86 + ox,
        top: y + 70,
        width: 112,
        child: Align(
          alignment: Alignment.centerRight,
          child: open
              ? NumText('${_actsCleared(c.id)}/$total', size: 9, color: leaf3)
              : PixText(
                  c.id == 1
                      ? ''
                      : t('unlock_cond.chapter', {'place': _place(c.id - 1)}),
                  size: 9,
                  color: _n4,
                  upper: false,
                ),
        ),
      ),
    ];
  }

  // ---------------------------------------------------------------- story

  List<Widget> _story() {
    final acts = _acts(_chapter);
    final sel = acts.firstWhere((a) => a.act == _act, orElse: () => acts.first);
    return [
      ..._middleFrame(
        _place(_chapter),
        '${_actsCleared(_chapter)}/${acts.length}',
      ),
      _rowList([
        for (final (i, a) in acts.take(10).indexed)
          ..._row(
            i,
            num: '${a.chapter}-${a.act}',
            name: actDisplayName(t('act.${a.chapter}.${a.act}')),
            state: _cleared(a.chapter, a.act)
                ? _RowState.done
                : _isNext(a.chapter, a.act)
                ? _RowState.next
                : _RowState.lock,
            boss: _bossOf(a.waves) != null,
            selected: a.act == sel.act,
            onTap: _actOpen(a.chapter, a.act)
                ? () => setState(() => _act = a.act)
                : null,
            key: 'modes_act_${a.chapter}_${a.act}',
          ),
      ], acts.take(10).length),
      ..._detail(
        title: actRowLine(t, sel.chapter, sel.act),
        chapter: sel.chapter,
        info: [
          t('modes.waves', {'n': sel.waves.length}),
          if (_firstElite(sel.waves) case final n?)
            t('modes.elites_from', {'n': n}),
          if (_bossWave(sel.waves) case final n?) t('modes.boss_on', {'n': n}),
        ],
        waves: sel.waves,
        d: (sel.waves.last.d ?? 0).toDouble(),
        firstTiles: [
          _Tile(
            'cur_offerings',
            'gold',
            g.rewards.storyFirstClearOfferings(sel.chapter, sel.act),
            t('item.offerings'),
          ),
          ...storySigilTiles(sel.chapter, first: true),
          _Tile(
            'cur_fate_thread',
            'prism',
            storyFirstClearFateThreads(sel),
            t('item.fate_thread'),
          ),
          _Tile(
            'cur_gold',
            'bronze',
            g.rewards.storyActPay([
              for (final w in sel.waves) w.d ?? 0,
            ], first: true).gold,
            t('item.gold'),
          ),
        ],
        repeatTiles: [
          _Tile(
            'cur_offerings',
            'gold',
            g.rewards.storyReplayOfferings((sel.waves.last.d ?? 0).toDouble()),
            t('item.offerings'),
          ),
          ...storySigilTiles(sel.chapter, first: false),
          _Tile(
            'cur_gold',
            'bronze',
            g.rewards.storyActPay([
              for (final w in sel.waves) w.d ?? 0,
            ], first: false).gold,
            t('item.gold'),
          ),
        ],
        canFight: _actOpen(sel.chapter, sel.act),
        onFight: () {
          g.s
            ..chapter = sel.chapter
            ..act = sel.act;
          g.commit();
          Navigator.of(context).pop(true);
        },
        autoNext: true,
      ),
    ];
  }

  /// The chapter myth's Sigils for a story clear (economy §6.2, read from
  /// economy.json `sigils`): first clear or the base replay amount.
  List<_Tile> storySigilTiles(int chapter, {required bool first}) {
    final rules = g.content.economy.sigils;
    final myth = g.chapterDef(chapter).myth;
    return [
      _Tile(
        sigilIcon(myth),
        'silver',
        first ? rules.firstClear : rules.replay,
        t('item.sigil.$myth'),
      ),
    ];
  }

  /// Fate Threads for a story act's first clear (economy §10.1, from
  /// economy.json `fate_threads`): more on the boss acts.
  int storyFirstClearFateThreads(StoryAct a) {
    final ft = g.content.economy.fateThreads;
    return _bossOf(a.waves) != null
        ? ft.storyBossFirstClear
        : ft.storyFirstClear;
  }

  // ------------------------------------------------------------- infinite

  List<Widget> _infinite() {
    const ch = 1;
    final best = p.infiniteBest[ch] ?? 0;
    final every = mr.milestoneEvery(ch);
    final next = mr.nextMilestone(ch, best);
    // Ten milestones, the next one fourth from the top when it can be.
    final firstRow = (next ~/ every - 3).clamp(1, 1 << 30);
    final gen = InfiniteGen(g.content, ch);
    final previewWave = gen.wave(1, Rng.fromInt(0));
    final ich = g.content.stages.infinite.perChapter[ch]!;
    final nd = mr.infiniteD(ch, next);
    final first = mr.infiniteRun(
      ch,
      wavesCleared: next,
      previousBest: next - 1,
    );
    final rep = mr.infiniteRun(ch, wavesCleared: next, previousBest: next);
    final relicIcon = _relicIcon(g.chapterDef(ch).myth);
    return [
      ..._middleFrame(
        t('modes.infinite_name', {'place': _place(ch)}),
        t('modes.infinite_best', {'n': best}),
      ),
      _rowList([
        for (var i = 0; i < 10; i++)
          ..._row(
            i,
            num: '${(firstRow + i) * every}',
            name: t('modes.infinite_milestone', {'n': (firstRow + i) * every}),
            state: (firstRow + i) * every <= best
                ? _RowState.done
                : (firstRow + i) * every == next
                ? _RowState.next
                : _RowState.lock,
            boss: true,
            selected: (firstRow + i) * every == next,
            onTap: null,
            key: 'modes_milestone_${(firstRow + i) * every}',
          ),
      ], 10),
      ..._detail(
        title: t('modes.infinite_name', {'place': _place(ch)}),
        chapter: ch,
        info: [
          t('modes.infinite_best', {'n': best}),
          t('modes.elites_from', {
            'n': g.content.stages.infinite.eliteChance.fromWave,
          }),
          t('modes.boss_on', {'n': ich.bossEvery}),
        ],
        waves: [
          previewWave,
          for (final b in ich.bossPool)
            WaveDef(
              wave: ich.bossEvery,
              slots: [WaveSlot(boss: b, row: 'front', pos: 2)],
            ),
          WaveDef(
            wave: g.content.stages.infinite.eliteChance.fromWave,
            slots: [
              WaveSlot(
                enemy: ich.enemies.first,
                row: 'front',
                pos: 1,
                elite: true,
              ),
            ],
          ),
        ],
        d: nd,
        firstLabel: t('modes.infinite_milestone', {'n': next}),
        firstTiles: [
          _Tile(
            'cur_offerings',
            'gold',
            first.milestoneOfferings,
            t('item.offerings'),
          ),
          _Tile('cur_eternal_dust', 'prism', first.dustFirst, t('item.dust')),
          _Tile(
            relicIcon,
            'silver',
            first.relicsFirst,
            t('item.relic.${g.chapterDef(ch).myth}'),
          ),
        ],
        repeatTiles: [
          _Tile('cur_eternal_dust', 'prism', rep.dustRepeat, t('item.dust')),
          _Tile(
            relicIcon,
            'silver',
            rep.relicsRepeat,
            t('item.relic.${g.chapterDef(ch).myth}'),
          ),
        ],
        canFight: g.infiniteOpen(ch),
        onFight: () {
          final run = g.startInfinite(ch);
          if (run != null) Navigator.of(context).pop(run);
        },
      ),
    ];
  }

  // -------------------------------------------------------------- legends

  List<Widget> _legends() {
    const ch = 1;
    final stages = mr.legendStagesOf(ch);
    final sel = stages.firstWhere(
      (s) => s.id == _legendId,
      orElse: () => stages.firstWhere(
        (s) => g.legendStageOpen(p, s) && !p.legendCleared.contains(s.id),
        orElse: () => stages.first,
      ),
    );
    final trial = g.content.stages.legend.trials.firstWhere(
      (x) => x.id == sel.trial,
    );
    final left = g.legendAttemptsLeft(p, sel.line);
    final firstPay = mr.legendClear(sel, first: true);
    final repPay = mr.legendClear(sel, first: false);
    final crest = 'crest_${sel.line}';
    return [
      ..._middleFrame(
        t('modes.legends_tab', {'place': _place(ch)}),
        '${p.legendCleared.where((id) => stages.any((s) => s.id == id)).length}'
        '/${stages.length}',
      ),
      _rowList([
        for (final (i, s) in stages.take(10).indexed)
          ..._row(
            i,
            num: '${s.stage}',
            name: t(s.nameKey),
            state: p.legendCleared.contains(s.id)
                ? _RowState.done
                : g.legendStageOpen(p, s)
                ? _RowState.next
                : _RowState.lock,
            boss: s.twist != null,
            bossLabel: '',
            selected: s.id == sel.id,
            onTap: () => setState(() => _legendId = s.id),
            key: 'modes_legend_${s.id}',
          ),
      ], stages.take(10).length),
      ..._detail(
        title: _plain(t(trial.nameKey)),
        chapter: ch,
        info: [
          t(sel.nameKey),
          t('modes.waves', {'n': sel.waves.length}),
          if (_bossWave(sel.waves) case final n?) t('modes.boss_on', {'n': n}),
        ],
        twist: sel.twist == null ? null : t(sel.twist!.hintKey),
        waves: StageSpec.legend(g.content, sel.id).waves,
        d: sel.d.toDouble(),
        firstTiles: [
          _Tile(
            'cur_offerings',
            'gold',
            firstPay.offerings,
            t('item.offerings'),
          ),
          _Tile(crest, 'prism', firstPay.crests, t('item.crest')),
          _Tile(
            'cur_fate_thread',
            'silver',
            firstPay.fateThreads,
            t('item.fate_thread'),
          ),
        ],
        repeatTiles: [
          _Tile('cur_offerings', 'gold', repPay.offerings, t('item.offerings')),
          _Tile(crest, 'prism', repPay.crests, t('item.crest')),
        ],
        attempts: (left, mr.legendAttemptsPerDay),
        canFight: g.legendStageOpen(p, sel) && left > 0,
        onFight: () {
          final run = g.startLegend(p, sel.id);
          if (run != null) Navigator.of(context).pop(run);
        },
      ),
    ];
  }

  // -------------------------------------------------------------- shared

  List<Widget> _middleFrame(String title, String count) => [
    Positioned(
      key: const ValueKey('modes_middle'),
      left: 234,
      top: 104 + _dy,
      child: Kit(Kit.built('col_330x430'), width: 330, height: _colH),
    ),
    _text(234 + 17 + _pad, 122 + _dy, title, 13, gold),
    Positioned(
      left: 234 + 330 - 17 - _pad - 110,
      top: 124 + _dy,
      width: 110,
      child: Align(
        alignment: Alignment.centerRight,
        child: count.contains(RegExp('[A-Za-z]'))
            ? PixText(count, size: 10, color: leaf3)
            : NumText(count, size: 10, color: leaf3),
      ),
    ),
  ];

  /// The act rows in their viewport (y 140 to the column's inner bottom),
  /// scrolling when the column is shorter than the [n] rows (Q59); the
  /// selected row is scrolled into view first.
  Widget _rowList(List<Widget> rows, int n) {
    // Ends 14 above the column's bottom, inside its frame.
    final viewH = _colH - 50;
    final contentH = 4 + 37.0 * n;
    return Positioned(
      key: const ValueKey('modes_rows'),
      left: 250,
      top: 140 + _dy,
      width: 300,
      height: viewH,
      child: ClipRect(
        child: SingleChildScrollView(
          key: ValueKey('modes_rows_${_tab.name}'),
          controller: _rowScroll.putIfAbsent(
            _tab,
            () => ScrollController(
              initialScrollOffset: (37.0 * _focusRow - (viewH - 34) / 2).clamp(
                0.0,
                (contentH - viewH).clamp(0.0, double.infinity),
              ),
            ),
          ),
          child: SizedBox(
            width: 300,
            height: contentH,
            child: Stack(clipBehavior: Clip.none, children: rows),
          ),
        ),
      ),
    );
  }

  /// The row to bring into view when a tab's list first shows: the
  /// selected one.
  int _focusRow = 0;
  final Map<ModesTab, ScrollController> _rowScroll = {};

  @override
  void dispose() {
    for (final c in _rowScroll.values) {
      c.dispose();
    }
    super.dispose();
  }

  List<Widget> _row(
    int i, {
    required String num,
    required String name,
    required _RowState state,
    required bool boss,
    required bool selected,
    required VoidCallback? onTap,
    required String key,
    String? bossLabel,
  }) {
    final y = 2.0 + 37 * i;
    final dim = state == _RowState.lock;
    if (selected) _focusRow = i;
    const x0 = 4.0; // the mockup's x 254 in the viewport at x 250
    return [
      Positioned(
        left: x0,
        top: y,
        child: GestureDetector(
          key: ValueKey(key),
          onTap: onTap,
          child: Kit(
            Kit.built('step_290x34_${state.name}'),
            width: 290,
            height: 34,
          ),
        ),
      ),
      if (selected || state == _RowState.next)
        Positioned(
          left: x0,
          top: y,
          child: IgnorePointer(
            child: Container(
              width: 290,
              height: 34,
              decoration: BoxDecoration(
                border: Border.all(
                  color: selected ? const Color(0xFFFFF2B3) : _g2,
                  width: 2,
                ),
              ),
            ),
          ),
        ),
      Positioned(
        left: x0 + 10,
        top: y + 10,
        child: IgnorePointer(
          child: NumText(num, size: 12, color: dim ? _n4 : gold),
        ),
      ),
      Positioned(
        left: x0 + 48,
        top: y + 10,
        width: 150,
        child: IgnorePointer(
          child: PixText(
            name,
            size: 11,
            color: dim ? _n4 : cream,
            upper: false,
            align: TextAlign.left,
            maxLines: 1,
          ),
        ),
      ),
      if (boss && (bossLabel ?? 'x').isNotEmpty)
        _text(x0 + 172, y + 11, bossLabel ?? t('modes.boss'), 9, _f2),
      if (state != _RowState.lock)
        Positioned(
          left: x0 + 196,
          top: y + 11,
          width: 84,
          child: IgnorePointer(
            child: Align(
              alignment: Alignment.centerRight,
              child: PixText(
                state == _RowState.done ? t('modes.cleared') : t('modes.next'),
                size: 9,
                color: leaf3,
              ),
            ),
          ),
        ),
    ];
  }

  List<Widget> _detail({
    required String title,
    required int chapter,
    required List<String> info,
    required List<WaveDef> waves,
    required double d,
    required List<_Tile> firstTiles,
    required List<_Tile> repeatTiles,
    required bool canFight,
    required VoidCallback onFight,
    String? firstLabel,
    String? twist,
    (int, int)? attempts,
    bool autoNext = false,
  }) {
    final ch = g.chapterDef(chapter);
    final rp = g.power.recommended(chapter, d);
    final power = g.squadPower().toDouble();
    final strong = _strongHere(waves);
    final enemies = _enemyHeads(waves);
    return [
      Positioned(
        left: 0,
        top: _dy,
        width: UiStage.gridW,
        height: _grid.height - _dy,
        child: Stack(
          clipBehavior: Clip.none,
          children: _detailBody(
            title: title,
            ch: ch,
            info: info,
            twist: twist,
            rp: rp,
            power: power,
            strong: strong,
            enemies: enemies,
            firstLabel: firstLabel,
            firstTiles: firstTiles,
            repeatTiles: repeatTiles,
            canFight: canFight,
            onFight: onFight,
            autoNext: autoNext,
            attempts: attempts,
          ),
        ),
      ),
    ];
  }

  // The detail column's frame (`col_384x430` at x 570, y 104): its inner
  // gold line leaves the panel's inside at x 587–937, from y 123 down.
  static const _inL = 587.0;
  static const _inR = 937.0;
  static const _inTop = 123.0;

  /// Text keeps this many units from a frame's inner edge on every side
  /// (owner 2026-12-15: equal padding inside the frames).
  static const _pad = 7.0;

  /// Left edge of the panel's text, and of its boxes and strips.
  static const _textL = _inL + _pad;
  static const _boxL = 590.0;

  /// The title's top: its capitals start [_pad] under the inner line.
  static const _titleTop = _inTop + _pad - 2;

  /// Where the scrolling part starts, under the title.
  static const _viewTop = _titleTop + 20;

  // The scrolling part of the detail panel, in units from its top: the
  // wave-1 preview strip ("banner"), the info lines, the RP bar, Enemies
  // and Rewards at mockup 07's places on 540 (the strip gives up 4 units
  // to the title's padding). Shorter grids (Q59, 432 on 20:9) scroll it,
  // so nothing is squeezed or dropped.
  static const _cPreviewH = 52.0;
  static const _cInfo = _cPreviewH + 6;
  static const _cPitch = 16.0;
  static const _cBar = _cInfo + 3 * _cPitch - 2;
  static const _cEnemies = _cBar + 20;

  // Q71 (owner 2026-12-15): the enemy heads and reward tiles are drawn
  // bigger, at 3 physical px per art px on 1080p phones (the Squad roster
  // portraits' family: a 48 px head is 144 px, a roster portrait 128), each
  // group in its own row that scrolls sideways with no scrollbar. Their
  // cells are laid out in art units and scaled by [_sc] (UI units per art
  // px), so the art lands on whole physical pixels.

  /// Physical px per art px for the heads and tiles.
  double get _artK {
    final ps = _grid.physicalScale;
    return ps >= 2 ? 3.0 : math.max(1.0, snapArtScale(ps * 1.5));
  }

  /// UI units per art px (1.2 on the 20:9 grid, 1.5 on 16:9).
  double get _sc => _artK / _grid.physicalScale;

  /// An enemy cell in art units: badge room, the 48 px head, its name.
  static const _headW = 60.0;
  static const _headH = 8.0 + 48 + 2 + 11;

  /// A reward cell in art units: the 40 px tile and its name.
  static const _tileW = 58.0;
  static const _tileH = 40.0 + 3 + 11;

  /// Box heading to row top, and the space between cells, in UI units.
  static const _rowTop = 24.0;
  static const _rowGap = 4.0;

  double get _cEnemiesH => _rowTop + _headH * _sc + 6;
  double get _cRewards => _cEnemies + _cEnemiesH + 6;

  /// One reward group (heading and row) in the rewards box.
  double get _groupH => _rowTop + _tileH * _sc + 4;
  double get _cRewardsH => 2 * _groupH + 4;
  double get _contentH => _cRewards + _cRewardsH;

  /// The Q70 standard Fight button on this grid.
  Size get _fightSize => KitButton.stdSize(_grid);

  /// Fight's top: its bottom stays at the mockup's y 512 (464 + 48), kept
  /// off the bottom edge (Q59).
  double get _fightTop => 512 - _s - _fightSize.height;

  /// The centred Auto-next / attempts line above Fight (Q71).
  static const _lineH = 20.0;
  double get _lineTop => _fightTop - 4 - _lineH;

  List<Widget> _detailBody({
    required String title,
    required ChapterDef ch,
    required List<String> info,
    required String? twist,
    required double rp,
    required double power,
    required List<String> strong,
    required List<_Head> enemies,
    required String? firstLabel,
    required List<_Tile> firstTiles,
    required List<_Tile> repeatTiles,
    required bool canFight,
    required VoidCallback onFight,
    required bool autoNext,
    required (int, int)? attempts,
  }) {
    final hasLine = autoNext || attempts != null;
    final viewH = (hasLine ? _lineTop : _fightTop) - 6 - _viewTop;
    final contentH = _contentH;
    final over = contentH > viewH + 0.5;
    final sc = _sc;
    final eH = _cEnemiesH;
    final rT = _cRewards;
    final gH = _groupH;
    // When it scrolls, the boxes give the gold scrollbar room on the right.
    final cw = over ? 336.0 : 344.0;
    final textR = over ? _boxL + cw - 4 : _inR - _pad;
    final textW = textR - _textL;
    const l1 = _cInfo;
    const l2 = _cInfo + _cPitch;
    const l3 = _cInfo + 2 * _cPitch;
    // Box headings sit 10 below a box's top (mockup 07).
    const head = 10.0;
    final content = <Widget>[
      Positioned(
        left: _boxL,
        top: 0,
        child: _BgCrop(
          bg: ch.bg.first,
          width: cw,
          height: _cPreviewH,
          dx: _boxL,
          dy: 204,
        ),
      ),
      Positioned(
        key: const ValueKey('modes_preview'),
        left: _boxL,
        top: 0,
        child: Container(
          width: cw,
          height: _cPreviewH,
          decoration: BoxDecoration(border: Border.all(color: _ink, width: 2)),
          foregroundDecoration: BoxDecoration(
            border: Border.all(color: _g2, width: 2),
          ),
          padding: const EdgeInsets.all(2),
        ),
      ),
      _text(_boxL + 8, 8, t('modes.preview'), 9, _n5),
      Positioned(
        left: _textL,
        top: l1,
        width: textW,
        child: PixText(
          info.join(' · '),
          size: 10,
          color: _n5,
          upper: false,
          align: TextAlign.left,
          maxLines: 1,
        ),
      ),
      if (twist != null)
        Positioned(
          left: _textL,
          top: l2,
          width: textW,
          child: PixText(
            twist,
            size: 10,
            color: _f3,
            upper: false,
            align: TextAlign.left,
            maxLines: 1,
          ),
        )
      else ...[
        _text(_textL, l2, t('modes.strong_here'), 10, _n5),
        Positioned(
          left: _textL + 80,
          top: l2 - 3,
          child: IgnorePointer(
            child: Row(
              children: [
                for (final (i, e) in strong.take(2).indexed) ...[
                  if (i > 0) const SizedBox(width: 12),
                  Kit('assets/icons/el_$e.png', width: 16, height: 16),
                  const SizedBox(width: 2),
                  PixText(
                    t('element.$e.short'),
                    size: 10,
                    color: cream,
                    upper: false,
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
      _text(_textL, l3, t('modes.rp', {'rp': fmtNum(rp)}), 10, _n5),
      Positioned(
        left: textR - 130,
        top: l3,
        width: 130,
        child: Align(
          alignment: Alignment.centerRight,
          child: PixText(
            t('modes.your_power', {'power': fmtNum(power)}),
            size: 10,
            color: switch (g.power.colour(power, rp)) {
              'green' => leaf3,
              'yellow' => const Color(0xFFE0C040),
              _ => _f2,
            },
          ),
        ),
      ),
      Positioned(
        left: _boxL,
        top: _cBar,
        child: _RpBar(
          width: cw,
          ratio: rp <= 0 ? 0 : power / rp,
          yellowAt: g.content.constants.powerColours.yellowAt,
          greenAt: g.content.constants.powerColours.greenAt,
        ),
      ),
      Positioned(
        key: const ValueKey('modes_enemies'),
        left: _boxL,
        top: _cEnemies,
        child: SlicedPanel(
          Kit.built('box_344x88'),
          baseWidth: 344,
          baseHeight: 88,
          width: cw,
          height: eH,
        ),
      ),
      _text(602, _cEnemies + head, t('modes.enemies'), 11, gold),
      _sideRow('modes_enemies_row', _cEnemies + _rowTop, cw, _headH * sc, [
        for (final e in enemies) _scaled(_headW, _headH, _enemyCell(e)),
      ]),
      Positioned(
        key: const ValueKey('modes_rewards'),
        left: _boxL,
        top: rT,
        child: SlicedPanel(
          Kit.built('box_344x90'),
          baseWidth: 344,
          baseHeight: 90,
          width: cw,
          height: _cRewardsH,
        ),
      ),
      _text(602, rT + head, firstLabel ?? t('modes.first_clear'), 11, gold),
      _sideRow('modes_first_row', rT + _rowTop, cw, _tileH * sc, [
        for (final x in firstTiles) _scaled(_tileW, _tileH, _tileCell(x)),
      ]),
      Positioned(
        left: _boxL + 12,
        top: rT + gH,
        child: Container(width: cw - 24, height: 2, color: _g1),
      ),
      _text(602, rT + gH + head, t('modes.each_replay'), 11, gold),
      _sideRow('modes_replay_row', rT + gH + _rowTop, cw, _tileH * sc, [
        for (final x in repeatTiles) _scaled(_tileW, _tileH, _tileCell(x)),
      ]),
    ];
    return [
      Positioned(
        key: const ValueKey('modes_detail'),
        left: 570,
        top: 104,
        child: Kit(Kit.built('col_384x430'), width: 384, height: _colH),
      ),
      Positioned(
        key: const ValueKey('modes_detail_title'),
        left: _textL,
        top: _titleTop,
        width: _inR - _pad - _textL,
        child: PixText(
          title,
          size: 14,
          color: gold,
          align: TextAlign.left,
          maxLines: 1,
        ),
      ),
      // The scrolling part: clipped to the panel, gold scrollbar on the
      // right when it holds more than shows.
      Positioned(
        key: const ValueKey('modes_detail_scroll'),
        left: _inL,
        top: _viewTop,
        width: _inR - _inL - 4,
        height: viewH,
        child: KitScrollArea(
          key: ValueKey('modes_detail_area_${_tab.name}'),
          scrollKey: const ValueKey('modes_detail_view'),
          contentH: contentH,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                left: -_inL,
                top: 0,
                width: UiStage.gridW,
                height: contentH,
                child: Stack(clipBehavior: Clip.none, children: content),
              ),
            ],
          ),
        ),
      ),
      // Q70: the standard button, centred in the panel under the Auto-next
      // (or attempts) line, which Q71 centres too.
      Positioned(
        left: ((_inL + _inR) / 2 - _fightSize.width / 2).roundToDouble(),
        top: _fightTop,
        child: KitButton.std(
          key: const ValueKey('modes_fight'),
          color: 'gold',
          onTap: canFight ? onFight : null,
          child: PixText(
            t('modes.fight'),
            size: KitButton.stdLabel,
            color: _ink,
          ),
        ),
      ),
      if (autoNext)
        Positioned(
          key: const ValueKey('modes_auto_next_line'),
          left: _inL,
          top: _lineTop,
          width: _inR - _inL,
          height: _lineH,
          child: Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  key: const ValueKey('modes_auto_next'),
                  onTap: () => setState(() => g.setAutoNext(!g.s.autoNext)),
                  child: SettingsToggleFace(on: g.s.autoNext),
                ),
                const SizedBox(width: 8),
                PixText(
                  t('home.auto_next'),
                  key: const ValueKey('modes_auto_next_label'),
                  size: 11,
                  color: cream,
                ),
              ],
            ),
          ),
        ),
      if (attempts case (final left, final max))
        Positioned(
          left: _inL,
          top: _lineTop,
          width: _inR - _inL,
          height: _lineH,
          child: Center(
            child: NumText(
              '$left/$max',
              size: 12,
              color: left > 0 ? leaf3 : _f2,
            ),
          ),
        ),
    ];
  }

  /// A row of [cells] that scrolls sideways by touch inside a [cw]-wide box
  /// at [top], with no scrollbar (Q71).
  Widget _sideRow(
    String key,
    double top,
    double cw,
    double h,
    List<Widget> cells,
  ) => Positioned(
    left: _boxL + 8,
    top: top,
    width: cw - 16,
    height: h,
    child: ScrollConfiguration(
      behavior: ScrollConfiguration.of(context).copyWith(
        scrollbars: false,
        dragDevices: PointerDeviceKind.values.toSet(),
      ),
      child: SingleChildScrollView(
        key: ValueKey(key),
        scrollDirection: Axis.horizontal,
        physics: const ClampingScrollPhysics(),
        child: Row(
          children: [
            for (final (i, c) in cells.indexed) ...[
              if (i > 0) const SizedBox(width: _rowGap),
              c,
            ],
          ],
        ),
      ),
    ),
  );

  /// A cell laid out [w] × [h] art units, drawn at [_sc] units per art px.
  Widget _scaled(double w, double h, Widget child) => SizedBox(
    width: w * _sc,
    height: h * _sc,
    child: FittedBox(
      fit: BoxFit.fill,
      child: SizedBox(width: w, height: h, child: child),
    ),
  );

  /// One enemy cell in art units ([_headW] × [_headH]): the whole 48 px
  /// headshot, its round element badge (22 px) on the top-right corner and
  /// its name under it.
  Widget _enemyCell(_Head e) => Stack(
    key: ValueKey('modes_head_${e.id}'),
    clipBehavior: Clip.none,
    children: [
      Positioned(
        left: 6,
        top: 8,
        child: Kit(Kit.built('en_${e.id}_48'), width: 48, height: 48),
      ),
      Positioned(
        left: 38,
        top: 0,
        child: Kit(Kit.built('el_${e.element}'), width: 22, height: 22),
      ),
      Positioned(
        left: 0,
        top: 58,
        width: _headW,
        height: 11,
        child: Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: PixText(
              e.label,
              size: 8,
              color: e.elite || e.boss ? _f3 : cream,
              upper: false,
              maxLines: 1,
            ),
          ),
        ),
      ),
    ],
  );

  /// One reward cell in art units ([_tileW] × [_tileH]): the 40 px item
  /// tile with its icon and amount, and its name under it.
  Widget _tileCell(_Tile tile) => Stack(
    clipBehavior: Clip.none,
    children: [
      Positioned(
        left: 9,
        top: 0,
        child: Kit(Kit.built('itf_A40_${tile.frame}'), width: 40, height: 40),
      ),
      Positioned(
        left: 21,
        top: 7,
        child: Kit('assets/icons/${tile.icon}.png', width: 16, height: 16),
      ),
      Positioned(
        left: 0,
        top: 24,
        width: _tileW,
        height: 11,
        child: Center(child: NumText(fmtNum(tile.amount), size: 10)),
      ),
      Positioned(
        left: 0,
        top: 43,
        width: _tileW,
        height: 11,
        child: Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: PixText(
              tile.label,
              size: 8,
              color: _n5,
              upper: false,
              maxLines: 1,
              outline: false,
            ),
          ),
        ),
      ),
    ],
  );

  Widget _text(
    double x,
    double y,
    String s,
    double size,
    Color c, {
    bool upper = true,
  }) => Positioned(
    left: x,
    top: y,
    child: IgnorePointer(
      child: PixText(s, size: size, color: c, upper: upper),
    ),
  );

  // -------------------------------------------------------------- helpers

  static String _plain(String s) => s.replaceAll('**', '');

  static String _relicIcon(String myth) => switch (myth) {
    'greek' => 'relic_ambrosia',
    'norse' => 'relic_golden_apple',
    'egyptian' => 'relic_scarab_amulet',
    _ => 'relic_tablet_destinies',
  };

  String? _bossOf(List<WaveDef> waves) {
    for (final w in waves) {
      for (final s in w.slots) {
        if (s.boss != null) return s.boss;
      }
    }
    return null;
  }

  int? _firstElite(List<WaveDef> waves) {
    for (final w in waves) {
      if (w.slots.any((s) => (s.elite ?? false) && !(s.actBoss ?? false))) {
        return w.wave;
      }
    }
    return null;
  }

  int? _bossWave(List<WaveDef> waves) {
    for (final w in waves) {
      if (w.slots.any((s) => s.boss != null || (s.actBoss ?? false))) {
        return w.wave;
      }
    }
    return null;
  }

  /// Headshots: each regular enemy once (first-seen order), then the Elite,
  /// then the boss (ui-spec §6.2 Enemies frame).
  List<_Head> _enemyHeads(List<WaveDef> waves) {
    final regular = <String>[];
    String? elite;
    String? boss;
    for (final w in waves) {
      for (final s in w.slots) {
        if (s.boss != null) {
          boss ??= s.boss;
        } else if (s.enemy != null) {
          if (s.elite ?? false) elite ??= s.enemy;
          if (!regular.contains(s.enemy)) regular.add(s.enemy!);
        }
      }
    }
    final out = <_Head>[
      for (final id in regular)
        _Head(
          id,
          g.content.enemyById[id]!.element,
          t(g.content.enemyById[id]!.nameKey),
        ),
    ];
    final room = boss != null ? 3 : 4;
    final heads = out.take(elite != null ? room : room + 1).toList();
    if (elite != null) {
      heads.add(
        _Head(
          elite,
          g.content.enemyById[elite]!.element,
          // GAP: no "Elite" label in strings.md; the crowned head shows the
          // enemy's name in the Elite colour (M5 report).
          t(g.content.enemyById[elite]!.nameKey),
          elite: true,
        ),
      );
    }
    if (boss != null) {
      final b = g.content.bossById[boss]!;
      heads.add(_Head(boss, b.element, t('modes.boss'), boss: true));
    }
    return heads;
  }

  /// Elements strong against the stage's enemies, in first-seen order.
  List<String> _strongHere(List<WaveDef> waves) {
    final seen = <String>[];
    for (final w in waves) {
      for (final s in w.slots) {
        final el = s.boss != null
            ? g.content.bossById[s.boss]?.element
            : g.content.enemyById[s.enemy]?.element;
        if (el != null && !seen.contains(el)) seen.add(el);
      }
    }
    final out = <String>[];
    for (final el in seen) {
      for (final e in g.content.combat.elements.entries) {
        if (e.value.strongVs.contains(el) && !out.contains(e.key)) {
          out.add(e.key);
        }
      }
    }
    return out;
  }
}

enum _RowState { done, next, lock }

class _Tile {
  const _Tile(this.icon, this.frame, this.amount, this.label);
  final String icon;
  final String frame;
  final int amount;
  final String label;
}

class _Head {
  const _Head(
    this.id,
    this.element,
    this.label, {
    this.elite = false,
    this.boss = false,
  });
  final String id;
  final String element;
  final String label;
  final bool elite;
  final bool boss;
}

/// A crop of a chapter background drawn at the world scale (640 × 360 world
/// grid at 1.5 UI units, ×3 physical on 1080p: whole-number pixels).
class _BgCrop extends StatelessWidget {
  const _BgCrop({
    required this.bg,
    required this.width,
    required this.height,
    required this.dx,
    required this.dy,
    this.dim = false,
  });

  final String bg;
  final double width;
  final double height;

  /// Crop origin on the 960 × 540 screen the background fills (mockup 07).
  final double dx;
  final double dy;
  final bool dim;

  @override
  Widget build(BuildContext context) {
    // Backgrounds are 800 × 360 world px: 1200 × 540 UI, centred on 960.
    const w = 1200.0;
    const h = 540.0;
    const ox = (960 - w) / 2;
    Widget img = Kit('assets/backgrounds/$bg.png', width: w, height: h);
    if (dim) {
      img = ColorFiltered(
        colorFilter: const ColorFilter.matrix([
          0.25, 0.25, 0.1, 0, 0, //
          0.15, 0.3, 0.1, 0, 0, //
          0.15, 0.2, 0.2, 0, 0, //
          0, 0, 0, 1, 0,
        ]),
        child: img,
      );
    }
    final thumb = dx == 0 && dy == 0;
    return ClipRect(
      child: SizedBox(
        width: width,
        height: height,
        child: OverflowBox(
          alignment: Alignment.topLeft,
          maxWidth: w,
          maxHeight: h,
          child: Transform.translate(
            offset: thumb
                ? Offset(-(w - width) / 2, -(h - height) / 2)
                : Offset(ox - dx, -dy),
            child: img,
          ),
        ),
      ),
    );
  }
}

/// Recommended Power bar (GDD §9.9): red below `yellow_at`, yellow to
/// `green_at`, green above, with the squad's marker. Green starts 56% along
/// (mockup 07), so the bar spans 0 to green_at / 0.5625 of RP.
class _RpBar extends StatelessWidget {
  const _RpBar({
    this.width = 344,
    required this.ratio,
    required this.yellowAt,
    required this.greenAt,
  });

  final double width;
  final double ratio;
  final double yellowAt;
  final double greenAt;

  @override
  Widget build(BuildContext context) {
    final span = greenAt / 0.5625;
    final inner = width - 2;
    final y = (yellowAt / span * inner).roundToDouble();
    final gr = (greenAt / span * inner).roundToDouble();
    final m = ((ratio / span).clamp(0.0, 1.0) * inner).roundToDouble();
    return SizedBox(
      width: width,
      height: 12,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            decoration: BoxDecoration(
              color: _ink,
              border: Border.all(color: _g1),
            ),
          ),
          Positioned(
            left: 1,
            top: 1,
            width: y,
            height: 10,
            child: Container(color: _f2),
          ),
          Positioned(
            left: 1 + y,
            top: 1,
            width: gr - y,
            height: 10,
            child: Container(color: const Color(0xFFE0C040)),
          ),
          Positioned(
            left: 1 + gr,
            top: 1,
            width: inner - gr,
            height: 10,
            child: Container(color: leaf2),
          ),
          Positioned(
            left: m,
            top: -4,
            child: Container(
              width: 3,
              height: 18,
              decoration: BoxDecoration(
                color: cream,
                border: Border.all(color: _ink, width: 1),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

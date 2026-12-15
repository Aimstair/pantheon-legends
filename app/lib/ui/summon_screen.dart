import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pl_econ/pl_econ.dart';

import '../app.dart';
import '../audio/audio_service.dart';
import '../audio/music_manager.dart';
import '../core/boot.dart';
import '../save/player_save.dart';
import '../save/summon_settings.dart';
import '../state/game_units.dart';
import 'auto_summon_modal.dart';
import 'kit.dart';
import 'screen_frame.dart';
import 'summon_cutscene.dart';
import 'summon_reveal.dart';
import 'wide_panel.dart';

/// Summon (ui-spec §6.6, mockup 03): Standard Temple, x1 / x10 / x100,
/// pity bar, odds line; one-by-one reveal (mockup 32, God / Primordial
/// cutscenes in their turn) then results (04 for x10, 33 for x100).
///
/// Tutorial T3a / T3b (ftue §3): only x10 is active; the scripted x10 is
/// revealed one by one (Summon Skip shown locked), the Demigod with Pythia's
/// hint in its turn, then the results.
///
/// Summon Skip (season pass, GDD §6.1): with the pass and the setting on, a
/// summon goes straight to the results after only the rarest cutscene; with
/// the pass and the setting off, the reveal's Skip jumps to the results;
/// without the pass the "Skip · Pass" button is locked (its pass page isn't
/// built yet, so it shows a toast). Auto-summon (unlocks.json
/// `auto_summon`) rolls one pull per tap until a stop condition hits or the
/// Offerings run out.
class SummonScreen extends ConsumerStatefulWidget {
  const SummonScreen({super.key});

  @override
  ConsumerState<SummonScreen> createState() => _SummonScreenState();
}

enum _Phase { banner, reveal, skipCutscene, results }

class _SummonScreenState extends ConsumerState<SummonScreen> {
  late final g = ref.read(gameProvider);
  late final Strings t = ref.read(stringsProvider);

  _Phase _phase = _Phase.banner;
  List<SummonPull> _pulls = const [];
  int _amount = 10;

  /// The running or last auto-summon (null for x1 / x10 / x100).
  AutoSummonPlan? _auto;

  /// Units owned before the auto-summon run or met in it (NEW tags).
  Set<String> _seen = {};

  /// The stops last chosen in the auto-summon modal.
  Set<String> _lastStops = {};

  /// With Summon Skip: the one cutscene that plays before the results.
  SummonPull? _skipCut;

  bool get _tutorial => g.s.tutorial == TutorialStep.x10;

  bool get _newOnly =>
      g.s.summonSettings.cutscenes == CutsceneMode.newUnitsOnly;

  @override
  void initState() {
    super.initState();
    AudioService.instance.playMusic(const SummonMusic());
  }

  @override
  void dispose() {
    AudioService.instance.ui.summonRevealEnd();
    AudioService.instance.playMusic(RealmMusic(g.s.chapter));
    super.dispose();
  }

  void _notEnough() =>
      showToast(context, t('common.not_enough', {'item': t('item.offerings')}));

  void _summon(int n) {
    AudioService.instance.ui.summonInvoke();
    final owned = {for (final u in g.s.roster) u.unitId};
    final List<SummonResult> out = _tutorial ? g.tutorialSummon() : g.summon(n);
    if (out.isEmpty) {
      _notEnough();
      return;
    }
    _auto = null;
    _amount = n;
    _pulls = SummonPull.of(out, owned);
    _show();
  }

  /// One by one, or with Summon Skip straight to the results (never during
  /// the tutorial x10).
  void _show() {
    final tutorial = g.s.tutorial == TutorialStep.results;
    if (!tutorial && g.summonSkipOn) {
      _skipToResults();
    } else {
      setState(() => _phase = _Phase.reveal);
    }
  }

  /// Summon Skip: only the rarest pull's cutscene plays, then the results.
  void _skipToResults() {
    final cut = SummonPull.rarestCutscene(
      _pulls,
      g.content.gacha.cutscenes.tiers,
      newOnly: _newOnly,
    );
    if (cut != null) {
      setState(() {
        _skipCut = cut;
        _phase = _Phase.skipCutscene;
      });
      return;
    }
    final best = SummonPull.best(_pulls);
    final ui = AudioService.instance.ui;
    if (g.content.gacha.cutscenes.tiers.contains(best.tier)) {
      ui.summonBatchSummary();
    } else {
      ui.summonSkipped(_tierSound(best.tier), shiny: best.shiny);
    }
    setState(() => _phase = _Phase.results);
  }

  static SummonTier _tierSound(int tier) =>
      SummonTier.values[(tier - 1).clamp(0, SummonTier.values.length - 1)];

  Future<void> _openAuto() async {
    final plan = await showAutoSummonModal(
      context,
      t: t,
      g: g,
      initial: _lastStops,
    );
    if (plan == null || !mounted) return;
    _lastStops = plan.stops;
    _startAuto(plan);
  }

  /// Starts an auto-summon run: with Summon Skip it runs to its stop at
  /// once; otherwise the first pull is rolled and revealed.
  void _startAuto(AutoSummonPlan plan) {
    _seen = {for (final u in g.s.roster) u.unitId};
    if (g.summonSkipOn) {
      final out = g.autoSummonRun(plan);
      if (out.isEmpty) {
        _notEnough();
        return;
      }
      AudioService.instance.ui.summonInvoke();
      _auto = plan;
      _pulls = [for (final r in out) SummonPull(r, isNew: _seen.add(r.unitId))];
      _skipToResults();
      return;
    }
    final r = g.autoSummonStep();
    if (r == null) {
      _notEnough();
      return;
    }
    AudioService.instance.ui.summonInvoke();
    setState(() {
      _auto = plan;
      _pulls = [SummonPull(r, isNew: _seen.add(r.unitId))];
      _phase = _Phase.reveal;
    });
  }

  /// The next auto-summon pull, rolled as it is revealed; false once the
  /// last pull hit a stop or the Offerings ran out.
  bool _autoMore() {
    final plan = _auto;
    if (plan == null || plan.hits(_pulls.last.result, _pulls.length)) {
      return false;
    }
    final r = g.autoSummonStep();
    if (r == null) return false;
    AudioService.instance.ui.summonAutoTick();
    _pulls.add(SummonPull(r, isNew: _seen.add(r.unitId)));
    return true;
  }

  void _toResults() => setState(() => _phase = _Phase.results);

  /// x1 · x10 · x100 (gacha.json `price.buttons`): only x10 during T3a;
  /// x100 from its Summoner level (unlocks.json `summon_x100`).
  bool _canPress(int n) {
    final b = g.content.gacha.price.buttons;
    if (n == b[1]) return true;
    if (_tutorial) return false;
    return n == b[0] || g.unlocked('summon_x100');
  }

  @override
  Widget build(BuildContext context) {
    switch (_phase) {
      case _Phase.reveal:
        final tutorialReveal = g.s.tutorial == TutorialStep.results;
        final auto = _auto != null;
        return PopScope(
          // ui-spec §5: Android back during a reveal skips to the results;
          // the tutorial x10 has no skip (ftue T3b).
          canPop: false,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop && !tutorialReveal) _toResults();
          },
          child: Scaffold(
            backgroundColor: ink,
            body: SummonReveal(
              key: ValueKey(_pulls),
              pulls: _pulls,
              content: g.content,
              t: t,
              newUnitsOnly: _newOnly,
              hintText: tutorialReveal ? t('ftue.summon.result') : null,
              hintName: t('ftue.pythia.name'),
              // The pass page isn't built yet: the locked button explains.
              onSkipLocked: () =>
                  showToast(context, t('summon.reveal.skip_locked_hint')),
              onSkip: g.passActive && !tutorialReveal
                  ? () {
                      AudioService.instance.ui.summonSkip();
                      _toResults();
                    }
                  : null,
              onMore: auto ? _autoMore : null,
              onStop: auto ? _toResults : null,
              onFinished: _toResults,
            ),
          ),
        );
      case _Phase.skipCutscene:
        final cut = _skipCut!;
        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) _toResults();
          },
          child: Scaffold(
            backgroundColor: ink,
            body: SummonCutscene(
              key: ValueKey(('skip', _pulls)),
              unit: g.content.unitById[cut.unitId]!,
              shiny: cut.shiny,
              t: t,
              skipAfterS: g.content.gacha.cutscenes.skipAfterS,
              onDone: () {
                AudioService.instance.ui.summonBatchSummary();
                _toResults();
              },
            ),
          ),
        );
      case _Phase.results:
        final tutorialDone = g.s.tutorial == TutorialStep.results;
        final auto = _auto;
        final cost = g.summonPrice * (auto != null ? 1 : _amount);
        return PopScope(
          canPop: !tutorialDone,
          child: SummonResultsView(
            key: ValueKey(('results', _pulls)),
            pulls: _pulls,
            maxStars: g.maxStars,
            t: t,
            list: auto != null,
            title: auto == null
                ? null
                : '${t('summon.auto.title')} · ${fmtNum(_pulls.length)}',
            againLabel: auto == null ? null : t('summon.auto'),
            againCost: cost,
            againAfford: g.s.offerings >= cost,
            onAgain: auto != null
                ? () => _startAuto(auto)
                : tutorialDone || !_canPress(_amount)
                ? null
                : () => _summon(_amount),
            onDone: () {
              if (tutorialDone) {
                Navigator.of(context).pop();
              } else {
                setState(() => _phase = _Phase.banner);
              }
            },
          ),
        );
      case _Phase.banner:
        return ScreenFrame.grid(
          title: t('summon.title'),
          g: g,
          onBack: _tutorial ? () {} : null,
          gridBuilder: _bannerView,
        );
    }
  }

  /// Banner view on the Q59 grid: 960 wide, [grid] 432–720 tall; mockup 03
  /// exactly at 540. Shorter grids reflow by `k` (0 at 540, 1 at 432): the
  /// two panels end 8 above the bottom edge instead of 44, the summon
  /// buttons and odds line keep to the stage panel's foot, and the stage
  /// window shrinks with its units on the pity bar drawn at the next
  /// smaller whole art scale. Taller grids give the panels the extra height.
  List<Widget> _bannerView(UiGrid grid) {
    final k = (grid.shortBy / 108).clamp(0.0, 1.0);
    double lerp(double a, double b) => a + (b - a) * k;
    final price = g.summonPrice;
    final pityAt = g.content.gacha.pity.at;
    final rates = g.content.gacha.tierRates;
    final buttons = g.content.gacha.price.buttons;
    // Panels from 76 to pB; buttons, odds line and window from its foot.
    final pB = grid.height - lerp(44, 8);
    final pH = pB - 76;
    final btnT = pB - lerp(84, 62);
    final oddsT = btnT - 28;
    // Q70 standard buttons: the three cost buttons and Auto, 16 apart,
    // centred on x 621 and on the old 50-tall row's centre line (four
    // wide ones would not fit the 638-unit banner on 16:9).
    final stdB = KitButton.stdSize(grid);
    const bGap = 16.0;
    final bRow = 4 * stdB.width + 3 * bGap;
    double bx(int i) => 621 - bRow / 2 + i * (stdB.width + bGap);
    final bT = btnT + (50 - stdB.height) / 2;
    final winH = oddsT - 6 - 88;
    final pityT = 88 + winH - 36;
    final zeus = artBox(grid, 128, lerp(192, 160));
    final side = artBox(grid, 128, lerp(128, 104));
    return [
      // Left: banner list (ui-spec §6.6; locked banners greyed with their
      // unlock level in amber).
      Positioned(
        left: 8,
        top: 76,
        child: SlicedPanel(
          Kit.built('pnl_270x420'),
          baseWidth: 270,
          baseHeight: 420,
          width: 270,
          height: pH,
        ),
      ),
      Positioned(
        left: 28,
        top: 118,
        child: _bannerRow(
          on: true,
          icon: null,
          title: t('summon.banner.standard'),
        ),
      ),
      Positioned(
        left: 28,
        top: 186,
        child: _bannerRow(
          on: false,
          icon: 'assets/icons/el_storm.png',
          title: t('summon.banner.featured'),
          lockedAt: g.unlocked('featured_shrine')
              ? null
              : g.unlockLevel('featured_shrine'),
        ),
      ),
      Positioned(
        left: 28,
        top: 254,
        child: _bannerRow(
          on: false,
          icon: 'assets/icons/el_divine.png',
          title: t('summon.banner.altar'),
          lockedAt: g.unlocked('altar') ? null : g.unlockLevel('altar'),
        ),
      ),
      // Centre: banner art on the shrine background.
      Positioned(
        left: 290,
        top: 76,
        child: SlicedPanel(
          Kit.built('pnl_662x420'),
          baseWidth: 662,
          baseHeight: 420,
          width: 662,
          height: pH,
        ),
      ),
      Positioned(
        key: const ValueKey('summon_stage'),
        left: 302,
        top: 88,
        width: 638,
        height: winH,
        child: ClipRect(
          child: Stack(
            clipBehavior: Clip.hardEdge,
            children: [
              // The Othrys plaza (mockup 03: img/bg_othrys_960.png, the
              // plaza art at ×1.2, at -302, -148), drawn at ×1.5 (whole-
              // number on device) centred on the same point of the art.
              coverArt(
                'assets/backgrounds/bg_othrys_b.png',
                key: const ValueKey('summon_stage_bg'),
                boxW: 638,
                boxH: winH,
                left: -457,
                top: -221 + (pityT - 342),
              ),
              Positioned.fill(
                child: ColoredBox(color: ink.withValues(alpha: 0.25)),
              ),
            ],
          ),
        ),
      ),
      Positioned(
        left: 545,
        top: pityT - 9,
        child: Kit(Kit.built('pedestal'), width: 170, height: 34),
      ),
      Positioned(
        left: 444 - side / 2,
        top: pityT - side,
        child: Opacity(
          opacity: 0.75,
          child: Kit(
            'assets/units/unit_hoplite.png',
            width: side,
            height: side,
          ),
        ),
      ),
      Positioned(
        left: 820 - side / 2,
        top: pityT - side,
        child: Opacity(
          opacity: 0.75,
          child: Kit(
            'assets/units/unit_heracles.png',
            width: side,
            height: side,
          ),
        ),
      ),
      Positioned(
        key: const ValueKey('summon_zeus'),
        left: 630 - zeus / 2,
        top: pityT - zeus,
        child: Kit('assets/units/unit_zeus.png', width: zeus, height: zeus),
      ),
      Positioned(
        key: const ValueKey('summon_ribbon'),
        left: 492,
        top: 100,
        child: Framed(
          image: Kit.built('plq_ribbon_260x34'),
          width: 260,
          height: 34,
          child: PixText(
            t('summon.banner.standard'),
            size: 16,
            color: const Color(0xFFFFF2B3),
          ),
        ),
      ),
      Positioned(
        left: 840,
        top: 106,
        child: PixText(t('summon.odds_button'), size: 11),
      ),
      Positioned(
        left: 896,
        top: 98,
        child: Kit(Kit.built('coin_info'), width: 32, height: 32),
      ),
      // God pity bar: fill = pulls so far / pity.at.
      Positioned(
        key: const ValueKey('summon_pity'),
        left: 442,
        top: pityT,
        child: SizedBox(
          width: 360,
          height: 22,
          child: Stack(
            children: [
              Positioned.fill(child: Kit(Kit.built('pity_bar_360x22'))),
              Positioned(
                left: 4,
                top: 4,
                child: Container(
                  key: const ValueKey('pity_fill'),
                  width: (352 * g.s.pity / pityAt).clamp(0, 352).toDouble(),
                  height: 14,
                  decoration: const BoxDecoration(
                    color: Color(0xFFD4A02A),
                    border: Border(
                      top: BorderSide(color: Color(0xFFF2D065), width: 3),
                    ),
                  ),
                ),
              ),
              Positioned.fill(
                child: Center(
                  child: _fit(
                    alignment: Alignment.center,
                    _pityLabel(pityAt - g.s.pity),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      Positioned(
        key: const ValueKey('summon_odds'),
        left: 302,
        width: 638,
        top: oddsT,
        child: Center(
          child: _fit(
            alignment: Alignment.center,
            PixText(
              t('summon.odds_line', {
                't1': fmtOdds(rates[1]!),
                't2': fmtOdds(rates[2]!),
                't3': fmtOdds(rates[3]!),
                't4': fmtOdds(rates[4]!),
                't5': fmtOdds(rates[5]!),
              }),
              size: 10,
              color: const Color(0xFFB3ABC0),
              upper: false,
            ),
          ),
        ),
      ),
      // Bottom: x1 · x10 · x100 (cost with the Offerings icon) and Auto.
      // Q70: standard buttons (the cost ones the wide variant), centred
      // under the banner (x 302–940) on the old row's centre line.
      Positioned(
        left: bx(0),
        top: bT,
        child: _costButton('navy', buttons[0], price * buttons[0]),
      ),
      Positioned(
        left: bx(1),
        top: bT,
        child: Pulse(
          on: _tutorial,
          child: _costButton('navy', buttons[1], price * buttons[1]),
        ),
      ),
      Positioned(
        left: bx(2),
        top: bT,
        child: _costButton('gold', buttons[2], price * buttons[2]),
      ),
      Positioned(
        left: bx(3),
        top: bT,
        // Auto-summon: from its Summoner level (unlocks.json
        // `auto_summon`), never during the tutorial x10.
        child: KitButton.std(
          key: const ValueKey('summon_auto'),
          color: 'violet',
          onTap: !_tutorial && g.autoSummonUnlocked ? _openAuto : null,
          child: PixText(t('summon.auto'), size: KitButton.stdLabel),
        ),
      ),
      if (_tutorial)
        Positioned(
          left: 20,
          top: grid.height - lerp(100, 78),
          child: HintBubble(
            text: t('ftue.summon.x10'),
            name: t('ftue.pythia.name'),
          ),
        ),
    ];
  }

  /// "God guaranteed within 412 summons": the count in Silkscreen 14 px,
  /// light gold g4, lifted 1 (mockup 03 `.N` span); the words 12 px white.
  Widget _pityLabel(int left) {
    const mark = '\u0000';
    final parts = t('summon.pity', {'left': mark}).split(mark);
    return Row(
      key: const ValueKey('pity_label'),
      mainAxisSize: MainAxisSize.min,
      children: [
        if (parts.first.trim().isNotEmpty) ...[
          PixText(parts.first.trim(), size: 12),
          const SizedBox(width: 4),
        ],
        Transform.translate(
          offset: const Offset(0, -1),
          child: PixText(
            '$left',
            key: const ValueKey('pity_left'),
            size: 14,
            color: pityGold,
          ),
        ),
        if (parts.length > 1 && parts.last.trim().isNotEmpty) ...[
          const SizedBox(width: 4),
          PixText(parts.last.trim(), size: 12),
        ],
      ],
    );
  }

  Widget _bannerRow({
    required bool on,
    required String? icon,
    required String title,
    int? lockedAt,
  }) {
    const amber = Color(0xFFFF9A3C);
    final grey = greyFilter(0.6);
    Widget row = Kit(
      Kit.built(on ? 'row_230x60_on' : 'row_230x60'),
      width: 230,
      height: 60,
    );
    Widget? ic = icon == null ? null : Kit(icon, width: 32, height: 32);
    if (!on) {
      row = ColorFiltered(colorFilter: grey, child: row);
      if (ic != null) ic = ColorFiltered(colorFilter: grey, child: ic);
    }
    return SizedBox(
      width: 230,
      height: 60,
      child: Stack(
        children: [
          Positioned.fill(child: row),
          if (ic != null)
            Positioned(
              left: 8,
              top: 4,
              width: 40,
              height: 52,
              child: Center(child: ic),
            ),
          Positioned(
            left: 54,
            top: 4,
            width: 168,
            height: 52,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _fit(
                  PixText(
                    title,
                    size: 13,
                    color: on
                        ? const Color(0xFFF2D065)
                        : const Color(0xFF847C96),
                    align: TextAlign.left,
                  ),
                ),
                if (lockedAt != null) ...[
                  const SizedBox(height: 6),
                  _fit(
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const PixLock(size: 12, color: amber),
                        const SizedBox(width: 4),
                        PixText(
                          t('summon.banner.locked', {'n': lockedAt}),
                          size: 10,
                          color: amber,
                          upper: false,
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _costButton(String color, int n, int cost) {
    final afford = g.s.offerings >= cost;
    final enabled = _canPress(n) && afford;
    final gold = color == 'gold';
    final text = gold ? ink : cream;
    return KitButton.std(
      key: ValueKey('summon_x$n'),
      color: color,
      onTap: enabled ? () => _summon(n) : null,
      child: _fit(
        alignment: Alignment.center,
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                PixText(t('summon.title'), size: 15, color: text),
                const SizedBox(width: 4),
                PixText(t('summon.x$n'), size: 15, color: text),
              ],
            ),
            const SizedBox(height: 3),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Kit(
                  'assets/icons/cur_offerings.png',
                  width: 16,
                  height: 16,
                ),
                const SizedBox(width: 3),
                costNumber(
                  fmtNum(cost),
                  color: afford ? text : const Color(0xFFFF6A5A),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Light gold g4 (#fff2b3) of the pity count (mockup 03).
const pityGold = Color(0xFFFFF2B3);

/// Summon odds with 4 significant figures (ui-spec §5.12): 0.75 → "75.00",
/// 0.23899 → "23.90", 0.01 → "1.000", 0.001 → "0.1000", 0.00001 →
/// "0.001000". [rate] is a fraction; the result is a percentage without "%".
String fmtOdds(double rate) {
  final p = rate * 100;
  if (p == 0) return '0.000';
  final s = p.toStringAsPrecision(4);
  if (!s.contains('e')) return s;
  // Below 1e-6 % Dart switches to exponent form: write it out in full.
  final lead = (math.log(p) / math.ln10).floor();
  return p.toStringAsFixed(math.min(20, 3 - lead));
}

/// Labels keep their natural size and only shrink if a font runs wider than
/// the frame (labels stay centred, ui-spec §2.3).
Widget _fit(Widget child, {Alignment alignment = Alignment.centerLeft}) =>
    FittedBox(fit: BoxFit.scaleDown, alignment: alignment, child: child);

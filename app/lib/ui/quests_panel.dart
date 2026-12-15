import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pl_content/pl_content.dart';

import '../app.dart';
import '../core/boot.dart';
import '../preview/panels_preview.dart';
import 'kit.dart';
import 'online_only.dart' show PixCheck, showOfflineToast;
import 'side_panel.dart';

/// Opens the Quests side panel on the right (ui-spec §6.8, mockup 14).
/// [onGo] gets the row's game event (rewards.json `event`) after the panel
/// closes, so the caller can jump to the place; without it Go just closes.
Future<void> openQuests(
  BuildContext context, {
  void Function(String event)? onGo,
}) => showSidePanel<void>(
  context,
  side: PanelSide.right,
  builder: (_) => QuestsPanel(onGo: onGo),
);

/// Time to the next daily reset (00:00 UTC) or weekly reset (Monday 00:00
/// UTC) from [now].
Duration questResetIn(QuestTab tab, DateTime now) {
  final u = now.toUtc();
  final midnight = DateTime.utc(u.year, u.month, u.day + 1);
  if (tab == QuestTab.daily) return midnight.difference(u);
  final days = (DateTime.monday - midnight.weekday) % 7;
  return midnight.add(Duration(days: days)).difference(u);
}

/// The panel body (420 wide, positions from screens/src/14-quests.html
/// less the panel's x 540; on grids taller than 540 the bonus card follows
/// the bottom edge). Claims are server-owned: Claim and Claim all
/// show the offline toast and leave the save as it is.
class QuestsPanel extends ConsumerStatefulWidget {
  const QuestsPanel({super.key, this.onGo, this.now});

  final void Function(String event)? onGo;

  /// The clock for the reset timer (tests).
  final DateTime? now;

  @override
  ConsumerState<QuestsPanel> createState() => _QuestsPanelState();
}

class _QuestsPanelState extends ConsumerState<QuestsPanel> {
  late final Strings t = ref.read(stringsProvider);
  late final PanelsPreview data = ref.read(panelsPreviewProvider);
  QuestTab _tab = QuestTab.daily;

  void _offline() => showOfflineToast(context, t);

  void _go(QuestRow r) {
    Navigator.of(context).maybePop();
    widget.onGo?.call(r.event);
  }

  /// One reward run: icon then amount (currency shows its icon, rule 6).
  List<Widget> _grantRun(List<Grant> grants, {double size = 11}) => [
    for (final (i, g) in grants.where((g) => g.item != 'pass_xp').indexed) ...[
      if (i > 0) const SizedBox(width: 10),
      Kit('assets/icons/${grantIcon(g.item)}.png', width: 16, height: 16),
      const SizedBox(width: 4),
      NumText(fmtNum(g.n ?? 1), size: size),
    ],
  ];

  Widget _row(QuestRow r, double y) {
    final title = t(r.key, {'n': r.n});
    return Positioned(
      key: ValueKey('quests.row.${r.id}'),
      left: 20,
      top: y,
      width: 380,
      height: 64,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(child: Kit(Kit.built('qrow_380x64'))),
          Positioned(
            left: 12,
            top: 8,
            width: 256,
            child: panelText(
              title,
              size: 11,
              color: r.claimed ? panelN4 : cream,
              outline: true,
            ),
          ),
          Positioned(
            left: 12,
            top: 25,
            child: PanelBar(
              value: r.n == 0 ? 0 : r.progress / r.n,
              fill: r.done ? leaf2 : panelAb2,
            ),
          ),
          Positioned(
            left: 188,
            top: 25,
            child: NumText('${fmtNum(r.progress)}/${fmtNum(r.n)}', size: 10),
          ),
          // Reward line: pass XP has no icon or string yet (handoff Q51);
          // achievement grants show icon + amount.
          if (r.rewards.isNotEmpty)
            Positioned(
              left: 12,
              top: 40,
              height: 16,
              child: Row(children: _grantRun(r.rewards, size: 9)),
            ),
          Positioned(
            left: 272,
            top: 14,
            width: 96,
            height: 36,
            child: r.claimed
                ? const Center(child: PixCheck())
                : KitButton(
                    key: ValueKey('quests.btn.${r.id}'),
                    color: r.done ? 'gold' : 'navy',
                    width: 96,
                    height: 36,
                    onTap: r.done ? _offline : () => _go(r),
                    child: PixText(
                      r.done ? t('common.claim') : t('quests.go'),
                      size: 15,
                      color: r.done ? ink : cream,
                      maxLines: 1,
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _bonus(QuestSet set, double dy, bool step) {
    final n = set.rows.length;
    final done = set.doneCount;
    return Positioned(
      key: const ValueKey('quests.bonus'),
      left: 20,
      top: 432 + dy,
      width: 380,
      height: 80,
      child: Stack(
        children: [
          Positioned.fill(child: Kit(Kit.built('bonus_380x80'))),
          Positioned(
            left: 12,
            top: 10,
            child: PixText(
              '${t('quests.bonus', {'n': n})} · $done/$n',
              size: 11,
              color: gold,
            ),
          ),
          Positioned(
            left: 12,
            top: 28,
            child: PanelBar(value: n == 0 ? 0 : done / n, fill: gold),
          ),
          Positioned(
            left: 12,
            top: 46,
            height: 18,
            child: Row(children: _grantRun(set.bonus)),
          ),
          // With the ui-spec §9 Large-text step "CLAIM ALL" is 16 px: the
          // button grows 14 to the left (the kit's 110 × 36 gold button) so
          // the label keeps its padding.
          Positioned(
            left: step ? 258 : 272,
            top: 16,
            child: KitButton(
              key: const ValueKey('quests.claim_all'),
              color: 'gold',
              width: step ? 110 : 96,
              height: 36,
              onTap: _offline,
              child: PixText(
                t('common.claim_all'),
                size: 13,
                color: ink,
                maxLines: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final set = data.quests(_tab);
    // Daily and weekly lists fit five rows above the bonus card;
    // achievements use the full height and scroll. On a taller grid
    // (tablets) the bonus card keeps its gap to the bottom edge and the
    // list between grows.
    final dy = panelDy(context);
    final hasBonus = set.bonus.isNotEmpty;
    final listH = (hasBonus ? 340.0 : 444.0) + dy;
    return Stack(
      children: [
        Positioned(
          left: 20,
          top: 20,
          child: PixText(t('quests.title'), size: 20, color: gold),
        ),
        if (_tab != QuestTab.achievements)
          Positioned(
            key: const ValueKey('quests.reset'),
            left: 250,
            top: 26,
            width: 150,
            child: panelText(
              t('quests.reset', {
                'time': fmtSpan(
                  questResetIn(_tab, widget.now ?? DateTime.now()),
                ),
              }),
              outline: true,
              align: TextAlign.right,
            ),
          ),
        for (final (i, (tab, key)) in const [
          (QuestTab.daily, 'quests.tab.daily'),
          (QuestTab.weekly, 'quests.tab.weekly'),
          (QuestTab.achievements, 'quests.tab.achievements'),
        ].indexed)
          Positioned(
            left: 20 + 128.0 * i,
            top: 50,
            child: PanelTab(
              key: ValueKey('quests.tab.${tab.name}'),
              label: t(key),
              on: _tab == tab,
              width: 122,
              onTap: () => setState(() => _tab = tab),
            ),
          ),
        Positioned(
          left: 0,
          top: 88,
          width: sidePanelWidth,
          height: listH,
          child: ClipRect(
            child: SingleChildScrollView(
              child: SizedBox(
                width: sidePanelWidth,
                height: set.rows.length * 68.0,
                child: Stack(
                  children: [
                    for (final (i, r) in set.rows.indexed) _row(r, 68.0 * i),
                  ],
                ),
              ),
            ),
          ),
        ),
        if (hasBonus)
          _bonus(set, dy, UiGrid.maybeOf(context)?.smallTextStep ?? false),
      ],
    );
  }
}

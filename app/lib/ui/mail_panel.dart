import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app.dart';
import '../core/boot.dart';
import '../preview/panels_preview.dart';
import 'kit.dart';
import 'online_only.dart' show PixCheck, RedDot, showOfflineToast;
import 'side_panel.dart';

/// Opens the Mail side panel on the right (ui-spec §6.9, mockup 15).
Future<void> openMail(BuildContext context) => showSidePanel<void>(
  context,
  side: PanelSide.right,
  builder: (_) => const MailPanel(),
);

/// The panel body (420 wide; positions from screens/src/15-mail.html less
/// the panel's x 540): the unread count, the open message with its text,
/// rewards and Claim, the other messages as rows (tap one to open it),
/// Delete read and Claim all. Claims and deletes are server-owned: they
/// show the offline toast and leave the save as it is. Opening a message
/// marks it read on this panel only.
class MailPanel extends ConsumerStatefulWidget {
  const MailPanel({super.key});

  @override
  ConsumerState<MailPanel> createState() => _MailPanelState();
}

class _MailPanelState extends ConsumerState<MailPanel> {
  late final Strings t = ref.read(stringsProvider);
  late final List<MailMessage> _mail = ref.read(panelsPreviewProvider).mail();
  late String? _open = _mail.firstOrNull?.id;
  late final Set<String> _read = {
    for (final m in _mail)
      if (m.read || m.id == _open) m.id,
  };

  void _offline() => showOfflineToast(context, t);

  String _title(MailMessage m) => t('mail.${m.kind}.title', m.args);

  String _sub(MailMessage m) =>
      '${t('mail.from', {'sender': t('mail.${m.kind}')})} · '
      '${t('mail.expires', {'time': fmtSpan(m.expires)})}';

  Widget _tile(double x, String item, int n) => Positioned(
    left: x - 16,
    top: 86,
    width: 88,
    height: 76,
    child: Stack(
      alignment: Alignment.topCenter,
      children: [
        Positioned(
          top: 0,
          child: Kit(
            Kit.built('itf_A56_${grantFrame(item)}'),
            width: 56,
            height: 56,
          ),
        ),
        Positioned(
          top: 7,
          child: Kit(
            'assets/icons/${grantIcon(item)}.png',
            width: 32,
            height: 32,
          ),
        ),
        // The amount on the tile's 46-wide plate; as on the store's reward
        // tiles, a long amount at the stepped 16 px ("50.0K") fits the
        // plate (FittedBox), still centred.
        Positioned(
          top: 36,
          left: 21,
          width: 46,
          height: 14,
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: NumText(fmtNum(n), size: 12),
            ),
          ),
        ),
        Positioned(
          top: 60,
          left: 0,
          right: 0,
          height: 14,
          child: Center(child: panelText(t('item.$item'), color: panelN5)),
        ),
      ],
    ),
  );

  Widget _opened(MailMessage m, bool step) => Positioned(
    key: const ValueKey('mail.open'),
    left: 20,
    top: 52,
    width: 380,
    height: 176,
    child: Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned.fill(child: Kit(Kit.built('mopen_380x176'))),
        Positioned(
          left: 12,
          top: 12,
          child: Kit('assets/icons/${m.icon}.png', width: 32, height: 32),
        ),
        Positioned(
          left: 52,
          top: 10,
          width: 316,
          child: panelText(_title(m), size: 13, color: panelG4, outline: true),
        ),
        Positioned(
          left: 52,
          top: 28,
          width: 316,
          child: panelText(_sub(m), size: 9),
        ),
        Positioned(
          left: 12,
          top: 52,
          width: 356,
          child: Text(
            t('mail.${m.kind}.body', m.args),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontFamily: 'PixelifySans',
              fontWeight: FontWeight.w600,
              fontSize: 10,
              height: 1.4,
              letterSpacing: 0.5,
              color: panelN6,
            ),
          ),
        ),
        // Mockup 15: tiles 64 apart. With the ui-spec §9 Large-text step
        // the names (13 px, "XP Scrolls" 64 units) need 80.
        for (final (i, g) in m.rewards.take(3).indexed)
          _tile(12 + (step ? 80.0 : 64.0) * i, g.item, g.n ?? 1),
        if (m.rewards.isNotEmpty)
          Positioned(
            left: 248,
            top: 98,
            child: KitButton(
              key: const ValueKey('mail.claim'),
              color: 'gold',
              width: 120,
              height: 44,
              onTap: _offline,
              child: PixText(t('common.claim'), size: 15, color: ink),
            ),
          ),
      ],
    ),
  );

  Widget _row(MailMessage m, double y) {
    final read = _read.contains(m.id);
    final first = m.rewards.firstOrNull;
    return Positioned(
      key: ValueKey('mail.row.${m.id}'),
      left: 20,
      top: y,
      width: 392,
      height: 64,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => setState(() {
          _open = m.id;
          _read.add(m.id);
        }),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: 0,
              top: 4,
              child: Kit(
                Kit.built(read ? 'mrow_380x60_read' : 'mrow_380x60'),
                width: 380,
                height: 60,
              ),
            ),
            Positioned(
              left: 10,
              top: 14,
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: ink,
                  border: Border.all(color: panelG1, width: 2),
                ),
                alignment: Alignment.center,
                child: Opacity(
                  opacity: read ? 0.5 : 1,
                  child: Kit(
                    'assets/icons/${m.icon}.png',
                    width: 32,
                    height: 32,
                  ),
                ),
              ),
            ),
            Positioned(
              left: 60,
              top: 18,
              width: first == null ? 300 : 214,
              child: panelText(
                _title(m),
                size: 12,
                color: read ? panelN4 : cream,
                outline: true,
              ),
            ),
            Positioned(
              left: 60,
              top: 38,
              width: first == null ? 300 : 214,
              child: panelText(_sub(m), size: 9),
            ),
            if (first != null)
              Positioned(
                left: 278,
                top: 22,
                child: Container(
                  width: 90,
                  height: 24,
                  decoration: BoxDecoration(
                    color: panelN1,
                    border: Border.all(color: ink, width: 2),
                  ),
                  alignment: Alignment.center,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Kit(
                        'assets/icons/${grantIcon(first.item)}.png',
                        width: 16,
                        height: 16,
                      ),
                      const SizedBox(width: 4),
                      NumText(fmtNum(first.n ?? 1), size: 11),
                    ],
                  ),
                ),
              )
            else if (read)
              const Positioned(
                left: 316,
                top: 28,
                child: Opacity(opacity: 0.6, child: PixCheck()),
              ),
            if (!read) const Positioned(left: 370, top: 0, child: RedDot()),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final open = _mail.where((m) => m.id == _open).firstOrNull;
    final rows = [
      for (final m in _mail)
        if (m.id != _open) m,
    ];
    final unread = _mail.where((m) => !_read.contains(m.id)).length;
    // Delete read and Claim all keep their gap to the bottom edge (taller
    // grids, tablets); the message list between takes the rest.
    final dy = panelDy(context);
    final listTop = open == null ? 52.0 : 232.0;
    return Stack(
      children: [
        Positioned(
          left: 20,
          top: 20,
          child: PixText(t('mail.title'), size: 20, color: gold),
        ),
        if (unread > 0)
          Positioned(
            key: const ValueKey('mail.unread'),
            left: 296,
            top: 22,
            child: Container(
              width: 96,
              height: 24,
              decoration: BoxDecoration(
                color: panelF1,
                border: Border.all(color: ink, width: 2),
              ),
              alignment: Alignment.center,
              child: PixText(t('mail.unread', {'count': unread}), size: 10),
            ),
          ),
        if (open != null)
          _opened(open, UiGrid.maybeOf(context)?.smallTextStep ?? false),
        Positioned(
          left: 0,
          top: listTop,
          width: sidePanelWidth,
          height: 446 + dy - listTop,
          child: ClipRect(
            child: SingleChildScrollView(
              child: SizedBox(
                width: sidePanelWidth,
                height: rows.length * 66.0,
                child: Stack(
                  children: [
                    for (final (i, m) in rows.indexed) _row(m, 66.0 * i),
                  ],
                ),
              ),
            ),
          ),
        ),
        Positioned(
          left: 30,
          top: 458 + dy,
          child: SizedBox(
            width: 176,
            height: 48,
            child: Center(
              child: KitButton.std(
                key: const ValueKey('mail.delete_read'),
                color: 'navy',
                wide: true,
                onTap: _offline,
                child: PixText(t('mail.delete_read'), size: 15),
              ),
            ),
          ),
        ),
        Positioned(
          left: 214,
          top: 458 + dy,
          child: SizedBox(
            width: 180,
            height: 48,
            child: Center(
              child: KitButton.std(
                key: const ValueKey('mail.claim_all'),
                color: 'gold',
                wide: true,
                onTap: _offline,
                child: PixText(t('common.claim_all'), size: 15, color: ink),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

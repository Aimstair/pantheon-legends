import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app.dart';
import '../core/boot.dart';
import '../preview/panels_preview.dart';
import '../state/game.dart';
import 'kit.dart';
import 'online_only.dart' show RedDot, showOfflineToast;
import 'side_panel.dart';

/// Opens the Chat side panel on the left (ui-spec §6.13, mockup 19).
Future<void> openChat(BuildContext context) => showSidePanel<void>(
  context,
  side: PanelSide.left,
  builder: (_) => const ChatPanel(),
);

/// Chat tabs (ui-spec §6.13): World (language channel) · DMs.
enum ChatTab { world, dms }

/// The panel body (420 wide; positions from screens/src/19-chat.html):
/// channel pill, World / DMs tabs, message rows (avatar, name, level,
/// time, text; long-press → Report / Block / Mute), the posting line and
/// the input with Send. Everything that reaches the server (sending,
/// Report, Block, Mute) shows the offline toast and changes nothing.
/// Under-13 accounts see "Chat is off" (GDD §9.6).
class ChatPanel extends ConsumerStatefulWidget {
  const ChatPanel({super.key, this.now});

  /// The clock for the under-13 check (tests).
  final DateTime? now;

  @override
  ConsumerState<ChatPanel> createState() => _ChatPanelState();
}

class _ChatPanelState extends ConsumerState<ChatPanel> {
  late final GameModel g = ref.read(gameProvider);
  late final Strings t = ref.read(stringsProvider);
  late final PanelsPreview data = ref.read(panelsPreviewProvider);
  final _input = TextEditingController();
  ChatTab _tab = ChatTab.world;

  /// The open DM thread (index into [PanelsPreview.dms]).
  int? _thread;

  /// The row whose long-press menu is open, and that row's top.
  int? _menu;
  double _menuTop = 0;

  static const _rowPitch = 78.0;

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  void _offline() {
    setState(() => _menu = null);
    showOfflineToast(context, t);
  }

  Widget _lvChip(int level) => Container(
    height: 18,
    padding: const EdgeInsets.symmetric(horizontal: 6),
    decoration: BoxDecoration(
      color: panelN1,
      border: Border.all(color: ink, width: 2),
    ),
    alignment: Alignment.center,
    child: PixText(t('common.lv', {'level': level}), size: 9),
  );

  Widget _row(
    ChatLine l,
    int i,
    double y, {
    VoidCallback? onTap,
    bool selected = false,
    int unread = 0,
  }) => Positioned(
    key: ValueKey('chat.row.$i'),
    left: 20,
    top: y,
    width: 380,
    height: 70,
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap ?? () => setState(() => _menu = null),
      onLongPress: onTap != null
          ? null
          : () => setState(() {
              _menu = i;
              _menuTop = y;
            }),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: Kit(Kit.built(selected ? 'crow_380x70_on' : 'crow_380x70')),
          ),
          Positioned(
            left: 10,
            top: 15,
            child: Kit(Kit.built('${l.avatar}_40'), width: 40, height: 40),
          ),
          Positioned(
            left: 60,
            top: 14,
            width: 308,
            height: 18,
            child: Row(
              children: [
                panelText(l.name, size: 11, color: gold, outline: true),
                const SizedBox(width: 8),
                _lvChip(l.level),
                const Spacer(),
                panelText(fmtSpan(l.ago), size: 9),
              ],
            ),
          ),
          Positioned(
            left: 60,
            top: 40,
            width: 308,
            child: Text(
              l.text,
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
          if (unread > 0) const Positioned(left: 370, top: -4, child: RedDot()),
        ],
      ),
    ),
  );

  List<Widget> _menuButtons(double dy) {
    // The 150 × 132 menu sits beside the pressed row (mockup 19: x 250,
    // 10 below the row's top), kept above the posting line.
    final top = (_menuTop + 92 + 10).clamp(92.0, 440.0 + dy - 132);
    return [
      Positioned(
        left: 250,
        top: top,
        child: Kit(Kit.built('menu_150x132'), width: 150, height: 132),
      ),
      for (final (i, (key, color)) in const [
        ('chat.report', 'red'),
        ('chat.block', 'navy'),
        ('chat.mute', 'navy'),
      ].indexed)
        Positioned(
          left: 262,
          top: top + 12 + 40.0 * i,
          child: KitButton(
            key: ValueKey('chat.menu.${key.split('.').last}'),
            color: color,
            width: 126,
            height: 36,
            onTap: _offline,
            child: PixText(t(key), size: 15),
          ),
        ),
    ];
  }

  Widget _list() {
    final threads = data.dms();
    final List<Widget> rows;
    if (_tab == ChatTab.world) {
      final lines = data.world();
      rows = [
        for (final (i, l) in lines.indexed)
          _row(l, i, _rowPitch * i, selected: _menu == i),
      ];
    } else if (_thread == null) {
      rows = [
        for (final (i, th) in threads.indexed)
          _row(
            th.friend,
            i,
            _rowPitch * i,
            unread: th.unread,
            onTap: () => setState(() => _thread = i),
          ),
      ];
    } else {
      final lines = threads[_thread!].lines;
      rows = [for (final (i, l) in lines.indexed) _row(l, i, _rowPitch * i)];
    }
    return SizedBox(
      width: sidePanelWidth,
      height: rows.length * _rowPitch,
      child: Stack(children: rows),
    );
  }

  @override
  Widget build(BuildContext context) {
    final off = g.isUnder13(widget.now ?? DateTime.now());
    final postLevel = g.unlockLevel('world_chat_post') ?? 0;
    final canPost = g.s.summonerLevel >= postLevel;
    final dmUnread = data.dms().any((d) => d.unread > 0);
    final inThread = _tab == ChatTab.dms && _thread != null;
    final listTop = inThread ? 136.0 : 92.0;
    // The posting line, input and Send keep their gap to the bottom edge
    // (taller grids, tablets); the message list between takes the rest.
    final dy = panelDy(context);
    return Stack(
      children: [
        Positioned(
          left: 20,
          top: 20,
          child: PixText(t('chat.title'), size: 20, color: gold),
        ),
        Positioned(
          key: const ValueKey('chat.channel'),
          left: 316,
          top: 22,
          child: Container(
            width: 88,
            height: 24,
            decoration: BoxDecoration(
              color: panelN1,
              border: Border.all(color: ink, width: 2),
            ),
            alignment: Alignment.center,
            child: PixText(t('chat.channel'), size: 10),
          ),
        ),
        for (final (i, (tab, key)) in const [
          (ChatTab.world, 'chat.tab.world'),
          (ChatTab.dms, 'chat.tab.dms'),
        ].indexed)
          Positioned(
            left: 20 + 192.0 * i,
            top: 50,
            child: PanelTab(
              key: ValueKey('chat.tab.${tab.name}'),
              label: t(key),
              on: _tab == tab,
              width: 188,
              onTap: () => setState(() {
                _tab = tab;
                _thread = null;
                _menu = null;
              }),
            ),
          ),
        if (dmUnread) const Positioned(left: 390, top: 46, child: RedDot()),
        if (off)
          Positioned(
            key: const ValueKey('chat.off'),
            left: 20,
            top: 220 + (dy / 2).roundToDouble(),
            width: 380,
            child: panelText(
              t('chat.off_under13'),
              size: 12,
              color: panelN5,
              align: TextAlign.center,
              maxLines: 2,
            ),
          )
        else ...[
          if (inThread)
            Positioned(
              left: 20,
              top: 92,
              child: KitButton(
                key: const ValueKey('chat.back'),
                color: 'navy',
                width: 96,
                height: 32,
                onTap: () => setState(() => _thread = null),
                child: PixText(t('common.back'), size: 13),
              ),
            ),
          Positioned(
            left: 0,
            top: listTop,
            width: sidePanelWidth,
            height: 446 + dy - listTop,
            child: ClipRect(child: SingleChildScrollView(child: _list())),
          ),
          if (_menu != null) ..._menuButtons(dy),
          Positioned(
            key: const ValueKey('chat.note'),
            left: 20,
            top: 452 + dy,
            width: 380,
            child: panelText(
              _tab == ChatTab.world && !canPost
                  ? t('chat.post_locked')
                  : t('chat.rate_limit'),
              size: 9,
            ),
          ),
          Positioned(
            left: 20,
            top: 474 + dy,
            child: Kit(Kit.built('input_280x44'), width: 280, height: 44),
          ),
          Positioned(
            left: 34,
            top: 474 + dy,
            width: 256,
            height: 44,
            child: Center(
              child: TextField(
                key: const ValueKey('chat.input'),
                controller: _input,
                enabled: _tab == ChatTab.dms ? inThread : canPost,
                maxLines: 1,
                cursorColor: gold,
                style: const TextStyle(
                  fontFamily: 'PixelifySans',
                  fontWeight: FontWeight.w600,
                  fontSize: 11,
                  height: 1,
                  color: cream,
                ),
                decoration: InputDecoration.collapsed(
                  hintText: t('chat.placeholder'),
                  hintStyle: const TextStyle(
                    fontFamily: 'PixelifySans',
                    fontWeight: FontWeight.w600,
                    fontSize: 11,
                    height: 1,
                    color: panelN4,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            left: 308,
            top: 474 + dy,
            child: KitButton(
              key: const ValueKey('chat.send'),
              color: 'gold',
              width: 92,
              height: 44,
              onTap: _offline,
              child: PixText(t('chat.send'), size: 15, color: ink),
            ),
          ),
        ],
      ],
    );
  }
}

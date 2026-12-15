import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app.dart';
import '../core/boot.dart';
import '../preview/social_preview.dart';
import '../state/game.dart';
import 'kit.dart';
import 'online_only.dart';
import 'screen_frame.dart';
import 'side_panel.dart' show squeeze;
import 'transitions.dart';

/// Opens Social (ui-spec §6.12) as a full screen, sliding up (§4).
Future<void> openSocial(BuildContext context, {int tab = 0}) =>
    Navigator.of(context).push(SlideUpRoute<void>(SocialScreen(tab: tab)));

/// Social (ui-spec §6.12, mockup 18; positions from
/// screens/src/18-social.html): tabs Friends · Requests · Recommended ·
/// Support unit · Friendship shop; the friend-code panel on the left and
/// the tab's list on the right. On wider phones (§5.1) the list panel and
/// its rows widen; the row's right-hand parts keep the right margin.
///
/// Runs on local preview data ([socialPreview]) until the cloud (M6):
/// every server action (invite, message, remove, accept, decline, add, pick
/// a Support unit, buy) presses and shows the offline toast; nothing changes
/// the save. Copy puts the friend code on the clipboard.
class SocialScreen extends ConsumerStatefulWidget {
  const SocialScreen({super.key, this.tab = 0, this.data = socialPreview});

  final int tab;
  final SocialPreview data;

  @override
  ConsumerState<SocialScreen> createState() => _SocialScreenState();
}

class _SocialScreenState extends ConsumerState<SocialScreen> {
  late final GameModel g = ref.read(gameProvider);
  late final Strings t = ref.read(stringsProvider);
  late int _tab = widget.tab;
  SocialLayout _l = SocialLayout(UiStage.gridH);
  final _scroll = ScrollController();

  SocialPreview get d => widget.data;

  void _offline() => showOfflineToast(context, t);

  String _unit(String id) => t.has('unit.$id.name') ? unitShortName(t, id) : '';

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  // ------------------------------------------------------------ left panel

  Widget _stat(int i, String label, String value, String key) => Positioned(
    key: ValueKey('social.statrow.$key'),
    left: 32,
    top: _l.stat0 + _l.statPitch * i,
    width: 238,
    height: _l.statH,
    child: Stack(
      children: [
        Positioned.fill(child: Kit(Kit.built('stat_238x28'))),
        Positioned(
          left: 10,
          top: 0,
          bottom: 0,
          child: Center(child: PixText(label, size: 10, upper: false)),
        ),
        Positioned(
          right: 10,
          top: 0,
          bottom: 0,
          child: Center(
            child: PixText(
              value,
              key: ValueKey('social.stat.$key'),
              size: 11,
              upper: false,
              color: gold,
            ),
          ),
        ),
      ],
    ),
  );

  List<Widget> _left() {
    final invite = g.content.rewards.invites.reward.firstOrNull;
    return [
      Positioned(
        key: const ValueKey('social.left'),
        left: 16,
        top: _l.panelTop,
        child: Kit(
          Kit.built('soc_left_270x416'),
          width: 270,
          height: _l.panelH,
        ),
      ),
      Positioned(
        left: 32,
        top: _l.title,
        child: PixText(t('social.code'), size: 12, color: gold),
      ),
      Positioned(
        left: 32,
        top: _l.code,
        width: 238,
        height: _l.codeH,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: ink,
            border: Border.all(color: g1, width: 2),
          ),
          child: Center(
            child: NumText(
              d.friendCode,
              key: const ValueKey('social.code'),
              size: 16,
            ),
          ),
        ),
      ),
      Positioned(
        left: 32,
        top: _l.buttons,
        child: KitButton(
          key: const ValueKey('social.copy'),
          color: 'navy',
          width: 116,
          height: 40,
          onTap: () {
            Clipboard.setData(ClipboardData(text: d.friendCode));
            showToast(context, t('common.copied'));
          },
          child: PixText(t('common.copy'), size: 15),
        ),
      ),
      Positioned(
        left: 154,
        top: _l.buttons,
        child: KitButton(
          key: const ValueKey('social.invite'),
          color: 'violet',
          width: 116,
          height: 40,
          onTap: _offline,
          child: PixText(t('social.invite'), size: 15),
        ),
      ),
      if (invite != null)
        Positioned(
          key: const ValueKey('social.note'),
          left: 32,
          top: _l.note,
          width: 238,
          child: FlowText(
            t('social.invite_note', {
              'reward':
                  '${fmtNum(invite.n ?? 0)} ${t.has('item.${invite.item}') ? t('item.${invite.item}') : ''}',
            }),
            size: 9,
            color: n5,
            lineHeight: 13,
          ),
        ),
      Positioned(
        left: 32,
        top: _l.divider,
        width: 238,
        height: 2,
        child: const ColoredBox(color: g1),
      ),
      _stat(
        0,
        t('social.tab.friends'),
        '${d.friends.length} / ${d.friendCap}',
        'friends',
      ),
      _stat(1, t('social.fp'), fmtNum(d.friendshipPoints), 'fp'),
      _stat(2, t('social.lent_today'), fmtNum(d.lentToday), 'lent'),
      _stat(
        3,
        t('social.your_support'),
        '${_unit(d.supportUnit)} ${t('common.lv', {'level': d.supportLevel})}',
        'support',
      ),
      Positioned(
        left: 32,
        top: _l.shop,
        child: SizedBox(
          width: 238,
          height: 44,
          child: Center(
            child: KitButton.std(
              key: const ValueKey('social.shop'),
              color: 'gold',
              wide: true,
              onTap: () => setState(() => _tab = 4),
              child: PixText(t('social.tab.shop'), size: 15, color: ink),
            ),
          ),
        ),
      ),
    ];
  }

  // ------------------------------------------------------------ list rows

  /// The name column: name over "Lv 48 · Online" / "Lv 39 · 3h ago".
  Widget _who(PreviewPlayer p) {
    final online = p.lastSeenHours == null;
    final seen = online
        ? t('social.online')
        : t('social.last_seen', {'time': fmtHours(p.lastSeenHours!)});
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PixText(p.name, size: 13, upper: false),
        const SizedBox(height: 8),
        PixText(
          '${t('common.lv', {'level': p.level})} · $seen',
          size: 9,
          upper: false,
          color: online ? leaf3 : n5,
          outline: false,
        ),
      ],
    );
  }

  /// One 618 × 66 row at [y] in the list; [trailing] are the
  /// right-hand parts, positioned from the row's right edge.
  Widget _row(
    double y,
    PreviewPlayer p,
    List<Widget> trailing, {
    bool power = true,
  }) => Positioned(
    left: 0,
    top: y,
    width: 618,
    height: 66,
    child: Stack(
      children: [
        Positioned.fill(
          child: Kit(Kit.built('frow_618x66'), width: 618, height: 66),
        ),
        Positioned(
          left: 10,
          top: 8,
          child: Kit(Kit.built(p.avatar), width: 50, height: 50),
        ),
        if (p.lastSeenHours == null)
          Positioned(
            left: 48,
            top: 44,
            child: Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: leaf2,
                shape: BoxShape.circle,
                border: Border.all(color: ink, width: 2),
              ),
            ),
          ),
        Positioned(left: 72, top: 0, width: 160, height: 66, child: _who(p)),
        if (power)
          Positioned(
            left: 238,
            top: 16,
            width: 104,
            height: 34,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Kit('assets/icons/ui_squad.png', width: 16, height: 16),
                const SizedBox(width: 6),
                NumText(fmtNum(p.power), size: 13),
              ],
            ),
          ),
        ...trailing,
      ],
    ),
  );

  Widget _supportBox(PreviewPlayer p) => Positioned(
    left: 350,
    top: 13,
    width: 130,
    height: 40,
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: ink,
        border: Border.all(color: g1, width: 2),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          PixText(t('profile.support'), size: 8, color: n5, outline: false),
          const SizedBox(height: 3),
          PixText(
            '${_unit(p.supportUnit)} ${p.supportLevel}',
            size: 11,
            upper: false,
          ),
        ],
      ),
    ),
  );

  Widget _btn(
    double x,
    String color,
    double w,
    Widget child, {
    Key? key,
    double top = 13,
    double h = 40,
  }) => Positioned(
    left: x,
    top: top,
    child: KitButton(
      key: key,
      color: color,
      width: w,
      height: h,
      onTap: _offline,
      child: child,
    ),
  );

  List<Widget> _friendRow(PreviewPlayer p, int i) => [
    _supportBox(p),
    _btn(
      490,
      'navy',
      56,
      const Kit('assets/icons/ui_chat.png', width: 16, height: 16),
      key: ValueKey('social.dm.$i'),
    ),
    _btn(552, 'red', 56, const PixCross(), key: ValueKey('social.remove.$i')),
  ];

  List<Widget> _requestRow(PreviewPlayer p, int i) => [
    _btn(
      362,
      'gold',
      120,
      PixText(t('social.accept'), size: 15, color: ink),
      key: ValueKey('social.accept.$i'),
    ),
    _btn(
      488,
      'navy',
      120,
      PixText(t('social.decline'), size: 15),
      key: ValueKey('social.decline.$i'),
    ),
  ];

  List<Widget> _recommendRow(PreviewPlayer p, int i) => [
    _supportBox(p),
    _btn(
      488,
      'gold',
      120,
      PixText(t('social.add'), size: 15, color: ink),
      key: ValueKey('social.add.$i'),
    ),
  ];

  /// A scrolling list of rows (74 apart) under the list header.
  Widget _rows(int n, Widget Function(int i, double y) row) => Positioned(
    left: 310,
    top: _l.listTop,
    width: 618,
    height: _l.listH,
    child: ClipRect(
      child: SingleChildScrollView(
        controller: _scroll,
        child: SizedBox(
          width: 618,
          height: n * 74.0 - 8,
          child: Stack(
            children: [for (var i = 0; i < n; i++) row(i, 74.0 * i)],
          ),
        ),
      ),
    ),
  );

  // ------------------------------------------------------------ tabs

  List<Widget> _players(
    String title,
    List<PreviewPlayer> list,
    List<Widget> Function(PreviewPlayer p, int i) trailing,
  ) => [
    Positioned(
      left: 310,
      top: _l.title,
      child: PixText(
        '$title · ${list.length}',
        key: const ValueKey('social.list_title'),
        size: 12,
        color: gold,
      ),
    ),
    _rows(list.length, (i, y) => _row(y, list[i], trailing(list[i], i))),
  ];

  /// Support unit: the player's roster; the lent unit glows. Picking one is
  /// server-owned (the lent unit lives on the profile), so a tap toasts.
  List<Widget> _support() {
    final roster = g.s.roster;
    return [
      Positioned(
        left: 310,
        top: _l.title,
        child: PixText(t('social.your_support'), size: 12, color: gold),
      ),
      Positioned(
        left: 310,
        top: _l.listTop,
        width: 618,
        height: _l.listH,
        child: ClipRect(
          child: SingleChildScrollView(
            child: Wrap(
              spacing: 4,
              runSpacing: 4,
              children: [
                for (final u in roster)
                  if (g.content.unitById[u.unitId] case final def?)
                    UnitTile(
                      key: ValueKey('social.support.${u.iid}'),
                      unitId: u.unitId,
                      tier: def.tier,
                      level: u.level,
                      stars: u.stars,
                      selected: u.unitId == d.supportUnit,
                      onTap: _offline,
                    ),
              ],
            ),
          ),
        ),
      ),
    ];
  }

  static String _icon(String item) => switch (item) {
    'raid_ticket' => 'cur_raid_ticket',
    'xp_scroll' => 'cur_xp_scroll',
    'ore' => 'cur_ore',
    'gold' => 'cur_gold',
    'dust' => 'cur_eternal_dust',
    'offerings' => 'cur_offerings',
    _ => 'cur_event_points',
  };

  /// Friendship shop (economy §9): one row per offer from economy.json, the
  /// price on a gold button with the Friendship Points icon (rule 6).
  List<Widget> _shop() {
    final offers = g.content.economy.friendship.shop;
    return [
      Positioned(
        left: 310,
        top: _l.title,
        child: PixText(t('social.tab.shop'), size: 12, color: gold),
      ),
      Positioned(
        right: 32 + 16,
        top: _l.title - 2,
        child: Row(
          children: [
            const Kit('assets/icons/cur_friendship.png', width: 16, height: 16),
            const SizedBox(width: 6),
            NumText(fmtNum(d.friendshipPoints), size: 13),
          ],
        ),
      ),
      _rows(
        offers.length,
        (i, y) => Positioned(
          left: 0,
          top: y,
          width: 618,
          height: 66,
          child: Stack(
            children: [
              Positioned.fill(
                child: Kit(Kit.built('frow_618x66'), width: 618, height: 66),
              ),
              Positioned(
                left: 10,
                top: 5,
                child: Kit(Kit.built('itf_A56_silver'), width: 56, height: 56),
              ),
              Positioned(
                left: 22,
                top: 12,
                child: Kit(
                  'assets/icons/${_icon(offers[i].item)}.png',
                  width: 32,
                  height: 32,
                ),
              ),
              Positioned(
                left: 10,
                top: 42,
                width: 56,
                child: Center(child: NumText(fmtNum(offers[i].n), size: 12)),
              ),
              Positioned(
                left: 80,
                top: 0,
                bottom: 0,
                child: Center(
                  child: PixText(
                    t.has('item.${offers[i].item}')
                        ? t('item.${offers[i].item}')
                        : '',
                    size: 13,
                    upper: false,
                  ),
                ),
              ),
              _btn(
                488,
                'gold',
                120,
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Kit(
                      'assets/icons/cur_friendship.png',
                      width: 16,
                      height: 16,
                    ),
                    const SizedBox(width: 6),
                    NumText(fmtNum(offers[i].fp), size: 14, color: ink),
                  ],
                ),
                key: ValueKey('social.buy.$i'),
              ),
            ],
          ),
        ),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return ScreenFrame.grid(
      title: t('social.title'),
      g: g,
      gridBuilder: (grid) {
        // Q59: the mockup's 960 layout on the 960-wide grid (no stretching);
        // on a shorter grid the panels shorten and the left column reflows,
        // on a taller one the panels reach down and the list grows.
        _l = SocialLayout(grid.height);
        return [
          ...kitTabs(
            labels: [
              t('social.tab.friends'),
              t('social.tab.requests'),
              t('social.tab.recommended'),
              t('social.tab.support'),
              t('social.tab.shop'),
            ],
            selected: _tab,
            width: 152,
            dots: d.requests.isEmpty ? const {} : const {1},
            keyPrefix: 'social.tab',
            onTap: (i) => setState(() {
              _tab = i;
              if (_scroll.hasClients) _scroll.jumpTo(0);
            }),
          ),
          ..._left(),
          Positioned(
            key: const ValueKey('social.list'),
            left: 294,
            top: _l.panelTop,
            child: Kit(
              Kit.built('soc_list_650x416'),
              width: 650,
              height: _l.panelH,
            ),
          ),
          ...switch (_tab) {
            0 => _players(t('social.tab.friends'), d.sortedFriends, _friendRow),
            1 => _players(t('social.tab.requests'), d.requests, _requestRow),
            2 => _players(
              t('social.tab.recommended'),
              d.recommended,
              _recommendRow,
            ),
            3 => _support(),
            _ => _shop(),
          },
        ];
      },
    );
  }
}

/// Social's vertical layout on a grid [height] units tall (Q59), in whole
/// units. At 540 it is mockup 18 exactly. Shorter, the two panels keep
/// the header band above and their 12-unit bottom margin, and the left
/// column gives up height gap by gap ([squeeze]): its paddings, the code
/// box (40 → 32), the stat rows (28 → 24 tall, 34 → 28 apart) and the
/// space above the Shop button, which stays on the panel's bottom; the
/// list viewport on the right shrinks and scrolls. Taller, the panels
/// reach the bottom margin and the list grows.
@immutable
class SocialLayout {
  factory SocialLayout(double height) {
    final short = math.max(0.0, UiStage.gridH - height);
    final extra = math.max(0.0, height - UiStage.gridH);
    // Gaps top to bottom: panel top, title, code box gap, code box, box →
    // buttons, buttons → note, note → divider, divider → stats, stats,
    // stats → Shop, Shop → panel bottom, panel → grid bottom.
    final c = squeeze(const [6, 4, 4, 8, 4, 8, 6, 6, 22, 24, 14, 4], short);
    var r = c[0];
    final panelTop = 112 - r;
    r += c[1];
    final title = 126 - r;
    r += c[2];
    final code = 148 - r;
    final codeH = 40 - c[3];
    r += c[3] + c[4];
    final buttons = 196 - r;
    r += c[5];
    final note = 250 - r;
    r += c[6];
    final divider = 286 - r;
    r += c[7];
    final stat0 = 300 - r;
    final pitch = 34 - (c[8] * 6 / 22).floorToDouble();
    final statH = 28 - (c[8] * 4 / 22).floorToDouble();
    final panelBottom = 528 + extra - short + c[11];
    final shop = panelBottom - (22 - c[10]) - 44;
    return SocialLayout._(
      panelTop: panelTop,
      panelH: panelBottom - panelTop,
      title: title,
      code: code,
      codeH: codeH,
      buttons: buttons,
      note: note,
      divider: divider,
      stat0: stat0,
      statPitch: pitch,
      statH: statH,
      shop: shop,
      listTop: 150 - (c[0] + c[1] + c[2]),
      listBottom: panelBottom - 8,
    );
  }

  const SocialLayout._({
    required this.panelTop,
    required this.panelH,
    required this.title,
    required this.code,
    required this.codeH,
    required this.buttons,
    required this.note,
    required this.divider,
    required this.stat0,
    required this.statPitch,
    required this.statH,
    required this.shop,
    required this.listTop,
    required this.listBottom,
  });

  final double panelTop, panelH, title, code, codeH, buttons, note, divider;
  final double stat0, statPitch, statH, shop, listTop, listBottom;

  double get listH => listBottom - listTop;
}

/// "3h", "2d 4h" (ui-spec §5.12 timers: largest two units) from whole hours.
String fmtHours(int h) {
  if (h < 24) return '${h}h';
  final d = h ~/ 24, r = h % 24;
  return r == 0 ? '${d}d' : '${d}d ${r}h';
}

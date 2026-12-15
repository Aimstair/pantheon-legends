import 'package:flutter/material.dart';
import 'package:pl_content/pl_content.dart';

import '../core/boot.dart';
import '../preview/login_preview.dart';
import 'kit.dart';
import 'online_only.dart';
import 'side_panel.dart' show modalCanvas, modalDy;
import 'transitions.dart';

/// Opens the daily-login rewards modal (ui-spec §6.17, mockup 13) over the
/// current screen. Claims are server-owned (C4), so until the cloud (M6)
/// Claim presses and shows the offline toast; nothing is granted and the
/// save is not touched. [today] is the loop day to highlight (preview).
Future<void> showLoginRewards(
  BuildContext context, {
  required Strings t,
  required Content content,
  int today = previewLoginDay,
}) => showKitDialog<void>(
  context: context,
  builder: (ctx) => LoginRewardsCard(t: t, content: content, today: today),
);

/// The icon for a reward item (assets/icons).
String rewardIcon(String item) => switch (item) {
  'gold' => 'cur_gold',
  'xp_scroll' => 'cur_xp_scroll',
  'offerings' => 'cur_offerings',
  'ore' => 'cur_ore',
  'dust' => 'cur_eternal_dust',
  'raid_ticket' => 'cur_raid_ticket',
  'fate_thread' => 'cur_fate_thread',
  'essence' => 'cur_divine_essence',
  'core' => 'cur_divine_core',
  'beast_spirit' => 'cur_beast_spirit',
  _ => 'cur_event_points',
};

/// The 7-day row (mockup 13; positions from screens/src/13-login.html):
/// the 760 × 280 modal under the red title ribbon, the note line, one
/// 94 × 142 card per day (claimed, today, later) with its reward from
/// rewards.json, and Claim Day N. Days before [today] show claimed.
class LoginRewardsCard extends StatelessWidget {
  const LoginRewardsCard({
    super.key,
    required this.t,
    required this.content,
    required this.today,
  });

  final Strings t;
  final Content content;
  final int today;

  Widget _day(double x, LoginDay day) {
    final done = day.day < today;
    final now = day.day == today;
    final r = day.rewards.firstOrNull;
    final label = r == null || !t.has('item.${r.item}')
        ? ''
        : t('item.${r.item}');
    return Positioned(
      key: ValueKey('login.day.${day.day}'),
      left: x,
      top: 166,
      width: 94,
      height: 142,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Today: mockup 13's `box-shadow: 0 0 0 2px g4, 0 0 14px 4px
          // rgba(242,208,101,.7)`: a 2-unit g4 rim outside the card and a
          // soft gold glow around it (Q60: the rim used to sit inside the
          // card, hidden by its art, leaving a dull halo).
          if (now)
            Positioned(
              left: -2,
              top: -2,
              right: -2,
              bottom: -2,
              child: Container(
                decoration: BoxDecoration(
                  boxShadow: const [
                    // CSS blur 14 = sigma 7 = Flutter blurRadius 11.3.
                    BoxShadow(
                      color: Color(0xB3F2D065),
                      blurRadius: 11.3,
                      spreadRadius: 2,
                    ),
                  ],
                  border: Border.all(color: g4, width: 2),
                ),
              ),
            ),
          Positioned.fill(
            child: Kit(
              Kit.built(
                'day_94x142_${done
                    ? 'done'
                    : now
                    ? 'today'
                    : 'later'}',
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: 8,
            child: Center(
              child: PixText(
                t('login.day', {'n': day.day}),
                size: 12,
                color: done ? n4 : g4,
              ),
            ),
          ),
          if (r != null)
            Positioned(
              left: 31,
              top: 38,
              child: Opacity(
                opacity: done ? 0.4 : 1,
                child: Kit(
                  'assets/icons/${rewardIcon(r.item)}.png',
                  width: 32,
                  height: 32,
                ),
              ),
            ),
          Positioned(
            left: 0,
            right: 0,
            top: 86,
            child: Center(
              child: NumText(
                fmtNum(r?.n ?? 0),
                size: 14,
                color: done
                    ? n4
                    : day.day == content.rewards.login.loopDays
                    ? gold
                    : cream,
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: 104,
            child: Center(
              child: PixText(
                label,
                size: 9,
                upper: false,
                color: n5,
                outline: false,
              ),
            ),
          ),
          if (done) const Positioned(left: 39, top: 120, child: PixCheck()),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final days = content.rewards.login.days;
    return Material(
      type: MaterialType.transparency,
      // Q59: centred on the 960-wide grid (98..400 fits a 432-tall grid).
      child: UiStage.grid(
        gridBuilder: (context, grid) {
          final y = modalDy(grid);
          return Stack(
            children: [
              // No close button in the mockup; a tap outside the card
              // closes it (the claim can wait for the connection).
              Positioned.fill(
                child: _OutsideTap(
                  card: Rect.fromLTWH(100, 98 + y, 760, 302),
                  onTap: () => Navigator.of(context).maybePop(),
                ),
              ),
              Positioned.fill(
                child: modalCanvas(grid, [
                  Positioned(
                    left: 100,
                    top: 120,
                    child: Kit(
                      Kit.built('mod_760x280'),
                      width: 760,
                      height: 280,
                    ),
                  ),
                  Positioned(
                    left: 290,
                    top: 98,
                    child: Framed(
                      image: Kit.built('ttl_380x46_e0502a'),
                      width: 380,
                      height: 46,
                      child: PixText(t('login.title'), size: 22, color: g4),
                    ),
                  ),
                  Positioned(
                    left: 100,
                    top: 144,
                    width: 760,
                    height: 16,
                    child: Center(
                      child: PixText(
                        t('login.note'),
                        size: 10,
                        upper: false,
                        color: n5,
                        outline: false,
                      ),
                    ),
                  ),
                  for (final (i, d) in days.take(7).indexed)
                    _day(124 + 102.0 * i, d),
                  Positioned(
                    left: 390,
                    top: 328,
                    child: SizedBox(
                      width: 180,
                      height: 48,
                      child: Center(
                        child: KitButton.std(
                          key: const ValueKey('login.claim'),
                          color: 'gold',
                          wide: true,
                          onTap: () => showOfflineToast(context, t),
                          child: PixText(
                            '${t('common.claim')} ${t('login.day', {'n': today})}',
                            size: 15,
                            color: ink,
                          ),
                        ),
                      ),
                    ),
                  ),
                ]),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Closes on taps outside [card] and lets the card's own taps through.
class _OutsideTap extends StatelessWidget {
  const _OutsideTap({required this.card, required this.onTap});

  final Rect card;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, c) => Stack(
      children: [
        for (final r in [
          Rect.fromLTRB(0, 0, c.maxWidth, card.top),
          Rect.fromLTRB(0, card.bottom, c.maxWidth, c.maxHeight),
          Rect.fromLTRB(0, card.top, card.left, card.bottom),
          Rect.fromLTRB(card.right, card.top, c.maxWidth, card.bottom),
        ])
          Positioned.fromRect(
            rect: r,
            child: GestureDetector(
              key: const ValueKey('login.outside'),
              behavior: HitTestBehavior.opaque,
              onTap: onTap,
            ),
          ),
      ],
    ),
  );
}

/// Opens the account-link prompt (ui-spec §6.17 "Google link prompt", the
/// title screen's Account button, §6.1). It never collects or stores
/// credentials: signing in is a Google Play Games flow (M6), so Link
/// presses and shows the offline toast. Later closes it.
Future<void> showAccountLink(BuildContext context, {required Strings t}) =>
    showKitDialog<void>(
      context: context,
      builder: (ctx) => SystemCard(
        title: t('profile.guest'),
        body: t('profile.guest_sub'),
        buttons: [
          (
            key: 'account.later',
            color: 'navy',
            label: t('common.later'),
            onTap: () => Navigator.of(ctx).pop(),
          ),
          (
            key: 'account.link',
            color: 'gold',
            label: t('profile.link'),
            onTap: () => showOfflineToast(ctx, t),
          ),
        ],
      ),
    );

/// A system-modal button: its key, kit colour, label and action.
typedef SystemButton = ({
  String key,
  String color,
  String label,
  VoidCallback onTap,
});

/// The system modal of mockups 30 and 31 (positions from
/// screens/src/30-update-required.html): the 460 × 220 card under the red
/// 340 × 46 title ribbon, a body of up to three centred lines, an optional
/// grey line under it, and one gold button or a navy + gold pair.
class SystemCard extends StatelessWidget {
  const SystemCard({
    super.key,
    required this.title,
    required this.body,
    required this.buttons,
    this.sub,
  });

  final String title;
  final String body;
  final String? sub;
  final List<SystemButton> buttons;

  @override
  Widget build(BuildContext context) => Material(
    type: MaterialType.transparency,
    // Q59: centred on the 960-wide grid (133..375 fits a 432-tall grid).
    child: UiStage.grid(
      gridBuilder: (context, grid) {
        Widget button(SystemButton b, double left, double width) => Positioned(
          left: left,
          top: 298,
          child: SizedBox(
            width: width,
            height: 48,
            child: Center(
              child: KitButton.std(
                key: ValueKey(b.key),
                color: b.color,
                onTap: b.onTap,
                child: PixText(
                  b.label,
                  size: 15,
                  color: b.color == 'gold' ? ink : cream,
                ),
              ),
            ),
          ),
        );
        return modalCanvas(grid, [
          Positioned(
            left: 250,
            top: 155,
            child: Kit(Kit.built('upd_460x220'), width: 460, height: 220),
          ),
          Positioned(
            left: 310,
            top: 133,
            child: Framed(
              image: Kit.built('ttl_340x46_e0502a'),
              width: 340,
              height: 46,
              child: PixText(title, size: 20, color: g4),
            ),
          ),
          Positioned(
            left: 272,
            top: 190,
            width: 416,
            height: 56,
            child: Center(
              child: FlowText(
                body,
                size: 13,
                lineHeight: 18,
                align: TextAlign.center,
                maxLines: 3,
              ),
            ),
          ),
          if (sub != null)
            Positioned(
              left: 272,
              top: 250,
              width: 416,
              height: 20,
              child: Center(
                child: PixText(
                  sub!,
                  size: 11,
                  upper: false,
                  color: n4,
                  outline: false,
                ),
              ),
            ),
          if (buttons.length == 1)
            button(buttons.single, 380, 200)
          else ...[
            button(buttons[0], 304, 150),
            button(buttons[1], 506, 150),
          ],
        ]);
      },
    ),
  );
}

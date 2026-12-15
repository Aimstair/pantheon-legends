import 'package:flutter/material.dart';

import '../audio/audio_service.dart';
import '../core/boot.dart';
import 'kit.dart';
import 'sparkles.dart';
import 'transitions.dart';

/// Strings and icon for a system id from unlocks.json (strings.md
/// `unlock.*`). Systems without a card (tutorial controls, server-only
/// prompts) have no entry.
const unlockCards = <String, (String key, String icon)>{
  'daily_quests': ('quests', 'ui_quests'),
  'shop': ('shop', 'ui_shop'),
  'social': ('social', 'ui_social'),
  'ascension': ('ascension', 'ui_units'),
  'auto_ult': ('auto_ult', 'ui_speed'),
  'altar': ('altar', 'cur_divine_essence'),
  'skill_enhance': ('skills', 'relic_golden_apple'),
  'codex': ('codex', 'ui_bag'),
  'evolution': ('evolution', 'crest_heracles'),
  'blessings': ('blessings', 'cur_fate_thread'),
  'events': ('events', 'ui_event'),
  'featured_shrine': ('featured', 'ui_summon'),
  'infinite': ('infinite', 'ui_modes'),
  'legend': ('legends', 'crest_hoplite'),
  'raid_tickets': ('raid_tickets', 'cur_raid_ticket'),
  'raid_1': ('raids', 'cur_raid_ticket'),
  'pets': ('pets', 'egg_amduat'),
};

/// The unlock moment (ui-spec §6.17, mockup 23): a 440 × 300 card with the
/// "New feature!" ribbon, the system's icon, name and one line, and
/// Later / Show me. Returns true for Show me.
Future<bool> showUnlockPopup(
  BuildContext context, {
  required Strings t,
  required String system,
}) async {
  final card = unlockCards[system];
  if (card == null) return false;
  // The card runs its own scale-in with sparkles (§8 "Unlock moment"),
  // so the dialog only fades the scrim; `unlock` replaces `ui_open`.
  AudioService.instance.ui.unlock();
  final r = await showKitDialog<bool>(
    context: context,
    openSound: false,
    scale: false,
    builder: (ctx) => UnlockCard(t: t, cardKey: card.$1, icon: card.$2),
  );
  return r ?? false;
}

/// The unlock card. It scales in about its centre (ui-spec §8 "Unlock
/// moment: card scales in with sparkles"): [startScale] → a small
/// overshoot → exactly 1.0 over [scaleIn], drawn nearest-neighbour while
/// scaling and unfiltered at rest (rule 8). Sparkles burst around the icon
/// as it lands.
class UnlockCard extends StatefulWidget {
  const UnlockCard({
    super.key,
    required this.t,
    required this.cardKey,
    required this.icon,
  });

  final Strings t;
  final String cardKey;
  final String icon;

  static const scaleIn = Duration(milliseconds: 240);
  static const startScale = 0.6;

  /// The card's scale at progress [p] (0..1); exactly 1.0 at rest.
  static double scaleAt(double p) {
    if (p >= 1) return 1.0;
    if (p <= 0) return startScale;
    return startScale + (1 - startScale) * Curves.easeOutBack.transform(p);
  }

  @override
  State<UnlockCard> createState() => _UnlockCardState();
}

class _UnlockCardState extends State<UnlockCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: UnlockCard.scaleIn,
  )..forward();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.t;
    final cardKey = widget.cardKey;
    final icon = widget.icon;
    return Material(
      type: MaterialType.transparency,
      child: ModalStage(
        tall: true,
        builder: (context, _) {
          return AnimatedBuilder(
            animation: _c,
            builder: (context, child) {
              final s = UnlockCard.scaleAt(_c.value);
              return Transform.scale(
                key: const ValueKey('unlock.scale'),
                scale: s,
                // The card's centre (440 × 300 at (260, 124)), from the
                // 960 × 540 frame's centre.
                origin: const Offset(0, 274 - UiStage.gridH / 2),
                filterQuality: s == 1.0 ? null : FilterQuality.none,
                child: child,
              );
            },
            child: _card(context, t, cardKey, icon),
          );
        },
      ),
    );
  }

  Widget _card(BuildContext context, Strings t, String cardKey, String icon) =>
      Stack(
        children: [
          Positioned(
            left: 260,
            top: 124,
            child: Kit(Kit.built('unl_440x300'), width: 440, height: 300),
          ),
          Positioned(
            left: 330,
            top: 102,
            child: Framed(
              image: Kit.built('ttl_300x46_e0502a'),
              width: 300,
              height: 46,
              child: PixText(
                t('unlock.title'),
                size: 20,
                color: const Color(0xFFFFF2B3),
              ),
            ),
          ),
          Positioned(
            left: 432,
            top: 158,
            child: Container(
              width: 96,
              height: 96,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                // CSS `radial-gradient(circle, …, … 70%)` in a square box:
                // its 100% is the corner, 0.7071 of the side (Q60: the glow
                // was smaller and dimmer than mockup 23's).
                gradient: RadialGradient(
                  radius: 0.7071,
                  colors: [Color(0x8CF2D065), Color(0x00F2D065)],
                  stops: [0, 0.7],
                ),
              ),
            ),
          ),
          Positioned(
            left: 456,
            top: 182,
            child: Kit('assets/icons/$icon.png', width: 48, height: 48),
          ),
          Positioned(
            left: 260,
            top: 260,
            width: 440,
            height: 30,
            child: Center(
              child: PixText(
                t('unlock.$cardKey'),
                size: 20,
                color: const Color(0xFFFFF2B3),
              ),
            ),
          ),
          Positioned(
            left: 290,
            top: 292,
            width: 380,
            height: 40,
            child: Center(
              // Two lines 16 apart, no outline (mockup 23 `.ctr L`).
              child: Text.rich(
                unlockLineSpans(t('unlock.$cardKey.line')),
                textAlign: TextAlign.center,
                maxLines: 2,
                // The ui-spec §9 Large-text step on wide phones (11 → 13),
                // on the same 16-unit lines.
                style: TextStyle(
                  fontFamily: 'PixelifySans',
                  fontWeight: FontWeight.w600,
                  fontSize: UiGrid.maybeOf(context)?.textSize(11) ?? 11,
                  height: 16 / (UiGrid.maybeOf(context)?.textSize(11) ?? 11),
                  letterSpacing: 0.5,
                  color: textLight,
                ),
              ),
            ),
          ),
          Positioned(
            left: 314,
            top: 352,
            child: SizedBox(
              width: 150,
              height: 48,
              child: Center(
                child: KitButton.std(
                  color: 'navy',
                  onTap: () => Navigator.of(context).pop(false),
                  child: PixText(t('common.later'), size: 15),
                ),
              ),
            ),
          ),
          Positioned(
            left: 496,
            top: 352,
            child: SizedBox(
              width: 150,
              height: 48,
              child: Center(
                child: KitButton.std(
                  color: 'gold',
                  onTap: () => Navigator.of(context).pop(true),
                  child: PixText(t('unlock.show_me'), size: 15, color: ink),
                ),
              ),
            ),
          ),
          // Sparkles around the icon's centre (480, 206) as the
          // card lands.
          Positioned(
            left: 480,
            top: 206,
            child: const SparkleBurst(delay: Duration(milliseconds: 160)),
          ),
        ],
      );
}

/// [line] with its digit runs in Silkscreen (mockup 23 `.N`), keeping the
/// line's size and 16 px line height.
TextSpan unlockLineSpans(String line) {
  final spans = <InlineSpan>[];
  var at = 0;
  for (final m in RegExp(r'\d+').allMatches(line)) {
    if (m.start > at) spans.add(TextSpan(text: line.substring(at, m.start)));
    spans.add(
      TextSpan(
        text: m.group(0),
        style: const TextStyle(fontFamily: 'Silkscreen'),
      ),
    );
    at = m.end;
  }
  if (at < line.length) spans.add(TextSpan(text: line.substring(at)));
  return TextSpan(children: spans);
}

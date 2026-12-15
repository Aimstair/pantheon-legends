import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app.dart';
import '../core/boot.dart';
import '../save/player_save.dart';
import '../state/game.dart';
import '../audio/audio_service.dart';
import '../audio/music_manager.dart';
import 'age_screen.dart';
import 'boot_screen.dart';
import 'cold_open_screen.dart';
import 'home_screen.dart';
import 'kit.dart';

/// Title screen after loading (ui-spec §6.1, mockup 29): the boot picture
/// with "Tap to start" pulsing, a tip, the corner buttons and the version.
/// The first launch goes to the age screen, later launches go to Home.
class TitleScreen extends ConsumerStatefulWidget {
  const TitleScreen({super.key, this.version = '', this.tip});

  final String version;

  /// Which `tip.N` to show; null picks one at random per launch (tests pin
  /// it).
  final int? tip;

  /// Where a tap goes (ftue §3, §3.2): age (T1), the cold open (T2–T2c,
  /// replayed from the start if the app closed during it), else Home.
  static Widget nextFor(TutorialStep step) => switch (step) {
    TutorialStep.age => const AgeScreen(),
    TutorialStep.coldOpen => const ColdOpenScreen(),
    _ => const HomeScreen(),
  };

  @override
  ConsumerState<TitleScreen> createState() => _TitleScreenState();
}

class _TitleScreenState extends ConsumerState<TitleScreen>
    with TickerProviderStateMixin {
  late final GameModel g = ref.read(gameProvider);
  late final Strings t = ref.read(stringsProvider);

  /// Time on this screen, for the background pan and the logo sweep.
  Duration _elapsed = Duration.zero;
  late final Ticker _clock = createTicker((now) {
    final before = (_elapsed.inMicroseconds * bootFps / 1e6).floor();
    final after = (now.inMicroseconds * bootFps / 1e6).floor();
    _elapsed = now;
    if (after != before) setState(() {});
  });

  @override
  void initState() {
    super.initState();
    AudioService.instance.playMusic(const TitleMusic());
    _clock.start();
  }

  /// "Tap to start" pulses 100% → 45% on a 1.2 s cycle.
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  )..repeat();

  /// One of the tips, picked per launch.
  late final int _tip = widget.tip ?? 1 + math.Random().nextInt(_tipCount());

  int _tipCount() => math.max(1, bootTipCount(t));

  @override
  void dispose() {
    _pulse.dispose();
    _clock.dispose();
    super.dispose();
  }

  void _start() {
    final audio = AudioService.instance;
    if (audio.attached) audio.unlockFromGesture();
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        pageBuilder: (_, _, _) => TitleScreen.nextFor(g.s.tutorial),
        transitionsBuilder: (_, a, _, child) =>
            FadeTransition(opacity: a, child: child),
      ),
    );
  }

  Widget _corner(
    UiGrid grid,
    double x,
    String icon,
    String label,
    VoidCallback? onTap,
  ) => Positioned(
    key: ValueKey('title.corner.$icon'),
    left: x - 8,
    top: bootBottomY(grid, 464),
    child: GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 64,
        height: 66,
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            Positioned(
              top: 0,
              child: Framed(
                image: Kit.built('btn_navy_48x48'),
                width: 48,
                height: 48,
                lip: 3,
                child: Kit('assets/icons/$icon.png', width: 32, height: 32),
              ),
            ),
            Positioned(
              top: 50,
              left: 0,
              right: 0,
              height: 16,
              child: Center(
                child: PixText(
                  label,
                  size: 10,
                  upper: false,
                  color: const Color(0xFFDCD6E4),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _start,
        child: Stack(
          fit: StackFit.expand,
          children: [
            BootBackdrop(elapsed: _elapsed),
            // Q59 grid: the logo keeps to the top, the bottom band (Tap to
            // start, tip, corner buttons, version) to the bottom edge.
            UiStage.grid(
              gridBuilder: (context, grid) => Stack(
                children: [
                  Positioned.fill(child: BootScene(elapsed: _elapsed)),
                  Positioned(
                    key: const ValueKey('title.tap'),
                    left: 0,
                    right: 0,
                    top: bootBottomY(grid, 374),
                    height: 44,
                    child: AnimatedBuilder(
                      animation: _pulse,
                      builder: (_, child) => Opacity(
                        // Triangle wave 1.0 → 0.45 → 1.0.
                        opacity: 1 - 0.55 * (1 - (2 * _pulse.value - 1).abs()),
                        child: child,
                      ),
                      // Letter spacing 1 (mockup 29).
                      child: Center(
                        child: DefaultTextStyle.merge(
                          style: const TextStyle(letterSpacing: 1),
                          child: PixText(
                            t('boot.tap_start'),
                            size: 24,
                            color: const Color(0xFFFFF2B3),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    key: const ValueKey('title.tip'),
                    left: 0,
                    right: 0,
                    top: bootBottomY(grid, 446),
                    height: 20,
                    // The kit's label spacing, 0.5 (mockup 29).
                    child: Center(
                      child: DefaultTextStyle.merge(
                        style: const TextStyle(letterSpacing: 0.5),
                        child: PixText(
                          t('boot.tip', {'tip': t('tip.$_tip')}),
                          size: 12,
                          upper: false,
                          color: gold,
                        ),
                      ),
                    ),
                  ),
                  // Notices and Account need the server (M6); Repair needs the
                  // remote file check. They show, but do nothing yet.
                  _corner(grid, 16, 'ui_mail', t('boot.notices'), null),
                  _corner(grid, 80, 'ui_social', t('boot.account'), null),
                  _corner(grid, 144, 'ui_quests', t('boot.repair'), null),
                  Positioned(
                    key: const ValueKey('title.version'),
                    left: grid.width - 256,
                    top: bootBottomY(grid, 512),
                    width: 240,
                    height: 16,
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: NumText(
                        t('boot.version', {
                          'version': widget.version,
                          'player_id': '-',
                        }),
                        size: 10,
                        color: const Color(0xFF847C96),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

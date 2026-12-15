import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app.dart';
import '../core/boot.dart';
import '../state/game.dart';
import 'cold_open_screen.dart';
import 'kit.dart';

/// Year colour by distance from the selection band (mockup 20): the
/// picked year white, its neighbours n5, the outer rows n4.
Color ageYearColor(int distance) => switch (distance) {
  0 => Colors.white,
  1 => const Color(0xFFB3ABC0),
  _ => const Color(0xFF847C96),
};

/// Age screen (ftue T1, GDD §14, ui-spec §6.1, mockup 20): a neutral year
/// wheel that starts blank (no pre-filled adult year) and Continue, which
/// stays disabled until a year is picked. Shown once.
class AgeScreen extends ConsumerStatefulWidget {
  const AgeScreen({super.key, this.now});

  /// Today, for the year list (tests pin it).
  final DateTime? now;

  @override
  ConsumerState<AgeScreen> createState() => _AgeScreenState();
}

class _AgeScreenState extends ConsumerState<AgeScreen> {
  late final GameModel g = ref.read(gameProvider);
  late final Strings t = ref.read(stringsProvider);

  /// Rows 32 apart (mockup 20); the wheel shows five.
  static const _row = 33.0;

  /// Years from this year back 100; the blank "Select year" row sits in the
  /// middle of the list so neither young nor old is pre-selected.
  late final int _thisYear = (widget.now ?? DateTime.now()).year;
  late final List<int?> _rows = [
    for (var y = _thisYear - 100; y < _thisYear - 50; y++) y,
    null,
    for (var y = _thisYear - 50; y <= _thisYear; y++) y,
  ];
  late final FixedExtentScrollController _wheel = FixedExtentScrollController(
    initialItem: _rows.indexOf(null),
  );
  int? _year;

  /// The row under the selection band; rows fade with distance from it.
  late int _centre = _rows.indexOf(null);

  @override
  void dispose() {
    _wheel.dispose();
    super.dispose();
  }

  void _continue() {
    final y = _year;
    if (y == null) return;
    g.setBirthYear(y);
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        pageBuilder: (_, _, _) => const ColdOpenScreen(),
        transitionsBuilder: (_, a, _, child) =>
            FadeTransition(opacity: a, child: child),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: UiStage.grid(
        gridBuilder: (context, grid) {
          const x = 0.0; // the grid is the mockup's 960 wide (Q59)
          // Below 540 the wheel shows three rows instead of five and the
          // panel and logo rise; above 540 the picture is centred.
          final k = (grid.shortBy / 108).clamp(0.0, 1.0);
          final dy = ((grid.height - UiStage.gridH) / 2)
              .clamp(0.0, double.infinity)
              .floorToDouble();
          final logoY = (28 - 6 * k).roundToDouble() + dy;
          final panelY = (110 - 12 * k).roundToDouble() + dy;
          final wheelH = k < 0.5 ? 168.0 : 103.0;
          final btnY = panelY + 98 + wheelH;
          final panelH = 188 + wheelH;
          return Stack(
            children: [
              const Positioned.fill(
                child: Kit(
                  'assets/backgrounds/bg_othrys_a.png',
                  fit: BoxFit.cover,
                ),
              ),
              const Positioned.fill(
                // Ink 45%: mockup 20's backdrop measures luminance 55 around
                // the panel; 55% read 50 (Q60).
                child: ColoredBox(color: Color(0x730D0B14)),
              ),
              Positioned(
                key: const ValueKey('age.logo'),
                left: 0,
                right: 0,
                top: logoY,
                child: const Center(
                  child: Kit(
                    'assets/brand/logo_horizontal_1x.png',
                    height: 64,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              Positioned(
                key: const ValueKey('age.panel'),
                left: x + 260,
                top: panelY,
                child: Kit(
                  Kit.built('age_440x356'),
                  width: 440,
                  height: panelH,
                ),
              ),
              Positioned(
                left: x + 260,
                top: panelY + 14,
                width: 440,
                height: 30,
                child: Center(
                  child: PixText(
                    t('age.title'),
                    size: 16,
                    upper: false,
                    color: gold,
                  ),
                ),
              ),
              Positioned(
                left: x + 276,
                top: panelY + 44,
                width: 408,
                height: 36,
                child: Center(
                  child: PixText(
                    t('age.body'),
                    size: 10,
                    upper: false,
                    maxLines: 2,
                    color: const Color(0xFFB3ABC0),
                    outline: false,
                  ),
                ),
              ),
              Positioned(
                key: const ValueKey('age.wheel.box'),
                left: x + 380,
                top: panelY + 90,
                width: 200,
                height: wheelH,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: ink,
                    border: Border.all(
                      color: const Color(0xFF9A6A1C),
                      width: 2,
                    ),
                  ),
                  child: Stack(
                    children: [
                      ListWheelScrollView.useDelegate(
                        key: const ValueKey('age.wheel'),
                        controller: _wheel,
                        itemExtent: _row,
                        diameterRatio: 100, // flat, like the mockup
                        physics: const FixedExtentScrollPhysics(),
                        onSelectedItemChanged: (i) => setState(() {
                          _centre = i;
                          _year = _rows[i];
                        }),
                        childDelegate: ListWheelChildBuilderDelegate(
                          childCount: _rows.length,
                          builder: (_, i) {
                            final y = _rows[i];
                            return Center(
                              child: y == null
                                  ? PixText(
                                      t('age.placeholder'),
                                      size: 12,
                                      upper: false,
                                      outline: false,
                                      color: const Color(0xFF847C96),
                                    )
                                  // Silkscreen, no outline (mockup `.N`).
                                  : PixText(
                                      '$y',
                                      size: 13,
                                      outline: false,
                                      color: ageYearColor((i - _centre).abs()),
                                    ),
                            );
                          },
                        ),
                      ),
                      // Selection band: gold lines above and below.
                      Positioned(
                        left: 2,
                        right: 2,
                        top: (wheelH - 4 - _row) / 2,
                        height: _row,
                        child: IgnorePointer(
                          child: DecoratedBox(
                            decoration: const BoxDecoration(
                              border: Border.symmetric(
                                horizontal: BorderSide(
                                  color: goldDone,
                                  width: 2,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                key: const ValueKey('age.continue'),
                left: x + 380,
                top: btnY,
                // The stone button is the disabled look itself: the mockup
                // keeps its bold white label at full strength.
                child: _year == null
                    ? Framed(
                        image: Kit.built('btn_stone_200x48'),
                        width: 200,
                        height: 48,
                        lip: 3,
                        child: PixText(t('age.continue'), size: 15),
                      )
                    : KitButton(
                        color: 'stone',
                        width: 200,
                        height: 48,
                        onTap: _continue,
                        child: PixText(t('age.continue'), size: 15),
                      ),
              ),
              if (_year == null)
                Positioned(
                  key: const ValueKey('age.hint'),
                  left: x + 260,
                  top: btnY + 52,
                  width: 440,
                  height: 14,
                  child: Center(
                    child: PixText(
                      t('age.continue_hint'),
                      size: 9,
                      upper: false,
                      outline: false,
                      color: const Color(0xFF847C96),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

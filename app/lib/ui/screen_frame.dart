import 'package:flutter/material.dart';

import '../audio/audio_service.dart';
import '../core/boot.dart';
import '../state/game.dart';
import 'kit.dart';
import 'reward_fly.dart';

/// Full-screen frame (ui-spec §5.2): header bar with back coin, title and the
/// currency tablet over a dark field. Children are laid out on the UI grid.
class ScreenFrame extends StatelessWidget {
  const ScreenFrame({
    super.key,
    required this.title,
    required this.g,
    required List<Widget> Function(double w) this.builder,
    this.onBack,
  }) : gridBuilder = null,
       tall = false;

  /// The Q59 frame: laid out on [UiStage.grid] (960 wide, 432–720 tall);
  /// [gridBuilder] gets the [UiGrid] to anchor bottom bands and reflow.
  const ScreenFrame.grid({
    super.key,
    required this.title,
    required this.g,
    required List<Widget> Function(UiGrid grid) this.gridBuilder,
    this.onBack,
  }) : builder = null,
       tall = false;

  /// The revised-Q59 frame (owner 2026-12-15) for screens that keep their
  /// full 540-tall mockup layout: laid out on [UiStage.tall] (540 tall,
  /// 1200 wide on 20:9). The header bar spans the full width, the back coin
  /// and title pin to the left edge and the currency tablet to the right
  /// edge; [gridBuilder] places the 960 mockup layout at [UiGrid.sideInset].
  const ScreenFrame.tall({
    super.key,
    required this.title,
    required this.g,
    required List<Widget> Function(UiGrid grid) this.gridBuilder,
    this.onBack,
  }) : builder = null,
       tall = true;

  final String title;
  final GameModel g;
  final List<Widget> Function(double w)? builder;
  final List<Widget> Function(UiGrid grid)? gridBuilder;
  final VoidCallback? onBack;

  /// Lays out on [UiStage.tall] ([ScreenFrame.tall]).
  final bool tall;

  @override
  Widget build(BuildContext context) {
    final gb = gridBuilder;
    return Scaffold(
      backgroundColor: PageBricks.mortar,
      body: gb != null && tall
          ? UiStage.tall(
              gridBuilder: (context, grid) =>
                  _frame(context, grid.width, () => gb(grid)),
            )
          : gb != null
          ? UiStage.grid(
              gridBuilder: (context, grid) =>
                  _frame(context, grid.width, () => gb(grid)),
            )
          : UiStage(
              builder: (context, w) => _frame(context, w, () => builder!(w)),
            ),
    );
  }

  Widget _frame(
    BuildContext context,
    double w,
    List<Widget> Function() content,
  ) => ListenableBuilder(
    listenable: g,
    builder: (context, _) => Stack(
      children: [
        // The mockups' page: navy bricks (screens/src/img/bg_page.png).
        const Positioned.fill(child: PageBricks()),
        Positioned(
          left: 0,
          top: 0,
          width: w,
          height: 64,
          child: Kit(Kit.built('hdr_960x64')),
        ),
        Positioned(
          left: 12,
          top: 10,
          child: GestureDetector(
            onTap: () {
              AudioService.instance.ui.back();
              (onBack ?? () => Navigator.of(context).maybePop())();
            },
            child: Kit(Kit.built('coin_back'), width: 44, height: 44),
          ),
        ),
        // Mockups: title at (66, 20), 22 px UI gold.
        Positioned(
          left: 66,
          top: 20,
          child: PixText(title, size: 22, color: gold),
        ),
        Positioned(
          left: w - 12 - 282,
          top: 16,
          child: SizedBox(
            width: 282,
            height: 32,
            child: Stack(
              children: [
                Positioned.fill(child: Kit(Kit.built('tablet_282x32'))),
                Positioned.fill(
                  // Mockups: pairs packed and centred, 8 extra before
                  // the third.
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _cur('cur_offerings', g.s.offerings),
                      const SizedBox(width: 16),
                      _cur('cur_divine_essence', g.s.essence),
                      const SizedBox(width: 24),
                      _cur('cur_xp_scroll', g.s.xpScrolls),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        ...content(),
      ],
    ),
  );

  static Widget _cur(String icon, int v) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      // Claimed rewards fly to this icon (ui-spec §8).
      RewardTarget(
        icon: icon,
        child: Kit('assets/icons/$icon.png', width: 16, height: 16),
      ),
      const SizedBox(width: 6),
      NumText(fmtNum(v)),
    ],
  );
}

/// The mockups' page background (`screens/src/img/bg_page.png`, Q60): navy
/// bricks 80 × 30 UI units, every other row offset 40, with a 1-unit mortar
/// line, a 1-unit lit top row and every third brick darker. Painted in UI
/// units, so it fills any grid height.
class PageBricks extends StatelessWidget {
  const PageBricks({super.key});

  static const mortar = Color(0xFF0F1229);
  static const lit = Color(0xFF1B2350);
  static const brick = Color(0xFF151A3C);
  static const dark = Color(0xFF121633);

  @override
  Widget build(BuildContext context) =>
      const RepaintBoundary(child: CustomPaint(painter: _BrickPainter()));
}

class _BrickPainter extends CustomPainter {
  const _BrickPainter();

  @override
  void paint(Canvas canvas, Size size) {
    Paint p(Color c) => Paint()
      ..color = c
      ..isAntiAlias = false;
    final mortar = p(PageBricks.mortar),
        lit = p(PageBricks.lit),
        brick = p(PageBricks.brick),
        dark = p(PageBricks.dark);
    canvas.drawRect(Offset.zero & size, mortar);
    for (var r = 0; r * 30.0 < size.height; r++) {
      final y = r * 30.0;
      final off = r.isEven ? 0.0 : 40.0;
      // The darker brick steps one column every two rows (bg_page.png).
      final k = ((r + 1) ~/ 2) % 3;
      for (var c = r.isEven ? 0 : -1; off + c * 80.0 < size.width; c++) {
        final x = off + c * 80;
        canvas.drawRect(Rect.fromLTWH(x + 1, y + 1, 79, 1), lit);
        canvas.drawRect(
          Rect.fromLTWH(x + 1, y + 2, 79, 28),
          (c - k) % 3 == 0 ? dark : brick,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_BrickPainter old) => false;
}

/// Unit tile (ui-spec §5.4): portrait in a tier-coloured frame, level and
/// stars.
class UnitTile extends StatelessWidget {
  const UnitTile({
    super.key,
    required this.unitId,
    required this.tier,
    this.level,
    this.stars = 0,
    this.selected = false,
    this.tag,
    this.onTap,
    this.size = 72,
  });

  final String unitId;
  final int tier;
  final int? level;
  final int stars;
  final bool selected;
  final String? tag;
  final VoidCallback? onTap;
  final double size;

  static const tierColors = {
    1: Color(0xFF8A8F99),
    2: Color(0xFF4A9BE0),
    3: Color(0xFFA35BE0),
    4: Color(0xFFFFC83C),
    5: Color(0xFFFF5A5A),
  };

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: const Color(0xFF221B36),
        border: Border.all(
          color: selected ? Colors.white : tierColors[tier]!,
          width: 2,
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: Kit(Kit.built('tile_${unitId}_72'), fit: BoxFit.cover),
          ),
          if (level != null)
            Positioned(left: 3, bottom: 2, child: NumText('$level', size: 8)),
          if (stars > 0)
            Positioned(
              right: 3,
              bottom: 2,
              child: NumText('★$stars', size: 8, color: gold),
            ),
          if (tag != null)
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              child: Container(
                color: const Color(0xCCC8352A),
                padding: const EdgeInsets.symmetric(vertical: 1),
                child: PixText(tag!, size: 11),
              ),
            ),
        ],
      ),
    ),
  );
}

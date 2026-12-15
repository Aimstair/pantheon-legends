import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app.dart';
import '../core/boot.dart';
import 'kit.dart';

/// Comic panels (ftue T2c, GDD comics): one panel at a time, tap to
/// advance. Each panel id (`panel.prologue.01`) has art at
/// `assets/comics/<group>_<n>.png` and optional `.caption` / `.speech`
/// strings. The skip button is hidden the first time ([skipHidden]).
class ComicScreen extends ConsumerStatefulWidget {
  const ComicScreen({
    super.key,
    required this.panels,
    required this.onDone,
    this.skipHidden = true,
  });

  final List<String> panels;
  final void Function(BuildContext context) onDone;
  final bool skipHidden;

  /// Art path for a panel id: `panel.prologue.01` → `assets/comics/prologue_1.png`.
  static String artFor(String panelId) {
    final parts = panelId.split('.');
    final n = int.parse(parts.last);
    return 'assets/comics/${parts[parts.length - 2]}_$n.png';
  }

  /// The panel art's box on [g]: 640 × 360 (×2) when it fits above the
  /// text lines, else the largest whole physical scale of the 320 × 180 art
  /// that does (×4 physical, 512 × 288, on a 20:9 phone; Q59).
  static (double, double) artBox(UiGrid g) {
    const room = 132.0; // text lines and margins under the art
    if (g.height >= 360 + room + 48) return (640, 360);
    final ps = g.physicalScale;
    var k = ((g.height - room - 12) * ps / 180).floorToDouble();
    if (k < 1) k = 1;
    final u = k / ps;
    return ((320 * u).floorToDouble(), (180 * u).floorToDouble());
  }

  @override
  ConsumerState<ComicScreen> createState() => _ComicScreenState();
}

class _ComicScreenState extends ConsumerState<ComicScreen> {
  late final Strings t = ref.read(stringsProvider);
  int _i = 0;
  bool _done = false;

  void _next() {
    if (_done) return;
    if (_i + 1 < widget.panels.length) {
      setState(() => _i++);
    } else {
      _done = true;
      widget.onDone(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final id = widget.panels[_i];
    final caption = t.has('$id.caption') ? t('$id.caption') : null;
    final speech = t.has('$id.speech') ? t('$id.speech') : null;
    return Scaffold(
      backgroundColor: ink,
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _next,
        child: UiStage.grid(
          gridBuilder: (context, grid) {
            final w = grid.width;
            final (artW, artH) = ComicScreen.artBox(grid);
            // The art and its text lines (112 units under the art) centred
            // on the grid: y 40 on 540.
            final top = ((grid.height - artH - 132) / 2 + 10)
                .clamp(8.0, double.infinity)
                .roundToDouble();
            final below = top + artH;
            return Stack(
              children: [
                // 320 × 180 art at ×2 on the 960 grid (a whole physical scale
                // that fits on shorter grids, Q59), centred.
                Positioned(
                  key: const ValueKey('comic.art'),
                  left: ((w - artW) / 2).roundToDouble(),
                  top: top,
                  width: artW,
                  height: artH,
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    child: Kit(
                      ComicScreen.artFor(id),
                      key: ValueKey(id),
                      width: artW,
                      height: artH,
                    ),
                  ),
                ),
                if (caption != null)
                  Positioned(
                    key: const ValueKey('comic.caption'),
                    left: (w - 640) / 2,
                    width: 640,
                    top: below + 12,
                    height: 40,
                    child: Center(
                      child: PixText(
                        caption,
                        size: 14,
                        upper: false,
                        maxLines: 2,
                        color: textLight,
                      ),
                    ),
                  ),
                if (speech != null)
                  Positioned(
                    key: const ValueKey('comic.speech'),
                    left: (w - 640) / 2,
                    width: 640,
                    top: below + 56,
                    height: 24,
                    child: Center(
                      child: PixText(
                        speech,
                        size: 14,
                        upper: false,
                        color: gold,
                      ),
                    ),
                  ),
                Positioned(
                  key: const ValueKey('comic.count'),
                  left: 0,
                  right: 0,
                  top: below + 100,
                  child: Center(
                    child: NumText(
                      '${_i + 1} / ${widget.panels.length}',
                      size: 10,
                      color: const Color(0xFF847C96),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

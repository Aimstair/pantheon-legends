import 'package:flutter/material.dart';

import '../core/boot.dart';
import 'kit.dart';

/// Shared pieces for the screens that run on local preview data until the
/// cloud (M6) is approved: Social, Bag › Pets, Login rewards, account link
/// and the update modals.
///
/// Server-owned actions (C4: summons, egg hatches, claims, social, shop)
/// never change the save here. Their buttons press as usual (KitButton) and
/// show the offline toast, `state.offline` (ui-spec §5.10, §7).
void showOfflineToast(BuildContext context, Strings t) =>
    showToast(context, t('state.offline'));

// PL-49 neutrals used by the mockups (kit3.css).
const n1 = Color(0xFF2A2440);
const n4 = Color(0xFF847C96);
const n5 = Color(0xFFB3ABC0);
const g1 = Color(0xFF9A6A1C);
const g2 = Color(0xFFD4A02A);
const g4 = Color(0xFFFFF2B3);
const f2 = Color(0xFFE0502A);
const chipNavy = Color(0xFF1B2350);

/// A tab strip of `tab_on_/tab_off_{w}x30` plates (ui-spec §5.3): the chosen
/// tab is gold with an ink label, the others navy with an outlined grey
/// label, [gap] apart from x [left], y 72. [dots] marks tabs holding
/// something new with a red dot on the tab's top-right corner.
List<Widget> kitTabs({
  required List<String> labels,
  required int selected,
  required double width,
  required ValueChanged<int> onTap,
  double left = 16,
  double gap = 4,
  Set<int> dots = const {},
  String keyPrefix = 'tab',
}) => [
  for (final (i, label) in labels.indexed)
    Positioned(
      key: ValueKey('$keyPrefix.$i'),
      left: left + (width + gap) * i,
      top: 72,
      child: GestureDetector(
        onTap: () => onTap(i),
        child: Framed(
          image: Kit.built(
            '${i == selected ? 'tab_on' : 'tab_off'}_${width.round()}x30',
          ),
          width: width,
          height: 30,
          child: i == selected
              ? PixText(label, size: 12, color: ink)
              : PixText(label, size: 12, color: n4),
        ),
      ),
    ),
  for (final i in dots)
    Positioned(
      left: left + (width + gap) * i + width - 20,
      top: 68,
      child: const RedDot(),
    ),
];

/// The 12-unit red "something new" dot with an ink rim (mockup 18).
class RedDot extends StatelessWidget {
  const RedDot({super.key, this.size = 12});

  final double size;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      color: f2,
      shape: BoxShape.circle,
      border: Border.all(color: ink, width: 2),
    ),
  );
}

/// Plain Pixelify text that wraps (body lines, notes). Digits stay in
/// Pixelify here; the mockups set long sentences without number spans.
class FlowText extends StatelessWidget {
  const FlowText(
    this.text, {
    super.key,
    this.size = 10,
    this.color = textLight,
    this.lineHeight,
    this.align = TextAlign.left,
    this.maxLines,
  });

  final String text;
  final double size;
  final Color color;
  final double? lineHeight;
  final TextAlign align;
  final int? maxLines;

  @override
  Widget build(BuildContext context) => Text(
    text,
    textAlign: align,
    maxLines: maxLines,
    overflow: maxLines == null ? null : TextOverflow.ellipsis,
    style: TextStyle(
      fontFamily: 'PixelifySans',
      fontWeight: FontWeight.w600,
      fontSize: size,
      height: (lineHeight ?? size * 1.4) / size,
      letterSpacing: 0.5,
      color: color,
    ),
  );
}

/// A pixel "✕" (the mockups' remove glyph; Pixelify has none): two
/// diagonals [stroke] units thick, white with an ink outline.
class PixCross extends StatelessWidget {
  const PixCross({super.key, this.size = 14, this.stroke = 2});

  final double size;
  final double stroke;

  @override
  Widget build(BuildContext context) => CustomPaint(
    size: Size.square(size + 2),
    painter: _CrossPainter(size, stroke),
  );
}

class _CrossPainter extends CustomPainter {
  const _CrossPainter(this.n, this.stroke);
  final double n;
  final double stroke;

  @override
  void paint(Canvas canvas, Size size) {
    final steps = n.round();
    void cells(double grow, Paint p) {
      for (var i = 0; i < steps; i++) {
        for (final x in [i, steps - 1 - i]) {
          canvas.drawRect(
            Rect.fromLTWH(
              1 + x - grow,
              1 + i - grow,
              stroke + grow * 2,
              1 + grow * 2,
            ),
            p,
          );
        }
      }
    }

    cells(1, Paint()..color = ink);
    cells(0, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(_CrossPainter old) => old.n != n || old.stroke != stroke;
}

/// A pixel check mark (Q45: the mockups' `check.png` is not game art yet),
/// leaf green with an ink outline.
class PixCheck extends StatelessWidget {
  const PixCheck({super.key});

  static const _cells = [
    (0, 5), (1, 6), (2, 7), (3, 6), (4, 5), (5, 4), (6, 3), (7, 2), (8, 1),
    (9, 0), //
  ];

  @override
  Widget build(BuildContext context) =>
      const CustomPaint(size: Size(16, 12), painter: _CheckPainter());
}

class _CheckPainter extends CustomPainter {
  const _CheckPainter();

  @override
  void paint(Canvas canvas, Size size) {
    void draw(double grow, Paint p) {
      for (final (x, y) in PixCheck._cells) {
        canvas.drawRect(
          Rect.fromLTWH(2 + x - grow, 1 + y - grow, 2 + grow * 2, 2 + grow * 2),
          p,
        );
      }
    }

    draw(1, Paint()..color = ink);
    draw(0, Paint()..color = leaf3);
  }

  @override
  bool shouldRepaint(_CheckPainter old) => false;
}

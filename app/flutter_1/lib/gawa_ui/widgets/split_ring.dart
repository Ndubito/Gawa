import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../theme/theme_controller.dart';

/// Segmented progress ring. Ports `.split-ring`: `total` arc segments starting
/// at 12 o'clock going clockwise, the first `paid` of them in blue and the rest
/// in the line color, with a centered `paid/total` label. Stroke is 5px, as in
/// the CSS `border:5px`.
class SplitRing extends StatelessWidget {
  const SplitRing({super.key, this.paid = 3, this.total = 4, this.size = 54});

  final int paid;
  final int total;
  final double size;

  @override
  Widget build(BuildContext context) {
    final c = ThemeScope.colorsOf(context);
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _RingPainter(
          paid: paid,
          total: total,
          paidColor: c.blue,
          trackColor: c.line,
        ),
        child: Center(
          child: Text(
            '$paid/$total',
            style: TextStyle(
              fontFamily: kFontFamily,
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: c.ink,
            ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({
    required this.paid,
    required this.total,
    required this.paidColor,
    required this.trackColor,
  });

  final int paid;
  final int total;
  final Color paidColor;
  final Color trackColor;

  static const double _stroke = 5;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final inset = _stroke / 2;
    final arcRect = rect.deflate(inset);
    final sweep = (2 * math.pi) / total;
    const start = -math.pi / 2; // 12 o'clock

    for (var i = 0; i < total; i++) {
      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = _stroke
        ..strokeCap = StrokeCap.butt
        ..color = i < paid ? paidColor : trackColor;
      canvas.drawArc(arcRect, start + sweep * i, sweep, false, paint);
    }
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.paid != paid ||
      old.total != total ||
      old.paidColor != paidColor ||
      old.trackColor != trackColor;
}

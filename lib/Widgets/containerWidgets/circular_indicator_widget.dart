import 'dart:math';
import 'package:flutter/material.dart';

import 'dart:math';
import 'package:flutter/material.dart';

class GaugePainter extends CustomPainter {
  final double percentage;

  GaugePainter(this.percentage);

  @override
  void paint(Canvas canvas, Size size) {
    final double startAngle = pi; // 180 degrees (semi-circle start)
    final double sweepAngle = pi; // 180 degrees for the entire arc

    final Offset center = Offset(size.width / 2, size.height); // Center of the arc
    final double radius = size.width / 2; // Radius of the arc

    // Background Arc (light blue)
    final Paint backgroundArc = Paint()
      ..color = const Color(0xFFBFE1FD) // Light blue color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 30;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      backgroundArc,
    );

    // Foreground Arc (darker blue)
    final Paint foregroundArc = Paint()
      ..color = const Color(0xFF0071E3) // Blue color for progress
      ..style = PaintingStyle.stroke
      ..strokeWidth = 30;

    final double completedSweep = (sweepAngle * percentage) / 100;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      completedSweep,
      false,
      foregroundArc,
    );

    // Pointer (thin angled line)
    final double pointerAngle = startAngle + completedSweep;
    final double pointerLength = radius + 23; // Extend beyond the arc slightly
    final Paint pointerPaint = Paint()
      ..color = const Color(0xFFBFE1FD) // Pointer matches light blue
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;

    final Offset pointerStart = Offset(
      center.dx + (radius - 23) * cos(pointerAngle),
      center.dy + (radius - 23) * sin(pointerAngle),
    );

    final Offset pointerEnd = Offset(
      center.dx + pointerLength * cos(pointerAngle),
      center.dy + pointerLength * sin(pointerAngle),
    );

    canvas.drawLine(pointerStart, pointerEnd, pointerPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true; // Redraw when percentage changes
  }
}
import 'dart:ui';

import 'package:flutter/material.dart';

class OnboardingFloorplanPainter extends CustomPainter {
  OnboardingFloorplanPainter({
    required this.scanProgress,
    required this.gridColor,
    required this.neon,
    required this.muted,
    required this.livingRoom,
    required this.price,
    required this.bedroom,
    required this.kitchen,
    required this.buildingMeta,
  });

  final double scanProgress;
  final Color gridColor;
  final Color neon;
  final Color muted;
  final String livingRoom;
  final String price;
  final String bedroom;
  final String kitchen;
  final String buildingMeta;

  @override
  void paint(Canvas canvas, Size size) {
    final sx = size.width / 320;
    final sy = size.height / 180;

    _paintGrid(canvas, size);

    final dashPaint = Paint()
      ..color = neon.withValues(alpha: 0.4)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    _paintDashedRect(
      canvas,
      Rect.fromLTWH(40 * sx, 30 * sy, 240 * sx, 120 * sy),
      dashPaint,
    );

    _paintRoom(
      canvas,
      Rect.fromLTWH(55 * sx, 45 * sy, 90 * sx, 60 * sy),
      fillOpacity: 0.05,
      strokeWidth: 1.2,
    );
    _paintText(canvas, livingRoom, Offset(60 * sx, 52 * sy), neon, 8 * sx);
    _paintText(canvas, price, Offset(60 * sx, 70 * sy), muted, 7 * sx);

    _paintRoom(
      canvas,
      Rect.fromLTWH(155 * sx, 45 * sy, 110 * sx, 40 * sy),
      fillOpacity: 0.03,
    );
    _paintText(canvas, bedroom, Offset(160 * sx, 52 * sy), neon, 8 * sx);

    _paintRoom(
      canvas,
      Rect.fromLTWH(155 * sx, 95 * sy, 110 * sx, 45 * sy),
      fillOpacity: 0.03,
    );
    _paintText(canvas, kitchen, Offset(160 * sx, 104 * sy), neon, 8 * sx);
    _paintText(canvas, buildingMeta, Offset(160 * sx, 118 * sy), muted, 7 * sx);

    final laserY = lerpDouble(25 * sy, 155 * sy, scanProgress) ?? 90 * sy;
    final laserPaint = Paint()
      ..color = neon.withValues(alpha: 0.85)
      ..strokeWidth = 1.5
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2);
    canvas.drawLine(
      Offset(20 * sx, laserY),
      Offset(300 * sx, laserY),
      laserPaint,
    );
  }

  void _paintGrid(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = gridColor
      ..strokeWidth = 0.5;
    const step = 20.0;
    for (var x = 0.0; x <= size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (var y = 0.0; y <= size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  void _paintRoom(
    Canvas canvas,
    Rect rect, {
    required double fillOpacity,
    double strokeWidth = 1,
  }) {
    canvas
      ..drawRRect(
        RRect.fromRectXY(rect, 2, 2),
        Paint()..color = neon.withValues(alpha: fillOpacity),
      )
      ..drawRRect(
        RRect.fromRectXY(rect, 2, 2),
        Paint()
          ..color = neon
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth,
      );
  }

  void _paintDashedRect(Canvas canvas, Rect rect, Paint paint) {
    const dash = 3.0;
    const gap = 3.0;
    final path = Path()..addRect(rect);
    for (final metric in path.computeMetrics()) {
      var distance = 0.0;
      while (distance < metric.length) {
        final next = distance + dash;
        canvas.drawPath(
          metric.extractPath(distance, next.clamp(0, metric.length)),
          paint,
        );
        distance += dash + gap;
      }
    }
  }

  void _paintText(
    Canvas canvas,
    String text,
    Offset offset,
    Color color,
    double fontSize,
  ) {
    TextPainter(
        text: TextSpan(
          text: text,
          style: TextStyle(
            color: color,
            fontSize: fontSize.clamp(7, 12),
            fontWeight: FontWeight.w600,
          ),
        ),
        textDirection: TextDirection.ltr,
      )
      ..layout()
      ..paint(canvas, offset)
      ..dispose();
  }

  @override
  bool shouldRepaint(OnboardingFloorplanPainter oldDelegate) {
    return oldDelegate.scanProgress != scanProgress ||
        oldDelegate.livingRoom != livingRoom ||
        oldDelegate.neon != neon;
  }
}

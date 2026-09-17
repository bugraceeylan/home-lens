import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:home_lens/core/extensions/size_config_ext.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

class AnalyzeProgressRadar extends StatefulWidget {
  const AnalyzeProgressRadar({required this.progressPercent, super.key});

  final int progressPercent;

  @override
  State<AnalyzeProgressRadar> createState() => _AnalyzeProgressRadarState();
}

class _AnalyzeProgressRadarState extends State<AnalyzeProgressRadar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _sweepController;

  @override
  void initState() {
    super.initState();
    _sweepController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
  }

  @override
  void dispose() {
    _sweepController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final size = 0.656.w();

    return SizedBox(
      width: size,
      height: size,
      child: AnimatedBuilder(
        animation: _sweepController,
        builder: (context, _) {
          return Stack(
            alignment: Alignment.center,
            children: [
              CustomPaint(
                size: Size.square(size),
                painter: _RadarPainter(
                  sweepAngle: _sweepController.value * math.pi * 2,
                  neon: colorScheme.primaryContainer,
                  ring: colorScheme.onSurfaceVariant,
                  core: colorScheme.surfaceContainerLowest,
                ),
              ),
              _RadarCore(progressPercent: widget.progressPercent),
            ],
          );
        },
      ),
    );
  }
}

class _RadarCore extends StatelessWidget {
  const _RadarCore({required this.progressPercent});

  final int progressPercent;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const _HouseMark(),
        const SizedBox(height: 4),
        Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              '$progressPercent',
              style: textTheme.headlineMedium?.copyWith(
                color: colorScheme.primary,
                fontWeight: FontWeight.w700,
                fontFamily: 'Courier',
              ),
            ),
            Text(
              '%',
              style: textTheme.labelSmall?.copyWith(
                color: colorScheme.primaryContainer,
                fontWeight: FontWeight.w600,
                fontFamily: 'Courier',
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _HouseMark extends StatelessWidget {
  const _HouseMark();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return CustomContainer(
      width: 0.205,
      height: 0.095,
      color: Colors.transparent,
      alignment: Alignment.center,
      child: CustomPaint(
        size: Size.square(0.164.w()),
        painter: _HousePainter(
          frame: colorScheme.onSurface,
          neon: colorScheme.primaryContainer,
        ),
      ),
    );
  }
}

class _RadarPainter extends CustomPainter {
  const _RadarPainter({
    required this.sweepAngle,
    required this.neon,
    required this.ring,
    required this.core,
  });

  final double sweepAngle;
  final Color neon;
  final Color ring;
  final Color core;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.shortestSide / 2;
    canvas.drawCircle(center, radius - 12, Paint()..color = core);
    _drawRings(canvas, center, radius);
    _drawCrosshairs(canvas, center, radius);
    _drawSweep(canvas, center, radius - 6);
  }

  void _drawRings(Canvas canvas, Offset center, double radius) {
    final muted = Paint()
      ..color = ring.withValues(alpha: 0.18)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    canvas
      ..drawCircle(center, radius * 0.78, muted)
      ..drawCircle(center, radius * 0.37, muted);
    _drawDashedCircle(
      canvas,
      center,
      radius * 0.95,
      ring.withValues(alpha: 0.15),
      4,
      6,
    );
    _drawDashedCircle(
      canvas,
      center,
      radius * 0.58,
      neon.withValues(alpha: 0.2),
      2,
      4,
    );
  }

  void _drawCrosshairs(Canvas canvas, Offset center, double radius) {
    final paint = Paint()
      ..color = neon.withValues(alpha: 0.6)
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;
    const tick = 28.0;
    canvas
      ..drawLine(
        Offset(center.dx, center.dy - radius + 6),
        Offset(center.dx, center.dy - radius + tick),
        paint,
      )
      ..drawLine(
        Offset(center.dx, center.dy + radius - tick),
        Offset(center.dx, center.dy + radius - 6),
        paint,
      )
      ..drawLine(
        Offset(center.dx - radius + 6, center.dy),
        Offset(center.dx - radius + tick, center.dy),
        paint,
      )
      ..drawLine(
        Offset(center.dx + radius - tick, center.dy),
        Offset(center.dx + radius - 6, center.dy),
        paint,
      );
  }

  void _drawSweep(Canvas canvas, Offset center, double radius) {
    canvas
      ..save()
      ..translate(center.dx, center.dy)
      ..rotate(sweepAngle);
    final sweep = Path()
      ..moveTo(0, 0)
      ..lineTo(0, -radius)
      ..arcToPoint(
        Offset(radius * 0.7, -radius * 0.7),
        radius: Radius.circular(radius),
      )
      ..close();
    canvas
      ..drawPath(
        sweep,
        Paint()
          ..shader = RadialGradient(
            colors: [neon.withValues(alpha: 0.35), neon.withValues(alpha: 0)],
          ).createShader(Rect.fromCircle(center: Offset.zero, radius: radius)),
      )
      ..drawLine(
        Offset.zero,
        Offset(0, -radius),
        Paint()
          ..color = neon
          ..strokeWidth = 2
          ..strokeCap = StrokeCap.round,
      )
      ..restore();
  }

  void _drawDashedCircle(
    Canvas canvas,
    Offset center,
    double radius,
    Color color,
    double dash,
    double gap,
  ) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    final path = Path()
      ..addOval(Rect.fromCircle(center: center, radius: radius));
    canvas.drawPath(_dashPath(path, dash, gap), paint);
  }

  Path _dashPath(Path source, double dash, double gap) {
    final dashed = Path();
    for (final metric in source.computeMetrics()) {
      var distance = 0.0;
      var draw = true;
      while (distance < metric.length) {
        final segment = draw ? dash : gap;
        final next = distance + segment;
        final end = next > metric.length ? metric.length : next;
        if (draw) {
          dashed.addPath(metric.extractPath(distance, end), Offset.zero);
        }
        distance = end;
        draw = !draw;
      }
    }
    return dashed;
  }

  @override
  bool shouldRepaint(covariant _RadarPainter oldDelegate) {
    return oldDelegate.sweepAngle != sweepAngle ||
        oldDelegate.neon != neon ||
        oldDelegate.ring != ring ||
        oldDelegate.core != core;
  }
}

class _HousePainter extends CustomPainter {
  const _HousePainter({required this.frame, required this.neon});

  final Color frame;
  final Color neon;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.shortestSide / 64;
    canvas.scale(scale);
    final outline = Paint()
      ..color = frame.withValues(alpha: 0.9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;
    final house = Path()
      ..moveTo(32, 10)
      ..lineTo(14, 26)
      ..lineTo(14, 52)
      ..quadraticBezierTo(14, 54, 16, 54)
      ..lineTo(48, 54)
      ..quadraticBezierTo(50, 54, 50, 52)
      ..lineTo(50, 26)
      ..close();
    canvas.drawPath(house, outline);
    final chimney = Path()
      ..moveTo(42, 20)
      ..lineTo(42, 14)
      ..lineTo(48, 14)
      ..lineTo(48, 25);
    canvas.drawPath(
      chimney,
      Paint()
        ..color = frame.withValues(alpha: 0.6)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
    final neonPaint = Paint()
      ..color = neon
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;
    canvas
      ..drawCircle(const Offset(32, 37), 11, neonPaint)
      ..drawCircle(const Offset(32, 37), 5, Paint()..color = neon);
  }

  @override
  bool shouldRepaint(covariant _HousePainter oldDelegate) {
    return oldDelegate.frame != frame || oldDelegate.neon != neon;
  }
}

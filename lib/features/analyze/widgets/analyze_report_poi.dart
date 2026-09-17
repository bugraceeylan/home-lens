import 'dart:math' as math;

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/extensions/size_config_ext.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';
import 'package:home_lens/features/analyze/widgets/analyze_report_section.dart';

class AnalyzeReportPoi extends StatelessWidget {
  const AnalyzeReportPoi({required this.mobilityScore, super.key});

  final int mobilityScore;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return AnalyzeReportSection(
      icon: Icons.near_me_outlined,
      titleKey: LocaleKeys.analyzeReportPoiTitle,
      trailing: CustomContainer(
        width: null,
        height: null,
        color: colorScheme.primaryContainer,
        borderRadius: 999,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
        child: Text(
          LocaleKeys.analyzeReportPoiTier.tr(),
          style: textTheme.labelSmall?.copyWith(
            color: colorScheme.onPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      child: Column(
        children: [
          _ScoreOverview(score: mobilityScore),
          const SizedBox(height: 8),
          const _PoiRow(
            labelKey: LocaleKeys.analyzeReportPoiMetro,
            valueKey: LocaleKeys.analyzeReportPoiMetroValue,
            warn: false,
          ),
          const SizedBox(height: 8),
          const _PoiRow(
            labelKey: LocaleKeys.analyzeReportPoiAfad,
            valueKey: LocaleKeys.analyzeReportPoiAfadValue,
            warn: false,
          ),
          const SizedBox(height: 8),
          const _PoiRow(
            labelKey: LocaleKeys.analyzeReportPoiPark,
            valueKey: LocaleKeys.analyzeReportPoiParkValue,
            warn: false,
          ),
          const SizedBox(height: 8),
          const _PoiRow(
            labelKey: LocaleKeys.analyzeReportPoiNoise,
            valueKey: LocaleKeys.analyzeReportPoiNoiseValue,
            warn: true,
          ),
        ],
      ),
    );
  }
}

class _ScoreOverview extends StatelessWidget {
  const _ScoreOverview({required this.score});

  final int score;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerLowest,
      borderRadius: 12,
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          _ScoreRing(score: score),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  LocaleKeys.analyzeReportPoiScoreTitle.tr(),
                  style: textTheme.titleMedium?.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  LocaleKeys.analyzeReportPoiScoreCaption.tr(),
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ScoreRing extends StatelessWidget {
  const _ScoreRing({required this.score});

  final int score;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return SizedBox(
      width: 0.164.w(),
      height: 0.164.w(),
      child: CustomPaint(
        painter: _RingPainter(
          progress: score / 100,
          track: colorScheme.surfaceContainerHighest,
          fill: colorScheme.primaryContainer,
        ),
        child: Center(
          child: Text(
            '$score',
            style: textTheme.headlineMedium?.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w700,
              fontFamily: 'Courier',
            ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter({
    required this.progress,
    required this.track,
    required this.fill,
  });

  final double progress;
  final Color track;
  final Color fill;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.shortestSide / 2 - 3;
    final rect = Rect.fromCircle(center: center, radius: radius);
    final trackPaint = Paint()
      ..color = track
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5;
    final fillPaint = Paint()
      ..color = fill
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 3.5;
    canvas
      ..drawArc(rect, 0, math.pi * 2, false, trackPaint)
      ..drawArc(rect, -math.pi / 2, math.pi * 2 * progress, false, fillPaint);
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.track != track ||
        oldDelegate.fill != fill;
  }
}

class _PoiRow extends StatelessWidget {
  const _PoiRow({
    required this.labelKey,
    required this.valueKey,
    required this.warn,
  });

  final String labelKey;
  final String valueKey;
  final bool warn;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final accent = warn ? colorScheme.secondary : colorScheme.primaryContainer;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerLow,
      borderRadius: 8,
      padding: const EdgeInsets.all(8),
      child: Row(
        children: [
          CustomContainer(
            width: 0.02,
            height: 0.009,
            color: accent,
            shape: BoxShape.circle,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              labelKey.tr(),
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurface,
              ),
            ),
          ),
          Text(
            valueKey.tr(),
            style: textTheme.labelSmall?.copyWith(
              color: warn
                  ? colorScheme.secondary
                  : colorScheme.onSurfaceVariant,
              fontFamily: 'Courier',
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }
}

import 'dart:math' as math;

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/extensions/size_config_ext.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

class AnalyzeAfadSafety extends StatelessWidget {
  const AnalyzeAfadSafety({required this.score, super.key});

  final int score;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerHigh,
      borderRadius: 12,
      padding: const EdgeInsets.all(16),
      enableBoxShadow: true,
      shadowColor: Colors.black.withValues(alpha: 0.45),
      child: Column(
        children: [
          const _SafetyHeader(),
          const SizedBox(height: 12),
          Row(
            children: [
              _SafetyRing(score: score),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      LocaleKeys.analyzeAfadSafetyTitle.tr(),
                      style: textTheme.titleMedium?.copyWith(
                        color: colorScheme.onSurface,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      LocaleKeys.analyzeAfadSafetyBody.tr(),
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Row(
            children: [
              Expanded(
                child: _SpecTile(
                  labelKey: LocaleKeys.analyzeAfadFormationLabel,
                  valueKey: LocaleKeys.analyzeAfadFormationValue,
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: _SpecTile(
                  labelKey: LocaleKeys.analyzeAfadRiskClassLabel,
                  valueKey: LocaleKeys.analyzeAfadRiskClassValue,
                  emphasize: true,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SafetyHeader extends StatelessWidget {
  const _SafetyHeader();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Expanded(
          child: Text(
            LocaleKeys.analyzeAfadSafetyLabel.tr().toUpperCase(),
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.outline,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
            ),
          ),
        ),
        CustomContainer(
          width: null,
          height: null,
          color: colorScheme.primaryContainer,
          borderRadius: 999,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          child: Row(
            children: [
              CustomContainer(
                width: 0.012,
                height: 0.006,
                color: colorScheme.surfaceContainerLowest,
                shape: BoxShape.circle,
              ),
              const SizedBox(width: 6),
              Text(
                LocaleKeys.analyzeAfadSafetyBadge.tr().toUpperCase(),
                style: textTheme.labelSmall?.copyWith(
                  color: colorScheme.onPrimaryContainer,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SafetyRing extends StatelessWidget {
  const _SafetyRing({required this.score});

  final int score;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final size = 0.205.w();

    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _RingPainter(
          progress: score / 100,
          track: colorScheme.surfaceContainerHighest,
          fill: colorScheme.primaryContainer,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              LocaleKeys.analyzeAfadSafetyScore.tr(),
              style: textTheme.headlineMedium?.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.w700,
                fontFamily: 'Courier',
                height: 1,
              ),
            ),
            Text(
              LocaleKeys.analyzeAfadSafetyMax.tr(),
              style: textTheme.labelSmall?.copyWith(
                color: colorScheme.outline,
                fontSize: 10,
              ),
            ),
          ],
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
    final radius = size.shortestSide / 2 - 6;
    final rect = Rect.fromCircle(center: center, radius: radius);
    final trackPaint = Paint()
      ..color = track
      ..style = PaintingStyle.stroke
      ..strokeWidth = 7;
    final fillPaint = Paint()
      ..color = fill
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 7;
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

class _SpecTile extends StatelessWidget {
  const _SpecTile({
    required this.labelKey,
    required this.valueKey,
    this.emphasize = false,
  });

  final String labelKey;
  final String valueKey;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerLowest,
      borderRadius: 8,
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            labelKey.tr().toUpperCase(),
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.outline,
              fontSize: 10,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            valueKey.tr(),
            style: textTheme.bodyMedium?.copyWith(
              color: emphasize
                  ? colorScheme.primaryContainer
                  : colorScheme.onSurface,
              fontFamily: 'Courier',
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

class AnalyzeTelemetry extends StatelessWidget {
  const AnalyzeTelemetry({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerLowest,
      borderRadius: 12,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: const Row(
        children: [
          Expanded(
            child: _Metric(
              labelKey: LocaleKeys.analyzeMetricDuration,
              valueKey: LocaleKeys.analyzeMetricDurationValue,
            ),
          ),
          Expanded(
            child: _Metric(
              labelKey: LocaleKeys.analyzeMetricPool,
              valueKey: LocaleKeys.analyzeMetricPoolValue,
            ),
          ),
          Expanded(
            child: _Metric(
              labelKey: LocaleKeys.analyzeMetricAccuracy,
              valueKey: LocaleKeys.analyzeMetricAccuracyValue,
              accentValue: true,
            ),
          ),
        ],
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({
    required this.labelKey,
    required this.valueKey,
    this.accentValue = false,
  });

  final String labelKey;
  final String valueKey;
  final bool accentValue;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        Text(
          labelKey.tr().toUpperCase(),
          style: textTheme.labelSmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
            fontSize: 10,
          ),
        ),
        Text(
          valueKey.tr(),
          style: textTheme.labelMedium?.copyWith(
            color: accentValue
                ? colorScheme.primaryContainer
                : colorScheme.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

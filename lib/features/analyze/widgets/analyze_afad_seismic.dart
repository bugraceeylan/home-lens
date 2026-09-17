import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';
import 'package:home_lens/features/analyze/widgets/analyze_report_section.dart';

class AnalyzeAfadSeismic extends StatelessWidget {
  const AnalyzeAfadSeismic({required this.pgaMarker, super.key});

  final double pgaMarker;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return AnalyzeReportSection(
      icon: Icons.equalizer,
      titleKey: LocaleKeys.analyzeAfadIndexTitle,
      trailing: Text(
        LocaleKeys.analyzeAfadIndexPeriod.tr(),
        style: textTheme.labelSmall?.copyWith(
          color: colorScheme.outline,
          fontFamily: 'Courier',
        ),
      ),
      child: Column(
        children: [
          const _PgaCard(),
          const SizedBox(height: 12),
          _PgaGauge(marker: pgaMarker),
          const SizedBox(height: 12),
          const Row(
            children: [
              Expanded(
                child: _MetricTile(
                  labelKey: LocaleKeys.analyzeAfadSsLabel,
                  valueKey: LocaleKeys.analyzeAfadSsValue,
                  captionKey: LocaleKeys.analyzeAfadSsCaption,
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: _MetricTile(
                  labelKey: LocaleKeys.analyzeAfadS1Label,
                  valueKey: LocaleKeys.analyzeAfadS1Value,
                  captionKey: LocaleKeys.analyzeAfadS1Caption,
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: _MetricTile(
                  labelKey: LocaleKeys.analyzeAfadAmpLabel,
                  valueKey: LocaleKeys.analyzeAfadAmpValue,
                  captionKey: LocaleKeys.analyzeAfadAmpCaption,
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

class _PgaCard extends StatelessWidget {
  const _PgaCard();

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
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  LocaleKeys.analyzeAfadPgaLabel.tr().toUpperCase(),
                  style: textTheme.labelSmall?.copyWith(
                    color: colorScheme.outline,
                    letterSpacing: 0.6,
                  ),
                ),
                const SizedBox(height: 4),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: LocaleKeys.analyzeAfadPgaValue.tr(),
                        style: textTheme.displaySmall?.copyWith(
                          color: colorScheme.onSurface,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'Courier',
                          height: 1,
                        ),
                      ),
                      TextSpan(
                        text: LocaleKeys.analyzeAfadPgaUnit.tr(),
                        style: textTheme.headlineMedium?.copyWith(
                          color: colorScheme.primaryContainer,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'Courier',
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                LocaleKeys.analyzeAfadSpectrumLabel.tr(),
                style: textTheme.labelSmall?.copyWith(
                  color: colorScheme.outline,
                ),
              ),
              Text(
                LocaleKeys.analyzeAfadSpectrumValue.tr(),
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.primaryContainer,
                  fontFamily: 'Courier',
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PgaGauge extends StatelessWidget {
  const _PgaGauge({required this.marker});

  final double marker;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                LocaleKeys.analyzeAfadGaugeLow.tr(),
                style: textTheme.labelSmall?.copyWith(
                  color: colorScheme.primaryContainer,
                  fontSize: 10,
                ),
              ),
            ),
            Text(
              LocaleKeys.analyzeAfadGaugeMid1.tr(),
              style: textTheme.labelSmall?.copyWith(
                color: colorScheme.outline,
                fontSize: 10,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              LocaleKeys.analyzeAfadGaugeMid2.tr(),
              style: textTheme.labelSmall?.copyWith(
                color: colorScheme.outline,
                fontSize: 10,
              ),
            ),
            Expanded(
              child: Text(
                LocaleKeys.analyzeAfadGaugeHigh.tr(),
                textAlign: TextAlign.right,
                style: textTheme.labelSmall?.copyWith(
                  color: colorScheme.secondary,
                  fontSize: 10,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        LayoutBuilder(
          builder: (context, constraints) {
            final pinLeft = (constraints.maxWidth * marker.clamp(0, 1)) - 1.5;
            return Stack(
              clipBehavior: Clip.none,
              children: [
                CustomContainer(
                  width: null,
                  height: 0.009,
                  borderRadius: 999,
                  clipBehavior: Clip.antiAlias,
                  child: Row(
                    children: [
                      Expanded(
                        child: CustomContainer(
                          width: null,
                          height: null,
                          color: colorScheme.primaryContainer.withValues(
                            alpha: 0.8,
                          ),
                        ),
                      ),
                      Expanded(
                        child: CustomContainer(
                          width: null,
                          height: null,
                          color: colorScheme.surfaceContainerHighest,
                        ),
                      ),
                      Expanded(
                        child: CustomContainer(
                          width: null,
                          height: null,
                          color: colorScheme.surfaceContainerLowest,
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  left: pinLeft,
                  top: -1,
                  bottom: -1,
                  child: CustomContainer(
                    width: 0.008,
                    height: null,
                    color: colorScheme.onSurface,
                    borderRadius: 999,
                  ),
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            Expanded(
              child: Text(
                LocaleKeys.analyzeAfadGaugeCurrent.tr(),
                style: textTheme.labelSmall?.copyWith(
                  color: colorScheme.primaryContainer,
                  fontFamily: 'Courier',
                  fontSize: 10,
                ),
              ),
            ),
            Text(
              LocaleKeys.analyzeAfadGaugeThreshold.tr(),
              style: textTheme.labelSmall?.copyWith(
                color: colorScheme.outline,
                fontFamily: 'Courier',
                fontSize: 10,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.labelKey,
    required this.valueKey,
    required this.captionKey,
    this.emphasize = false,
  });

  final String labelKey;
  final String valueKey;
  final String captionKey;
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
        children: [
          Text(
            labelKey.tr(),
            textAlign: TextAlign.center,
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
              fontWeight: FontWeight.w700,
              fontFamily: 'Courier',
            ),
          ),
          Text(
            captionKey.tr(),
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }
}

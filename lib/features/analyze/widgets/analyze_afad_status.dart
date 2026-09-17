import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/features/analyze/widgets/analyze_status_chip.dart';

class AnalyzeAfadStatus extends StatelessWidget {
  const AnalyzeAfadStatus({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Flexible(
              child: AnalyzeStatusChip(label: LocaleKeys.analyzeAfadLive.tr()),
            ),
            const SizedBox(width: 8),
            Text(
              LocaleKeys.analyzeAfadVersion.tr(),
              style: textTheme.labelSmall?.copyWith(
                color: colorScheme.outline,
                fontFamily: 'Courier',
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Icon(
              Icons.location_on,
              size: 16,
              color: colorScheme.primaryContainer,
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                LocaleKeys.analyzeAfadLocation.tr(),
                style: textTheme.titleMedium?.copyWith(
                  color: colorScheme.onSurface,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: LocaleKeys.analyzeAfadGeoId.tr(),
                style: textTheme.labelSmall?.copyWith(
                  color: colorScheme.onSurface,
                  fontFamily: 'Courier',
                  fontWeight: FontWeight.w600,
                ),
              ),
              TextSpan(
                text: ' • ${LocaleKeys.analyzeAfadGeoBody.tr()}',
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.outline,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

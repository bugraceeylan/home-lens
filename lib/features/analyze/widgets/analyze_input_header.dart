import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/features/analyze/widgets/analyze_status_chip.dart';

class AnalyzeInputHeader extends StatelessWidget {
  const AnalyzeInputHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Expanded(
          child: Text(
            LocaleKeys.analyzeInputTitle.tr(),
            style: textTheme.titleLarge?.copyWith(
              color: colorScheme.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        AnalyzeStatusChip(label: LocaleKeys.analyzeSmartSplit.tr()),
      ],
    );
  }
}

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

class AnalyzeAfadSignature extends StatelessWidget {
  const AnalyzeAfadSignature({super.key});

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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.lock, size: 14, color: colorScheme.primaryContainer),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  LocaleKeys.analyzeAfadSsl.tr().toUpperCase(),
                  style: textTheme.labelSmall?.copyWith(
                    color: colorScheme.outline,
                    fontFamily: 'Courier',
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                LocaleKeys.analyzeAfadApi.tr(),
                style: textTheme.labelSmall?.copyWith(
                  color: colorScheme.primaryContainer,
                  fontFamily: 'Courier',
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            LocaleKeys.analyzeAfadHash.tr(),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.outline,
              fontFamily: 'Courier',
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }
}

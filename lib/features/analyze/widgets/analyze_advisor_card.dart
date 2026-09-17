import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/constants/app_constants.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

class AnalyzeAdvisorCard extends StatelessWidget {
  const AnalyzeAdvisorCard({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerLow,
      borderRadius: 16,
      padding: const EdgeInsets.all(16),
      enableBoxShadow: true,
      shadowColor: Colors.black.withValues(alpha: 0.2),
      child: const Row(
        children: [
          _AdvisorAvatar(),
          SizedBox(width: 16),
          Expanded(child: _AdvisorCopy()),
        ],
      ),
    );
  }
}

class _AdvisorAvatar extends StatelessWidget {
  const _AdvisorAvatar();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return CustomContainer(
      width: 0.205,
      height: 0.095,
      color: colorScheme.surfaceContainerHigh,
      borderRadius: 16,
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(AppConstants.onboardingAdvisorAsset, fit: BoxFit.cover),
          Positioned(
            right: 4,
            bottom: 4,
            child: CustomContainer(
              width: 0.03,
              height: 0.014,
              color: colorScheme.primaryContainer,
              shape: BoxShape.circle,
              border: Border.all(
                color: colorScheme.surfaceContainerLowest,
                width: 2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AdvisorCopy extends StatelessWidget {
  const _AdvisorCopy();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              LocaleKeys.analyzeAdvisorName.tr().toUpperCase(),
              style: textTheme.labelSmall?.copyWith(
                color: colorScheme.primaryContainer,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.8,
              ),
            ),
            const SizedBox(width: 4),
            Icon(
              Icons.auto_awesome,
              size: 14,
              color: colorScheme.primaryContainer,
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          LocaleKeys.analyzeAdvisorMessage.tr(),
          style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurface),
        ),
      ],
    );
  }
}

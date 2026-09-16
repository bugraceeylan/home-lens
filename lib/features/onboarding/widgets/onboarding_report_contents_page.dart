import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:home_lens/core/constants/app_constants.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';
import 'package:home_lens/features/onboarding/widgets/onboarding_glass_bottom_bar.dart';
import 'package:home_lens/features/onboarding/widgets/onboarding_safety_snapshot_card.dart';

class OnboardingReportContentsPage extends StatelessWidget {
  const OnboardingReportContentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      physics: AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
      padding: EdgeInsets.only(bottom: OnboardingGlassBottomBar.reservedHeight),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          OnboardingSafetySnapshotCard(),
          SizedBox(height: 24),
          Align(alignment: Alignment.centerLeft, child: _ReportBadge()),
          SizedBox(height: 8),
          _ReportHeading(),
          SizedBox(height: 8),
          _ReportSubtitle(),
          SizedBox(height: 16),
          _ReportTopicList(),
          SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _ReportBadge extends StatelessWidget {
  const _ReportBadge();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.onPrimaryContainer.withValues(alpha: 0.4),
      borderRadius: 999,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      child: Text(
        LocaleKeys.onboardingReportContentsBadge.tr(),
        style: textTheme.labelSmall?.copyWith(
          color: colorScheme.primaryContainer,
          letterSpacing: 1.4,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _ReportHeading extends StatelessWidget {
  const _ReportHeading();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Text.rich(
      TextSpan(
        style: textTheme.headlineLarge?.copyWith(color: colorScheme.onSurface),
        children: [
          TextSpan(text: LocaleKeys.onboardingReportContentsHeading.tr()),
          TextSpan(
            text: LocaleKeys.onboardingReportContentsHeadingAccent.tr(),
            style: TextStyle(
              color: colorScheme.primaryContainer,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _ReportSubtitle extends StatelessWidget {
  const _ReportSubtitle();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Text(
      LocaleKeys.onboardingReportContentsSubtitle.tr(),
      style: textTheme.bodyMedium?.copyWith(
        color: colorScheme.onSurfaceVariant,
      ),
    );
  }
}

class _ReportTopicList extends StatelessWidget {
  const _ReportTopicList();

  static const _topics = [
    _ReportTopicData(
      iconAsset: AppConstants.iconAnalytics,
      titleKey: LocaleKeys.onboardingReportContentsAiTitle,
      subtitleKey: LocaleKeys.onboardingReportContentsAiSubtitle,
    ),
    _ReportTopicData(
      iconAsset: AppConstants.iconShield,
      titleKey: LocaleKeys.onboardingReportContentsQuakeTitle,
      subtitleKey: LocaleKeys.onboardingReportContentsQuakeSubtitle,
    ),
    _ReportTopicData(
      iconAsset: AppConstants.iconWarning,
      titleKey: LocaleKeys.onboardingReportContentsLegalTitle,
      subtitleKey: LocaleKeys.onboardingReportContentsLegalSubtitle,
    ),
    _ReportTopicData(
      iconAsset: AppConstants.iconMarket,
      titleKey: LocaleKeys.onboardingReportContentsMarketTitle,
      subtitleKey: LocaleKeys.onboardingReportContentsMarketSubtitle,
    ),
    _ReportTopicData(
      iconAsset: AppConstants.iconDescription,
      titleKey: LocaleKeys.onboardingReportContentsProsTitle,
      subtitleKey: LocaleKeys.onboardingReportContentsProsSubtitle,
    ),
    _ReportTopicData(
      iconAsset: AppConstants.iconPostAdd,
      titleKey: LocaleKeys.onboardingReportContentsQuestionsTitle,
      subtitleKey: LocaleKeys.onboardingReportContentsQuestionsSubtitle,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var index = 0; index < _topics.length; index++) ...[
          if (index > 0) const SizedBox(height: 10),
          _ReportTopicTile(topic: _topics[index]),
        ],
      ],
    );
  }
}

class _ReportTopicData {
  const _ReportTopicData({
    required this.iconAsset,
    required this.titleKey,
    required this.subtitleKey,
  });

  final String iconAsset;
  final String titleKey;
  final String subtitleKey;
}

class _ReportTopicTile extends StatelessWidget {
  const _ReportTopicTile({required this.topic});

  final _ReportTopicData topic;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerLow,
      borderRadius: 12,
      padding: const EdgeInsets.all(8),
      child: Row(
        children: [
          CustomContainer(
            width: 0.102,
            height: 0.047,
            color: colorScheme.surfaceContainerHigh,
            borderRadius: 8,
            alignment: Alignment.center,
            child: SvgPicture.asset(
              topic.iconAsset,
              width: 20,
              height: 20,
              colorFilter: ColorFilter.mode(
                colorScheme.primaryContainer,
                BlendMode.srcIn,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  topic.titleKey.tr(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.labelLarge?.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  topic.subtitleKey.tr(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.labelMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          SvgPicture.asset(
            AppConstants.iconChevronRight,
            width: 18,
            height: 18,
            colorFilter: ColorFilter.mode(colorScheme.outline, BlendMode.srcIn),
          ),
        ],
      ),
    );
  }
}

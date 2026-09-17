import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

class HomeGreeting extends StatelessWidget {
  const HomeGreeting({
    required this.userNameKey,
    required this.creditsRemaining,
    required this.planBadgeKey,
    required this.hasUnreadNotifications,
    required this.onNotifications,
    super.key,
  });

  final String userNameKey;
  final int creditsRemaining;
  final String planBadgeKey;
  final bool hasUnreadNotifications;
  final VoidCallback onNotifications;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _HelloRow(creditsRemaining: creditsRemaining),
              const SizedBox(height: 4),
              _NameRow(userNameKey: userNameKey, planBadgeKey: planBadgeKey),
            ],
          ),
        ),
        _NotificationButton(
          hasUnread: hasUnreadNotifications,
          onTap: onNotifications,
        ),
      ],
    );
  }
}

class _HelloRow extends StatelessWidget {
  const _HelloRow({required this.creditsRemaining});

  final int creditsRemaining;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Text(
          LocaleKeys.homeHello.tr(),
          style: textTheme.labelMedium?.copyWith(
            color: colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(width: 6),
        _CreditsPill(creditsRemaining: creditsRemaining),
      ],
    );
  }
}

class _CreditsPill extends StatelessWidget {
  const _CreditsPill({required this.creditsRemaining});

  final int creditsRemaining;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerHigh,
      borderRadius: 999,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomContainer(
            width: 0.015,
            height: 0.007,
            color: colorScheme.primaryContainer,
            shape: BoxShape.circle,
          ),
          const SizedBox(width: 4),
          Text(
            LocaleKeys.homeCreditsLeft.tr(
              namedArgs: {'count': '$creditsRemaining'},
            ),
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.primaryContainer,
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _NameRow extends StatelessWidget {
  const _NameRow({required this.userNameKey, required this.planBadgeKey});

  final String userNameKey;
  final String planBadgeKey;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Flexible(
          child: Text(
            userNameKey.tr(),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textTheme.headlineSmall?.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(width: 8),
        CustomContainer(
          width: null,
          height: null,
          color: colorScheme.surfaceContainerHighest,
          borderRadius: 4,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          child: Text(
            planBadgeKey.tr().toUpperCase(),
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
              letterSpacing: 0.8,
            ),
          ),
        ),
      ],
    );
  }
}

class _NotificationButton extends StatelessWidget {
  const _NotificationButton({required this.hasUnread, required this.onTap});

  final bool hasUnread;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        CustomContainer(
          width: 0.112,
          height: 0.051,
          color: colorScheme.surfaceContainerHigh,
          shape: BoxShape.circle,
          onTap: onTap,
          alignment: Alignment.center,
          child: Icon(
            Icons.notifications_outlined,
            size: 22,
            color: colorScheme.onSurface,
            semanticLabel: LocaleKeys.homeNotifications.tr(),
          ),
        ),
        if (hasUnread)
          Positioned(
            top: 8,
            right: 8,
            child: CustomContainer(
              width: 0.025,
              height: 0.012,
              color: colorScheme.primaryContainer,
              shape: BoxShape.circle,
              customBoxShadow: [
                BoxShadow(
                  color: colorScheme.primaryContainer.withValues(alpha: 0.8),
                  blurRadius: 8,
                ),
              ],
            ),
          ),
      ],
    );
  }
}

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

class ProfileLogoutButton extends StatelessWidget {
  const ProfileLogoutButton({
    required this.isLoading,
    required this.onLogout,
    super.key,
  });

  final bool isLoading;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: 0.06,
      color: colorScheme.errorContainer.withValues(alpha: 0.2),
      borderRadius: 12,
      alignment: Alignment.center,
      onTap: isLoading ? null : onLogout,
      border: Border.all(color: colorScheme.error.withValues(alpha: 0.3)),
      child: isLoading
          ? SizedBox(
              width: 22,
              height: 22,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: colorScheme.error,
              ),
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.logout, size: 20, color: colorScheme.error),
                const SizedBox(width: 6),
                Text(
                  LocaleKeys.profileLogout.tr(),
                  style: textTheme.titleMedium?.copyWith(
                    color: colorScheme.error,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
    );
  }
}

class ProfileVersionFooter extends StatelessWidget {
  const ProfileVersionFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          LocaleKeys.profileVersion.tr(),
          style: textTheme.labelSmall?.copyWith(color: colorScheme.outline),
        ),
        CustomContainer(
          width: 0.01,
          height: 0.005,
          color: colorScheme.outlineVariant,
          shape: BoxShape.circle,
          margin: const EdgeInsets.symmetric(horizontal: 6),
        ),
        Text(
          LocaleKeys.profileEngine.tr(),
          style: textTheme.labelSmall?.copyWith(color: colorScheme.outline),
        ),
      ],
    );
  }
}

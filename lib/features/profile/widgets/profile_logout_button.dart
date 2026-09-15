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
      width: 0.9,
      height: 0.06,
      color: colorScheme.errorContainer,
      borderRadius: 12,
      alignment: Alignment.center,
      onTap: isLoading ? null : onLogout,
      child: isLoading
          ? SizedBox(
              width: 22,
              height: 22,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: colorScheme.onErrorContainer,
              ),
            )
          : Text(
              LocaleKeys.profileLogout.tr(),
              style: textTheme.titleMedium?.copyWith(
                color: colorScheme.onErrorContainer,
              ),
            ),
    );
  }
}

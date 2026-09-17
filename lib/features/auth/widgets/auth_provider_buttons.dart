import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:home_lens/core/constants/app_constants.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

class AuthProviderButtons extends StatelessWidget {
  const AuthProviderButtons({
    required this.onGoogle,
    required this.onApple,
    required this.onGuest,
    this.enabled = true,
    super.key,
  });

  final VoidCallback onGoogle;
  final VoidCallback onApple;
  final VoidCallback onGuest;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _AuthProviderButton(
          labelKey: LocaleKeys.authGoogleSignIn,
          enabled: enabled,
          onTap: onGoogle,
          leading: SvgPicture.asset(
            AppConstants.iconGoogle,
            width: 20,
            height: 20,
          ),
        ),
        const SizedBox(height: 12),
        _AuthProviderButton(
          labelKey: LocaleKeys.authAppleSignIn,
          enabled: enabled,
          onTap: onApple,
          leading: Icon(
            Icons.apple,
            size: 22,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 12),
        _AuthProviderButton(
          labelKey: LocaleKeys.authGuestSignIn,
          enabled: enabled,
          onTap: onGuest,
          leading: Icon(
            Icons.person_outline,
            size: 22,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ],
    );
  }
}

class _AuthProviderButton extends StatelessWidget {
  const _AuthProviderButton({
    required this.labelKey,
    required this.leading,
    required this.onTap,
    required this.enabled,
  });

  final String labelKey;
  final Widget leading;
  final VoidCallback onTap;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: 0.061,
      color: colorScheme.surfaceContainerHigh,
      borderRadius: 16,
      onTap: enabled ? onTap : null,
      alignment: Alignment.center,
      border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          leading,
          const SizedBox(width: 12),
          Text(
            labelKey.tr(),
            style: textTheme.labelLarge?.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

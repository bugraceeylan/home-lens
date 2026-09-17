import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/extensions/app_padding_ext.dart';
import 'package:home_lens/features/auth/widgets/auth_provider_buttons.dart';
import 'package:home_lens/features/auth/widgets/auth_screen_header.dart';

class AuthOptionsBody extends StatelessWidget {
  const AuthOptionsBody({
    required this.titleKey,
    required this.isLoading,
    required this.errorMessage,
    required this.onGoogle,
    required this.onApple,
    required this.onGuest,
    super.key,
  });

  final String titleKey;
  final bool isLoading;
  final String? errorMessage;
  final VoidCallback onGoogle;
  final VoidCallback onApple;
  final VoidCallback onGuest;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AuthScreenHeader(titleKey: titleKey),
          const SizedBox(height: 24),
          AuthProviderButtons(
            enabled: !isLoading,
            onGoogle: onGoogle,
            onApple: onApple,
            onGuest: onGuest,
          ),
          if (errorMessage != null) ...[
            const SizedBox(height: 16),
            Text(
              errorMessage!.tr(),
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(color: colorScheme.error),
            ),
          ],
        ],
      ).symmetric(h: 24, v: 24),
    );
  }
}

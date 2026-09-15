import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

class SplashStatus extends StatelessWidget {
  const SplashStatus({
    required this.isLoading,
    required this.errorMessage,
    required this.onRetry,
    super.key,
  });

  final bool isLoading;
  final String? errorMessage;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    if (isLoading) {
      return SizedBox(
        width: 24,
        height: 24,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          color: colorScheme.primary,
        ),
      );
    }

    if (errorMessage == null) {
      return const SizedBox.shrink();
    }

    return Column(
      children: [
        Text(
          errorMessage!.tr(),
          textAlign: TextAlign.center,
          style: textTheme.bodyMedium?.copyWith(color: colorScheme.error),
        ),
        const SizedBox(height: 16),
        CustomContainer(
          width: 0.5,
          height: 0.06,
          color: colorScheme.primary,
          borderRadius: 12,
          alignment: Alignment.center,
          onTap: onRetry,
          child: Text(
            LocaleKeys.splashRetry.tr(),
            style: textTheme.titleMedium?.copyWith(
              color: colorScheme.onPrimary,
            ),
          ),
        ),
      ],
    );
  }
}

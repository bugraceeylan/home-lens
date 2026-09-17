import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

class HomeSeismicStatus extends StatelessWidget {
  const HomeSeismicStatus({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainer,
      borderRadius: 8,
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          CustomContainer(
            width: 0.072,
            height: 0.033,
            color: colorScheme.surfaceContainerHighest,
            shape: BoxShape.circle,
            alignment: Alignment.center,
            child: Icon(
              Icons.sensors,
              size: 16,
              color: colorScheme.primaryContainer,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  LocaleKeys.homeSeismicNetwork.tr(),
                  style: textTheme.labelSmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    fontSize: 10,
                  ),
                ),
                Text(
                  LocaleKeys.homeSeismicSync.tr(),
                  style: textTheme.labelMedium?.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          CustomContainer(
            width: 0.02,
            height: 0.009,
            color: colorScheme.primaryContainer,
            shape: BoxShape.circle,
          ),
          const SizedBox(width: 6),
          Text(
            LocaleKeys.homeSeismicOnline.tr(),
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.primaryContainer,
              fontSize: 10,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

class ProfileMenuItemData {
  const ProfileMenuItemData({
    required this.icon,
    required this.titleKey,
    required this.subtitleKey,
    required this.onTap,
    this.accentIcon = true,
  });

  final IconData icon;
  final String titleKey;
  final String subtitleKey;
  final VoidCallback onTap;
  final bool accentIcon;
}

class ProfileMenuSection extends StatelessWidget {
  const ProfileMenuSection({
    required this.titleKey,
    required this.items,
    super.key,
  });

  final String titleKey;
  final List<ProfileMenuItemData> items;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          titleKey.tr().toUpperCase(),
          style: textTheme.labelSmall?.copyWith(
            color: colorScheme.outline,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.8,
          ),
        ),
        const SizedBox(height: 6),
        CustomContainer(
          width: null,
          height: null,
          color: colorScheme.surfaceContainerLow,
          borderRadius: 12,
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              for (var i = 0; i < items.length; i++) ...[
                if (i > 0)
                  CustomContainer(
                    width: null,
                    height: 0.001,
                    color: colorScheme.outlineVariant.withValues(alpha: 0.2),
                  ),
                _MenuRow(item: items[i]),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _MenuRow extends StatelessWidget {
  const _MenuRow({required this.item});

  final ProfileMenuItemData item;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final iconColor = item.accentIcon
        ? colorScheme.primaryContainer
        : colorScheme.onSurfaceVariant;

    return CustomContainer(
      width: null,
      height: null,
      color: Colors.transparent,
      padding: const EdgeInsets.all(16),
      onTap: item.onTap,
      child: Row(
        children: [
          CustomContainer(
            width: 0.102,
            height: 0.047,
            color: colorScheme.surfaceContainerHigh,
            borderRadius: 12,
            alignment: Alignment.center,
            child: Icon(item.icon, size: 22, color: iconColor),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.titleKey.tr(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleMedium?.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                Text(
                  item.subtitleKey.tr(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: colorScheme.outline),
        ],
      ),
    );
  }
}

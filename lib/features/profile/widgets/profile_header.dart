import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/extensions/size_config_ext.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    required this.displayName,
    required this.username,
    required this.email,
    required this.planBadgeKey,
    required this.avatarAsset,
    required this.onChangeAvatar,
    required this.onSettings,
    super.key,
  });

  final String displayName;
  final String username;
  final String email;
  final String planBadgeKey;
  final String avatarAsset;
  final VoidCallback onChangeAvatar;
  final VoidCallback onSettings;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerLow,
      borderRadius: 12,
      padding: const EdgeInsets.all(16),
      enableBoxShadow: true,
      shadowColor: Colors.black.withValues(alpha: 0.35),
      child: Row(
        children: [
          _Avatar(asset: avatarAsset, onChange: onChangeAvatar),
          const SizedBox(width: 12),
          Expanded(
            child: _UserCopy(
              displayName: displayName,
              username: username,
              email: email,
              planBadgeKey: planBadgeKey,
            ),
          ),
          const SizedBox(width: 8),
          _SettingsButton(onTap: onSettings),
        ],
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.asset, required this.onChange});

  final String asset;
  final VoidCallback onChange;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final size = 0.164.w();

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          CustomContainer(
            width: null,
            height: null,
            shape: BoxShape.circle,
            padding: const EdgeInsets.all(2),
            gradient: LinearGradient(
              begin: Alignment.bottomLeft,
              end: Alignment.topRight,
              colors: [
                colorScheme.primaryContainer,
                colorScheme.surfaceTint,
                colorScheme.surfaceContainerHigh,
              ],
            ),
            customBoxShadow: [
              BoxShadow(
                color: colorScheme.primaryContainer.withValues(alpha: 0.25),
                blurRadius: 16,
              ),
            ],
            child: CustomContainer(
              width: null,
              height: null,
              shape: BoxShape.circle,
              clipBehavior: Clip.antiAlias,
              image: DecorationImage(
                image: AssetImage(asset),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            right: 0,
            bottom: 0,
            child: SizedBox(
              width: 0.061.w(),
              height: 0.061.w(),
              child: CustomContainer(
                width: null,
                height: null,
                color: colorScheme.surfaceContainerLowest,
                shape: BoxShape.circle,
                onTap: onChange,
                alignment: Alignment.center,
                enableBoxShadow: true,
                child: Icon(
                  Icons.photo_camera,
                  size: 13,
                  color: colorScheme.primaryContainer,
                  semanticLabel: LocaleKeys.profileChangePhoto.tr(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _UserCopy extends StatelessWidget {
  const _UserCopy({
    required this.displayName,
    required this.username,
    required this.email,
    required this.planBadgeKey,
  });

  final String displayName;
  final String username;
  final String email;
  final String planBadgeKey;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 4,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              displayName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textTheme.titleMedium?.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.w600,
                fontSize: 18,
              ),
            ),
            CustomContainer(
              width: null,
              height: null,
              color: colorScheme.surfaceContainerHighest,
              borderRadius: 999,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              child: Text(
                planBadgeKey.tr().toUpperCase(),
                style: textTheme.labelSmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.6,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          username,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: textTheme.bodySmall?.copyWith(color: colorScheme.outline),
        ),
        Text(
          email,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: textTheme.bodySmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _SettingsButton extends StatelessWidget {
  const _SettingsButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final size = 0.102.w();

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        children: [
          CustomContainer(
            width: null,
            height: null,
            color: colorScheme.surfaceContainerHigh,
            borderRadius: 12,
            onTap: onTap,
            alignment: Alignment.center,
            child: Icon(
              Icons.settings,
              size: 20,
              color: colorScheme.onSurface,
              semanticLabel: LocaleKeys.profileSettings.tr(),
            ),
          ),
          Positioned(
            top: 8,
            right: 8,
            child: CustomContainer(
              width: 0.015,
              height: 0.007,
              color: colorScheme.secondary,
              shape: BoxShape.circle,
            ),
          ),
        ],
      ),
    );
  }
}

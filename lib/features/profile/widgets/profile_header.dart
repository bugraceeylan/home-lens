import 'package:flutter/material.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({required this.displayName, super.key});

  final String displayName;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: 0.9,
      height: 0.16,
      color: colorScheme.surfaceContainerHighest,
      borderRadius: 16,
      alignment: Alignment.center,
      child: Text(
        displayName,
        style: textTheme.titleLarge?.copyWith(color: colorScheme.onSurface),
      ),
    );
  }
}

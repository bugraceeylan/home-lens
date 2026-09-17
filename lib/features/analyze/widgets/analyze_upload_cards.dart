import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

class AnalyzeUploadCards extends StatelessWidget {
  const AnalyzeUploadCards({
    required this.photoCount,
    required this.maxPhotos,
    required this.onAddText,
    required this.onPickPhotos,
    super.key,
  });

  final int photoCount;
  final int maxPhotos;
  final VoidCallback onAddText;
  final VoidCallback onPickPhotos;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _SlotCard(
              icon: Icons.description_outlined,
              badgeLabel: LocaleKeys.analyzeListingBadge.tr(),
              titleKey: LocaleKeys.analyzeListingTitle,
              subtitleKey: LocaleKeys.analyzeListingSubtitle,
              actionKey: LocaleKeys.analyzeListingAction,
              actionIcon: Icons.post_add,
              highlightAction: false,
              onTap: onAddText,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _SlotCard(
              icon: Icons.add_a_photo_outlined,
              badgeLabel: '$photoCount / $maxPhotos',
              badgeAccent: true,
              titleKey: LocaleKeys.analyzePhotosTitle,
              subtitleKey: LocaleKeys.analyzePhotosSubtitle,
              actionKey: LocaleKeys.analyzePhotosAction,
              actionIcon: Icons.photo_library_outlined,
              highlightAction: true,
              onTap: onPickPhotos,
            ),
          ),
        ],
      ),
    );
  }
}

class _SlotCard extends StatelessWidget {
  const _SlotCard({
    required this.icon,
    required this.badgeLabel,
    required this.titleKey,
    required this.subtitleKey,
    required this.actionKey,
    required this.actionIcon,
    required this.highlightAction,
    required this.onTap,
    this.badgeAccent = false,
  });

  final IconData icon;
  final String badgeLabel;
  final String titleKey;
  final String subtitleKey;
  final String actionKey;
  final IconData actionIcon;
  final bool highlightAction;
  final bool badgeAccent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return CustomPaint(
      foregroundPainter: _DashedRRectPainter(
        color: colorScheme.primaryContainer.withValues(alpha: 0.4),
        radius: 16,
      ),
      child: CustomContainer(
        width: null,
        height: null,
        color: colorScheme.surfaceContainerLow.withValues(alpha: 0.9),
        borderRadius: 16,
        padding: const EdgeInsets.all(16),
        alignment: Alignment.topLeft,
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SlotHeader(
              icon: icon,
              badgeLabel: badgeLabel,
              badgeAccent: badgeAccent,
            ),
            const SizedBox(height: 12),
            _SlotCopy(titleKey: titleKey, subtitleKey: subtitleKey),
            const SizedBox(height: 12),
            _SlotAction(
              actionKey: actionKey,
              actionIcon: actionIcon,
              highlightAction: highlightAction,
            ),
          ],
        ),
      ),
    );
  }
}

class _SlotHeader extends StatelessWidget {
  const _SlotHeader({
    required this.icon,
    required this.badgeLabel,
    required this.badgeAccent,
  });

  final IconData icon;
  final String badgeLabel;
  final bool badgeAccent;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        CustomContainer(
          width: 0.112,
          height: 0.051,
          color: colorScheme.primaryContainer.withValues(alpha: 0.15),
          borderRadius: 12,
          alignment: Alignment.center,
          customBoxShadow: [
            BoxShadow(
              color: colorScheme.primaryContainer.withValues(alpha: 0.2),
              blurRadius: 16,
            ),
          ],
          child: Icon(icon, size: 22, color: colorScheme.primaryContainer),
        ),
        const Spacer(),
        CustomContainer(
          width: null,
          height: null,
          color: colorScheme.surfaceContainerHighest,
          borderRadius: 6,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          child: Text(
            badgeLabel,
            style: textTheme.labelSmall?.copyWith(
              color: badgeAccent
                  ? colorScheme.primaryContainer
                  : colorScheme.onSurfaceVariant,
              fontSize: 11,
              fontWeight: badgeAccent ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}

class _SlotCopy extends StatelessWidget {
  const _SlotCopy({required this.titleKey, required this.subtitleKey});

  final String titleKey;
  final String subtitleKey;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          titleKey.tr(),
          style: textTheme.titleMedium?.copyWith(
            color: colorScheme.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitleKey.tr(),
          style: textTheme.bodySmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}

class _SlotAction extends StatelessWidget {
  const _SlotAction({
    required this.actionKey,
    required this.actionIcon,
    required this.highlightAction,
  });

  final String actionKey;
  final IconData actionIcon;
  final bool highlightAction;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final actionColor = highlightAction
        ? colorScheme.primaryContainer
        : colorScheme.primary;

    return CustomContainer(
      width: null,
      height: null,
      color: highlightAction
          ? colorScheme.primaryContainer.withValues(alpha: 0.1)
          : colorScheme.surfaceContainerHigh,
      borderRadius: 8,
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
      border: Border.all(
        color: highlightAction
            ? colorScheme.primaryContainer.withValues(alpha: 0.3)
            : colorScheme.outlineVariant.withValues(alpha: 0.5),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(actionIcon, size: 16, color: colorScheme.primaryContainer),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              actionKey.tr(),
              overflow: TextOverflow.ellipsis,
              style: textTheme.labelSmall?.copyWith(
                color: actionColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DashedRRectPainter extends CustomPainter {
  const _DashedRRectPainter({required this.color, required this.radius});

  final Color color;
  final double radius;

  static const double _strokeWidth = 1.5;
  static const double _dashLength = 5;
  static const double _gapLength = 5;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = _strokeWidth
      ..strokeCap = StrokeCap.round;
    final rrect = RRect.fromRectAndRadius(
      (Offset.zero & size).deflate(_strokeWidth / 2),
      Radius.circular(radius),
    );
    canvas.drawPath(_dashPath(Path()..addRRect(rrect)), paint);
  }

  Path _dashPath(Path source) {
    final dashed = Path();
    for (final metric in source.computeMetrics()) {
      var distance = 0.0;
      var draw = true;
      while (distance < metric.length) {
        final segment = draw ? _dashLength : _gapLength;
        final next = distance + segment;
        final end = next > metric.length ? metric.length : next;
        if (draw) {
          dashed.addPath(metric.extractPath(distance, end), Offset.zero);
        }
        distance = end;
        draw = !draw;
      }
    }
    return dashed;
  }

  @override
  bool shouldRepaint(covariant _DashedRRectPainter oldDelegate) {
    return oldDelegate.color != color || oldDelegate.radius != radius;
  }
}

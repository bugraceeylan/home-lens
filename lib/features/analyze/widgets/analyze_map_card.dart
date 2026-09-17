import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';

class AnalyzeMapCard extends StatelessWidget {
  const AnalyzeMapCard({
    required this.locationKey,
    required this.onUpload,
    required this.onSelectLocation,
    super.key,
  });

  final String locationKey;
  final VoidCallback onUpload;
  final VoidCallback onSelectLocation;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerLow.withValues(alpha: 0.95),
      borderRadius: 16,
      padding: const EdgeInsets.all(16),
      border: Border.all(
        color: colorScheme.outlineVariant.withValues(alpha: 0.4),
      ),
      enableBoxShadow: true,
      shadowColor: Colors.black.withValues(alpha: 0.2),
      child: Column(
        children: [
          const _MapHeader(),
          const SizedBox(height: 12),
          _MapDropzone(onUpload: onUpload),
          const SizedBox(height: 12),
          _MapGuide(
            locationKey: locationKey,
            onSelectLocation: onSelectLocation,
          ),
        ],
      ),
    );
  }
}

class _MapHeader extends StatelessWidget {
  const _MapHeader();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.pin_drop, size: 20, color: colorScheme.primaryContainer),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                LocaleKeys.analyzeMapTitle.tr(),
                style: textTheme.titleMedium?.copyWith(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                LocaleKeys.analyzeMapSubtitle.tr(),
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        const Flexible(child: _AfadBadge()),
      ],
    );
  }
}

class _AfadBadge extends StatelessWidget {
  const _AfadBadge();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.primaryContainer.withValues(alpha: 0.15),
      borderRadius: 999,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      border: Border.all(
        color: colorScheme.primaryContainer.withValues(alpha: 0.3),
      ),
      child: Text(
        LocaleKeys.analyzeMapBadge.tr().toUpperCase(),
        textAlign: TextAlign.center,
        style: textTheme.labelSmall?.copyWith(
          color: colorScheme.primaryContainer,
          fontSize: 9,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.4,
        ),
      ),
    );
  }
}

class _MapDropzone extends StatelessWidget {
  const _MapDropzone({required this.onUpload});

  final VoidCallback onUpload;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainer.withValues(alpha: 0.9),
      borderRadius: 12,
      padding: const EdgeInsets.all(12),
      border: Border.all(
        color: colorScheme.primaryContainer.withValues(alpha: 0.4),
      ),
      onTap: onUpload,
      child: Row(
        children: [
          CustomContainer(
            width: 0.102,
            height: 0.047,
            color: colorScheme.primaryContainer.withValues(alpha: 0.15),
            borderRadius: 8,
            alignment: Alignment.center,
            child: Icon(
              Icons.radar,
              size: 22,
              color: colorScheme.primaryContainer,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  LocaleKeys.analyzeMapUploadTitle.tr(),
                  style: textTheme.titleMedium?.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                Text(
                  LocaleKeys.analyzeMapUploadFormats.tr(),
                  style: textTheme.labelSmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
          CustomContainer(
            width: null,
            height: null,
            color: colorScheme.primaryContainer,
            borderRadius: 8,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Row(
              children: [
                Icon(
                  Icons.upload,
                  size: 15,
                  color: colorScheme.onPrimaryContainer,
                ),
                const SizedBox(width: 4),
                Text(
                  LocaleKeys.analyzeMapUpload.tr(),
                  style: textTheme.labelSmall?.copyWith(
                    color: colorScheme.onPrimaryContainer,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MapGuide extends StatelessWidget {
  const _MapGuide({required this.locationKey, required this.onSelectLocation});

  final String locationKey;
  final VoidCallback onSelectLocation;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerLowest.withValues(alpha: 0.8),
      borderRadius: 12,
      padding: const EdgeInsets.all(12),
      border: Border.all(
        color: colorScheme.outlineVariant.withValues(alpha: 0.3),
      ),
      child: Column(
        children: [
          const _GuideTitle(),
          const SizedBox(height: 8),
          const _GuideBody(),
          const SizedBox(height: 10),
          const _MapExample(),
          const SizedBox(height: 10),
          _LocationRow(
            locationKey: locationKey,
            onSelectLocation: onSelectLocation,
          ),
        ],
      ),
    );
  }
}

class _GuideTitle extends StatelessWidget {
  const _GuideTitle();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Icon(Icons.lightbulb_outline, size: 16, color: colorScheme.secondary),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            LocaleKeys.analyzeMapGuideTitle.tr().toUpperCase(),
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.secondary,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.6,
            ),
          ),
        ),
        Text(
          LocaleKeys.analyzeMapGuideSample.tr(),
          style: textTheme.labelSmall?.copyWith(
            color: colorScheme.primaryContainer,
            fontSize: 10,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _GuideBody extends StatelessWidget {
  const _GuideBody();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        LocaleKeys.analyzeMapGuideBody.tr(),
        style: textTheme.bodySmall?.copyWith(
          color: colorScheme.onSurface,
          fontSize: 11,
        ),
      ),
    );
  }
}

class _MapExample extends StatelessWidget {
  const _MapExample();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerHigh.withValues(alpha: 0.7),
      borderRadius: 8,
      padding: const EdgeInsets.all(10),
      border: Border.all(
        color: colorScheme.outlineVariant.withValues(alpha: 0.4),
      ),
      child: Row(
        children: [
          const _MapThumbnail(),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  LocaleKeys.analyzeMapExampleTitle.tr(),
                  style: textTheme.titleMedium?.copyWith(
                    color: colorScheme.primary,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                const Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    _GuideCheck(
                      labelKey: LocaleKeys.analyzeMapCheckDistrict,
                      positive: true,
                    ),
                    _GuideCheck(
                      labelKey: LocaleKeys.analyzeMapCheckStreet,
                      positive: true,
                    ),
                    _GuideCheck(
                      labelKey: LocaleKeys.analyzeMapCheckSatellite,
                      positive: false,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MapThumbnail extends StatelessWidget {
  const _MapThumbnail();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: 0.164,
      height: 0.076,
      color: colorScheme.surfaceContainerHighest,
      borderRadius: 6,
      border: Border.all(
        color: colorScheme.primaryContainer.withValues(alpha: 0.3),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(
            Icons.grid_4x4,
            size: 28,
            color: colorScheme.outline.withValues(alpha: 0.4),
          ),
          Icon(
            Icons.location_on,
            size: 20,
            color: colorScheme.primaryContainer,
          ),
          Positioned(
            right: 2,
            bottom: 2,
            child: CustomContainer(
              width: null,
              height: null,
              color: Colors.black.withValues(alpha: 0.7),
              borderRadius: 4,
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
              child: Text(
                LocaleKeys.analyzeMapRange.tr(),
                style: textTheme.labelSmall?.copyWith(
                  color: colorScheme.primaryContainer,
                  fontSize: 8,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GuideCheck extends StatelessWidget {
  const _GuideCheck({required this.labelKey, required this.positive});

  final String labelKey;
  final bool positive;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final color = positive ? colorScheme.primaryContainer : colorScheme.error;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainer,
      borderRadius: 6,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(positive ? Icons.check : Icons.close, size: 11, color: color),
          const SizedBox(width: 2),
          Text(
            labelKey.tr(),
            style: textTheme.labelSmall?.copyWith(
              color: color,
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _LocationRow extends StatelessWidget {
  const _LocationRow({
    required this.locationKey,
    required this.onSelectLocation,
  });

  final String locationKey;
  final VoidCallback onSelectLocation;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: Colors.transparent,
      padding: const EdgeInsets.only(top: 6),
      border: Border(
        top: BorderSide(
          color: colorScheme.outlineVariant.withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              LocaleKeys.analyzeMapOrSelect.tr(),
              style: textTheme.labelSmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
                fontSize: 11,
              ),
            ),
          ),
          Flexible(
            child: CustomContainer(
              width: null,
              height: null,
              color: colorScheme.surfaceContainer,
              borderRadius: 8,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              border: Border.all(
                color: colorScheme.outlineVariant.withValues(alpha: 0.4),
              ),
              onTap: onSelectLocation,
              child: Row(
                children: [
                  Icon(
                    Icons.edit_location_alt_outlined,
                    size: 14,
                    color: colorScheme.primaryContainer,
                  ),
                  const SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      locationKey.tr(),
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.primary,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.expand_more,
                    size: 12,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

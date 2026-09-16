import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/widgets/custom_container.dart';
import 'package:home_lens/features/onboarding/widgets/onboarding_floorplan_painter.dart';

class OnboardingScanPreview extends StatefulWidget {
  const OnboardingScanPreview({super.key});

  @override
  State<OnboardingScanPreview> createState() => _OnboardingScanPreviewState();
}

class _OnboardingScanPreviewState extends State<OnboardingScanPreview>
    with SingleTickerProviderStateMixin {
  late final AnimationController _scanController;

  @override
  void initState() {
    super.initState();
    _scanController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3500),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _scanController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerLow,
      borderRadius: 16,
      padding: const EdgeInsets.all(16),
      enableBoxShadow: true,
      shadowColor: Colors.black.withValues(alpha: 0.35),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _ScanPreviewHeader(colorScheme: colorScheme, textTheme: textTheme),
          const SizedBox(height: 8),
          CustomContainer(
            width: null,
            height: 0.2,
            color: colorScheme.surfaceContainerLowest,
            borderRadius: 12,
            clipBehavior: Clip.hardEdge,
            alignment: Alignment.center,
            child: AnimatedBuilder(
              animation: _scanController,
              builder: (context, _) {
                return Stack(
                  children: [
                    Positioned.fill(
                      child: CustomPaint(
                        painter: OnboardingFloorplanPainter(
                          scanProgress: _scanController.value,
                          gridColor: colorScheme.surfaceContainerHighest,
                          neon: colorScheme.surfaceTint,
                          muted: colorScheme.outline,
                          livingRoom: LocaleKeys.onboardingMockLivingRoom.tr(),
                          price: LocaleKeys.onboardingMockPrice.tr(),
                          bedroom: LocaleKeys.onboardingMockBedroom.tr(),
                          kitchen: LocaleKeys.onboardingMockKitchen.tr(),
                          buildingMeta: LocaleKeys.onboardingMockBuilding.tr(),
                        ),
                      ),
                    ),
                    const _ScanCornerBrackets(),
                    const Center(child: _ScanVerifiedBadge()),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ScanPreviewHeader extends StatelessWidget {
  const _ScanPreviewHeader({
    required this.colorScheme,
    required this.textTheme,
  });

  final ColorScheme colorScheme;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          Icons.document_scanner_outlined,
          size: 18,
          color: colorScheme.primaryContainer,
        ),
        const SizedBox(width: 4),
        Text(
          LocaleKeys.onboardingListingImage.tr(),
          style: textTheme.labelMedium?.copyWith(
            color: colorScheme.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
        const Spacer(),
        CustomContainer(
          width: null,
          height: null,
          color: colorScheme.surfaceContainerHighest,
          borderRadius: 999,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomContainer(
                width: 0.015,
                height: 0.007,
                color: colorScheme.primaryContainer,
                shape: BoxShape.circle,
              ),
              const SizedBox(width: 6),
              Text(
                LocaleKeys.onboardingLiveScan.tr(),
                style: textTheme.labelSmall?.copyWith(
                  color: colorScheme.primaryContainer,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ScanCornerBrackets extends StatelessWidget {
  const _ScanCornerBrackets();

  @override
  Widget build(BuildContext context) {
    final neon = Theme.of(context).colorScheme.primaryContainer;
    final side = BorderSide(color: neon, width: 2);

    return Stack(
      children: [
        _ScanCornerBracket(
          alignment: Alignment.topLeft,
          border: Border(top: side, left: side),
        ),
        _ScanCornerBracket(
          alignment: Alignment.topRight,
          border: Border(top: side, right: side),
        ),
        _ScanCornerBracket(
          alignment: Alignment.bottomLeft,
          border: Border(bottom: side, left: side),
        ),
        _ScanCornerBracket(
          alignment: Alignment.bottomRight,
          border: Border(bottom: side, right: side),
        ),
      ],
    );
  }
}

class _ScanCornerBracket extends StatelessWidget {
  const _ScanCornerBracket({required this.alignment, required this.border});

  final Alignment alignment;
  final Border border;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: CustomContainer(
        width: 0.04,
        height: 0.018,
        border: border,
        margin: const EdgeInsets.all(10),
      ),
    );
  }
}

class _ScanVerifiedBadge extends StatelessWidget {
  const _ScanVerifiedBadge();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return CustomContainer(
      width: null,
      height: null,
      color: colorScheme.surfaceContainerHigh.withValues(alpha: 0.9),
      borderRadius: 999,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      enableBoxShadow: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.check_circle,
            size: 18,
            color: colorScheme.primaryContainer,
          ),
          const SizedBox(width: 6),
          Text(
            LocaleKeys.onboardingFullFrameVisible.tr(),
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.primary,
              fontWeight: FontWeight.w500,
              letterSpacing: 0,
            ),
          ),
        ],
      ),
    );
  }
}

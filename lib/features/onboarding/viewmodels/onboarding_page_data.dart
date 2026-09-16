enum OnboardingIllustration { inspect, capture, report }

class OnboardingPageData {
  const OnboardingPageData({
    required this.titleKey,
    required this.subtitleKey,
    required this.illustration,
  });

  final String titleKey;
  final String subtitleKey;
  final OnboardingIllustration illustration;
}

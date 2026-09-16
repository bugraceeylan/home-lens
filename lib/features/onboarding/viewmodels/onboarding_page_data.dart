enum OnboardingPageKind {
  welcome,
  analysisTips,
  reportContents,
  market,
  getStarted,
}

class OnboardingPageData {
  const OnboardingPageData({
    required this.kind,
    required this.titleKey,
    required this.subtitleKey,
  });

  final OnboardingPageKind kind;
  final String titleKey;
  final String subtitleKey;
}

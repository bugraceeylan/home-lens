enum AnalyzeStepPhase { pending, processing, completed }

class AnalyzeProgressStep {
  const AnalyzeProgressStep({
    required this.titleKey,
    required this.subtitleKey,
    required this.phase,
    required this.badgeKey,
  });

  final String titleKey;
  final String subtitleKey;
  final AnalyzeStepPhase phase;
  final String badgeKey;
}

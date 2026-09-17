import 'dart:async';

import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/features/analyze/viewmodels/analyze_progress_step.dart';
import 'package:mobx/mobx.dart';

part 'analyze_viewmodel.g.dart';

class AnalyzeViewModel = _AnalyzeViewModel with _$AnalyzeViewModel;

abstract class _AnalyzeViewModel with Store {
  static const int _maxProgress = 94;
  static const int _soonThreshold = 85;

  final int maxPhotos = 6;

  Timer? _progressTimer;

  @observable
  int photoCount = 0;

  @observable
  bool isLoading = false;

  @observable
  bool isAnalyzing = false;

  @observable
  int progressPercent = 0;

  @observable
  int activeStepIndex = 0;

  @observable
  bool isReportReady = false;

  @observable
  String? errorMessage;

  @computed
  bool get hasError => errorMessage != null;

  @computed
  int get stageDisplayIndex => activeStepIndex + 1;

  @computed
  String get etaKey => progressPercent > _soonThreshold
      ? LocaleKeys.analyzeProgressEtaSoon
      : LocaleKeys.analyzeProgressEtaValue;

  @computed
  List<AnalyzeProgressStep> get steps {
    return [
      _step(
        index: 0,
        titleKey: LocaleKeys.analyzeProgressStep1Title,
        subtitleKey: LocaleKeys.analyzeProgressStep1Subtitle,
        completedBadgeKey: LocaleKeys.analyzeProgressPercentFull,
      ),
      _step(
        index: 1,
        titleKey: LocaleKeys.analyzeProgressStep2Title,
        subtitleKey: LocaleKeys.analyzeProgressStep2Subtitle,
        completedBadgeKey: LocaleKeys.analyzeProgressBadgeDone,
      ),
      _step(
        index: 2,
        titleKey: LocaleKeys.analyzeProgressStep3Title,
        subtitleKey: LocaleKeys.analyzeProgressStep3Subtitle,
        completedBadgeKey: LocaleKeys.analyzeProgressBadgeDone,
      ),
      _step(
        index: 3,
        titleKey: LocaleKeys.analyzeProgressStep4Title,
        subtitleKey: LocaleKeys.analyzeProgressStep4Subtitle,
        completedBadgeKey: LocaleKeys.analyzeProgressBadgeDone,
      ),
    ];
  }

  @action
  Future<void> initialize() async {
    isLoading = false;
    errorMessage = null;
  }

  @action
  void addListingText() {}

  @action
  void pickPhotos() {
    if (photoCount >= maxPhotos) {
      return;
    }
    photoCount++;
  }

  @action
  void uploadMapScreenshot() {}

  @action
  void analyze() {
    _progressTimer?.cancel();
    isAnalyzing = true;
    progressPercent = 18;
    activeStepIndex = 0;
    _progressTimer = Timer.periodic(const Duration(milliseconds: 1100), (_) {
      _tickProgress();
    });
  }

  @action
  void _tickProgress() {
    if (progressPercent >= _maxProgress) {
      _finishReport();
      return;
    }
    final next = progressPercent + 8;
    progressPercent = next > _maxProgress ? _maxProgress : next;
    activeStepIndex = _stepIndexFor(progressPercent);
    if (progressPercent >= _maxProgress) {
      _finishReport();
    }
  }

  @action
  void onReportOpened() {
    _progressTimer?.cancel();
    _progressTimer = null;
    isAnalyzing = false;
    isReportReady = false;
    progressPercent = 0;
    activeStepIndex = 0;
  }

  void _finishReport() {
    _progressTimer?.cancel();
    _progressTimer = null;
    isReportReady = true;
  }

  void dispose() {
    _progressTimer?.cancel();
    _progressTimer = null;
  }

  AnalyzeProgressStep _step({
    required int index,
    required String titleKey,
    required String subtitleKey,
    required String completedBadgeKey,
  }) {
    final phase = _phaseFor(index);
    return AnalyzeProgressStep(
      titleKey: titleKey,
      subtitleKey: subtitleKey,
      phase: phase,
      badgeKey: _badgeKeyFor(phase, completedBadgeKey),
    );
  }

  AnalyzeStepPhase _phaseFor(int index) {
    if (index < activeStepIndex) {
      return AnalyzeStepPhase.completed;
    }
    if (index == activeStepIndex) {
      return AnalyzeStepPhase.processing;
    }
    return AnalyzeStepPhase.pending;
  }

  String _badgeKeyFor(AnalyzeStepPhase phase, String completedBadgeKey) {
    switch (phase) {
      case AnalyzeStepPhase.completed:
        return completedBadgeKey;
      case AnalyzeStepPhase.processing:
        return LocaleKeys.analyzeProgressBadgeProcessing;
      case AnalyzeStepPhase.pending:
        return LocaleKeys.analyzeProgressBadgePending;
    }
  }

  int _stepIndexFor(int percent) {
    if (percent < 32) {
      return 0;
    }
    if (percent < 55) {
      return 1;
    }
    return 2;
  }
}

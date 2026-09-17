// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'analyze_viewmodel.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$AnalyzeViewModel on _AnalyzeViewModel, Store {
  Computed<bool>? _$hasErrorComputed;

  @override
  bool get hasError => (_$hasErrorComputed ??= Computed<bool>(
    () => super.hasError,
    name: '_AnalyzeViewModel.hasError',
  )).value;
  Computed<int>? _$stageDisplayIndexComputed;

  @override
  int get stageDisplayIndex => (_$stageDisplayIndexComputed ??= Computed<int>(
    () => super.stageDisplayIndex,
    name: '_AnalyzeViewModel.stageDisplayIndex',
  )).value;
  Computed<String>? _$etaKeyComputed;

  @override
  String get etaKey => (_$etaKeyComputed ??= Computed<String>(
    () => super.etaKey,
    name: '_AnalyzeViewModel.etaKey',
  )).value;
  Computed<List<AnalyzeProgressStep>>? _$stepsComputed;

  @override
  List<AnalyzeProgressStep> get steps =>
      (_$stepsComputed ??= Computed<List<AnalyzeProgressStep>>(
        () => super.steps,
        name: '_AnalyzeViewModel.steps',
      )).value;

  late final _$photoCountAtom = Atom(
    name: '_AnalyzeViewModel.photoCount',
    context: context,
  );

  @override
  int get photoCount {
    _$photoCountAtom.reportRead();
    return super.photoCount;
  }

  @override
  set photoCount(int value) {
    _$photoCountAtom.reportWrite(value, super.photoCount, () {
      super.photoCount = value;
    });
  }

  late final _$isLoadingAtom = Atom(
    name: '_AnalyzeViewModel.isLoading',
    context: context,
  );

  @override
  bool get isLoading {
    _$isLoadingAtom.reportRead();
    return super.isLoading;
  }

  @override
  set isLoading(bool value) {
    _$isLoadingAtom.reportWrite(value, super.isLoading, () {
      super.isLoading = value;
    });
  }

  late final _$isAnalyzingAtom = Atom(
    name: '_AnalyzeViewModel.isAnalyzing',
    context: context,
  );

  @override
  bool get isAnalyzing {
    _$isAnalyzingAtom.reportRead();
    return super.isAnalyzing;
  }

  @override
  set isAnalyzing(bool value) {
    _$isAnalyzingAtom.reportWrite(value, super.isAnalyzing, () {
      super.isAnalyzing = value;
    });
  }

  late final _$progressPercentAtom = Atom(
    name: '_AnalyzeViewModel.progressPercent',
    context: context,
  );

  @override
  int get progressPercent {
    _$progressPercentAtom.reportRead();
    return super.progressPercent;
  }

  @override
  set progressPercent(int value) {
    _$progressPercentAtom.reportWrite(value, super.progressPercent, () {
      super.progressPercent = value;
    });
  }

  late final _$activeStepIndexAtom = Atom(
    name: '_AnalyzeViewModel.activeStepIndex',
    context: context,
  );

  @override
  int get activeStepIndex {
    _$activeStepIndexAtom.reportRead();
    return super.activeStepIndex;
  }

  @override
  set activeStepIndex(int value) {
    _$activeStepIndexAtom.reportWrite(value, super.activeStepIndex, () {
      super.activeStepIndex = value;
    });
  }

  late final _$isReportReadyAtom = Atom(
    name: '_AnalyzeViewModel.isReportReady',
    context: context,
  );

  @override
  bool get isReportReady {
    _$isReportReadyAtom.reportRead();
    return super.isReportReady;
  }

  @override
  set isReportReady(bool value) {
    _$isReportReadyAtom.reportWrite(value, super.isReportReady, () {
      super.isReportReady = value;
    });
  }

  late final _$errorMessageAtom = Atom(
    name: '_AnalyzeViewModel.errorMessage',
    context: context,
  );

  @override
  String? get errorMessage {
    _$errorMessageAtom.reportRead();
    return super.errorMessage;
  }

  @override
  set errorMessage(String? value) {
    _$errorMessageAtom.reportWrite(value, super.errorMessage, () {
      super.errorMessage = value;
    });
  }

  late final _$initializeAsyncAction = AsyncAction(
    '_AnalyzeViewModel.initialize',
    context: context,
  );

  @override
  Future<void> initialize() {
    return _$initializeAsyncAction.run(() => super.initialize());
  }

  late final _$_AnalyzeViewModelActionController = ActionController(
    name: '_AnalyzeViewModel',
    context: context,
  );

  @override
  void addListingText() {
    final _$actionInfo = _$_AnalyzeViewModelActionController.startAction(
      name: '_AnalyzeViewModel.addListingText',
    );
    try {
      return super.addListingText();
    } finally {
      _$_AnalyzeViewModelActionController.endAction(_$actionInfo);
    }
  }

  @override
  void pickPhotos() {
    final _$actionInfo = _$_AnalyzeViewModelActionController.startAction(
      name: '_AnalyzeViewModel.pickPhotos',
    );
    try {
      return super.pickPhotos();
    } finally {
      _$_AnalyzeViewModelActionController.endAction(_$actionInfo);
    }
  }

  @override
  void uploadMapScreenshot() {
    final _$actionInfo = _$_AnalyzeViewModelActionController.startAction(
      name: '_AnalyzeViewModel.uploadMapScreenshot',
    );
    try {
      return super.uploadMapScreenshot();
    } finally {
      _$_AnalyzeViewModelActionController.endAction(_$actionInfo);
    }
  }

  @override
  void analyze() {
    final _$actionInfo = _$_AnalyzeViewModelActionController.startAction(
      name: '_AnalyzeViewModel.analyze',
    );
    try {
      return super.analyze();
    } finally {
      _$_AnalyzeViewModelActionController.endAction(_$actionInfo);
    }
  }

  @override
  void _tickProgress() {
    final _$actionInfo = _$_AnalyzeViewModelActionController.startAction(
      name: '_AnalyzeViewModel._tickProgress',
    );
    try {
      return super._tickProgress();
    } finally {
      _$_AnalyzeViewModelActionController.endAction(_$actionInfo);
    }
  }

  @override
  void onReportOpened() {
    final _$actionInfo = _$_AnalyzeViewModelActionController.startAction(
      name: '_AnalyzeViewModel.onReportOpened',
    );
    try {
      return super.onReportOpened();
    } finally {
      _$_AnalyzeViewModelActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
photoCount: ${photoCount},
isLoading: ${isLoading},
isAnalyzing: ${isAnalyzing},
progressPercent: ${progressPercent},
activeStepIndex: ${activeStepIndex},
isReportReady: ${isReportReady},
errorMessage: ${errorMessage},
hasError: ${hasError},
stageDisplayIndex: ${stageDisplayIndex},
etaKey: ${etaKey},
steps: ${steps}
    ''';
  }
}

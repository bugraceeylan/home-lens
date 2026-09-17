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
  void selectLocation() {
    final _$actionInfo = _$_AnalyzeViewModelActionController.startAction(
      name: '_AnalyzeViewModel.selectLocation',
    );
    try {
      return super.selectLocation();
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
  String toString() {
    return '''
photoCount: ${photoCount},
isLoading: ${isLoading},
errorMessage: ${errorMessage},
hasError: ${hasError}
    ''';
  }
}

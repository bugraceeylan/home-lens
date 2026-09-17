// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'analyze_afad_viewmodel.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$AnalyzeAfadViewModel on _AnalyzeAfadViewModel, Store {
  Computed<bool>? _$hasErrorComputed;

  @override
  bool get hasError => (_$hasErrorComputed ??= Computed<bool>(
    () => super.hasError,
    name: '_AnalyzeAfadViewModel.hasError',
  )).value;

  late final _$isLoadingAtom = Atom(
    name: '_AnalyzeAfadViewModel.isLoading',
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
    name: '_AnalyzeAfadViewModel.errorMessage',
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
    '_AnalyzeAfadViewModel.initialize',
    context: context,
  );

  @override
  Future<void> initialize() {
    return _$initializeAsyncAction.run(() => super.initialize());
  }

  late final _$_AnalyzeAfadViewModelActionController = ActionController(
    name: '_AnalyzeAfadViewModel',
    context: context,
  );

  @override
  void shareReport() {
    final _$actionInfo = _$_AnalyzeAfadViewModelActionController.startAction(
      name: '_AnalyzeAfadViewModel.shareReport',
    );
    try {
      return super.shareReport();
    } finally {
      _$_AnalyzeAfadViewModelActionController.endAction(_$actionInfo);
    }
  }

  @override
  void downloadReport() {
    final _$actionInfo = _$_AnalyzeAfadViewModelActionController.startAction(
      name: '_AnalyzeAfadViewModel.downloadReport',
    );
    try {
      return super.downloadReport();
    } finally {
      _$_AnalyzeAfadViewModelActionController.endAction(_$actionInfo);
    }
  }

  @override
  void approveReport() {
    final _$actionInfo = _$_AnalyzeAfadViewModelActionController.startAction(
      name: '_AnalyzeAfadViewModel.approveReport',
    );
    try {
      return super.approveReport();
    } finally {
      _$_AnalyzeAfadViewModelActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
isLoading: ${isLoading},
errorMessage: ${errorMessage},
hasError: ${hasError}
    ''';
  }
}

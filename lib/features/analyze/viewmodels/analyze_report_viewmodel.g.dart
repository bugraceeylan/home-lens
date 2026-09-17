// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'analyze_report_viewmodel.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$AnalyzeReportViewModel on _AnalyzeReportViewModel, Store {
  Computed<bool>? _$hasErrorComputed;

  @override
  bool get hasError => (_$hasErrorComputed ??= Computed<bool>(
    () => super.hasError,
    name: '_AnalyzeReportViewModel.hasError',
  )).value;

  late final _$isLoadingAtom = Atom(
    name: '_AnalyzeReportViewModel.isLoading',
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
    name: '_AnalyzeReportViewModel.errorMessage',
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
    '_AnalyzeReportViewModel.initialize',
    context: context,
  );

  @override
  Future<void> initialize() {
    return _$initializeAsyncAction.run(() => super.initialize());
  }

  late final _$_AnalyzeReportViewModelActionController = ActionController(
    name: '_AnalyzeReportViewModel',
    context: context,
  );

  @override
  void shareReport() {
    final _$actionInfo = _$_AnalyzeReportViewModelActionController.startAction(
      name: '_AnalyzeReportViewModel.shareReport',
    );
    try {
      return super.shareReport();
    } finally {
      _$_AnalyzeReportViewModelActionController.endAction(_$actionInfo);
    }
  }

  @override
  void downloadReport() {
    final _$actionInfo = _$_AnalyzeReportViewModelActionController.startAction(
      name: '_AnalyzeReportViewModel.downloadReport',
    );
    try {
      return super.downloadReport();
    } finally {
      _$_AnalyzeReportViewModelActionController.endAction(_$actionInfo);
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

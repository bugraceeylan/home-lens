// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'onboarding_viewmodel.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$OnboardingViewModel on _OnboardingViewModel, Store {
  Computed<bool>? _$isLastPageComputed;

  @override
  bool get isLastPage => (_$isLastPageComputed ??= Computed<bool>(
    () => super.isLastPage,
    name: '_OnboardingViewModel.isLastPage',
  )).value;
  Computed<bool>? _$hasErrorComputed;

  @override
  bool get hasError => (_$hasErrorComputed ??= Computed<bool>(
    () => super.hasError,
    name: '_OnboardingViewModel.hasError',
  )).value;

  late final _$currentIndexAtom = Atom(
    name: '_OnboardingViewModel.currentIndex',
    context: context,
  );

  @override
  int get currentIndex {
    _$currentIndexAtom.reportRead();
    return super.currentIndex;
  }

  @override
  set currentIndex(int value) {
    _$currentIndexAtom.reportWrite(value, super.currentIndex, () {
      super.currentIndex = value;
    });
  }

  late final _$errorMessageAtom = Atom(
    name: '_OnboardingViewModel.errorMessage',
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

  late final _$completeAsyncAction = AsyncAction(
    '_OnboardingViewModel.complete',
    context: context,
  );

  @override
  Future<bool> complete() {
    return _$completeAsyncAction.run(() => super.complete());
  }

  @override
  String toString() {
    return '''
currentIndex: ${currentIndex},
errorMessage: ${errorMessage},
isLastPage: ${isLastPage},
hasError: ${hasError}
    ''';
  }
}

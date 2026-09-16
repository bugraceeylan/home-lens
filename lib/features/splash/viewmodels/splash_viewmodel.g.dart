// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'splash_viewmodel.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$SplashViewModel on _SplashViewModel, Store {
  Computed<bool>? _$hasErrorComputed;

  @override
  bool get hasError => (_$hasErrorComputed ??= Computed<bool>(
    () => super.hasError,
    name: '_SplashViewModel.hasError',
  )).value;

  late final _$isLoadingAtom = Atom(
    name: '_SplashViewModel.isLoading',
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
    name: '_SplashViewModel.errorMessage',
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

  late final _$isAuthenticatedAtom = Atom(
    name: '_SplashViewModel.isAuthenticated',
    context: context,
  );

  @override
  bool get isAuthenticated {
    _$isAuthenticatedAtom.reportRead();
    return super.isAuthenticated;
  }

  @override
  set isAuthenticated(bool value) {
    _$isAuthenticatedAtom.reportWrite(value, super.isAuthenticated, () {
      super.isAuthenticated = value;
    });
  }

  late final _$hasCompletedOnboardingAtom = Atom(
    name: '_SplashViewModel.hasCompletedOnboarding',
    context: context,
  );

  @override
  bool get hasCompletedOnboarding {
    _$hasCompletedOnboardingAtom.reportRead();
    return super.hasCompletedOnboarding;
  }

  @override
  set hasCompletedOnboarding(bool value) {
    _$hasCompletedOnboardingAtom.reportWrite(
      value,
      super.hasCompletedOnboarding,
      () {
        super.hasCompletedOnboarding = value;
      },
    );
  }

  late final _$destinationAtom = Atom(
    name: '_SplashViewModel.destination',
    context: context,
  );

  @override
  SplashDestination? get destination {
    _$destinationAtom.reportRead();
    return super.destination;
  }

  @override
  set destination(SplashDestination? value) {
    _$destinationAtom.reportWrite(value, super.destination, () {
      super.destination = value;
    });
  }

  late final _$initializeAsyncAction = AsyncAction(
    '_SplashViewModel.initialize',
    context: context,
  );

  @override
  Future<void> initialize() {
    return _$initializeAsyncAction.run(() => super.initialize());
  }

  late final _$userInitAsyncAction = AsyncAction(
    '_SplashViewModel.userInit',
    context: context,
  );

  @override
  Future<void> userInit() {
    return _$userInitAsyncAction.run(() => super.userInit());
  }

  @override
  String toString() {
    return '''
isLoading: ${isLoading},
errorMessage: ${errorMessage},
isAuthenticated: ${isAuthenticated},
hasCompletedOnboarding: ${hasCompletedOnboarding},
destination: ${destination},
hasError: ${hasError}
    ''';
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_viewmodel.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$ProfileViewModel on _ProfileViewModel, Store {
  Computed<bool>? _$hasErrorComputed;

  @override
  bool get hasError => (_$hasErrorComputed ??= Computed<bool>(
    () => super.hasError,
    name: '_ProfileViewModel.hasError',
  )).value;

  late final _$isLoadingAtom = Atom(
    name: '_ProfileViewModel.isLoading',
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
    name: '_ProfileViewModel.errorMessage',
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

  late final _$displayNameAtom = Atom(
    name: '_ProfileViewModel.displayName',
    context: context,
  );

  @override
  String get displayName {
    _$displayNameAtom.reportRead();
    return super.displayName;
  }

  @override
  set displayName(String value) {
    _$displayNameAtom.reportWrite(value, super.displayName, () {
      super.displayName = value;
    });
  }

  late final _$initializeAsyncAction = AsyncAction(
    '_ProfileViewModel.initialize',
    context: context,
  );

  @override
  Future<void> initialize() {
    return _$initializeAsyncAction.run(() => super.initialize());
  }

  late final _$logoutAsyncAction = AsyncAction(
    '_ProfileViewModel.logout',
    context: context,
  );

  @override
  Future<bool> logout() {
    return _$logoutAsyncAction.run(() => super.logout());
  }

  late final _$_ProfileViewModelActionController = ActionController(
    name: '_ProfileViewModel',
    context: context,
  );

  @override
  void changeAvatar() {
    final _$actionInfo = _$_ProfileViewModelActionController.startAction(
      name: '_ProfileViewModel.changeAvatar',
    );
    try {
      return super.changeAvatar();
    } finally {
      _$_ProfileViewModelActionController.endAction(_$actionInfo);
    }
  }

  @override
  void openSettings() {
    final _$actionInfo = _$_ProfileViewModelActionController.startAction(
      name: '_ProfileViewModel.openSettings',
    );
    try {
      return super.openSettings();
    } finally {
      _$_ProfileViewModelActionController.endAction(_$actionInfo);
    }
  }

  @override
  void buyCredits() {
    final _$actionInfo = _$_ProfileViewModelActionController.startAction(
      name: '_ProfileViewModel.buyCredits',
    );
    try {
      return super.buyCredits();
    } finally {
      _$_ProfileViewModelActionController.endAction(_$actionInfo);
    }
  }

  @override
  void openPromo() {
    final _$actionInfo = _$_ProfileViewModelActionController.startAction(
      name: '_ProfileViewModel.openPromo',
    );
    try {
      return super.openPromo();
    } finally {
      _$_ProfileViewModelActionController.endAction(_$actionInfo);
    }
  }

  @override
  void openGuide() {
    final _$actionInfo = _$_ProfileViewModelActionController.startAction(
      name: '_ProfileViewModel.openGuide',
    );
    try {
      return super.openGuide();
    } finally {
      _$_ProfileViewModelActionController.endAction(_$actionInfo);
    }
  }

  @override
  void openSupport() {
    final _$actionInfo = _$_ProfileViewModelActionController.startAction(
      name: '_ProfileViewModel.openSupport',
    );
    try {
      return super.openSupport();
    } finally {
      _$_ProfileViewModelActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
isLoading: ${isLoading},
errorMessage: ${errorMessage},
displayName: ${displayName},
hasError: ${hasError}
    ''';
  }
}

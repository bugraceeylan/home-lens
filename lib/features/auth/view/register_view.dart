import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:home_lens/core/di/injection.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/router/app_router.gr.dart';
import 'package:home_lens/features/auth/viewmodels/auth_viewmodel.dart';
import 'package:home_lens/features/auth/widgets/auth_options_body.dart';

@RoutePage()
class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  late final AuthViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = getIt<AuthViewModel>();
  }

  Future<void> _onProvider() async {
    final didContinue = await _viewModel.continueWithoutPassword();
    if (!didContinue || !mounted) return;
    await context.router.replaceAll([const MainRoute()]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Observer(
          builder: (_) => AuthOptionsBody(
            titleKey: LocaleKeys.authRegisterTitle,
            isLoading: _viewModel.isLoading,
            errorMessage: _viewModel.errorMessage,
            onGoogle: () => unawaited(_onProvider()),
            onApple: () => unawaited(_onProvider()),
            onGuest: () => unawaited(_onProvider()),
          ),
        ),
      ),
    );
  }
}

import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:home_lens/core/di/injection.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/router/app_router.gr.dart';
import 'package:home_lens/features/splash/viewmodels/splash_destination.dart';
import 'package:home_lens/features/splash/viewmodels/splash_viewmodel.dart';
import 'package:home_lens/features/splash/widgets/splash_logo.dart';
import 'package:home_lens/features/splash/widgets/splash_status.dart';

@RoutePage()
class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  late final SplashViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = getIt<SplashViewModel>();
    unawaited(_bootstrap());
  }

  Future<void> _bootstrap() async {
    await _viewModel.initialize();
    if (!mounted) return;
    final destination = _viewModel.destination;
    if (destination == null) return;
    await context.router.replaceAll([_routeFor(destination)]);
  }

  PageRouteInfo<void> _routeFor(SplashDestination destination) {
    return switch (destination) {
      SplashDestination.onboarding => const OnboardingRoute(),
      SplashDestination.auth => const AuthRoute(),
      SplashDestination.main => const MainRoute(),
    };
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: Center(
          child: Observer(
            builder: (_) => Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SplashLogo(),
                const SizedBox(height: 24),
                Text(
                  LocaleKeys.appName.tr(),
                  style: textTheme.headlineSmall?.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 32),
                SplashStatus(
                  isLoading: _viewModel.isLoading,
                  errorMessage: _viewModel.errorMessage,
                  onRetry: () => unawaited(_bootstrap()),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:home_lens/core/di/injection.dart';
import 'package:home_lens/core/extensions/app_padding_ext.dart';
import 'package:home_lens/core/router/app_router.gr.dart';
import 'package:home_lens/features/onboarding/viewmodels/onboarding_viewmodel.dart';
import 'package:home_lens/features/onboarding/widgets/onboarding_actions.dart';
import 'package:home_lens/features/onboarding/widgets/onboarding_page_content.dart';
import 'package:home_lens/features/onboarding/widgets/onboarding_page_indicator.dart';
import 'package:home_lens/features/onboarding/widgets/onboarding_skip_button.dart';

@RoutePage()
class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  late final OnboardingViewModel _viewModel;
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _viewModel = getIt<OnboardingViewModel>();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    final didComplete = await _viewModel.complete();
    if (!didComplete || !mounted) return;
    await context.router.replaceAll([const AuthRoute()]);
  }

  Future<void> _onNext() async {
    if (_viewModel.isLastPage) {
      await _finish();
      return;
    }
    await _pageController.nextPage(
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            OnboardingSkipButton(onSkip: () => unawaited(_finish())),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _viewModel.pages.length,
                onPageChanged: (index) => _viewModel.currentIndex = index,
                itemBuilder: (context, index) {
                  return OnboardingPageContent(page: _viewModel.pages[index]);
                },
              ),
            ),
            Observer(
              builder: (_) => Column(
                children: [
                  OnboardingPageIndicator(
                    count: _viewModel.pages.length,
                    currentIndex: _viewModel.currentIndex,
                  ),
                  const SizedBox(height: 24),
                  OnboardingActions(
                    isLastPage: _viewModel.isLastPage,
                    onNext: () => unawaited(_onNext()),
                  ),
                ],
              ),
            ),
          ],
        ).symmetric(h: 24, v: 8),
      ),
    );
  }
}

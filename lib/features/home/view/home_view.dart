import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:home_lens/core/di/injection.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/features/home/viewmodels/home_viewmodel.dart';
import 'package:home_lens/features/home/widgets/home_greeting_card.dart';

@RoutePage()
class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  late final HomeViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = getIt<HomeViewModel>();
    unawaited(_viewModel.initialize());
  }

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) {
        if (_viewModel.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (_viewModel.hasError) {
          return Center(child: Text(_viewModel.errorMessage?.tr() ?? ''));
        }
        return Center(
          child: HomeGreetingCard(
            title: LocaleKeys.appName.tr(),
            subtitle: _viewModel.subtitleKey.tr(),
          ),
        );
      },
    );
  }
}

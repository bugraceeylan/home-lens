import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:home_lens/core/di/injection.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/router/app_router.gr.dart';
import 'package:home_lens/features/profile/viewmodels/profile_viewmodel.dart';
import 'package:home_lens/features/profile/widgets/profile_header.dart';
import 'package:home_lens/features/profile/widgets/profile_logout_button.dart';

@RoutePage()
class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  late final ProfileViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = getIt<ProfileViewModel>();
    unawaited(_viewModel.initialize());
  }

  Future<void> _onLogout() async {
    final didLogout = await _viewModel.logout();
    if (!didLogout || !mounted) return;
    await context.router.replaceAll([const AuthRoute()]);
  }

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) {
        if (_viewModel.isLoading && _viewModel.displayName.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        if (_viewModel.hasError) {
          return Center(child: Text(_viewModel.errorMessage?.tr() ?? ''));
        }
        final displayName = _viewModel.displayName.isEmpty
            ? LocaleKeys.profileGuestName.tr()
            : _viewModel.displayName;
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ProfileHeader(displayName: displayName),
            const SizedBox(height: 24),
            ProfileLogoutButton(
              isLoading: _viewModel.isLoading,
              onLogout: _onLogout,
            ),
          ],
        );
      },
    );
  }
}

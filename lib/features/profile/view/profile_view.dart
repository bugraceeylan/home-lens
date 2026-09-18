import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:home_lens/core/di/injection.dart';
import 'package:home_lens/core/l10n/locale_keys.dart';
import 'package:home_lens/core/router/app_router.gr.dart';
import 'package:home_lens/features/main/widgets/main_bottom_nav.dart';
import 'package:home_lens/features/main/widgets/main_header.dart';
import 'package:home_lens/features/profile/viewmodels/profile_viewmodel.dart';
import 'package:home_lens/features/profile/widgets/profile_credits_card.dart';
import 'package:home_lens/features/profile/widgets/profile_header.dart';
import 'package:home_lens/features/profile/widgets/profile_logout_button.dart';
import 'package:home_lens/features/profile/widgets/profile_menu_section.dart';
import 'package:home_lens/features/profile/widgets/profile_stats.dart';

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
    if (!didLogout || !mounted) {
      return;
    }
    await context.router.replaceAll([const AuthRoute()]);
  }

  void _openHistory() {
    AutoTabsRouter.of(context).setActiveIndex(2);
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
        return ListView(
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          padding: EdgeInsets.fromLTRB(
            20,
            MainHeader.contentTopInset(context) + 8,
            20,
            MainBottomNav.contentBottomInset(context),
          ),
          children: [
            ProfileHeader(
              displayName: displayName,
              username: _viewModel.username,
              email: _viewModel.email,
              planBadgeKey: _viewModel.planBadgeKey,
              avatarAsset: _viewModel.avatarAsset,
              onChangeAvatar: _viewModel.changeAvatar,
              onSettings: _viewModel.openSettings,
            ),
            const SizedBox(height: 12),
            ProfileCreditsCard(
              creditsRemaining: _viewModel.creditsRemaining,
              onBuyCredits: _viewModel.buyCredits,
            ),
            const SizedBox(height: 12),
            ProfileStats(
              analyzedCount: _viewModel.analyzedCount,
              savedCount: _viewModel.savedCount,
              pdfCount: _viewModel.pdfCount,
            ),
            const SizedBox(height: 24),
            ProfileMenuSection(
              titleKey: LocaleKeys.profileSectionProperty,
              items: [
                ProfileMenuItemData(
                  icon: Icons.analytics_outlined,
                  titleKey: LocaleKeys.profileHistoryTitle,
                  subtitleKey: LocaleKeys.profileHistorySubtitle,
                  onTap: _openHistory,
                ),
              ],
            ),
            const SizedBox(height: 16),
            ProfileMenuSection(
              titleKey: LocaleKeys.profileSectionRewards,
              items: [
                ProfileMenuItemData(
                  icon: Icons.confirmation_number_outlined,
                  titleKey: LocaleKeys.profilePromoTitle,
                  subtitleKey: LocaleKeys.profilePromoSubtitle,
                  onTap: _viewModel.openPromo,
                ),
              ],
            ),
            const SizedBox(height: 16),
            ProfileMenuSection(
              titleKey: LocaleKeys.profileSectionSupport,
              items: [
                ProfileMenuItemData(
                  icon: Icons.menu_book_outlined,
                  titleKey: LocaleKeys.profileGuideTitle,
                  subtitleKey: LocaleKeys.profileGuideSubtitle,
                  onTap: _viewModel.openGuide,
                ),
                ProfileMenuItemData(
                  icon: Icons.support_agent_outlined,
                  titleKey: LocaleKeys.profileSupportTitle,
                  subtitleKey: LocaleKeys.profileSupportSubtitle,
                  onTap: _viewModel.openSupport,
                  accentIcon: false,
                ),
                ProfileMenuItemData(
                  icon: Icons.tune,
                  titleKey: LocaleKeys.profileAppSettingsTitle,
                  subtitleKey: LocaleKeys.profileAppSettingsSubtitle,
                  onTap: _viewModel.openSettings,
                  accentIcon: false,
                ),
              ],
            ),
            const SizedBox(height: 24),
            ProfileLogoutButton(
              isLoading: _viewModel.isLoading,
              onLogout: _onLogout,
            ),
            const SizedBox(height: 12),
            const ProfileVersionFooter(),
          ],
        );
      },
    );
  }
}

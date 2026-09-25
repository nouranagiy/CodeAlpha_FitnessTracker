import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/constants/app_constants.dart';
import '../core/router/app_router.dart';
import '../features/auth/data/auth_service.dart';
import '../features/profile/data/profile_provider.dart';
import '../generated/l10n/app_localizations.dart';
import 'navigation/drawer_nav_item.dart';
import 'navigation/drawer_profile_header.dart';

enum AppSection { home, activityHistory, weeklyProgress, settings }

class AppDrawer extends StatelessWidget {
  final AppSection currentSection;
  final VoidCallback onChanged;

  const AppDrawer({
    super.key,
    required this.currentSection,
    required this.onChanged,
  });

  static const _routes = {
    AppSection.home: AppRouter.home,
    AppSection.activityHistory: AppRouter.activityHistory,
    AppSection.weeklyProgress: AppRouter.weeklyProgress,
    AppSection.settings: AppRouter.settingsPage,
  };

  void _go(BuildContext context, AppSection section) {
    Navigator.of(context).pop();
    if (section == currentSection) return;
    onChanged();
    Navigator.of(context).pushNamed(_routes[section]!);
  }

  Future<void> _signOut(BuildContext context) async {
    await AuthService().signOut();
    if (!context.mounted) return;
    context.read<ProfileProvider>().clearProfile();
    if (!context.mounted) return;
    Navigator.of(
      context,
    ).pushNamedAndRemoveUntil(AppRouter.login, (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final profile = context.watch<ProfileProvider>();

    return Drawer(
      backgroundColor: theme.colorScheme.surfaceContainerLow,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DrawerProfileHeader(
              name: profile.displayName,
              email: profile.user?.email ?? '',
              fallbackLabel: l10n.profile,
            ),
            const SizedBox(height: AppSpacing.md),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.screenPadding,
              ),
              child: Text(
                l10n.home.toUpperCase(),
                style: theme.textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.8,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            DrawerNavItem(
              icon: Icons.dashboard_rounded,
              label: l10n.home,
              selected: currentSection == AppSection.home,
              onTap: () => _go(context, AppSection.home),
            ),
            DrawerNavItem(
              icon: Icons.history_rounded,
              label: l10n.activityHistory,
              selected: currentSection == AppSection.activityHistory,
              onTap: () => _go(context, AppSection.activityHistory),
            ),
            DrawerNavItem(
              icon: Icons.insights_rounded,
              label: l10n.weeklyProgress,
              selected: currentSection == AppSection.weeklyProgress,
              onTap: () => _go(context, AppSection.weeklyProgress),
            ),
            DrawerNavItem(
              icon: Icons.settings_outlined,
              label: l10n.settings,
              selected: currentSection == AppSection.settings,
              onTap: () => _go(context, AppSection.settings),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Divider(color: theme.colorScheme.outlineVariant),
            ),
            const SizedBox(height: AppSpacing.sm),
            DrawerNavItem(
              icon: Icons.logout_rounded,
              label: l10n.signOut,
              selected: false,
              destructive: true,
              onTap: () => _signOut(context),
            ),
            const SizedBox(height: AppSpacing.lg),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../../../generated/l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/localization/locale_provider.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/theme_mode_manager.dart';
import '../../profile/data/profile_provider.dart';
import '../../../widgets/app_drawer.dart';
import '../../../widgets/language_switcher.dart';
import '../../../widgets/navigation/app_page_scaffold.dart';
import '../../../widgets/theme_switcher.dart';
import '../../../widgets/confirmation_dialog.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final localeProvider = context.watch<LocaleProvider>();
    final profileProvider = context.watch<ProfileProvider>();
    final themeManager = context.watch<ThemeModeManager>();

    return AppPageScaffold(
      section: AppSection.settings,
      title: l10n.settings,
      onSectionChanged: () {},
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        children: [
          if (profileProvider.user != null) ...[
            _ProfileCard(
              name: profileProvider.displayName,
              email: profileProvider.user!.email,
            ),
            const SizedBox(height: AppSpacing.sectionGap),
          ],
          _SettingsSection(
            title: l10n.language,
            child: LanguageSwitcher(
              currentLocale: localeProvider.locale,
              onChanged: localeProvider.setLocale,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          _SettingsSection(
            title: l10n.theme,
            child: ThemeSwitcher(
              currentMode: themeManager.mode,
              onChanged: themeManager.setMode,
            ),
          ),
          const SizedBox(height: AppSpacing.sectionGap),
          OutlinedButton.icon(
            onPressed: () => _signOut(context, profileProvider),
            icon: const Icon(Icons.logout_rounded, size: AppIconSize.sm),
            label: Text(l10n.signOut),
            style: OutlinedButton.styleFrom(
              foregroundColor: theme.colorScheme.error,
              side: BorderSide(
                color: theme.colorScheme.error.withValues(alpha: 0.4),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _signOut(
    BuildContext context,
    ProfileProvider profileProvider,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await ConfirmationDialog.show(
      context: context,
      title: l10n.signOut,
      content: l10n.signOutConfirm,
      confirmLabel: l10n.confirm,
      cancelLabel: l10n.cancel,
      onConfirm: () {},
      isDestructive: true,
    );
    if (confirmed != true || !context.mounted) return;

    profileProvider.clearProfile();
    await FirebaseAuth.instance.signOut();
    if (!context.mounted) return;
    Navigator.of(
      context,
    ).pushNamedAndRemoveUntil(AppRouter.login, (_) => false);
  }
}

class _ProfileCard extends StatelessWidget {
  final String name;
  final String email;

  const _ProfileCard({required this.name, required this.email});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final initial = name.isNotEmpty ? name.characters.first.toUpperCase() : '?';

    return Container(
      padding: const EdgeInsets.all(AppSpacing.cardPadding),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: colorScheme.outlineVariant),
        boxShadow: AppShadows.forSurface(theme.brightness),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [colorScheme.primary, colorScheme.tertiary],
              ),
              borderRadius: BorderRadius.circular(AppRadius.lg),
            ),
            child: Text(
              initial,
              style: theme.textTheme.titleLarge?.copyWith(
                color: colorScheme.onPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  name.isNotEmpty ? name : 'FitTrack',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: AppSpacing.xxs),
                Text(
                  email,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingsSection extends StatelessWidget {
  final String title;
  final Widget child;

  const _SettingsSection({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: theme.textTheme.titleMedium),
        const SizedBox(height: AppSpacing.sm),
        Container(
          padding: const EdgeInsets.all(AppSpacing.sm),
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(color: theme.colorScheme.outlineVariant),
          ),
          child: child,
        ),
      ],
    );
  }
}

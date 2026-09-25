import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';
import '../core/theme/app_theme.dart';
import '../generated/l10n/app_localizations.dart';

class ThemeSwitcher extends StatelessWidget {
  final ThemeMode currentMode;
  final ValueChanged<ThemeMode> onChanged;

  const ThemeSwitcher({
    super.key,
    required this.currentMode,
    required this.onChanged,
  });

  void _select(ThemeMode mode) {
    AppTheme.saveThemeMode(mode);
    onChanged(mode);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      children: [
        _ModeOption(
          icon: Icons.light_mode_rounded,
          label: l10n.lightMode,
          selected: currentMode == ThemeMode.light,
          onTap: () => _select(ThemeMode.light),
        ),
        const SizedBox(height: AppSpacing.sm),
        _ModeOption(
          icon: Icons.dark_mode_rounded,
          label: l10n.darkMode,
          selected: currentMode == ThemeMode.dark,
          onTap: () => _select(ThemeMode.dark),
        ),
        const SizedBox(height: AppSpacing.sm),
        _ModeOption(
          icon: Icons.brightness_auto_rounded,
          label: l10n.systemDefault,
          selected: currentMode == ThemeMode.system,
          onTap: () => _select(ThemeMode.system),
        ),
      ],
    );
  }
}

class _ModeOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _ModeOption({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final foreground = selected
        ? colorScheme.primary
        : colorScheme.onSurfaceVariant;

    return Material(
      color: selected
          ? colorScheme.primary.withValues(alpha: 0.10)
          : colorScheme.surfaceContainerLowest,
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.md,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(
              color: selected ? colorScheme.primary : colorScheme.outline,
            ),
          ),
          child: Row(
            children: [
              Icon(icon, size: AppIconSize.sm, color: foreground),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  label,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: selected
                        ? colorScheme.primary
                        : colorScheme.onSurface,
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                  ),
                ),
              ),
              if (selected)
                Icon(
                  Icons.check_circle_rounded,
                  size: AppIconSize.sm,
                  color: colorScheme.primary,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';

enum StatusTone { neutral, primary, success, warning, error }

class StatusBadge extends StatelessWidget {
  final String label;
  final StatusTone tone;
  final IconData? icon;
  final bool showDot;

  const StatusBadge({
    super.key,
    required this.label,
    this.tone = StatusTone.neutral,
    this.icon,
    this.showDot = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final (Color foreground, Color background) = switch (tone) {
      StatusTone.primary => (
        isDark ? AppColors.coral200 : AppColors.coral600,
        isDark ? AppColors.coral500.withValues(alpha: 0.22) : AppColors.coral50,
      ),
      StatusTone.success => (
        isDark ? AppColors.success300 : AppColors.success600,
        isDark
            ? AppColors.success600.withValues(alpha: 0.20)
            : AppColors.success100,
      ),
      StatusTone.warning => (
        isDark ? AppColors.amber300 : AppColors.amber600,
        isDark
            ? AppColors.amber500.withValues(alpha: 0.20)
            : AppColors.amber100,
      ),
      StatusTone.error => (
        isDark ? AppColors.red400 : AppColors.red600,
        isDark ? AppColors.red600.withValues(alpha: 0.22) : AppColors.red100,
      ),
      StatusTone.neutral => (
        theme.colorScheme.onSurfaceVariant,
        theme.colorScheme.surfaceContainerHighest,
      ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showDot) ...[
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: foreground,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
          ] else if (icon != null) ...[
            Icon(icon, size: AppIconSize.xs, color: foreground),
            const SizedBox(width: AppSpacing.xs),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.labelSmall?.copyWith(
                color: foreground,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

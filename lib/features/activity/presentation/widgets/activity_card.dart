import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/exercise_types.dart';
import '../../../../generated/l10n/app_localizations.dart';
import '../../../../models/fitness_entry.dart';

class ActivityCard extends StatelessWidget {
  final FitnessEntry entry;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const ActivityCard({
    super.key,
    required this.entry,
    required this.onEdit,
    required this.onDelete,
  });

  static String formatDate(DateTime date) =>
      '${date.day.toString().padLeft(2, '0')}/'
      '${date.month.toString().padLeft(2, '0')}/${date.year}';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.cardPadding),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: theme.colorScheme.outlineVariant),
        boxShadow: AppShadows.forSurface(theme.brightness),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Icon(
                  ExerciseTypes.icon(entry.exerciseType),
                  color: theme.colorScheme.primary,
                  size: AppIconSize.lg,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      ExerciseTypes.label(entry.exerciseType, l10n),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: AppSpacing.xxs),
                    Text(
                      formatDate(entry.date),
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: onEdit,
                tooltip: l10n.edit,
                icon: const Icon(Icons.edit_outlined, size: AppIconSize.sm),
              ),
              IconButton(
                onPressed: onDelete,
                tooltip: l10n.delete,
                icon: Icon(
                  Icons.delete_outline_rounded,
                  size: AppIconSize.sm,
                  color: theme.colorScheme.error,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Divider(color: theme.colorScheme.outlineVariant),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(
                child: _Metric(
                  icon: Icons.timer_outlined,
                  value: '${entry.duration}',
                  unit: l10n.min,
                  label: l10n.duration,
                ),
              ),
              Expanded(
                child: _Metric(
                  icon: Icons.local_fire_department_rounded,
                  value: '${entry.calories}',
                  unit: l10n.kcal,
                  label: l10n.calories,
                ),
              ),
              Expanded(
                child: _Metric(
                  icon: Icons.directions_walk_rounded,
                  value: '${entry.steps}',
                  unit: '',
                  label: l10n.stepsLabel,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  final IconData icon;
  final String value;
  final String unit;
  final String label;

  const _Metric({
    required this.icon,
    required this.value,
    required this.unit,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final display = unit.isEmpty ? value : '$value $unit';

    return Column(
      children: [
        Icon(icon, size: AppIconSize.sm, color: theme.colorScheme.primary),
        const SizedBox(height: AppSpacing.xs),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(display, maxLines: 1, style: theme.textTheme.titleSmall),
        ),
        const SizedBox(height: AppSpacing.xxs),
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.bodySmall,
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';

class DayProgressCard extends StatelessWidget {
  final DateTime day;
  final String dayName;
  final String dateLabel;
  final bool isToday;
  final int steps;
  final int calories;
  final int duration;
  final String stepsUnit;
  final String calorieUnit;
  final String durationUnit;

  const DayProgressCard({
    super.key,
    required this.day,
    required this.dayName,
    required this.dateLabel,
    required this.isToday,
    required this.steps,
    required this.calories,
    required this.duration,
    required this.stepsUnit,
    required this.calorieUnit,
    required this.durationUnit,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isToday
                  ? scheme.primary.withValues(alpha: 0.12)
                  : scheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Text(
              dayName,
              style: theme.textTheme.labelLarge?.copyWith(
                color: isToday ? scheme.primary : scheme.onSurfaceVariant,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  dateLabel,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: AppSpacing.xxs),
                Text(
                  '$steps $stepsUnit • $calories $calorieUnit • '
                  '$duration $durationUnit',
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

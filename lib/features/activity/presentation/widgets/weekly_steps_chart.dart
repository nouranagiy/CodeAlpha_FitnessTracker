import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';

class WeeklyStepsChart extends StatelessWidget {
  final List<DateTime> days;
  final List<int> values;
  final String Function(DateTime) dayLabel;

  const WeeklyStepsChart({
    super.key,
    required this.days,
    required this.values,
    required this.dayLabel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final maxValue = values.fold<int>(1000, (max, v) => v > max ? v : max);

    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.xxl,
        AppSpacing.lg,
        AppSpacing.lg,
      ),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: scheme.outlineVariant),
        boxShadow: AppShadows.forSurface(theme.brightness),
      ),
      child: SizedBox(
        height: 200,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: List.generate(days.length, (index) {
            final value = values[index];
            final height = value == 0 ? 8.0 : 140 * (value / maxValue);

            return Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text('$value', style: theme.textTheme.labelSmall),
                    const SizedBox(height: AppSpacing.xs),
                    Container(
                      height: height,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [scheme.primary, scheme.tertiary],
                        ),
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(AppRadius.sm),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      dayLabel(days[index]),
                      style: theme.textTheme.labelSmall,
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../generated/l10n/app_localizations.dart';
import '../../../../widgets/stat_card.dart';

class HomeStatGrid extends StatelessWidget {
  final int steps;
  final int stepGoal;
  final int calories;
  final int calorieGoal;
  final int workoutMinutes;
  final int workoutGoal;
  final int activityCount;

  const HomeStatGrid({
    super.key,
    required this.steps,
    required this.stepGoal,
    required this.calories,
    required this.calorieGoal,
    required this.workoutMinutes,
    required this.workoutGoal,
    required this.activityCount,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: StatCard(
                icon: Icons.directions_walk_rounded,
                title: l10n.steps,
                value: '$steps',
                subtitle: l10n.goal('$stepGoal'),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: StatCard(
                icon: Icons.local_fire_department_rounded,
                title: l10n.calories,
                value: '$calories',
                subtitle: l10n.goal('$calorieGoal ${l10n.kcal}'),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          children: [
            Expanded(
              child: StatCard(
                icon: Icons.timer_outlined,
                title: l10n.workout,
                value: '$workoutMinutes',
                subtitle: l10n.goal('$workoutGoal ${l10n.min}'),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: StatCard(
                icon: Icons.fitness_center_rounded,
                title: l10n.activities,
                value: '$activityCount',
                subtitle: l10n.todayLabel,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

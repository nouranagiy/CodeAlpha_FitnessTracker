import 'package:flutter/material.dart';

import '../../../core/constants/app_constants.dart';
import '../../../generated/l10n/app_localizations.dart';
import '../../../models/fitness_entry.dart';
import '../../../services/step_counter_service.dart';
import '../../../widgets/app_drawer.dart';
import '../../../widgets/loading_widget.dart';
import '../../../widgets/navigation/app_page_scaffold.dart';
import '../data/repositories/activity_repository.dart';
import 'widgets/day_progress_card.dart';
import 'widgets/weekly_steps_chart.dart';
import 'widgets/weekly_summary_card.dart';

class WeeklyProgressScreen extends StatefulWidget {
  const WeeklyProgressScreen({super.key});

  @override
  State<WeeklyProgressScreen> createState() => _WeeklyProgressScreenState();
}

class _WeeklyProgressScreenState extends State<WeeklyProgressScreen> {
  final ActivityRepository _repository = ActivityRepository();
  final StepCounterService _stepCounterService = StepCounterService();

  int _automaticSteps = 0;
  List<FitnessEntry> _entries = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadEntries();
    _stepCounterService.start(
      onStepsChanged: (steps) {
        if (!mounted) return;
        setState(() => _automaticSteps = steps);
      },
      onError: (error) => debugPrint('Step Counter Error: $error'),
    );
  }

  @override
  void dispose() {
    _stepCounterService.dispose();
    super.dispose();
  }

  Future<void> _loadEntries() async {
    try {
      final entries = await _repository.getActivities();
      if (!mounted) return;
      setState(() {
        _entries = entries;
        _isLoading = false;
      });
    } on ActivityStorageException {
      if (!mounted) return;
      setState(() => _isLoading = false);
    }
  }

  static DateTime _dateOnly(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  List<FitnessEntry> _entriesForDay(DateTime day) {
    final target = _dateOnly(day);
    return _entries.where((e) => _dateOnly(e.date) == target).toList();
  }

  int _stepsForDay(DateTime day) {
    final steps = _entriesForDay(day).fold(0, (sum, e) => sum + e.steps);
    final isToday = _dateOnly(day) == _dateOnly(DateTime.now());
    return isToday && _automaticSteps > 0 ? _automaticSteps : steps;
  }

  int _caloriesForDay(DateTime day) =>
      _entriesForDay(day).fold(0, (sum, e) => sum + e.calories);

  int _durationForDay(DateTime day) =>
      _entriesForDay(day).fold(0, (sum, e) => sum + e.duration);

  List<DateTime> get _lastSevenDays {
    final today = DateTime.now();
    return List.generate(
      7,
      (i) => DateTime(today.year, today.month, today.day - (6 - i)),
    );
  }

  static String _dayName(DateTime date, AppLocalizations l10n) {
    return switch (date.weekday) {
      DateTime.monday => l10n.mon,
      DateTime.tuesday => l10n.tue,
      DateTime.wednesday => l10n.wed,
      DateTime.thursday => l10n.thu,
      DateTime.friday => l10n.fri,
      DateTime.saturday => l10n.sat,
      _ => l10n.sun,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final days = _lastSevenDays;

    return AppPageScaffold(
      section: AppSection.weeklyProgress,
      title: l10n.weeklyProgress,
      onSectionChanged: _loadEntries,
      body: _isLoading
          ? const LoadingWidget()
          : ListView(
              padding: const EdgeInsets.all(AppSpacing.screenPadding),
              children: [
                Text(l10n.last7Days, style: theme.textTheme.headlineSmall),
                const SizedBox(height: AppSpacing.xs),
                Text(l10n.trackConsistent, style: theme.textTheme.bodyMedium),
                const SizedBox(height: AppSpacing.sectionGap),
                Row(
                  children: [
                    Expanded(
                      child: WeeklySummaryCard(
                        icon: Icons.directions_walk_rounded,
                        label: l10n.steps,
                        value: '${_sum(days, _stepsForDay)}',
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: WeeklySummaryCard(
                        icon: Icons.local_fire_department_rounded,
                        label: l10n.calories,
                        value: '${_sum(days, _caloriesForDay)}',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                WeeklySummaryCard(
                  icon: Icons.timer_outlined,
                  label: l10n.workoutTimeTitle,
                  value: '${_sum(days, _durationForDay)} ${l10n.min}',
                ),
                const SizedBox(height: AppSpacing.sectionGap),
                Text(l10n.dailySteps, style: theme.textTheme.titleLarge),
                const SizedBox(height: AppSpacing.lg),
                WeeklyStepsChart(
                  days: days,
                  values: days.map(_stepsForDay).toList(),
                  dayLabel: (day) => _dayName(day, l10n),
                ),
                const SizedBox(height: AppSpacing.sectionGap),
                Text(l10n.dailySummary, style: theme.textTheme.titleLarge),
                const SizedBox(height: AppSpacing.md),
                for (final day in days)
                  DayProgressCard(
                    day: day,
                    dayName: _dayName(day, l10n),
                    dateLabel: _dateOnly(day) == _dateOnly(DateTime.now())
                        ? l10n.today
                        : '${day.day}/${day.month}/${day.year}',
                    isToday: _dateOnly(day) == _dateOnly(DateTime.now()),
                    steps: _stepsForDay(day),
                    calories: _caloriesForDay(day),
                    duration: _durationForDay(day),
                    stepsUnit: l10n.steps.toLowerCase(),
                    calorieUnit: l10n.kcal,
                    durationUnit: l10n.min,
                  ),
              ],
            ),
    );
  }

  int _sum(List<DateTime> days, int Function(DateTime) value) =>
      days.fold(0, (total, day) => total + value(day));
}

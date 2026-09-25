import 'package:flutter/material.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/router/app_router.dart';
import '../../../core/utils/exercise_types.dart';
import '../../../features/activity/data/repositories/activity_repository.dart';
import '../../../generated/l10n/app_localizations.dart';
import '../../../models/fitness_entry.dart';
import '../../../services/activity_recognition_service.dart';
import '../../../services/step_counter_service.dart';
import '../../../widgets/app_button.dart';
import '../../../widgets/app_drawer.dart';
import '../../../widgets/loading_widget.dart';
import '../../../widgets/navigation/drawer_toggle_button.dart';
import '../../../widgets/progress_card.dart';
import '../../../widgets/section_header.dart';
import '../../../widgets/welcome_header.dart';
import 'widgets/activity_detection_card.dart';
import 'widgets/home_stat_grid.dart';
import 'widgets/step_counter_notice.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const stepGoal = 10000;
  static const calorieGoal = 500;
  static const workoutGoal = 60;

  final ActivityRepository _repository = ActivityRepository();
  final ActivityRecognitionService _activityService =
      ActivityRecognitionService();
  final StepCounterService _stepCounterService = StepCounterService();

  String _detectedActivity = 'Unknown';
  int _automaticSteps = 0;
  List<FitnessEntry> _entries = [];
  bool _isLoading = true;
  bool _stepCounterAvailable = true;

  @override
  void initState() {
    super.initState();
    _loadEntries();
    _startStepCounter();
    _activityService.start(
      onActivityChanged: (activity) {
        if (!mounted) return;
        setState(() => _detectedActivity = activity);
      },
    );
  }

  @override
  void dispose() {
    _activityService.dispose();
    _stepCounterService.dispose();
    super.dispose();
  }

  void _startStepCounter() {
    _stepCounterService.start(
      onStepsChanged: (steps) {
        if (!mounted) return;
        setState(() {
          _automaticSteps = steps;
          _stepCounterAvailable = true;
        });
      },
      onError: (error) {
        debugPrint('Step Counter Error: $error');
        if (mounted) setState(() => _stepCounterAvailable = false);
      },
    );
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

  Future<void> _openAddActivity() async {
    final added = await Navigator.of(context).pushNamed(AppRouter.addActivity);
    if (added == true) await _loadEntries();
  }

  List<FitnessEntry> get _todayEntries {
    final now = DateTime.now();
    return _entries
        .where(
          (entry) =>
              entry.date.year == now.year &&
              entry.date.month == now.month &&
              entry.date.day == now.day,
        )
        .toList();
  }

  int get _todaySteps => _automaticSteps > 0
      ? _automaticSteps
      : _todayEntries.fold(0, (sum, entry) => sum + entry.steps);

  int get _todayCalories =>
      _todayEntries.fold(0, (sum, entry) => sum + entry.calories);

  int get _todayWorkoutTime =>
      _todayEntries.fold(0, (sum, entry) => sum + entry.duration);

  String _localizeActivity(String activity, AppLocalizations l10n) {
    return switch (activity) {
      'Walking' => l10n.walking,
      'Running' => l10n.running,
      'Cycling' => l10n.cycling,
      'Still' => l10n.still,
      _ => l10n.other,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      drawer: AppDrawer(
        currentSection: AppSection.home,
        onChanged: _loadEntries,
      ),
      appBar: AppBar(
        leading: const DrawerToggleButton(),
        titleSpacing: 0,
        title: _BrandTitle(colorScheme: theme.colorScheme),
        actions: [
          IconButton(
            onPressed: _openAddActivity,
            tooltip: l10n.addActivity,
            icon: const Icon(Icons.add_rounded),
          ),
          const SizedBox(width: AppSpacing.sm),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddActivity,
        tooltip: l10n.addActivity,
        child: const Icon(Icons.add_rounded),
      ),
      body: _isLoading
          ? const LoadingWidget()
          : RefreshIndicator(
              onRefresh: _loadEntries,
              child: ListView(
                padding: const EdgeInsets.all(AppSpacing.screenPadding),
                children: [
                  const WelcomeHeader(),
                  const SizedBox(height: AppSpacing.sectionGap),
                  HomeStatGrid(
                    steps: _todaySteps,
                    stepGoal: stepGoal,
                    calories: _todayCalories,
                    calorieGoal: calorieGoal,
                    workoutMinutes: _todayWorkoutTime,
                    workoutGoal: workoutGoal,
                    activityCount: _todayEntries.length,
                  ),
                  const SizedBox(height: AppSpacing.sectionGap),
                  SectionHeader(title: l10n.dailyProgress),
                  const SizedBox(height: AppSpacing.lg),
                  ActivityDetectionCard(
                    icon: ExerciseTypes.icon(_detectedActivity),
                    title: l10n.activityDetection,
                    value: _detectedActivity == 'Unknown'
                        ? l10n.detectingActivity
                        : _localizeActivity(_detectedActivity, l10n),
                    caption: l10n.estimatedFromDevice,
                  ),
                  if (!_stepCounterAvailable) ...[
                    const SizedBox(height: AppSpacing.md),
                    const StepCounterNotice(),
                  ],
                  const SizedBox(height: AppSpacing.md),
                  ProgressCard(
                    icon: Icons.directions_walk_rounded,
                    title: l10n.stepsTitle,
                    current: _todaySteps,
                    goal: stepGoal,
                    unit: l10n.steps.toLowerCase(),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  ProgressCard(
                    icon: Icons.local_fire_department_rounded,
                    title: l10n.caloriesTitle,
                    current: _todayCalories,
                    goal: calorieGoal,
                    unit: l10n.kcal,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  ProgressCard(
                    icon: Icons.timer_outlined,
                    title: l10n.workoutTime,
                    current: _todayWorkoutTime,
                    goal: workoutGoal,
                    unit: l10n.min,
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                  AppButton(
                    label: l10n.addActivity,
                    onPressed: _openAddActivity,
                    icon: Icons.add_rounded,
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                ],
              ),
            ),
    );
  }
}

class _BrandTitle extends StatelessWidget {
  final ColorScheme colorScheme;

  const _BrandTitle({required this.colorScheme});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [colorScheme.primary, colorScheme.tertiary],
            ),
            borderRadius: BorderRadius.circular(AppRadius.sm),
          ),
          child: Icon(
            Icons.fitness_center_rounded,
            size: AppIconSize.sm,
            color: colorScheme.onPrimary,
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Flexible(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              AppLocalizations.of(context)!.appTitle,
              maxLines: 1,
              softWrap: false,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
        ),
      ],
    );
  }
}

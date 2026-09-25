import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/exercise_types.dart';
import '../../../../generated/l10n/app_localizations.dart';
import '../../../../models/fitness_entry.dart';
import '../../../../widgets/app_button.dart';
import '../../../../widgets/app_text_field.dart';

/// Shared add/edit form for a fitness activity. Owns field state and
/// validation; the parent handles persistence.
class ActivityForm extends StatefulWidget {
  final FitnessEntry? initial;
  final bool isSaving;
  final VoidCallback onSubmit;
  final VoidCallback onCancel;

  const ActivityForm({
    super.key,
    this.initial,
    required this.isSaving,
    required this.onSubmit,
    required this.onCancel,
  });

  @override
  State<ActivityForm> createState() => ActivityFormState();
}

class ActivityFormState extends State<ActivityForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _duration;
  late final TextEditingController _calories;
  late final TextEditingController _steps;
  late String _exercise;

  @override
  void initState() {
    super.initState();
    final entry = widget.initial;
    _exercise = entry?.exerciseType ?? ExerciseTypes.values.first;
    _duration = TextEditingController(text: '${entry?.duration ?? ''}');
    _calories = TextEditingController(text: '${entry?.calories ?? ''}');
    _steps = TextEditingController(text: '${entry?.steps ?? ''}');
  }

  @override
  void dispose() {
    _duration.dispose();
    _calories.dispose();
    _steps.dispose();
    super.dispose();
  }

  bool validate() => _formKey.currentState?.validate() ?? false;

  FitnessEntry buildEntry(String id, DateTime date) => FitnessEntry(
    id: id,
    exerciseType: _exercise,
    duration: int.parse(_duration.text.trim()),
    calories: int.parse(_calories.text.trim()),
    steps: int.parse(_steps.text.trim()),
    date: date,
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.initial == null ? l10n.logYourActivity : l10n.updateActivity,
            style: theme.textTheme.headlineSmall,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            widget.initial == null
                ? l10n.addWorkoutDetails
                : l10n.changeDetails,
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.xxl),
          if (widget.initial == null) ...[
            _AutomaticTrackingCard(enabled: true, onChanged: (_) {}),
            const SizedBox(height: AppSpacing.xxxl),
          ],
          _FieldLabel(l10n.exerciseType),
          const SizedBox(height: AppSpacing.md),
          DropdownButtonFormField<String>(
            initialValue: _exercise,
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.fitness_center, size: AppIconSize.sm),
            ),
            items: ExerciseTypes.values
                .map(
                  (value) => DropdownMenuItem(
                    value: value,
                    child: Text(ExerciseTypes.label(value, l10n)),
                  ),
                )
                .toList(),
            onChanged: (value) {
              if (value != null) setState(() => _exercise = value);
            },
          ),
          const SizedBox(height: AppSpacing.xl),
          _FieldLabel(l10n.workoutDuration),
          const SizedBox(height: AppSpacing.md),
          AppTextField(
            controller: _duration,
            hintText: l10n.durationHint,
            suffixText: l10n.min,
            prefixIcon: Icons.timer_outlined,
            keyboardType: TextInputType.number,
            validator: _validateNumber,
          ),
          const SizedBox(height: AppSpacing.xl),
          _FieldLabel(l10n.caloriesBurned),
          const SizedBox(height: AppSpacing.md),
          AppTextField(
            controller: _calories,
            hintText: l10n.caloriesHint,
            suffixText: l10n.kcal,
            prefixIcon: Icons.local_fire_department,
            keyboardType: TextInputType.number,
            validator: _validateNumber,
          ),
          const SizedBox(height: AppSpacing.xl),
          _FieldLabel(l10n.stepsLabel),
          const SizedBox(height: AppSpacing.md),
          AppTextField(
            controller: _steps,
            hintText: l10n.stepsHint,
            prefixIcon: Icons.directions_walk,
            keyboardType: TextInputType.number,
            validator: _validateNumber,
          ),
          const SizedBox(height: AppSpacing.xxxl),
          AppButton(
            label: widget.initial == null
                ? l10n.saveActivity
                : l10n.saveChanges,
            onPressed: widget.onSubmit,
            icon: widget.initial == null
                ? Icons.check_rounded
                : Icons.save_outlined,
            isLoading: widget.isSaving,
          ),
          const SizedBox(height: AppSpacing.md),
          AppButton(
            label: l10n.cancel,
            onPressed: widget.isSaving ? null : widget.onCancel,
            isOutlined: true,
          ),
        ],
      ),
    );
  }

  String? _validateNumber(String? value) {
    final l10n = AppLocalizations.of(context)!;
    if (value == null || value.trim().isEmpty) return l10n.errorFieldRequired;
    if (int.tryParse(value.trim()) == null) return l10n.errorInvalidNumber;
    return null;
  }
}

class _FieldLabel extends StatelessWidget {
  final String text;

  const _FieldLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(text, style: Theme.of(context).textTheme.titleMedium);
  }
}

class _AutomaticTrackingCard extends StatelessWidget {
  final bool enabled;
  final ValueChanged<bool> onChanged;

  const _AutomaticTrackingCard({
    required this.enabled,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Card(
      child: SwitchListTile(
        value: enabled,
        onChanged: onChanged,
        title: Text(
          l10n.automaticTracking,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(l10n.automaticTrackingDesc),
        secondary: const Icon(Icons.sensors_rounded),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
      ),
    );
  }
}

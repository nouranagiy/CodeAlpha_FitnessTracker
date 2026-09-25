import 'package:flutter/material.dart';

import '../../../core/constants/app_constants.dart';
import '../../../generated/l10n/app_localizations.dart';
import '../../../models/fitness_entry.dart';
import '../data/repositories/activity_repository.dart';
import 'widgets/activity_form.dart';

class EditActivityScreen extends StatefulWidget {
  final FitnessEntry entry;

  const EditActivityScreen({super.key, required this.entry});

  @override
  State<EditActivityScreen> createState() => _EditActivityScreenState();
}

class _EditActivityScreenState extends State<EditActivityScreen> {
  final _formKey = GlobalKey<ActivityFormState>();
  final ActivityRepository _repository = ActivityRepository();
  bool _isSaving = false;

  Future<void> _update() async {
    if (_isSaving || !(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _isSaving = true);
    final l10n = AppLocalizations.of(context)!;
    final updated = _formKey.currentState!.buildEntry(
      widget.entry.id,
      widget.entry.date,
    );

    try {
      await _repository.updateActivity(updated);
      if (!mounted) return;
      Navigator.of(context).pop(true);
    } on ActivityStorageException catch (e) {
      if (!mounted) return;
      setState(() => _isSaving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${l10n.saveActivityError}: ${e.message}')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.editActivity)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        child: ActivityForm(
          key: _formKey,
          initial: widget.entry,
          isSaving: _isSaving,
          onSubmit: _update,
          onCancel: () => Navigator.of(context).pop(),
        ),
      ),
    );
  }
}

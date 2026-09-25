import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../../../core/constants/app_constants.dart';
import '../../../generated/l10n/app_localizations.dart';
import '../data/repositories/activity_repository.dart';
import 'widgets/activity_form.dart';

class AddActivityScreen extends StatefulWidget {
  const AddActivityScreen({super.key});

  @override
  State<AddActivityScreen> createState() => _AddActivityScreenState();
}

class _AddActivityScreenState extends State<AddActivityScreen> {
  final _formKey = GlobalKey<ActivityFormState>();
  final ActivityRepository _repository = ActivityRepository();
  bool _isSaving = false;

  Future<void> _save() async {
    if (_isSaving || !(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _isSaving = true);
    final l10n = AppLocalizations.of(context)!;
    final entry = _formKey.currentState!.buildEntry(
      const Uuid().v4(),
      DateTime.now(),
    );

    try {
      await _repository.addActivity(entry);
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
      appBar: AppBar(title: Text(l10n.addActivityTitle)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        child: ActivityForm(
          key: _formKey,
          isSaving: _isSaving,
          onSubmit: _save,
          onCancel: () => Navigator.of(context).pop(),
        ),
      ),
    );
  }
}

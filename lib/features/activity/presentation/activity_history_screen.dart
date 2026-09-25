import 'package:flutter/material.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/router/app_router.dart';
import '../../../generated/l10n/app_localizations.dart';
import '../../../models/fitness_entry.dart';
import '../../../widgets/app_drawer.dart';
import '../../../widgets/confirmation_dialog.dart';
import '../../../widgets/empty_state_widget.dart';
import '../../../widgets/loading_widget.dart';
import '../../../widgets/navigation/app_page_scaffold.dart';
import '../data/repositories/activity_repository.dart';
import 'widgets/activity_card.dart';

class ActivityHistoryScreen extends StatefulWidget {
  const ActivityHistoryScreen({super.key});

  @override
  State<ActivityHistoryScreen> createState() => _ActivityHistoryScreenState();
}

class _ActivityHistoryScreenState extends State<ActivityHistoryScreen> {
  final ActivityRepository _repository = ActivityRepository();

  Future<void> _deleteActivity(FitnessEntry entry) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await ConfirmationDialog.show(
      context: context,
      title: l10n.deleteActivity,
      content: l10n.deleteActivityConfirm,
      confirmLabel: l10n.delete,
      cancelLabel: l10n.cancel,
      onConfirm: () {},
      isDestructive: true,
    );
    if (confirmed != true) return;

    try {
      await _repository.deleteActivity(entry.id);
    } on ActivityStorageException catch (e) {
      if (!mounted) return;
      _showError(l10n.saveActivityError, e.message);
    }
  }

  void _showError(String prefix, String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('$prefix: $message')));
  }

  Future<void> _openEditor(FitnessEntry entry) async {
    await Navigator.of(
      context,
    ).pushNamed(AppRouter.editActivity, arguments: entry);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return AppPageScaffold(
      section: AppSection.activityHistory,
      title: l10n.activityHistory,
      onSectionChanged: () {},
      body: StreamBuilder<List<FitnessEntry>>(
        stream: _repository.streamActivities(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingWidget();
          }

          if (snapshot.hasError) {
            final error = snapshot.error;
            return EmptyStateWidget(
              icon: Icons.cloud_off_rounded,
              title: l10n.activityHistory,
              description: error is ActivityStorageException
                  ? error.message
                  : l10n.errorGeneric,
              actionLabel: l10n.retry,
              actionIcon: Icons.refresh_rounded,
              onAction: () => setState(() {}),
            );
          }

          final entries = snapshot.data ?? const <FitnessEntry>[];
          if (entries.isEmpty) {
            return EmptyStateWidget(
              icon: Icons.history_rounded,
              title: l10n.noActivities,
              description: l10n.noActivitiesDesc,
              actionLabel: l10n.addActivity,
              onAction: () =>
                  Navigator.of(context).pushNamed(AppRouter.addActivity),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(AppSpacing.screenPadding),
            itemCount: entries.length,
            separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md),
            itemBuilder: (context, index) => ActivityCard(
              entry: entries[index],
              onEdit: () => _openEditor(entries[index]),
              onDelete: () => _deleteActivity(entries[index]),
            ),
          );
        },
      ),
    );
  }
}

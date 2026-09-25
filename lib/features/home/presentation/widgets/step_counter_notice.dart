import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../generated/l10n/app_localizations.dart';
import '../../../../widgets/status_badge.dart';

class StepCounterNotice extends StatelessWidget {
  const StepCounterNotice({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: StatusBadge(
          label: l10n.stepCounterUnavailable,
          tone: StatusTone.warning,
          icon: Icons.sensors_off_rounded,
        ),
      ),
    );
  }
}

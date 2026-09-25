import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../generated/l10n/app_localizations.dart';

class PasswordVisibilityToggle extends StatelessWidget {
  final bool obscured;
  final VoidCallback onPressed;

  const PasswordVisibilityToggle({
    super.key,
    required this.obscured,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return IconButton(
      onPressed: onPressed,
      tooltip: obscured ? l10n.showPassword : l10n.hidePassword,
      icon: Icon(
        obscured ? Icons.visibility_off_outlined : Icons.visibility_outlined,
        size: AppIconSize.sm,
      ),
    );
  }
}

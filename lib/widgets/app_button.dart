import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';

class AppButton extends StatefulWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isLoading;
  final bool isOutlined;
  final bool isExpanded;

  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.isLoading = false,
    this.isOutlined = false,
    this.isExpanded = true,
  });

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    final child = widget.isLoading
        ? SizedBox(
            width: AppIconSize.sm,
            height: AppIconSize.sm,
            child: CircularProgressIndicator(
              strokeWidth: 2.2,
              color: widget.isOutlined ? scheme.primary : scheme.onPrimary,
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.icon != null) ...[
                Icon(widget.icon, size: AppIconSize.sm),
                const SizedBox(width: AppSpacing.sm),
              ],
              Text(widget.label, maxLines: 1, overflow: TextOverflow.ellipsis),
            ],
          );

    final button = widget.isOutlined
        ? OutlinedButton(
            onPressed: widget.isLoading ? null : widget.onPressed,
            child: child,
          )
        : ElevatedButton(
            onPressed: widget.isLoading ? null : widget.onPressed,
            child: child,
          );

    final sized = widget.isExpanded
        ? SizedBox(width: double.infinity, height: 52, child: button)
        : button;

    if (widget.isLoading || widget.onPressed == null) return sized;

    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.97 : 1,
        duration: AppDurations.instant,
        child: sized,
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../constants/app_constants.dart';

abstract final class AppComponentThemes {
  static AppBarTheme appBar(ColorScheme scheme, TextTheme text) {
    return AppBarTheme(
      backgroundColor: scheme.surface,
      surfaceTintColor: Colors.transparent,
      foregroundColor: scheme.onSurface,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      toolbarHeight: 64,
      titleTextStyle: text.titleLarge,
      iconTheme: IconThemeData(
        color: scheme.onSurfaceVariant,
        size: AppIconSize.md,
      ),
      shape: Border(bottom: BorderSide(color: scheme.outlineVariant)),
    );
  }

  static CardThemeData card(ColorScheme scheme, bool isDark) {
    return CardThemeData(
      color: isDark ? AppColors.cardDark : AppColors.cardLight,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        side: BorderSide(color: scheme.outlineVariant),
      ),
    );
  }

  static DialogThemeData dialog(ColorScheme scheme, bool isDark) {
    return DialogThemeData(
      backgroundColor: isDark ? AppColors.cardDark : AppColors.cardLight,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
    );
  }

  static BottomSheetThemeData bottomSheet(ColorScheme scheme, bool isDark) {
    return BottomSheetThemeData(
      backgroundColor: isDark ? AppColors.cardDark : AppColors.cardLight,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      showDragHandle: true,
      dragHandleColor: scheme.outline,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.xxl),
        ),
      ),
    );
  }

  static SnackBarThemeData snackBar(ColorScheme scheme, TextTheme text) {
    final onDark = scheme.brightness == Brightness.dark;
    return SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: onDark ? AppColors.stone600 : AppColors.stone900,
      contentTextStyle: text.bodyMedium?.copyWith(
        color: onDark ? AppColors.stone50 : AppColors.white,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      insetPadding: const EdgeInsets.all(AppSpacing.lg),
      elevation: 0,
    );
  }

  static ButtonStyle filled(
    ColorScheme scheme,
    TextTheme text,
    Color background,
    Color foreground,
  ) {
    return FilledButton.styleFrom(
      backgroundColor: background,
      foregroundColor: foreground,
      elevation: 0,
      minimumSize: const Size(0, 52),
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      textStyle: text.labelLarge?.copyWith(
        fontWeight: FontWeight.w600,
        color: foreground,
      ),
    );
  }

  static ButtonStyle outlined(ColorScheme scheme, TextTheme text) {
    return OutlinedButton.styleFrom(
      foregroundColor: scheme.onSurface,
      minimumSize: const Size(0, 52),
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      side: BorderSide(color: scheme.outline),
      textStyle: text.labelLarge?.copyWith(
        fontWeight: FontWeight.w600,
        color: scheme.onSurface,
      ),
    );
  }

  static InputDecorationTheme input(ColorScheme scheme, bool isDark) {
    final border = BorderSide(color: scheme.outline);
    final errorBorder = BorderSide(color: scheme.error);
    final focused = BorderSide(color: scheme.primary, width: 1.6);
    final focusedError = BorderSide(color: scheme.error, width: 1.6);
    final radius = BorderRadius.circular(AppRadius.lg);

    return InputDecorationTheme(
      filled: true,
      fillColor: isDark
          ? scheme.surfaceContainerHigh
          : scheme.surfaceContainerLowest,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.lg,
      ),
      border: OutlineInputBorder(borderRadius: radius, borderSide: border),
      enabledBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: border,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: focused,
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: errorBorder,
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: focusedError,
      ),
      labelStyle: TextStyle(color: scheme.onSurfaceVariant),
      hintStyle: TextStyle(
        color: scheme.onSurfaceVariant.withValues(alpha: 0.7),
      ),
      errorStyle: TextStyle(color: scheme.error),
      prefixIconColor: scheme.onSurfaceVariant,
      suffixIconColor: scheme.onSurfaceVariant,
    );
  }

  static SwitchThemeData switchTheme(ColorScheme scheme) {
    return SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? scheme.onPrimary
            : scheme.onSurfaceVariant,
      ),
      trackColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? scheme.primary
            : scheme.surfaceContainerHighest,
      ),
      trackOutlineColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? Colors.transparent
            : scheme.outline,
      ),
    );
  }
}

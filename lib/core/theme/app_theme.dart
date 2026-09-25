import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/app_constants.dart';
import 'app_color_schemes.dart';
import 'app_component_themes.dart';

class AppTheme {
  AppTheme._();

  static const _prefKey = 'themeMode';

  static ThemeData get lightTheme =>
      _buildTheme(AppColorSchemes.light, Brightness.light);

  static ThemeData get darkTheme =>
      _buildTheme(AppColorSchemes.dark, Brightness.dark);

  static Future<ThemeMode> loadThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    return switch (prefs.getString(_prefKey)) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  static Future<void> saveThemeMode(ThemeMode mode) async {
    final prefs = await SharedPreferences.getInstance();
    final value = switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
    await prefs.setString(_prefKey, value);
  }

  static TextTheme _textTheme(ColorScheme scheme) {
    TextStyle style(
      double size,
      FontWeight weight, {
      double spacing = 0,
      double height = 1.45,
    }) {
      return TextStyle(
        fontSize: size,
        fontWeight: weight,
        color: scheme.onSurface,
        letterSpacing: spacing,
        height: height,
      );
    }

    final muted = style(
      AppFontSize.caption,
      FontWeight.w400,
    ).copyWith(color: scheme.onSurfaceVariant);

    return TextTheme(
      displaySmall: style(AppFontSize.display, FontWeight.w800, spacing: -0.8),
      headlineLarge: style(
        AppFontSize.headline,
        FontWeight.w800,
        spacing: -0.6,
      ),
      headlineMedium: style(AppFontSize.title, FontWeight.w700, spacing: -0.4),
      headlineSmall: style(AppFontSize.section, FontWeight.w700, spacing: -0.2),
      titleLarge: style(AppFontSize.section, FontWeight.w600, spacing: -0.2),
      titleMedium: style(AppFontSize.bodyLarge, FontWeight.w600, spacing: -0.1),
      titleSmall: style(AppFontSize.body, FontWeight.w600),
      bodyLarge: style(AppFontSize.bodyLarge, FontWeight.w400),
      bodyMedium: style(AppFontSize.body, FontWeight.w400),
      bodySmall: muted,
      labelLarge: style(AppFontSize.body, FontWeight.w600, spacing: 0.1),
      labelMedium: style(AppFontSize.caption, FontWeight.w600, spacing: 0.1),
      labelSmall: style(
        AppFontSize.micro,
        FontWeight.w500,
        spacing: 0.3,
      ).copyWith(color: scheme.onSurfaceVariant),
    );
  }

  static ThemeData _buildTheme(ColorScheme scheme, Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final text = _textTheme(scheme);
    final inputTheme = AppComponentThemes.input(scheme, isDark);

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      textTheme: text,
      fontFamily: AppFonts.latin,
      fontFamilyFallback: const [AppFonts.arabic],
      scaffoldBackgroundColor: scheme.surface,
      splashFactory: InkSparkle.splashFactory,
      appBarTheme: AppComponentThemes.appBar(scheme, text),
      cardTheme: AppComponentThemes.card(scheme, isDark),
      dialogTheme: AppComponentThemes.dialog(scheme, isDark),
      bottomSheetTheme: AppComponentThemes.bottomSheet(scheme, isDark),
      snackBarTheme: AppComponentThemes.snackBar(scheme, text),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: AppComponentThemes.filled(
          scheme,
          text,
          scheme.primary,
          scheme.onPrimary,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: AppComponentThemes.filled(
          scheme,
          text,
          scheme.primary,
          scheme.onPrimary,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: AppComponentThemes.outlined(scheme, text),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: scheme.primary,
          textStyle: text.labelLarge?.copyWith(fontWeight: FontWeight.w600),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: scheme.onSurfaceVariant,
          highlightColor: scheme.primary.withValues(alpha: 0.08),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: scheme.primary,
        foregroundColor: scheme.onPrimary,
        elevation: 0,
        focusElevation: 0,
        hoverElevation: 0,
        highlightElevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
      ),
      inputDecorationTheme: inputTheme,
      dropdownMenuTheme: DropdownMenuThemeData(
        inputDecorationTheme: inputTheme,
      ),
      dividerTheme: DividerThemeData(
        color: scheme.outlineVariant,
        thickness: 1,
        space: 1,
      ),
      listTileTheme: ListTileThemeData(
        iconColor: scheme.onSurfaceVariant,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: scheme.primary,
        linearTrackColor: scheme.surfaceContainerHighest,
        linearMinHeight: 8,
      ),
      switchTheme: AppComponentThemes.switchTheme(scheme),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeForwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
    );
  }
}

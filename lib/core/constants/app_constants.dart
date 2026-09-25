import 'package:flutter/material.dart';

/// Font families bundled under `assets/fonts/`, declared in `pubspec.yaml`.
class AppFonts {
  AppFonts._();

  static const String latin = 'Inter';
  static const String arabic = 'Cairo';
}

class AppColors {
  AppColors._();

  // Primary — coral
  static const Color coral600 = Color(0xFFC23B2C);
  static const Color coral500 = Color(0xFFE8503F);
  static const Color coral300 = Color(0xFFFF8A7A);
  static const Color coral200 = Color(0xFFFFB3A6);
  static const Color coral100 = Color(0xFFFFE1DC);
  static const Color coral50 = Color(0xFFFFF3F0);

  // Secondary — gold
  static const Color gold600 = Color(0xFFC4841D);
  static const Color gold300 = Color(0xFFF5C777);
  static const Color gold100 = Color(0xFFFCF0DA);

  // Tertiary — rose
  static const Color rose600 = Color(0xFFC23C71);
  static const Color rose500 = Color(0xFFD9538A);
  static const Color rose300 = Color(0xFFF19BC0);
  static const Color rose100 = Color(0xFFFCE4EE);

  // Semantic
  static const Color success600 = Color(0xFF0E9F6E);
  static const Color success300 = Color(0xFF34D399);
  static const Color success100 = Color(0xFFD1FAE5);
  static const Color amber600 = Color(0xFFB45309);
  static const Color amber500 = Color(0xFFD97706);
  static const Color amber300 = Color(0xFFF59E0B);
  static const Color amber100 = Color(0xFFFEF3C7);
  static const Color red700 = Color(0xFF8C1D18);
  static const Color red600 = Color(0xFFB3261E);
  static const Color red400 = Color(0xFFE5484D);
  static const Color red100 = Color(0xFFFEE4E2);

  // Warm neutrals
  static const Color stone950 = Color(0xFF0C0A09);
  static const Color stone900 = Color(0xFF1C1917);
  static const Color stone850 = Color(0xFF161311);
  static const Color stone800 = Color(0xFF211D1B);
  static const Color stone700 = Color(0xFF292524);
  static const Color stone600 = Color(0xFF44403C);
  static const Color stone300 = Color(0xFFA8A29E);
  static const Color stone200 = Color(0xFFE7E5E4);
  static const Color stone100 = Color(0xFFF5F5F4);
  static const Color stone50 = Color(0xFFFAFAF9);
  static const Color white = Color(0xFFFFFFFF);

  static const Color cardLight = white;
  static const Color cardDark = stone700;
}

class AppSpacing {
  AppSpacing._();

  static const double xxs = 2.0;
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 20.0;
  static const double xxl = 24.0;
  static const double xxxl = 32.0;
  static const double huge = 40.0;
  static const double giant = 56.0;

  static const double screenPadding = 20.0;
  static const double sectionGap = 24.0;
  static const double cardPadding = 18.0;
}

class AppRadius {
  AppRadius._();

  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 20.0;
  static const double xxl = 24.0;
  static const double full = 999.0;
}

class AppShadows {
  AppShadows._();

  static List<BoxShadow> forSurface(Brightness brightness) {
    return brightness == Brightness.light
        ? const [
            BoxShadow(
              color: Color(0x0A1C1310),
              blurRadius: 2,
              offset: Offset(0, 1),
            ),
            BoxShadow(
              color: Color(0x081C1310),
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ]
        : const [
            BoxShadow(
              color: Color(0x40000000),
              blurRadius: 2,
              offset: Offset(0, 1),
            ),
            BoxShadow(
              color: Color(0x26000000),
              blurRadius: 16,
              offset: Offset(0, 6),
            ),
          ];
  }

  static List<BoxShadow> forRaised(Brightness brightness) {
    return brightness == Brightness.light
        ? const [
            BoxShadow(
              color: Color(0x0F1C1310),
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
            BoxShadow(
              color: Color(0x0D1C1310),
              blurRadius: 20,
              offset: Offset(0, 8),
            ),
          ]
        : const [
            BoxShadow(
              color: Color(0x52000000),
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
            BoxShadow(
              color: Color(0x33000000),
              blurRadius: 24,
              offset: Offset(0, 10),
            ),
          ];
  }
}

class AppDurations {
  AppDurations._();

  static const Duration instant = Duration(milliseconds: 120);
  static const Duration fast = Duration(milliseconds: 180);
  static const Duration normal = Duration(milliseconds: 260);
  static const Duration slow = Duration(milliseconds: 420);
  static const Duration splash = Duration(milliseconds: 2200);
}

class AppFontSize {
  AppFontSize._();

  static const double display = 32.0;
  static const double headline = 28.0;
  static const double title = 22.0;
  static const double section = 18.0;
  static const double bodyLarge = 16.0;
  static const double body = 14.0;
  static const double caption = 12.0;
  static const double micro = 11.0;
}

class AppIconSize {
  AppIconSize._();

  static const double xs = 14.0;
  static const double sm = 18.0;
  static const double md = 22.0;
  static const double lg = 24.0;
  static const double xl = 28.0;
  static const double xxl = 40.0;
}

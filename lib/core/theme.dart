import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Design tokens for "Le Revenu" — inspired by financial press heritage
/// (paper, ink, gold) rather than a generic fintech dark/green theme.
class AppColors {
  AppColors._();

  static const Color paper = Color(0xFFF7ECE3); // warm pink-cream — matches lerevenu.com background
  static const Color surface = Color(0xFFFFFFFF); // card surface
  static const Color ink = Color(0xFF1A1613); // near-black — matches site's header/nav bar
  static const Color inkSoft = Color(0xFF6B6660); // secondary text (byline, meta)
  static const Color brand = Color(0xFF8C1E27); // maroon-red — matches site's headline color & logo
  static const Color gold = Color(0xFFD9A125); // Premium badge — matches site exactly
  static const Color bronze = Color(0xFF8B7355); // muted secondary accent
  static const Color divider = Color(0xFFE8DFD3);
  static const Color positive = Color(0xFF1E7A4C); // market up
  static const Color negative = Color(0xFFB3402A); // market down
}

class AppTypography {
  AppTypography._();

  // Display serif — editorial, headline personality (financial press feel).
  static TextStyle display(
      {double size = 24, FontWeight weight = FontWeight.w700, Color? color}) {
    return GoogleFonts.playfairDisplay(
      fontSize: size,
      fontWeight: weight,
      color: color ?? AppColors.brand,
      height: 1.15,
    );
  }

  // Body sans — readable, neutral.
  static TextStyle body(
      {double size = 14, FontWeight weight = FontWeight.w400, Color? color}) {
    return GoogleFonts.inter(
      fontSize: size,
      fontWeight: weight,
      color: color ?? AppColors.inkSoft,
      height: 1.4,
    );
  }

  // Mono — for figures, tickers, timestamps (financial data character).
  static TextStyle mono(
      {double size = 12, FontWeight weight = FontWeight.w500, Color? color}) {
    return GoogleFonts.ibmPlexMono(
      fontSize: size,
      fontWeight: weight,
      color: color ?? AppColors.ink,
    );
  }
}

class AppTheme {
  AppTheme._();

  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.paper,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.ink,
        primary: AppColors.ink,
        secondary: AppColors.gold,
        surface: AppColors.surface,
      ),
      fontFamily: GoogleFonts.inter().fontFamily,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.paper,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      dividerColor: AppColors.divider,
    );
  }
}

/// Spacing scale — kept consistent across widgets instead of magic numbers.
class AppSpacing {
  AppSpacing._();
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
}

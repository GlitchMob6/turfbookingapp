import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Bookyourplace (BYT) modern sports-tech design tokens.
/// Deep navy/charcoal + electric lime green accents (light-first + dark mode).
abstract class BytColors {
  static const navy950 = Color(0xFF0B1220);
  static const navy900 = Color(0xFF0F172A);
  static const navy800 = Color(0xFF1E293B);
  static const slate600 = Color(0xFF475569);
  static const slate400 = Color(0xFF94A3B8);
  static const slate200 = Color(0xFFE2E8F0);
  static const lightBg = Color(0xFFF4F6F9);
  static const darkCard = Color(0xFF111B2E);
  static const darkElevated = Color(0xFF162238);
  static const darkBorder = Color(0xFF24324B);

  // Electric Lime — ALWAYS pair fills with navy900 text (WCAG > 11:1)!
  static const lime400 = Color(0xFFA3E635);
  static const lime500 = Color(0xFF84CC16);
  static const lime600 = Color(0xFF65A30D);
  static const lime700 = Color(0xFF4D7C0F);
  static const lime800 = Color(0xFF3F6212);
  static const limeTint = Color(0xFFECFCCB);

  static const successBg = Color(0xFFDCFCE7);
  static const successFg = Color(0xFF166534);
  static const pendingBg = Color(0xFFEFF6FF);
  static const pendingFg = Color(0xFF1E40AF);
  static const warningBg = Color(0xFFFEF9C3);
  static const warningFg = Color(0xFF854D0E);
  static const dangerBg = Color(0xFFFFE4E6);
  static const dangerFg = Color(0xFF9F1239);
  static const disputeBg = Color(0xFFFFF7ED);
  static const disputeFg = Color(0xFF9A3412);
}

class BytTheme {
  static ThemeData light() {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: BytColors.lightBg,
      colorScheme: const ColorScheme.light(
        primary: BytColors.navy900,
        onPrimary: Colors.white,
        secondary: BytColors.lime500,
        onSecondary: BytColors.navy900,
        surface: Colors.white,
        onSurface: BytColors.navy900,
        error: BytColors.dangerFg,
        onError: Colors.white,
        outline: BytColors.slate200,
      ),
    );

    return base.copyWith(
      textTheme: _buildTextTheme(base.textTheme, BytColors.navy900),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: BytColors.navy900,
        elevation: 0,
        scrolledUnderElevation: 0.5,
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: BytColors.slate200),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: BytColors.slate200),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: BytColors.slate200),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: BytColors.lime600, width: 2),
        ),
      ),
    );
  }

  static ThemeData dark() {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: BytColors.navy950,
      colorScheme: const ColorScheme.dark(
        primary: BytColors.lime400,
        onPrimary: BytColors.navy900,
        secondary: BytColors.lime400,
        onSecondary: BytColors.navy900,
        surface: BytColors.darkCard,
        onSurface: Color(0xFFF8FAFC),
        error: Color(0xFFFDA4AF),
        onError: BytColors.navy900,
        outline: BytColors.darkBorder,
      ),
    );

    return base.copyWith(
      textTheme: _buildTextTheme(base.textTheme, const Color(0xFFF8FAFC)),
      appBarTheme: const AppBarTheme(
        backgroundColor: BytColors.darkCard,
        foregroundColor: Color(0xFFF8FAFC),
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: BytColors.darkCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: BytColors.darkBorder),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: BytColors.darkElevated,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: BytColors.darkBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: BytColors.darkBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: BytColors.lime400, width: 2),
        ),
      ),
    );
  }

  static TextTheme _buildTextTheme(TextTheme base, Color color) {
    final body = GoogleFonts.interTextTheme(base)
        .apply(bodyColor: color, displayColor: color);
    return body.copyWith(
      displayLarge: GoogleFonts.manrope(
        fontSize: 28,
        fontWeight: FontWeight.w800,
        color: color,
        letterSpacing: -0.5,
      ),
      headlineMedium: GoogleFonts.manrope(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        color: color,
        letterSpacing: -0.3,
      ),
      titleLarge: GoogleFonts.manrope(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: color,
        letterSpacing: -0.2,
      ),
      titleMedium: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: color,
      ),
    );
  }
}

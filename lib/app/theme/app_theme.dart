import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const _sand = Color(0xFFF3EBDD);
  static const _mist = Color(0xFFF8F5EE);
  static const _sage = Color(0xFF7E8A74);
  static const _ink = Color(0xFF2C2A25);
  static const _muted = Color(0xFF6C695F);
  static const _border = Color(0xFFD9CDBD);

  static ThemeData light() {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: _ink,
      onPrimary: Colors.white,
      secondary: _sage,
      onSecondary: Colors.white,
      error: Color(0xFFB64334),
      onError: Colors.white,
      surface: Colors.white,
      onSurface: _ink,
    );

    final base = ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: _mist,
      cardColor: Colors.white,
    );

    final textTheme = GoogleFonts.manropeTextTheme(base.textTheme).copyWith(
      displaySmall: GoogleFonts.newsreader(
        fontSize: 34,
        fontWeight: FontWeight.w600,
        color: _ink,
      ),
      headlineLarge: GoogleFonts.newsreader(
        fontSize: 30,
        fontWeight: FontWeight.w600,
        color: _ink,
      ),
      headlineMedium: GoogleFonts.newsreader(
        fontSize: 26,
        fontWeight: FontWeight.w600,
        color: _ink,
      ),
      titleLarge: GoogleFonts.newsreader(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: _ink,
      ),
      bodyLarge: GoogleFonts.manrope(
        fontSize: 16,
        height: 1.5,
        color: _ink,
      ),
      bodyMedium: GoogleFonts.manrope(
        fontSize: 14,
        height: 1.5,
        color: _ink,
      ),
      labelLarge: GoogleFonts.manrope(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.2,
        color: _ink,
      ),
    );

    return base.copyWith(
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: _mist,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: textTheme.titleLarge,
        foregroundColor: _ink,
      ),
      chipTheme: base.chipTheme.copyWith(
        backgroundColor: _sand,
        selectedColor: _ink,
        secondarySelectedColor: _ink,
        side: const BorderSide(color: _border),
        labelStyle: textTheme.labelLarge?.copyWith(color: _ink),
        secondaryLabelStyle: textTheme.labelLarge?.copyWith(color: Colors.white),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        margin: EdgeInsets.zero,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
          side: const BorderSide(color: _border),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        hintStyle: textTheme.bodyMedium?.copyWith(color: _muted),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: const BorderSide(color: _border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: const BorderSide(color: _border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: const BorderSide(color: _sage, width: 1.3),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white.withValues(alpha: 0.94),
        indicatorColor: _sand,
        labelTextStyle: WidgetStateProperty.all(
          textTheme.labelLarge?.copyWith(fontSize: 12),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: _ink,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: _ink,
          side: const BorderSide(color: _border),
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),
    );
  }
}

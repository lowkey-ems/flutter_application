import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// App-wide theme and text scales.
class AppTheme {
  // Color palette
  static const Color primary = Color(0xFF1565C0); // Indigo Blue
  static const Color secondary = Color(0xFFFFC107); // Amber
  static const Color background = Color(0xFFF6F9FF); // Very light blue
  static const Color surface = Colors.white;
  static const Color error = Color(0xFFB00020);

  // Public ThemeData (light)
  static final ThemeData light = ThemeData(
    useMaterial3: true,
    colorScheme: const ColorScheme(
      brightness: Brightness.light,
      primary: primary,
      onPrimary: Colors.white,
      secondary: secondary,
      onSecondary: Colors.black,
      background: background,
      onBackground: Colors.black,
      surface: surface,
      onSurface: Colors.black,
      error: error,
      onError: Colors.white,
    ),
    scaffoldBackgroundColor: background,
    appBarTheme: AppBarTheme(
      backgroundColor: primary,
      foregroundColor: Colors.white,
      elevation: 2,
      titleTextStyle: GoogleFonts.merriweather(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
      iconTheme: const IconThemeData(color: Colors.white),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        textStyle: GoogleFonts.inter(fontWeight: FontWeight.w600),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: primary, textStyle: GoogleFonts.inter()),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: surface,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
    ),
    cardTheme: const CardTheme(elevation: 2, color: surface, margin: EdgeInsets.all(8)),
    textTheme: _textTheme,
    primaryTextTheme: _textTheme,
  );

  // Text theme using two Google fonts:
  // - Merriweather for headings (serif, good for emphasis)
  // - Inter for body text (clean legible sans-serif)
  static final TextTheme _textTheme = TextTheme(
    displayLarge: GoogleFonts.merriweather(fontSize: 48, fontWeight: FontWeight.w700, color: Colors.black),
    displayMedium: GoogleFonts.merriweather(fontSize: 40, fontWeight: FontWeight.w700, color: Colors.black),
    displaySmall: GoogleFonts.merriweather(fontSize: 34, fontWeight: FontWeight.w700, color: Colors.black),

    headlineLarge: GoogleFonts.merriweather(fontSize: 28, fontWeight: FontWeight.w700),
    headlineMedium: GoogleFonts.merriweather(fontSize: 24, fontWeight: FontWeight.w700),
    headlineSmall: GoogleFonts.merriweather(fontSize: 20, fontWeight: FontWeight.w600),

    titleLarge: GoogleFonts.merriweather(fontSize: 18, fontWeight: FontWeight.w600),
    titleMedium: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600),
    titleSmall: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600),

    bodyLarge: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w400, height: 1.4),
    bodyMedium: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w400, height: 1.4),
    bodySmall: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w400, height: 1.3),

    labelLarge: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600),
    labelSmall: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600),

    caption: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w400),
  );
}

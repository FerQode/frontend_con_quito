import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Brand Color Palette - DMQ Quito Water & Land
  static const Color primaryBlue = Color(0xFF007791); // Azul Agua Andina
  static const Color primaryDarkBlue = Color(0xFF004D61);
  static const Color accentTeal = Color(0xFF00A896); // Verde Esmeralda / Agua Verde
  static const Color earthyBrown = Color(0xFF7F5539); // Tierra de Campo
  static const Color alertAmber = Color(0xFFE9C46A);
  static const Color successGreen = Color(0xFF2A9D8F);
  static const Color errorRed = Color(0xFFE76F51);

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: ColorScheme.light(
      primary: primaryBlue,
      onPrimary: Colors.white,
      primaryContainer: Color(0x1F007791),
      onPrimaryContainer: primaryDarkBlue,
      secondary: accentTeal,
      onSecondary: Colors.white,
      surface: const Color(0xFFF8FAF9),
      onSurface: const Color(0xFF1E2923),
      error: errorRed,
    ),
    scaffoldBackgroundColor: const Color(0xFFF4F7F5),
    textTheme: GoogleFonts.outfitTextTheme(ThemeData.light().textTheme).copyWith(
      displayLarge: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: const Color(0xFF102A22)),
      titleLarge: GoogleFonts.outfit(fontWeight: FontWeight.w700, fontSize: 22, color: const Color(0xFF102A22)),
      bodyMedium: GoogleFonts.inter(fontSize: 14, color: const Color(0xFF334155)),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: primaryBlue,
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
    ),
    cardTheme: CardThemeData(
      elevation: 1.5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: Colors.white,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryBlue,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 16),
      ),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.dark(
      primary: accentTeal,
      onPrimary: Colors.black,
      primaryContainer: const Color(0xFF003847),
      onPrimaryContainer: Colors.white,
      secondary: primaryBlue,
      onSecondary: Colors.white,
      surface: const Color(0xFF121E19),
      onSurface: const Color(0xFFE2E8F0),
      error: errorRed,
    ),
    scaffoldBackgroundColor: const Color(0xFF0B1410),
    textTheme: GoogleFonts.outfitTextTheme(ThemeData.dark().textTheme),
    appBarTheme: AppBarTheme(
      backgroundColor: const Color(0xFF121E19),
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
    ),
    cardTheme: CardThemeData(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: const Color(0xFF1A2A23),
    ),
  );
}

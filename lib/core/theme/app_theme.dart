import 'package:flutter/material.dart';

class AppTheme {
  // Tema MOBIL SPORT: Gelap, Agresif, Racing
  static ThemeData dark = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF0A0A0A), // Hitam pekat karbon
    primaryColor: const Color(0xFFE31C25), // Merah racing Ferrari
    colorScheme: const ColorScheme.dark(
      primary: Color(0xFFC0C0C0), // Silver/chrome untuk aksen
      secondary: Color(0xFF1A1A1A), // Abu-abu karbon
      surface: Color(0xFF121212), // Gelap untuk Card
    ),
    appBarTheme: const AppBarTheme(
      elevation: 0,
      backgroundColor: Colors.transparent,
      foregroundColor: Color(0xFFE31C25),
      centerTitle: true,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFE31C25),
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFF1A1A1A),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: Color(0xFFE31C25)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: Color(0xFFE31C25), width: 2),
      ),
      labelStyle: const TextStyle(color: Colors.white70),
    ),
  );

  static ThemeData light = dark;
}
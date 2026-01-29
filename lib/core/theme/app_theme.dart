import 'package:flutter/material.dart';

/// Central theme definitions for the app.
class AppTheme {
  /// The light theme data.
  static ThemeData get light => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF6750A4),
      secondary: const Color(0xFF03DAC6),
      surface: const Color(0xFFF8F9FA),
    ),
    // App bar uses transparent background to blend with page surfaces.
    appBarTheme: const AppBarTheme(
      centerTitle: true,
      elevation: 0,
      scrolledUnderElevation: 2,
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
    ),
  );

  /// The dark theme data.
  static ThemeData get dark => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFFD0BCFF),
      brightness: Brightness.dark,
      surface: const Color(0xFF1C1B1F),
    ),
  );
}

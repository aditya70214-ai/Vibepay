// theme_config.dart
import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryNeon = Color(0xFF38BDF8);
  static const Color darkBg = Color(0xFF121212);
  static const Color cardBg = Color(0xFF1A1A1A);

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: darkBg,
    primaryColor: primaryNeon,
    cardColor: cardBg,
    textTheme: TextTheme(
      headlineMedium: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      bodyLarge: TextStyle(color: Colors.white70),
    ),
  );
}

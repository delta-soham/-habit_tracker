import 'package:flutter/material.dart';

class PixelTheme {
  // Colors from the design
  static const Color background = Color(0xFF0A1208);
  static const Color cardBackground = Color(0xFF131E12);
  static const Color primaryNeon = Color(0xFF13EC5B);
  static const Color secondaryNeon = Color(0xFF9070FF); // Sleep blue/purple
  static const Color accentNeon = Color(0xFFFF4D4D);    // Workout red
  static const Color textMain = Colors.white;
  static const Color textDim = Color(0xFF888888);

  // Glassmorphism constants
  static const double blurAmount = 10.0;
  static const double borderOpacity = 0.1;

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: background,
    fontFamily: 'Pixel', // Assuming user might add a pixel font later
    textTheme: const TextTheme(
      headlineLarge: TextStyle(color: textMain, fontWeight: FontWeight.bold, fontSize: 24),
      titleMedium: TextStyle(color: textMain, fontWeight: FontWeight.w600, fontSize: 18),
      bodyMedium: TextStyle(color: textDim, fontSize: 14),
    ),
  );
}

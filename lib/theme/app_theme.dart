import 'package:flutter/material.dart';

class AppTheme {
  static const Color maroon = Color(0xFF780A3D);
  static const Color gold = Color(0xFFE6A323);
  static const Color background = Color(0xFFF7F4F6);
  static const Color lightMaroon = Color(0xFFF7EAF0);

  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: maroon,
      primary: maroon,
      secondary: gold,
    ),
    scaffoldBackgroundColor: background,
    appBarTheme: const AppBarTheme(
      backgroundColor: maroon,
      foregroundColor: Colors.white,
      elevation: 0,
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      surfaceTintColor: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
    ),
  );
}

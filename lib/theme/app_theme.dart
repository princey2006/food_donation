import 'package:flutter/material.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    primaryColor: Colors.amber[700],
    colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.amber)
        .copyWith(secondary: Colors.amberAccent),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.amber[700],
      foregroundColor: Colors.white,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.amber[700],
        foregroundColor: Colors.white,
      ),
    ),
    scaffoldBackgroundColor: Colors.white,
    cardColor: Colors.amber[100],
    inputDecorationTheme: const InputDecorationTheme(
      border: OutlineInputBorder(),
    ),
  );

  static ThemeData? light() {}
}

import 'package:flutter/material.dart';

class Apptheme {
  static final LightTheme = ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
    useMaterial3: true,
    splashColor: Colors.green,

    textTheme: TextTheme(
      titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      bodyLarge: TextStyle(fontSize: 18),
      bodySmall: TextStyle(color: Colors.blueAccent, fontSize: 16),
      headlineLarge: TextStyle(
        color: Colors.green,
        fontWeight: FontWeight.bold,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(foregroundColor: Colors.green),
    ),
  );
  static final darkTheme = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.green,
      brightness: Brightness.dark,
    ),
    useMaterial3: true,
    splashColor: Colors.green,
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStatePropertyAll(Colors.green),
      trackColor: WidgetStatePropertyAll(Colors.green.withValues(alpha: 0.5)),
    ),
    textTheme: TextTheme(
      titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      bodyLarge: TextStyle(fontSize: 18),
      bodySmall: TextStyle(color: Colors.blueAccent, fontSize: 16),
      headlineLarge: TextStyle(
        color: Colors.green,
        fontWeight: FontWeight.bold,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.green,
        backgroundColor: Colors.white,
      ),
    ),
    inputDecorationTheme: InputDecorationThemeData(
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.green),
      ),
    ),
  );
}

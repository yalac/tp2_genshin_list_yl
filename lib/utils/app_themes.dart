import 'package:flutter/material.dart';

// Thème clair
final ThemeData lightTheme = ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.deepPurple,
    brightness: Brightness.light,
  ),
  scaffoldBackgroundColor: const Color(0xFF7E57C2),
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF5E35B1),
    foregroundColor: Colors.white,
  ),
);

// Thème sombre
final ThemeData darkTheme = ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.deepPurple,
    brightness: Brightness.dark,
  ),
  scaffoldBackgroundColor: const Color(0xFF1A1030),
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF2B1B4F),
    foregroundColor: Colors.white,
  ),
);

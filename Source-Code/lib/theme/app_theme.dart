import 'package:flutter/material.dart';

class AppTheme {
  const AppTheme._();

  static const Color _lightSeedColor = Color(0xFF0F766E);
  static const Color _darkSeedColor = Color(0xFF14B8A6);

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _lightSeedColor,
          brightness: Brightness.light,
        ),
      );

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _darkSeedColor,
          brightness: Brightness.dark,
        ),
      );
}

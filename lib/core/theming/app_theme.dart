import 'package:flutter/material.dart';
import 'colors.dart';

class AppThemes {
  static final lightTheme = ThemeData(
    fontFamily: 'Poppins',
    brightness: Brightness.light,
    scaffoldBackgroundColor: Colors.white,
    colorScheme: const ColorScheme.light(
      primary: ColorsManager.primary,
      secondary: ColorsManager.secondary,
      tertiary: ColorsManager.primary,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: Colors.black,
    ),
    textTheme: TextTheme(
      bodyMedium: TextStyle(color: ColorsManager.white),
      bodySmall: TextStyle(color: ColorsManager.secondary),
      bodyLarge: TextStyle(color: ColorsManager.primary),
    ),
    iconTheme: IconThemeData(color: ColorsManager.secondary),
  );

  static final darkTheme = ThemeData(
    fontFamily: 'Poppins',
    brightness: Brightness.dark,
    scaffoldBackgroundColor: ColorsManager.secondary,
    colorScheme: const ColorScheme.dark(
      primary: ColorsManager.secondary,
      secondary: ColorsManager.primary,
      tertiary: ColorsManager.black,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.black,
      foregroundColor: Colors.white,
    ),
    textTheme: TextTheme(
      bodyMedium: TextStyle(color: ColorsManager.black),
      bodySmall: TextStyle(color: ColorsManager.white),
      bodyLarge: TextStyle(color: ColorsManager.white),
    ),
    iconTheme: IconThemeData(color: ColorsManager.primary),
  );
}

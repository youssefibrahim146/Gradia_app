import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppThemes {
  static final lightTheme = ThemeData(
    fontFamily: "Poppins",
    brightness: Brightness.light,
    splashColor: AppColors.transparent,
    highlightColor: AppColors.transparent,
    scaffoldBackgroundColor: AppColors.white,
    colorScheme: ColorScheme.light(primary: AppColors.primary, secondary: AppColors.secondary, tertiary: AppColors.primary),
    appBarTheme: AppBarTheme(backgroundColor: Colors.white, foregroundColor: Colors.black),
  );

  static final darkTheme = ThemeData(
    fontFamily: "Poppins",
    brightness: Brightness.dark,
    splashColor: AppColors.transparent,
    highlightColor: AppColors.transparent,
    scaffoldBackgroundColor: AppColors.secondary,
    colorScheme: ColorScheme.dark(primary: AppColors.secondary, secondary: AppColors.primary, tertiary: AppColors.black),
    appBarTheme: AppBarTheme(backgroundColor: Colors.black, foregroundColor: Colors.white),
  );
}

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:gradia/core/theming/app_colors.dart';

extension ContextExtension on BuildContext {
  /// Theme
  ThemeData get theme => Theme.of(this);

  /// Language
  bool get isArabic => locale.languageCode == "ar";

  /// Device
  void get hideKeyboard => FocusScope.of(this).unfocus();

  /// Screen Size
  double get screenWidth => MediaQuery.sizeOf(this).width;

  double get screenHeight => MediaQuery.sizeOf(this).height;

  /// Colors
  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  Color get mainRed => AppColors.primaryRed;

  Color get mainDark => AppColors.primaryDark;

  Color get mainWhite => AppColors.primaryWhite;

  Color get transparent => AppColors.transparent;

  Color get mainOrange => AppColors.primaryOrange;

  Color get hint => isDark ? AppColors.hintDark : AppColors.hintLight;

  Color get text1 => isDark ? AppColors.text1Dark : AppColors.text1Light;

  Color get text2 => isDark ? AppColors.text2Dark : AppColors.text2Light;

  Color get text3 => isDark ? AppColors.text3Dark : AppColors.text3Light;

  Color get accent => isDark ? AppColors.accentDark : AppColors.accentLight;

  Color get button => isDark ? AppColors.buttonDark : AppColors.buttonLight;

  Color get border => isDark ? AppColors.borderDark : AppColors.borderLight;

  Color get background => isDark ? AppColors.backgroundDark : AppColors.backgroundLight;

  Color get secondaryWhite => isDark ? AppColors.secondaryWhiteDark : AppColors.secondaryWhiteLight;

  Color get whiteSecondary => isDark ? AppColors.whiteSecondaryDark : AppColors.whiteSecondaryLight;

  Color get primarySecondary => isDark ? AppColors.primarySecondaryDark : AppColors.primarySecondaryLight;

  Color get secondaryPrimary => isDark ? AppColors.secondaryPrimaryDark : AppColors.secondaryPrimaryLight;
}

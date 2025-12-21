import 'package:flutter/material.dart';

extension ContextExtension on BuildContext {
  /// Theme
  ThemeData get theme => Theme.of(this);

  /// Device
  void get hideKeyboard => FocusScope.of(this).unfocus();

  /// Screen Size
  double get screenWidth => MediaQuery.sizeOf(this).width;

  double get screenHeight => MediaQuery.sizeOf(this).height;
}

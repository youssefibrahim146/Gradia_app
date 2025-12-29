import 'package:flutter/cupertino.dart';
import 'package:gradia/core/theming/app_colors.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

extension NumExtension on num {
  /// Loading
  Widget get whiteLoading => LoadingAnimationWidget.fourRotatingDots(color: AppColors.white, size: toDouble());

  Widget get primaryLoading => LoadingAnimationWidget.fourRotatingDots(color: AppColors.primary, size: toDouble());

  Widget get secondaryLoading => LoadingAnimationWidget.fourRotatingDots(color: AppColors.secondary, size: toDouble());
}

import 'package:flutter/cupertino.dart';
import 'package:gradia/core/theming/app_colors.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

extension NumExtension on num {
  /// Loading
  Widget get darkLoading => LoadingAnimationWidget.fourRotatingDots(color: AppColors.whiteSecondaryDark, size: toDouble());

  Widget get lightLoading => LoadingAnimationWidget.fourRotatingDots(color: AppColors.whiteSecondaryLight, size: toDouble());
}

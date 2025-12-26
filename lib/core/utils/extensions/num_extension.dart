import 'package:flutter/cupertino.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

extension NumExtension on num {
  /// Loading
  Widget get whiteLoading => LoadingAnimationWidget.fourRotatingDots(color: ColorsManager.white, size: toDouble());

  Widget get primaryLoading => LoadingAnimationWidget.fourRotatingDots(color: ColorsManager.primary, size: toDouble());

  Widget get secondaryLoading => LoadingAnimationWidget.fourRotatingDots(color: ColorsManager.secondary, size: toDouble());
}

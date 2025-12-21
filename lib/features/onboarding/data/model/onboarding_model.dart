import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/constants/asset_manager.dart';

class OnboardingModel {
  final String image;
  final String title;
  final String subTitle;
  final String line;

  OnboardingModel({
    required this.image,
    required this.title,
    required this.subTitle,
    required this.line,
  });
}

List<OnboardingModel> pages = [
  OnboardingModel(
    image: AssetManager.onboardRight,
    title: AppStrings.featureNumber1,
    subTitle: AppStrings.onboardShare,
    line: AssetManager.lineMiddle,
  ),
  OnboardingModel(
    image: AssetManager.onboardLeft,
    title: AppStrings.featureNumber2,
    subTitle: AppStrings.onboardShare,
    line: AssetManager.lineLeft,
  ),
  OnboardingModel(
    image: AssetManager.onboardMiddle,
    title: AppStrings.featureNumber3,
    subTitle: AppStrings.onboardShare,
    line: AssetManager.lineRight,
  ),
];

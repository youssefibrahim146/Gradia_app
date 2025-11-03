import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/constants/asset_manager.dart';

class OnboardingModel {
  final String image;
  final String title;
  final String subTitle;

  OnboardingModel({
    required this.image,
    required this.title,
    required this.subTitle,
  });
}

List<OnboardingModel> pages = [
  OnboardingModel(
    image: AssetManager.onboard1,
    title: AppStrings.onboard1,
    subTitle: AppStrings.onboardShare,
  ),
  OnboardingModel(
    image: AssetManager.onboard3,
    title: AppStrings.onboard2,
    subTitle: AppStrings.onboardShare,
  ),
  OnboardingModel(
    image: AssetManager.onboard2,
    title: AppStrings.onboard3,
    subTitle: AppStrings.onboardShare,
  ),
];

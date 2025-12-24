import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';
import 'package:gradia/features/onboarding/data/onboarding_model.dart';

class OnboardingCubit extends Cubit<int> {
  OnboardingCubit() : super(0);

  List<OnboardingModel> pages = [
    OnboardingModel(image: AppAssets.onboardRight, title: AppStrings.featureNumber1, subTitle: AppStrings.onboardShare, line: AppAssets.lineMiddle),
    OnboardingModel(image: AppAssets.onboardLeft, title: AppStrings.featureNumber2, subTitle: AppStrings.onboardShare, line: AppAssets.lineLeft),
    OnboardingModel(image: AppAssets.onboardMiddle, title: AppStrings.featureNumber3, subTitle: AppStrings.onboardShare, line: AppAssets.lineRight),
  ];

  final PageController pageController = PageController();

  void navigateToNextPage() {
    if (state == 2) return;
    emit(state + 1);
  }

  void navigateToPreviousPage() {
    if (state == 0) return;
    emit(state - 1);
  }

  void navigateToPage(int page) {
    emit(page);
  }

  @override
  Future<void> close() {
    pageController.dispose();
    return super.close();
  }
}

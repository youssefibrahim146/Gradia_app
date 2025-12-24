import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/Router/route_string.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/utils/constants/app_text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/features/onboarding/logic/onboarding_cubit/onboarding_cubit.dart';
import 'package:gradia/features/onboarding/ui/widgets/onboarding_button_widget.dart';
import 'package:gradia/features/onboarding/ui/widgets/onboarding_page_indicator_widget.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  Widget build(BuildContext context) {
    OnboardingCubit cubit = context.read<OnboardingCubit>();
    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: 8.topEdgeInsets,
              child: Hero(
                tag: "splashLogo",
                child: Image.asset(AppAssets.splash, width: 85.percentOf(context.screenWidth)),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: cubit.pageController,
                onPageChanged: cubit.navigateToPage,
                itemCount: cubit.pages.length,
                itemBuilder: (context, pageNumber) {
                  return BlocBuilder<OnboardingCubit, int>(
                    builder: (context, index) {
                      Alignment imageAlignment = index == 0
                          ? Alignment.centerRight
                          : index == 1
                          ? Alignment.center
                          : Alignment.centerLeft;
                      return Column(
                        children: [
                          Padding(
                            padding: 10.horizontalEdgeInsets,
                            child: Align(alignment: imageAlignment, child: Image.asset(cubit.pages[pageNumber].image, height: 250)),
                          ),
                          Align(alignment: imageAlignment, child: Image.asset(cubit.pages[pageNumber].line)),
                        ],
                      );
                    },
                  );
                },
              ),
            ),
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              decoration: BoxDecoration(color: context.theme.colorScheme.secondary, borderRadius: 0.onlyBorderRadius(topLeft: 30, topRight: 30)),
              child: BlocBuilder<OnboardingCubit, int>(
                builder: (context, index) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(cubit.pages[index].title, style: AppTextStyles.font20ExtraBold.copyWith(color: context.theme.colorScheme.primary)),
                      16.verticalGap,
                      Text(
                        cubit.pages[index].subTitle,
                        style: AppTextStyles.font12Regular.copyWith(color: ColorsManager.white),
                        textAlign: TextAlign.center,
                      ),
                      20.verticalGap,
                      Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(cubit.pages.length, (i) => OnboardingPageIndicatorWidget(i))),
                      25.verticalGap,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          if (index > 0)
                            OnboardingButtonWidget(
                              "Back",
                              onPressed: () {
                                cubit.pageController.previousPage(duration: 400.milSec, curve: Curves.easeInOut);
                                cubit.navigateToPreviousPage();
                              },
                            ),
                          if (index > 0) 16.horizontalGap,
                          OnboardingButtonWidget(
                            (index == cubit.pages.length - 1) ? "Get Started" : "Next",
                            onPressed: () {
                              if (!(index == cubit.pages.length - 1)) {
                                cubit.pageController.nextPage(duration: 400.milSec, curve: Curves.easeInOut);
                                cubit.navigateToNextPage();
                              } else {
                                context.pushNamed(StringRoute.login);
                              }
                            },
                          ),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

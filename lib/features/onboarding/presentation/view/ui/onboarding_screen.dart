import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gradia/core/Router/route_string.dart';

import 'package:gradia/core/constants/asset_manager.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/features/onboarding/data/model/onboarding_model.dart';
import 'package:gradia/features/onboarding/presentation/view/widgets/onboarding_bottom_section.dart';
import 'package:gradia/features/onboarding/presentation/view/widgets/onboarding_content.dart';
import 'package:gradia/features/onboarding/presentation/view_model/onboarding_cubit.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return BlocBuilder<OnboardingCubit, int>(
      builder: (context, index) {
        final cubit = context.read<OnboardingCubit>();
        final isLast = index == pages.length - 1;

        return Scaffold(
          backgroundColor: theme.scaffoldBackgroundColor,
          body: SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 8),
                  child: Image(
                    image: AssetImage(AssetManager.splash),
                    height: 214,
                    width: 332,
                  ),
                ),

                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    onPageChanged: cubit.navigateToPage,
                    itemCount: pages.length,
                    itemBuilder: (context, i) {
                      return OnboardingContent(page: pages[i], index: index);
                    },
                  ),
                ),

                OnboardingBottomSection(
                  index: index,
                  isLast: isLast,
                  onNext: () {
                    if (!isLast) {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeInOut,
                      );
                      cubit.navigateToNextPage();
                    } else {
                      context.pushNamed(StringRoute.signUp);
                    }
                  },
                  onBack: () {
                    _pageController.previousPage(
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeInOut,
                    );
                    cubit.navigateToPreviousPage();
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/features/onboarding/logic/onboarding_cubit/onboarding_cubit.dart';

class OnboardingPageIndicatorWidget extends StatelessWidget {
  final int pageNumber;

  const OnboardingPageIndicatorWidget(this.pageNumber, {super.key});

  @override
  Widget build(BuildContext context) {
    int index = context.read<OnboardingCubit>().state;
    return AnimatedContainer(
      width: 20,
      height: 12,
      duration: 300.milSec,
      margin: 4.horizontalEdgeInsets,
      decoration: BoxDecoration(
        borderRadius: 12.allBorderRadius,
        gradient: pageNumber < index ? LinearGradient(colors: [ColorsManager.primary, ColorsManager.secondary], begin: Alignment.topLeft, end: Alignment.bottomRight) : null,
        color: pageNumber == index
            ? context.theme.colorScheme.tertiary
            : pageNumber > index
            ? Colors.white
            : null,
        border: Border.all(color: context.theme.colorScheme.primary),
      ),
    );
  }
}

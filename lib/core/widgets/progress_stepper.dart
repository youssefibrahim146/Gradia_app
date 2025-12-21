import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';

class CustomStepperHeader extends StatelessWidget {
  final int currentStep;

  const CustomStepperHeader({super.key, required this.currentStep});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppStrings.studentInfo,
                style: TextStyle(
                  fontSize: currentStep == 0 ? 10 : 10,
                  fontWeight: currentStep == 0
                      ? FontWeight.w500
                      : FontWeight.w500,
                  color: currentStep == 0
                      ? ColorsManager.primary
                      : ColorsManager.primary,
                ),
              ),
              Text(
                "Student Specialization",
                style: TextStyle(
                  fontSize: currentStep == 1 ? 10 : 10,
                  fontWeight: currentStep == 1
                      ? FontWeight.w500
                      : FontWeight.w500,
                  color: currentStep == 1
                      ? ColorsManager.primary
                      : ColorsManager.primary,
                ),
              ),
            ],
          ),
        ),

        6.margin,

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 75),
          child: StepProgressIndicator(
            totalSteps: 2,
            currentStep: currentStep + 1,
            size: 3,
            padding: 0,
            roundedEdges: const Radius.circular(2),
            selectedColor: ColorsManager.primary,
            unselectedColor: ColorsManager.black,
          ),
        ),
      ],
    );
  }
}

class StepCubit extends Cubit<int> {
  StepCubit() : super(0);

  void goToStep(int step) => emit(step);

  void nextStep() {
    if (state < 1) emit(state + 1);
  }

  void previousStep() {
    if (state > 0) emit(state - 1);
  }
}

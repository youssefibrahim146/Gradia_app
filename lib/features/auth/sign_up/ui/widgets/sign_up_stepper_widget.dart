import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_step_cubit/sign_up_step_cubit.dart';

class SignUpStepperWidget extends StatelessWidget {
  const SignUpStepperWidget({super.key});

  @override
  Widget build(BuildContext context) {
    dynamic state = context.read<SignUpStepCubit>().state;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _stepperTextWidget(context, "info".tr()),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _stepperStartEndWidget(context, context.mainOrange),
            AnimatedContainer(
              height: 2,
              duration: 1.sec,
              width: 40.percentOf(context.screenWidth),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: context.locale.languageCode == "ar"
                      ? [state.when(stepOne: () => context.whiteSecondary, stepTwo: () => context.mainOrange), context.mainOrange]
                      : [context.mainOrange, state.when(stepOne: () => context.whiteSecondary, stepTwo: () => context.mainOrange)],
                ),
              ),
            ),
            _stepperStartEndWidget(context, state.when(stepOne: () => context.whiteSecondary, stepTwo: () => context.mainOrange)),
          ],
        ),
        _stepperTextWidget(context, "spec".tr()),
      ],
    );
  }

  Widget _stepperTextWidget(BuildContext context, String title) {
    return SizedBox(
      width: 15.percentOf(context.screenWidth),
      child: Center(
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 10, fontWeight: FontWeight.w500, color: context.mainOrange),
        ),
      ),
    );
  }

  Widget _stepperStartEndWidget(BuildContext context, Color color) {
    return AnimatedContainer(
      width: 12,
      height: 12,
      duration: 1.sec,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

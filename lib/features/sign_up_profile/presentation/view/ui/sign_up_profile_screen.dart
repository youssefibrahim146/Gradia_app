import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gradia/core/Router/route_string.dart';

import 'package:gradia/core/constants/app_string.dart';

import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';
import 'package:gradia/core/widgets/custom_button.dart';
import 'package:gradia/core/widgets/custom_text_field.dart';

import 'package:gradia/core/widgets/progress_stepper.dart';
import 'package:gradia/features/sign_up_profile/presentation/view/widgets/header_sign_up_profile.dart';
import 'package:gradia/features/sign_up_profile/presentation/view/widgets/left_sign_up_profile_widget.dart';
import 'package:gradia/features/sign_up_profile/presentation/view/widgets/sign_up_profile_widget.dart';
import 'package:gradia/features/sign_up_profile/presentation/view/widgets/uplode_file_widget.dart';

class RegisterStep2 extends StatefulWidget {
  const RegisterStep2({super.key});

  @override
  State<RegisterStep2> createState() => _RegisterStep2State();
}

class _RegisterStep2State extends State<RegisterStep2> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController universityController = TextEditingController();
  final TextEditingController facultyController = TextEditingController();
  final TextEditingController specialization1Controller =
      TextEditingController();
  final TextEditingController specialization2Controller =
      TextEditingController();
  @override
  void dispose() {
    universityController.dispose();
    facultyController.dispose();
    specialization1Controller.dispose();
    specialization2Controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Center(
              child: Column(
                children: [
                  const HeaderSignUpProfile(),
                  16.margin,
                  BlocBuilder<StepCubit, int>(
                    builder: (context, step) {
                      return CustomStepperHeader(currentStep: step + 1);
                    },
                  ),
                  16.margin,
                  CustomTextField(
                    width: 340,
                    hintText: 'Select University',
                    label: RichText(
                      text: TextSpan(
                        text: AppStrings.university,
                        style: TextStyles.font12regular.copyWith(
                          color: theme.textTheme.bodySmall?.color,
                        ),
                        children: const [
                          TextSpan(
                            text: ' *',
                            style: TextStyle(color: ColorsManager.primary),
                          ),
                        ],
                      ),
                    ),
                    controller: universityController,
                    isSelect: true,
                    options: ["Egypt", "UAE", "Saudi Arabia", "Qatar"],
                  ),
                  16.margin,
                  CustomTextField(
                    width: 340,
                    hintText: 'Select University',
                    label: RichText(
                      text: TextSpan(
                        text: AppStrings.faculty,
                        style: TextStyles.font12regular.copyWith(
                          color: theme.textTheme.bodySmall?.color,
                        ),
                        children: const [
                          TextSpan(
                            text: ' *',
                            style: TextStyle(color: ColorsManager.primary),
                          ),
                        ],
                      ),
                    ),
                    controller: facultyController,
                    isSelect: true,
                    options: ["Egypt", "UAE", "Saudi Arabia", "Qatar"],
                  ),
                  16.margin,
                  CustomTextField(
                    width: 340,
                    hintText: 'Select Specialization',
                    label: RichText(
                      text: TextSpan(
                        text: AppStrings.specialization1,
                        style: TextStyles.font12regular.copyWith(
                          color: theme.textTheme.bodySmall?.color,
                        ),
                        children: const [
                          TextSpan(
                            text: ' *',
                            style: TextStyle(color: ColorsManager.primary),
                          ),
                        ],
                      ),
                    ),
                    controller: specialization1Controller,
                    isSelect: true,
                    options: ["Egypt", "UAE", "Saudi Arabia", "Qatar"],
                  ),
                  16.margin,
                  CustomTextField(
                    width: 340,
                    hintText: 'Select specialization',
                    label: RichText(
                      text: TextSpan(
                        text: AppStrings.specialization2,
                        style: TextStyles.font12regular.copyWith(
                          color: theme.textTheme.bodySmall?.color,
                        ),
                        children: const [],
                      ),
                    ),
                    controller: specialization2Controller,
                    isSelect: true,
                    options: ["Egypt", "UAE", "Saudi Arabia", "Qatar"],
                  ),
                  4.margin,
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      AppStrings.addSpecialization,
                      style: TextStyles.font10.copyWith(
                        color: ColorsManager.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  16.margin,

                  const UplodeFileWidget(),
                  16.margin,
                  CustomButton(
                    onValid: () {
                      context.pushNamed(StringRoute.home);
                    },
                    text: AppStrings.submitAndLogin,
                    formKey: _formKey,
                    width: 340,
                  ),
                  10.margin,
                  const SignUpProfileWidget(),
                  const LeftSignUpProfileWidget(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

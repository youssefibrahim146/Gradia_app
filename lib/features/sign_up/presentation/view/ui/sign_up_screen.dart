import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_multi_formatter/formatters/phone_input_formatter.dart';
import 'package:gradia/core/Router/route_string.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';
import 'package:gradia/core/widgets/custom_button.dart';
import 'package:gradia/core/widgets/custom_text_field.dart';

import 'package:gradia/core/widgets/progress_stepper.dart';
import 'package:gradia/features/sign_up/presentation/view/widgets/header_sign_up.dart';
import 'package:gradia/features/sign_up/presentation/view/widgets/left_sign_up_widget.dart';
import 'package:gradia/features/sign_up/presentation/view/widgets/sign_up_widget.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController lastController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController confirmController = TextEditingController();
  final TextEditingController firstnameController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    lastController.dispose();
    phoneController.dispose();
    confirmController.dispose();
    firstnameController.dispose();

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
                  const HeaderSignUp(),

                  BlocBuilder<StepCubit, int>(
                    builder: (context, step) {
                      return CustomStepperHeader(currentStep: step);
                    },
                  ),
                  16.margin,
                  Row(
                    children: [
                      CustomTextField(
                        width: 170,
                        hintText: 'First Name',
                        label: RichText(
                          text: TextSpan(
                            text: AppStrings.firstName,
                            style: TextStyles.font12regular.copyWith(
                              color: theme.textTheme.bodySmall?.color,
                            ),
                            children: const [
                              TextSpan(
                                text: '*',
                                style: TextStyle(color: ColorsManager.primary),
                              ),
                            ],
                          ),
                        ),
                        controller: firstnameController,
                      ),
                      8.margin,
                      CustomTextField(
                        width: 170,
                        hintText: 'Last Name',
                        label: RichText(
                          text: TextSpan(
                            text: AppStrings.lastName,
                            style: TextStyles.font12regular.copyWith(
                              color: theme.textTheme.bodySmall?.color,
                            ),
                            children: const [
                              TextSpan(
                                text: '*',
                                style: TextStyle(color: ColorsManager.primary),
                              ),
                            ],
                          ),
                        ),
                        controller: lastController,
                      ),
                    ],
                  ),

                  16.margin,

                  CustomTextField(
                    width: 350,
                    hintText: 'example@gmail.com',
                    label: RichText(
                      text: TextSpan(
                        text: AppStrings.email,
                        style: TextStyles.font12regular.copyWith(
                          color: theme.textTheme.bodySmall?.color,
                        ),
                        children: const [
                          TextSpan(
                            text: '*',
                            style: TextStyle(color: ColorsManager.primary),
                          ),
                        ],
                      ),
                    ),
                    controller: emailController,
                  ),
                  16.margin,
                  Row(
                    children: [
                      CustomTextField(
                        width: 90,
                        hintText: '+20',
                        label: RichText(
                          text: TextSpan(
                            text: AppStrings.phoneNumber,
                            style: TextStyles.font12regular.copyWith(
                              color: Theme.of(
                                context,
                              ).textTheme.bodySmall?.color,
                            ),
                            children: const [
                              TextSpan(
                                text: '*',
                                style: TextStyle(color: ColorsManager.primary),
                              ),
                            ],
                          ),
                        ),

                        keyboardType: TextInputType.phone,
                      ),

                      12.margin,

                      Expanded(
                        child: CustomTextField(
                          hintText: '000 000 0000',
                          label: Text(''),
                          controller: phoneController,
                          keyboardType: TextInputType.phone,
                          inputFormatters: [
                            PhoneInputFormatter(defaultCountryCode: 'EG'),
                          ],
                        ),
                      ),
                    ],
                  ),
                  16.margin,
                  CustomTextField(
                    width: 350,
                    hintText: '********',
                    label: RichText(
                      text: TextSpan(
                        text: AppStrings.password,
                        style: TextStyles.font12regular.copyWith(
                          color: theme.textTheme.bodySmall?.color,
                        ),
                        children: const [
                          TextSpan(
                            text: '*',
                            style: TextStyle(color: ColorsManager.primary),
                          ),
                        ],
                      ),
                    ),
                    controller: passwordController,
                  ),
                  16.margin,
                  CustomTextField(
                    width: 350,
                    hintText: '********',
                    label: RichText(
                      text: TextSpan(
                        text: AppStrings.confirmPassword,
                        style: TextStyles.font12regular.copyWith(
                          color: theme.textTheme.bodySmall?.color,
                        ),
                        children: const [
                          TextSpan(
                            text: '*',
                            style: TextStyle(color: ColorsManager.primary),
                          ),
                        ],
                      ),
                    ),
                    controller: confirmController,
                  ),
                  16.margin,
                  CustomButton(
                    onValid: () {
                      context.read<StepCubit>().nextStep();
                      context.pushNamed(StringRoute.signUpProfile);
                    },
                    text: AppStrings.nextToSpecializationPage,
                    formKey: _formKey,
                    width: 340,
                  ),
                  16.margin,
                  const SignUpWidget(),
                  const LeftsignupWidget(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

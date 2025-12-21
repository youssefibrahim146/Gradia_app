import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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

class SignUpForm extends StatelessWidget {
  const SignUpForm({
    required this.formKey,
    required this.firstnameenController,
    required this.firstnamearController,
    required this.lastenController,
    required this.lastarController,
    required this.emailController,
    required this.phoneController,
    required this.passwordController,
    required this.confirmController,
    required this.onSubmit,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController firstnameenController;
  final TextEditingController firstnamearController;
  final TextEditingController lastenController;
  final TextEditingController lastarController;
  final TextEditingController emailController;
  final TextEditingController phoneController;
  final TextEditingController passwordController;
  final TextEditingController confirmController;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Form(
      key: formKey,
      child: Column(
        children: [
          const HeaderSignUp(),

          BlocSelector<StepCubit, int, int>(
            selector: (step) => step,
            builder: (_, step) => CustomStepperHeader(currentStep: step),
          ),

          16.margin,

          Row(
            children: [
              CustomTextField(
                width: 170,
                hintText: 'First Name(en)',
                label: _requiredLabel(AppStrings.firstNameen, theme),
                controller: firstnameenController,
              ),
              8.margin,
              CustomTextField(
                width: 170,
                hintText: 'First Name(ar)',
                label: _requiredLabel(AppStrings.firstNamear, theme),
                controller: firstnamearController,
              ),
            ],
          ),

          16.margin,

          Row(
            children: [
              CustomTextField(
                width: 170,
                hintText: 'Last Name(en)',
                label: _requiredLabel(AppStrings.lastNameen, theme),
                controller: lastenController,
              ),
              8.margin,
              CustomTextField(
                width: 170,
                hintText: 'Last Name(ar)',
                label: _requiredLabel(AppStrings.lastNamear, theme),
                controller: lastarController,
              ),
            ],
          ),

          16.margin,

          CustomTextField(
            width: 350,
            hintText: 'example@gmail.com',
            label: _requiredLabel(AppStrings.email, theme),
            controller: emailController,
          ),

          16.margin,

          Row(
            children: [
              CustomTextField(
                width: 90,
                hintText: '+20',
                label: _requiredLabel(AppStrings.phoneNumber, theme),
                keyboardType: TextInputType.phone,
              ),
              12.margin,
              Expanded(
                child: CustomTextField(
                  hintText: '000 000 0000',
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  // inputFormatters: [
                  //   PhoneInputFormatter(defaultCountryCode: 'EG'),
                  // ],
                ),
              ),
            ],
          ),

          16.margin,

          CustomTextField(
            width: 350,
            hintText: '********',
            label: _requiredLabel(AppStrings.password, theme),
            controller: passwordController,
          ),

          16.margin,

          CustomTextField(
            width: 350,
            hintText: '********',
            label: _requiredLabel(AppStrings.confirmPassword, theme),
            controller: confirmController,
          ),

          16.margin,

          CustomButton(
            onValid: onSubmit,
            text: AppStrings.nextToSpecializationPage,
            formKey: formKey,
            width: 340,
          ),

          16.margin,
          const SignUpWidget(),
          const LeftsignupWidget(),
        ],
      ),
    );
  }

  Widget _requiredLabel(String text, ThemeData theme) {
    return RichText(
      text: TextSpan(
        text: text,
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
    );
  }
}

import 'package:easy_localization/easy_localization.dart' as tr;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/shared/widgets/auth_email_field_widget.dart';
import 'package:gradia/core/shared/widgets/auth_password_field_widget.dart';
import 'package:gradia/core/shared/widgets/custom_button.dart';
import 'package:gradia/core/shared/widgets/text_form_field_widget.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';
import 'package:gradia/core/utils/constants/app_validators.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_cubit/sign_up_cubit.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_gender_cubit/sign_up_gender_cubit.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_step_cubit/sign_up_step_cubit.dart';
import 'package:gradia/features/auth/sign_up/ui/widgets/sign_up_gender_widget.dart';
import 'package:gradia/features/auth/sign_up/ui/widgets/sign_up_name_field_widget.dart';

class SignUpStepOneWidgets extends StatelessWidget {
  const SignUpStepOneWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    SignUpCubit cubit = context.read<SignUpCubit>();
    SignUpStepCubit stepCubit = context.read<SignUpStepCubit>();
    return Column(
      children: [
        Form(
          key: cubit.stepOneFormKey,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SignUpNameFieldWidget(
                    "${"firstName".tr()} (en)",
                    hint: "John",
                    initValue: cubit.firstNameEn,
                    onChanged: (value) {
                      cubit.firstNameEn = value ?? "";
                      if (cubit.stepOneIsTaped) cubit.stepOneFormKey.currentState?.validate();
                    },
                  ),
                  8.horizontalGap,
                  SignUpNameFieldWidget(
                    "${"lastName".tr()} (en)",
                    hint: "Doe",
                    initValue: cubit.lastNameEn,
                    onChanged: (value) {
                      cubit.lastNameEn = value ?? "";
                      if (cubit.stepOneIsTaped) cubit.stepOneFormKey.currentState?.validate();
                    },
                  ),
                ],
              ),
              16.verticalGap,
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SignUpNameFieldWidget(
                    "${"lastName".tr()} (ar)",
                    hint: "دو",
                    isArabic: true,
                    initValue: cubit.lastNameAr,
                    onChanged: (value) {
                      cubit.lastNameAr = value ?? "";
                      if (cubit.stepOneIsTaped) cubit.stepOneFormKey.currentState?.validate();
                    },
                  ),
                  8.horizontalGap,
                  SignUpNameFieldWidget(
                    "${"firstName".tr()} (ar)",
                    hint: "جون",
                    isArabic: true,
                    initValue: cubit.firstNameAr,
                    onChanged: (value) {
                      cubit.firstNameAr = value ?? "";
                      if (cubit.stepOneIsTaped) cubit.stepOneFormKey.currentState?.validate();
                    },
                  ),
                ],
              ),
              16.verticalGap,
              SizedBox(
                width: 80.percentOf(context.screenWidth),
                child: Column(
                  children: [
                    Align(
                      alignment: context.locale.languageCode == "ar" ? Alignment.centerRight : Alignment.centerLeft,
                      child: RichText(
                        text: TextSpan(
                          text: "phoneNumber".tr(),
                          style: TextStyles.font12Regular.copyWith(color: context.whiteSecondary),
                          children: [
                            TextSpan(
                              text: " *",
                              style: TextStyle(color: context.mainOrange),
                            ),
                          ],
                        ),
                      ),
                    ),
                    4.verticalGap,
                    Row(
                      children: [
                        SizedBox(
                          width: 18.percentOf(context.screenWidth) - 4,
                          child: TextFormFieldWidget(
                            hintText: "+20",
                            textAlign: TextAlign.center,
                            keyboardType: TextInputType.phone,
                            validator: AppValidators.phoneNumberCode,
                            initValue: cubit.phoneNumberCode.isEmpty ? null : cubit.phoneNumberCode,
                            onChanged: (value) {
                              cubit.phoneNumberCode = value ?? "";
                              if (cubit.stepOneIsTaped) cubit.stepOneFormKey.currentState?.validate();
                            },
                          ),
                        ),
                        8.horizontalGap,
                        SizedBox(
                          width: 62.percentOf(context.screenWidth) - 4,
                          child: TextFormFieldWidget(
                            hintText: "123 456 7890",
                            keyboardType: TextInputType.phone,
                            validator: AppValidators.phoneNumber,
                            initValue: cubit.phoneNumber.isEmpty ? null : cubit.phoneNumber,
                            onChanged: (value) {
                              cubit.phoneNumber = value ?? "";
                              if (cubit.stepOneIsTaped) cubit.stepOneFormKey.currentState?.validate();
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              16.verticalGap,
              SizedBox(
                width: 80.percentOf(context.screenWidth),
                child: Align(
                  alignment: context.locale.languageCode == "ar" ? Alignment.centerRight : Alignment.centerLeft,
                  child: RichText(
                    text: TextSpan(
                      text: "gender".tr(),
                      style: TextStyles.font12Regular.copyWith(color: context.whiteSecondary),
                      children: [
                        TextSpan(
                          text: " *",
                          style: TextStyle(color: context.mainOrange),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              8.verticalGap,
              SizedBox(
                width: 80.percentOf(context.screenWidth),
                child: BlocBuilder<SignUpGenderCubit, String>(
                  builder: (context, gender) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SignUpGenderWidget(AppStrings.male, isSelected: gender == AppStrings.male.toLowerCase()),
                        20.percentOf(context.screenWidth).horizontalGap,
                        SignUpGenderWidget(AppStrings.female, isSelected: gender == AppStrings.female.toLowerCase()),
                      ],
                    );
                  },
                ),
              ),
              16.verticalGap,
              AuthEmailFieldWidget(
                initValue: cubit.email,
                onChanged: (value) {
                  cubit.email = value ?? "";
                  if (cubit.stepOneIsTaped) cubit.stepOneFormKey.currentState?.validate();
                },
              ),
              16.verticalGap,
              AuthPasswordFieldWidget(
                "password".tr(),
                initValue: cubit.password,
                onChanged: (value) {
                  cubit.password = value ?? "";
                  if (cubit.stepOneIsTaped) cubit.stepOneFormKey.currentState?.validate();
                },
              ),
              16.verticalGap,
              AuthPasswordFieldWidget(
                "confirmPassword".tr(),
                initValue: cubit.repassword,
                confirmCondition: (value) => value != cubit.password,
                onChanged: (value) {
                  cubit.repassword = value ?? "";
                  if (cubit.stepOneIsTaped) cubit.stepOneFormKey.currentState?.validate();
                },
              ),
            ],
          ),
        ),
        12.verticalGap,
        CustomButton(formKey: cubit.stepOneFormKey, onValid: stepCubit.changeStep, onClick: () => cubit.stepOneIsTaped = true, title: "next".tr().toUpperCase()),
      ],
    );
  }
}

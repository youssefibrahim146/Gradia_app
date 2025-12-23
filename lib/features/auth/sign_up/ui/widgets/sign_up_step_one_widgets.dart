import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/core/widgets/auth_email_field_widget.dart';
import 'package:gradia/core/widgets/auth_password_field_widget.dart';
import 'package:gradia/core/widgets/custom_button.dart';
import 'package:gradia/core/widgets/text_form_field_widget.dart';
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
                    AppStrings.firstNameEn,
                    hint: "John",
                    initValue: cubit.firstNameEn,
                    formKey: cubit.stepOneFormKey,
                    isTaped: cubit.stepOneIsTaped,
                    onChanged: (value) => cubit.firstNameEn = value ?? "",
                  ),
                  8.horizontalGap,
                  SignUpNameFieldWidget(
                    AppStrings.lastNameEn,
                    hint: "Doe",
                    initValue: cubit.lastNameEn,
                    formKey: cubit.stepOneFormKey,
                    isTaped: cubit.stepOneIsTaped,
                    onChanged: (value) => cubit.lastNameEn = value ?? "",
                  ),
                ],
              ),
              16.verticalGap,
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SignUpNameFieldWidget(
                    AppStrings.lastNameAr,
                    hint: "دو",
                    isArabic: true,
                    initValue: cubit.lastNameAr,
                    formKey: cubit.stepOneFormKey,
                    isTaped: cubit.stepOneIsTaped,
                    onChanged: (value) => cubit.lastNameAr = value ?? "",
                  ),
                  8.horizontalGap,
                  SignUpNameFieldWidget(
                    AppStrings.firstNameAr,
                    hint: "جون",
                    isArabic: true,
                    initValue: cubit.firstNameAr,
                    formKey: cubit.stepOneFormKey,
                    isTaped: cubit.stepOneIsTaped,
                    onChanged: (value) => cubit.firstNameAr = value ?? "",
                  ),
                ],
              ),
              16.verticalGap,
              SizedBox(
                width: 80.percentOf(context.screenWidth),
                child: Column(
                  children: [
                    Directionality(
                      textDirection: TextDirection.ltr,
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: RichText(
                          text: TextSpan(
                            text: AppStrings.phoneNumber,
                            style: TextStyles.font12regular.copyWith(color: context.theme.textTheme.bodySmall?.color),
                            children: [
                              TextSpan(
                                text: " *",
                                style: TextStyle(color: ColorsManager.primary),
                              ),
                            ],
                          ),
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
                            initValue: cubit.phoneNumberCode.isEmpty ? null : cubit.phoneNumberCode,
                            onChanged: (value) {
                              cubit.phoneNumberCode = value ?? "";
                              if (cubit.stepOneIsTaped) cubit.stepOneFormKey.currentState?.validate();
                            },
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return "Country code is required";
                              } else if (value.length > 4) {
                                return "Country code must not exceed 4 characters";
                              } else if (!RegExp(r'^\+\d{1,3}$').hasMatch(value)) {
                                return "Enter a valid country code (e.g. +1, +20, +971)";
                              }
                              return null;
                            },
                          ),
                        ),
                        8.horizontalGap,
                        SizedBox(
                          width: 62.percentOf(context.screenWidth) - 4,
                          child: TextFormFieldWidget(
                            hintText: "123 456 7890",
                            keyboardType: TextInputType.phone,
                            initValue: cubit.phoneNumber.isEmpty ? null : cubit.phoneNumber,
                            onChanged: (value) {
                              cubit.phoneNumber = value ?? "";
                              if (cubit.stepOneIsTaped) cubit.stepOneFormKey.currentState?.validate();
                            },
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return "Phone number is required";
                              } else if (!RegExp(r'^\d+$').hasMatch(value)) {
                                return "Phone number must contain digits only";
                              } else if (value.length < 6) {
                                return "Phone number is too short";
                              } else if (value.length > 12) {
                                return "Phone number is too long";
                              }
                              return null;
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
                  alignment: Alignment.centerLeft,
                  child: RichText(
                    text: TextSpan(
                      text: AppStrings.gender,
                      style: TextStyles.font12regular.copyWith(color: context.theme.textTheme.bodySmall?.color),
                      children: [
                        TextSpan(
                          text: " *",
                          style: TextStyle(color: ColorsManager.primary),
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
              AuthEmailFieldWidget(isTaped: cubit.stepOneIsTaped, formKey: cubit.stepOneFormKey, initValue: cubit.email, onChanged: (value) => cubit.email = value ?? ""),
              16.verticalGap,
              AuthPasswordFieldWidget(AppStrings.password, initValue: cubit.password, isTaped: cubit.stepOneIsTaped, formKey: cubit.stepOneFormKey, onChanged: (value) => cubit.password = value ?? ""),
              16.verticalGap,
              AuthPasswordFieldWidget(
                AppStrings.confirmPassword,
                initValue: cubit.repassword,
                formKey: cubit.stepOneFormKey,
                isTaped: cubit.stepOneIsTaped,
                confirmCondition: (value) => value != cubit.password,
                onChanged: (value) => cubit.repassword = value ?? "",
              ),
            ],
          ),
        ),
        12.verticalGap,
        CustomButton(formKey: cubit.stepOneFormKey, onValid: stepCubit.changeStep, onClick: () => cubit.stepOneIsTaped = true, title: AppStrings.nextBottom),
      ],
    );
  }
}

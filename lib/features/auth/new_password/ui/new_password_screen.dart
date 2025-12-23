import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/core/widgets/auth_background_widget.dart';
import 'package:gradia/core/widgets/auth_bottom_hint.dart';
import 'package:gradia/core/widgets/custom_button.dart';
import 'package:gradia/core/widgets/text_form_field_with_title_widget.dart';
import 'package:gradia/features/auth/new_password/logic/new_password_cubit/new_password_cubit.dart';

class NewPasswordScreen extends StatelessWidget {
  const NewPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    NewPasswordCubit cubit = context.read<NewPasswordCubit>();
    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      body: Stack(
        children: [
          AuthBackgroundWidget(),
          BlocListener<NewPasswordCubit, NewPasswordState>(
            listener: (context, state) => state.whenOrNull(success: (_) => context.pop()),
            child: SingleChildScrollView(
              padding: 16.allEdgeInsets,
              child: Form(
                key: cubit.formKey,
                child: Center(
                  child: Column(
                    children: [
                      Hero(
                        tag: "splashLogo",
                        child: Image.asset(AppAssets.splash, width: 75.percentOf(context.screenWidth)),
                      ),
                      10.verticalGap,
                      Text(AppStrings.pleasefollownextstepsforPasswordReset, style: TextStyles.font12regular.copyWith(color: context.theme.textTheme.bodySmall?.color)),
                      16.verticalGap,
                      TextFormFieldWithTitleWidget(
                        AppStrings.password,
                        hintText: "********",
                        obscureText: true,
                        onChanged: (value) {
                          cubit.password = value ?? "";
                          if (cubit.isTaped) cubit.formKey.currentState?.validate();
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Password is required";
                          } else if (value.length > 24) {
                            return "Password must not exceed 24 characters";
                          } else if (value.length < 8) {
                            return "Password must be at least 8 characters";
                          } else if (!RegExp(r'[A-Z]').hasMatch(value)) {
                            return "Password must contain at least one uppercase letter";
                          } else if (!RegExp(r'[a-z]').hasMatch(value)) {
                            return "Password must contain at least one lowercase letter";
                          } else if (!RegExp(r'[0-9]').hasMatch(value)) {
                            return "Password must contain at least one number";
                          } else if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value)) {
                            return "Password must contain at least one special character";
                          }
                          return null;
                        },
                      ),
                      16.verticalGap,
                      TextFormFieldWithTitleWidget(
                        AppStrings.confirmPassword,
                        hintText: "********",
                        obscureText: true,
                        onChanged: (value) {
                          cubit.repassword = value ?? "";
                          if (cubit.isTaped) cubit.formKey.currentState?.validate();
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Password is required";
                          } else if (value.length > 24) {
                            return "Password must not exceed 24 characters";
                          } else if (value.length < 8) {
                            return "Password must be at least 8 characters";
                          } else if (!RegExp(r'[A-Z]').hasMatch(value)) {
                            return "Password must contain at least one uppercase letter";
                          } else if (!RegExp(r'[a-z]').hasMatch(value)) {
                            return "Password must contain at least one lowercase letter";
                          } else if (!RegExp(r'[0-9]').hasMatch(value)) {
                            return "Password must contain at least one number";
                          } else if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value)) {
                            return "Password must contain at least one special character";
                          } else if (value != cubit.password) {
                            return "Confirm password not match";
                          }
                          return null;
                        },
                      ),
                      12.verticalGap,
                      BlocBuilder<NewPasswordCubit, NewPasswordState>(
                        builder: (context, state) {
                          return CustomButton(
                            formKey: cubit.formKey,
                            onValid: () => cubit.newPassword(),
                            onClick: () => cubit.isTaped = true,
                            title: state.maybeWhen(
                              orElse: () => AppStrings.changeButton,
                              loading: () => Padding(
                                padding: 8.allEdgeInsets,
                                child: CircularProgressIndicator(color: ColorsManager.white),
                              ),
                            ),
                          );
                        },
                      ),
                      16.verticalGap,
                      AuthBottomHint(hint: AppStrings.rememberPassword, link: AppStrings.logIn, onLinkTap: () => context.pop()),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

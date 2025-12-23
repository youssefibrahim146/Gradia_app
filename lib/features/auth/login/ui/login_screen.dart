import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/Router/route_string.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/constants/app_string.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/core/widgets/auth_background_widget.dart';
import 'package:gradia/core/widgets/auth_bottom_hint.dart';
import 'package:gradia/core/widgets/custom_button.dart';
import 'package:gradia/core/widgets/text_form_field_with_title_widget.dart';
import 'package:gradia/features/auth/login/logic/login_cubit/login_cubit.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    LoginCubit cubit = context.read<LoginCubit>();
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: context.theme.scaffoldBackgroundColor,
      body: Stack(
        children: [
          AuthBackgroundWidget(),
          BlocListener<LoginCubit, LoginState>(
            listener: (context, state) => state.whenOrNull(success: (_) => context.pushNamedAndRemoveUntil(StringRoute.home, predicate: (_) => false)),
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
                      Text(AppStrings.welcometoGradia, style: TextStyles.font16Bold.copyWith(color: context.theme.textTheme.bodySmall?.color)),
                      4.verticalGap,
                      Text(AppStrings.pleaseLogInUsingTheBelowForm, style: TextStyles.font12regular.copyWith(color: context.theme.textTheme.bodySmall?.color)),
                      16.verticalGap,
                      Text(AppStrings.loginAsStudent, style: TextStyles.font15semiBold.copyWith(color: ColorsManager.primary)),
                      16.verticalGap,
                      TextFormFieldWithTitleWidget(
                        AppStrings.email,
                        hintText: "example@gmail.com",
                        onChanged: (value) {
                          cubit.email = value ?? "";
                          if (cubit.isTaped) cubit.formKey.currentState?.validate();
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Email is required";
                          } else if (value.length > 254) {
                            return "Email must not exceed 254 characters";
                          } else if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$').hasMatch(value)) {
                            return "Please enter a valid email address";
                          }
                          return null;
                        },
                      ),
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
                      5.verticalGap,
                      SizedBox(
                        width: 80.percentOf(context.screenWidth),
                        child: Align(
                          alignment: AlignmentGeometry.centerRight,
                          child: InkWell(
                            onTap: () => context.pushNamed(StringRoute.forgetPassword),
                            child: Text(AppStrings.forgetYourPassword, style: TextStyles.font10regular.copyWith(color: ColorsManager.orange)),
                          ),
                        ),
                      ),
                      12.verticalGap,
                      BlocBuilder<LoginCubit, LoginState>(
                        builder: (context, state) {
                          return CustomButton(
                            formKey: cubit.formKey,
                            onValid: () => cubit.login(),
                            onClick: () => cubit.isTaped = true,
                            title: state.maybeWhen(
                              orElse: () => AppStrings.login,
                              loading: () => Padding(
                                padding: 8.allEdgeInsets,
                                child: CircularProgressIndicator(color: ColorsManager.white),
                              ),
                            ),
                          );
                        },
                      ),
                      16.verticalGap,
                      AuthBottomHint(hint: AppStrings.dontHaveAccount, link: AppStrings.signUp, onLinkTap: () => context.pushReplacementNamed(StringRoute.signUp)),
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

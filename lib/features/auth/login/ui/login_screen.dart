import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/Router/route_string.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/utils/constants/app_text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/core/utils/extensions/string_extension.dart';
import 'package:gradia/core/widgets/auth_background_widget.dart';
import 'package:gradia/core/widgets/auth_bottom_hint.dart';
import 'package:gradia/core/widgets/auth_email_field_widget.dart';
import 'package:gradia/core/widgets/auth_password_field_widget.dart';
import 'package:gradia/core/widgets/custom_button.dart';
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
            listener: (context, state) => state.whenOrNull(
              failure: (message) => message.showToast,
              success: (_) => context.pushNamedAndRemoveUntil(StringRoute.home, predicate: (_) => false),
            ),
            child: SingleChildScrollView(
              padding: 16.allEdgeInsets,
              child: Form(
                key: cubit.formKey,
                child: Column(
                  children: [
                    Hero(
                      tag: "splashLogo",
                      child: Image.asset(AppAssets.splash, width: 75.percentOf(context.screenWidth)),
                    ),
                    10.verticalGap,
                    Text(AppStrings.welcometoGradia, style: AppTextStyles.font16Bold.copyWith(color: context.theme.textTheme.bodySmall?.color)),
                    4.verticalGap,
                    Text(AppStrings.pleaseLogInUsingTheBelowForm, style: AppTextStyles.font12Regular.copyWith(color: context.theme.textTheme.bodySmall?.color)),
                    16.verticalGap,
                    Text(AppStrings.loginAsStudent, style: AppTextStyles.font14SemiBold.copyWith(color: ColorsManager.primary)),
                    16.verticalGap,
                    AuthEmailFieldWidget(isTaped: cubit.isTaped, formKey: cubit.formKey, initValue: cubit.email, onChanged: (value) => cubit.email = value ?? ""),
                    16.verticalGap,
                    AuthPasswordFieldWidget(AppStrings.password, formKey: cubit.formKey, isTaped: cubit.isTaped, initValue: cubit.password, onChanged: (value) => cubit.password = value ?? ""),
                    5.verticalGap,
                    SizedBox(
                      width: 80.percentOf(context.screenWidth),
                      child: Align(
                        alignment: AlignmentGeometry.centerRight,
                        child: InkWell(
                          onTap: () => context.pushNamed(StringRoute.forgetPassword),
                          child: Text(AppStrings.forgetYourPassword, style: AppTextStyles.font10Regular.copyWith(color: ColorsManager.orange)),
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
        ],
      ),
    );
  }
}

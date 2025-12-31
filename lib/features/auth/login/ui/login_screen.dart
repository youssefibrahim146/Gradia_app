import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/Router/routes.dart';
import 'package:gradia/core/shared/widgets/auth_background_widget.dart';
import 'package:gradia/core/shared/widgets/auth_bottom_hint.dart';
import 'package:gradia/core/shared/widgets/auth_email_field_widget.dart';
import 'package:gradia/core/shared/widgets/auth_password_field_widget.dart';
import 'package:gradia/core/shared/widgets/custom_button.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/core/utils/extensions/string_extension.dart';
import 'package:gradia/features/auth/login/logic/login_cubit/login_cubit.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    LoginCubit cubit = context.read<LoginCubit>();
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: context.theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Stack(
          children: [
            AuthBackgroundWidget(),
            BlocListener<LoginCubit, LoginState>(
              listener: (context, state) => state.whenOrNull(failure: (message) => message.showToast, success: (_) => context.toNamedAndRemoveAll(Routes.splash)),
              child: Center(
                child: SingleChildScrollView(
                  padding: 16.allEdgeInsets,
                  child: Form(
                    key: cubit.formKey,
                    child: Column(
                      children: [
                        Hero(
                          tag: "logo",
                          child: Image.asset(context.isDark ? AppAssets.logoDark : AppAssets.logoLight, width: 75.percentOf(context.screenWidth)),
                        ),
                        16.verticalGap,
                        Text("welcomeToGradia".tr(), style: TextStyles.font16Bold.copyWith(color: context.whiteSecondary)),
                        4.verticalGap,
                        Text("pleaseLoginUsingTheBelowForm".tr(), style: TextStyles.font12Regular.copyWith(color: context.whiteSecondary)),
                        16.verticalGap,
                        Text("loginAsStudent".tr(), style: TextStyles.font14SemiBold.copyWith(color: context.mainOrange)),
                        16.verticalGap,
                        AuthEmailFieldWidget(
                          initValue: cubit.email,
                          onChanged: (value) {
                            cubit.email = value ?? "";
                            if (cubit.isTaped) cubit.formKey.currentState?.validate();
                          },
                        ),
                        16.verticalGap,
                        AuthPasswordFieldWidget(
                          "password".tr(),
                          initValue: cubit.password,
                          onChanged: (value) {
                            cubit.password = value ?? "";
                            if (cubit.isTaped) cubit.formKey.currentState?.validate();
                          },
                        ),
                        5.verticalGap,
                        SizedBox(
                          width: 80.percentOf(context.screenWidth),
                          child: Align(
                            alignment: context.locale.languageCode == "ar" ? Alignment.centerLeft : Alignment.centerRight,
                            child: InkWell(
                              onTap: () => context.toNamed(Routes.forgetPassword),
                              child: Text("forgetYourPassword".tr(), style: TextStyles.font10Regular.copyWith(color: context.mainOrange)),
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
                                orElse: () => "login".tr().toUpperCase(),
                                loading: () => Padding(
                                  padding: 8.allEdgeInsets,
                                  child: CircularProgressIndicator(color: context.mainWhite),
                                ),
                              ),
                            );
                          },
                        ),
                        16.verticalGap,
                        AuthBottomHint(hint: "doNotHaveAccount".tr(), link: "signUp".tr(), onLinkTap: () => context.replaceWithNamed(Routes.signUp)),
                        AuthBottomHint(withTag: false, hint: "haveUnverifiedAccount".tr(), link: "verify".tr(), onLinkTap: () => context.toNamed(Routes.verifyAccount)),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

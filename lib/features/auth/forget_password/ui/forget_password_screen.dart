import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/Router/routes.dart';
import 'package:gradia/core/shared/widgets/auth_background_widget.dart';
import 'package:gradia/core/shared/widgets/auth_bottom_hint.dart';
import 'package:gradia/core/shared/widgets/auth_email_field_widget.dart';
import 'package:gradia/core/shared/widgets/custom_button.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/core/utils/extensions/string_extension.dart';
import 'package:gradia/features/auth/forget_password/logic/forget_password_cubit/forget_password_cubit.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  @override
  Widget build(BuildContext context) {
    ForgetPasswordCubit cubit = context.read<ForgetPasswordCubit>();
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: context.theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Stack(
          children: [
            AuthBackgroundWidget(),
            BlocListener<ForgetPasswordCubit, ForgetPasswordState>(
              listener: (context, state) => state.whenOrNull(
                failure: (message) => message.showToast,
                success: (_) => context.replaceWithNamed(Routes.verification, args: [cubit.email, Routes.newPassword]),
              ),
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
                        10.verticalGap,
                        Text(AppStrings.forgetPassword, style: TextStyles.font16Bold.copyWith(color: context.whiteSecondary)),
                        4.verticalGap,
                        Text(AppStrings.pleasefollownextstepsforPasswordReset, style: TextStyles.font12Regular.copyWith(color: context.whiteSecondary)),
                        16.verticalGap,
                        AuthEmailFieldWidget(
                          initValue: cubit.email,
                          onChanged: (value) {
                            cubit.email = value ?? "";
                            if (cubit.isTaped) cubit.formKey.currentState?.validate();
                          },
                        ),
                        12.verticalGap,
                        BlocBuilder<ForgetPasswordCubit, ForgetPasswordState>(
                          builder: (context, state) {
                            return CustomButton(
                              formKey: cubit.formKey,
                              onClick: () => cubit.isTaped = true,
                              onValid: () => cubit.forgetPassword(),
                              title: state.maybeWhen(
                                orElse: () => AppStrings.nextBottom,
                                loading: () => Padding(
                                  padding: 8.allEdgeInsets,
                                  child: CircularProgressIndicator(color: context.mainWhite),
                                ),
                              ),
                            );
                          },
                        ),
                        16.verticalGap,
                        AuthBottomHint(hint: AppStrings.rememberPassword, link: AppStrings.logIn, onLinkTap: () => context.back()),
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

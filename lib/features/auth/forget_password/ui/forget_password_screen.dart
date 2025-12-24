import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/Router/route_string.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/utils/constants/app_text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/core/utils/extensions/string_extension.dart';
import 'package:gradia/core/widgets/auth_background_widget.dart';
import 'package:gradia/core/widgets/auth_bottom_hint.dart';
import 'package:gradia/core/widgets/auth_email_field_widget.dart';
import 'package:gradia/core/widgets/custom_button.dart';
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
      body: Stack(
        children: [
          AuthBackgroundWidget(),
          BlocListener<ForgetPasswordCubit, ForgetPasswordState>(
            listener: (context, state) => state.whenOrNull(
              failure: (message) => message.showToast,
              success: (_) => context.pushReplacementNamed(StringRoute.verification, arguments: [cubit.email, StringRoute.newPassword]),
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
                    Text(AppStrings.forgetPassword, style: AppTextStyles.font16Bold.copyWith(color: context.theme.textTheme.bodySmall?.color)),
                    4.verticalGap,
                    Text(AppStrings.pleasefollownextstepsforPasswordReset, style: AppTextStyles.font12Regular.copyWith(color: context.theme.textTheme.bodySmall?.color)),
                    16.verticalGap,
                    AuthEmailFieldWidget(isTaped: cubit.isTaped, formKey: cubit.formKey, initValue: cubit.email, onChanged: (value) => cubit.email = value ?? ""),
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
        ],
      ),
    );
  }
}

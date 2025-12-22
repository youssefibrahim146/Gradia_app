import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/Router/route_string.dart';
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
import 'package:gradia/features/forget_password/logic/forget_password_cubit/forget_password_cubit.dart';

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
            listener: (context, state) {
              state.whenOrNull(success: (_) => context.pop());
            },
            child: SingleChildScrollView(
              child: Form(
                key: cubit.formKey,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Center(
                    child: Column(
                      children: [
                        Hero(tag: "splashLogo", child: Image.asset(AppAssets.splash, height: 200, width: 300)),
                        10.verticalGap,
                        Text(AppStrings.forgetPassword, style: TextStyles.font16Bold.copyWith(color: context.theme.textTheme.bodySmall?.color)),
                        4.verticalGap,
                        Text(AppStrings.pleasefollownextstepsforPasswordReset, style: TextStyles.font12regular.copyWith(color: context.theme.textTheme.bodySmall?.color)),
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
                        12.verticalGap,
                        BlocBuilder<ForgetPasswordCubit, ForgetPasswordState>(
                          builder: (context, state) {
                            return CustomButton(
                              formKey: cubit.formKey,
                              onClick: () => cubit.isTaped = true,
                              onValid: () => context.pushNamed(StringRoute.verification),
                              title: state.maybeWhen(
                                orElse: () => AppStrings.nextbottom,
                                loading: () => Padding(
                                  padding: 8.allEdgeInsets,
                                  child: CircularProgressIndicator(color: ColorsManager.white),
                                ),
                              ),
                            );
                          },
                        ),
                        16.margin,
                        AuthBottomHint(hint: AppStrings.rememberPassword, link: AppStrings.logIn, onLinkTap: () => context.pushReplacementNamed(StringRoute.login)),
                      ],
                    ),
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

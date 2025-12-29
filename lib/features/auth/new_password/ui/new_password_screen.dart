import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/shared/widgets/auth_background_widget.dart';
import 'package:gradia/core/shared/widgets/auth_bottom_hint.dart';
import 'package:gradia/core/shared/widgets/auth_password_field_widget.dart';
import 'package:gradia/core/shared/widgets/custom_button.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/core/utils/extensions/string_extension.dart';
import 'package:gradia/features/auth/new_password/logic/new_password_cubit/new_password_cubit.dart';

class NewPasswordScreen extends StatelessWidget {
  const NewPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    NewPasswordCubit cubit = context.read<NewPasswordCubit>();
    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Stack(
          children: [
            AuthBackgroundWidget(),
            BlocListener<NewPasswordCubit, NewPasswordState>(
              listener: (context, state) => state.whenOrNull(failure: (message) => message.showToast, success: (_) => context.back()),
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
                        Text(AppStrings.pleasefollownextstepsforPasswordReset, style: TextStyles.font12Regular.copyWith(color: context.whiteSecondary)),
                        16.verticalGap,
                        AuthPasswordFieldWidget(
                          AppStrings.password,
                          initValue: cubit.password,
                          onChanged: (value) {
                            cubit.password = value ?? "";
                            if (cubit.isTaped) cubit.formKey.currentState?.validate();
                          },
                        ),
                        16.verticalGap,
                        AuthPasswordFieldWidget(
                          AppStrings.confirmPassword,
                          initValue: cubit.repassword,
                          confirmCondition: (value) => value != cubit.password,
                          onChanged: (value) {
                            cubit.repassword = value ?? "";
                            if (cubit.isTaped) cubit.formKey.currentState?.validate();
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

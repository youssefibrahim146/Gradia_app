import 'package:easy_localization/easy_localization.dart';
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
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/core/utils/extensions/string_extension.dart';
import 'package:gradia/features/auth/verify_account/logic/verify_account_cubit/verify_account_cubit.dart';

class VerifyAccountScreen extends StatelessWidget {
  const VerifyAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    VerifyAccountCubit cubit = context.read<VerifyAccountCubit>();
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: context.theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Stack(
          children: [
            AuthBackgroundWidget(),
            BlocListener<VerifyAccountCubit, VerifyAccountState>(
              listener: (context, state) => state.whenOrNull(
                failure: (message) => message.showToast,
                success: () => context.replaceWithNamed(Routes.verification, args: [cubit.email, Routes.login]),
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
                        16.verticalGap,
                        Text("pleaseFollowNextStepsForAccountVerification".tr(), style: TextStyles.font12Regular.copyWith(color: context.whiteSecondary)),
                        16.verticalGap,
                        AuthEmailFieldWidget(
                          initValue: cubit.email,
                          onChanged: (value) {
                            cubit.email = value ?? "";
                            if (cubit.isTaped) cubit.formKey.currentState?.validate();
                          },
                        ),
                        12.verticalGap,
                        BlocBuilder<VerifyAccountCubit, VerifyAccountState>(
                          builder: (context, state) {
                            return CustomButton(
                              formKey: cubit.formKey,
                              onValid: () => cubit.sendCode(),
                              onClick: () => cubit.isTaped = true,
                              title: state.maybeWhen(
                                orElse: () => "send".tr().toUpperCase(),
                                loading: () => Padding(
                                  padding: 8.allEdgeInsets,
                                  child: CircularProgressIndicator(color: context.mainWhite),
                                ),
                              ),
                            );
                          },
                        ),
                        16.verticalGap,
                        AuthBottomHint(hint: "accountVerified".tr(), link: "login".tr(), onLinkTap: () => context.back()),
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

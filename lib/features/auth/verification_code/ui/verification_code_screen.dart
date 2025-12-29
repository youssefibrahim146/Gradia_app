import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/shared/widgets/auth_background_widget.dart';
import 'package:gradia/core/shared/widgets/auth_bottom_hint.dart';
import 'package:gradia/core/shared/widgets/custom_button.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/core/utils/extensions/string_extension.dart';
import 'package:gradia/features/auth/verification_code/data/models/verification_code_request_model.dart';
import 'package:gradia/features/auth/verification_code/logic/verification_code_cubit/verification_code_cubit.dart';
import 'package:pinput/pinput.dart';

class VerificationCodeScreen extends StatelessWidget {
  final String nextScreen;

  const VerificationCodeScreen({required this.nextScreen, super.key});

  @override
  Widget build(BuildContext context) {
    VerificationCodeCubit cubit = context.read<VerificationCodeCubit>();
    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Stack(
          children: [
            AuthBackgroundWidget(),
            BlocListener<VerificationCodeCubit, VerificationCodeState>(
              listener: (context, state) => state.whenOrNull(
                failure: (message) => message.showToast,
                success: (_) => context.replaceWithNamed(
                  nextScreen,
                  args: VerificationCodeRequestModel(otp: cubit.otp, email: cubit.email),
                ),
              ),
              child: Center(
                child: SingleChildScrollView(
                  padding: 16.allEdgeInsets,
                  child: Column(
                    children: [
                      Hero(
                        tag: "logo",
                        child: Image.asset(context.isDark ? AppAssets.logoDark : AppAssets.logoLight, width: 75.percentOf(context.screenWidth)),
                      ),
                      16.verticalGap,
                      Text(AppStrings.forgetPassword, style: TextStyles.font16Bold.copyWith(color: context.whiteSecondary)),
                      4.verticalGap,
                      Text(AppStrings.pleasefollownextstepsforPasswordReset, style: TextStyles.font12Regular.copyWith(color: context.whiteSecondary)),
                      16.verticalGap,
                      Align(
                        alignment: Alignment.topLeft,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 0),
                          child: Text(AppStrings.otpVerificationCode, style: TextStyles.font12Regular.copyWith(color: context.whiteSecondary)),
                        ),
                      ),
                      16.verticalGap,
                      Pinput(
                        length: 5,
                        defaultPinTheme: PinTheme(
                          width: 38,
                          height: 50,
                          textStyle: TextStyles.font20SemiBold.copyWith(color: context.mainOrange),
                          decoration: BoxDecoration(
                            borderRadius: 3.allBorderRadius,
                            border: Border.all(color: context.border),
                          ),
                        ),
                        onChanged: (pin) {
                          cubit.otp = pin;
                        },
                        onCompleted: (pin) {
                          cubit.otp = pin;
                          context.hideKeyboard;
                        },
                      ),
                      16.verticalGap,
                      SizedBox(
                        width: 50.percentOf(context.screenWidth),
                        child: Text(
                          AppStrings.wevesentavalidationcodetoyouremailenterthecodetoproceed,
                          textAlign: TextAlign.center,
                          style: TextStyles.font12Regular.copyWith(color: context.mainOrange),
                        ),
                      ),
                      12.verticalGap,
                      BlocBuilder<VerificationCodeCubit, VerificationCodeState>(
                        builder: (context, state) {
                          return CustomButton(
                            onValid: () => cubit.verifyCode(),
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
          ],
        ),
      ),
    );
  }
}

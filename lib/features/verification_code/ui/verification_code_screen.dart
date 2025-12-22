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
import 'package:gradia/features/verification_code/data/models/verification_code_request_model.dart';
import 'package:gradia/features/verification_code/logic/verification_code_cubit/verification_code_cubit.dart';
import 'package:pinput/pinput.dart';

class VerificationCodeScreen extends StatefulWidget {
  const VerificationCodeScreen({super.key});

  @override
  State<VerificationCodeScreen> createState() => _VerificationCodeScreenState();
}

class _VerificationCodeScreenState extends State<VerificationCodeScreen> {
  @override
  Widget build(BuildContext context) {
    VerificationCodeCubit cubit = context.read<VerificationCodeCubit>();
    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      body: Stack(
        children: [
          AuthBackgroundWidget(),
          BlocListener<VerificationCodeCubit, VerificationCodeState>(
            listener: (context, state) => state.whenOrNull(
              success: (_) => context.pushReplacementNamed(
                StringRoute.newPassword,
                arguments: VerificationCodeRequestModel(otp: cubit.otp, email: cubit.email),
              ),
            ),
            child: SingleChildScrollView(
              padding: 16.allEdgeInsets,
              child: Center(
                child: Column(
                  children: [
                    Hero(tag: "splashLogo", child: Image.asset(AppAssets.splash, height: 200, width: 300)),
                    10.verticalGap,
                    Text(AppStrings.forgetPassword, style: TextStyles.font16Bold.copyWith(color: context.theme.textTheme.bodySmall?.color)),
                    4.verticalGap,
                    Text(AppStrings.pleasefollownextstepsforPasswordReset, style: TextStyles.font12regular.copyWith(color: context.theme.textTheme.bodySmall?.color)),
                    16.verticalGap,
                    Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 0),
                        child: Text(AppStrings.otpVerificationCode, style: TextStyles.font12regular.copyWith(color: context.theme.textTheme.bodySmall?.color)),
                      ),
                    ),
                    16.verticalGap,
                    Pinput(
                      length: 6,
                      defaultPinTheme: PinTheme(
                        width: 38,
                        height: 50,
                        textStyle: TextStyles.font20SemiBold.copyWith(color: ColorsManager.primary),
                        decoration: BoxDecoration(
                          borderRadius: 3.allBorderRadius,
                          border: Border.all(color: ColorsManager.lightGray),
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
                        style: TextStyles.font12regular.copyWith(color: ColorsManager.binkorange),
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

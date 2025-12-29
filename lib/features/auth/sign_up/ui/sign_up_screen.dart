import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/Router/routes.dart';
import 'package:gradia/core/shared/widgets/auth_background_widget.dart';
import 'package:gradia/core/shared/widgets/auth_bottom_hint.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/core/utils/extensions/string_extension.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_cubit/sign_up_cubit.dart';
import 'package:gradia/features/auth/sign_up/logic/sign_up_step_cubit/sign_up_step_cubit.dart';
import 'package:gradia/features/auth/sign_up/ui/widgets/sign_up_step_one_widgets.dart';
import 'package:gradia/features/auth/sign_up/ui/widgets/sign_up_step_two_widgets.dart';
import 'package:gradia/features/auth/sign_up/ui/widgets/sign_up_stepper_widget.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SignUpCubit cubit = context.read<SignUpCubit>();
    SignUpStepCubit stepCubit = context.read<SignUpStepCubit>();
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: context.theme.scaffoldBackgroundColor,
      body: BlocListener<SignUpCubit, SignUpState>(
        listener: (context, state) => state.whenOrNull(
          failure: (message) => message.showToast,
          success: (_) => context.replaceWithNamed(Routes.verification, args: [cubit.email, Routes.login]),
        ),
        child: PopScope(
          canPop: false,
          onPopInvokedWithResult: (_, __) => stepCubit.checkForPop(context),
          child: SafeArea(
            child: Stack(
              children: [
                AuthBackgroundWidget(),
                Center(
                  child: SingleChildScrollView(
                    padding: 16.allEdgeInsets,
                    child: Column(
                      children: [
                        Hero(
                          tag: "logo",
                          child: Image.asset(context.isDark ? AppAssets.logoDark : AppAssets.logoLight, width: 75.percentOf(context.screenWidth)),
                        ),
                        16.verticalGap,
                        Text(AppStrings.createGradiaAccount, style: TextStyles.font16Bold.copyWith(color: context.whiteSecondary)),
                        4.verticalGap,
                        Text(AppStrings.pleaseCreateAccountByFillingRequiredData, style: TextStyles.font12Regular.copyWith(color: context.whiteSecondary)),
                        16.verticalGap,
                        BlocBuilder<SignUpStepCubit, SignUpStepState>(
                          builder: (context, state) {
                            return Column(
                              children: [
                                SignUpStepperWidget(),
                                16.verticalGap,
                                AnimatedSwitcher(
                                  duration: 1.sec,
                                  switchInCurve: Curves.easeInOut,
                                  switchOutCurve: Curves.easeInOut,
                                  transitionBuilder: (child, animation) {
                                    return FadeTransition(
                                      opacity: animation,
                                      child: SizeTransition(sizeFactor: animation, axisAlignment: 0.0, child: child),
                                    );
                                  },
                                  child: state.when(stepOne: () => SignUpStepOneWidgets(), stepTwo: () => SignUpStepTwoWidgets()),
                                ),
                              ],
                            );
                          },
                        ),
                        16.verticalGap,
                        AuthBottomHint(hint: AppStrings.haveAccount, link: AppStrings.logIn, onLinkTap: () => context.replaceWithNamed(Routes.login)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:gradia/core/Router/route_string.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';
import 'package:gradia/core/widgets/custom_button.dart';
import 'package:gradia/features/verification_code/presentation/view/widgets/header_verification_widget.dart';
import 'package:gradia/features/verification_code/presentation/view/widgets/verification_widget.dart';
import 'package:pinput/pinput.dart';

class VerificationScreen extends StatefulWidget {
  const VerificationScreen({super.key});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  final TextEditingController pinController = TextEditingController();

  @override
  void dispose() {
    pinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 38,
      height: 41,
      textStyle: TextStyles.font20SemiBold.copyWith(
        color: ColorsManager.primary,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(3),
        border: Border.all(color: ColorsManager.lightGray),
      ),
    );
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: Column(
              children: [
                HeaderVerificationWidget(),
                16.margin,
                Pinput(
                  controller: pinController,
                  length: 6,
                  defaultPinTheme: defaultPinTheme,

                  onCompleted: (pin) {
                    pinController.text = pin;
                  },
                ),
                16.margin,
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 70),
                  child: Align(
                    alignment: Alignment.center,
                    child: Text(
                      AppStrings
                          .wevesentavalidationcodetoyouremailenterthecodetoproceed,
                      style: TextStyles.font12regular.copyWith(
                        color: ColorsManager.binkorange,
                      ),
                    ),
                  ),
                ),
                16.margin,
                CustomButton(
                  text: AppStrings.nextbottom,
                  width: 340,
                  onValid: () {
                    context.pushNamed(StringRoute.newPassword);
                  },
                ),
                16.margin,
                VerificationWidget(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

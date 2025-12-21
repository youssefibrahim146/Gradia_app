import 'package:flutter/material.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';

class PaymentMethodWidget extends StatelessWidget {
  const PaymentMethodWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: GestureDetector(
        onTap: () {},
        child: Text.rich(
          TextSpan(
            text: AppStrings.wanttochangeremoveCard,
            children: [
              TextSpan(
                text: AppStrings.presshere,
                style: TextStyles.font10Bold.copyWith(
                  color: ColorsManager.primary,
                ),
              ),
            ],
          ),
          style: TextStyles.font10Bold.copyWith(color: ColorsManager.black),
        ),
      ),
    );
  }
}

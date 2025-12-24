import 'package:flutter/material.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/utils/constants/app_text_styles.dart';

class PaymentMethodWidget extends StatelessWidget {
  const PaymentMethodWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: InkWell(
        onTap: () {},
        child: Text.rich(
          TextSpan(
            text: AppStrings.wanttochangeremoveCard,
            children: [
              TextSpan(
                text: AppStrings.presshere,
                style: AppTextStyles.font10Bold.copyWith(color: ColorsManager.primary),
              ),
            ],
          ),
          style: AppTextStyles.font10Bold.copyWith(color: ColorsManager.black),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/utils/constants/app_text_styles.dart';

class PaymentCenterWidget extends StatelessWidget {
  const PaymentCenterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,

        children: [
          Text(AppStrings.youwanttoaddanothercard, style: AppTextStyles.font10Bold.copyWith(fontSize: 20, color: ColorsManager.secondary)),
          6.margin,
          Text(AppStrings.selectPaymentsOptions, style: AppTextStyles.font10Bold.copyWith(fontSize: 15, color: ColorsManager.secondary)),
        ],
      ),
    );
  }
}

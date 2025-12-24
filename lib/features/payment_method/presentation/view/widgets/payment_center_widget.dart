import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';

class PaymentCenterWidget extends StatelessWidget {
  const PaymentCenterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,

        children: [
          Text(AppStrings.youwanttoaddanothercard, style: TextStyles.font10Bold.copyWith(fontSize: 20, color: ColorsManager.secondary)),
          6.verticalGap,
          Text(AppStrings.selectPaymentsOptions, style: TextStyles.font10Bold.copyWith(fontSize: 15, color: ColorsManager.secondary)),
        ],
      ),
    );
  }
}

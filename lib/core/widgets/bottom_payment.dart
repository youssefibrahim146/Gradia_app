import 'package:flutter/material.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/utils/constants/app_text_styles.dart';

class BottomPayment extends StatelessWidget {
  const BottomPayment({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Center(
          child: Text(AppStrings.toHelpCenter, style: AppTextStyles.font12Bold.copyWith(color: theme.textTheme.bodySmall?.color)),
        ),
        Center(
          child: Text(
            AppStrings.technicalSupport,
            style: AppTextStyles.font12Bold.copyWith(color: ColorsManager.primary, decoration: TextDecoration.underline, decorationColor: ColorsManager.primary, decorationThickness: 1.8),
          ),
        ),
      ],
    );
  }
}

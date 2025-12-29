import 'package:flutter/material.dart';
import 'package:gradia/core/theming/app_colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';

class BottomPayment extends StatelessWidget {
  const BottomPayment({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Center(
          child: Text(AppStrings.toHelpCenter, style: TextStyles.font12Bold.copyWith(color: theme.textTheme.bodySmall?.color)),
        ),
        Center(
          child: Text(
            AppStrings.technicalSupport,
            style: TextStyles.font12Bold.copyWith(color: AppColors.primary, decoration: TextDecoration.underline, decorationColor: AppColors.primary, decorationThickness: 1.8),
          ),
        ),
      ],
    );
  }
}

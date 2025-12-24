import 'package:flutter/material.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/utils/constants/app_text_styles.dart';

class BottomCourse extends StatelessWidget {
  const BottomCourse({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Center(
          child: Text(AppStrings.inCaseIfYouAlreadyBuyCoursesAndNotShownHere, style: AppTextStyles.font12Medium.copyWith(color: ColorsManager.primary)),
        ),
        4.margin,
        Row(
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
        ),
      ],
    );
  }
}

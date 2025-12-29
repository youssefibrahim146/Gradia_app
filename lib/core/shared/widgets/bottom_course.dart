import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/theming/app_colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';

class BottomCourse extends StatelessWidget {
  const BottomCourse({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Center(
          child: Text(AppStrings.inCaseIfYouAlreadyBuyCoursesAndNotShownHere, style: TextStyles.font12Medium.copyWith(color: AppColors.primary)),
        ),
        4.verticalGap,
        Row(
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
        ),
      ],
    );
  }
}

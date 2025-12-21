import 'package:flutter/material.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';
import 'package:gradia/core/widgets/custom_button.dart';

class CourseWidget extends StatelessWidget {
  const CourseWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.caseAddSpecificCourse,
          style: TextStyles.font12Bold.copyWith(color: ColorsManager.primary),
        ),
        12.margin,
        Center(
          child: CustomButton(
            width: 340,
            text: AppStrings.addCourse,
            textColor: ColorsManager.secondary,
          ),
        ),

        30.margin,

        Center(
          child: Container(
            margin: const EdgeInsets.only(top: 12),
            width: 235,
            height: 3,
            decoration: BoxDecoration(
              color: ColorsManager.primaryTransparent,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ),
        30.margin,
        Padding(
          padding: const EdgeInsets.only(left: 8),
          child: Text(
            AppStrings.previousCompletedCourses,
            style: TextStyles.font15semiBold.copyWith(
              color: theme.textTheme.bodySmall?.color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}

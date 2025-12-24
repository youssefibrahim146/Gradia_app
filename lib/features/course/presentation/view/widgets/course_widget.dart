import 'package:flutter/material.dart';
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/Router/routes.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';
import 'package:gradia/core/shared/widgets/custom_button.dart';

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
        12.verticalGap,
        Center(
          child: CustomButton(
            width: 340,
            title: AppStrings.addCourse,
            textColor: ColorsManager.secondary,
            onValid: () {
              context.toNamed(Routes.exploreCourses);
            },
          ),
        ),

        30.verticalGap,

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
        30.verticalGap,
        Padding(
          padding: const EdgeInsets.only(left: 8),
          child: Text(
            AppStrings.previousCompletedCourses,
            style: TextStyles.font14SemiBold.copyWith(
              color: theme.textTheme.bodySmall?.color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}

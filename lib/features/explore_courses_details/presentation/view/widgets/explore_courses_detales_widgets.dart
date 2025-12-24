import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';
import 'package:gradia/features/explore_courses/data/model/explore_courses_model.dart';

class ExploreCoursesDetalesWidgets extends StatelessWidget {
  const ExploreCoursesDetalesWidgets({super.key, required this.course});

  final CourseModel course;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 170,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: ColorsManager.primary, width: 5),
          ),
          child: Center(
            child: Text(
              course.code,
              style: TextStyles.font20ExtraBold.copyWith(fontWeight: FontWeight.bold, color: ColorsManager.secondary),
            ),
          ),
        ),

        18.verticalGap,

        Text(
          AppStrings.courseCode,
          style: TextStyles.font14SemiBold.copyWith(fontWeight: FontWeight.bold, color: ColorsManager.black),
        ),
        8.verticalGap,

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            RichText(
              text: TextSpan(
                text: '# ',
                style: TextStyles.font20SemiBold.copyWith(fontWeight: FontWeight.bold, color: ColorsManager.primary),
                children: [
                  TextSpan(
                    text: course.code,
                    style: TextStyles.font20SemiBold.copyWith(fontWeight: FontWeight.bold, color: ColorsManager.black),
                  ),
                ],
              ),
            ),
          ],
        ),

        14.verticalGap,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50),
          child: Divider(color: theme.colorScheme.primary),
        ),

        10.verticalGap,
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(AppAssets.user),
            8.horizontalGap,
            Text(
              AppStrings.teacherID,
              style: TextStyles.font14SemiBold.copyWith(fontWeight: FontWeight.bold, color: ColorsManager.black),
            ),
            12.horizontalGap,
            SvgPicture.asset(AppAssets.idbadge3),
            6.horizontalGap,
            Text(course.instructor.code, style: TextStyles.font12Bold.copyWith(color: ColorsManager.primary)),
          ],
        ),

        8.verticalGap,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50),
          child: Divider(color: theme.colorScheme.primary),
        ),

        10.verticalGap,
        Text(
          AppStrings.courseDescription,
          style: TextStyles.font14SemiBold.copyWith(fontWeight: FontWeight.bold, color: ColorsManager.black),
        ),
        10.verticalGap,

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            course.name.en,
            style: TextStyles.font12Regular.copyWith(fontWeight: FontWeight.bold, color: ColorsManager.primary),
          ),
        ),

        8.verticalGap,

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(course.description.en, style: TextStyles.font10Medium.copyWith(color: ColorsManager.lightGray18)),
        ),

        8.verticalGap,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50),
          child: Divider(color: theme.colorScheme.primary),
        ),

        4.verticalGap,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(AppAssets.video),
              8.horizontalGap,
              Row(
                children: [
                  Center(
                    child: Text('Press Here To play  ', style: TextStyles.font12Bold.copyWith(color: theme.textTheme.bodySmall?.color)),
                  ),
                  Center(
                    child: Text(
                      'Free Preview Session ',
                      style: TextStyles.font12Bold.copyWith(color: ColorsManager.primary, decoration: TextDecoration.underline, decorationColor: ColorsManager.primary, decorationThickness: 1.8),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        8.verticalGap,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50),
          child: Divider(color: theme.colorScheme.primary),
        ),

        14.verticalGap,
        Text(
          AppStrings.coursePrice,
          style: TextStyles.font14SemiBold.copyWith(fontWeight: FontWeight.bold, color: ColorsManager.black),
        ),

        10.verticalGap,
        Center(
          child: RichText(
            text: TextSpan(
              text: '100 ',
              style: TextStyles.font20SemiBold.copyWith(fontWeight: FontWeight.bold, color: ColorsManager.primary),
              children: [
                TextSpan(
                  text: 'KWD',
                  style: TextStyles.font20SemiBold.copyWith(fontWeight: FontWeight.bold, color: ColorsManager.black),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

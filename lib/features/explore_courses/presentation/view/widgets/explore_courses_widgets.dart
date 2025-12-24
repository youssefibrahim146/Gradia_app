import 'package:flutter/material.dart';
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gradia/core/Router/routes.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';
import 'package:gradia/features/explore_courses/data/model/explore_courses_model.dart';

class ExploreCoursesWidgets extends StatelessWidget {
  const ExploreCoursesWidgets({Key? key, required this.course}) : super(key: key);

  final CourseModel course;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.toNamed(Routes.exploreCoursesDetails, args: course);
      },
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: ColorsManager.secondary, width: 2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 65,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      border: Border.all(color: ColorsManager.black),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      "${course.code}\nImage",
                      textAlign: TextAlign.center,
                      style: TextStyles.font14SemiBold.copyWith(fontWeight: FontWeight.w500, color: ColorsManager.black),
                    ),
                  ),

                  8.verticalGap,

                  Text(AppStrings.courseCode, style: TextStyles.font6Medium.copyWith(color: ColorsManager.primary)),
                  2.verticalGap,

                  Text(
                    course.code,
                    style: TextStyles.font12Regular.copyWith(fontWeight: FontWeight.w600, color: ColorsManager.secondary),
                  ),
                  2.verticalGap,

                  Text(
                    course.name.en,
                    style: TextStyles.font12Regular.copyWith(fontWeight: FontWeight.w600, color: ColorsManager.secondary),
                  ),

                  15.verticalGap,

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SvgPicture.asset(AppAssets.add),
                      Text(
                        "${course.finalPrice} KWD",
                        style: TextStyles.font20SemiBold.copyWith(fontWeight: FontWeight.bold, color: ColorsManager.secondary),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

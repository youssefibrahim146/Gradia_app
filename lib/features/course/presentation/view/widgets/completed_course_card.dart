import 'package:flutter/material.dart';
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gradia/core/Router/routes.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/features/course/data/model/course_model.dart';

class CompletedCourseCard extends StatelessWidget {
  const CompletedCourseCard({Key? key, required this.course}) : super(key: key);

  final Course course;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.toNamed(Routes.courseMaterials);
      },
      child: Container(
        height: 61,
        decoration: BoxDecoration(
          color: ColorsManager.secondary,
          borderRadius: BorderRadius.circular(10),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [ColorsManager.primary, ColorsManager.secondary],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(5),
              ),
              alignment: Alignment.center,
            ),
            12.horizontalGap,
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          course.code,
                          style: TextStyles.font12Medium.copyWith(
                            color: ColorsManager.white,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          course.name['en'] ?? '',
                          style: TextStyles.font12Medium.copyWith(
                            color: ColorsManager.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'View Certificate',
                    style: TextStyles.font12Bold.copyWith(
                      fontWeight: FontWeight.w600,
                      color: ColorsManager.primary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Stack(
              alignment: Alignment.center,
              children: [
                SvgPicture.asset(AppAssets.ellipse),
                Center(
                  child: Text(
                    '${course.courseStudentCount}/${course.sectionStudentCount}',
                    style: TextStyles.font12Medium.copyWith(
                      color: ColorsManager.white,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

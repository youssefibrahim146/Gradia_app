import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gradia/core/Router/routes.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/features/course/data/model/course_response_data_course_model.dart';
import 'package:gradia/features/course/data/model/course_response_data_section_model.dart';

class CompletedCourseCard extends StatelessWidget {
  final CourseResponseDataCourseModel? course;
  final CourseResponseDataSectionModel? section;

  const CompletedCourseCard({super.key, this.course, this.section});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => context.toNamed(Routes.courseMaterials, args: course ?? section),
      child: Container(
        padding: 8.allEdgeInsets,
        decoration: BoxDecoration(
          borderRadius: 12.allBorderRadius,
          border: Border.all(color: context.mainOrange),
          gradient: LinearGradient(
            colors: [context.mainOrange, context.secondaryWhite],
            end: context.locale.languageCode == "ar" ? Alignment.topLeft : Alignment.bottomRight,
            begin: context.locale.languageCode == "ar" ? Alignment.bottomRight : Alignment.topLeft,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.locale.languageCode == "ar"
                              ? course?.name.ar ?? section?.sections.map((section) => section.name.ar).toList().join(" - ") ?? ""
                              : course?.name.en ?? section?.sections.map((section) => section.name.en).toList().join(" - ") ?? "",
                          style: TextStyles.font14Bold.copyWith(color: context.mainWhite),
                        ),
                        2.verticalGap,
                        Text("${"code".tr()}: ${course?.code ?? section?.code}", style: TextStyles.font12Medium.copyWith(color: context.mainWhite)),
                        2.verticalGap,
                        Text(
                          context.locale.languageCode == "ar"
                              ? "${"description".tr()}: ${course?.description.ar ?? section?.description.ar}"
                              : "${"description".tr()}: ${course?.description.en ?? section?.description.en}",
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyles.font10Regular.copyWith(color: context.mainWhite),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            if (course != null && (course!.courseStudentCount == course!.sectionStudentCount))
              Row(
                children: [
                  8.horizontalGap,
                  InkWell(
                    onTap: () => context.toNamed(Routes.courseMaterials),
                    child: Text(
                      "viewCertificate".tr(),
                      style: TextStyles.font12Bold.copyWith(fontWeight: FontWeight.w600, color: context.mainOrange),
                    ),
                  ),
                  8.horizontalGap,
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SvgPicture.asset(AppAssets.ellipse),
                      Center(
                        child: Text("${course!.courseStudentCount}/${course!.sectionStudentCount}", style: TextStyles.font12Medium.copyWith(color: context.mainWhite)),
                      ),
                    ],
                  ),
                ],
              ),
            if ((course != null && (course!.courseStudentCount != course!.sectionStudentCount)) || (section != null))
              Icon(context.locale.languageCode == "ar" ? Icons.keyboard_double_arrow_left : Icons.keyboard_double_arrow_right, color: context.mainOrange, size: 24),
          ],
        ),
      ),
    );
  }
}

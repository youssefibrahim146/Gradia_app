import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/shared/widgets/default_app_bar.dart';
import 'package:gradia/core/shared/widgets/to_help_center_widget.dart';
import 'package:gradia/core/theming/app_colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/features/course/data/model/course_response_data_course_model.dart';
import 'package:gradia/features/course/data/model/course_response_data_course_section_model.dart';
import 'package:gradia/features/course_details/ui/widget/course_details_section_widget.dart';

class CourseDetailsScreen extends StatelessWidget {
  final CourseResponseDataCourseModel course;

  const CourseDetailsScreen({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: 16.allEdgeInsets,
          child: Column(
            children: [
              DefaultAppBar(),
              25.verticalGap,
              Row(
                children: [
                  Text(course.code, style: TextStyles.font16Bold.copyWith(color: AppColors.primary)),
                  Text(" - ${context.locale.languageCode == "ar" ? course.name.ar : course.name.en}", style: TextStyles.font16Medium.copyWith(color: AppColors.primary)),
                ],
              ),
              12.verticalGap,
              Container(
                width: double.infinity,
                padding: 16.allEdgeInsets,
                decoration: BoxDecoration(color: context.isDark ? context.mainWhite.withAlpha(50) : context.mainDark.withAlpha(50), borderRadius: 12.allBorderRadius),
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: course.sections.length,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (_, int sectionsIndex) {
                    CourseResponseDataCourseSectionModel section = course.sections[sectionsIndex];
                    return CourseDetailsSectionWidget(section, sectionsIndex: sectionsIndex);
                  },
                  separatorBuilder: (_, __) {
                    return 12.verticalGap;
                  },
                ),
              ),
              16.verticalGap,
              ToHelpCenterWidget(),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/features/course/data/model/course_response_data_course_model.dart';
import 'package:gradia/features/course/data/model/course_response_data_course_section_model.dart';
import 'package:gradia/features/course/data/model/course_response_data_course_section_video_model.dart';
import 'package:gradia/features/course_details/ui/widget/course_details_section_video_widget.dart';

class CourseDetailsSectionWidget extends StatelessWidget {
  final int sectionsIndex;
  final CourseResponseDataCourseModel course;
  final CourseResponseDataCourseSectionModel section;

  const CourseDetailsSectionWidget(this.section, {required this.course, required this.sectionsIndex, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.isArabic ? section.name.ar : section.name.en, style: TextStyles.font16Bold.copyWith(color: context.whiteSecondary)),
        8.verticalGap,
        Container(
          padding: 8.allEdgeInsets,
          decoration: BoxDecoration(color: context.isDark ? context.mainWhite.withAlpha(50) : context.mainDark.withAlpha(50), borderRadius: 12.allBorderRadius),
          child: ListView.separated(
            shrinkWrap: true,
            itemCount: section.videos.length,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (_, int videosIndex) {
              CourseResponseDataCourseSectionVideoModel video = section.videos[videosIndex];
              return CourseDetailsSectionVideoWidget(video, sectionsIndex: sectionsIndex, videosIndex: videosIndex, section: section, course: course);
            },
            separatorBuilder: (_, __) {
              return 12.verticalGap;
            },
          ),
        ),
      ],
    );
  }
}

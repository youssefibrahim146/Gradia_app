import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/features/course/data/model/course_response_data_course_model.dart';
import 'package:gradia/features/course/data/model/course_response_data_course_section_model.dart';
import 'package:gradia/features/explore_courses_details/logic/course_details_update_cubit/course_details_update_cubit.dart';

class ExploreCoursesDetailsSectionsWidget extends StatelessWidget {
  final int index;

  const ExploreCoursesDetailsSectionsWidget(this.index, {super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CourseDetailsUpdateCubit, CourseResponseDataCourseModel>(
      builder: (context, state) {
        CourseResponseDataCourseSectionModel section = state.sections[index];
        CourseDetailsUpdateCubit cubit = context.read<CourseDetailsUpdateCubit>();
        return InkWell(
          onTap: () => cubit.updateSection(index),
          child: Container(
            padding: 12.allEdgeInsets,
            decoration: BoxDecoration(
              borderRadius: 12.allBorderRadius,
              border: Border.all(color: context.whiteSecondary),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    "${"section".tr()} ${index + 1}: ${context.isArabic ? section.name.ar : section.name.en}",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyles.font14Bold.copyWith(color: context.whiteSecondary),
                  ),
                ),
                AnimatedContainer(
                  duration: 250.milSec,
                  padding: 2.allEdgeInsets,
                  decoration: BoxDecoration(borderRadius: 4.allBorderRadius, color: section.isSelected ? context.mainOrange : context.whiteSecondary),
                  child: Icon(Icons.check_rounded, size: 12, color: context.whiteSecondary),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

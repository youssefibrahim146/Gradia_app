import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/shared/widgets/default_app_bar.dart';
import 'package:gradia/core/shared/widgets/to_help_center_widget.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/core/utils/extensions/num_extension.dart';
import 'package:gradia/features/course/logic/courses_cubit/courses_cubit.dart';
import 'package:gradia/features/course/ui/widgets/course_main_card.dart';

class CourseScreen extends StatelessWidget {
  const CourseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: 16.allEdgeInsets,
          child: BlocBuilder<CoursesCubit, CoursesState>(
            builder: (context, state) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const DefaultAppBar(),
                  25.verticalGap,
                  Text(
                    "myCourses".tr(),
                    style: TextStyles.font14SemiBold.copyWith(color: context.whiteSecondary, fontWeight: FontWeight.bold),
                  ),
                  6.verticalGap,
                  Center(
                    child: state.when(
                      success: (courses) {
                        return courses.fullCourses.where((course) => course.courseStudentCount != course.sectionStudentCount).isNotEmpty
                            ? Column(
                                children: courses.fullCourses.where((course) => course.courseStudentCount != course.sectionStudentCount).map((course) {
                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 8),
                                    child: CompletedCourseCard(course: course),
                                  );
                                }).toList(),
                              )
                            : Text("noCoursesFound".tr(), style: TextStyles.font12Medium.copyWith(color: context.whiteSecondary));
                      },
                      loading: () => context.isDark ? 24.darkLoading : 24.lightLoading,
                      failure: (message) => Text(message, style: TextStyles.font12Medium.copyWith(color: context.whiteSecondary)),
                    ),
                  ),
                  Divider(color: context.mainOrange.withAlpha(200), height: 50, thickness: 2, indent: 15.percentOf(context.screenWidth), endIndent: 15.percentOf(context.screenWidth)),
                  Text(
                    "mySections".tr(),
                    style: TextStyles.font14SemiBold.copyWith(color: context.whiteSecondary, fontWeight: FontWeight.bold),
                  ),
                  6.verticalGap,
                  Center(
                    child: state.when(
                      success: (courses) {
                        return courses.sectionAccess.isNotEmpty
                            ? Column(
                                children: courses.sectionAccess.map((section) {
                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 8),
                                    child: CompletedCourseCard(section: section),
                                  );
                                }).toList(),
                              )
                            : Text("noSectionsFound".tr(), style: TextStyles.font12Medium.copyWith(color: context.whiteSecondary));
                      },
                      loading: () => context.isDark ? 24.darkLoading : 24.lightLoading,
                      failure: (message) => Text(message, style: TextStyles.font12Medium.copyWith(color: context.whiteSecondary)),
                    ),
                  ),
                  Divider(color: context.mainOrange.withAlpha(200), height: 50, thickness: 2, indent: 15.percentOf(context.screenWidth), endIndent: 15.percentOf(context.screenWidth)),
                  Text(
                    "completedCourses".tr(),
                    style: TextStyles.font14SemiBold.copyWith(color: context.whiteSecondary, fontWeight: FontWeight.bold),
                  ),
                  6.verticalGap,
                  Center(
                    child: state.when(
                      success: (courses) {
                        return courses.fullCourses.where((course) => course.courseStudentCount == course.sectionStudentCount).isNotEmpty
                            ? Column(
                                children: courses.fullCourses.where((course) => course.courseStudentCount == course.sectionStudentCount).map((course) {
                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 8),
                                    child: CompletedCourseCard(course: course),
                                  );
                                }).toList(),
                              )
                            : Text("noCompletedCoursesFound".tr(), style: TextStyles.font12Medium.copyWith(color: context.whiteSecondary));
                      },
                      loading: () => context.isDark ? 24.darkLoading : 24.lightLoading,
                      failure: (message) => Text(message, style: TextStyles.font12Medium.copyWith(color: context.whiteSecondary)),
                    ),
                  ),
                  16.verticalGap,
                  ToHelpCenterWidget(),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

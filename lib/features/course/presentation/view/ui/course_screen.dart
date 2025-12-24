import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';
import 'package:gradia/core/shared/widgets/bottom_course.dart';

import 'package:gradia/features/course/logic/course_cubit.dart';
import 'package:gradia/features/course/logic/course_state.dart';
import 'package:gradia/features/course/presentation/view/widgets/completed_course_card.dart';
import 'package:gradia/features/course/presentation/view/widgets/course_card.dart';
import 'package:gradia/features/course/presentation/view/widgets/course_widget.dart';
import 'package:gradia/features/course/presentation/view/widgets/header_course_widget.dart';
import 'package:gradia/features/explore_courses/presentation/view_model/explore_course_cubit.dart';
import 'package:gradia/features/explore_courses/presentation/view_model/explore_course_state.dart';

class CourseScreen extends StatelessWidget {
  const CourseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              16.verticalGap,
              const HeaderCourseWidget(),
              Padding(
                padding: const EdgeInsets.only(left: 4),
                child: Text(
                  AppStrings.courses,
                  style: TextStyles.font14SemiBold.copyWith(
                    color: Theme.of(context).textTheme.bodySmall?.color,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              6.verticalGap,

              BlocBuilder<ExploreCoursesCubit, ExploreCoursesState>(
                builder: (context, state) {
                  return state.when(
                    initial: () => const SizedBox.shrink(),
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                    success: (data) {
                      final courses = data.data;
                      return Column(
                        children: courses
                            .map(
                              (course) => Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: CourseCard(course: course),
                              ),
                            )
                            .toList(),
                      );
                    },
                    error: (message) => Center(
                      child: Text(message, textAlign: TextAlign.center),
                    ),
                  );
                },
              ),

              10.verticalGap,
              const CourseWidget(),
              14.verticalGap,

              BlocBuilder<CourseCubit, CourseState>(
                builder: (context, state) {
                  return state.maybeWhen(
                    success: (course) {
                      final courses = course.fullCourses;

                      if (courses.isEmpty) return const SizedBox.shrink();

                      return Container(
                        decoration: BoxDecoration(
                          color: ColorsManager.lightGray6,
                          borderRadius: BorderRadius.circular(19),
                        ),
                        padding: const EdgeInsets.symmetric(
                          vertical: 14,
                          horizontal: 12,
                        ),
                        child: Column(
                          children: courses
                              .map(
                                (course) => Padding(
                                  padding: const EdgeInsets.only(bottom: 8),
                                  child: CompletedCourseCard(course: course),
                                ),
                              )
                              .toList(),
                        ),
                      );
                    },
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                    error: (message) => Center(child: Text(message)),
                    orElse: () => const SizedBox.shrink(),
                  );
                },
              ),

              16.verticalGap,
              const BottomCourse(),
              16.verticalGap,
            ],
          ),
        ),
      ),
    );
  }
}

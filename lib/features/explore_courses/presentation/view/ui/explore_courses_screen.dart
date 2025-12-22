import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/constants/asset_manager.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';
import 'package:gradia/core/widgets/bottom_course.dart';
import 'package:gradia/core/widgets/custom_button.dart';
import 'package:gradia/core/widgets/header_gradia_app.dart';

import 'package:gradia/features/explore_courses/presentation/view/widgets/explore_courses_widgets.dart';
import 'package:gradia/features/explore_courses/presentation/view_model/explore_course_cubit.dart';
import 'package:gradia/features/explore_courses/presentation/view_model/explore_course_state.dart';

class ExploreCoursesScreen extends StatelessWidget {
  const ExploreCoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HeaderGradiaApp(),
              18.margin,

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Text(
                  AppStrings.offeredCourses,
                  style: TextStyles.font18Bold.copyWith(
                    fontSize: 20,
                    color: ColorsManager.secondary,
                  ),
                ),
              ),

              8.margin,

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Row(
                  children: [
                    Container(
                      width: 300,
                      height: 50,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: ColorsManager.primary,
                          width: 2,
                        ),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Row(
                        children: [
                          15.margin,
                          SvgPicture.asset(AssetManager.search1),
                          5.margin,
                          Text(
                            AppStrings.searchHere,
                            style: TextStyles.font12.copyWith(
                              fontWeight: FontWeight.w300,
                              color: ColorsManager.lightGray17,
                            ),
                          ),
                        ],
                      ),
                    ),
                    8.margin,
                    SvgPicture.asset(AssetManager.listsearch),
                  ],
                ),
              ),

              30.margin,

              BlocBuilder<ExploreCoursesCubit, ExploreCoursesState>(
                builder: (context, state) {
                  return state.when(
                    initial: () => const SizedBox(),

                    loading: () =>
                        const Center(child: CircularProgressIndicator()),

                    error: (message) => Center(child: Text(message)),

                    success: (model) {
                      final courses = model.data;

                      return GridView.count(
                        crossAxisCount: 2,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisSpacing: 15,
                        mainAxisSpacing: 20,
                        childAspectRatio: 0.85,
                        children: List.generate(courses.length, (index) {
                          final course = courses[index];
                          return ExploreCoursesWidgets(course: course);
                        }),
                      );
                    },
                  );
                },
              ),

              20.margin,

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: CustomButton(
                  width: 360,
                  title: AppStrings.saveandpay,
                  background: ColorsManager.lightGray16,
                ),
              ),

              15.margin,

              BottomCourse(),
              10.margin,
            ],
          ),
        ),
      ),
    );
  }
}

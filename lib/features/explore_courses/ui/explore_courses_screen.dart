import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/shared/widgets/default_app_bar.dart';
import 'package:gradia/core/shared/widgets/text_form_field_widget.dart';
import 'package:gradia/core/shared/widgets/to_help_center_widget.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/core/utils/extensions/num_extension.dart';
import 'package:gradia/features/course/data/model/course_response_data_course_model.dart';
import 'package:gradia/features/explore_courses/logic/search_for_course_cubit/search_for_course_cubit.dart';
import 'package:gradia/features/explore_courses/ui/widgets/searched_courses_widgets.dart';

class ExploreCoursesScreen extends StatelessWidget {
  const ExploreCoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SearchForCourseCubit searchForCourseCubit = context.read<SearchForCourseCubit>();
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: 16.allEdgeInsets,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DefaultAppBar(),
              25.verticalGap,
              TextFormFieldWidget(
                hintText: "searchHere".tr(),
                borderColor: context.mainOrange,
                borderRadius: 16.allBorderRadius,
                onChanged: (value) => searchForCourseCubit.getCourses(value ?? ""),
                prefixIcon: Icon(Icons.search_rounded, color: context.mainOrange),
              ),
              8.verticalGap,
              Center(
                child: BlocBuilder<SearchForCourseCubit, SearchForCourseState>(
                  builder: (context, state) {
                    return state.when(
                      initial: () => 0.squareGap,
                      loading: () => context.isDark ? 25.darkLoading : 25.lightLoading,
                      failure: (_) => Text("noCoursesFound".tr(), style: TextStyles.font12Regular.copyWith(color: context.whiteSecondary)),
                      success: (model) {
                        int firstListCount = (model.data.length / 2).floor();
                        int secondListCount = (model.data.length / 2).ceil();
                        List<CourseResponseDataCourseModel> firstList = model.data.take(firstListCount).toList();
                        List<CourseResponseDataCourseModel> secondList = model.data.reversed.take(secondListCount).toList();
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: ListView.separated(
                                shrinkWrap: true,
                                itemCount: firstListCount,
                                physics: NeverScrollableScrollPhysics(),
                                itemBuilder: (_, int index) {
                                  CourseResponseDataCourseModel course = firstList[index];
                                  return SearchedCourseWidget(course);
                                },
                                separatorBuilder: (_, __) {
                                  return 12.verticalGap;
                                },
                              ),
                            ),
                            12.horizontalGap,
                            Expanded(
                              child: ListView.separated(
                                shrinkWrap: true,
                                itemCount: secondListCount,
                                physics: NeverScrollableScrollPhysics(),
                                itemBuilder: (_, int index) {
                                  CourseResponseDataCourseModel course = secondList[index];
                                  return SearchedCourseWidget(course);
                                },
                                separatorBuilder: (_, __) {
                                  return 12.verticalGap;
                                },
                              ),
                            ),
                          ],
                        );
                      },
                    );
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

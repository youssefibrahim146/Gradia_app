import 'package:chewie/chewie.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/shared/widgets/default_app_bar.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/core/utils/extensions/num_extension.dart';
import 'package:gradia/core/utils/extensions/string_extension.dart';
import 'package:gradia/features/course/data/model/course_response_data_course_model.dart';
import 'package:gradia/features/explore_courses_details/logic/course_details_update_cubit/course_details_update_cubit.dart';
import 'package:gradia/features/explore_courses_details/logic/course_free_video_cubit/course_free_video_cubit.dart';
import 'package:gradia/features/explore_courses_details/logic/join_course_cubit/join_course_cubit.dart';
import 'package:gradia/features/explore_courses_details/ui/widgets/explore_courses_details_dashed_divider.dart';
import 'package:gradia/features/explore_courses_details/ui/widgets/explore_courses_details_price_widget.dart';
import 'package:gradia/features/explore_courses_details/ui/widgets/explore_courses_details_sections_widget.dart';

class ExploreCoursesDetailsScreen extends StatelessWidget {
  const ExploreCoursesDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    CourseResponseDataCourseModel course = context.read<CourseDetailsUpdateCubit>().state;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: 16.allEdgeInsets,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DefaultAppBar(),
              25.verticalGap,
              Text("${context.isArabic ? course.name.ar : course.name.en} ${"details".tr()}", style: TextStyles.font20ExtraBold.copyWith(color: context.whiteSecondary)),
              12.verticalGap,
              Container(
                width: double.infinity,
                padding: 16.allEdgeInsets,
                decoration: BoxDecoration(
                  borderRadius: 12.allBorderRadius,
                  border: Border.all(color: context.whiteSecondary),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BlocBuilder<CourseFreeVideoCubit, CourseFreeVideoState>(
                      builder: (context, state) {
                        CourseFreeVideoCubit cubit = context.read<CourseFreeVideoCubit>();
                        return Container(
                          width: double.infinity,
                          padding: state.maybeWhen(orElse: () => 16.allEdgeInsets, success: (video) => null),
                          decoration: BoxDecoration(
                            borderRadius: 12.allBorderRadius,
                            border: Border.all(color: context.whiteSecondary, width: 2),
                          ),
                          child: ClipRRect(
                            borderRadius: 10.allBorderRadius,
                            child: AnimatedSize(
                              duration: 500.milSec,
                              child: state.when(
                                loading: () => context.isDark ? 18.darkLoading : 18.lightLoading,
                                failure: (_) => Icon(Icons.warning_amber_rounded, color: context.mainOrange, size: 24),
                                success: (video) {
                                  return AspectRatio(
                                    aspectRatio: cubit.videoController.value.aspectRatio,
                                    child: Chewie(controller: cubit.chewieController!),
                                  );
                                },
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    16.verticalGap,
                    Text("instructor".tr(), style: TextStyles.font14ExtraBold.copyWith(color: context.whiteSecondary)),
                    8.verticalGap,
                    Center(
                      child: RichText(
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        text: TextSpan(
                          text: "#",
                          style: TextStyles.font10ExtraBold.copyWith(color: context.mainOrange),
                          children: [
                            TextSpan(
                              text: course.instructor.code,
                              style: TextStyles.font10Bold.copyWith(color: context.whiteSecondary),
                            ),
                          ],
                        ),
                      ),
                    ),
                    4.verticalGap,
                    Center(
                      child: Text(
                        context.isArabic ? course.instructor.username.ar : course.instructor.username.en.capitalizeName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyles.font16Bold.copyWith(color: context.whiteSecondary),
                      ),
                    ),
                    Divider(height: 50, color: context.whiteSecondary.withAlpha(200), indent: 10.percentOf(context.screenWidth), endIndent: 10.percentOf(context.screenWidth)),
                    Text("description".tr(), style: TextStyles.font14ExtraBold.copyWith(color: context.whiteSecondary)),
                    8.verticalGap,
                    Text(context.isArabic ? course.description.ar : course.description.en, style: TextStyles.font16Regular.copyWith(color: context.whiteSecondary)),
                    Divider(height: 50, color: context.whiteSecondary.withAlpha(200), indent: 10.percentOf(context.screenWidth), endIndent: 10.percentOf(context.screenWidth)),
                    Center(
                      child: Text("code".tr(), style: TextStyles.font14ExtraBold.copyWith(color: context.whiteSecondary)),
                    ),
                    12.verticalGap,
                    Center(
                      child: RichText(
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        text: TextSpan(
                          text: "#",
                          style: TextStyles.font18ExtraBold.copyWith(color: context.mainOrange),
                          children: [
                            TextSpan(
                              text: course.instructor.code,
                              style: TextStyles.font18Bold.copyWith(color: context.whiteSecondary),
                            ),
                          ],
                        ),
                      ),
                    ),
                    ExploreCoursesDetailsDashedDivider(20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ExploreCoursesDetailsPriceWidget(price: (course.price / course.sections.length).floor(), title: "perSection".tr(), isSection: true),
                        Text("or".tr(), style: TextStyles.font14ExtraBold.copyWith(color: context.whiteSecondary)),
                        ExploreCoursesDetailsPriceWidget(price: course.price, title: "fullCourse".tr()),
                      ],
                    ),
                    ExploreCoursesDetailsDashedDivider(40),
                    BlocBuilder<CourseDetailsUpdateCubit, CourseResponseDataCourseModel>(
                      builder: (context, state) {
                        CourseDetailsUpdateCubit cubit = context.read<CourseDetailsUpdateCubit>();
                        return InkWell(
                          onTap: () => cubit.selectAll(),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              AnimatedContainer(
                                duration: 250.milSec,
                                padding: 2.allEdgeInsets,
                                decoration: BoxDecoration(borderRadius: 4.allBorderRadius, color: state.isAllSelected ? context.mainOrange : context.whiteSecondary),
                                child: Icon(Icons.check_rounded, size: 12, color: context.whiteSecondary),
                              ),
                              4.horizontalGap,
                              Text("selectAll".tr(), style: TextStyles.font14ExtraBold.copyWith(color: context.whiteSecondary)),
                            ],
                          ),
                        );
                      },
                    ),
                    16.verticalGap,
                    ListView.separated(
                      shrinkWrap: true,
                      itemCount: course.sections.length,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (_, int index) {
                        return ExploreCoursesDetailsSectionsWidget(index);
                      },
                      separatorBuilder: (_, __) {
                        return 12.verticalGap;
                      },
                    ),
                  ],
                ),
              ),
              16.verticalGap,
              BlocBuilder<JoinCourseCubit, JoinCourseState>(
                builder: (context, state) {
                  return BlocListener<JoinCourseCubit, JoinCourseState>(
                    listener: (context, state) {
                      state.whenOrNull(
                        success: () {
                          context.back();
                          context.back();
                        },
                      );
                    },
                    child: InkWell(
                      onTap: course.price == 0 ? state.whenOrNull(initial: () => context.read<JoinCourseCubit>().joinCourse, failure: (_) => context.read<JoinCourseCubit>().joinCourse) : null,
                      child: Container(
                        padding: 12.allEdgeInsets,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          borderRadius: 12.allBorderRadius,
                          border: Border.all(color: context.mainOrange),
                          gradient: LinearGradient(begin: AlignmentGeometry.topLeft, end: AlignmentGeometry.bottomRight, colors: [context.mainOrange, context.secondaryWhite]),
                        ),
                        child: state.maybeWhen(
                          loading: () => Center(child: CircularProgressIndicator(color: context.mainWhite)),
                          orElse: () => Row(
                            children: [
                              Expanded(
                                child: Center(
                                  child: Text("checkout".tr(), style: TextStyles.font16ExtraBold.copyWith(color: context.mainWhite)),
                                ),
                              ),
                              Icon(Icons.keyboard_arrow_right, size: 6, color: context.mainWhite),
                              Icon(Icons.keyboard_arrow_right, size: 8, color: context.mainWhite),
                              Icon(Icons.keyboard_arrow_right, size: 10, color: context.mainWhite),
                              Icon(Icons.keyboard_arrow_right, size: 12, color: context.mainWhite),
                              Icon(Icons.keyboard_arrow_right, size: 14, color: context.mainWhite),
                              Icon(Icons.keyboard_arrow_right, size: 16, color: context.mainWhite),
                              Expanded(
                                child: Center(
                                  child: BlocBuilder<CourseDetailsUpdateCubit, CourseResponseDataCourseModel>(
                                    builder: (context, state) {
                                      int price = state.isAllSelected ? course.price : state.sections.where((section) => section.isSelected).fold(0, (sum, section) => sum + section.price);
                                      return RichText(
                                        textAlign: TextAlign.center,
                                        text: TextSpan(
                                          text: "$price ",
                                          style: TextStyles.font14Bold.copyWith(fontWeight: FontWeight.bold, color: context.mainOrange),
                                          children: [
                                            TextSpan(
                                              text: "kwd".tr(),
                                              style: TextStyles.font12Bold.copyWith(fontWeight: FontWeight.bold, color: context.whiteSecondary),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

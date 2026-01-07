import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/Router/routes.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/features/course/data/model/course_response_data_course_model.dart';
import 'package:gradia/features/explore_courses/logic/search_for_course_cubit/search_for_course_cubit.dart';

class SearchedCourseWidget extends StatelessWidget {
  final CourseResponseDataCourseModel course;

  const SearchedCourseWidget(this.course, {super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => context.toNamed(Routes.exploreCoursesDetails, args: course),
      child: Container(
        padding: 12.allEdgeInsets,
        decoration: BoxDecoration(
          borderRadius: 12.allBorderRadius,
          border: Border.all(color: context.whiteSecondary),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              course.code,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyles.font14Bold.copyWith(color: context.whiteSecondary),
            ),
            4.verticalGap,
            Text(
              context.isArabic ? course.name.ar : course.name.en,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyles.font12Regular.copyWith(color: context.whiteSecondary),
            ),
            8.verticalGap,
            Row(
              children: [
                BlocBuilder<SearchForCourseCubit, SearchForCourseState>(
                  builder: (context, state) {
                    SearchForCourseCubit searchForCourseCubit = context.read<SearchForCourseCubit>();
                    return InkWell(
                      onTap: () => searchForCourseCubit.updateCart(course.id, course.code),
                      child: Icon(course.addedToCart ? Icons.favorite : Icons.favorite_border_rounded, size: 18, color: context.whiteSecondary),
                    );
                  },
                ),
                8.horizontalGap,
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      text: "${course.price} ",
                      style: TextStyles.font16Bold.copyWith(fontWeight: FontWeight.bold, color: context.mainOrange),
                      children: [
                        TextSpan(
                          text: "kwd".tr(),
                          style: TextStyles.font16Bold.copyWith(fontWeight: FontWeight.bold, color: context.whiteSecondary),
                        ),
                      ],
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

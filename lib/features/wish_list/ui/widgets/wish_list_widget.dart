import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/router/routes.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/core/utils/extensions/string_extension.dart';
import 'package:gradia/features/course/data/model/course_response_data_course_model.dart';
import 'package:gradia/features/wish_list/logic/wish_list_cubit/wish_list_cubit.dart';

class WishListWidget extends StatelessWidget {
  final CourseResponseDataCourseModel course;

  const WishListWidget(this.course, {super.key});

  @override
  Widget build(BuildContext context) {
    WishListCubit wishListCubit = context.read<WishListCubit>();
    return Stack(
      children: [
        InkWell(
          onTap: () => context.toNamed(Routes.exploreCoursesDetails, args: course),
          child: Container(
            padding: 12.allEdgeInsets,
            decoration: BoxDecoration(
              borderRadius: 12.allBorderRadius,
              border: Border.all(color: context.whiteSecondary),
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
                            Text(course.code, style: TextStyles.font16Bold.copyWith(color: context.mainWhite)),
                            2.verticalGap,
                            Text(context.isArabic ? course.name.ar : course.name.en, style: TextStyles.font12Bold.copyWith(color: context.mainWhite)),
                            2.verticalGap,
                            Row(
                              children: [
                                Expanded(
                                  child: Row(
                                    children: [
                                      Icon(Icons.person_outline_rounded, size: 14, color: context.mainOrange),
                                      4.horizontalGap,
                                      Expanded(
                                        child: Text(
                                          context.isArabic ? course.instructor.username.ar : course.instructor.username.en.capitalizeName,
                                          style: TextStyles.font12Regular.copyWith(color: context.mainOrange),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                RichText(
                                  textAlign: TextAlign.center,
                                  text: TextSpan(
                                    text: "${course.price} ",
                                    style: TextStyles.font12Regular.copyWith(fontWeight: FontWeight.bold, color: context.mainOrange),
                                    children: [
                                      TextSpan(
                                        text: "kwd".tr(),
                                        style: TextStyles.font12Regular.copyWith(fontWeight: FontWeight.bold, color: context.whiteSecondary),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        Positioned(
          top: 12,
          left: context.isArabic ? 12 : null,
          right: context.isArabic ? null : 12,
          child: InkWell(
            onTap: () => wishListCubit.deleteCourse(course.id),
            child: Icon(Icons.delete_outline_rounded, color: context.mainOrange, size: 18),
          ),
        ),
      ],
    );
  }
}

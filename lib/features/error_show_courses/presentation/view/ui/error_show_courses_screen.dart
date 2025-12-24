import 'package:flutter/material.dart';
import 'package:gradia/core/Router/route_string.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';
import 'package:gradia/core/widgets/bottom_course.dart';
import 'package:gradia/core/widgets/custom_button.dart';
import 'package:gradia/features/error_show_courses/presentation/view/widgets/center_error_show_courses.dart';
import 'package:gradia/features/error_show_courses/presentation/view/widgets/header_error_show_courses_widget.dart';

class ErrorShowCoursesScreen extends StatelessWidget {
  const ErrorShowCoursesScreen({super.key});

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
              16.margin,
              HeaderErrorShowCoursesWidget(),
              16.margin,
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Text(
                  AppStrings.myCourses,
                  style: TextStyles.font15semiBold.copyWith(
                    color: ColorsManager.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              CenterErrorShowCourses(),
              38.margin,
              Center(
                child: CustomButton(
                  title: AppStrings.addCourse,
                  textColor: ColorsManager.secondary,
                  onValid: () {
                    context.pushNamed(StringRoute.course);
                  },
                ),
              ),
              180.margin,
              BottomCourse(),
            ],
          ),
        ),
      ),
    );
  }
}

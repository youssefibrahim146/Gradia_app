import 'package:flutter/material.dart';
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/Router/routes.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';
import 'package:gradia/core/shared/widgets/bottom_course.dart';
import 'package:gradia/core/shared/widgets/custom_button.dart';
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
              16.verticalGap,
              HeaderErrorShowCoursesWidget(),
              16.verticalGap,
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Text(
                  AppStrings.myCourses,
                  style: TextStyles.font14SemiBold.copyWith(color: ColorsManager.black, fontWeight: FontWeight.bold),
                ),
              ),
              CenterErrorShowCourses(),
              38.verticalGap,
              Center(
                child: CustomButton(
                  title: AppStrings.addCourse,
                  textColor: ColorsManager.secondary,
                  onValid: () {
                    context.toNamed(Routes.course);
                  },
                ),
              ),
              180.verticalGap,
              BottomCourse(),
            ],
          ),
        ),
      ),
    );
  }
}

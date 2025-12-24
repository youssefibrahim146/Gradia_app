import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/shared/widgets/bottom_course.dart';
import 'package:gradia/core/shared/widgets/bottom_linear_gradient.dart';
import 'package:gradia/core/shared/widgets/header_gradia_app.dart';
import 'package:gradia/features/explore_courses/data/model/explore_courses_model.dart';
import 'package:gradia/features/explore_courses_details/presentation/view/widgets/explore_courses_detales_widgets.dart';

class ExploreCoursesDetailsScreen extends StatelessWidget {
  const ExploreCoursesDetailsScreen({super.key, required this.course});

  final CourseModel course;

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
              18.verticalGap,

              Text(
                '${course.code} Course Details',
                style: TextStyles.font20ExtraBold.copyWith(fontWeight: FontWeight.bold, color: ColorsManager.secondary),
              ),

              12.verticalGap,

              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: ColorsManager.primary),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 18.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [ExploreCoursesDetalesWidgets(course: course)],
                  ),
                ),
              ),

              18.verticalGap,
              BottomLinearGradient(),
              10.verticalGap,
              BottomCourse(),
              20.verticalGap,
            ],
          ),
        ),
      ),
    );
  }
}

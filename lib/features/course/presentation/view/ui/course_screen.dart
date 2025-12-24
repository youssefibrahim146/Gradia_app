import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';
import 'package:gradia/core/shared/widgets/bottom_course.dart';
import 'package:gradia/features/course/presentation/view/widgets/completed_course_card.dart';
import 'package:gradia/features/course/presentation/view/widgets/course_card.dart';
import 'package:gradia/features/course/presentation/view/widgets/course_widget.dart';
import 'package:gradia/features/course/presentation/view/widgets/header_course_widget.dart';

class CourseScreen extends StatelessWidget {
  const CourseScreen({super.key});

  final String sampleImagePath = '/mnt/data/IMG_1CDCB176-FE54-4100-B600-1DAE978402F4.jpeg';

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
              const HeaderCourseWidget(),

              Padding(
                padding: const EdgeInsets.only(left: 4),
                child: Text(
                  AppStrings.courses,
                  style: TextStyles.font14SemiBold.copyWith(color: theme.textTheme.bodySmall?.color, fontWeight: FontWeight.bold),
                ),
              ),
              6.verticalGap,

              Column(
                children: [
                  CourseCard(title: 'M269', subtitle: 'Data Structure', imagePath: sampleImagePath, showBadge: false),
                  12.verticalGap,
                  CourseCard(title: 'TT284', subtitle: 'Web Technologies', imagePath: sampleImagePath, showBadge: false),
                  12.verticalGap,
                  CourseCard(title: 'TM240', subtitle: 'Computer Graphical', imagePath: sampleImagePath, showBadge: false),
                ],
              ),

              10.verticalGap,
              const CourseWidget(),
              14.verticalGap,

              Container(
                decoration: BoxDecoration(color: ColorsManager.lightGray6, borderRadius: BorderRadius.circular(19)),
                padding: EdgeInsets.symmetric(vertical: 14, horizontal: 12),
                child: Column(
                  children: [
                    CompletedCourseCard(title: 'M269', subtitle: 'Data Structure', scoreLeft: 4, scoreRight: 4, imagePath: sampleImagePath),
                    12.verticalGap,
                    CompletedCourseCard(title: 'M269', subtitle: 'Data Structure', scoreLeft: 7, scoreRight: 7, imagePath: sampleImagePath),
                    10.verticalGap,
                    Text(AppStrings.loadMore, style: TextStyles.font12Medium.copyWith(color: ColorsManager.primary)),
                  ],
                ),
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

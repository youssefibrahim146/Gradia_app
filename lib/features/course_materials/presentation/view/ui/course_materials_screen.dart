import 'package:flutter/material.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';
import 'package:gradia/core/widgets/bottom_course.dart';
import 'package:gradia/features/course_materials/presentation/view/widgets/course_material_widget.dart';
import 'package:gradia/features/course_materials/presentation/view/widgets/header_course_materials_widgets.dart';
import 'package:gradia/features/course_materials/presentation/view/widgets/lecture_card.dart';
import 'package:gradia/features/course_materials/presentation/view/widgets/section_widget.dart';

class CourseMaterialsScreen extends StatelessWidget {
  const CourseMaterialsScreen({super.key});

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
              const HeaderCourseMaterialsWidgets(),

              const CourseMaterialWidget(),
              16.margin,

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: ColorsManager.lightGray8,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        AppStrings.section1whatisDs,
                        style: TextStyles.font16Bold.copyWith(
                          color: ColorsManager.black,
                        ),
                      ),
                    ),
                    4.margin,
                    SectionWidget(
                      lectures: [
                        LectureCard(
                          title: "Lecture 1: Intro To Data Structure",
                          duration: "Length : 45m",
                          locked: true,
                        ),
                        LectureCard(
                          title: "Lecture 2: Sorting Algorithms",
                          duration: "Length : 38m",
                          locked: true,
                        ),
                      ],
                    ),

                    24.margin,
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        AppStrings.section2AllProcessTypes,
                        style: TextStyles.font16Bold.copyWith(
                          color: ColorsManager.black,
                        ),
                      ),
                    ),
                    4.margin,
                    SectionWidget(
                      lectures: [
                        LectureCard(
                          title: "Lecture 1: Sorting Algorithms",
                          duration: "Length : 40m",
                          locked: true,
                        ),
                        LectureCard(
                          title: "Lecture 2: Sorting Algorithms",
                          duration: "Length : 42m",
                          locked: true,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              20.margin,
              const BottomCourse(),
              50.margin,
            ],
          ),
        ),
      ),
    );
  }
}

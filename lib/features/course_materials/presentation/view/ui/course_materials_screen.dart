import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';
import 'package:gradia/core/shared/widgets/bottom_course.dart';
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
              16.verticalGap,
              const HeaderCourseMaterialsWidgets(),

              const CourseMaterialWidget(),
              16.verticalGap,

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: ColorsManager.lightGray8, borderRadius: BorderRadius.circular(20)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(AppStrings.section1whatisDs, style: TextStyles.font16Bold.copyWith(color: ColorsManager.black)),
                    ),
                    4.verticalGap,
                    SectionWidget(
                      lectures: [
                        LectureCard(title: "Lecture 1: Intro To Data Structure", duration: "Length : 45m", locked: true),
                        LectureCard(title: "Lecture 2: Sorting Algorithms", duration: "Length : 38m", locked: true),
                      ],
                    ),

                    24.verticalGap,
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(AppStrings.section2AllProcessTypes, style: TextStyles.font16Bold.copyWith(color: ColorsManager.black)),
                    ),
                    4.verticalGap,
                    SectionWidget(
                      lectures: [
                        LectureCard(title: "Lecture 1: Sorting Algorithms", duration: "Length : 40m", locked: true),
                        LectureCard(title: "Lecture 2: Sorting Algorithms", duration: "Length : 42m", locked: true),
                      ],
                    ),
                  ],
                ),
              ),
              20.verticalGap,
              const BottomCourse(),
              50.verticalGap,
            ],
          ),
        ),
      ),
    );
  }
}

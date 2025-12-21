import 'package:flutter/material.dart';
import 'package:gradia/core/Router/route_string.dart';

import 'package:gradia/core/constants/app_string.dart';

import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';
import 'package:gradia/core/widgets/bottom_course.dart';
import 'package:gradia/core/widgets/header_gradia_app.dart';
import 'package:gradia/features/certificate/presentation/view/widgets/course_card_widget.dart';

class CertificateScreen extends StatelessWidget {
  const CertificateScreen({super.key});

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
              18.margin,

              Center(
                child: Text(
                  AppStrings.completedCourses,
                  style: TextStyles.font20SemiBold.copyWith(
                    fontWeight: FontWeight.bold,
                    color: ColorsManager.secondary,
                  ),
                ),
              ),

              25.margin,

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Container(
                  width: double.infinity,

                  height: MediaQuery.of(context).size.height * 0.57,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: ColorsManager.lightGray15,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: ListView(
                    children: [
                      CourseCardWidget(
                        code: "M269",
                        image: "M269\nImage",
                        title: "M269\nData Structure",
                        courseCode: "5A21Q84",
                        progress: 4,
                      ),
                      12.margin,
                      CourseCardWidget(
                        code: "M251",
                        image: "M251\nImage",
                        title: "M251\nOOP Java",
                        courseCode: "5A21Q84",
                        progress: 4,
                      ),
                      12.margin,
                      CourseCardWidget(
                        code: "TM240",
                        image: "TM240\nImage",
                        title: "TM240\nGraphical Comp.",
                        courseCode: "5A21Q84",
                        progress: 4,
                      ),
                    ],
                  ),
                ),
              ),

              40.margin,
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {
                    context.pushNamed(StringRoute.viewcertificate);
                  },
                  child: Ink(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      gradient: const LinearGradient(
                        colors: [
                          ColorsManager.secondary,
                          ColorsManager.primary,
                        ],
                      ),
                    ),
                    child: Center(
                      child: Text(
                        AppStrings.viewCertificate,
                        style: TextStyles.font18Bold.copyWith(
                          color: ColorsManager.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              8.margin,

              const BottomCourse(),

              20.margin,
            ],
          ),
        ),
      ),
    );
  }
}

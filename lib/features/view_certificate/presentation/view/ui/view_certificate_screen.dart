import 'package:flutter/material.dart';

import 'package:gradia/core/constants/app_string.dart';

import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';
import 'package:gradia/core/widgets/bottom_course.dart';
import 'package:gradia/core/widgets/header_gradia_app.dart';

import 'package:gradia/features/view_certificate/presentation/view/widgets/view_certificate_widget.dart';

class ViewCertificateScreen extends StatelessWidget {
  const ViewCertificateScreen({super.key});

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

                  height: MediaQuery.of(context).size.height * 0.68,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: ColorsManager.lightGray15,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: ListView(
                    children: [
                      ViewCertificateWidget(
                        code: "M269",
                        image: "M269\nImage",
                        title: "M269\nData Structure",
                        courseCode: "5A21Q84",
                        progress: 4,
                      ),
                      12.margin,
                      ViewCertificateWidget(
                        code: "M251",
                        image: "M251\nImage",
                        title: "M251\nOOP Java",
                        courseCode: "5A21Q84",
                        progress: 4,
                      ),
                      12.margin,
                      ViewCertificateWidget(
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

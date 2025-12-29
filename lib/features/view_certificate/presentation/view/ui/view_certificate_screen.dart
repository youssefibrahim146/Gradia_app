import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';
import 'package:gradia/core/shared/widgets/bottom_course.dart';
import 'package:gradia/core/shared/widgets/header_gradia_app.dart';
import 'package:gradia/features/certificate/data/model/certificaties_model.dart';
import 'package:gradia/features/view_certificate/presentation/view/widgets/view_certificate_widget.dart';

class ViewCertificateScreen extends StatelessWidget {
  const ViewCertificateScreen({super.key, required this.certificate});
  final CertificateModel certificate;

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

              Center(
                child: Text(
                  AppStrings.completedCourses,
                  style: TextStyles.font20SemiBold.copyWith(
                    fontWeight: FontWeight.bold,
                    color: ColorsManager.secondary,
                  ),
                ),
              ),

              25.verticalGap,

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
                  child: ViewCertificateWidget(certificate: certificate),
                ),
              ),

              8.verticalGap,

              const BottomCourse(),

              20.verticalGap,
            ],
          ),
        ),
      ),
    );
  }
}

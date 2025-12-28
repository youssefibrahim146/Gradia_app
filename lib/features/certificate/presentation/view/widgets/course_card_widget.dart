import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';
import 'package:gradia/features/certificate/data/model/certificaties_model.dart';

class CourseCardWidget extends StatelessWidget {
  final CertificateModel certificate;

  const CourseCardWidget({super.key, required this.certificate});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: ColorsManager.primary, width: 1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Container(
                width: 80,
                height: 80,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: ColorsManager.white,
                  border: Border.all(color: ColorsManager.primary, width: 1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    certificate.courseName.en,
                    textAlign: TextAlign.center,
                    style: TextStyles.font14SemiBold.copyWith(
                      color: ColorsManager.black,
                    ),
                  ),
                ),
              ),

              12.horizontalGap,

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.coursename,
                      style: TextStyles.font8Light.copyWith(
                        color: ColorsManager.primary,
                      ),
                    ),
                    4.verticalGap,
                    Text(
                      certificate.courseName.en,
                      style: TextStyles.font12Regular.copyWith(
                        color: ColorsManager.secondary,
                      ),
                    ),
                    4.verticalGap,
                    Row(
                      children: [
                        SvgPicture.asset(AppAssets.coursecode),
                        4.horizontalGap,
                        Text(
                          certificate.instructor.code,
                          style: TextStyles.font10Regular.copyWith(
                            color: ColorsManager.primary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              Column(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SvgPicture.asset(AppAssets.ellipse),
                      const Text("4/4"),
                    ],
                  ),
                  4.verticalGap,
                  Text(
                    AppStrings.viewCertificate,
                    style: TextStyles.font12Bold.copyWith(
                      color: ColorsManager.primary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        Positioned(top: 16, right: 10, child: SvgPicture.asset(AppAssets.path)),
      ],
    );
  }
}

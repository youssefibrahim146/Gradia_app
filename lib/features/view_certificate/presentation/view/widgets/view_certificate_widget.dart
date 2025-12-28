import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';
import 'package:gradia/features/certificate/data/model/certificaties_model.dart';

class ViewCertificateWidget extends StatelessWidget {
  const ViewCertificateWidget({super.key, required this.certificate});
  final CertificateModel certificate;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: ColorsManager.primary, width: 1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 80,
                height: 80,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: ColorsManager.primary, width: 1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    certificate.courseName.en,
                    textAlign: TextAlign.center,
                    style: TextStyles.font14SemiBold.copyWith(
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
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
                        fontWeight: FontWeight.w500,
                        color: ColorsManager.primary,
                      ),
                    ),
                    4.verticalGap,
                    Text(
                      certificate.courseName.en,
                      style: TextStyles.font12Regular.copyWith(
                        fontWeight: FontWeight.w600,
                        color: ColorsManager.lightGray15,
                      ),
                    ),
                    4.verticalGap,
                    Row(
                      children: [
                        SvgPicture.asset(AppAssets.idbadge),
                        4.horizontalGap,
                        Text(
                          certificate.instructor.code,
                          style: TextStyles.font10Regular.copyWith(
                            fontWeight: FontWeight.w500,
                            color: ColorsManager.primary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SvgPicture.asset(AppAssets.certificatee),
            ],
          ),

          12.verticalGap,

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 50),
            child: Divider(color: theme.colorScheme.primary),
          ),

          8.verticalGap,

          Container(
            height: 56,
            decoration: BoxDecoration(
              border: Border.all(color: ColorsManager.lightGray15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  SvgPicture.asset(AppAssets.pdfs, width: 22),
                  8.horizontalGap,
                  Expanded(
                    child: Text(
                      certificate.certificate.split('/').last,
                      style: TextStyles.font12Regular.copyWith(
                        color: ColorsManager.black,
                      ),
                    ),
                  ),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 7,
                      horizontal: 8,
                    ),
                    decoration: BoxDecoration(
                      color: ColorsManager.primary,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      AppStrings.download,
                      style: TextStyles.font12Bold.copyWith(
                        color: ColorsManager.lightGray15,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

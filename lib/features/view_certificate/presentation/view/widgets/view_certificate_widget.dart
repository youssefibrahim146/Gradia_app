import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/constants/asset_manager.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';

class ViewCertificateWidget extends StatelessWidget {
  final String code;
  final String image;
  final String title;
  final String courseCode;
  final int progress;

  const ViewCertificateWidget({
    super.key,
    required this.code,
    required this.image,
    required this.title,
    required this.courseCode,
    required this.progress,
  });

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
                    image,
                    textAlign: TextAlign.center,
                    style: TextStyles.font15semiBold.copyWith(
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
              12.margin,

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
                    4.margin,
                    Text(
                      title,
                      style: TextStyles.font12.copyWith(
                        fontWeight: FontWeight.w600,
                        color: ColorsManager.lightGray15,
                      ),
                    ),
                    4.margin,
                    Row(
                      children: [
                        SvgPicture.asset(AssetManager.idbadge),
                        4.margin,
                        Text(
                          courseCode,
                          style: TextStyles.font10.copyWith(
                            fontWeight: FontWeight.w500,
                            color: ColorsManager.primary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SvgPicture.asset(AssetManager.certificatee),
            ],
          ),

          12.margin,

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 50),
            child: Divider(color: theme.colorScheme.primary),
          ),

          8.margin,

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
                  SvgPicture.asset(AssetManager.pdfs, width: 22),
                  8.margin,
                  Expanded(
                    child: Text(
                      "$code Certificate.pdf",
                      style: TextStyles.font12regular.copyWith(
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

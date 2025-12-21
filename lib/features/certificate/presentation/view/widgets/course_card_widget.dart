import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/constants/asset_manager.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';

class CourseCardWidget extends StatelessWidget {
  final String code;
  final String image;
  final String title;
  final String courseCode;
  final int progress;

  const CourseCardWidget({
    super.key,
    required this.code,
    required this.image,
    required this.title,
    required this.courseCode,
    required this.progress,
  });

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
                    image,
                    textAlign: TextAlign.center,
                    style: TextStyles.font15semiBold.copyWith(
                      fontWeight: FontWeight.w500,
                      color: ColorsManager.black,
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
                        color: ColorsManager.secondary,
                      ),
                    ),
                    4.margin,
                    Row(
                      children: [
                        SvgPicture.asset(AssetManager.coursecode),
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

              Column(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SvgPicture.asset(AssetManager.ellipse),
                      Center(
                        child: Text(
                          "$progress/4",
                          style: TextStyles.font12Medium.copyWith(
                            color: ColorsManager.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                  4.margin,
                  Text(
                    AppStrings.viewCertificate,
                    style: TextStyles.font12Bold.copyWith(
                      fontWeight: FontWeight.w600,
                      color: ColorsManager.primary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        Positioned(
          top: 16,
          right: 10,
          child: SvgPicture.asset(AssetManager.path),
        ),
      ],
    );
  }
}

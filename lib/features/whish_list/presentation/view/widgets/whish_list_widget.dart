import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gradia/core/theming/app_colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';

class WhishListWidget extends StatelessWidget {
  const WhishListWidget({Key? key, required this.code, required this.image, required this.title, required this.courseCode, required this.progress}) : super(key: key);
  final String code;
  final String image;
  final String title;
  final String courseCode;
  final int progress;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: AppColors.primary, width: 1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Container(
                width: 80,
                height: 80,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  border: Border.all(color: AppColors.primary, width: 1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    image,
                    textAlign: TextAlign.center,
                    style: TextStyles.font14SemiBold.copyWith(fontWeight: FontWeight.w500, color: AppColors.black),
                  ),
                ),
              ),

              12.verticalGap,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.coursename,
                      style: TextStyles.font8Light.copyWith(fontWeight: FontWeight.w500, color: AppColors.primary),
                    ),
                    4.verticalGap,
                    Text(
                      title,
                      style: TextStyles.font12Regular.copyWith(fontWeight: FontWeight.w600, color: AppColors.secondary),
                    ),
                    8.verticalGap,
                    Row(
                      children: [
                        SvgPicture.asset(AppAssets.idbadge4),
                        4.horizontalGap,
                        Text(
                          courseCode,
                          style: TextStyles.font10Regular.copyWith(fontWeight: FontWeight.w500, color: AppColors.primary),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  SvgPicture.asset(AppAssets.delete),
                  40.verticalGap,
                  RichText(
                    text: TextSpan(
                      text: '100 ',
                      style: TextStyles.font14SemiBold.copyWith(color: AppColors.black),
                      children: [
                        TextSpan(
                          text: 'KWD',
                          style: TextStyles.font14SemiBold.copyWith(color: AppColors.primary),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

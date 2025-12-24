import 'package:flutter/material.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/utils/constants/app_text_styles.dart';

class CourseMaterialWidget extends StatelessWidget {
  const CourseMaterialWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, top: 4),
          child: Text(
            AppStrings.recordedVideos,
            style: AppTextStyles.font12Bold.copyWith(color: ColorsManager.primary, fontWeight: FontWeight.bold),
          ),
        ),
        16.margin,

        Padding(
          padding: const EdgeInsets.only(left: 4, top: 4),
          child: Row(
            children: [
              Text(AppStrings.m269, style: AppTextStyles.font16Bold.copyWith(color: ColorsManager.primary)),
              Text(AppStrings.dataStructure, style: AppTextStyles.font16Medium.copyWith(color: ColorsManager.primary)),
            ],
          ),
        ),
      ],
    );
  }
}

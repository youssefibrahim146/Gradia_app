import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';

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
            style: TextStyles.font12Bold.copyWith(color: ColorsManager.primary, fontWeight: FontWeight.bold),
          ),
        ),
        16.verticalGap,

        Padding(
          padding: const EdgeInsets.only(left: 4, top: 4),
          child: Row(
            children: [
              Text(AppStrings.m269, style: TextStyles.font16Bold.copyWith(color: ColorsManager.primary)),
              Text(AppStrings.dataStructure, style: TextStyles.font16Medium.copyWith(color: ColorsManager.primary)),
            ],
          ),
        ),
      ],
    );
  }
}

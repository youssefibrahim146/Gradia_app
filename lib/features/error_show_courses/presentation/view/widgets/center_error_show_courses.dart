import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/theming/app_colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';

class CenterErrorShowCourses extends StatelessWidget {
  const CenterErrorShowCourses({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        100.verticalGap,
        Center(child: Image.asset(AppAssets.questionMark)),
        20.verticalGap,
        Center(
          child: Text(
            AppStrings.noCoursesFound,
            style: TextStyles.font14SemiBold.copyWith(color: AppColors.black, fontWeight: FontWeight.bold),
          ),
        ),
        Center(
          child: Text(
            AppStrings.pleaseAddCourseOrContactSupport,
            style: TextStyles.font14Regular.copyWith(color: AppColors.black, fontWeight: FontWeight.bold),
          ),
        ),
        Center(
          child: Text(
            AppStrings.youAlreadyAdded,
            style: TextStyles.font14SemiBold.copyWith(color: AppColors.black, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}

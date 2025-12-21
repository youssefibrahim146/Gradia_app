import 'package:flutter/material.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/constants/asset_manager.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';

class CenterErrorShowCourses extends StatelessWidget {
  const CenterErrorShowCourses({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        100.margin,
        Center(child: Image.asset(AssetManager.questionMark)),
        20.margin,
        Center(
          child: Text(
            AppStrings.noCoursesFound,
            style: TextStyles.font15semiBold.copyWith(
              color: ColorsManager.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Center(
          child: Text(
            AppStrings.pleaseAddCourseOrContactSupport,
            style: TextStyles.font14.copyWith(
              color: ColorsManager.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Center(
          child: Text(
            AppStrings.youAlreadyAdded,
            style: TextStyles.font15semiBold.copyWith(
              color: ColorsManager.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}

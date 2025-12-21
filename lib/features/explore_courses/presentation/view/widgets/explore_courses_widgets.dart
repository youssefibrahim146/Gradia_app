import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/constants/asset_manager.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';

class ExploreCoursesWidgets extends StatelessWidget {
  const ExploreCoursesWidgets({
    Key? key,
    required this.code,
    required this.title,
  }) : super(key: key);
  final String code;
  final String title;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: ColorsManager.secondary, width: 2),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 65,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    border: Border.all(color: ColorsManager.black),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    "$code\nImage",
                    textAlign: TextAlign.center,
                    style: TextStyles.font15semiBold.copyWith(
                      fontWeight: FontWeight.w500,
                      color: ColorsManager.black,
                    ),
                  ),
                ),
                8.margin,
                Text(
                  AppStrings.courseCode,
                  style: TextStyles.font5Medium.copyWith(
                    color: ColorsManager.primary,
                  ),
                ),
                2.margin,
                Text(
                  code,
                  style: TextStyles.font12.copyWith(
                    fontWeight: FontWeight.w600,
                    color: ColorsManager.secondary,
                  ),
                ),
                2.margin,
                Text(
                  title,

                  style: TextStyles.font12.copyWith(
                    fontWeight: FontWeight.w600,
                    color: ColorsManager.secondary,
                  ),
                ),
                15.margin,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SvgPicture.asset(AssetManager.add),
                    Text(
                      "150 KWD",
                      style: TextStyles.font20SemiBold.copyWith(
                        fontWeight: FontWeight.bold,
                        color: ColorsManager.secondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/utils/constants/app_text_styles.dart';

class PackageSelctionWidget extends StatelessWidget {
  const PackageSelctionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(AppStrings.courseCode, style: AppTextStyles.font18Bold.copyWith(fontSize: 15, color: ColorsManager.black)),
        8.margin,
        RichText(
          text: TextSpan(
            text: '# ',
            style: AppTextStyles.font18Bold.copyWith(fontSize: 25, color: ColorsManager.primary),
            children: [
              TextSpan(
                text: 'M269',
                style: AppTextStyles.font18Bold.copyWith(fontSize: 25, color: ColorsManager.black),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

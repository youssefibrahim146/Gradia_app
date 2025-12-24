import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';

class PackageSelctionWidget extends StatelessWidget {
  const PackageSelctionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(AppStrings.courseCode, style: TextStyles.font16Bold.copyWith(color: ColorsManager.black)),
        8.verticalGap,
        RichText(
          text: TextSpan(
            text: '# ',
            style: TextStyles.font24Bold.copyWith(color: ColorsManager.primary),
            children: [
              TextSpan(
                text: 'M269',
                style: TextStyles.font24Bold.copyWith(color: ColorsManager.black),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

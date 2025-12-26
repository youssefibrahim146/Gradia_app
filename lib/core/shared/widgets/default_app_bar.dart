import 'package:flutter/material.dart';
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';

class DefaultAppBar extends StatelessWidget {
  const DefaultAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Image.asset(AppAssets.splash, height: 80),
        ElevatedButton(
          onPressed: context.back,
          style: ElevatedButton.styleFrom(
            padding: 16.onlyEdgeInsets(top: 0, bottom: 0),
            backgroundColor: ColorsManager.primary,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          child: Row(
            children: [
              Icon(Icons.arrow_back_ios_outlined, color: ColorsManager.white, size: 10),
              4.horizontalGap,
              Text(AppStrings.back, style: TextStyles.font16Bold.copyWith(color: ColorsManager.white)),
            ],
          ),
        ),
      ],
    );
  }
}

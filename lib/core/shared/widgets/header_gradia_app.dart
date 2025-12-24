import 'package:flutter/material.dart';
import 'package:flutter_navkit/flutter_navkit.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';

class HeaderGradiaApp extends StatelessWidget {
  const HeaderGradiaApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Image.asset(AppAssets.splash, height: 80, width: 130),
        SizedBox(
          height: 33,
          //  width: 83,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.only(left: 16, right: 16, top: 1, bottom: 1),
              backgroundColor: ColorsManager.primary,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () {
              context.back();
            },
            child: Row(
              children: [
                Icon(Icons.arrow_back_ios_outlined, color: theme.textTheme.bodySmall?.color, size: 10),
                4.horizontalGap,
                Text(AppStrings.back, style: TextStyles.font16Bold.copyWith(color: ColorsManager.black)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

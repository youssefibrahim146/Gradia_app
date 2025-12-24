import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/constants/app_assets.dart';
import 'package:gradia/core/utils/constants/app_strings.dart';

class HeaderAssignmentWidget extends StatelessWidget {
  const HeaderAssignmentWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset(AppAssets.splash, height: 80, width: 130),
          SizedBox(
            height: 33,

            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.only(left: 16, right: 16, top: 1, bottom: 1),
                backgroundColor: ColorsManager.primary,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              onPressed: () {},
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
      ),
    );
  }
}

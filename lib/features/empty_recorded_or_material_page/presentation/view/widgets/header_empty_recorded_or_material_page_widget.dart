import 'package:flutter/material.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/constants/asset_manager.dart';

class HeaderEmptyRecordedOrMaterialPageWidget extends StatelessWidget {
  const HeaderEmptyRecordedOrMaterialPageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.asset(AssetManager.splash, height: 80, width: 130),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Text(
                    AppStrings.m269,
                    style: TextStyles.font16Bold.copyWith(
                      color: ColorsManager.primary,
                    ),
                  ),
                  Text(
                    AppStrings.dataStructure,
                    style: TextStyles.font16Medium.copyWith(
                      color: ColorsManager.primary,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: SizedBox(
                height: 33,
                // width: 83,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.only(
                      left: 16,
                      right: 16,
                      top: 1,
                      bottom: 1,
                    ),
                    backgroundColor: ColorsManager.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {},
                  child: Row(
                    children: [
                      Icon(
                        Icons.arrow_back_ios_outlined,
                        color: theme.textTheme.bodySmall?.color,
                        size: 10,
                      ),
                      4.margin,
                      Text(
                        AppStrings.back,
                        style: TextStyles.font16Bold.copyWith(
                          color: ColorsManager.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

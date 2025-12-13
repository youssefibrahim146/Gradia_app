import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/constants/asset_manager.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';

class UplodeFileWidget extends StatelessWidget {
  const UplodeFileWidget({
    super.key,
    required Null Function(dynamic file) onFileSelected,
    File? selectedFile,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppStrings.civilIdOrPassport,
                style: TextStyles.font12regular.copyWith(
                  color: theme.textTheme.bodySmall?.color,
                ),
              ),
              Text(
                AppStrings.itsOk,
                style: TextStyles.font8Light.copyWith(
                  color: ColorsManager.primary,
                ),
              ),
            ],
          ),
        ),

        2.margin,

        Container(
          height: 80,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: ColorsManager.lightGray3),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  AssetManager.uploadFile,
                  height: 24,
                  width: 24,
                ),
                Text(
                  AppStrings.pleaseMakeSureToUploadItWithFollowingFormats,
                  style: TextStyles.font5Medium.copyWith(
                    color: ColorsManager.black,
                  ),
                ),

                Text(
                  AppStrings.fileFormats,
                  style: TextStyles.font5Light.copyWith(
                    color: ColorsManager.black,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

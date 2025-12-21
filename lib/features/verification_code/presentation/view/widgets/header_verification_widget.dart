import 'package:flutter/material.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/constants/asset_manager.dart';
import 'package:gradia/core/helpers/extensions.dart';

import 'package:gradia/core/theming/styles.dart';

class HeaderVerificationWidget extends StatelessWidget {
  const HeaderVerificationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Column(
          children: [
            16.margin,
            Image.asset(AssetManager.splash, height: 200, width: 300),

            Text(
              AppStrings.forgetPassword,
              style: TextStyles.font16Bold.copyWith(
                color: theme.textTheme.bodySmall?.color,
              ),
            ),
            4.margin,
            Text(
              AppStrings.pleasefollownextstepsforPasswordReset,
              style: TextStyles.font12regular.copyWith(
                color: theme.textTheme.bodySmall?.color,
              ),
            ),
            10.margin,
          ],
        ),
        Align(
          alignment: Alignment.topLeft,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              AppStrings.otpVerificationCode,
              style: TextStyles.font12regular.copyWith(
                color: theme.textTheme.bodySmall?.color,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

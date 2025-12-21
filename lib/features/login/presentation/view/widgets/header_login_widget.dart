import 'package:flutter/material.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/constants/asset_manager.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';

class HeaderLoginWidget extends StatelessWidget {
  const HeaderLoginWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        16.margin,
        Image.asset(AssetManager.splash, height: 200, width: 300),
        10.margin,
        Text(
          AppStrings.welcometoGradia,
          style: TextStyles.font16Bold.copyWith(
            color: theme.textTheme.bodySmall?.color,
          ),
        ),
        4.margin,
        Text(
          AppStrings.pleaseLogInUsingTheBelowForm,
          style: TextStyles.font12regular.copyWith(
            color: theme.textTheme.bodySmall?.color,
          ),
        ),
        16.margin,
        Text(
          AppStrings.loginAsStudent,
          style: TextStyles.font15semiBold.copyWith(
            color: ColorsManager.primary,
          ),
        ),
        16.margin,
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/constants/asset_manager.dart';
import 'package:gradia/core/helpers/extensions.dart';

import 'package:gradia/core/theming/styles.dart';

class HeaderSignUp extends StatelessWidget {
  const HeaderSignUp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        16.margin,
        Image.asset(AssetManager.splash, height: 200, width: 300),

        Text(
          AppStrings.createGradiaAccount,
          style: TextStyles.font16Bold.copyWith(
            color: theme.textTheme.bodySmall?.color,
          ),
        ),
        4.margin,
        Text(
          AppStrings.pleaseCreateAccountByFillingRequiredData,
          style: TextStyles.font12regular.copyWith(
            color: theme.textTheme.bodySmall?.color,
          ),
        ),
        16.margin,
      ],
    );
  }
}

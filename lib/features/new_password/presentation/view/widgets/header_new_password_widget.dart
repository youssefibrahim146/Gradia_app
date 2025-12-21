import 'package:flutter/material.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/constants/asset_manager.dart';
import 'package:gradia/core/helpers/extensions.dart';

import 'package:gradia/core/theming/styles.dart';

class HeaderNewPasswordWidget extends StatelessWidget {
  const HeaderNewPasswordWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        16.margin,
        Image.asset(AssetManager.splash, height: 200, width: 300),

        Text(
          AppStrings.pleasefollownextstepsforPasswordReset,
          style: TextStyles.font12regular.copyWith(
            color: theme.textTheme.bodySmall?.color,
          ),
        ),
        16.margin,
      ],
    );
  }
}

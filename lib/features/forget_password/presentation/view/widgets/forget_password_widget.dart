import 'package:flutter/material.dart';
import 'package:gradia/core/Router/route_string.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/styles.dart';

class ForgetPasswordWidget extends StatelessWidget {
  const ForgetPasswordWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          AppStrings.rememberPassword,
          style: TextStyles.font12regular.copyWith(
            color: theme.textTheme.bodySmall?.color,
          ),
        ),
        GestureDetector(
          onTap: () {
            context.pushNamed(StringRoute.login);
          },
          child: Text(
            AppStrings.logIn,
            style: TextStyles.font12Bold.copyWith(
              color: theme.textTheme.bodySmall?.color,
              decoration: TextDecoration.underline,
              decorationThickness: 1.5,
              decorationColor: theme.textTheme.bodySmall?.color,
            ),
          ),
        ),
      ],
    );
  }
}

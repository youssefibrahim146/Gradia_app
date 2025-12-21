import 'package:flutter/material.dart';
import 'package:gradia/core/Router/route_string.dart';
import 'package:gradia/core/constants/app_string.dart';
import 'package:gradia/core/helpers/extensions.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';

class ForgetPasswordWidget extends StatefulWidget {
  const ForgetPasswordWidget({super.key});

  @override
  State<ForgetPasswordWidget> createState() => _ForgetPasswordWidgetState();
}

class _ForgetPasswordWidgetState extends State<ForgetPasswordWidget> {
  final ValueNotifier<bool> rememberMe = ValueNotifier(false);
  void dispose() {
    rememberMe.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ValueListenableBuilder<bool>(
      valueListenable: rememberMe,
      builder: (context, value, _) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Checkbox(
                    hoverColor: theme.textTheme.bodySmall?.color,
                    value: value,
                    onChanged: (v) => rememberMe.value = v ?? false,
                  ),
                  Text(
                    AppStrings.rememberMe,
                    style: TextStyles.font12regular.copyWith(
                      color: theme.textTheme.bodySmall?.color,
                    ),
                  ),
                ],
              ),
              GestureDetector(
                onTap: () {
                  context.pushNamed(StringRoute.forgetPassword);
                },
                child: Text(
                  AppStrings.forgetYourPassword,
                  style: TextStyles.font10regular.copyWith(
                    color: ColorsManager.orange,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

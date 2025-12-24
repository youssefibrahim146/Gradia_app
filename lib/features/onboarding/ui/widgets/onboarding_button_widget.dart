import 'package:flutter/material.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/utils/constants/app_text_styles.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';

class OnboardingButtonWidget extends StatelessWidget {
  final String title;
  final VoidCallback onPressed;

  const OnboardingButtonWidget(this.title, {required this.onPressed, super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
        child: Ink(
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [ColorsManager.secondary, ColorsManager.primary]),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: context.theme.colorScheme.primary),
          ),
          child: Container(
            height: 50,
            alignment: Alignment.center,
            child: Text(title, style: AppTextStyles.font20SemiBold.copyWith(color: context.theme.textTheme.bodyMedium?.color)),
          ),
        ),
      ),
    );
  }
}

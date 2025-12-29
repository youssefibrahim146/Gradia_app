import 'package:flutter/material.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';

class OnboardingButtonWidget extends StatelessWidget {
  final bool isLeft;
  final String title;
  final VoidCallback onPressed;

  const OnboardingButtonWidget(this.title, {this.isLeft = false, required this.onPressed, super.key});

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
            gradient: LinearGradient(colors: [isLeft ? context.mainDark : context.mainOrange, isLeft ? context.mainOrange : context.mainDark]),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: context.secondaryPrimary),
          ),
          child: Container(
            height: 50,
            alignment: Alignment.center,
            child: Text(title, style: TextStyles.font20SemiBold.copyWith(color: context.mainWhite)),
          ),
        ),
      ),
    );
  }
}

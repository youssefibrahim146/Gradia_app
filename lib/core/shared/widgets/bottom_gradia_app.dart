import 'package:flutter/material.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/text_styles.dart';

class BottomGradiaApp extends StatelessWidget {
  const BottomGradiaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: Alignment.bottomCenter,
          child: Center(
            child: RichText(
              text: TextSpan(
                text: 'Developed By ',
                style: TextStyles.font12Regular.copyWith(color: ColorsManager.primary),
                children: [
                  TextSpan(
                    text: 'Heda Firm',
                    style: TextStyles.font12Medium.copyWith(color: ColorsManager.primary),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

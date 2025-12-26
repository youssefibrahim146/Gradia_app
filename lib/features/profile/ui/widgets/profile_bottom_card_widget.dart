import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/text_styles.dart';

class ProfileBottomCardWidgets extends StatelessWidget {
  final String text, title;

  const ProfileBottomCardWidgets({super.key, required this.text, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextStyles.font12Bold),
        8.verticalGap,
        Center(
          child: Container(
            padding: 16.onlyEdgeInsets(top: 8, bottom: 8),
            decoration: BoxDecoration(
              color: ColorsManager.secondary,
              borderRadius: 25.allBorderRadius,
              border: Border.all(color: ColorsManager.primary),
            ),
            child: Text(text, style: TextStyles.font10SemiBold.copyWith(color: ColorsManager.primary)),
          ),
        ),
      ],
    );
  }
}

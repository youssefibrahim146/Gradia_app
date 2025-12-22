import 'package:flutter/material.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';

class SimpleAbout extends StatelessWidget {
  const SimpleAbout({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Text(
            '• ',
            style: TextStyles.font12regular.copyWith(
              color: ColorsManager.secondary,
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: TextStyles.font12regular.copyWith(
                color: ColorsManager.secondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

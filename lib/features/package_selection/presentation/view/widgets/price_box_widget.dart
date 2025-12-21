import 'package:flutter/material.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';

class PriceBoxWidget extends StatelessWidget {
  const PriceBoxWidget({super.key, required this.text, required this.title});
  final String text;
  final String title;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        width: 81,

        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [ColorsManager.primary, ColorsManager.secondary],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: ColorsManager.primary, width: 1),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: RichText(
            text: TextSpan(
              text: title,
              style: TextStyles.font12Bold.copyWith(
                color: ColorsManager.primary,
              ),
              children: [
                TextSpan(
                  text: text,
                  style: TextStyles.font12Bold.copyWith(
                    color: ColorsManager.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

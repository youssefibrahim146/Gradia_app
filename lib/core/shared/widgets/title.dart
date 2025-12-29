import 'package:flutter/material.dart';
import 'package:gradia/core/theming/app_colors.dart';
import 'package:gradia/core/theming/text_styles.dart';

class Title extends StatelessWidget {
  const Title({Key? key, required this.text}) : super(key: key);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(text, style: TextStyles.font10Bold.copyWith(color: AppColors.white));
  }
}

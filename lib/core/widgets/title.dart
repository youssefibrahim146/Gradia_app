import 'package:flutter/material.dart';

import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/utils/constants/app_text_styles.dart';

class Title extends StatelessWidget {
  const Title({Key? key, required this.text}) : super(key: key);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(text, style: AppTextStyles.font10Bold.copyWith(color: ColorsManager.white));
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';

class RichTextLogin extends StatelessWidget {
  const RichTextLogin({Key? key, required this.theme, required this.text})
    : super(key: key);
  final ThemeData theme;
  final String text;

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        text: text,
        style: TextStyles.font12regular.copyWith(
          color: theme.textTheme.bodySmall?.color,
        ),
        children: const [
          TextSpan(
            text: ' *',
            style: TextStyle(color: ColorsManager.primary),
          ),
        ],
      ),
    );
  }
}

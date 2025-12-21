import 'package:flutter/material.dart';

import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';

import 'package:gradia/core/widgets/custom_text_field.dart';

class BuildCustomTextField extends StatelessWidget {
  const BuildCustomTextField({
    Key? key,
    required this.controller,
    required this.label,
    required this.options,
    required this.requiredField,
  }) : super(key: key);
  final TextEditingController controller;
  final String label;
  final List<String> options;
  final bool requiredField;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return CustomTextField(
      width: 340,
      controller: controller,
      isSelect: true,
      options: options,
      label: RichText(
        text: TextSpan(
          text: label,
          style: TextStyles.font12regular.copyWith(
            color: theme.textTheme.bodySmall?.color,
          ),
          children: requiredField
              ? const [
                  TextSpan(
                    text: ' *',
                    style: TextStyle(color: ColorsManager.primary),
                  ),
                ]
              : null,
        ),
      ),
      hintText: 'Select $label',
    );
  }
}

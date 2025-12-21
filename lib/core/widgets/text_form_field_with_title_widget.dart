import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';
import 'package:gradia/core/widgets/text_form_field_widget.dart';

class TextFormFieldWithTitleWidget extends TextFormFieldWidget {
  final String title;
  final double? width;

  const TextFormFieldWithTitleWidget(
    this.title, {
    super.key,
    this.width,
    super.hintText,
    super.labelText,
    super.onChanged,
    super.validator,
    super.decoration,
    super.prefixIcon,
    super.suffixIcon,
    super.controller,
    super.obscureText,
    super.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? 80.percentOf(context.screenWidth),
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: RichText(
              text: TextSpan(
                text: title,
                style: TextStyles.font12regular.copyWith(color: context.theme.textTheme.bodySmall?.color),
                children: [
                  TextSpan(
                    text: ' *',
                    style: TextStyle(color: ColorsManager.primary),
                  ),
                ],
              ),
            ),
          ),
          4.verticalGap,
          TextFormFieldWidget(
            hintText: hintText,
            onChanged: onChanged,
            validator: validator,
            labelText: labelText,
            decoration: decoration,
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            controller: controller,
            obscureText: obscureText,
            keyboardType: keyboardType,
          ),
        ],
      ),
    );
  }
}

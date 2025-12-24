import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/utils/constants/app_text_styles.dart';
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
    super.maxLength,
    super.labelText,
    super.initValue,
    super.onChanged,
    super.validator,
    super.textAlign,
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
          Directionality(
            textDirection: TextDirection.ltr,
            child: Align(
              alignment: Alignment.centerLeft,
              child: RichText(
                text: TextSpan(
                  text: title,
                  style: AppTextStyles.font12Regular.copyWith(color: context.theme.textTheme.bodySmall?.color),
                  children: [
                    TextSpan(
                      text: " *",
                      style: TextStyle(color: ColorsManager.primary),
                    ),
                  ],
                ),
              ),
            ),
          ),
          4.verticalGap,
          TextFormFieldWidget(
            hintText: hintText,
            maxLength: maxLength,
            onChanged: onChanged,
            validator: validator,
            labelText: labelText,
            initValue: initValue,
            textAlign: textAlign,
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

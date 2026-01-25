import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/shared/widgets/text_form_field_widget.dart';
import 'package:gradia/core/theming/app_colors.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';

class TextFormFieldWithTitleWidget extends TextFormFieldWidget {
  final String title;
  final double? width;

  const TextFormFieldWithTitleWidget(
    this.title, {
    super.key,
    this.width,
    super.onTap,
    super.enabled,
    super.readOnly,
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
    super.borderColor,
    super.borderRadius,
    super.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? 80.percentOf(context.screenWidth),
      child: Column(
        children: [
          Align(
            alignment: context.isArabic ? Alignment.centerRight : Alignment.centerLeft,
            child: RichText(
              text: TextSpan(
                text: title,
                style: TextStyles.font12Regular.copyWith(color: context.whiteSecondary),
                children: [
                  TextSpan(
                    text: " *",
                    style: TextStyle(color: AppColors.primary),
                  ),
                ],
              ),
            ),
          ),
          4.verticalGap,
          TextFormFieldWidget(
            onTap: onTap,
            enabled: enabled,
            readOnly: readOnly,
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
            borderColor: borderColor,
            obscureText: obscureText,
            borderRadius: borderRadius,
            keyboardType: keyboardType,
          ),
        ],
      ),
    );
  }
}

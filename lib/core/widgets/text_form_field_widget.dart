import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/utils/constants/app_text_styles.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';

class TextFormFieldWidget extends StatelessWidget {
  final int? maxLength;
  final bool readOnly;
  final String? hintText;
  final String? initValue;
  final bool? obscureText;
  final String? labelText;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final TextAlign? textAlign;
  final InputDecoration? decoration;
  final TextInputType? keyboardType;
  final Function(String?)? onChanged;
  final TextEditingController? controller;
  final String? Function(String?)? validator;

  const TextFormFieldWidget({
    super.key,
    this.maxLength,
    this.hintText,
    this.onChanged,
    this.labelText,
    this.validator,
    this.initValue,
    this.controller,
    this.prefixIcon,
    this.textAlign,
    this.decoration,
    this.suffixIcon,
    this.obscureText,
    this.keyboardType,
    this.readOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      readOnly: readOnly,
      maxLength: maxLength,
      validator: validator,
      onChanged: onChanged,
      controller: controller,
      initialValue: initValue,
      keyboardType: keyboardType,
      obscureText: obscureText ?? false,
      cursorColor: ColorsManager.secondary,
      textInputAction: TextInputAction.next,
      textAlign: textAlign ?? TextAlign.start,
      onTapOutside: (_) => context.hideKeyboard,
      style: AppTextStyles.font12Regular.copyWith(color: ColorsManager.secondary),
      decoration:
          decoration ??
          InputDecoration(
            hintText: hintText,
            labelText: labelText,
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            contentPadding: 12.horizontalEdgeInsets,
            hintStyle: AppTextStyles.font12Regular.copyWith(color: ColorsManager.grey),
            labelStyle: AppTextStyles.font12Regular.copyWith(color: ColorsManager.white),
            enabledBorder: OutlineInputBorder(
              borderRadius: 4.allBorderRadius,
              borderSide: BorderSide(color: ColorsManager.grey),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: 4.allBorderRadius,
              borderSide: BorderSide(color: ColorsManager.secondary),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: 4.allBorderRadius,
              borderSide: BorderSide(color: Colors.red),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: 4.allBorderRadius,
              borderSide: BorderSide(color: Colors.red),
            ),
          ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';

class TextFormFieldWidget extends StatelessWidget {
  final bool readOnly;
  final int? maxLength;
  final String? hintText;
  final String? initValue;
  final bool? obscureText;
  final String? labelText;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final Color? borderColor;
  final TextAlign? textAlign;
  final BorderRadius? borderRadius;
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
    this.borderColor,
    this.decoration,
    this.suffixIcon,
    this.obscureText,
    this.borderRadius,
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
      cursorColor: context.whiteSecondary,
      textInputAction: TextInputAction.next,
      textAlign: textAlign ?? TextAlign.start,
      onTapOutside: (_) => context.hideKeyboard,
      style: TextStyles.font12Regular.copyWith(color: context.whiteSecondary),
      decoration:
          decoration ??
          InputDecoration(
            hintText: hintText,
            labelText: labelText,
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            contentPadding: 12.horizontalEdgeInsets,
            hintStyle: TextStyles.font12Regular.copyWith(color: context.hint),
            labelStyle: TextStyles.font12Regular.copyWith(color: context.mainWhite),
            border: OutlineInputBorder(
              borderRadius: borderRadius ?? 4.allBorderRadius,
              borderSide: BorderSide(color: borderColor ?? context.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: borderRadius ?? 4.allBorderRadius,
              borderSide: BorderSide(color: borderColor ?? context.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: borderRadius ?? 4.allBorderRadius,
              borderSide: BorderSide(color: borderColor ?? context.border),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: borderRadius ?? 4.allBorderRadius,
              borderSide: BorderSide(color: borderColor ?? context.border),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: borderRadius ?? 4.allBorderRadius,
              borderSide: BorderSide(color: borderColor ?? context.mainRed),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: borderRadius ?? 4.allBorderRadius,
              borderSide: BorderSide(color: borderColor ?? context.mainRed),
            ),
          ),
    );
  }
}

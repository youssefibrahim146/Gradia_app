import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/theming/text_styles.dart';
import 'package:gradia/core/utils/extensions/context_extension.dart';

class TextFormFieldWidget extends StatelessWidget {
  final int? maxLength;
  final bool? obscureText;
  final Color? borderColor;
  final TextAlign? textAlign;
  final void Function()? onTap;
  final bool readOnly, enabled;
  final BorderRadius? borderRadius;
  final InputDecoration? decoration;
  final TextInputType? keyboardType;
  final Function(String?)? onChanged;
  final Widget? suffixIcon, prefixIcon;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final String? hintText, initValue, labelText;

  const TextFormFieldWidget({
    super.key,
    this.onTap,
    this.hintText,
    this.maxLength,
    this.onChanged,
    this.labelText,
    this.validator,
    this.initValue,
    this.textAlign,
    this.controller,
    this.prefixIcon,
    this.decoration,
    this.suffixIcon,
    this.borderColor,
    this.obscureText,
    this.borderRadius,
    this.keyboardType,
    this.enabled = true,
    this.readOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTap: onTap,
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
            enabled: enabled,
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

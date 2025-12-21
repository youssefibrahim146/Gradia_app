import 'package:flutter/material.dart';
import 'package:flutter_numkit/flutter_numkit.dart';
import 'package:gradia/core/theming/colors.dart';
import 'package:gradia/core/theming/styles.dart';

class TextFormFieldWidget extends StatelessWidget {
  final bool readOnly;
  final String? hintText;
  final bool? obscureText;
  final String? labelText;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final InputDecoration? decoration;
  final TextInputType? keyboardType;
  final Function(String?)? onChanged;
  final TextEditingController? controller;
  final String? Function(String?)? validator;

  const TextFormFieldWidget({
    super.key,
    this.hintText,
    this.onChanged,
    this.labelText,
    this.validator,
    this.controller,
    this.prefixIcon,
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
      validator: validator,
      onChanged: onChanged,
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText ?? false,
      decoration:
          decoration ??
          InputDecoration(
            hintText: hintText,
            labelText: labelText,
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            contentPadding: 12.horizontalEdgeInsets,
            hintStyle: TextStyles.font12regular.copyWith(color: ColorsManager.grey),
            labelStyle: TextStyles.font12regular.copyWith(color: ColorsManager.white),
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

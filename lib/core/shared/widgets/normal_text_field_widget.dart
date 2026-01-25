import 'package:flutter/material.dart';
import 'package:gradia/core/shared/widgets/text_form_field_with_title_widget.dart';

class NormalTextFieldWidget extends TextFormFieldWithTitleWidget {
  final String hint;

  const NormalTextFieldWidget(
    super.title, {
    super.key,
    super.width,
    super.onTap,
    super.enabled,
    super.hintText,
    super.readOnly,
    super.validator,
    super.labelText,
    super.maxLength,
    super.initValue,
    super.onChanged,
    super.textAlign,
    super.decoration,
    super.controller,
    super.suffixIcon,
    super.prefixIcon,
    super.borderColor,
    super.obscureText,
    super.borderRadius,
    super.keyboardType,
    required this.hint,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormFieldWithTitleWidget(
      title,
      width: width,
      onTap: onTap,
      hintText: hint,
      enabled: enabled,
      readOnly: readOnly,
      labelText: labelText,
      maxLength: maxLength,
      onChanged: onChanged,
      textAlign: textAlign,
      suffixIcon: suffixIcon,
      decoration: decoration,
      controller: controller,
      prefixIcon: prefixIcon,
      obscureText: obscureText,
      borderColor: borderColor,
      borderRadius: borderRadius,
      keyboardType: TextInputType.text,
      initValue: initValue == null || initValue!.isEmpty ? null : initValue,
    );
  }
}

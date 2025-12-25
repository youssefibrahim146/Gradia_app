import 'package:flutter/material.dart';
import 'package:gradia/core/shared/widgets/text_form_field_with_title_widget.dart';
import 'package:gradia/core/utils/constants/app_validators.dart';

class SignUpStepTwoFieldWidget extends StatelessWidget {
  final String hint;
  final String label;
  final String initValue;
  final Widget? suffixIcon;
  final Function(String?) onChanged;

  const SignUpStepTwoFieldWidget(this.label, {super.key, this.suffixIcon, required this.hint, required this.initValue, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return TextFormFieldWithTitleWidget(
      label,
      hintText: hint,
      onChanged: onChanged,
      suffixIcon: suffixIcon,
      keyboardType: TextInputType.text,
      initValue: initValue.isEmpty ? null : initValue,
      validator: (value) => AppValidators.text(value, label: label),
    );
  }
}
